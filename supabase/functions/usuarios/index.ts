// Edge Function "usuarios" do CGD - Caderno de Gestão Digital
// Só a Secretaria (perfil "secretaria", usuário ativo) pode chamar.
// Ações: criar, redefinir_senha, desativar, reativar.
// Nada é apagado: desativar bloqueia o login e marca ativo=false; reativar desfaz os dois.

import { createClient } from "https://esm.sh/@supabase/supabase-js@2.45.4";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;

const PERFIS = [
  "secretaria",
  "nutricionista",
  "direcao",
  "vice_direcao",
  "auxiliar_secretaria",
  "merendeira",
] as const;
const PERFIS_SEM_ESCOLA = ["secretaria", "nutricionista"];

function json(corpo: unknown, status = 200) {
  return new Response(JSON.stringify(corpo), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

function numeroValido(numero: unknown): numero is string {
  return typeof numero === "string" && /^[0-9]{4,15}$/.test(numero);
}

function senhaValida(senha: unknown): senha is string {
  return typeof senha === "string" && senha.length >= 6;
}

Deno.serve(async (req) => {
  if (req.method !== "POST") {
    return json({ erro: "Use o método POST." }, 405);
  }

  let corpo: Record<string, unknown>;
  try {
    corpo = await req.json();
  } catch {
    return json({ erro: "Corpo da requisição inválido." }, 400);
  }

  // 1. Confere quem está chamando, pelo token de sessão enviado pelo site.
  const authHeader = req.headers.get("Authorization") ?? "";
  const jwt = authHeader.replace(/^Bearer\s+/i, "");
  if (!jwt) {
    return json({ erro: "Sessão não encontrada. Entre novamente." }, 401);
  }

  const clienteDoChamador = createClient(SUPABASE_URL, ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${jwt}` } },
    auth: { persistSession: false },
  });
  const { data: sessao, error: erroSessao } = await clienteDoChamador.auth.getUser();
  if (erroSessao || !sessao?.user) {
    return json({ erro: "Sessão inválida. Entre novamente." }, 401);
  }

  const admin = createClient(SUPABASE_URL, SERVICE_ROLE_KEY, {
    auth: { persistSession: false },
  });

  const { data: chamador, error: erroChamador } = await admin
    .from("usuarios")
    .select("perfil, ativo")
    .eq("id", sessao.user.id)
    .maybeSingle();

  if (erroChamador || !chamador || chamador.perfil !== "secretaria" || !chamador.ativo) {
    return json({ erro: "Só a Secretaria pode gerenciar usuários." }, 403);
  }

  // 2. Executa a ação pedida.
  const acao = corpo.acao;
  try {
    if (acao === "criar") return await criarUsuario(admin, corpo);
    if (acao === "redefinir_senha") return await redefinirSenha(admin, corpo);
    if (acao === "desativar") return await desativarUsuario(admin, corpo);
    if (acao === "reativar") return await reativarUsuario(admin, corpo);
    return json({ erro: "Ação não reconhecida." }, 400);
  } catch (e) {
    console.error("Erro na Edge Function usuarios:", e);
    return json({ erro: "Erro interno. Tente novamente em instantes." }, 500);
  }
});

async function criarUsuario(admin: ReturnType<typeof createClient>, corpo: Record<string, unknown>) {
  const nome = typeof corpo.nome === "string" ? corpo.nome.trim() : "";
  const numero = corpo.numero;
  const perfil = corpo.perfil;
  const escola_id = corpo.escola_id ?? null;
  const senha = corpo.senha;

  if (!nome) return json({ erro: "Informe o nome completo." }, 400);
  if (!numeroValido(numero)) {
    return json({ erro: "O número de login precisa ter só dígitos, de 4 a 15 números." }, 400);
  }
  if (typeof perfil !== "string" || !PERFIS.includes(perfil as (typeof PERFIS)[number])) {
    return json({ erro: "Perfil inválido." }, 400);
  }
  const precisaEscola = !PERFIS_SEM_ESCOLA.includes(perfil);
  if (precisaEscola && !escola_id) {
    return json({ erro: "Escolha a escola deste usuário." }, 400);
  }
  if (!precisaEscola && escola_id) {
    return json({ erro: "Secretaria e nutricionista não têm escola própria; deixe em branco." }, 400);
  }
  if (!senhaValida(senha)) {
    return json({ erro: "A senha precisa ter pelo menos 6 letras ou números." }, 400);
  }

  const email = `${numero}@cgd.local`;
  const { data: criado, error: erroCriar } = await admin.auth.admin.createUser({
    email,
    password: senha as string,
    email_confirm: true,
  });
  if (erroCriar) {
    if (erroCriar.status === 422 || /already.*registered/i.test(erroCriar.message ?? "")) {
      return json({ erro: "Já existe um usuário com este número." }, 409);
    }
    return json({ erro: "Não foi possível criar o login: " + erroCriar.message }, 400);
  }

  const { error: erroLinha } = await admin.from("usuarios").insert({
    id: criado.user.id,
    nome,
    numero,
    perfil,
    escola_id: precisaEscola ? escola_id : null,
  });
  if (erroLinha) {
    // desfaz o login criado para não deixar um acesso sem perfil
    await admin.auth.admin.deleteUser(criado.user.id);
    return json({ erro: "Não foi possível salvar o usuário: " + erroLinha.message }, 400);
  }

  return json({ ok: true, id: criado.user.id });
}

async function buscarPorNumero(admin: ReturnType<typeof createClient>, numero: unknown) {
  if (!numeroValido(numero)) return { erro: json({ erro: "Número inválido." }, 400) };
  const { data: alvo, error } = await admin
    .from("usuarios")
    .select("id, ativo")
    .eq("numero", numero)
    .maybeSingle();
  if (error || !alvo) return { erro: json({ erro: "Usuário não encontrado." }, 404) };
  return { alvo };
}

async function redefinirSenha(admin: ReturnType<typeof createClient>, corpo: Record<string, unknown>) {
  const { alvo, erro } = await buscarPorNumero(admin, corpo.numero);
  if (erro) return erro;
  if (!senhaValida(corpo.senha)) {
    return json({ erro: "A senha precisa ter pelo menos 6 letras ou números." }, 400);
  }
  const { error: erroSenha } = await admin.auth.admin.updateUserById(alvo!.id, {
    password: corpo.senha as string,
  });
  if (erroSenha) return json({ erro: "Não foi possível trocar a senha: " + erroSenha.message }, 400);
  return json({ ok: true });
}

async function desativarUsuario(admin: ReturnType<typeof createClient>, corpo: Record<string, unknown>) {
  const { alvo, erro } = await buscarPorNumero(admin, corpo.numero);
  if (erro) return erro;
  const { error: erroBan } = await admin.auth.admin.updateUserById(alvo!.id, {
    ban_duration: "876000h", // bloqueia o login por 100 anos; não apaga nada
  });
  if (erroBan) return json({ erro: "Não foi possível bloquear o login: " + erroBan.message }, 400);
  const { error: erroAtivo } = await admin.from("usuarios").update({ ativo: false }).eq("id", alvo!.id);
  if (erroAtivo) return json({ erro: "Não foi possível desativar: " + erroAtivo.message }, 400);
  return json({ ok: true });
}

async function reativarUsuario(admin: ReturnType<typeof createClient>, corpo: Record<string, unknown>) {
  const { alvo, erro } = await buscarPorNumero(admin, corpo.numero);
  if (erro) return erro;
  const { error: erroBan } = await admin.auth.admin.updateUserById(alvo!.id, { ban_duration: "none" });
  if (erroBan) return json({ erro: "Não foi possível liberar o login: " + erroBan.message }, 400);
  const { error: erroAtivo } = await admin.from("usuarios").update({ ativo: true }).eq("id", alvo!.id);
  if (erroAtivo) return json({ erro: "Não foi possível reativar: " + erroAtivo.message }, 400);
  return json({ ok: true });
}
