--
-- PostgreSQL database dump
--

\restrict gqB5GfZA2shtbssdO1Df86UHFIpTWeYe7rtik6TcHBq3RXfW7g8BWBeYSQPld25

-- Dumped from database version 17.12
-- Dumped by pg_dump version 18.7 (Ubuntu 18.7-1.pgdg26.04+5)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA auth;


--
-- Name: cgd; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA cgd;


--
-- Name: pg_cron; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_cron WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION pg_cron; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_cron IS 'Job scheduler for PostgreSQL';


--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA extensions;


--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql;


--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql_public;


--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA pgbouncer;


--
-- Name: private; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA private;


--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA realtime;


--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA storage;


--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA vault;


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone',
    'recovery_code'
);


--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


--
-- Name: categoria_item; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.categoria_item AS ENUM (
    'alimentacao',
    'limpeza',
    'pedagogico',
    'uso_secretaria_escola'
);


--
-- Name: localidade_escola; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.localidade_escola AS ENUM (
    'curral_de_dentro',
    'maristela',
    'zona_rural'
);


--
-- Name: perfil_usuario; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.perfil_usuario AS ENUM (
    'secretaria',
    'nutricionista',
    'direcao',
    'vice_direcao',
    'auxiliar_secretaria',
    'merendeira'
);


--
-- Name: recurso_origem; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.recurso_origem AS ENUM (
    'pnae',
    'pdde',
    'recurso_proprio',
    'outro'
);


--
-- Name: situacao_inventario; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.situacao_inventario AS ENUM (
    'em_andamento',
    'concluido'
);


--
-- Name: situacao_item_remessa; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.situacao_item_remessa AS ENUM (
    'pendente',
    'recebido',
    'recusado'
);


--
-- Name: situacao_remessa; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.situacao_remessa AS ENUM (
    'pendente',
    'recebida',
    'recebida_com_diferenca',
    'recusada'
);


--
-- Name: tipo_aviso; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tipo_aviso AS ENUM (
    'estoque_baixo',
    'remessa_pendente',
    'diferenca_recebimento',
    'entrada_sem_remessa'
);


--
-- Name: tipo_movimentacao; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tipo_movimentacao AS ENUM (
    'entrada',
    'retirada',
    'devolucao',
    'perda',
    'avaria',
    'vencimento',
    'ajuste_inventario',
    'estorno'
);


--
-- Name: tipo_remessa; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tipo_remessa AS ENUM (
    'remessa',
    'entrada_sem_remessa'
);


--
-- Name: action; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in',
    'like',
    'ilike',
    'is',
    'match',
    'imatch',
    'isdistinct'
);


--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text,
	negate boolean
);


--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: -
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: ag_bloqueado(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.ag_bloqueado(p_func uuid) RETURNS boolean
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select (select count(*) from public.agenda_tentativas where chave = 'ip:' || cgd.ag_ip()
            and criado_em > now() - interval '10 minutes') >= 8
      or (select count(*) from public.agenda_tentativas where chave = 'f:' || coalesce(p_func::text,'?')
            and criado_em > now() - interval '10 minutes') >= 6
$$;


--
-- Name: ag_falha(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.ag_falha(p_func uuid) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  insert into public.agenda_tentativas (chave) values ('ip:' || cgd.ag_ip()), ('f:' || coalesce(p_func::text,'?'));
  delete from public.agenda_tentativas where criado_em < now() - interval '1 day';
$$;


--
-- Name: ag_ident(text, uuid, text); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.ag_ident(p_codigo text, p_func uuid, p_tel text, OUT o_escola uuid, OUT o_erro text) RETURNS record
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $_$
declare v_tel text := cgd.normaliza_tel(p_tel); v_atual text;
begin
  o_escola := cgd.escola_do_codigo(p_codigo);
  if o_escola is null then o_erro := 'Link inválido ou trocado. Peça o link novo na secretaria.'; return; end if;
  if cgd.ag_bloqueado(p_func) then o_erro := 'Muitas tentativas erradas. Aguarde 10 minutos e tente de novo.'; o_escola := null; return; end if;
  if not exists (select 1 from public.funcionarios where id = p_func and escola_id = o_escola and ativo) then
    perform cgd.ag_falha(p_func); o_erro := 'Nome ou telefone não conferem. Confira e tente de novo.'; o_escola := null; return;
  end if;
  if v_tel !~ '^[0-9]{10,11}$' then
    o_erro := 'Digite o telefone com DDD, por exemplo 38 99999-9999.'; o_escola := null; return;
  end if;
  select telefone into v_atual from public.funcionario_contatos where funcionario_id = p_func;
  if v_atual is null then
    -- primeiro acesso: o telefone digitado fica vinculado a este nome
    begin
      insert into public.funcionario_contatos (funcionario_id, escola_id, telefone) values (p_func, o_escola, v_tel);
    exception when unique_violation then
      perform cgd.ag_falha(p_func);
      o_erro := 'Este telefone já está vinculado a outro nome. Confira o nome e o telefone.'; o_escola := null;
    end;
  elsif v_atual <> v_tel then
    perform cgd.ag_falha(p_func);
    o_erro := 'Nome ou telefone não conferem. Confira e tente de novo.'; o_escola := null;
  end if;
end $_$;


--
-- Name: ag_inserir(uuid, uuid, uuid, date, integer, text, uuid, boolean); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.ag_inserir(p_esc uuid, p_equip uuid, p_func uuid, p_data date, p_hor integer, p_origem text, p_por uuid, p_limite boolean) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_eq public.equipamentos%rowtype; v_n int; v_quem text; v_id uuid;
begin
  if p_data is null or p_data < cgd.hoje() or p_data > cgd.hoje() + 7 then
    raise exception 'Escolha uma data de hoje até 7 dias à frente.' using errcode = 'AG001';
  end if;
  if p_hor is null or p_hor not between 1 and 8 then
    raise exception 'Escolha o turno e o horário.' using errcode = 'AG001';
  end if;
  select * into v_eq from public.equipamentos where id = p_equip and escola_id = p_esc and ativo;
  if not found then raise exception 'Equipamento não encontrado ou desativado.' using errcode = 'AG001'; end if;
  if not exists (select 1 from public.funcionarios where id = p_func and escola_id = p_esc and ativo) then
    raise exception 'Servidor não encontrado nesta escola.' using errcode = 'AG001';
  end if;

  perform pg_advisory_xact_lock(hashtextextended('agf' || p_func::text || p_equip::text || p_data::text, 0));
  perform pg_advisory_xact_lock(hashtextextended('ags' || p_equip::text || p_data::text || p_hor::text, 0));

  if exists (select 1 from public.agendamentos where equipamento_id = p_equip and funcionario_id = p_func
                and data = p_data and horario = p_hor and cancelado_em is null) then
    raise exception 'Você já agendou este horário.' using errcode = 'AG001';
  end if;
  if p_limite then
    select count(*) into v_n from public.agendamentos where equipamento_id = p_equip and funcionario_id = p_func
       and data = p_data and cancelado_em is null;
    if v_n >= 2 then
      raise exception 'Você já tem 2 horários de "%" neste dia. É o limite por equipamento.', v_eq.nome using errcode = 'AG001';
    end if;
  end if;
  select count(*), string_agg(f.nome, ', ' order by a.criado_em) into v_n, v_quem
    from public.agendamentos a join public.funcionarios f on f.id = a.funcionario_id
   where a.equipamento_id = p_equip and a.data = p_data and a.horario = p_hor and a.cancelado_em is null;
  if v_n >= v_eq.quantidade then
    raise exception 'Este horário já está agendado por %.', v_quem using errcode = 'AG001';
  end if;

  insert into public.agendamentos (escola_id, equipamento_id, funcionario_id, data, horario, origem, criado_por)
  values (p_esc, p_equip, p_func, p_data, p_hor, p_origem, p_por) returning id into v_id;
  return v_id;
end $$;


--
-- Name: ag_ip(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.ag_ip() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
declare h text;
begin
  h := current_setting('request.headers', true);
  return md5(coalesce(split_part(coalesce((h::json) ->> 'x-forwarded-for',''), ',', 1), '') || 'cgd');
exception when others then return md5('sem-ip');
end $$;


--
-- Name: aviso_visivel(text, uuid, text, uuid, uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.aviso_visivel(p_destino text, p_escola uuid, p_tipo text, p_item uuid, p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select case cgd.meu_perfil()
    when 'secretaria'    then p_destino = 'secretaria'
    when 'nutricionista' then p_destino = 'secretaria'
         and ((p_item is not null and cgd.item_acessivel(p_item))
           or (p_remessa is not null and cgd.remessa_visivel(p_remessa)))
    when 'direcao'       then p_destino = 'escola' and p_escola = cgd.minha_escola()
    when 'vice_direcao'  then p_destino = 'escola' and p_escola = cgd.minha_escola()
    when 'auxiliar_secretaria' then p_destino = 'escola' and p_escola = cgd.minha_escola()
         and p_tipo = 'estoque_baixo'
    when 'merendeira'    then p_destino = 'escola' and p_escola = cgd.minha_escola()
         and p_tipo = 'estoque_baixo' and p_item is not null and cgd.item_acessivel(p_item)
    else false end
$$;


--
-- Name: checar_estoque_baixo(uuid, uuid, numeric); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.checar_estoque_baixo(p_escola uuid, p_item uuid, p_qtd_saida numeric) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_saldo numeric; v_ref numeric; v_pct numeric; v_lim numeric; v_item public.itens%rowtype;
begin
  select coalesce(sum(sinal * quantidade), 0) into v_saldo
    from public.movimentacoes where escola_id = p_escola and item_id = p_item;
  v_ref := cgd.referencia_estoque(p_escola, p_item);
  select coalesce((select percentual_alerta from public.limites_estoque
                    where escola_id = p_escola and item_id = p_item), 30) into v_pct;
  v_lim := v_ref * v_pct / 100;
  if v_ref > 0 and v_saldo <= v_lim and (v_saldo + p_qtd_saida) > v_lim then
    select * into v_item from public.itens where id = p_item;
    insert into public.avisos (escola_id, destino, tipo, item_id, mensagem)
    select p_escola, d, 'estoque_baixo', p_item,
           format('Estoque baixo: %s (restam %s %s).', v_item.nome, trim_scale(v_saldo), v_item.unidade)
    from unnest(array['escola','secretaria']) d
    on conflict do nothing;
  end if;
end $$;


--
-- Name: escola_do_codigo(text); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.escola_do_codigo(p_codigo text) RETURNS uuid
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select escola_id from public.agenda_links where codigo = btrim(coalesce(p_codigo,''))
$$;


--
-- Name: escola_visivel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.escola_visivel(p_escola uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select case cgd.meu_perfil()
    when 'secretaria'    then true
    when 'nutricionista' then true
    when 'direcao'             then p_escola = cgd.minha_escola()
    when 'vice_direcao'        then p_escola = cgd.minha_escola()
    when 'auxiliar_secretaria' then p_escola = cgd.minha_escola()
    when 'merendeira'          then p_escola = cgd.minha_escola()
    when 'auxiliar_biblioteca' then p_escola = cgd.minha_escola()
    when 'bibliotecario'       then p_escola = cgd.minha_escola()
    else false end
$$;


--
-- Name: exigir_perfil(text[], uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.exigir_perfil(p_perfis text[], p_escola uuid DEFAULT NULL::uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_p text := cgd.meu_perfil();
begin
  if v_p is null then
    raise exception 'Acesso não autorizado. Entre novamente no sistema.' using errcode = '42501';
  end if;
  if not (v_p = any (p_perfis)) then
    raise exception 'Seu perfil não tem permissão para esta ação.' using errcode = '42501';
  end if;
  if p_escola is not null and v_p not in ('secretaria','nutricionista')
     and cgd.minha_escola() is distinct from p_escola then
    raise exception 'Esta ação vale só para a sua própria escola.' using errcode = '42501';
  end if;
end $$;


--
-- Name: hoje(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.hoje() RETURNS date
    LANGUAGE sql STABLE
    AS $$
  select (now() at time zone 'America/Sao_Paulo')::date
$$;


--
-- Name: inventario_sme_editavel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.inventario_sme_editavel(p_inventario uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select exists (select 1 from public.inventarios i join public.escolas e on e.id = i.escola_id
                  where i.id = p_inventario and i.situacao = 'em_andamento' and e.tipo = 'sme'
                    and cgd.meu_perfil() in ('recepcionista_sme','secretaria'))
$$;


--
-- Name: item_acessivel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.item_acessivel(p_item uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select case cgd.meu_perfil()
    when 'secretaria'          then true
    when 'direcao'             then true
    when 'vice_direcao'        then true
    when 'auxiliar_secretaria' then true
    when 'nutricionista' then exists (select 1 from public.itens i
                                      where i.id = p_item and i.categoria in ('alimentacao','limpeza'))
    when 'merendeira'    then exists (select 1 from public.itens i
                                      where i.id = p_item and i.categoria = 'alimentacao')
    else false end
$$;


--
-- Name: meu_perfil(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.meu_perfil() RETURNS text
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select perfil from public.usuarios where id = auth.uid() and ativo
$$;


--
-- Name: minha_escola(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.minha_escola() RETURNS uuid
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select escola_id from public.usuarios where id = auth.uid() and ativo
$$;


--
-- Name: normaliza_tel(text); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.normaliza_tel(p text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
  select case when length(d) in (12,13) and d like '55%' then substr(d,3) else d end
    from (select regexp_replace(coalesce(p,''), '[^0-9]', '', 'g') as d) x
$$;


--
-- Name: perfil_biblioteca(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.perfil_biblioteca() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select coalesce(cgd.meu_perfil() in ('auxiliar_biblioteca','bibliotecario','direcao','vice_direcao'), false)
$$;


--
-- Name: pode_anexar_nota(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.pode_anexar_nota(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select p_remessa is not null and cgd.remessa_visivel(p_remessa)
     and exists (select 1 from public.remessas r where r.id = p_remessa and r.situacao <> 'cancelada')
$$;


--
-- Name: recep_le(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.recep_le() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select coalesce(cgd.meu_perfil() = 'recepcionista_sme', false)
$$;


--
-- Name: referencia_estoque(uuid, uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.referencia_estoque(p_escola uuid, p_item uuid) RETURNS numeric
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select coalesce(
    (select l.referencia from public.limites_estoque l
      where l.escola_id = p_escola and l.item_id = p_item and l.referencia is not null),
    (select max(t.s) from (
        select m.registrado_em as quando,
               sum(m.sinal * m.quantidade) over (order by m.registrado_em, m.id) as s
        from public.movimentacoes m
        where m.escola_id = p_escola and m.item_id = p_item) t
      where t.quando >= coalesce((select max(i.concluido_em) from public.inventarios i
                                  where i.escola_id = p_escola and i.situacao = 'concluido'),
                                 '-infinity'::timestamptz)),
    0)
$$;


--
-- Name: remessa_editavel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.remessa_editavel(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select exists (
    select 1 from public.remessas r
    where r.id = p_remessa and r.origem = 'remessa' and r.situacao = 'pendente' and (
         cgd.meu_perfil() = 'secretaria'
      or (cgd.meu_perfil() = 'nutricionista' and r.cadastrada_por = auth.uid())
    ))
$$;


--
-- Name: remessa_sme_visivel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.remessa_sme_visivel(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select exists (select 1 from public.remessas r where r.id = p_remessa
                  and (cgd.sme_visivel(r.escola_id) or cgd.sme_visivel(r.origem_sme_id)))
$$;


--
-- Name: remessa_tem_cat_nutri(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.remessa_tem_cat_nutri(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select exists (select 1 from public.remessa_itens ri join public.itens i on i.id = ri.item_id
                 where ri.remessa_id = p_remessa and i.categoria in ('alimentacao','limpeza'))
$$;


--
-- Name: remessa_visivel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.remessa_visivel(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select exists (
    select 1 from public.remessas r
    where r.id = p_remessa and (
         cgd.meu_perfil() = 'secretaria'
      or (cgd.meu_perfil() = 'nutricionista'
          and (r.cadastrada_por = auth.uid() or cgd.remessa_tem_cat_nutri(r.id)))
      or (cgd.meu_perfil() in ('direcao','vice_direcao') and r.escola_id = cgd.minha_escola())
    ))
$$;


--
-- Name: sme_item_ok(uuid, boolean); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.sme_item_ok(p_item uuid, p_exigir_ativo boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare i public.itens%rowtype;
begin
  select * into i from public.itens where id = p_item;
  if not found then raise exception 'Item não encontrado.'; end if;
  if p_exigir_ativo and not i.ativo then raise exception 'O item "%" está desativado.', i.nome; end if;
  if cgd.meu_perfil() = 'nutricionista' and i.categoria not in ('alimentacao','limpeza') then
    raise exception 'Seu perfil não tem permissão para o item "%".', i.nome using errcode = '42501';
  end if;
end $$;


--
-- Name: sme_resolver(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.sme_resolver(p_sme uuid) RETURNS uuid
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_p text := cgd.meu_perfil(); v_id uuid; v_n int;
begin
  if v_p is null then raise exception 'Acesso não autorizado. Entre novamente no sistema.' using errcode = '42501'; end if;
  if v_p in ('secretaria','nutricionista','recepcionista_sme') then
    if p_sme is not null then v_id := p_sme;
    else
      select count(*), (array_agg(id))[1] into v_n, v_id from public.escolas where tipo = 'sme' and ativa;
      if v_n <> 1 then raise exception 'Escolha qual SME usar.'; end if;
    end if;
  else
    raise exception 'Seu perfil não tem permissão para esta ação.' using errcode = '42501';
  end if;
  if not exists (select 1 from public.escolas where id = v_id and tipo = 'sme' and ativa) then
    raise exception 'SME não encontrada ou desativada.';
  end if;
  return v_id;
end $$;


--
-- Name: sme_sala(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.sme_sala(p_sme uuid) RETURNS uuid
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sala uuid;
begin
  select id into v_sala from public.salas where escola_id = p_sme and ativa order by criado_em, id limit 1;
  if v_sala is null then raise exception 'A SME ainda não tem almoxarifado cadastrado.'; end if;
  return v_sala;
end $$;


--
-- Name: sme_visivel(uuid); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.sme_visivel(p_escola uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select coalesce(cgd.meu_perfil() = 'recepcionista_sme' and p_escola is not null
         and exists (select 1 from public.escolas e where e.id = p_escola and e.tipo = 'sme'), false)
$$;


--
-- Name: t_auditar(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_auditar() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_j jsonb; v_antes jsonb; v_depois jsonb; v_esc uuid;
begin
  if tg_op = 'INSERT' then
    v_depois := to_jsonb(new); v_j := v_depois;
  elsif tg_op = 'UPDATE' then
    v_antes := to_jsonb(old); v_depois := to_jsonb(new); v_j := v_depois;
    if v_antes = v_depois then return null; end if;
  else
    v_antes := to_jsonb(old); v_j := v_antes;
  end if;

  if tg_table_name = 'escolas' then
    v_esc := (v_j ->> 'id')::uuid;
  else
    v_esc := nullif(v_j ->> 'escola_id', '')::uuid;
  end if;
  if v_esc is null and tg_table_name = 'remessa_itens' then
    select escola_id into v_esc from public.remessas where id = (v_j ->> 'remessa_id')::uuid;
  elsif v_esc is null and tg_table_name = 'inventario_itens' then
    select escola_id into v_esc from public.inventarios where id = (v_j ->> 'inventario_id')::uuid;
  end if;

  insert into public.registro_alteracoes (tabela, registro_id, operacao, escola_id, antes, depois, feito_por)
  values (tg_table_name, nullif(v_j ->> 'id', '')::uuid, tg_op, v_esc, v_antes, v_depois, auth.uid());
  return null;
end $$;


--
-- Name: t_aviso_lido(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_aviso_lido() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  if new.lido and not old.lido then
    new.lido_por := auth.uid();
    new.lido_em  := now();
  elsif old.lido and not new.lido then
    raise exception 'Aviso lido não volta a ser não lido.';
  end if;
  return new;
end $$;


--
-- Name: t_bloquear_alteracao(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_bloquear_alteracao() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  raise exception 'Registros não são alterados nem apagados. Para corrigir, use o estorno.';
end $$;


--
-- Name: t_ii_antes_insert(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_ii_antes_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_inv public.inventarios%rowtype;
begin
  select * into v_inv from public.inventarios where id = new.inventario_id;
  if not found or v_inv.situacao <> 'em_andamento' then
    raise exception 'Este inventário não está em andamento.';
  end if;
  if not exists (select 1 from public.salas where id = new.sala_id and escola_id = v_inv.escola_id) then
    raise exception 'A sala não pertence à escola do inventário.';
  end if;
  select coalesce(sum(sinal * quantidade), 0) into new.qtd_sistema
    from public.movimentacoes where sala_id = new.sala_id and item_id = new.item_id;
  new.diferenca := null;
  return new;
end $$;


--
-- Name: t_mov_antes_insert(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_mov_antes_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_orig public.movimentacoes%rowtype; v_dev numeric; v_saldo numeric;
begin
  select escola_id into new.escola_id from public.salas where id = new.sala_id;
  if new.escola_id is null then
    raise exception 'Sala não encontrada.';
  end if;

  new.registrado_em  := clock_timestamp();
  new.registrado_por := coalesce(auth.uid(), new.registrado_por);

  new.sinal := case new.tipo
    when 'entrada' then 1 when 'devolucao' then 1
    when 'retirada' then -1 when 'perda' then -1 when 'avaria' then -1 when 'vencimento' then -1
    else new.sinal end;

  if new.data_fato is null then new.data_fato := cgd.hoje(); end if;
  if new.data_fato > cgd.hoje() then
    raise exception 'A data do fato não pode ser futura.';
  end if;
  if new.data_fato < cgd.hoje() - 7 then
    raise exception 'Lançamento retroativo é permitido só até 7 dias.';
  end if;

  -- merendeira lança consumo da merenda: retirada sem funcionário
  if new.tipo = 'retirada' and cgd.meu_perfil() = 'merendeira' then
    new.consumo_merenda := true;
    new.funcionario_id  := null;
  end if;

  if new.tipo = 'devolucao' then
    perform pg_advisory_xact_lock(hashtextextended('dev' || new.origem_id::text, 0));
    select * into v_orig from public.movimentacoes where id = new.origem_id;
    if not found or v_orig.tipo <> 'retirada' then
      raise exception 'A devolução precisa estar ligada a uma retirada.';
    end if;
    if v_orig.escola_id <> new.escola_id or v_orig.item_id <> new.item_id then
      raise exception 'A devolução deve ser do mesmo item e da mesma escola da retirada.';
    end if;
    if exists (select 1 from public.movimentacoes where estorna_id = v_orig.id) then
      raise exception 'Esta retirada foi estornada e não aceita devolução.';
    end if;
    select coalesce(sum(d.quantidade), 0) into v_dev
      from public.movimentacoes d
     where d.origem_id = v_orig.id and d.tipo = 'devolucao'
       and not exists (select 1 from public.movimentacoes e where e.estorna_id = d.id);
    if v_dev + new.quantidade > v_orig.quantidade then
      raise exception 'Devolução maior que o retirado (retirado %, já devolvido %).',
        trim_scale(v_orig.quantidade), trim_scale(v_dev);
    end if;
    new.funcionario_id := v_orig.funcionario_id;
  end if;

  -- estoque não fica negativo (por sala e item)
  if new.sinal = -1 then
    perform pg_advisory_xact_lock(hashtextextended(new.sala_id::text || new.item_id::text, 0));
    select coalesce(sum(sinal * quantidade), 0) into v_saldo
      from public.movimentacoes where sala_id = new.sala_id and item_id = new.item_id;
    if v_saldo < new.quantidade then
      raise exception 'Saldo insuficiente: há % em estoque nesta sala.', trim_scale(v_saldo);
    end if;
  end if;
  return new;
end $$;


--
-- Name: t_mov_depois_insert(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_mov_depois_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
begin
  if new.sinal = -1 then
    perform cgd.checar_estoque_baixo(new.escola_id, new.item_id, new.quantidade);
  end if;
  return null;
end $$;


--
-- Name: t_mov_sme_regras(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_mov_sme_regras() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
begin
  if new.tipo = 'estorno' and exists (select 1 from public.movimentacoes o where o.id = new.estorna_id and o.tipo = 'envio') then
    raise exception 'Envio à escola não se estorna. Cancele a remessa na tela de remessas.';
  end if;
  return new;
end $$;


--
-- Name: t_remessa_sme_retorno(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_remessa_sme_retorno() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare r record; v_volta numeric; v_motivo text;
begin
  if new.origem_sme_id is null or old.situacao <> 'pendente'
     or new.situacao not in ('recebida','recebida_com_diferenca','recusada','cancelada') then
    return null;
  end if;
  v_motivo := format('Retorno à SME: remessa nº %s %s.', new.numero,
                case new.situacao when 'cancelada' then 'cancelada' when 'recusada' then 'recusada pela escola'
                                  else 'recebida com diferença' end);
  for r in
    select ri.id as ri_id, ri.item_id, ri.qtd_enviada, coalesce(ri.qtd_recebida, 0) as recebida, m.sala_id
      from public.remessa_itens ri
      join public.movimentacoes m on m.remessa_item_id = ri.id and m.tipo = 'envio'
     where ri.remessa_id = new.id
  loop
    v_volta := r.qtd_enviada - r.recebida;
    if v_volta > 0 then
      insert into public.movimentacoes (tipo, sala_id, item_id, quantidade, remessa_id, remessa_item_id, motivo)
      values ('entrada', r.sala_id, r.item_id, v_volta, new.id, r.ri_id, v_motivo);
    end if;
  end loop;
  return null;
end $$;


--
-- Name: t_ri_antes_insert(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_ri_antes_insert() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  new.qtd_enviada_original := new.qtd_enviada;
  return new;
end $$;


--
-- Name: t_ri_sme_travar(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_ri_sme_travar() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sme uuid;
begin
  select origem_sme_id into v_sme from public.remessas where id = coalesce(new.remessa_id, old.remessa_id);
  if v_sme is not null then
    if tg_op = 'UPDATE' and new.qtd_enviada = old.qtd_enviada and new.item_id = old.item_id and new.remessa_id = old.remessa_id then
      return new;
    end if;
    raise exception 'Remessa que saiu da SME não muda item nem quantidade. Cancele a remessa e faça outra.';
  end if;
  return coalesce(new, old);
end $$;


--
-- Name: t_usuario_sme(); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.t_usuario_sme() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'public', 'pg_temp'
    AS $$
begin
  if new.escola_id is not null and exists (select 1 from public.escolas where id = new.escola_id and tipo = 'sme') then
    raise exception 'Nenhum usuário fica ligado à SME: Secretaria, Nutricionista e Recepcionista da SME não têm escola.';
  end if;
  return new;
end $$;


--
-- Name: uuid_ou_null(text); Type: FUNCTION; Schema: cgd; Owner: -
--

CREATE FUNCTION cgd.uuid_ou_null(p text) RETURNS uuid
    LANGUAGE sql IMMUTABLE
    AS $_$
  select case when p ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
              then p::uuid end
$_$;


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
    revoke trigger on cron.job_run_details from postgres;
  END IF;
END;
$$;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
begin
    if not exists (
        select 1
        from pg_catalog.pg_event_trigger_ddl_commands() ev
        join pg_catalog.pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_graphql'
    ) then
        return;
    end if;

    drop function if exists graphql_public.graphql;
    create or replace function graphql_public.graphql(
        "operationName" text default null,
        query text default null,
        variables jsonb default null,
        extensions jsonb default null
    )
        returns jsonb
        language sql
    as $$
        select graphql.resolve(
            query := query,
            variables := coalesce(variables, '{}'),
            "operationName" := "operationName",
            extensions := extensions
        );
    $$;

    -- Attach the wrapper to the extension so DROP EXTENSION cascades to it,
    -- which in turn triggers set_graphql_placeholder to reinstall the "not enabled" stub.
    alter extension pg_graphql add function graphql_public.graphql(text, text, jsonb, jsonb);

    grant usage on schema graphql to postgres, anon, authenticated, service_role;
    grant execute on function graphql.resolve to postgres, anon, authenticated, service_role;
    grant usage on schema graphql to postgres with grant option;
    grant usage on schema graphql_public to postgres with grant option;
end;
$_$;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8.0', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
  cmd record;
  obj_schema text;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    -- triggers and rules have no schema of their own (schema_name is NULL),
    -- so use the schema of the table they belong to
    obj_schema := CASE
      WHEN cmd.object_type IN ('trigger', 'rule')
        THEN (pg_identify_object_as_address(cmd.classid, cmd.objid, cmd.objsubid)).object_names[1]
      ELSE cmd.schema_name
    END;

    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    -- also exclude any objects inside Supabase schemas
    AND COALESCE(obj_schema, '') NOT IN ('pg_temp', 'auth', 'realtime', '_realtime', 'storage')
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
  obj record;
  obj_schema text;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    -- triggers and rules have no schema of their own (schema_name is NULL),
    -- so use the schema of the table they belonged to
    obj_schema := CASE
      WHEN obj.object_type IN ('trigger', 'rule') THEN obj.address_names[1]
      ELSE obj.schema_name
    END;

    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    -- also exclude any objects inside Supabase schemas
    AND COALESCE(obj_schema, '') NOT IN ('pg_temp', 'auth', 'realtime', '_realtime', 'storage')
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
            set search_path to ''
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: -
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: -
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


--
-- Name: avaliar_estoque_baixo(uuid, uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.avaliar_estoque_baixo(p_escola uuid, p_item uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare v record;
begin
  select e.categoria, e.estoque_baixo into v
  from public.v_estoque_item_escola e where e.escola_id = p_escola and e.item_id = p_item;
  if not found then return; end if;
  if v.estoque_baixo then
    insert into public.avisos (tipo, escola_id, item_id, destinatario_id)
    select 'estoque_baixo'::public.tipo_aviso, p_escola, p_item, u.id
    from public.usuarios u
    where u.ativo and (
      u.perfil = 'secretaria'
      or (u.perfil in ('direcao','vice_direcao') and u.escola_id = p_escola)
      or (u.perfil = 'nutricionista' and v.categoria in ('alimentacao','limpeza')))
    on conflict do nothing;
  else
    update public.avisos set resolvido_em = now()
    where tipo = 'estoque_baixo' and escola_id = p_escola and item_id = p_item and resolvido_em is null;
  end if;
end $$;


--
-- Name: categoria_do_item(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.categoria_do_item(p_item uuid) RETURNS public.categoria_item
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select i.categoria from public.itens i where i.id = p_item
$$;


--
-- Name: escola_atual(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.escola_atual() RETURNS uuid
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select u.escola_id from public.usuarios u where u.id = (select auth.uid()) and u.ativo
$$;


--
-- Name: escola_do_registro(text, jsonb); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.escola_do_registro(p_tabela text, j jsonb) RETURNS uuid
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select case p_tabela
    when 'escolas' then (j ->> 'id')::uuid
    when 'remessas' then (j ->> 'escola_destino_id')::uuid
    when 'itens_remessa' then (select r.escola_destino_id from public.remessas r where r.id = (j ->> 'remessa_id')::uuid)
    when 'inventario_itens' then (select i.escola_id from public.inventarios i where i.id = (j ->> 'inventario_id')::uuid)
    when 'itens' then null
    when 'copias_dados' then null
    else (j ->> 'escola_id')::uuid
  end
$$;


--
-- Name: exigir_perfil(public.perfil_usuario[]); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.exigir_perfil(VARIADIC p_perfis public.perfil_usuario[]) RETURNS public.perfil_usuario
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare v public.perfil_usuario := private.perfil_atual();
begin
  if v is null or not (v = any (p_perfis)) then
    raise exception 'Seu perfil não tem permissão para esta ação.' using errcode = '42501';
  end if;
  return v;
end $$;


--
-- Name: hoje(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.hoje() RETURNS date
    LANGUAGE sql STABLE
    SET search_path TO ''
    AS $$
  select (now() at time zone 'America/Sao_Paulo')::date
$$;


--
-- Name: inventario_editavel(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.inventario_editavel(p_inventario uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1 from public.inventarios i
    where i.id = p_inventario and i.situacao = 'em_andamento'
      and private.perfil_em('direcao','vice_direcao')
      and i.escola_id = private.escola_atual())
$$;


--
-- Name: perfil_atual(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.perfil_atual() RETURNS public.perfil_usuario
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select u.perfil from public.usuarios u where u.id = (select auth.uid()) and u.ativo
$$;


--
-- Name: perfil_em(public.perfil_usuario[]); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.perfil_em(VARIADIC p_perfis public.perfil_usuario[]) RETURNS boolean
    LANGUAGE sql STABLE
    SET search_path TO ''
    AS $$
  select coalesce(private.perfil_atual() = any (p_perfis), false)
$$;


--
-- Name: pode_anexar_nota(text); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.pode_anexar_nota(p_pasta text) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1 from public.remessas r
    where r.id::text = p_pasta and (
      private.perfil_em('secretaria')
      or (private.perfil_em('nutricionista') and r.tipo = 'remessa'
          and private.remessa_so_categorias_nutri(r.id))
      or (private.perfil_em('direcao','vice_direcao') and r.tipo = 'entrada_sem_remessa'
          and r.validada_em is null and r.escola_destino_id = private.escola_atual())))
$$;


--
-- Name: pode_ver_categoria(public.categoria_item); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.pode_ver_categoria(p_cat public.categoria_item) RETURNS boolean
    LANGUAGE sql STABLE
    SET search_path TO ''
    AS $$
  select case
    when private.perfil_em('secretaria','direcao','vice_direcao','auxiliar_secretaria') then true
    when private.perfil_em('nutricionista') then p_cat in ('alimentacao','limpeza')
    when private.perfil_em('merendeira') then p_cat = 'alimentacao'
    else false
  end
$$;


--
-- Name: pode_ver_escola(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.pode_ver_escola(p_escola uuid) RETURNS boolean
    LANGUAGE sql STABLE
    SET search_path TO ''
    AS $$
  select case
    when private.perfil_em('secretaria','nutricionista') then true
    when private.perfil_atual() is null then false
    else private.escola_atual() = p_escola
  end
$$;


--
-- Name: remessa_editavel(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.remessa_editavel(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1 from public.remessas r
    where r.id = p_remessa and r.tipo = 'remessa' and r.situacao = 'pendente'
      and (private.perfil_em('secretaria')
           or (private.perfil_em('nutricionista') and private.remessa_so_categorias_nutri(r.id))))
$$;


--
-- Name: remessa_so_categorias_nutri(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.remessa_so_categorias_nutri(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select not exists (
    select 1 from public.itens_remessa ir join public.itens i on i.id = ir.item_id
    where ir.remessa_id = p_remessa and i.categoria not in ('alimentacao','limpeza'))
$$;


--
-- Name: remessa_tem_categoria_nutri(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.remessa_tem_categoria_nutri(p_remessa uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1 from public.itens_remessa ir join public.itens i on i.id = ir.item_id
    where ir.remessa_id = p_remessa and i.categoria in ('alimentacao','limpeza'))
$$;


--
-- Name: saldo_sala_item(uuid, uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.saldo_sala_item(p_sala uuid, p_item uuid) RETURNS numeric
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select coalesce(sum(m.quantidade * m.sentido), 0)
  from public.movimentacoes m where m.sala_id = p_sala and m.item_id = p_item
$$;


--
-- Name: trg_auditoria(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_auditoria() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  v_new jsonb := to_jsonb(new);
  v_old jsonb;
  v_campos text[];
  v_antes jsonb;
  v_depois jsonb;
  v_id text;
begin
  if tg_op = 'UPDATE' then
    v_old := to_jsonb(old);
    select array_agg(n.key order by n.key),
           jsonb_object_agg(n.key, v_old -> n.key),
           jsonb_object_agg(n.key, n.value)
      into v_campos, v_antes, v_depois
    from jsonb_each(v_new) n
    where (v_old -> n.key) is distinct from n.value;
    if v_campos is null then return null; end if;
  else
    v_depois := v_new;
  end if;
  v_id := coalesce(v_new ->> 'id', (v_new ->> 'escola_id') || ':' || (v_new ->> 'item_id'));
  insert into public.registro_alteracoes
    (tabela, registro_id, operacao, escola_id, usuario_id, campos_alterados, valor_antes, valor_depois)
  values
    (tg_table_name, v_id, tg_op, private.escola_do_registro(tg_table_name, v_new),
     auth.uid(), v_campos, v_antes, v_depois);
  return null;
end $$;


--
-- Name: trg_bloquear_delete(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_bloquear_delete() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  raise exception 'Nada é apagado no CGD. Para corrigir, use estorno ou desative o cadastro.' using errcode = '42501';
end $$;


--
-- Name: trg_bloquear_truncate(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_bloquear_truncate() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  raise exception 'Operação bloqueada: os registros ficam guardados por no mínimo 3 anos.' using errcode = '42501';
end $$;


--
-- Name: trg_bloquear_update(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_bloquear_update() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  raise exception 'Este registro não pode ser editado. Corrija por estorno.' using errcode = '42501';
end $$;


--
-- Name: trg_inv_itens_before_insert(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_inv_itens_before_insert() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
declare v_inv public.inventarios%rowtype;
begin
  select * into v_inv from public.inventarios where id = new.inventario_id;
  if not found or v_inv.situacao <> 'em_andamento' then
    raise exception 'Inventário inexistente ou já concluído.';
  end if;
  if not exists (select 1 from public.salas s where s.id = new.sala_id and s.escola_id = v_inv.escola_id) then
    raise exception 'Sala de outra escola.';
  end if;
  new.quantidade_sistema := private.saldo_sala_item(new.sala_id, new.item_id);
  new.diferenca := null;
  return new;
end $$;


--
-- Name: trg_itens_remessa_before_insert(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_itens_remessa_before_insert() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if current_user in ('authenticated','anon') then
    new.situacao := 'pendente'; new.quantidade_recebida := null; new.sala_id := null; new.motivo := null;
    new.quantidade_enviada_original := null;
  end if;
  if not exists (select 1 from public.itens i where i.id = new.item_id and i.ativo) then
    raise exception 'Item inexistente ou desativado.';
  end if;
  return new;
end $$;


--
-- Name: trg_itens_remessa_before_update(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_itens_remessa_before_update() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if current_user in ('authenticated','anon') then
    if (new.remessa_id, new.situacao, new.quantidade_recebida, new.sala_id, new.motivo,
        new.quantidade_enviada_original)
       is distinct from (old.remessa_id, old.situacao, old.quantidade_recebida, old.sala_id, old.motivo,
        old.quantidade_enviada_original) then
      raise exception 'O recebimento só é registrado pela direção, na conferência.';
    end if;
    -- correção da quantidade enviada: guarda o valor original na primeira correção
    if new.quantidade_enviada is distinct from old.quantidade_enviada then
      new.quantidade_enviada_original := coalesce(old.quantidade_enviada_original, old.quantidade_enviada);
    end if;
  end if;
  return new;
end $$;


--
-- Name: trg_mov_after_insert(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_mov_after_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform private.avaliar_estoque_baixo(new.escola_id, new.item_id);
  return null;
end $$;


--
-- Name: trg_mov_before_insert(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_mov_before_insert() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
declare
  v_cliente    boolean := current_user in ('authenticated','anon');
  v_sala_ativa boolean;
  v_cat        public.categoria_item;
  v_item_ativo boolean;
  v_orig       public.movimentacoes%rowtype;
  v_devolvido  numeric;
  v_saldo      numeric;
begin
  select s.escola_id, s.ativa into new.escola_id, v_sala_ativa from public.salas s where s.id = new.sala_id;
  if new.escola_id is null then raise exception 'Sala inexistente ou sem acesso.'; end if;
  select i.categoria, i.ativo into v_cat, v_item_ativo from public.itens i where i.id = new.item_id;
  if v_cat is null then raise exception 'Item inexistente.'; end if;
  if new.tipo not in ('estorno','ajuste_inventario') and not (v_sala_ativa and v_item_ativo) then
    raise exception 'Sala ou item desativado.';
  end if;

  new.registrado_em := now();
  new.data_fato := coalesce(new.data_fato, private.hoje());
  if new.data_fato > private.hoje() then raise exception 'A data do fato não pode estar no futuro.'; end if;
  -- lançamento retroativo: no máximo 7 dias (escola que anotou no caderno e lança depois)
  if new.data_fato < private.hoje() - 7 then
    raise exception 'A data do fato não pode ser anterior a 7 dias. Procure a Secretaria para registrar.';
  end if;

  if v_cliente then
    new.lancado_por := auth.uid();
    if new.tipo not in ('retirada','devolucao','perda','avaria','vencimento') then
      raise exception 'Este tipo de lançamento só é feito pelas funções do sistema.' using errcode = '42501';
    end if;
    new.sentido := case when new.tipo = 'devolucao' then 1 else -1 end;
    new.remessa_id := null; new.item_remessa_id := null;
    new.inventario_id := null; new.estorno_de_id := null;
    if new.tipo <> 'devolucao' then new.retirada_origem_id := null; end if;
  end if;
  new.lancado_por := coalesce(new.lancado_por, auth.uid());

  if new.tipo = 'retirada' then
    if v_cliente and private.perfil_em('merendeira') then
      -- consumo diário da merenda: sem funcionário, só alimentação
      if v_cat <> 'alimentacao' then
        raise exception 'A merendeira lança apenas o consumo de alimentos da merenda.';
      end if;
      new.funcionario_id := null;
    else
      if new.funcionario_id is null then raise exception 'Informe o funcionário que retirou o material.'; end if;
      if not exists (select 1 from public.funcionarios f
                     where f.id = new.funcionario_id and f.escola_id = new.escola_id and f.ativo) then
        raise exception 'Funcionário inválido, inativo ou de outra escola.';
      end if;
    end if;
  elsif new.tipo = 'devolucao' then
    select * into v_orig from public.movimentacoes where id = new.retirada_origem_id;
    if not found or v_orig.tipo <> 'retirada' then
      raise exception 'A devolução precisa estar ligada a uma retirada.';
    end if;
    if v_orig.sala_id <> new.sala_id or v_orig.item_id <> new.item_id then
      raise exception 'Sala e item da devolução devem ser os da retirada.';
    end if;
    perform pg_advisory_xact_lock(hashtextextended(v_orig.id::text, 0));
    if exists (select 1 from public.movimentacoes e where e.estorno_de_id = v_orig.id) then
      raise exception 'Esta retirada foi estornada.';
    end if;
    select coalesce(sum(d.quantidade), 0) into v_devolvido
    from public.movimentacoes d
    where d.retirada_origem_id = v_orig.id and d.tipo = 'devolucao'
      and not exists (select 1 from public.movimentacoes e where e.estorno_de_id = d.id);
    if new.quantidade > v_orig.quantidade - v_devolvido then
      raise exception 'Devolução maior que o retirado (restam % a devolver).', v_orig.quantidade - v_devolvido;
    end if;
    new.funcionario_id := v_orig.funcionario_id;
  end if;

  -- o estoque nunca fica negativo
  if new.sentido = -1 then
    perform pg_advisory_xact_lock(hashtextextended(new.sala_id::text || ':' || new.item_id::text, 0));
    v_saldo := private.saldo_sala_item(new.sala_id, new.item_id);
    if v_saldo < new.quantidade then
      raise exception 'Saldo insuficiente: há % na sala e o lançamento pede %.', v_saldo, new.quantidade
        using errcode = 'P0001';
    end if;
  end if;
  return new;
end $$;


--
-- Name: trg_ref_after(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_ref_after() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform private.avaliar_estoque_baixo(new.escola_id, new.item_id);
  return null;
end $$;


--
-- Name: trg_ref_before(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_ref_before() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  new.definida_por := coalesce(auth.uid(), new.definida_por);
  new.definida_em := now();
  return new;
end $$;


--
-- Name: trg_remessas_before_insert(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_remessas_before_insert() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if current_user in ('authenticated','anon') then
    new.tipo := 'remessa'; new.situacao := 'pendente';
    new.cadastrada_por := auth.uid(); new.criada_em := now();
    new.nota_path := null;
    new.recebida_por := null; new.recebida_em := null; new.data_recebimento := null;
    new.acompanhante_id := null; new.validada_por := null; new.validada_em := null;
  end if;
  if not exists (select 1 from public.escolas e where e.id = new.escola_destino_id and e.ativa) then
    raise exception 'Escola de destino inválida ou desativada.';
  end if;
  return new;
end $$;


--
-- Name: trg_remessas_before_update(); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.trg_remessas_before_update() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if current_user in ('authenticated','anon') then
    if old.situacao <> 'pendente' then
      raise exception 'Remessa já conferida não pode ser editada. Corrija por estorno e nova remessa.';
    end if;
    if (new.id, new.numero, new.tipo, new.cadastrada_por, new.criada_em, new.situacao, new.nota_path,
        new.recebida_por, new.recebida_em, new.data_recebimento, new.acompanhante_id,
        new.validada_por, new.validada_em)
       is distinct from
       (old.id, old.numero, old.tipo, old.cadastrada_por, old.criada_em, old.situacao, old.nota_path,
        old.recebida_por, old.recebida_em, old.data_recebimento, old.acompanhante_id,
        old.validada_por, old.validada_em) then
      raise exception 'Este campo só muda pelas funções do sistema.';
    end if;
  end if;
  if new.escola_destino_id is distinct from old.escola_destino_id
     and not exists (select 1 from public.escolas e where e.id = new.escola_destino_id and e.ativa) then
    raise exception 'Escola de destino inválida ou desativada.';
  end if;
  return new;
end $$;


--
-- Name: ultimo_inventario_em(uuid); Type: FUNCTION; Schema: private; Owner: -
--

CREATE FUNCTION private.ultimo_inventario_em(p_escola uuid) RETURNS timestamp with time zone
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select max(i.concluido_em) from public.inventarios i
  where i.escola_id = p_escola and i.situacao = 'concluido'
$$;


--
-- Name: agenda_link_codigo(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agenda_link_codigo(p_escola uuid) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare c text;
begin
  perform cgd.exigir_perfil(array['auxiliar_secretaria','vice_direcao','direcao'], p_escola);
  insert into public.agenda_links (escola_id) values (p_escola) on conflict (escola_id) do nothing;
  select codigo into c from public.agenda_links where escola_id = p_escola;
  return c;
end $$;


--
-- Name: agenda_pub_cancelar(text, uuid, text, uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agenda_pub_cancelar(p_codigo text, p_func uuid, p_tel text, p_id uuid) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare i record; n int;
begin
  select * into i from cgd.ag_ident(p_codigo, p_func, p_tel);
  if i.o_escola is null then return jsonb_build_object('ok', false, 'erro', i.o_erro); end if;
  update public.agendamentos set cancelado_em = now(), cancelado_pelo_professor = true,
         cancelado_motivo = 'Cancelado pelo professor'
   where id = p_id and funcionario_id = p_func and escola_id = i.o_escola and cancelado_em is null and data >= cgd.hoje();
  get diagnostics n = row_count;
  if n = 0 then return jsonb_build_object('ok', false, 'erro', 'Agendamento não encontrado ou já cancelado.'); end if;
  return jsonb_build_object('ok', true);
end $$;


--
-- Name: agenda_pub_criar(text, uuid, text, uuid, date, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agenda_pub_criar(p_codigo text, p_func uuid, p_tel text, p_equip uuid, p_data date, p_hor integer) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare i record; v_id uuid;
begin
  select * into i from cgd.ag_ident(p_codigo, p_func, p_tel);
  if i.o_escola is null then return jsonb_build_object('ok', false, 'erro', i.o_erro); end if;
  begin
    v_id := cgd.ag_inserir(i.o_escola, p_equip, p_func, p_data, p_hor, 'link', null, true);
  exception when sqlstate 'AG001' then
    return jsonb_build_object('ok', false, 'erro', sqlerrm);
  end;
  return jsonb_build_object('ok', true, 'id', v_id);
end $$;


--
-- Name: agenda_pub_grade(text, date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agenda_pub_grade(p_codigo text, p_data date) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_esc uuid; v_nome text; v_eq jsonb; v_sv jsonb;
begin
  v_esc := cgd.escola_do_codigo(p_codigo);
  if v_esc is null then return jsonb_build_object('ok', false, 'erro', 'Link inválido ou trocado. Peça o link novo na secretaria.'); end if;
  if p_data is null or p_data < cgd.hoje() or p_data > cgd.hoje() + 7 then
    return jsonb_build_object('ok', false, 'erro', 'Escolha uma data de hoje até 7 dias à frente.');
  end if;
  select nome into v_nome from public.escolas where id = v_esc;
  select coalesce(jsonb_agg(jsonb_build_object('id', e.id, 'nome', e.nome, 'quantidade', e.quantidade,
      'slots', (select jsonb_agg(jsonb_build_object('h', h,
          'livres', greatest(e.quantidade - coalesce(r.n, 0), 0),
          'quem', coalesce(r.quem, '[]'::jsonb)) order by h)
         from generate_series(1,8) h
         left join lateral (select count(*)::int n,
                    jsonb_agg(jsonb_build_object('id', f.id, 'nome', f.nome) order by a.criado_em) quem
               from public.agendamentos a join public.funcionarios f on f.id = a.funcionario_id
              where a.equipamento_id = e.id and a.data = p_data and a.horario = h and a.cancelado_em is null) r on true)
    ) order by lower(e.nome)), '[]'::jsonb) into v_eq
    from public.equipamentos e where e.escola_id = v_esc and e.ativo;
  select coalesce(jsonb_agg(jsonb_build_object('id', f.id, 'nome', f.nome) order by f.nome), '[]'::jsonb) into v_sv
    from public.funcionarios f
   where f.escola_id = v_esc and f.ativo;
  return jsonb_build_object('ok', true, 'escola', v_nome, 'data', p_data, 'hoje', cgd.hoje(),
                            'equipamentos', v_eq, 'servidores', v_sv);
end $$;


--
-- Name: agenda_pub_meus(text, uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agenda_pub_meus(p_codigo text, p_func uuid, p_tel text) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare i record;
begin
  select * into i from cgd.ag_ident(p_codigo, p_func, p_tel);
  if i.o_escola is null then return jsonb_build_object('ok', false, 'erro', i.o_erro); end if;
  return jsonb_build_object('ok', true, 'itens', coalesce((
    select jsonb_agg(jsonb_build_object('id', a.id, 'data', a.data, 'horario', a.horario, 'equipamento', e.nome)
                     order by a.data, a.horario, e.nome)
      from public.agendamentos a join public.equipamentos e on e.id = a.equipamento_id
     where a.funcionario_id = p_func and a.escola_id = i.o_escola and a.cancelado_em is null and a.data >= cgd.hoje()), '[]'::jsonb));
end $$;


--
-- Name: agenda_trocar_link(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agenda_trocar_link(p_escola uuid) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare c text;
begin
  perform cgd.exigir_perfil(array['vice_direcao','direcao'], p_escola);
  insert into public.agenda_links (escola_id) values (p_escola)
  on conflict (escola_id) do update set codigo = substr(replace(gen_random_uuid()::text,'-',''),1,20), trocado_em = now();
  select codigo into c from public.agenda_links where escola_id = p_escola;
  return c;
end $$;


--
-- Name: agendar_balcao(uuid, uuid, date, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.agendar_balcao(p_equip uuid, p_func uuid, p_data date, p_hor integer) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_esc uuid;
begin
  select escola_id into v_esc from public.equipamentos where id = p_equip;
  if v_esc is null then raise exception 'Equipamento não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_secretaria','vice_direcao','direcao'], v_esc);
  begin
    return cgd.ag_inserir(v_esc, p_equip, p_func, p_data, p_hor, 'balcao', auth.uid(), false);
  exception when sqlstate 'AG001' then raise exception '%', sqlerrm;
  end;
end $$;


--
-- Name: anexar_nota(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.anexar_nota(p_remessa_id uuid, p_path text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
begin
  perform cgd.exigir_perfil(array['secretaria','nutricionista','direcao','vice_direcao']);
  if not cgd.pode_anexar_nota(p_remessa_id) then
    raise exception 'Você não pode anexar nota a esta remessa.' using errcode = '42501';
  end if;
  if p_path is null or left(p_path, 37) <> p_remessa_id::text || '/' then
    raise exception 'O arquivo deve estar na pasta da remessa.';
  end if;
  if not exists (select 1 from storage.objects where bucket_id = 'notas-fiscais' and name = p_path) then
    raise exception 'Arquivo não encontrado. Envie o arquivo antes de anexar.';
  end if;
  update public.remessas set nota_path = p_path, nota_anexada_por = auth.uid(), nota_anexada_em = now()
   where id = p_remessa_id;
end $$;


--
-- Name: apagar_livro(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.apagar_livro(p_livro uuid) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare l public.livros%rowtype;
begin
  select * into l from public.livros where id = p_livro for update;
  if not found then raise exception 'Livro não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_biblioteca','bibliotecario','direcao','vice_direcao'], l.escola_id);
  if exists (select 1 from public.emprestimos where livro_id = l.id) then
    raise exception 'Este livro já teve empréstimo e não pode ser apagado, para o histórico continuar correto. Use "Corrigir dados" para ajustar o nome.';
  end if;
  delete from public.livros where id = l.id;   -- a auditoria registra quem apagou e como era o livro
  return l.capa_path;                           -- a tela remove a foto da capa do armazenamento
end $$;


--
-- Name: cancelar_agendamento(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.cancelar_agendamento(p_id uuid, p_motivo text DEFAULT NULL::text) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare a public.agendamentos%rowtype; v_tel text; v_nome text; v_eq text;
begin
  select * into a from public.agendamentos where id = p_id for update;
  if not found then raise exception 'Agendamento não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_secretaria','vice_direcao','direcao'], a.escola_id);
  if a.cancelado_em is not null then raise exception 'Este agendamento já foi cancelado.'; end if;
  update public.agendamentos set cancelado_em = now(), cancelado_por = auth.uid(),
         cancelado_motivo = coalesce(nullif(btrim(p_motivo), ''), 'Cancelado pela escola') where id = a.id;
  select c.telefone, f.nome into v_tel, v_nome from public.funcionarios f
    left join public.funcionario_contatos c on c.funcionario_id = f.id where f.id = a.funcionario_id;
  select nome into v_eq from public.equipamentos where id = a.equipamento_id;
  return jsonb_build_object('ok', true, 'telefone', v_tel, 'nome', v_nome, 'equipamento', v_eq,
                            'data', a.data, 'horario', a.horario);
end $$;


--
-- Name: concluir_inventario(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.concluir_inventario(p_inventario_id uuid) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare inv public.inventarios%rowtype; l public.inventario_itens%rowtype;
        v_saldo numeric; v_dif numeric; v_ajustes int := 0; v_just text;
begin
  select * into inv from public.inventarios where id = p_inventario_id for update;
  if not found then raise exception 'Inventário não encontrado.'; end if;
  perform cgd.exigir_perfil(array['direcao','vice_direcao'], inv.escola_id);
  if inv.situacao <> 'em_andamento' then raise exception 'Este inventário já foi concluído.'; end if;
  if exists (select 1 from public.inventario_itens where inventario_id = inv.id and qtd_contada is null) then
    raise exception 'Falta contar alguns itens. Preencha a contagem de todos antes de concluir.';
  end if;

  for l in select * from public.inventario_itens where inventario_id = inv.id loop
    select coalesce(sum(sinal * quantidade), 0) into v_saldo
      from public.movimentacoes where sala_id = l.sala_id and item_id = l.item_id;
    v_dif := l.qtd_contada - v_saldo;
    v_just := nullif(btrim(coalesce(l.justificativa, '')), '');
    if v_dif <> 0 then
      if inv.primeiro then
        v_just := coalesce(v_just, 'Saldo inicial (primeiro inventário)');
      elsif v_just is null then
        raise exception 'Informe a justificativa de todos os itens com diferença.';
      end if;
      insert into public.movimentacoes (tipo, sinal, sala_id, item_id, quantidade, motivo, inventario_id)
      values ('ajuste_inventario', case when v_dif > 0 then 1 else -1 end,
              l.sala_id, l.item_id, abs(v_dif), v_just, inv.id);
      v_ajustes := v_ajustes + 1;
    end if;
    update public.inventario_itens set qtd_sistema = v_saldo, diferenca = v_dif, justificativa = v_just
     where id = l.id;
  end loop;

  update public.inventarios set situacao = 'concluido', concluido_em = now(), concluido_por = auth.uid()
   where id = inv.id;
  return jsonb_build_object('ajustes', v_ajustes, 'primeiro', inv.primeiro);
end $$;


--
-- Name: confirmar_recebimento(uuid, jsonb, text, date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.confirmar_recebimento(p_remessa_id uuid, p_itens jsonb, p_acompanhante text DEFAULT NULL::text, p_data_fato date DEFAULT NULL::date) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare
  r public.remessas%rowtype; v_it jsonb; v_ri public.remessa_itens%rowtype;
  v_qtd numeric; v_recusado boolean; v_motivo text; v_sala uuid;
  v_dif int := 0; v_recus int := 0; v_total int; v_ali boolean; v_outros boolean;
  v_data date := coalesce(p_data_fato, cgd.hoje()); v_sit text;
begin
  select * into r from public.remessas where id = p_remessa_id for update;
  if not found then raise exception 'Remessa não encontrada.'; end if;
  perform cgd.exigir_perfil(array['direcao','vice_direcao'], r.escola_id);
  if r.origem <> 'remessa' or r.situacao <> 'pendente' then
    raise exception 'Esta remessa não está pendente de recebimento.';
  end if;
  if jsonb_typeof(p_itens) <> 'array' then raise exception 'Lista de itens inválida.'; end if;

  select count(*), coalesce(bool_or(i.categoria = 'alimentacao'), false),
         coalesce(bool_or(i.categoria <> 'alimentacao'), false)
    into v_total, v_ali, v_outros
    from public.remessa_itens ri join public.itens i on i.id = ri.item_id
   where ri.remessa_id = r.id;
  if v_total = 0 then raise exception 'A remessa não tem itens.'; end if;
  if jsonb_array_length(p_itens) <> v_total then
    raise exception 'Confira todos os itens da remessa (são % itens). Não há recebimento parcial.', v_total;
  end if;
  if v_ali and v_outros and length(btrim(coalesce(p_acompanhante, ''))) = 0 then
    raise exception 'Remessa com alimentação e outros materiais: informe quem acompanhou a conferência.';
  end if;

  for v_it in select * from jsonb_array_elements(p_itens) loop
    select * into v_ri from public.remessa_itens
     where id = cgd.uuid_ou_null(v_it ->> 'remessa_item_id') and remessa_id = r.id for update;
    if not found then raise exception 'Um dos itens não pertence a esta remessa.'; end if;
    if v_ri.situacao <> 'pendente' then raise exception 'Item repetido na conferência.'; end if;

    v_recusado := coalesce((v_it ->> 'recusado')::boolean, false);
    v_motivo   := nullif(btrim(coalesce(v_it ->> 'motivo', '')), '');

    if v_recusado then
      if v_motivo is null then raise exception 'Informe o motivo da recusa do item.'; end if;
      update public.remessa_itens set situacao = 'recusado', qtd_recebida = 0, motivo = v_motivo
       where id = v_ri.id;
      v_dif := v_dif + 1; v_recus := v_recus + 1;
    else
      v_qtd := (v_it ->> 'qtd_recebida')::numeric;
      if v_qtd is null or v_qtd < 0 then
        raise exception 'Informe a quantidade recebida (pode ser zero).';
      end if;
      v_sala := cgd.uuid_ou_null(v_it ->> 'sala_id');
      if v_qtd > 0 then
        if v_sala is null then raise exception 'Escolha a sala onde o item será guardado.'; end if;
        if not exists (select 1 from public.salas where id = v_sala and escola_id = r.escola_id and ativa) then
          raise exception 'Sala inválida para esta escola.';
        end if;
        insert into public.movimentacoes (tipo, sala_id, item_id, quantidade, data_fato, remessa_id, remessa_item_id)
        values ('entrada', v_sala, v_ri.item_id, v_qtd, v_data, r.id, v_ri.id);
      end if;
      update public.remessa_itens set situacao = 'recebido', qtd_recebida = v_qtd,
             sala_id = v_sala, motivo = v_motivo where id = v_ri.id;
      if v_qtd <> v_ri.qtd_enviada then v_dif := v_dif + 1; end if;
    end if;
  end loop;

  v_sit := case when v_recus = v_total then 'recusada'
                when v_dif > 0 then 'recebida_com_diferenca'
                else 'recebida' end;
  update public.remessas set situacao = v_sit, recebida_por = auth.uid(), recebida_em = now(),
         acompanhante = nullif(btrim(coalesce(p_acompanhante, '')), '')
   where id = r.id;

  update public.avisos set lido = true
   where remessa_id = r.id and tipo = 'remessa_pendente' and not lido;

  if v_dif > 0 then
    insert into public.avisos (escola_id, destino, tipo, remessa_id, mensagem)
    values (r.escola_id, 'secretaria', 'diferenca_recebimento', r.id,
            format('Remessa nº %s recebida com diferença em %s item(ns).', r.numero, v_dif));
  end if;
  return jsonb_build_object('situacao', v_sit, 'itens_com_diferenca', v_dif);
end $$;


--
-- Name: consumo_por_periodo(uuid, date, date, text, uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.consumo_por_periodo(p_item uuid, p_de date, p_ate date, p_periodo text, p_escola uuid DEFAULT NULL::uuid) RETURNS TABLE(escola_id uuid, escola text, periodo date, consumo numeric, perda numeric, avaria numeric, vencimento numeric)
    LANGUAGE plpgsql STABLE
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_perfil text := cgd.meu_perfil();
begin
  perform cgd.exigir_perfil(array['secretaria','nutricionista','direcao','vice_direcao'], p_escola);
  if p_periodo not in ('dia','quinzena','mes') then
    raise exception 'Período inválido. Use dia, quinzena ou mês.';
  end if;
  if p_de is null or p_ate is null or p_ate < p_de then
    raise exception 'Informe um período válido.';
  end if;
  if p_ate - p_de > 800 then
    raise exception 'O período é muito longo. Escolha no máximo cerca de dois anos.';
  end if;
  -- direção e vice enxergam apenas a própria escola
  if v_perfil in ('direcao','vice_direcao') then p_escola := cgd.minha_escola(); end if;

  return query
  select s.escola_id, max(s.escola),
         case p_periodo
           when 'dia'      then s.data_fato
           when 'mes'      then date_trunc('month', s.data_fato)::date
           else case when extract(day from s.data_fato) <= 15
                     then date_trunc('month', s.data_fato)::date
                     else (date_trunc('month', s.data_fato) + interval '15 days')::date end
         end as periodo,
         coalesce(sum(greatest(s.quantidade - s.devolvido, 0)) filter (where s.tipo = 'retirada'), 0),
         coalesce(sum(s.quantidade) filter (where s.tipo = 'perda'), 0),
         coalesce(sum(s.quantidade) filter (where s.tipo = 'avaria'), 0),
         coalesce(sum(s.quantidade) filter (where s.tipo = 'vencimento'), 0)
    from public.v_saidas s
   where s.item_id = p_item
     and not s.estornada
     and s.data_fato between p_de and p_ate
     and (p_escola is null or s.escola_id = p_escola)
   group by 1, 3
   order by 3, 2;
end $$;


--
-- Name: criar_item_inventario(text, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.criar_item_inventario(p_nome text, p_unidade text, p_categoria text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_nome text := btrim(regexp_replace(coalesce(p_nome, ''), '\s+', ' ', 'g'));
        v_un text := btrim(regexp_replace(coalesce(p_unidade, ''), '\s+', ' ', 'g'));
        v_id uuid; v_ativo boolean;
begin
  perform cgd.exigir_perfil(array['direcao','vice_direcao'], cgd.minha_escola());
  if not exists (select 1 from public.inventarios where escola_id = cgd.minha_escola() and situacao = 'em_andamento') then
    raise exception 'Inicie o inventário antes de cadastrar um item novo.';
  end if;
  if length(v_nome) < 2 or length(v_nome) > 120 then raise exception 'Informe o nome do item (até 120 letras).'; end if;
  if length(v_un) < 1 or length(v_un) > 20 then raise exception 'Informe a unidade (ex.: kg, pacote, resma).'; end if;
  if p_categoria not in ('alimentacao','limpeza','pedagogico','uso_secretaria_escola') then
    raise exception 'Escolha a categoria do item.';
  end if;

  select id, ativo into v_id, v_ativo from public.itens
   where lower(btrim(nome)) = lower(v_nome) and lower(btrim(unidade)) = lower(v_un);
  if found then
    if not v_ativo then raise exception 'Este item existe, mas está desativado. Peça à Secretaria para reativar.'; end if;
    return v_id;
  end if;

  insert into public.itens (nome, unidade, categoria) values (v_nome, v_un, p_categoria) returning id into v_id;
  return v_id;
end $$;


--
-- Name: definir_meu_tema(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.definir_meu_tema(p_tema text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
begin
  if cgd.meu_perfil() is null then
    raise exception 'Seu acesso não está ativo.';
  end if;
  if p_tema is null or p_tema not in
     ('papel','azul','verde','grafite','vinho','indigo','petroleo','terracota','ameixa','oliva','ceu','contraste') then
    raise exception 'Tema inválido.';
  end if;
  insert into public.preferencias (usuario_id, tema) values (auth.uid(), p_tema)
  on conflict (usuario_id) do update set tema = excluded.tema, atualizado_em = now();
end $$;


--
-- Name: devolver_emprestimo_externo(uuid, integer, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.devolver_emprestimo_externo(p_id uuid, p_qtd integer, p_foto text DEFAULT NULL::text) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare e public.emprestimos_externos%rowtype; v_rest int;
begin
  select * into e from public.emprestimos_externos where id = p_id for update;
  if not found then raise exception 'Empréstimo não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_secretaria','vice_direcao','direcao'], e.escola_id);
  if e.encerrado_em is not null then raise exception 'Este empréstimo já foi devolvido por completo.'; end if;
  v_rest := e.quantidade - e.qtd_devolvida;
  if p_qtd is null or p_qtd < 1 or p_qtd > v_rest then
    raise exception 'A quantidade devolvida deve ser de 1 a %.', v_rest;
  end if;
  if nullif(btrim(coalesce(p_foto,'')),'') is not null then
    if left(p_foto, 37) <> e.escola_id::text || '/'
       or not exists (select 1 from storage.objects where bucket_id = 'fotos-emprestimos' and name = p_foto) then
      raise exception 'A foto da devolução não foi enviada. Tente de novo ou registre sem foto.';
    end if;
  else p_foto := null; end if;
  insert into public.emprestimos_externos_devolucoes (emprestimo_id, escola_id, quantidade, foto_path)
  values (e.id, e.escola_id, p_qtd, p_foto);
  update public.emprestimos_externos set qtd_devolvida = qtd_devolvida + p_qtd,
         encerrado_em = case when qtd_devolvida + p_qtd >= quantidade then cgd.hoje() else null end
   where id = e.id;
  return jsonb_build_object('ok', true, 'restante', v_rest - p_qtd);
end $$;


--
-- Name: devolver_livro(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.devolver_livro(p_emprestimo uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare e public.emprestimos%rowtype;
begin
  select * into e from public.emprestimos where id = p_emprestimo for update;
  if not found then raise exception 'Empréstimo não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_biblioteca','bibliotecario','direcao','vice_direcao'], e.escola_id);
  if e.devolvido_em is not null then raise exception 'Este livro já foi devolvido.'; end if;
  update public.emprestimos set devolvido_em = cgd.hoje(), devolvido_por = auth.uid() where id = e.id;
end $$;


--
-- Name: dias_sem_copia(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.dias_sem_copia() RETURNS integer
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select (cgd.hoje() - max((c.feita_em at time zone 'America/Sao_Paulo')::date))::integer
    from public.copias_dados c
   where c.origem = 'download'
     and ( (cgd.meu_perfil() = 'secretaria' and c.escola_id is null)
        or (cgd.meu_perfil() in ('direcao','vice_direcao') and c.escola_id = cgd.minha_escola()) )
$$;


--
-- Name: emprestar_livro(uuid, text, text, text, text, text, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.emprestar_livro(p_livro uuid, p_leitor text, p_tipo text, p_ano text, p_professora text, p_turno text, p_dias integer DEFAULT 7) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare l public.livros%rowtype; v_id uuid; v_ab int;
begin
  select * into l from public.livros where id = p_livro for update;
  if not found then raise exception 'Livro não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_biblioteca','bibliotecario','direcao','vice_direcao'], l.escola_id);
  if not l.ativo then raise exception 'Este livro está desativado.'; end if;
  if length(btrim(coalesce(p_leitor,''))) = 0 then raise exception 'Informe o nome do leitor.'; end if;
  if p_dias is null or p_dias < 1 or p_dias > 60 then raise exception 'O prazo deve ser de 1 a 60 dias.'; end if;
  select count(*) into v_ab from public.emprestimos where livro_id = l.id and devolvido_em is null;
  if v_ab >= l.exemplares then raise exception 'Não há exemplar disponível deste livro.'; end if;
  insert into public.emprestimos (livro_id, escola_id, leitor_nome, leitor_tipo, ano, professora, turno, retirado_em, prevista_em)
  values (l.id, l.escola_id, btrim(p_leitor), coalesce(p_tipo,'aluno'), nullif(btrim(coalesce(p_ano,'')),''),
          nullif(btrim(coalesce(p_professora,'')),''), nullif(p_turno,''), cgd.hoje(), cgd.hoje() + p_dias)
  returning id into v_id;
  return v_id;
end $$;


--
-- Name: estornar_movimentacao(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.estornar_movimentacao(p_mov_id uuid, p_motivo text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare m public.movimentacoes%rowtype; v_id uuid;
begin
  perform cgd.exigir_perfil(array['secretaria','direcao','vice_direcao']);
  if length(btrim(coalesce(p_motivo, ''))) = 0 then raise exception 'Informe o motivo do estorno.'; end if;
  select * into m from public.movimentacoes where id = p_mov_id;
  if not found then raise exception 'Lançamento não encontrado.'; end if;
  perform cgd.exigir_perfil(array['secretaria','direcao','vice_direcao'], m.escola_id);
  if m.tipo = 'estorno' then raise exception 'Um estorno não pode ser estornado.'; end if;
  if exists (select 1 from public.movimentacoes where estorna_id = m.id) then
    raise exception 'Este lançamento já foi estornado.';
  end if;
  if m.tipo = 'retirada' and exists (
       select 1 from public.movimentacoes d
        where d.origem_id = m.id and d.tipo = 'devolucao'
          and not exists (select 1 from public.movimentacoes e where e.estorna_id = d.id)) then
    raise exception 'Estorne primeiro as devoluções desta retirada.';
  end if;
  insert into public.movimentacoes (tipo, sinal, sala_id, item_id, quantidade, funcionario_id, motivo, estorna_id)
  values ('estorno', -m.sinal, m.sala_id, m.item_id, m.quantidade, m.funcionario_id, btrim(p_motivo), m.id)
  returning id into v_id;
  return v_id;
end $$;


--
-- Name: exportar_copia_completa(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.exportar_copia_completa() RETURNS jsonb
    LANGUAGE plpgsql
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_p text := cgd.meu_perfil(); v_esc uuid := cgd.minha_escola(); v_out jsonb;
begin
  if v_p is null or v_p not in ('secretaria','direcao','vice_direcao') then
    raise exception 'Seu perfil não tem permissão para baixar a cópia completa.' using errcode = '42501';
  end if;
  select jsonb_build_object(
    'gerada_em',        now(),
    'escopo',           case when v_p = 'secretaria' then 'rede' else 'escola' end,
    'escolas',          coalesce((select jsonb_agg(to_jsonb(t)) from public.escolas t), '[]'),
    'salas',            coalesce((select jsonb_agg(to_jsonb(t)) from public.salas t), '[]'),
    'usuarios',         coalesce((select jsonb_agg(to_jsonb(t)) from public.usuarios t), '[]'),
    'funcionarios',     coalesce((select jsonb_agg(to_jsonb(t)) from public.funcionarios t), '[]'),
    'itens',            coalesce((select jsonb_agg(to_jsonb(t)) from public.itens t), '[]'),
    'limites_estoque',  coalesce((select jsonb_agg(to_jsonb(t)) from public.limites_estoque t), '[]'),
    'remessas',         coalesce((select jsonb_agg(to_jsonb(t)) from public.remessas t), '[]'),
    'remessa_itens',    coalesce((select jsonb_agg(to_jsonb(t)) from public.remessa_itens t), '[]'),
    'movimentacoes',    coalesce((select jsonb_agg(to_jsonb(t)) from public.movimentacoes t), '[]'),
    'inventarios',      coalesce((select jsonb_agg(to_jsonb(t)) from public.inventarios t), '[]'),
    'inventario_itens', coalesce((select jsonb_agg(to_jsonb(t)) from public.inventario_itens t), '[]'),
    'avisos',           coalesce((select jsonb_agg(to_jsonb(t)) from public.avisos t), '[]'),
    'registro_alteracoes', coalesce((select jsonb_agg(to_jsonb(t)) from public.registro_alteracoes t), '[]')
  ) into v_out;
  insert into public.copias_dados (escola_id, origem)
  values (case when v_p = 'secretaria' then null else v_esc end, 'download');
  return v_out;
end $$;


--
-- Name: gerar_avisos_remessa_pendente(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.gerar_avisos_remessa_pendente() RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_n integer;
begin
  with pend as (
    select r.id, r.escola_id, r.numero from public.remessas r
     where r.origem = 'remessa' and r.situacao = 'pendente'
       and r.criada_em < now() - interval '24 hours'),
  ins as (
    insert into public.avisos (escola_id, destino, tipo, remessa_id, mensagem)
    select p.escola_id, d.destino, 'remessa_pendente', p.id,
           format('Remessa nº %s sem confirmação há mais de 24 horas.', p.numero)
      from pend p cross join (values ('escola'), ('secretaria')) as d(destino)
    on conflict do nothing
    returning 1)
  select count(*) into v_n from ins;
  return v_n;
end $$;


--
-- Name: iniciar_inventario(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.iniciar_inventario(p_escola_id uuid) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_id uuid; v_primeiro boolean;
begin
  perform cgd.exigir_perfil(array['direcao','vice_direcao'], p_escola_id);
  if exists (select 1 from public.inventarios where escola_id = p_escola_id and situacao = 'em_andamento') then
    raise exception 'Já existe um inventário em andamento nesta escola.';
  end if;
  v_primeiro := not exists (select 1 from public.inventarios where escola_id = p_escola_id and situacao = 'concluido');
  insert into public.inventarios (escola_id, primeiro, iniciado_por)
  values (p_escola_id, v_primeiro, auth.uid()) returning id into v_id;
  insert into public.inventario_itens (inventario_id, sala_id, item_id)
  select v_id, m.sala_id, m.item_id
    from public.movimentacoes m where m.escola_id = p_escola_id
   group by m.sala_id, m.item_id;
  return v_id;
end $$;


--
-- Name: lancar_entrada_sem_remessa(uuid, text, text, text, date, text, jsonb, text, date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.lancar_entrada_sem_remessa(p_escola_id uuid, p_recurso text, p_recurso_outro text, p_local_compra text, p_data_remessa date, p_entregue_por text, p_itens jsonb, p_acompanhante text DEFAULT NULL::text, p_data_fato date DEFAULT NULL::date) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare
  v_id uuid; v_num bigint; v_it jsonb; v_item uuid; v_qtd numeric; v_sala uuid; v_ri uuid;
  v_data date := coalesce(p_data_fato, cgd.hoje()); v_ali boolean; v_outros boolean; v_n int;
begin
  perform cgd.exigir_perfil(array['direcao','vice_direcao'], p_escola_id);
  if jsonb_typeof(p_itens) <> 'array' or jsonb_array_length(p_itens) = 0 then
    raise exception 'Informe ao menos um item.';
  end if;
  select count(distinct x ->> 'item_id') into v_n from jsonb_array_elements(p_itens) x;
  if v_n <> jsonb_array_length(p_itens) then raise exception 'Há item repetido na lista.'; end if;

  select coalesce(bool_or(i.categoria = 'alimentacao'), false), coalesce(bool_or(i.categoria <> 'alimentacao'), false)
    into v_ali, v_outros
    from jsonb_array_elements(p_itens) x
    join public.itens i on i.id = cgd.uuid_ou_null(x ->> 'item_id');
  if v_ali and v_outros and length(btrim(coalesce(p_acompanhante, ''))) = 0 then
    raise exception 'Entrada com alimentação e outros materiais: informe quem acompanhou a conferência.';
  end if;

  insert into public.remessas (origem, escola_id, recurso, recurso_outro, local_compra, data_remessa,
                               entregue_por, situacao, cadastrada_por, recebida_por, recebida_em, acompanhante)
  values ('sem_remessa', p_escola_id, p_recurso, p_recurso_outro, p_local_compra, p_data_remessa,
          p_entregue_por, 'recebida', auth.uid(), auth.uid(), now(),
          nullif(btrim(coalesce(p_acompanhante, '')), ''))
  returning id, numero into v_id, v_num;

  for v_it in select * from jsonb_array_elements(p_itens) loop
    v_item := cgd.uuid_ou_null(v_it ->> 'item_id');
    v_qtd  := (v_it ->> 'quantidade')::numeric;
    v_sala := cgd.uuid_ou_null(v_it ->> 'sala_id');
    if v_item is null or v_qtd is null or v_qtd <= 0 or v_sala is null then
      raise exception 'Cada item precisa de item, quantidade maior que zero e sala.';
    end if;
    if not exists (select 1 from public.salas where id = v_sala and escola_id = p_escola_id and ativa) then
      raise exception 'Sala inválida para esta escola.';
    end if;
    insert into public.remessa_itens (remessa_id, item_id, qtd_enviada, situacao, qtd_recebida, sala_id)
    values (v_id, v_item, v_qtd, 'recebido', v_qtd, v_sala) returning id into v_ri;
    insert into public.movimentacoes (tipo, sala_id, item_id, quantidade, data_fato, remessa_id, remessa_item_id, motivo)
    values ('entrada', v_sala, v_item, v_qtd, v_data, v_id, v_ri, 'Entrada sem remessa prévia');
  end loop;

  insert into public.avisos (escola_id, destino, tipo, remessa_id, mensagem)
  values (p_escola_id, 'secretaria', 'entrada_sem_remessa', v_id,
          format('Entrada sem remessa prévia nº %s aguardando validação.', v_num));
  return jsonb_build_object('remessa_id', v_id, 'numero', v_num);
end $$;


--
-- Name: ping(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.ping() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select jsonb_build_object('ok', true, 'em', now())
$$;


--
-- Name: prorrogar_emprestimo(uuid, date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.prorrogar_emprestimo(p_emprestimo uuid, p_nova_data date) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare e public.emprestimos%rowtype;
begin
  select * into e from public.emprestimos where id = p_emprestimo for update;
  if not found then raise exception 'Empréstimo não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_biblioteca','bibliotecario','direcao','vice_direcao'], e.escola_id);
  if e.devolvido_em is not null then raise exception 'Este livro já foi devolvido.'; end if;
  if p_nova_data < e.retirado_em or p_nova_data > e.retirado_em + 60 then
    raise exception 'A nova data deve ficar a até 60 dias da retirada.';
  end if;
  update public.emprestimos set prevista_em = p_nova_data where id = e.id;
end $$;


--
-- Name: ranking_retiradas(uuid, date, date, uuid, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.ranking_retiradas(p_item uuid, p_de date, p_ate date, p_escola uuid DEFAULT NULL::uuid, p_limite integer DEFAULT 50) RETURNS TABLE(funcionario_id uuid, funcionario text, funcao text, escola_id uuid, escola text, retiradas bigint, quantidade numeric)
    LANGUAGE plpgsql STABLE
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_perfil text := cgd.meu_perfil();
begin
  perform cgd.exigir_perfil(array['secretaria','nutricionista','direcao','vice_direcao','auxiliar_secretaria'], p_escola);
  if p_de is null or p_ate is null or p_ate < p_de then
    raise exception 'Informe um período válido.';
  end if;
  if p_ate - p_de > 800 then
    raise exception 'O período é muito longo. Escolha no máximo cerca de dois anos.';
  end if;
  if v_perfil in ('direcao','vice_direcao','auxiliar_secretaria') then p_escola := cgd.minha_escola(); end if;

  return query
  select s.funcionario_id, max(s.funcionario), max(s.funcao), s.escola_id, max(s.escola),
         count(*)::bigint,
         sum(greatest(s.quantidade - s.devolvido, 0))
    from public.v_saidas s
   where s.item_id = p_item
     and s.tipo = 'retirada'
     and not s.estornada
     and not s.consumo_merenda
     and s.funcionario_id is not null
     and s.data_fato between p_de and p_ate
     and (p_escola is null or s.escola_id = p_escola)
   group by s.funcionario_id, s.escola_id
   order by 7 desc, 6 desc, 2
   limit greatest(least(coalesce(p_limite, 50), 200), 1);
end $$;


--
-- Name: registrar_emprestimo_externo(text, integer, text, text, date, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.registrar_emprestimo_externo(p_item text, p_qtd integer, p_quem text, p_setor text, p_prevista date, p_foto text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_esc uuid := cgd.minha_escola(); v_id uuid;
begin
  perform cgd.exigir_perfil(array['auxiliar_secretaria','vice_direcao','direcao'], v_esc);
  if length(btrim(coalesce(p_item,''))) = 0 then raise exception 'Informe o que está saindo da escola.'; end if;
  if length(btrim(coalesce(p_quem,''))) = 0 then raise exception 'Informe o nome de quem está levando.'; end if;
  if length(btrim(coalesce(p_setor,''))) = 0 then raise exception 'Informe o setor.'; end if;
  if p_qtd is null or p_qtd < 1 or p_qtd > 9999 then raise exception 'A quantidade deve ser de 1 a 9999.'; end if;
  if p_prevista is null or p_prevista <= cgd.hoje() then raise exception 'A devolução prevista deve ser depois de hoje.'; end if;
  if p_prevista > cgd.hoje() + 365 then raise exception 'A devolução prevista deve ser em até 1 ano.'; end if;
  if p_foto is null or left(p_foto, 37) <> v_esc::text || '/' then
    raise exception 'A foto do item é obrigatória. Tire a foto antes de registrar.';
  end if;
  if not exists (select 1 from storage.objects where bucket_id = 'fotos-emprestimos' and name = p_foto) then
    raise exception 'A foto não foi enviada. Confira a internet e tire a foto de novo.';
  end if;
  insert into public.emprestimos_externos (escola_id, item, quantidade, quem_levou, setor, retirado_em, prevista_em, foto_path)
  values (v_esc, btrim(p_item), p_qtd, btrim(p_quem), btrim(p_setor), cgd.hoje(), p_prevista, p_foto)
  returning id into v_id;
  return v_id;
end $$;


--
-- Name: salvar_telefone(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.salvar_telefone(p_func uuid, p_tel text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $_$
declare v_esc uuid; t text := cgd.normaliza_tel(p_tel);
begin
  select escola_id into v_esc from public.funcionarios where id = p_func;
  if v_esc is null then raise exception 'Funcionário não encontrado.'; end if;
  perform cgd.exigir_perfil(array['auxiliar_secretaria','vice_direcao','direcao'], v_esc);
  if t = '' then delete from public.funcionario_contatos where funcionario_id = p_func; return; end if;
  if t !~ '^[0-9]{10,11}$' then raise exception 'Digite o telefone com DDD, por exemplo 38 99999-9999.'; end if;
  if exists (select 1 from public.funcionario_contatos where escola_id = v_esc and telefone = t and funcionario_id <> p_func) then
    raise exception 'Este telefone já está cadastrado para outro servidor da escola.';
  end if;
  insert into public.funcionario_contatos (funcionario_id, escola_id, telefone) values (p_func, v_esc, t)
  on conflict (funcionario_id) do update set telefone = excluded.telefone, atualizado_em = now();
end $_$;


--
-- Name: sme_cancelar_remessa(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_cancelar_remessa(p_remessa uuid, p_motivo text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare r public.remessas%rowtype;
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria','nutricionista']);
  if length(btrim(coalesce(p_motivo,''))) = 0 then raise exception 'Informe o motivo do cancelamento.'; end if;
  select * into r from public.remessas where id = p_remessa for update;
  if not found or r.origem_sme_id is null then raise exception 'Envio da SME não encontrado.'; end if;
  if r.situacao <> 'pendente' then raise exception 'Este envio já foi respondido pela escola e não pode ser cancelado.'; end if;
  update public.remessas set situacao = 'cancelada', cancelada_motivo = btrim(p_motivo) where id = p_remessa;
end $$;


--
-- Name: sme_concluir_inventario(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_concluir_inventario(p_inventario_id uuid) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare inv public.inventarios%rowtype; l public.inventario_itens%rowtype; v_saldo numeric; v_dif numeric; v_ajustes int := 0; v_just text;
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria']);
  select * into inv from public.inventarios where id = p_inventario_id for update;
  if not found then raise exception 'Inventário não encontrado.'; end if;
  if cgd.sme_resolver(inv.escola_id) <> inv.escola_id then raise exception 'Este inventário não é da sua SME.'; end if;
  if inv.situacao <> 'em_andamento' then raise exception 'Este inventário já foi concluído.'; end if;
  if exists (select 1 from public.inventario_itens where inventario_id = inv.id and qtd_contada is null) then
    raise exception 'Falta contar alguns itens. Preencha a contagem de todos antes de concluir.';
  end if;
  for l in select * from public.inventario_itens where inventario_id = inv.id loop
    select coalesce(sum(sinal * quantidade), 0) into v_saldo from public.movimentacoes where sala_id = l.sala_id and item_id = l.item_id;
    v_dif := l.qtd_contada - v_saldo; v_just := nullif(btrim(coalesce(l.justificativa, '')), '');
    if v_dif <> 0 then
      if inv.primeiro then v_just := coalesce(v_just, 'Saldo inicial (primeiro inventário)');
      elsif v_just is null then raise exception 'Informe a justificativa de todos os itens com diferença.'; end if;
      insert into public.movimentacoes (tipo, sinal, sala_id, item_id, quantidade, motivo, inventario_id)
      values ('ajuste_inventario', case when v_dif > 0 then 1 else -1 end, l.sala_id, l.item_id, abs(v_dif), v_just, inv.id);
      v_ajustes := v_ajustes + 1;
    end if;
    update public.inventario_itens set qtd_sistema = v_saldo, diferenca = v_dif, justificativa = v_just where id = l.id;
  end loop;
  update public.inventarios set situacao = 'concluido', concluido_em = now(), concluido_por = auth.uid() where id = inv.id;
  return jsonb_build_object('ajustes', v_ajustes, 'primeiro', inv.primeiro);
end $$;


--
-- Name: sme_criar_item_inventario(uuid, text, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_criar_item_inventario(p_sme uuid, p_nome text, p_unidade text, p_categoria text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sme uuid; v_nome text := btrim(regexp_replace(coalesce(p_nome,''), '\s+', ' ', 'g'));
        v_un text := btrim(regexp_replace(coalesce(p_unidade,''), '\s+', ' ', 'g')); v_id uuid; v_ativo boolean;
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria']);
  v_sme := cgd.sme_resolver(p_sme);
  if not exists (select 1 from public.inventarios where escola_id = v_sme and situacao = 'em_andamento') then
    raise exception 'Inicie o inventário antes de cadastrar um item novo.';
  end if;
  if length(v_nome) < 2 or length(v_nome) > 120 then raise exception 'Informe o nome do item (até 120 letras).'; end if;
  if length(v_un) < 1 or length(v_un) > 20 then raise exception 'Informe a unidade (ex.: kg, pacote, resma).'; end if;
  if p_categoria not in ('alimentacao','limpeza','pedagogico','uso_secretaria_escola') then raise exception 'Escolha a categoria do item.'; end if;
  select id, ativo into v_id, v_ativo from public.itens where lower(btrim(nome)) = lower(v_nome) and lower(btrim(unidade)) = lower(v_un);
  if found then
    if not v_ativo then raise exception 'Este item existe, mas está desativado. Peça à Secretaria para reativar.'; end if;
    return v_id;
  end if;
  insert into public.itens (nome, unidade, categoria) values (v_nome, v_un, p_categoria) returning id into v_id;
  return v_id;
end $$;


--
-- Name: sme_enviar_remessa(uuid, uuid, text, jsonb, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_enviar_remessa(p_sme uuid, p_escola uuid, p_entregue_por text, p_itens jsonb, p_observacao text DEFAULT NULL::text) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sme uuid; v_sala uuid; v_id uuid; v_num bigint; v_it jsonb; v_item uuid; v_qtd numeric; v_ri uuid; v_n int; v_saldo numeric; v_nome text;
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria','nutricionista']);
  v_sme := cgd.sme_resolver(p_sme); v_sala := cgd.sme_sala(v_sme);
  if not exists (select 1 from public.escolas where id = p_escola and tipo = 'escola' and ativa) then
    raise exception 'Escolha a escola de destino.';
  end if;
  if length(btrim(coalesce(p_entregue_por,''))) = 0 then raise exception 'Informe quem vai entregar.'; end if;
  if jsonb_typeof(p_itens) <> 'array' or jsonb_array_length(p_itens) = 0 then raise exception 'Informe ao menos um item.'; end if;
  select count(distinct x ->> 'item_id') into v_n from jsonb_array_elements(p_itens) x;
  if v_n <> jsonb_array_length(p_itens) then raise exception 'Há item repetido na lista.'; end if;

  -- a remessa nasce sem origem_sme_id; o campo é preenchido no fim, quando a trava de itens passa a valer
  insert into public.remessas (origem, escola_id, recurso, recurso_outro, local_compra, data_remessa, entregue_por, observacao, situacao, cadastrada_por)
  values ('remessa', p_escola, 'outro', 'Estoque da SME', 'Almoxarifado da SME', cgd.hoje(), btrim(p_entregue_por),
          nullif(btrim(coalesce(p_observacao,'')),''), 'pendente', auth.uid())
  returning id, numero into v_id, v_num;

  for v_it in select * from jsonb_array_elements(p_itens) loop
    v_item := cgd.uuid_ou_null(v_it ->> 'item_id'); v_qtd := (v_it ->> 'quantidade')::numeric;
    if v_item is null or v_qtd is null or v_qtd <= 0 then raise exception 'Cada item precisa de item e quantidade maior que zero.'; end if;
    perform cgd.sme_item_ok(v_item);
    select coalesce(sum(sinal * quantidade), 0) into v_saldo from public.movimentacoes where sala_id = v_sala and item_id = v_item;
    if v_saldo < v_qtd then
      select nome into v_nome from public.itens where id = v_item;
      raise exception 'Saldo insuficiente de "%" na SME: há %.', v_nome, trim_scale(v_saldo);
    end if;
    insert into public.remessa_itens (remessa_id, item_id, qtd_enviada) values (v_id, v_item, v_qtd) returning id into v_ri;
    insert into public.movimentacoes (tipo, sinal, sala_id, item_id, quantidade, remessa_id, remessa_item_id, motivo)
    values ('envio', -1, v_sala, v_item, v_qtd, v_id, v_ri, format('Envio à escola (remessa nº %s)', v_num));
  end loop;

  update public.remessas set origem_sme_id = v_sme where id = v_id;
  return jsonb_build_object('remessa_id', v_id, 'numero', v_num);
end $$;


--
-- Name: sme_estornar(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_estornar(p_mov_id uuid, p_motivo text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare m public.movimentacoes%rowtype; v_id uuid;
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria','nutricionista']);
  if length(btrim(coalesce(p_motivo,''))) = 0 then raise exception 'Informe o motivo do estorno.'; end if;
  select * into m from public.movimentacoes where id = p_mov_id;
  if not found then raise exception 'Lançamento não encontrado.'; end if;
  if not exists (select 1 from public.escolas where id = m.escola_id and tipo = 'sme') then
    raise exception 'Este lançamento não é do estoque da SME.';
  end if;
  perform cgd.sme_item_ok(m.item_id, false);
  if m.tipo = 'estorno' then raise exception 'Um estorno não pode ser estornado.'; end if;
  if m.tipo = 'envio' then raise exception 'Envio à escola não se estorna. Cancele a remessa na tela de remessas.'; end if;
  if exists (select 1 from public.movimentacoes where estorna_id = m.id) then raise exception 'Este lançamento já foi estornado.'; end if;
  insert into public.movimentacoes (tipo, sinal, sala_id, item_id, quantidade, funcionario_id, motivo, estorna_id)
  values ('estorno', -m.sinal, m.sala_id, m.item_id, m.quantidade, m.funcionario_id, btrim(p_motivo), m.id) returning id into v_id;
  return v_id;
end $$;


--
-- Name: sme_iniciar_inventario(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_iniciar_inventario(p_sme uuid DEFAULT NULL::uuid) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sme uuid; v_id uuid; v_primeiro boolean;
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria']);
  v_sme := cgd.sme_resolver(p_sme);
  if exists (select 1 from public.inventarios where escola_id = v_sme and situacao = 'em_andamento') then
    raise exception 'Já existe um inventário em andamento na SME.';
  end if;
  v_primeiro := not exists (select 1 from public.inventarios where escola_id = v_sme and situacao = 'concluido');
  insert into public.inventarios (escola_id, primeiro, iniciado_por) values (v_sme, v_primeiro, auth.uid()) returning id into v_id;
  insert into public.inventario_itens (inventario_id, sala_id, item_id)
  select v_id, m.sala_id, m.item_id from public.movimentacoes m where m.escola_id = v_sme group by m.sala_id, m.item_id;
  return v_id;
end $$;


--
-- Name: sme_registrar_entrada(uuid, text, text, text, date, text, jsonb, date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_registrar_entrada(p_sme uuid, p_recurso text, p_recurso_outro text, p_local_compra text, p_data_remessa date, p_entregue_por text, p_itens jsonb, p_data_fato date DEFAULT NULL::date) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sme uuid; v_sala uuid; v_id uuid; v_num bigint; v_it jsonb; v_item uuid; v_qtd numeric; v_ri uuid; v_n int;
        v_data date := coalesce(p_data_fato, cgd.hoje());
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria','nutricionista']);
  v_sme := cgd.sme_resolver(p_sme); v_sala := cgd.sme_sala(v_sme);
  if p_recurso is null or p_recurso not in ('PNAE','PDDE','recurso_proprio','outro') then raise exception 'Escolha o recurso da compra.'; end if;
  if p_recurso = 'outro' and length(btrim(coalesce(p_recurso_outro,''))) = 0 then raise exception 'Informe qual é o outro recurso.'; end if;
  if length(btrim(coalesce(p_local_compra,''))) = 0 then raise exception 'Informe o fornecedor ou local da compra.'; end if;
  if length(btrim(coalesce(p_entregue_por,''))) = 0 then raise exception 'Informe quem entregou.'; end if;
  if p_data_remessa is null then raise exception 'Informe a data da entrega.'; end if;
  if jsonb_typeof(p_itens) <> 'array' or jsonb_array_length(p_itens) = 0 then raise exception 'Informe ao menos um item.'; end if;
  select count(distinct x ->> 'item_id') into v_n from jsonb_array_elements(p_itens) x;
  if v_n <> jsonb_array_length(p_itens) then raise exception 'Há item repetido na lista.'; end if;

  insert into public.remessas (origem, escola_id, recurso, recurso_outro, local_compra, data_remessa, entregue_por,
                               situacao, cadastrada_por, recebida_por, recebida_em)
  values ('entrada_sme', v_sme, p_recurso, nullif(btrim(coalesce(p_recurso_outro,'')),''), btrim(p_local_compra), p_data_remessa,
          btrim(p_entregue_por), 'recebida', auth.uid(), auth.uid(), now())
  returning id, numero into v_id, v_num;

  for v_it in select * from jsonb_array_elements(p_itens) loop
    v_item := cgd.uuid_ou_null(v_it ->> 'item_id'); v_qtd := (v_it ->> 'quantidade')::numeric;
    if v_item is null or v_qtd is null or v_qtd <= 0 then raise exception 'Cada item precisa de item e quantidade maior que zero.'; end if;
    perform cgd.sme_item_ok(v_item);
    insert into public.remessa_itens (remessa_id, item_id, qtd_enviada, situacao, qtd_recebida, sala_id)
    values (v_id, v_item, v_qtd, 'recebido', v_qtd, v_sala) returning id into v_ri;
    insert into public.movimentacoes (tipo, sala_id, item_id, quantidade, data_fato, remessa_id, remessa_item_id, motivo)
    values ('entrada', v_sala, v_item, v_qtd, v_data, v_id, v_ri, 'Entrada na SME');
  end loop;
  return jsonb_build_object('remessa_id', v_id, 'numero', v_num);
end $$;


--
-- Name: sme_registrar_saida(uuid, text, uuid, numeric, text, text, date); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sme_registrar_saida(p_sme uuid, p_tipo text, p_item uuid, p_qtd numeric, p_profissional text, p_motivo text, p_data_fato date DEFAULT NULL::date) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare v_sme uuid; v_sala uuid; v_func uuid; v_id uuid; v_nome text := btrim(regexp_replace(coalesce(p_profissional,''), '\s+', ' ', 'g'));
begin
  perform cgd.exigir_perfil(array['recepcionista_sme','secretaria','nutricionista']);
  v_sme := cgd.sme_resolver(p_sme); v_sala := cgd.sme_sala(v_sme);
  if p_tipo is null or p_tipo not in ('retirada','perda','avaria','vencimento') then raise exception 'Escolha o tipo da saída.'; end if;
  if p_qtd is null or p_qtd <= 0 then raise exception 'A quantidade deve ser maior que zero.'; end if;
  perform cgd.sme_item_ok(p_item);
  if p_tipo = 'retirada' then
    if length(v_nome) < 3 or length(v_nome) > 120 then raise exception 'Informe o nome do profissional que retirou.'; end if;
    select id into v_func from public.funcionarios where escola_id = v_sme and lower(btrim(nome)) = lower(v_nome) limit 1;
    if v_func is null then
      insert into public.funcionarios (escola_id, nome, funcao) values (v_sme, v_nome, 'Servidor da SME') returning id into v_func;
    end if;
    insert into public.movimentacoes (tipo, sala_id, item_id, quantidade, funcionario_id, data_fato, motivo)
    values ('retirada', v_sala, p_item, p_qtd, v_func, coalesce(p_data_fato, cgd.hoje()),
            coalesce(nullif(btrim(coalesce(p_motivo,'')),''), 'Uso interno da SME')) returning id into v_id;
  else
    if length(btrim(coalesce(p_motivo,''))) = 0 then raise exception 'Informe o motivo.'; end if;
    insert into public.movimentacoes (tipo, sala_id, item_id, quantidade, data_fato, motivo)
    values (p_tipo, v_sala, p_item, p_qtd, coalesce(p_data_fato, cgd.hoje()), btrim(p_motivo)) returning id into v_id;
  end if;
  return v_id;
end $$;


--
-- Name: sugestoes_salas(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sugestoes_salas() RETURNS text[]
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select coalesce(array_agg(n order by n), '{}')
    from (select distinct btrim(nome) as n from public.salas
           where cgd.meu_perfil() is not null and ativa) t
$$;


--
-- Name: sugestoes_setores(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sugestoes_setores() RETURNS SETOF text
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
  select distinct setor from public.emprestimos_externos
   where cgd.meu_perfil() in ('auxiliar_secretaria','vice_direcao','direcao') order by 1 limit 60
$$;


--
-- Name: validar_entrada_sem_remessa(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.validar_entrada_sem_remessa(p_remessa_id uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'pg_temp'
    AS $$
declare r public.remessas%rowtype;
begin
  perform cgd.exigir_perfil(array['secretaria']);
  select * into r from public.remessas where id = p_remessa_id for update;
  if not found or r.origem <> 'sem_remessa' then
    raise exception 'Entrada sem remessa prévia não encontrada.';
  end if;
  if r.validada_em is not null then raise exception 'Esta entrada já foi validada.'; end if;
  update public.remessas set validada_por = auth.uid(), validada_em = now() where id = r.id;
  update public.avisos set lido = true
   where remessa_id = r.id and tipo = 'entrada_sem_remessa' and not lido;
end $$;


--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;
    claims jsonb;

    subscription_id uuid;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    -- the same values as wal2json sent them, which is what filters compare against
    raw_columns realtime.wal_column[] =
        array_agg((x->>'name', x->>'type', x->>'typeoid', x->'value', null, null)::realtime.wal_column)
        from jsonb_array_elements(wal -> 'columns') x;
    raw_old_columns realtime.wal_column[] =
        array_agg((x->>'name', x->>'type', x->>'typeoid', x->'value', null, null)::realtime.wal_column)
        from jsonb_array_elements(wal -> 'identity') x;

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscription ids visible at the role level (before fanning out by selected_columns)
    visible_role_sub_ids uuid[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscription IDs for this role (filter check + RLS check)
            visible_role_sub_ids = '{}';

            for subscription_id, claims in (
                    select
                        subs.subscription_id,
                        subs.claims
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(raw_columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(raw_old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    -- Reset the role on every FOR..LOOP batch execution.
                    -- The first batch of 10 rows is pre-fetched using the current connection role (PG internal behaviour)
                    -- then we have to reset it again otherwise it would use the role defined in the `set_config` above
                    -- to fetch the remaining rows when rows>10, which could be a user-defined role that lacks execution grants.
                    -- The flow is:
                    --   1. run batch with conn role
                    --   2. set_config working_role
                    --   3. execute walrus
                    --   4. reset role (revert)
                    --   5. repeat
                    perform set_config('role', null, true);

                    if subscription_has_access then
                        visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Filter visible_role_sub_ids to those matching the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(subscriptions) s
                        where s.claims_role = working_role
                          and (s.selected_columns is not distinct from working_selected_columns)
                          and s.subscription_id = any(visible_role_sub_ids)
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


--
-- Name: authorize(text, text, text, text, text, text[], text[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.authorize(role_name text, topic_name text, claims text, sub text, headers text, read_extensions text[], write_extensions text[], OUT read_allowed boolean[], OUT write_allowed boolean[]) RETURNS record
    LANGUAGE plpgsql
    AS $$
declare
  probe_ids uuid[];
  probe_inserted_at timestamp := now() at time zone 'utc';
  visible_ids uuid[];
  ext text;
  allowed boolean;
begin
  -- The probe inserts are rolled back, but they still give the transaction an xid, so it ends
  -- in a commit. Nothing durable was written, so skip waiting on the WAL flush and sync standbys.
  -- Set outside the block below, whose rollback would undo it.
  perform set_config('synchronous_commit', 'off', true);

  -- The RAISE at the end of this block rolls back everything in it.
  begin
    probe_ids := array(select gen_random_uuid() from unnest(read_extensions));

    insert into realtime.messages (id, topic, extension, inserted_at, updated_at)
    select p.id, topic_name, p.extension, probe_inserted_at, probe_inserted_at
    from unnest(probe_ids, read_extensions) as p(id, extension);

    perform set_config('role', role_name, true),
            set_config('realtime.topic', topic_name, true),
            set_config('request.jwt.claims', claims, true),
            set_config('request.jwt.claim.sub', sub, true),
            set_config('request.jwt.claim.role', role_name, true),
            set_config('request.headers', headers, true);

    -- One lookup for every probe, by the full primary key. Skipped without probes, so the
    -- SELECT policies are not planned for a write.
    if cardinality(probe_ids) > 0 then
      visible_ids := array(
        select m.id
        from realtime.messages m
        where m.inserted_at = probe_inserted_at
          and m.id = any(probe_ids));
    end if;

    read_allowed := array(
      select p.id = any(visible_ids)
      from unnest(probe_ids) with ordinality as p(id, n)
      order by p.n);

    write_allowed := '{}';

    foreach ext in array write_extensions loop
      begin
        insert into realtime.messages (topic, extension, inserted_at, updated_at)
        values (topic_name, ext, now() at time zone 'utc', now() at time zone 'utc');

        allowed := true;
      exception when insufficient_privilege then
        allowed := false;
      end;

      write_allowed := write_allowed || allowed;
    end loop;

    raise sqlstate 'RTA01';
  exception when sqlstate 'RTA01' then
    null;
  end;
end;
$$;


--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
/*
Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
*/
declare
    op_symbol text = (
        case
            when op = 'eq' then '='
            when op = 'neq' then '!='
            when op = 'lt' then '<'
            when op = 'lte' then '<='
            when op = 'gt' then '>'
            when op = 'gte' then '>='
            when op = 'in' then '= any'
            else 'UNKNOWN OP'
        end
    );
    res boolean;
begin
    execute format(
        'select %L::'|| type_::text || ' ' || op_symbol
        || ' ( %L::'
        || (
            case
                when op = 'in' then type_::text || '[]'
                else type_::text end
        )
        || ')', val_1, val_2) into res;
    return res;
end;
$$;


--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) RETURNS boolean
    LANGUAGE plpgsql STABLE
    AS $$
declare
    op_symbol text;
    res boolean;
begin
    -- IS DISTINCT FROM / IS NOT DISTINCT FROM: infix, both sides typed literals
    if op = 'isdistinct' then
        execute format(
            'select %L::%s %s %L::%s',
            val_1,
            type_::text,
            case when negate then 'IS NOT DISTINCT FROM' else 'IS DISTINCT FROM' end,
            val_2,
            type_::text
        ) into res;
        return res;
    end if;

    -- IS requires a keyword RHS (NULL, TRUE, FALSE, UNKNOWN), not a typed literal
    if op = 'is' then
        if val_2 not in ('null', 'true', 'false', 'unknown') then
            raise exception 'invalid value for is filter: must be null, true, false, or unknown';
        end if;
        execute format(
            'select %L::%s %s %s',
            val_1,
            type_::text,
            case when negate then 'IS NOT' else 'IS' end,
            upper(val_2)
        ) into res;
        return res;
    end if;

    op_symbol = case
        when op = 'eq'    then '='
        when op = 'neq'   then '!='
        when op = 'lt'    then '<'
        when op = 'lte'   then '<='
        when op = 'gt'    then '>'
        when op = 'gte'   then '>='
        when op = 'in'    then '= any'
        when op = 'like'   then 'LIKE'
        when op = 'ilike'  then 'ILIKE'
        when op = 'match'  then '~'
        when op = 'imatch' then '~*'
        else null
    end;

    if op_symbol is null then
        raise exception 'unsupported equality operator: %', op::text;
    end if;

    execute format(
        'select %L::%s %s (%L::%s)',
        val_1,
        type_::text,
        op_symbol,
        val_2,
        case when op = 'in' then type_::text || '[]' else type_::text end
    ) into res;

    return case when negate then not res else res end;
end;
$$;


--
-- Name: filters_hash(realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) RETURNS bytea
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
    AS $$
  select pg_catalog.int8send(pg_catalog.hash_array_extended(filters, 0))
      || pg_catalog.int8send(pg_catalog.hash_array_extended(filters, 1))
$$;


--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    select
        filters is null
        or array_length(filters, 1) is null
        or coalesce(
            count(col.name) = count(1)
            and sum(
                realtime.check_equality_op(
                    op:=f.op,
                    type_:=coalesce(col.type_oid::regtype, col.type_name::regtype),
                    val_1:=col.value #>> '{}',
                    val_2:=f.value,
                    negate:=coalesce(f.negate, false)
                )::int
            ) filter (where col.name is not null) = count(col.name),
            false
        )
    from
        unnest(filters) f
        left join unnest(columns) col
            on f.column_name = col.name;
$$;


--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


--
-- Name: list_changes_sync(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.list_changes_sync(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures the slot is read exactly once.
  consumed AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         realtime.settled_changes(
           slot_name, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM consumed
    WHERE consumed.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM consumed,
         realtime.apply_rls(
           wal := consumed.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE consumed.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Add the generated UUID as 'id' to object payloads that don't have one
    IF jsonb_typeof(payload) <> 'object' OR payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


--
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


--
-- Name: settled_changes(name, integer, text[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.settled_changes(slot_name name, max_changes integer, VARIADIC opts text[]) RETURNS TABLE(lsn pg_lsn, xid xid, data text)
    LANGUAGE plpgsql
    AS $$
declare
  upto pg_lsn;
  total bigint;
  xids xid[];
  starts bigint[];
  snapshot pg_snapshot;
  running_xids xid[];
  xmax_age int;
  cut bigint;
begin
  -- Each statement in a volatile function takes its own snapshot, which is what lets the
  -- check below see a writer that was still in flight when the peek ran. Under REPEATABLE
  -- READ the snapshot never advances, so a deferred change would never be released.
  if current_setting('transaction_isolation') <> 'read committed' then
    raise exception 'realtime.settled_changes requires READ COMMITTED';
  end if;

  -- The peek and the read below cover the same WAL, so the read cannot reach a commit the
  -- check never saw.
  upto := pg_current_wal_flush_lsn();

  -- One entry per transaction, in commit order: its xid and the position of its first
  -- change. The peek uses the caller's own options, so max_changes counts exactly what the
  -- read counts. A non-transactional logical message is emitted as soon as it is decoded,
  -- tagged with the xid of whatever transaction wrote it, so it does not mark where that
  -- transaction starts.
  select coalesce(sum(g.n), 0),
         array_agg(g.x order by g.first) filter (where g.first is not null),
         array_agg(g.first order by g.first) filter (where g.first is not null)
    into total, xids, starts
    from (
      select p.xid as x, count(*) as n,
             min(p.ord) filter (where not case
               when starts_with(p.data, '{"action":"M"') then (p.data::jsonb->>'transactional')::boolean is false
               else false
             end) as first
      from pg_logical_slot_peek_changes(slot_name, upto, max_changes, variadic opts)
           with ordinality as p(lsn, xid, data, ord)
      group by p.xid
    ) g;

  -- Nothing for the caller, but the slot still has to move past what the peek covered.
  if total = 0 then
    perform pg_replication_slot_advance(slot_name, upto);
    return;
  end if;

  if xids is not null then
    -- Taken after the peek is materialized, so a writer that was still in flight during
    -- decoding is guaranteed to show up here.
    snapshot := pg_current_snapshot();

    -- A commit record reaches the WAL before the writer leaves the proc array, so a change
    -- can be decoded while its row is invisible. apply_rls would resolve a policy against a
    -- row it cannot see and authorize it for nobody, while the read consumed it regardless.
    --
    -- xip lists transactions running when the snapshot was taken. It does not cover a writer
    -- whose xid sits at or beyond xmax, which never appears there, so the horizon is checked
    -- too. age() counts backwards from the current xid and so compares correctly across
    -- wraparound.
    select coalesce(array_agg(running.x::xid), array[]::xid[])
      into running_xids
      from pg_snapshot_xip(snapshot) running(x);
    xmax_age := age(pg_snapshot_xmax(snapshot)::xid);

    select min(u.s) into cut
      from unnest(xids, starts) as u(x, s)
      where u.x = any(running_xids) or age(u.x) <= xmax_age;
  end if;

  -- The read stops right after the commit that brings its count to upto_nchanges, so the
  -- count of changes in front of the first unsettled transaction stops it just before that
  -- transaction.
  if cut is null then
    return query
      select p.* from pg_logical_slot_get_changes(slot_name, upto, max_changes, variadic opts) p;
  elsif cut > 1 then
    return query
      select p.* from pg_logical_slot_get_changes(slot_name, upto, (cut - 1)::int, variadic opts) p;
  end if;
end;
$$;


--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        elsif filter.op = 'is'::realtime.equality_op then
            -- `is` requires a keyword RHS rather than a typed literal
            if filter.value not in ('null', 'true', 'false', 'unknown') then
                raise exception 'invalid value for is filter: must be null, true, false, or unknown';
            end if;
            -- IS NULL works for any type, but IS TRUE/FALSE/UNKNOWN require a boolean
            -- operand. Reject the non-null keywords on non-boolean columns here so they
            -- don't abort apply_rls at WAL time.
            if filter.value <> 'null' and col_type <> 'boolean'::regtype then
                raise exception 'is % filter requires a boolean column, got %', filter.value, col_type::text;
            end if;
        elsif filter.op in ('like'::realtime.equality_op, 'ilike'::realtime.equality_op) then
            -- like/ilike apply the text pattern operator (~~); reject column types that
            -- have no such operator instead of failing at WAL time
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = '~~' and oprleft = col_type
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
        elsif filter.op in ('match'::realtime.equality_op, 'imatch'::realtime.equality_op) then
            -- match/imatch apply the regex operators ~ / ~*; reject column types that have
            -- no such operator (e.g. integer) instead of failing at WAL time, mirroring the
            -- like/ilike guard above.
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = case when filter.op = 'imatch'::realtime.equality_op then '~*' else '~' end
                  and oprleft = col_type
                  and oprright = col_type
                  and oprresult = 'boolean'::regtype
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
            -- validate the regex eagerly so a bad pattern is rejected here, not inside
            -- apply_rls where it would abort the WAL stream for the entity
            begin
                perform '' ~ filter.value;
            exception when others then
                raise exception 'invalid regular expression for % filter: %', filter.op::text, sqlerrm;
            end;
        else
            -- eq/neq/lt/lte/gt/gte: value must be coercable to the type
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    -- Apply consistent order to filters so the unique constraint can't be tricked by a
    -- different filter order. negate is part of the sort key.
    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value, f.negate),
        '{}'
    ) from unnest(new.filters) f;

    -- Normalize selected_columns order so ARRAY['a','b'] and ARRAY['b','a'] are treated
    -- as the same subscription group in apply_rls. Preserve an empty array as '{}'
    -- ("primary keys only") so it stays distinct from NULL ("all columns"); array_agg
    -- over an empty set would otherwise collapse '{}' back to NULL.
    if new.selected_columns is not null then
        new.selected_columns = coalesce(
            (
                select array_agg(c order by c)
                from unnest(new.selected_columns) c
            ),
            '{}'::text[]
        );
    end if;

    return new;
end;
$$;


--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


--
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


--
-- Name: delete_lifecycle_objects(uuid[]); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.delete_lifecycle_objects(object_ids uuid[]) RETURNS TABLE(id uuid, is_delete_marker boolean, metadata jsonb)
    LANGUAGE plpgsql
    AS $$
DECLARE
    object_id uuid;
    deleted_row storage.objects%ROWTYPE;
    deleted_ids uuid[];
    deleted_markers boolean[];
    deleted_metadata jsonb[];
    bulk_deleted boolean := false;
BEGIN
    -- Surface pre-existing deferred violations instead of treating them as blocked rows.
    SET CONSTRAINTS ALL IMMEDIATE;
    PERFORM set_config('storage.allow_delete_query', 'true', true);

    -- One subxact keeps the subxid cache from overflowing; rows return only once it commits.
    BEGIN
        WITH deleted AS (
            DELETE FROM storage.objects AS object_row
              WHERE object_row.id = ANY(object_ids) AND object_row.archived_at IS NOT NULL
              RETURNING object_row.id, object_row.is_delete_marker, object_row.metadata
        )
        SELECT array_agg(deleted.id), array_agg(deleted.is_delete_marker), array_agg(deleted.metadata)
          INTO deleted_ids, deleted_markers, deleted_metadata
          FROM deleted;
        bulk_deleted := true;
    EXCEPTION
        WHEN OTHERS THEN
            -- User triggers may use insufficient_privilege to block a row.
            IF SQLSTATE <> '42501' AND left(SQLSTATE, 2) IN ('08', '40', '42', '53', '55', '57', '58', 'XX') THEN
                RAISE;
            END IF;
    END;
    IF bulk_deleted THEN
        RETURN QUERY SELECT * FROM unnest(deleted_ids, deleted_markers, deleted_metadata);
        RETURN;
    END IF;

    FOREACH object_id IN ARRAY object_ids LOOP
        BEGIN
            DELETE FROM storage.objects AS object_row
              WHERE object_row.id = object_id AND object_row.archived_at IS NOT NULL
              RETURNING object_row.* INTO deleted_row;
            IF FOUND THEN
                id := deleted_row.id;
                is_delete_marker := deleted_row.is_delete_marker;
                metadata := deleted_row.metadata;
                RETURN NEXT;
            END IF;
        EXCEPTION
            WHEN OTHERS THEN
                IF SQLSTATE <> '42501' AND left(SQLSTATE, 2) IN ('08', '40', '42', '53', '55', '57', '58', 'XX') THEN
                    RAISE;
                END IF;
        END;
    END LOOP;
END;
$$;


--
-- Name: enforce_bucket_lifecycle_service_role(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.enforce_bucket_lifecycle_service_role() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
  IF current_user::text IS DISTINCT FROM TG_ARGV[0] THEN
    -- Keep this check AFTER caller RLS accepts the proposed row. The API
    -- recognizes this exact signal after rolling back its permission probe.
    RAISE EXCEPTION 'bucket control columns may only be changed by the configured storage service role'
      USING ERRCODE = 'PST01',
            SCHEMA = TG_TABLE_SCHEMA,
            TABLE = TG_TABLE_NAME,
            CONSTRAINT = TG_NAME;
  END IF;

  RETURN NULL;
END;
$$;


--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


--
-- Name: enforce_versioning_status_transition(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.enforce_versioning_status_transition() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.versioning_status = OLD.versioning_status THEN
        RETURN NEW;
    END IF;

    IF NEW.versioning_status = 'DISABLED' OR
       (OLD.versioning_status = 'DISABLED' AND NEW.versioning_status = 'SUSPENDED') THEN
        RAISE EXCEPTION 'Cannot transition bucket versioning status from % to %',
            OLD.versioning_status, NEW.versioning_status;
    END IF;

    RETURN NEW;
END;
$$;


--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE sql IMMUTABLE PARALLEL SAFE
    AS $$
    SELECT reverse(split_part(reverse((string_to_array(name, '/'))[array_length(string_to_array(name, '/'), 1)]), '.', 1))
$$;


--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE sql IMMUTABLE PARALLEL SAFE
    AS $$
    SELECT (string_to_array(name, '/'))[array_length(string_to_array(name, '/'), 1)]
$$;


--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE sql IMMUTABLE PARALLEL SAFE
    AS $$
    SELECT (string_to_array(name, '/'))[1 : array_length(string_to_array(name, '/'), 1) - 1]
$$;


--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN p_delimiter <> ''
         AND position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(
        p_key,
        length(p_prefix)
            + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1))
            + length(p_delimiter) - 1
    )
    ELSE NULL
END;
$$;


--
-- Name: get_size_by_bucket(text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_size_by_bucket(noncurrent_versions text DEFAULT 'include'::text, delete_markers text DEFAULT 'include'::text) RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'include');
    delete_markers := COALESCE(delete_markers, 'include');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'include';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'include';
    END IF;

    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        where (noncurrent_versions != 'exclude' OR obj.archived_at IS NULL)
          and (noncurrent_versions != 'only' OR obj.archived_at IS NOT NULL)
          and (delete_markers != 'exclude' OR NOT obj.is_delete_marker)
          and (delete_markers != 'only' OR obj.is_delete_marker)
        group by obj.bucket_id;
END
$$;


--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text, raw_prefix_param text DEFAULT NULL::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE sql STABLE
    AS $_$
WITH candidates AS (
    SELECT
        upload.key AS object_key,
        CASE
            WHEN position($3 IN substring(upload.key FROM length(coalesce($7, $2)) + 1)) > 0
            THEN left(
                upload.key,
                length(coalesce($7, $2))
                    + position($3 IN substring(upload.key FROM length(coalesce($7, $2)) + 1))
                    + length($3) - 1
            )
            ELSE upload.key
        END AS result_key,
        upload.id,
        upload.created_at,
        position($3 IN substring(upload.key FROM length(coalesce($7, $2)) + 1)) > 0 AS is_common_prefix
    FROM storage.s3_multipart_uploads AS upload
    WHERE upload.bucket_id = $1
      AND upload.key COLLATE "C" LIKE $2 || '%'
), filtered AS (
    SELECT candidate.*
    FROM candidates AS candidate
    WHERE $5 = ''
       OR candidate.result_key COLLATE "C" > $5
       OR (
           candidate.result_key COLLATE "C" = $5
           AND NOT candidate.is_common_prefix
           AND $6 <> ''
           -- A completed or aborted marker repeats the remaining same-key uploads.
           AND COALESCE(
               (candidate.created_at, candidate.id COLLATE "C") > (
                   SELECT marker.created_at, marker.id COLLATE "C"
                   FROM storage.s3_multipart_uploads AS marker
                   WHERE marker.bucket_id = $1
                     AND marker.key COLLATE "C" = $5
                     AND marker.id = $6
               ),
               TRUE
           )
       )
), ranked AS (
    SELECT
        filtered.*,
        row_number() OVER (
            PARTITION BY filtered.result_key COLLATE "C"
            ORDER BY filtered.created_at, filtered.id COLLATE "C"
        ) AS prefix_rank
    FROM filtered
)
SELECT ranked.result_key, ranked.id, ranked.created_at
FROM ranked
WHERE NOT ranked.is_common_prefix OR ranked.prefix_rank = 1
ORDER BY ranked.result_key COLLATE "C", ranked.created_at, ranked.id COLLATE "C"
LIMIT $4;
$_$;


--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text, text, text, timestamp with time zone, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text, next_token_archived_at timestamp with time zone DEFAULT NULL::timestamp with time zone, next_token_version text DEFAULT ''::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_start_relative TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;
    v_version_filter TEXT;

    -- true when noncurrent_versions can return >1 row per name; keeps them
    -- ordered most-recent-first and lets pagination resume mid-key
    v_multi_row BOOLEAN;
    v_name_order TEXT;
    v_exact_range_predicate TEXT;
    v_strict_range_predicate TEXT;
    v_inclusive_range_predicate TEXT;

    -- Seek state for the current name. archived_at is normalized to JavaScript's
    -- millisecond precision and version breaks ties within the same millisecond.
    -- Current rows use 'infinity'; NULL means no tiebreak has been established.
    v_next_seek TEXT;
    v_next_seek_at TIMESTAMPTZ;
    v_next_seek_version TEXT;
    v_next_seek_strict BOOLEAN := false;
    v_cursor_is_folder BOOLEAN;
    v_count INT := 0;
    v_previous_seek TEXT;
    v_previous_seek_at TIMESTAMPTZ;
    v_previous_seek_version TEXT;
    v_previous_count INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;
    v_batch_query_strict TEXT;
    v_delete_marker_peek_query TEXT;
    v_delete_marker_peek_query_strict TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);
    v_next_seek_at := NULL;
    v_next_seek_version := '';

    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'exclude');
    delete_markers := COALESCE(delete_markers, 'exclude');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'exclude';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'exclude';
    END IF;

    v_multi_row := noncurrent_versions IN ('only', 'include');
    v_name_order := CASE WHEN v_is_asc THEN 'ASC' ELSE 'DESC' END;

    v_version_filter := '';
    IF noncurrent_versions = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NULL';
    ELSIF noncurrent_versions = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NOT NULL';
    END IF;
    IF delete_markers = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND NOT o.is_delete_marker';
    ELSIF delete_markers = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.is_delete_marker';
    END IF;

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Keep caller-provided cursors inside the requested prefix range.
    IF v_start <> '' AND v_upper_bound IS NOT NULL THEN
        IF v_is_asc THEN
            IF v_start COLLATE "C" < v_prefix COLLATE "C" THEN
                v_start := '';
            ELSIF v_start COLLATE "C" >= v_upper_bound COLLATE "C" THEN
                RETURN;
            END IF;
        ELSE
            IF v_start COLLATE "C" < v_prefix COLLATE "C" THEN
                RETURN;
            ELSIF v_start COLLATE "C" >= v_upper_bound COLLATE "C" THEN
                v_start := '';
            END IF;
        END IF;
    END IF;

    v_start_relative := substring(v_start FROM length(v_prefix) + 1);

    -- Direction affects only the indexed name range and its ordering. Cursor
    -- state transitions and within-key version ordering stay shared.
    IF v_is_asc THEN
        v_exact_range_predicate := 'TRUE';
        v_strict_range_predicate := 'o.name COLLATE "C" > $2';
        v_inclusive_range_predicate := 'o.name COLLATE "C" >= $2';
        IF v_upper_bound IS NOT NULL THEN
            v_exact_range_predicate := 'o.name COLLATE "C" < $3';
            v_strict_range_predicate := v_strict_range_predicate || ' AND o.name COLLATE "C" < $3';
            v_inclusive_range_predicate := v_inclusive_range_predicate || ' AND o.name COLLATE "C" < $3';
        END IF;
    ELSE
        v_exact_range_predicate := 'TRUE';
        v_strict_range_predicate := 'o.name COLLATE "C" < $2';
        v_inclusive_range_predicate := 'o.name COLLATE "C" < $2';
        IF v_prefix <> '' THEN
            v_exact_range_predicate := 'o.name COLLATE "C" >= $3';
            v_strict_range_predicate := v_strict_range_predicate || ' AND o.name COLLATE "C" >= $3';
            v_inclusive_range_predicate := v_inclusive_range_predicate || ' AND o.name COLLATE "C" >= $3';
        END IF;
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    -- The multi-row order matches the externally serialized cursor exactly:
    -- archived_at at millisecond precision, then version as the final tiebreak.
    --
    -- When v_multi_row, the seek is a keyset tuple comparison ("name > $2 OR
    -- (name = $2 AND tiebreak)") - Postgres won't split that OR into indexable
    -- form (confirmed even with fully literal values), so as one WHERE clause
    -- it forces a full bucket scan filtered row-by-row. Splitting it into two
    -- independently-indexable branches (exact name match with the tiebreak
    -- filter, vs. strictly-past names) combined with UNION ALL lets each
    -- branch keep name as a real index condition; the outer ORDER BY/LIMIT
    -- re-merges them into the same page the single query used to produce.
    IF v_multi_row THEN
        v_batch_query := format(
            $sql$
            SELECT *
            FROM (
                (
                    SELECT o.name, o.id, o.updated_at, o.created_at,
                           o.last_accessed_at, o.metadata, o.version,
                           o.archived_at, o.is_delete_marker, o.is_versioned
                    FROM storage.objects o
                    WHERE o.bucket_id = $1
                      AND o.name COLLATE "C" = $2
                      AND %s
                      AND NOT $7::boolean
                      AND (
                          $5::timestamptz IS NULL
                          OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < $5
                          OR (
                              COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = $5
                              AND COALESCE(o.version, '') > $6
                          )
                      )
                      %s
                    ORDER BY
                        COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC,
                        COALESCE(o.version, '') ASC
                    LIMIT $4
                )
                UNION ALL
                (
                    SELECT o.name, o.id, o.updated_at, o.created_at,
                           o.last_accessed_at, o.metadata, o.version,
                           o.archived_at, o.is_delete_marker, o.is_versioned
                    FROM storage.objects o
                    WHERE o.bucket_id = $1
                      AND %s
                      %s
                    ORDER BY
                        o.name COLLATE "C" %s,
                        COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC,
                        COALESCE(o.version, '') ASC
                    LIMIT $4
                )
            ) sub
            ORDER BY
                sub.name COLLATE "C" %s,
                COALESCE(date_trunc('milliseconds', sub.archived_at), 'infinity'::timestamptz) DESC,
                COALESCE(sub.version, '') ASC
            LIMIT $4
            $sql$,
            v_exact_range_predicate,
            v_version_filter,
            v_strict_range_predicate,
            v_version_filter,
            v_name_order,
            v_name_order
        );
    ELSE
        v_batch_query := format(
            $sql$
            SELECT o.name, o.id, o.updated_at, o.created_at,
                   o.last_accessed_at, o.metadata, o.version,
                   o.archived_at, o.is_delete_marker, o.is_versioned
            FROM storage.objects o
            WHERE o.bucket_id = $1
              AND %s
              %s
            ORDER BY o.name COLLATE "C" %s, o.archived_at DESC
            LIMIT $4
            $sql$,
            v_inclusive_range_predicate,
            v_version_filter,
            v_name_order
        );

        -- Strict counterpart of the query above: used once the single-row
        -- ASC batch advance (below) has left v_next_seek pointing at the
        -- last row already emitted, so an inclusive predicate would
        -- re-match it forever. Only single-row mode ever sets strict mode,
        -- so this variant is never needed when v_multi_row.
        v_batch_query_strict := format(
            $sql$
            SELECT o.name, o.id, o.updated_at, o.created_at,
                   o.last_accessed_at, o.metadata, o.version,
                   o.archived_at, o.is_delete_marker, o.is_versioned
            FROM storage.objects o
            WHERE o.bucket_id = $1
              AND %s
              %s
            ORDER BY o.name COLLATE "C" %s, o.archived_at DESC
            LIMIT $4
            $sql$,
            v_strict_range_predicate,
            v_version_filter,
            v_name_order
        );
    END IF;

    -- The static peek predicates cannot use the partial delete-marker index
    -- once PL/pgSQL switches to a generic plan because whether
    -- is_delete_marker is required remains parameter-dependent. Reuse the
    -- already-specialized batch query with a one-row limit for this sparse
    -- filter so the plan sees a literal `o.is_delete_marker` predicate.
    IF delete_markers = 'only' THEN
        v_delete_marker_peek_query :=
            'SELECT marker_page.name FROM (' || v_batch_query || ') marker_page LIMIT 1';
        IF NOT v_multi_row THEN
            v_delete_marker_peek_query_strict :=
                'SELECT marker_page.name FROM (' || v_batch_query_strict || ') marker_page LIMIT 1';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor performs one specialized initial seek so
            -- partial current-version and delete-marker indexes remain available.
            EXECUTE format(
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1%s%s ORDER BY o.name COLLATE "C" DESC LIMIT 1',
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND o.name COLLATE "C" >= $2 AND o.name COLLATE "C" < $3'
                    ELSE ''
                END,
                v_version_filter
            )
            INTO v_next_seek
            USING _bucket_id, v_prefix, v_upper_bound;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Folder continuation tokens retain their trailing delimiter. A
        -- delimiter-less startAfter is always a literal key boundary.
        v_cursor_is_folder := delimiter_param <> ''
            AND v_start_relative <> ''
            AND right(v_start_relative, length(delimiter_param)) = delimiter_param;

        IF v_cursor_is_folder THEN
            v_next_seek := CASE
                WHEN right(v_start, length(delimiter_param)) = delimiter_param
                    THEN v_start
                ELSE v_start || delimiter_param
            END;
            IF v_is_asc THEN
                v_next_seek := left(v_next_seek, -1)
                    || chr(ascii(right(v_next_seek, 1)) + 1);
            END IF;
            v_next_seek_strict := NOT v_is_asc;
        ELSE
            -- leaf object: when v_multi_row, stay on v_start with the
            -- caller-supplied tiebreak so a page boundary mid-key resumes
            -- that key's remaining rows instead of skipping them. Truncate
            -- to milliseconds like every other v_next_seek_at assignment -
            -- harmless today since object.ts's cursor always round-trips
            -- through JS Date first, but this shouldn't rely on that.
            IF v_multi_row THEN
                v_next_seek := v_start;
                v_next_seek_at := date_trunc('milliseconds', next_token_archived_at);
                v_next_seek_version := coalesce(next_token_version, '');
                v_next_seek_strict := coalesce(next_token, '') = '';
            ELSIF v_is_asc THEN
                v_next_seek := v_start;
                v_next_seek_strict := true;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        v_previous_seek := v_next_seek;
        v_previous_seek_at := v_next_seek_at;
        v_previous_seek_version := v_next_seek_version;
        v_previous_count := v_count;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        -- v_multi_row is branched here (rather than folded into the WHERE
        -- clause as a bound parameter) so each concrete query keeps an
        -- unconditional seek predicate - once PL/pgSQL switches to its
        -- cached generic plan (after 5 calls), a parameter-gated
        -- "(NOT v_multi_row AND name >= $x) OR (v_multi_row AND ...)"
        -- predicate stops the planner from using name as an index
        -- condition at all, degrading every subsequent peek to a full
        -- index scan filtered row-by-row instead of a bounded range scan.
        -- v_multi_row's seek predicate is a keyset tuple comparison
        -- ("name > x OR (name = x AND tiebreak)") - Postgres does not
        -- split this OR into indexable form even with fully literal
        -- values, so it falls back to a full scan filtered row-by-row.
        -- Splitting it into two independently-indexable branches (exact
        -- name match with the tiebreak filter, vs. strictly-past name)
        -- combined with UNION ALL lets each branch keep name as a real
        -- index condition; the outer ORDER BY/LIMIT picks whichever of
        -- the (at most 2) rows sorts first.
        IF delete_markers = 'only' THEN
            EXECUTE CASE WHEN v_next_seek_strict AND NOT v_multi_row
                THEN v_delete_marker_peek_query_strict
                ELSE v_delete_marker_peek_query
            END
                INTO v_peek_name
                USING _bucket_id, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END,
                    1, v_next_seek_at, v_next_seek_version, v_next_seek_strict;
        ELSIF v_multi_row THEN
            IF v_is_asc THEN
                IF v_upper_bound IS NOT NULL THEN
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND o.name COLLATE "C" < v_upper_bound
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" > v_next_seek AND o.name COLLATE "C" < v_upper_bound
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" ASC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" ASC LIMIT 1;
                ELSE
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" > v_next_seek
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" ASC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" ASC LIMIT 1;
                END IF;
            ELSE
                IF v_upper_bound IS NOT NULL THEN
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND o.name COLLATE "C" >= v_prefix
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" DESC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" DESC LIMIT 1;
                ELSE
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" DESC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" DESC LIMIT 1;
                END IF;
            END IF;
        ELSE
            -- Single-row mode is always noncurrent_versions='exclude'. Keep
            -- this predicate literal so generic plans use the current index.
            IF v_is_asc THEN
                IF v_next_seek_strict AND v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" > v_next_seek
                      AND o.name COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                ELSIF v_next_seek_strict THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" > v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                ELSIF v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" >= v_next_seek
                      AND o.name COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                ELSE
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" >= v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                END IF;
            ELSE
                IF v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" < v_next_seek
                      AND o.name COLLATE "C" >= v_prefix
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" DESC LIMIT 1;
                ELSE
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" < v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" DESC LIMIT 1;
                END IF;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := v_common_prefix;
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            version := NULL;
            archived_at := NULL;
            is_delete_marker := NULL;
            is_versioned := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1)
                    || chr(ascii(right(v_common_prefix, 1)) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
            v_next_seek_at := NULL;
            v_next_seek_version := '';
            v_next_seek_strict := NOT v_is_asc;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE CASE WHEN v_next_seek_strict AND NOT v_multi_row THEN v_batch_query_strict ELSE v_batch_query END
                USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size, v_next_seek_at, v_next_seek_version,
                v_next_seek_strict
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it. Reset
                    -- strict mode too it may have been set by an earlier
                    -- row in this same batch (see the single-row ASC advance
                    -- below), and v_next_seek here is the folder-triggering
                    -- row's own name, which the next peek must find inclusively.
                    v_next_seek := CASE
                        WHEN v_is_asc THEN v_current.name
                        ELSE v_current.name || delimiter_param
                    END;
                    v_next_seek_at := NULL;
                    v_next_seek_version := '';
                    v_next_seek_strict := false;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                version := v_current.version;
                archived_at := v_current.archived_at;
                is_delete_marker := v_current.is_delete_marker;
                is_versioned := v_current.is_versioned;
                RETURN NEXT;
                v_count := v_count + 1;

                -- when v_multi_row, stay on this name and record its
                -- archived_at as the new tiebreak so remaining rows for the
                -- same key are picked up before moving to the next name
                IF v_multi_row THEN
                    v_next_seek := v_current.name;
                    v_next_seek_at := COALESCE(date_trunc('milliseconds', v_current.archived_at), 'infinity'::timestamptz);
                    v_next_seek_version := COALESCE(v_current.version, '');
                    v_next_seek_strict := false;
                ELSIF v_is_asc THEN
                    -- Appending the delimiter as a fake lexical successor
                    -- would skip a real key like `name || '!'` (or any
                    -- character sorting below the delimiter), which sorts
                    -- between `name` and `name || delimiter`. Track the real
                    -- name and mark the next comparison strict instead.
                    v_next_seek := v_current.name;
                    v_next_seek_strict := true;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;

        IF v_count = v_previous_count
           AND v_next_seek IS NOT DISTINCT FROM v_previous_seek
           AND v_next_seek_at IS NOT DISTINCT FROM v_previous_seek_at
           AND v_next_seek_version IS NOT DISTINCT FROM v_previous_seek_version THEN
            RAISE EXCEPTION 'storage.list_objects_with_delimiter made no progress at seek (%, %, %)',
                v_next_seek, v_next_seek_at, v_next_seek_version;
        END IF;
    END LOOP;
END;
$_$;


--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


--
-- Name: protect_active_lifecycle_states(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.protect_active_lifecycle_states() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM storage.bucket_lifecycle_states
        WHERE bucket_id = OLD.id
          AND NOT (
              continuation IS NULL
              OR (continuation @> '{"continuationVersion": 1}' AND continuation #> '{batch,inFlight}' IS NULL)
          )
    ) THEN
        RAISE EXCEPTION 'update or delete on table "buckets" violates foreign key constraint "bucket_lifecycle_states_bucket_id_fkey" on table "bucket_lifecycle_states"'
            USING ERRCODE = 'foreign_key_violation',
                  DETAIL = format('Key (id)=(%s) is still referenced from table "bucket_lifecycle_states".', OLD.id),
                  SCHEMA = 'storage',
                  TABLE = 'bucket_lifecycle_states',
                  CONSTRAINT = 'bucket_lifecycle_states_bucket_id_fkey';
    END IF;
    RETURN OLD;
END;
$$;


--
-- Name: protect_bucket_control_columns(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.protect_bucket_control_columns() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
  configuration_changed boolean;
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.lifecycle_configuration IS NOT NULL
       OR NEW.lifecycle_configuration_generation IS NOT NULL THEN
      IF NOT pg_has_role(current_user, TG_ARGV[0], 'MEMBER') THEN
        RAISE EXCEPTION 'only members of the configured storage service role may insert lifecycle policy state'
          USING ERRCODE = '42501',
                HINT = format(
                  'Insert with both lifecycle columns NULL and configure lifecycle through the Storage API afterward, or insert as a member of %I.',
                  TG_ARGV[0]
                );
      END IF;
    END IF;

    RETURN NEW;
  END IF;

  configuration_changed =
    OLD.lifecycle_configuration IS DISTINCT FROM NEW.lifecycle_configuration
    OR OLD.lifecycle_configuration_generation IS DISTINCT FROM NEW.lifecycle_configuration_generation;

  IF NOT configuration_changed THEN
    RETURN NEW;
  END IF;

  IF NEW.type IS DISTINCT FROM 'STANDARD' THEN
    RAISE EXCEPTION 'bucket versioning and lifecycle controls require a Standard bucket'
      USING ERRCODE = '0A000';
  END IF;

  IF NEW.lifecycle_configuration IS NULL
     AND NEW.lifecycle_configuration_generation IS NULL THEN
    RETURN NEW;
  END IF;

  IF NEW.lifecycle_configuration IS NULL
     OR NEW.lifecycle_configuration_generation IS NULL
     OR OLD.lifecycle_configuration IS NOT DISTINCT FROM NEW.lifecycle_configuration
     OR OLD.lifecycle_configuration_generation IS NOT DISTINCT FROM NEW.lifecycle_configuration_generation THEN
    RAISE EXCEPTION 'a changed lifecycle policy requires a new non-null generation'
      USING ERRCODE = '22023';
  END IF;

  RETURN NEW;
END;
$$;


--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


--
-- Name: reconcile_lifecycle_state(text, boolean); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.reconcile_lifecycle_state(target_bucket_id text, policy_changed boolean) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
    bucket storage.buckets%ROWTYPE;
    active boolean;
    idle boolean;
    state_generation uuid;
BEGIN
    SELECT * INTO bucket FROM storage.buckets WHERE id = target_bucket_id FOR NO KEY UPDATE;
    IF NOT FOUND THEN
        RETURN;
    END IF;

    SELECT continuation IS NULL OR (
               continuation @> '{"continuationVersion": 1}'
               AND continuation #> '{batch,inFlight}' IS NULL
           ), generation
    INTO idle, state_generation
    FROM storage.bucket_lifecycle_states
    WHERE bucket_id = target_bucket_id
    FOR UPDATE;

    IF bucket.lifecycle_configuration IS NULL THEN
        DELETE FROM storage.bucket_lifecycle_states
        WHERE bucket_id = target_bucket_id
          AND idle IS TRUE;

        UPDATE storage.bucket_lifecycle_states
        SET next_run_at = clock_timestamp(), updated_at = clock_timestamp()
        WHERE bucket_id = target_bucket_id
          AND idle IS NOT TRUE;
        RETURN;
    END IF;

    active := bucket.versioning_status <> 'DISABLED'
        AND bucket.lifecycle_configuration @> '{"rules":[{"status":"Enabled"}]}'::jsonb;

    -- The state row records the generation it was reconciled with so callers need not detect
    -- policy changes. Rows without a recorded generation keep their work.
    policy_changed := policy_changed OR (
        state_generation IS NOT NULL AND state_generation <> bucket.lifecycle_configuration_generation
    );

    INSERT INTO storage.bucket_lifecycle_states AS state (bucket_id, generation, next_run_at)
    VALUES (bucket.id, bucket.lifecycle_configuration_generation, CASE WHEN active THEN clock_timestamp() END)
    ON CONFLICT (bucket_id) DO UPDATE
    SET next_run_at = CASE
            WHEN policy_changed THEN
                CASE WHEN active OR idle IS NOT TRUE THEN clock_timestamp() END
            ELSE EXCLUDED.next_run_at
        END,
        generation = EXCLUDED.generation,
        claim_id = CASE WHEN policy_changed AND idle IS TRUE
                        THEN NULL ELSE state.claim_id END,
        claim_until = CASE WHEN policy_changed AND idle IS TRUE
                           THEN NULL ELSE state.claim_until END,
        continuation = CASE WHEN policy_changed AND idle IS TRUE
                            THEN NULL ELSE state.continuation END,
        failure_count = CASE WHEN policy_changed AND idle IS TRUE
                             THEN 0 ELSE state.failure_count END,
        last_error = CASE WHEN policy_changed AND idle IS TRUE
                          THEN NULL ELSE state.last_error END,
        updated_at = clock_timestamp()
    WHERE policy_changed OR (state.next_run_at IS NULL AND EXCLUDED.next_run_at IS NOT NULL);
END;
$$;


--
-- Name: search(text, text, integer, integer, integer, text, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_prefix_len INT;
    v_prefix_start INT;
    v_combined_levels INT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;
    v_version_filter TEXT;
    v_multi_row BOOLEAN;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;
    v_delete_marker_peek_query TEXT;
    v_delete_marker_peek_query_strict TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_next_seek_at TIMESTAMPTZ;
    v_next_seek_version TEXT;
    v_next_seek_strict BOOLEAN := false;
    v_count INT := 0;
    v_skipped INT := 0;
    v_previous_seek TEXT;
    v_previous_seek_at TIMESTAMPTZ;
    v_previous_seek_version TEXT;
    v_previous_count INT;
    v_previous_skipped INT;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_prefix_len := length(coalesce(prefix, ''));
    v_prefix_start := coalesce(array_length(string_to_array(coalesce(prefix, ''), v_delimiter), 1), 1);
    v_combined_levels := coalesce(array_length(string_to_array(v_prefix, v_delimiter), 1), 1);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);
    v_next_seek_at := NULL;
    v_next_seek_version := '';

    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'exclude');
    delete_markers := COALESCE(delete_markers, 'exclude');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'exclude';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'exclude';
    END IF;

    v_multi_row := noncurrent_versions IN ('only', 'include');

    v_version_filter := '';
    IF noncurrent_versions = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NULL';
    ELSIF noncurrent_versions = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NOT NULL';
    END IF;
    IF delete_markers = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND NOT o.is_delete_marker';
    ELSIF delete_markers = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.is_delete_marker';
    END IF;

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT array_to_string(path_tokens[$1:$2], '/') AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $3 || '%%'
                  AND bucket_id = $4
                  AND array_length(objects.path_tokens, 1) <> $2
                  AND ($7 != 'exclude' OR objects.archived_at IS NULL)
                  AND ($7 != 'only' OR objects.archived_at IS NOT NULL)
                  AND ($8 != 'exclude' OR NOT objects.is_delete_marker)
                  AND ($8 != 'only' OR objects.is_delete_marker)
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata,
                   NULL::text AS version,
                   NULL::timestamptz AS archived_at,
                   NULL::boolean AS is_delete_marker,
                   NULL::boolean AS is_versioned FROM folders)
            UNION ALL
            (SELECT array_to_string(path_tokens[$1:$2], '/') AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata,
                   version, archived_at, is_delete_marker, is_versioned
             FROM storage.objects
             WHERE objects.name ILIKE $3 || '%%'
               AND bucket_id = $4
               AND array_length(objects.path_tokens, 1) = $2
               AND ($7 != 'exclude' OR objects.archived_at IS NULL)
               AND ($7 != 'only' OR objects.archived_at IS NOT NULL)
               AND ($8 != 'exclude' OR NOT objects.is_delete_marker)
               AND ($8 != 'only' OR objects.is_delete_marker)
             -- name, then version, as tiebreaks so two versions of the same
             -- key tying on the sort column still sort deterministically
             ORDER BY %I %s, name COLLATE "C" %s, COALESCE(version, '') %s)
            LIMIT $5 OFFSET $6
            $sql$, v_sort_order, v_order_by, v_sort_order, v_sort_order, v_sort_order
        ) USING v_prefix_start, v_combined_levels, v_prefix, bucketname, v_limit, offsets, noncurrent_versions, delete_markers;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build a resume-safe batch query. The exact-name branch returns remaining
    -- versions after the current (archived_at, version) boundary; the strict
    -- name branch returns subsequent keys. UNION ALL keeps both predicates
    -- independently indexable.
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" > $2 AND lower(o.name) COLLATE "C" < $3' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" ASC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" > $2' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" ASC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 AND lower(o.name) COLLATE "C" >= $3' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" DESC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" DESC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" DESC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" DESC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        END IF;
    END IF;

    -- Keep the delete-marker predicate literal so the cached generic
    -- plan can use idx_objects_delete_markers during the main-loop peek.
    IF delete_markers = 'only' THEN
        IF v_multi_row THEN
            v_delete_marker_peek_query :=
                'SELECT marker_page.name FROM (' || v_batch_query || ') marker_page LIMIT 1';
        ELSIF v_is_asc THEN
            -- Two separate literal query strings, not one gated by a bound
            -- boolean: folding "$n AND op1 OR NOT $n AND op2" into a single
            -- query defeats the generic plan's ability to push either
            -- comparison into the index. Branching in PL/pgSQL control flow
            -- instead keeps each query's index condition intact.
            v_delete_marker_peek_query :=
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1 ' ||
                'AND lower(o.name) COLLATE "C" >= $2' ||
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND lower(o.name) COLLATE "C" < $3'
                    ELSE ''
                END ||
                v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1';
            -- Strict variant: used once the single-row ASC batch advance
            -- (below) has left v_next_seek pointing at the last row already
            -- emitted, so a plain >= would re-match it forever.
            v_delete_marker_peek_query_strict :=
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1 ' ||
                'AND lower(o.name) COLLATE "C" > $2' ||
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND lower(o.name) COLLATE "C" < $3'
                    ELSE ''
                END ||
                v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1';
        ELSE
            v_delete_marker_peek_query :=
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1 ' ||
                'AND lower(o.name) COLLATE "C" < $2' ||
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND lower(o.name) COLLATE "C" >= $3'
                    ELSE ''
                END ||
                v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC performs one specialized initial seek so partial current-version
        -- and delete-marker indexes remain available.
        EXECUTE format(
            'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1%s%s ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1',
            CASE WHEN v_upper_bound IS NOT NULL
                THEN ' AND lower(o.name) COLLATE "C" >= $2 AND lower(o.name) COLLATE "C" < $3'
                ELSE ''
            END,
            v_version_filter
        )
        INTO v_peek_name
        USING bucketname, v_prefix_lower, v_upper_bound;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch and
    -- the delete-marker-only path
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        v_previous_seek := v_next_seek;
        v_previous_seek_at := v_next_seek_at;
        v_previous_seek_version := v_next_seek_version;
        v_previous_count := v_count;
        v_previous_skipped := v_skipped;

        -- STEP 1: PEEK
        v_peek_name := NULL;
        IF delete_markers = 'only' THEN
            EXECUTE CASE WHEN v_next_seek_strict
                THEN v_delete_marker_peek_query_strict
                ELSE v_delete_marker_peek_query
            END
                INTO v_peek_name
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END,
                    1, v_next_seek_at, v_next_seek_version;
        ELSIF v_multi_row AND v_next_seek_at IS NOT NULL THEN
            SELECT o.name INTO v_peek_name
            FROM storage.objects o
            WHERE o.bucket_id = bucketname
              AND lower(o.name) COLLATE "C" = v_next_seek
              AND (COALESCE(o.archived_at, 'infinity'::timestamptz) < v_next_seek_at
                   OR (COALESCE(o.archived_at, 'infinity'::timestamptz) = v_next_seek_at
                       AND COALESCE(o.version, '') > v_next_seek_version))
              AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
              AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
              AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
              AND (delete_markers != 'only' OR o.is_delete_marker)
            ORDER BY COALESCE(o.archived_at, 'infinity'::timestamptz) DESC,
                     COALESCE(o.version, '') ASC
            LIMIT 1;

            -- The current key is exhausted. Clear its version boundary and
            -- make the following ASC name peek strict. Appending '/' is not a
            -- valid lexical successor because keys ending in characters such
            -- as '!' sort between the exhausted name and name || '/'.
            IF v_peek_name IS NULL THEN
                IF v_is_asc THEN
                    v_next_seek_strict := true;
                END IF;
                v_next_seek_at := NULL;
                v_next_seek_version := '';
            END IF;
        END IF;

        -- Single-row mode is always noncurrent_versions='exclude'. Keep the
        -- current-row predicate literal so generic plans use the current index.
        IF delete_markers != 'only' AND v_peek_name IS NULL AND NOT v_multi_row THEN
            IF v_is_asc THEN
                IF v_next_seek_strict AND v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                ELSIF v_next_seek_strict THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                ELSIF v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                ELSE
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                END IF;
            ELSIF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                  AND o.archived_at IS NULL
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                  AND o.archived_at IS NULL
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        ELSIF delete_markers != 'only' AND v_peek_name IS NULL AND v_is_asc THEN
            IF v_next_seek_strict AND v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSIF v_next_seek_strict THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSIF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSIF delete_markers != 'only' AND v_peek_name IS NULL THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- If the peek landed on a different key than we were tracking, any
        -- version boundary belongs to the OLD key and must not leak into the
        -- new one - e.g. the deleteMarkers='only' peek doesn't know or care
        -- whether it's continuing the same key or jumping to a new one, so
        -- it never clears these itself.
        IF lower(v_peek_name) IS DISTINCT FROM v_next_seek THEN
            v_next_seek_at := NULL;
            v_next_seek_version := '';
        END IF;

        -- The peek is authoritative for the next key to process. This is
        -- especially important after exhausting a multi-version key: the
        -- version boundary has been cleared, so executing the batch against
        -- a stale v_next_seek would replay every version of that old key.
        v_next_seek := lower(v_peek_name);
        v_next_seek_strict := false;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := substring(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter) from v_prefix_len + 1);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                version := NULL;
                archived_at := NULL;
                is_delete_marker := NULL;
                is_versioned := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
            v_next_seek_at := NULL;
            v_next_seek_version := '';
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size,
                    v_next_seek_at, v_next_seek_version
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it. Reset
                    -- strict mode too - it may have been set by an earlier
                    -- row in this same batch (see the single-row ASC advance
                    -- below), and v_next_seek here is the folder-triggering
                    -- row's own name, which the next peek must find inclusively.
                    v_next_seek := CASE
                        WHEN v_is_asc THEN lower(v_current.name)
                        ELSE lower(v_current.name) || v_delimiter
                    END;
                    v_next_seek_at := NULL;
                    v_next_seek_version := '';
                    v_next_seek_strict := false;
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := substring(v_current.name from v_prefix_len + 1);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    version := v_current.version;
                    archived_at := v_current.archived_at;
                    is_delete_marker := v_current.is_delete_marker;
                    is_versioned := v_current.is_versioned;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Multi-row mode must remain on this key until all of its
                -- versions have crossed the internal batch boundary.
                IF v_multi_row THEN
                    v_next_seek := lower(v_current.name);
                    v_next_seek_at := COALESCE(v_current.archived_at, 'infinity'::timestamptz);
                    v_next_seek_version := COALESCE(v_current.version, '');
                ELSIF v_is_asc THEN
                    -- Appending the delimiter as a fake lexical successor would
                    -- skip a real key like `name || '!'` (or any character
                    -- sorting below the delimiter), which sorts between `name`
                    -- and `name || delimiter`. Track the real name and mark the
                    -- next comparison strict instead - same fix as the
                    -- exhausted-key case above.
                    v_next_seek := lower(v_current.name);
                    v_next_seek_strict := true;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;

        IF v_count = v_previous_count
           AND v_skipped = v_previous_skipped
           AND v_next_seek IS NOT DISTINCT FROM v_previous_seek
           AND v_next_seek_at IS NOT DISTINCT FROM v_previous_seek_at
           AND v_next_seek_version IS NOT DISTINCT FROM v_previous_seek_version THEN
            RAISE EXCEPTION 'storage.search made no progress at seek (%, %, %)',
                v_next_seek, v_next_seek_at, v_next_seek_version;
        END IF;
    END LOOP;
END;
$_$;


--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text, p_start_after_version text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
    v_prefix_pattern text;
    v_sort_order text;
    v_sort_column text;
    v_version_tiebreak text;
BEGIN
    v_prefix := coalesce(p_prefix, '');
    -- Keep the raw prefix for common-prefix calculations and escape only LIKE metacharacters.
    v_prefix_pattern := replace(v_prefix, chr(92), chr(92) || chr(92));
    v_prefix_pattern := replace(v_prefix_pattern, '%', chr(92) || '%');
    v_prefix_pattern := replace(v_prefix_pattern, '_', chr(92) || '_');

    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'exclude');
    delete_markers := COALESCE(delete_markers, 'exclude');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'exclude';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'exclude';
    END IF;

    -- $9 is only populated in multi-row mode; it's always '' otherwise, so
    -- only use each row's real version as a tiebreak in multi-row mode.
    v_version_tiebreak := CASE WHEN noncurrent_versions IN ('only', 'include') THEN 'COALESCE(version, '''')' ELSE '''''' END;

    -- Defense-in-depth: this function is independently reachable and must
    -- not trust p_sort_order/p_sort_column to already be validated by a
    -- caller. Normalize to the same strict allow-list storage.search_v2
    -- uses before interpolating anything into dynamic SQL below.
    v_sort_order := lower(coalesce(p_sort_order, 'asc'));
    IF v_sort_order NOT IN ('asc', 'desc') THEN
        v_sort_order := 'asc';
    END IF;

    v_sort_column := lower(coalesce(p_sort_column, 'updated_at'));
    IF v_sort_column NOT IN ('updated_at', 'created_at') THEN
        v_sort_column := 'updated_at';
    END IF;

    IF v_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                o.version AS obj_version,
                o.archived_at AS obj_archived_at,
                o.is_delete_marker AS obj_is_delete_marker,
                o.is_versioned AS obj_is_versioned,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $10 || '%%'
              AND ($7 != 'exclude' OR o.archived_at IS NULL)
              AND ($7 != 'only' OR o.archived_at IS NOT NULL)
              AND ($8 != 'exclude' OR NOT o.is_delete_marker)
              AND ($8 != 'only' OR o.is_delete_marker)
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                common_prefix AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                NULL::text AS version,
                NULL::timestamptz AS archived_at,
                NULL::boolean AS is_delete_marker,
                NULL::boolean AS is_versioned,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                obj_version AS version,
                obj_archived_at AS archived_at,
                obj_is_delete_marker AS is_delete_marker,
                obj_is_versioned AS is_versioned,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz),
                    name COLLATE "C",
                    %s
                ) %s ROW(
                    -- truncated the same way as the stored value above
                    date_trunc('milliseconds', COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz)),
                    $5,
                    $9
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata,
            version,
            archived_at,
            is_delete_marker,
            is_versioned
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s,
            COALESCE(version, '') %s
        LIMIT $4
    $sql$,
        v_sort_column,
        v_version_tiebreak,
        v_cursor_op,
        v_sort_column,
        v_sort_order,
        v_sort_order,
        v_sort_order
    );

    -- version is the third tiebreak component for two versions of the same
    -- key tying on both timestamp and name (see filtered CTE / ORDER BY above)
    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after, noncurrent_versions, delete_markers, coalesce(p_start_after_version, ''), v_prefix_pattern;
END;
$_$;


--
-- Name: search_v2(text, text, integer, integer, text, text, text, text, text, text, timestamp with time zone, text, boolean); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text, start_after_archived_at timestamp with time zone DEFAULT NULL::timestamp with time zone, start_after_version text DEFAULT ''::text, start_after_is_continuation boolean DEFAULT false) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata,
            l.version,
            l.archived_at,
            l.is_delete_marker,
            l.is_versioned
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            CASE WHEN start_after_is_continuation THEN '' ELSE start_after END,
            CASE WHEN start_after_is_continuation THEN start_after ELSE '' END,
            v_sort_ord,
            noncurrent_versions,
            delete_markers,
            start_after_archived_at,
            start_after_version
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after,
            noncurrent_versions, delete_markers, start_after_version
        );
    END IF;
END;
$$;


--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


--
-- Name: wake_lifecycle_state(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.wake_lifecycle_state() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
    IF TG_OP = 'INSERT' AND NEW.lifecycle_configuration IS NULL THEN
        RETURN NEW;
    END IF;

    PERFORM storage.reconcile_lifecycle_state(NEW.id, false);
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    custom_claims_allowlist text[] DEFAULT '{}'::text[] NOT NULL,
    client_auth_method text DEFAULT 'client_secret'::text NOT NULL,
    client_assertion_audience text,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: mfa_recovery_code_sets; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_recovery_code_sets (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    mfa_factor_id uuid NOT NULL,
    failed_verification_count integer DEFAULT 0 NOT NULL,
    verification_locked_until timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT mfa_recovery_code_sets_failed_verification_count_check CHECK ((failed_verification_count >= 0))
);


--
-- Name: mfa_recovery_codes; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_recovery_codes (
    id uuid NOT NULL,
    mfa_recovery_code_set_id uuid NOT NULL,
    code_hash text NOT NULL,
    consumed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    link_token_hash text,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: -
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: -
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    dedicated_scope boolean,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: scim_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.scim_tokens (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    token_hash text NOT NULL,
    prefix text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    revoked_at timestamp with time zone,
    last_used_at timestamp with time zone,
    CONSTRAINT scim_tokens_expires_at_future CHECK (((expires_at IS NULL) OR (expires_at > created_at))),
    CONSTRAINT scim_tokens_revoked_after_created CHECK (((revoked_at IS NULL) OR (revoked_at >= created_at))),
    CONSTRAINT scim_tokens_token_hash_check CHECK ((token_hash ~ '^[0-9a-f]{64}$'::text))
);


--
-- Name: scim_users; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.scim_users (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    user_id uuid,
    resource jsonb NOT NULL,
    user_name text GENERATED ALWAYS AS (lower((resource ->> 'userName'::text))) STORED NOT NULL,
    external_id text GENERATED ALWAYS AS ((resource ->> 'externalId'::text)) STORED,
    active boolean GENERATED ALWAYS AS (COALESCE(((resource ->> 'active'::text))::boolean, true)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone
);


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


--
-- Name: agenda_links; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agenda_links (
    escola_id uuid NOT NULL,
    codigo text DEFAULT substr(replace((gen_random_uuid())::text, '-'::text, ''::text), 1, 20) NOT NULL,
    trocado_em timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: agenda_tentativas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agenda_tentativas (
    id bigint NOT NULL,
    chave text NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: agenda_tentativas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.agenda_tentativas ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.agenda_tentativas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: agendamentos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agendamentos (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    equipamento_id uuid NOT NULL,
    funcionario_id uuid NOT NULL,
    data date NOT NULL,
    horario smallint NOT NULL,
    origem text NOT NULL,
    criado_por uuid,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    cancelado_em timestamp with time zone,
    cancelado_por uuid,
    cancelado_pelo_professor boolean DEFAULT false NOT NULL,
    cancelado_motivo text,
    CONSTRAINT agendamentos_check CHECK (((cancelado_em IS NULL) = (cancelado_motivo IS NULL))),
    CONSTRAINT agendamentos_horario_check CHECK (((horario >= 1) AND (horario <= 8))),
    CONSTRAINT agendamentos_origem_check CHECK ((origem = ANY (ARRAY['link'::text, 'balcao'::text])))
);


--
-- Name: avisos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avisos (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid,
    destino text NOT NULL,
    tipo text NOT NULL,
    item_id uuid,
    remessa_id uuid,
    mensagem text NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    lido boolean DEFAULT false NOT NULL,
    lido_por uuid,
    lido_em timestamp with time zone,
    CONSTRAINT avisos_destino_check CHECK ((destino = ANY (ARRAY['escola'::text, 'secretaria'::text]))),
    CONSTRAINT avisos_tipo_check CHECK ((tipo = ANY (ARRAY['estoque_baixo'::text, 'remessa_pendente'::text, 'diferenca_recebimento'::text, 'entrada_sem_remessa'::text])))
);


--
-- Name: copias_dados; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.copias_dados (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    feita_por uuid DEFAULT auth.uid(),
    escola_id uuid,
    origem text DEFAULT 'download'::text NOT NULL,
    feita_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT copias_dados_origem_check CHECK ((origem = ANY (ARRAY['download'::text, 'rotina_semanal'::text])))
);


--
-- Name: emprestimos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.emprestimos (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    livro_id uuid NOT NULL,
    escola_id uuid NOT NULL,
    leitor_nome text NOT NULL,
    leitor_tipo text DEFAULT 'aluno'::text NOT NULL,
    ano text,
    professora text,
    turno text,
    retirado_em date DEFAULT cgd.hoje() NOT NULL,
    prevista_em date NOT NULL,
    devolvido_em date,
    registrado_por uuid DEFAULT auth.uid(),
    devolvido_por uuid,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT emprestimos_check CHECK ((prevista_em >= retirado_em)),
    CONSTRAINT emprestimos_leitor_nome_check CHECK ((length(btrim(leitor_nome)) > 0)),
    CONSTRAINT emprestimos_leitor_tipo_check CHECK ((leitor_tipo = ANY (ARRAY['aluno'::text, 'professor'::text]))),
    CONSTRAINT emprestimos_turno_check CHECK (((turno IS NULL) OR (turno = ANY (ARRAY['Manhã'::text, 'Tarde'::text, 'Integral'::text]))))
);


--
-- Name: emprestimos_externos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.emprestimos_externos (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    item text NOT NULL,
    quantidade integer DEFAULT 1 NOT NULL,
    qtd_devolvida integer DEFAULT 0 NOT NULL,
    quem_levou text NOT NULL,
    setor text NOT NULL,
    retirado_em date DEFAULT cgd.hoje() NOT NULL,
    prevista_em date NOT NULL,
    foto_path text NOT NULL,
    registrado_por uuid DEFAULT auth.uid(),
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    encerrado_em date,
    CONSTRAINT emprestimos_externos_check CHECK ((prevista_em > retirado_em)),
    CONSTRAINT emprestimos_externos_check1 CHECK ((qtd_devolvida <= quantidade)),
    CONSTRAINT emprestimos_externos_check2 CHECK (((encerrado_em IS NULL) = (qtd_devolvida < quantidade))),
    CONSTRAINT emprestimos_externos_foto_path_check CHECK ((length(btrim(foto_path)) > 0)),
    CONSTRAINT emprestimos_externos_item_check CHECK ((length(btrim(item)) > 0)),
    CONSTRAINT emprestimos_externos_qtd_devolvida_check CHECK ((qtd_devolvida >= 0)),
    CONSTRAINT emprestimos_externos_quantidade_check CHECK (((quantidade >= 1) AND (quantidade <= 9999))),
    CONSTRAINT emprestimos_externos_quem_levou_check CHECK ((length(btrim(quem_levou)) > 0)),
    CONSTRAINT emprestimos_externos_setor_check CHECK ((length(btrim(setor)) > 0))
);


--
-- Name: emprestimos_externos_devolucoes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.emprestimos_externos_devolucoes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    emprestimo_id uuid NOT NULL,
    escola_id uuid NOT NULL,
    quantidade integer NOT NULL,
    foto_path text,
    devolvido_em date DEFAULT cgd.hoje() NOT NULL,
    devolvido_por uuid DEFAULT auth.uid(),
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT emprestimos_externos_devolucoes_quantidade_check CHECK ((quantidade >= 1))
);


--
-- Name: equipamentos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.equipamentos (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    nome text NOT NULL,
    quantidade integer DEFAULT 1 NOT NULL,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT equipamentos_nome_check CHECK ((length(btrim(nome)) > 0)),
    CONSTRAINT equipamentos_quantidade_check CHECK ((quantidade >= 1))
);


--
-- Name: escolas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.escolas (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    nome text NOT NULL,
    localidade text NOT NULL,
    ativa boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    logo_path text,
    tipo text DEFAULT 'escola'::text NOT NULL,
    CONSTRAINT escolas_localidade_check CHECK ((localidade = ANY (ARRAY['Curral de Dentro'::text, 'Maristela'::text, 'Zona rural'::text]))),
    CONSTRAINT escolas_nome_check CHECK ((length(btrim(nome)) > 0)),
    CONSTRAINT escolas_tipo_check CHECK ((tipo = ANY (ARRAY['escola'::text, 'sme'::text])))
);


--
-- Name: funcionario_contatos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.funcionario_contatos (
    funcionario_id uuid NOT NULL,
    escola_id uuid NOT NULL,
    telefone text NOT NULL,
    atualizado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT funcionario_contatos_telefone_check CHECK ((telefone ~ '^[0-9]{10,11}$'::text))
);


--
-- Name: funcionarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.funcionarios (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    nome text NOT NULL,
    funcao text NOT NULL,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT funcionarios_funcao_check CHECK ((length(btrim(funcao)) > 0)),
    CONSTRAINT funcionarios_nome_check CHECK ((length(btrim(nome)) > 0))
);


--
-- Name: inventario_itens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventario_itens (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    inventario_id uuid NOT NULL,
    sala_id uuid NOT NULL,
    item_id uuid NOT NULL,
    qtd_sistema numeric(14,3) DEFAULT 0 NOT NULL,
    qtd_contada numeric(14,3),
    diferenca numeric(14,3),
    justificativa text,
    CONSTRAINT inventario_itens_qtd_contada_check CHECK (((qtd_contada IS NULL) OR (qtd_contada >= (0)::numeric)))
);


--
-- Name: inventarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventarios (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    situacao text DEFAULT 'em_andamento'::text NOT NULL,
    primeiro boolean DEFAULT false NOT NULL,
    iniciado_em timestamp with time zone DEFAULT now() NOT NULL,
    iniciado_por uuid,
    concluido_em timestamp with time zone,
    concluido_por uuid,
    CONSTRAINT inventarios_situacao_check CHECK ((situacao = ANY (ARRAY['em_andamento'::text, 'concluido'::text])))
);


--
-- Name: itens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.itens (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    nome text NOT NULL,
    unidade text NOT NULL,
    categoria text NOT NULL,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT itens_categoria_check CHECK ((categoria = ANY (ARRAY['alimentacao'::text, 'limpeza'::text, 'pedagogico'::text, 'uso_secretaria_escola'::text]))),
    CONSTRAINT itens_nome_check CHECK ((length(btrim(nome)) > 0)),
    CONSTRAINT itens_unidade_check CHECK ((length(btrim(unidade)) > 0))
);


--
-- Name: limites_estoque; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.limites_estoque (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    item_id uuid NOT NULL,
    referencia numeric(14,3),
    percentual_alerta numeric(5,2) DEFAULT 30 NOT NULL,
    atualizado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT limites_estoque_percentual_alerta_check CHECK (((percentual_alerta >= (1)::numeric) AND (percentual_alerta <= (100)::numeric))),
    CONSTRAINT limites_estoque_referencia_check CHECK (((referencia IS NULL) OR (referencia >= (0)::numeric)))
);


--
-- Name: livros; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livros (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    codigo_barras text,
    titulo text NOT NULL,
    autor text,
    editora text,
    assunto text,
    exemplares integer DEFAULT 1 NOT NULL,
    capa_path text,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    criado_por uuid DEFAULT auth.uid(),
    CONSTRAINT livros_exemplares_check CHECK ((exemplares >= 1)),
    CONSTRAINT livros_titulo_check CHECK ((length(btrim(titulo)) > 0))
);


--
-- Name: movimentacoes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.movimentacoes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    tipo text NOT NULL,
    sinal smallint NOT NULL,
    escola_id uuid NOT NULL,
    sala_id uuid NOT NULL,
    item_id uuid NOT NULL,
    quantidade numeric(14,3) NOT NULL,
    funcionario_id uuid,
    consumo_merenda boolean DEFAULT false NOT NULL,
    data_fato date DEFAULT cgd.hoje() NOT NULL,
    registrado_em timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    registrado_por uuid,
    motivo text,
    remessa_id uuid,
    remessa_item_id uuid,
    origem_id uuid,
    estorna_id uuid,
    inventario_id uuid,
    CONSTRAINT movimentacoes_check CHECK (((tipo <> ALL (ARRAY['entrada'::text, 'devolucao'::text])) OR (sinal = 1))),
    CONSTRAINT movimentacoes_check1 CHECK (((tipo <> ALL (ARRAY['retirada'::text, 'perda'::text, 'avaria'::text, 'vencimento'::text])) OR (sinal = '-1'::integer))),
    CONSTRAINT movimentacoes_check2 CHECK (((tipo <> 'retirada'::text) OR (funcionario_id IS NOT NULL) OR consumo_merenda)),
    CONSTRAINT movimentacoes_check3 CHECK (((NOT consumo_merenda) OR (tipo = 'retirada'::text))),
    CONSTRAINT movimentacoes_check4 CHECK (((tipo <> 'devolucao'::text) OR (origem_id IS NOT NULL))),
    CONSTRAINT movimentacoes_check5 CHECK (((tipo = 'estorno'::text) = (estorna_id IS NOT NULL))),
    CONSTRAINT movimentacoes_check6 CHECK (((tipo <> ALL (ARRAY['perda'::text, 'avaria'::text, 'vencimento'::text, 'ajuste_inventario'::text, 'estorno'::text])) OR (length(btrim(COALESCE(motivo, ''::text))) > 0))),
    CONSTRAINT movimentacoes_envio_check CHECK (((tipo <> 'envio'::text) OR ((sinal = '-1'::integer) AND (remessa_id IS NOT NULL) AND (remessa_item_id IS NOT NULL)))),
    CONSTRAINT movimentacoes_quantidade_check CHECK ((quantidade > (0)::numeric)),
    CONSTRAINT movimentacoes_sinal_check CHECK ((sinal = ANY (ARRAY[1, '-1'::integer]))),
    CONSTRAINT movimentacoes_tipo_check2 CHECK ((tipo = ANY (ARRAY['entrada'::text, 'retirada'::text, 'devolucao'::text, 'perda'::text, 'avaria'::text, 'vencimento'::text, 'ajuste_inventario'::text, 'estorno'::text, 'envio'::text])))
);


--
-- Name: preferencias; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.preferencias (
    usuario_id uuid NOT NULL,
    tema text DEFAULT 'papel'::text NOT NULL,
    atualizado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT preferencias_tema_check CHECK ((tema = ANY (ARRAY['papel'::text, 'azul'::text, 'verde'::text, 'grafite'::text, 'vinho'::text, 'indigo'::text, 'petroleo'::text, 'terracota'::text, 'ameixa'::text, 'oliva'::text, 'ceu'::text, 'contraste'::text])))
);


--
-- Name: registro_alteracoes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.registro_alteracoes (
    id bigint NOT NULL,
    tabela text NOT NULL,
    registro_id uuid,
    operacao text NOT NULL,
    escola_id uuid,
    antes jsonb,
    depois jsonb,
    feito_por uuid,
    feito_em timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: registro_alteracoes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.registro_alteracoes ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.registro_alteracoes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: remessa_itens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remessa_itens (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    remessa_id uuid NOT NULL,
    item_id uuid NOT NULL,
    qtd_enviada numeric(14,3) NOT NULL,
    qtd_enviada_original numeric(14,3) NOT NULL,
    situacao text DEFAULT 'pendente'::text NOT NULL,
    qtd_recebida numeric(14,3),
    sala_id uuid,
    motivo text,
    CONSTRAINT remessa_itens_check CHECK (((situacao <> 'recusado'::text) OR (length(btrim(COALESCE(motivo, ''::text))) > 0))),
    CONSTRAINT remessa_itens_qtd_enviada_check CHECK ((qtd_enviada > (0)::numeric)),
    CONSTRAINT remessa_itens_qtd_recebida_check CHECK (((qtd_recebida IS NULL) OR (qtd_recebida >= (0)::numeric))),
    CONSTRAINT remessa_itens_situacao_check CHECK ((situacao = ANY (ARRAY['pendente'::text, 'recebido'::text, 'recusado'::text])))
);


--
-- Name: remessas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remessas (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    numero bigint NOT NULL,
    origem text DEFAULT 'remessa'::text NOT NULL,
    escola_id uuid NOT NULL,
    recurso text NOT NULL,
    recurso_outro text,
    local_compra text NOT NULL,
    data_remessa date NOT NULL,
    entregue_por text NOT NULL,
    observacao text,
    situacao text DEFAULT 'pendente'::text NOT NULL,
    cadastrada_por uuid DEFAULT auth.uid(),
    criada_em timestamp with time zone DEFAULT now() NOT NULL,
    recebida_por uuid,
    recebida_em timestamp with time zone,
    acompanhante text,
    validada_por uuid,
    validada_em timestamp with time zone,
    cancelada_motivo text,
    nota_path text,
    nota_anexada_por uuid,
    nota_anexada_em timestamp with time zone,
    origem_sme_id uuid,
    CONSTRAINT remessas_check CHECK (((recurso <> 'outro'::text) OR (length(btrim(COALESCE(recurso_outro, ''::text))) > 0))),
    CONSTRAINT remessas_check1 CHECK (((situacao <> 'cancelada'::text) OR (length(btrim(COALESCE(cancelada_motivo, ''::text))) > 0))),
    CONSTRAINT remessas_entregue_por_check CHECK ((length(btrim(entregue_por)) > 0)),
    CONSTRAINT remessas_local_compra_check CHECK ((length(btrim(local_compra)) > 0)),
    CONSTRAINT remessas_origem_check2 CHECK ((origem = ANY (ARRAY['remessa'::text, 'sem_remessa'::text, 'entrada_sme'::text]))),
    CONSTRAINT remessas_origem_sme_check CHECK (((origem_sme_id IS NULL) OR (origem = 'remessa'::text))),
    CONSTRAINT remessas_recurso_check CHECK ((recurso = ANY (ARRAY['PNAE'::text, 'PDDE'::text, 'recurso_proprio'::text, 'outro'::text]))),
    CONSTRAINT remessas_situacao_check CHECK ((situacao = ANY (ARRAY['pendente'::text, 'recebida'::text, 'recebida_com_diferenca'::text, 'recusada'::text, 'cancelada'::text])))
);


--
-- Name: remessas_numero_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.remessas ALTER COLUMN numero ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.remessas_numero_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: salas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.salas (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    escola_id uuid NOT NULL,
    nome text NOT NULL,
    ativa boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    tipo text DEFAULT 'regular'::text NOT NULL,
    CONSTRAINT salas_nome_check CHECK ((length(btrim(nome)) > 0)),
    CONSTRAINT salas_tipo_check CHECK ((tipo = ANY (ARRAY['regular'::text, 'integral'::text])))
);


--
-- Name: usuarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuarios (
    id uuid NOT NULL,
    nome text NOT NULL,
    numero text NOT NULL,
    perfil text NOT NULL,
    escola_id uuid,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT usuarios_check2 CHECK ((((perfil = ANY (ARRAY['secretaria'::text, 'nutricionista'::text, 'recepcionista_sme'::text])) AND (escola_id IS NULL)) OR ((perfil <> ALL (ARRAY['secretaria'::text, 'nutricionista'::text, 'recepcionista_sme'::text])) AND (escola_id IS NOT NULL)))),
    CONSTRAINT usuarios_nome_check CHECK ((length(btrim(nome)) > 0)),
    CONSTRAINT usuarios_numero_check CHECK ((numero ~ '^[0-9]{4,15}$'::text)),
    CONSTRAINT usuarios_perfil_check2 CHECK ((perfil = ANY (ARRAY['secretaria'::text, 'nutricionista'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text, 'merendeira'::text, 'auxiliar_biblioteca'::text, 'bibliotecario'::text, 'recepcionista_sme'::text])))
);


--
-- Name: usuarios_nomes; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.usuarios_nomes AS
 SELECT id,
    nome,
    perfil,
    escola_id
   FROM public.usuarios;


--
-- Name: v_entradas_remessa; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_entradas_remessa WITH (security_invoker='true') AS
 SELECT r.id AS remessa_id,
    r.numero,
    r.origem,
    r.situacao AS situacao_remessa,
    r.escola_id,
    e.nome AS escola,
    r.data_remessa,
    r.recurso,
    r.recurso_outro,
    r.local_compra,
    r.entregue_por,
    (r.nota_path IS NOT NULL) AS tem_nota,
    r.validada_em,
    r.recebida_em,
    ur.nome AS recebida_por,
    r.acompanhante,
    ri.id AS remessa_item_id,
    ri.item_id,
    i.nome AS item,
    i.unidade,
    i.categoria,
    ri.qtd_enviada_original,
    ri.qtd_enviada,
    ri.qtd_recebida,
        CASE
            WHEN (ri.qtd_recebida IS NULL) THEN NULL::numeric
            ELSE (ri.qtd_recebida - ri.qtd_enviada)
        END AS diferenca,
    ri.situacao AS situacao_item,
    ri.motivo
   FROM ((((public.remessas r
     JOIN public.remessa_itens ri ON ((ri.remessa_id = r.id)))
     JOIN public.escolas e ON ((e.id = r.escola_id)))
     JOIN public.itens i ON ((i.id = ri.item_id)))
     LEFT JOIN public.usuarios_nomes ur ON ((ur.id = r.recebida_por)));


--
-- Name: v_estoque; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_estoque WITH (security_invoker='true') AS
 SELECT m.escola_id,
    e.nome AS escola,
    m.sala_id,
    s.nome AS sala,
    m.item_id,
    i.nome AS item,
    i.unidade,
    i.categoria,
    sum(((m.sinal)::numeric * m.quantidade)) AS saldo
   FROM (((public.movimentacoes m
     JOIN public.escolas e ON ((e.id = m.escola_id)))
     JOIN public.salas s ON ((s.id = m.sala_id)))
     JOIN public.itens i ON ((i.id = m.item_id)))
  GROUP BY m.escola_id, e.nome, m.sala_id, s.nome, m.item_id, i.nome, i.unidade, i.categoria;


--
-- Name: v_estoque_item_escola; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_estoque_item_escola WITH (security_invoker='true') AS
 SELECT escola_id,
    escola,
    item_id,
    item,
    unidade,
    categoria,
    saldo,
    referencia,
    percentual_alerta,
    round(((referencia * percentual_alerta) / (100)::numeric), 3) AS limite,
    ((referencia > (0)::numeric) AND (saldo <= ((referencia * percentual_alerta) / (100)::numeric))) AS estoque_baixo
   FROM ( SELECT m.escola_id,
            e.nome AS escola,
            m.item_id,
            i.nome AS item,
            i.unidade,
            i.categoria,
            sum(((m.sinal)::numeric * m.quantidade)) AS saldo,
            cgd.referencia_estoque(m.escola_id, m.item_id) AS referencia,
            COALESCE(l.percentual_alerta, (30)::numeric) AS percentual_alerta
           FROM (((public.movimentacoes m
             JOIN public.escolas e ON ((e.id = m.escola_id)))
             JOIN public.itens i ON ((i.id = m.item_id)))
             LEFT JOIN public.limites_estoque l ON (((l.escola_id = m.escola_id) AND (l.item_id = m.item_id))))
          GROUP BY m.escola_id, e.nome, m.item_id, i.nome, i.unidade, i.categoria, l.percentual_alerta) x;


--
-- Name: v_livros; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_livros WITH (security_invoker='true') AS
 SELECT l.id,
    l.escola_id,
    l.codigo_barras,
    l.titulo,
    l.autor,
    l.editora,
    l.assunto,
    l.exemplares,
    l.capa_path,
    l.ativo,
    l.criado_em,
    l.criado_por,
    (l.exemplares - COALESCE(a.n, 0)) AS disponiveis
   FROM (public.livros l
     LEFT JOIN ( SELECT emprestimos.livro_id,
            (count(*))::integer AS n
           FROM public.emprestimos
          WHERE (emprestimos.devolvido_em IS NULL)
          GROUP BY emprestimos.livro_id) a ON ((a.livro_id = l.id)));


--
-- Name: v_saidas; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_saidas WITH (security_invoker='true') AS
 SELECT m.id,
    m.data_fato,
    m.registrado_em,
    m.tipo,
    m.escola_id,
    e.nome AS escola,
    s.nome AS sala,
    m.item_id,
    i.nome AS item,
    i.unidade,
    i.categoria,
    m.quantidade,
    m.funcionario_id,
    f.nome AS funcionario,
    f.funcao,
    m.consumo_merenda,
    m.motivo,
    u.nome AS lancado_por,
    COALESCE(( SELECT sum(d.quantidade) AS sum
           FROM public.movimentacoes d
          WHERE ((d.origem_id = m.id) AND (d.tipo = 'devolucao'::text) AND (NOT (EXISTS ( SELECT 1
                   FROM public.movimentacoes x
                  WHERE (x.estorna_id = d.id)))))), (0)::numeric) AS devolvido,
    (EXISTS ( SELECT 1
           FROM public.movimentacoes x
          WHERE (x.estorna_id = m.id))) AS estornada
   FROM (((((public.movimentacoes m
     JOIN public.escolas e ON ((e.id = m.escola_id)))
     JOIN public.salas s ON ((s.id = m.sala_id)))
     JOIN public.itens i ON ((i.id = m.item_id)))
     LEFT JOIN public.funcionarios f ON ((f.id = m.funcionario_id)))
     LEFT JOIN public.usuarios_nomes u ON ((u.id = m.registrado_por)))
  WHERE (m.tipo = ANY (ARRAY['retirada'::text, 'perda'::text, 'avaria'::text, 'vencimento'::text]));


--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT timezone('utc'::text, clock_timestamp()) NOT NULL,
    inserted_at timestamp without time zone DEFAULT timezone('utc'::text, clock_timestamp()) NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    skip_broadcast boolean DEFAULT false NOT NULL,
    expires_at timestamp without time zone
)
PARTITION BY RANGE (inserted_at);


--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone DEFAULT now()
);


--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: -
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bucket_lifecycle_states; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.bucket_lifecycle_states (
    bucket_id text NOT NULL,
    generation uuid,
    next_run_at timestamp with time zone,
    claim_id uuid,
    claim_until timestamp with time zone,
    continuation jsonb,
    last_started_at timestamp with time zone,
    last_completed_at timestamp with time zone,
    last_success_at timestamp with time zone,
    last_result jsonb,
    failure_count integer DEFAULT 0 NOT NULL,
    last_error jsonb,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT bucket_lifecycle_continuation_object_check CHECK (((continuation IS NULL) OR (jsonb_typeof(continuation) = 'object'::text))),
    CONSTRAINT bucket_lifecycle_failure_count_check CHECK ((failure_count >= 0)),
    CONSTRAINT bucket_lifecycle_last_result_object_check CHECK (((last_result IS NULL) OR (jsonb_typeof(last_result) = 'object'::text))),
    CONSTRAINT bucket_lifecycle_recovery_due_check CHECK (((next_run_at IS NOT NULL) OR (NOT jsonb_path_exists(COALESCE(continuation, '{}'::jsonb), '$."batch"."inFlight"'::jsonpath))))
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL,
    versioning_status text DEFAULT 'DISABLED'::text NOT NULL,
    lifecycle_configuration jsonb,
    lifecycle_configuration_generation uuid,
    CONSTRAINT buckets_lifecycle_configuration_pair_check CHECK (((lifecycle_configuration IS NULL) = (lifecycle_configuration_generation IS NULL))),
    CONSTRAINT buckets_lifecycle_configuration_shape_check CHECK (((lifecycle_configuration IS NULL) OR ((jsonb_typeof(lifecycle_configuration) = 'object'::text) AND (lifecycle_configuration ? 'rules'::text) AND
CASE
    WHEN (jsonb_typeof((lifecycle_configuration -> 'rules'::text)) = 'array'::text) THEN ((jsonb_array_length((lifecycle_configuration -> 'rules'::text)) >= 1) AND (jsonb_array_length((lifecycle_configuration -> 'rules'::text)) <= 1000))
    ELSE false
END))),
    CONSTRAINT buckets_lifecycle_configuration_standard_only_check CHECK (((type = 'STANDARD'::storage.buckettype) OR ((lifecycle_configuration IS NULL) AND (lifecycle_configuration_generation IS NULL)))),
    CONSTRAINT buckets_versioning_standard_only_check CHECK (((type = 'STANDARD'::storage.buckettype) OR (versioning_status = 'DISABLED'::text))),
    CONSTRAINT buckets_versioning_status_check CHECK ((versioning_status = ANY (ARRAY['DISABLED'::text, 'ENABLED'::text, 'SUSPENDED'::text])))
);


--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: -
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: lifecycle_abandoned_artifacts; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.lifecycle_abandoned_artifacts (
    bucket_id text NOT NULL,
    key text NOT NULL,
    name text NOT NULL,
    version text,
    attempted_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: objects; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb,
    archived_at timestamp with time zone,
    is_delete_marker boolean DEFAULT false NOT NULL,
    is_versioned boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: -
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at, custom_claims_allowlist, client_auth_method, client_assertion_audience) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
ebceeaa5-7690-41b2-822f-30e3765442af	ebceeaa5-7690-41b2-822f-30e3765442af	{"sub": "ebceeaa5-7690-41b2-822f-30e3765442af", "email": "38998844592@cgd.local", "email_verified": false, "phone_verified": false}	email	2026-12-11 00:09:27.734699+00	2026-12-11 00:09:27.734761+00	2026-12-11 00:09:27.734761+00	68940c04-710b-4dc0-b97d-75eed814d495
d726bb47-d58c-4720-b2a3-44fd5e8d156a	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{"sub": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "email": "38999259308@cgd.local", "email_verified": false, "phone_verified": false}	email	2026-12-11 00:36:36.711592+00	2026-12-11 00:36:36.711644+00	2026-12-11 00:36:36.711644+00	9a05e326-1242-4a31-8c5e-a6d4971a7bd3
c5c84ee8-46b5-42a1-8d3c-be146c2873f8	c5c84ee8-46b5-42a1-8d3c-be146c2873f8	{"sub": "c5c84ee8-46b5-42a1-8d3c-be146c2873f8", "email": "12345678@cgd.local", "email_verified": false, "phone_verified": false}	email	2026-12-13 11:41:59.296535+00	2026-12-13 11:41:59.296607+00	2026-12-13 11:41:59.296607+00	d3b8fc89-08e3-4c27-8c77-dfc17258eb4c
9593651f-56b5-4062-8aa3-61a6152abf33	9593651f-56b5-4062-8aa3-61a6152abf33	{"sub": "9593651f-56b5-4062-8aa3-61a6152abf33", "email": "99990001@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	b718dc9c-c58f-459e-bd4f-65267af4fa4f
71172bab-1f3c-440c-a9b2-497011b80f98	71172bab-1f3c-440c-a9b2-497011b80f98	{"sub": "71172bab-1f3c-440c-a9b2-497011b80f98", "email": "99990002@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	75dc686e-6c17-43e9-8a5f-0db883f1430e
9d6b7043-53fc-43b0-8256-4d07e09ecf96	9d6b7043-53fc-43b0-8256-4d07e09ecf96	{"sub": "9d6b7043-53fc-43b0-8256-4d07e09ecf96", "email": "99990003@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	93c7f7b7-8407-4079-a4cb-1a0d559714a1
36131715-304a-46ec-aa4e-6764c801db7f	36131715-304a-46ec-aa4e-6764c801db7f	{"sub": "36131715-304a-46ec-aa4e-6764c801db7f", "email": "99990004@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	9903e6f1-0b68-4ee5-b197-3c88e648c6c8
be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	{"sub": "be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe", "email": "99990005@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	c09ad80e-e0f9-41ff-ab5e-cff1fc9837e1
73f869aa-2d70-4025-a25f-f7b0ae415310	73f869aa-2d70-4025-a25f-f7b0ae415310	{"sub": "73f869aa-2d70-4025-a25f-f7b0ae415310", "email": "99990006@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	ad179130-4695-46d8-a0d3-2ff67d013b8d
71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	{"sub": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "email": "99990007@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	b939f1d3-7ebe-4594-825e-355bf5a1019e
fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d	fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d	{"sub": "fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d", "email": "99990008@cgd.local", "email_verified": true}	email	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	53794942-b14c-4505-bf5c-1aacf4410289
a900eb86-6fa5-4574-981d-f0272a702857	a900eb86-6fa5-4574-981d-f0272a702857	{"sub": "a900eb86-6fa5-4574-981d-f0272a702857", "email": "99990009@cgd.local", "email_verified": false, "phone_verified": false}	email	2026-12-20 01:33:00.400178+00	2026-12-20 01:33:00.400232+00	2026-12-20 01:33:00.400232+00	f426bf8d-7526-4f22-add3-03cbeceacc00
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
9d441458-6035-4fdf-9b10-1e3f791bcbec	2026-12-20 02:14:27.493036+00	2026-12-20 02:14:27.493036+00	password	73730568-b7ae-4e28-9a4b-434d51fef2bd
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_recovery_code_sets (id, user_id, mfa_factor_id, failed_verification_count, verification_locked_until, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.mfa_recovery_codes (id, mfa_recovery_code_set_id, code_hash, consumed_at, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at, expires_at, link_token_hash) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
00000000-0000-0000-0000-000000000000	86	3i5x7kf7sc6u	ebceeaa5-7690-41b2-822f-30e3765442af	t	2026-12-20 02:14:27.485991+00	2026-12-20 11:11:10.807564+00	\N	9d441458-6035-4fdf-9b10-1e3f791bcbec
00000000-0000-0000-0000-000000000000	87	kvw7yhnxsj7f	ebceeaa5-7690-41b2-822f-30e3765442af	f	2026-12-20 11:11:10.822118+00	2026-12-20 11:11:10.822118+00	3i5x7kf7sc6u	9d441458-6035-4fdf-9b10-1e3f791bcbec
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format, dedicated_scope) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
20260625000000
20260821000000
20260821010000
20260824000000
20260824000001
20260831180000
20260911120000
20261030120000
20261116120000
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.scim_tokens (id, sso_provider_id, token_hash, prefix, created_at, expires_at, revoked_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.scim_users (id, sso_provider_id, user_id, resource, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
9d441458-6035-4fdf-9b10-1e3f791bcbec	ebceeaa5-7690-41b2-822f-30e3765442af	2026-12-20 02:14:27.476063+00	2026-12-20 11:11:10.847569+00	\N	aal1	\N	2026-12-20 11:11:10.847464	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0	191.37.20.196	\N	\N	\N	\N	\N
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
00000000-0000-0000-0000-000000000000	9593651f-56b5-4062-8aa3-61a6152abf33	authenticated	authenticated	99990001@cgd.local	$2a$06$NITxI1vJUzx./WhM2z6eS.mel1PvcCicX/2yS/CJ1hBDZsPxPxM1G	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	2026-12-20 01:31:16.743024+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-20 01:31:16.766852+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	d726bb47-d58c-4720-b2a3-44fd5e8d156a	authenticated	authenticated	38999259308@cgd.local	$2a$10$PsjpcqXL3KCIhBdzkFXcoeeK0zZtg/owxCEx.A0cRQiY7b/pld75a	2026-12-11 00:36:36.720267+00	\N		\N		\N			\N	2026-12-20 01:50:03.135952+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-11 00:36:36.697904+00	2026-12-20 01:50:03.151891+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	a900eb86-6fa5-4574-981d-f0272a702857	authenticated	authenticated	99990009@cgd.local	$2a$10$phLFT4FBWcVEvQoGlg0VTuG8gxmfPJEDeN3FeCSSWizYik5sQkbYq	2026-12-20 01:33:00.40761+00	\N		\N		\N			\N	2026-12-20 01:54:01.636908+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-20 01:33:00.384926+00	2026-12-20 01:54:01.646614+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	9d6b7043-53fc-43b0-8256-4d07e09ecf96	authenticated	authenticated	99990003@cgd.local	$2a$06$e798F623FmgB9Rzm5PGJm.PBUC0eii8Cw3/hQbHvuhr759qeKOiFO	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	2026-12-20 02:04:37.412816+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-20 02:04:37.465634+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	71172bab-1f3c-440c-a9b2-497011b80f98	authenticated	authenticated	99990002@cgd.local	$2a$06$4MsrYVNL9eg16bxCAB.ISOdQDu8s70hiZp1VUxKSwfUZziOnz/S1K	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	2026-12-20 02:06:54.576419+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-20 02:06:54.588086+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	ebceeaa5-7690-41b2-822f-30e3765442af	authenticated	authenticated	38998844592@cgd.local	$2a$10$XZGuJbXd7gcbkcI8uYPTaeX2IgW87f89y24sHrhH0o47LnF6/2w02	2026-12-11 00:09:27.743306+00	\N		\N		\N			\N	2026-12-20 02:14:27.475896+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-11 00:09:27.722924+00	2026-12-20 11:11:10.830771+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	c5c84ee8-46b5-42a1-8d3c-be146c2873f8	authenticated	authenticated	12345678@cgd.local	$2a$10$2Rzzs94Rn09nEg7YanSMz.yVYG53b2BvZvW8CoTX2n/cAg2.EYfSa	2026-12-13 11:41:59.30619+00	\N		\N		\N			\N	2026-12-13 11:42:17.705429+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-13 11:41:59.279771+00	2026-12-13 11:42:17.73954+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	36131715-304a-46ec-aa4e-6764c801db7f	authenticated	authenticated	99990004@cgd.local	$2a$06$nI2tGDIkIUz6ySVzFSY0..wN4lInLQ0xcNtLMRXPwk2VJGUpgFj0i	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	authenticated	authenticated	99990005@cgd.local	$2a$06$CjE8BzV0vB2LK81I9FL3kOgNXWoPND5rckPf5/UD62zquaki7LfRu	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-13 21:39:51.091023+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d	authenticated	authenticated	99990008@cgd.local	$2a$06$QytNPGaLBBTuYpacHVHC8OLIawxuf.ISEQvjfhd8Vb7bQG6piDaO2	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	2026-12-15 10:32:39.268837+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-15 10:32:39.307059+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	73f869aa-2d70-4025-a25f-f7b0ae415310	authenticated	authenticated	99990006@cgd.local	$2a$06$2JjTuKMTZ1faBqHwYi9aMODYhNK9h1NVar/d8lyfxDqAhVVfOmpG6	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	2026-12-15 11:08:55.313729+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-15 11:08:55.326791+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	authenticated	authenticated	99990007@cgd.local	$2a$06$inICk.cg4wyiek0g8UkBcOnNdnCvk2b/yISUDmjGawWpGvu3sAl5m	2026-12-13 21:39:51.091023+00	\N		\N		\N			\N	2026-12-14 02:17:21.477069+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 21:39:51.091023+00	2026-12-15 02:25:38.495275+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: -
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: job; Type: TABLE DATA; Schema: cron; Owner: -
--

COPY cron.job (jobid, schedule, command, nodename, nodeport, database, username, active, jobname) FROM stdin;
1	0 * * * *	select public.gerar_avisos_remessa_pendente()	localhost	5432	postgres	postgres	t	cgd_avisos_remessa_pendente
2	0 * * * *	select public.gerar_avisos_remessa_pendente()	localhost	5432	postgres	postgres	t	cgd-avisos-remessa-pendente
\.


--
-- Data for Name: job_run_details; Type: TABLE DATA; Schema: cron; Owner: -
--

COPY cron.job_run_details (jobid, runid, job_pid, database, username, command, status, return_message, start_time, end_time) FROM stdin;
1	11	55492	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 02:00:00.137983+00	2026-12-04 02:00:00.155595+00
1	1	9404	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 16:00:00.086687+00	2026-12-03 16:00:00.099928+00
1	26	124837	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 17:00:00.072631+00	2026-12-04 17:00:00.082493+00
1	12	60096	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 03:00:00.189619+00	2026-12-04 03:00:00.251292+00
1	2	14023	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 17:00:00.149921+00	2026-12-03 17:00:00.253526+00
1	20	97159	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 11:00:00.163792+00	2026-12-04 11:00:00.236453+00
1	3	18626	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 18:00:00.162616+00	2026-12-03 18:00:00.174542+00
1	31	147911	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 22:00:00.15999+00	2026-12-04 22:00:00.210777+00
1	13	64693	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 04:00:00.173634+00	2026-12-04 04:00:00.239994+00
1	4	23222	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 19:00:00.16828+00	2026-12-03 19:00:00.211706+00
1	35	166424	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 02:00:00.165321+00	2026-12-05 02:00:00.221456+00
1	21	101778	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 12:00:00.163578+00	2026-12-04 12:00:00.211974+00
1	5	27826	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 20:00:00.170862+00	2026-12-03 20:00:00.203933+00
1	14	69462	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 05:00:00.166304+00	2026-12-04 05:00:00.208098+00
1	6	32432	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 21:00:00.172891+00	2026-12-03 21:00:00.214815+00
1	27	129452	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 18:00:00.151924+00	2026-12-04 18:00:00.206992+00
1	15	74075	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 06:00:00.166845+00	2026-12-04 06:00:00.216731+00
1	7	37006	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 22:00:00.182153+00	2026-12-03 22:00:00.230392+00
1	22	106399	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 13:00:00.172051+00	2026-12-04 13:00:00.188429+00
1	8	41615	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-03 23:00:00.172106+00	2026-12-03 23:00:00.218304+00
1	16	78691	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 07:00:00.171114+00	2026-12-04 07:00:00.21348+00
1	9	46216	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 00:00:00.167339+00	2026-12-04 00:00:00.219086+00
1	38	180412	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 05:00:00.1836+00	2026-12-05 05:00:00.263971+00
1	32	152532	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 23:00:00.179335+00	2026-12-04 23:00:00.23976+00
1	28	134056	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 19:00:00.145242+00	2026-12-04 19:00:00.211714+00
1	10	50851	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 01:00:00.133136+00	2026-12-04 01:00:00.144038+00
1	17	83321	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 08:00:00.163538+00	2026-12-04 08:00:00.247631+00
1	23	111021	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 14:00:00.185564+00	2026-12-04 14:00:00.257943+00
1	18	87939	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 09:00:00.169244+00	2026-12-04 09:00:00.235088+00
1	24	115619	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 15:00:00.168426+00	2026-12-04 15:00:00.230353+00
1	19	92558	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 10:00:00.170218+00	2026-12-04 10:00:00.213378+00
1	44	208129	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 11:00:00.17427+00	2026-12-05 11:00:00.252125+00
1	29	138677	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 20:00:00.173848+00	2026-12-04 20:00:00.260795+00
1	25	120234	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 16:00:00.171696+00	2026-12-04 16:00:00.258172+00
1	36	171039	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 03:00:00.165373+00	2026-12-05 03:00:00.229+00
1	33	157148	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 00:00:00.163453+00	2026-12-05 00:00:00.219561+00
1	30	143302	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-04 21:00:00.16369+00	2026-12-04 21:00:00.221897+00
1	41	194262	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 08:00:00.166518+00	2026-12-05 08:00:00.229136+00
1	39	185025	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 06:00:00.162868+00	2026-12-05 06:00:00.212813+00
1	34	161808	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 01:00:00.149764+00	2026-12-05 01:00:00.165321+00
1	37	175650	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 04:00:00.183696+00	2026-12-05 04:00:00.229457+00
1	43	203514	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 10:00:00.159226+00	2026-12-05 10:00:00.216942+00
1	45	212733	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 12:00:00.162628+00	2026-12-05 12:00:00.210447+00
1	40	189641	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 07:00:00.177448+00	2026-12-05 07:00:00.231955+00
1	42	198880	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 09:00:00.145441+00	2026-12-05 09:00:00.173115+00
1	48	226621	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 15:00:00.171687+00	2026-12-05 15:00:00.208687+00
1	47	221995	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 14:00:00.175951+00	2026-12-05 14:00:00.23574+00
1	46	217360	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 13:00:00.172047+00	2026-12-05 13:00:00.247159+00
1	49	231254	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 16:00:00.177882+00	2026-12-05 16:00:00.258155+00
1	50	235862	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 17:00:00.175078+00	2026-12-05 17:00:00.222053+00
1	51	240460	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 18:00:00.183434+00	2026-12-05 18:00:00.23921+00
1	52	245079	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 19:00:00.192124+00	2026-12-05 19:00:00.261835+00
1	63	296136	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 06:00:00.17198+00	2026-12-06 06:00:00.213479+00
1	53	249752	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 20:00:00.182388+00	2026-12-05 20:00:00.26076+00
1	78	365443	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 21:00:00.170937+00	2026-12-06 21:00:00.22962+00
1	64	300763	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 07:00:00.168057+00	2026-12-06 07:00:00.240428+00
1	54	254360	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 21:00:00.168832+00	2026-12-05 21:00:00.206295+00
1	72	337743	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 15:00:00.184208+00	2026-12-06 15:00:00.231853+00
1	55	258978	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 22:00:00.168407+00	2026-12-05 22:00:00.23127+00
1	83	388567	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 02:00:00.161697+00	2026-12-07 02:00:00.202458+00
1	65	305373	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 08:00:00.170437+00	2026-12-06 08:00:00.220793+00
1	56	263592	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-05 23:00:00.161134+00	2026-12-05 23:00:00.205766+00
1	87	407194	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 06:00:00.162523+00	2026-12-07 06:00:00.242484+00
1	73	342347	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 16:00:00.170979+00	2026-12-06 16:00:00.250606+00
1	57	268213	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 00:00:00.170858+00	2026-12-06 00:00:00.248994+00
1	66	309999	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 09:00:00.166027+00	2026-12-06 09:00:00.226876+00
1	58	272887	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 01:00:00.1658+00	2026-12-06 01:00:00.247101+00
1	79	370053	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 22:00:00.168391+00	2026-12-06 22:00:00.237594+00
1	67	314618	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 10:00:00.170746+00	2026-12-06 10:00:00.232529+00
1	59	277496	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 02:00:00.167917+00	2026-12-06 02:00:00.232013+00
1	74	346979	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 17:00:00.168593+00	2026-12-06 17:00:00.210049+00
1	60	282110	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 03:00:00.176078+00	2026-12-06 03:00:00.23417+00
1	68	319231	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 11:00:00.169296+00	2026-12-06 11:00:00.225965+00
1	61	286737	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 04:00:00.17281+00	2026-12-06 04:00:00.230942+00
1	90	421076	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 09:00:00.173062+00	2026-12-07 09:00:00.250654+00
1	84	393191	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 03:00:00.165763+00	2026-12-07 03:00:00.22162+00
1	80	374647	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 23:00:00.172292+00	2026-12-06 23:00:00.2176+00
1	62	291501	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 05:00:00.174166+00	2026-12-06 05:00:00.259929+00
1	69	323835	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 12:00:00.161405+00	2026-12-06 12:00:00.231111+00
1	75	351603	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 18:00:00.162897+00	2026-12-06 18:00:00.217166+00
1	70	328513	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 13:00:00.162271+00	2026-12-06 13:00:00.240636+00
1	76	356207	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 19:00:00.182103+00	2026-12-06 19:00:00.276696+00
1	71	333127	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 14:00:00.070031+00	2026-12-06 14:00:00.078448+00
1	96	448755	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 15:00:00.193025+00	2026-12-07 15:00:00.262052+00
1	81	379273	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 00:00:00.174112+00	2026-12-07 00:00:00.249182+00
1	77	360833	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-06 20:00:00.160515+00	2026-12-06 20:00:00.225633+00
1	88	411817	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 07:00:00.173381+00	2026-12-07 07:00:00.222711+00
1	85	397798	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 04:00:00.17393+00	2026-12-07 04:00:00.229565+00
1	82	383950	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 01:00:00.16374+00	2026-12-07 01:00:00.17993+00
1	93	434920	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 12:00:00.178989+00	2026-12-07 12:00:00.228032+00
1	91	425694	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 10:00:00.189776+00	2026-12-07 10:00:00.247813+00
1	86	402574	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 05:00:00.180688+00	2026-12-07 05:00:00.25063+00
1	89	416432	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 08:00:00.162586+00	2026-12-07 08:00:00.217261+00
1	95	444141	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 14:00:00.173502+00	2026-12-07 14:00:00.241244+00
1	97	453415	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 16:00:00.156037+00	2026-12-07 16:00:00.172458+00
1	92	430299	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 11:00:00.186585+00	2026-12-07 11:00:00.281105+00
1	94	439537	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 13:00:00.179872+00	2026-12-07 13:00:00.232612+00
1	100	467260	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 19:00:00.176491+00	2026-12-07 19:00:00.223965+00
1	99	462647	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 18:00:00.170397+00	2026-12-07 18:00:00.225098+00
1	98	458039	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 17:00:00.167618+00	2026-12-07 17:00:00.209708+00
1	101	471877	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 20:00:00.179286+00	2026-12-07 20:00:00.265807+00
1	102	476497	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 21:00:00.152741+00	2026-12-07 21:00:00.205866+00
1	103	481096	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 22:00:00.174818+00	2026-12-07 22:00:00.234376+00
1	104	485700	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-07 23:00:00.168676+00	2026-12-07 23:00:00.213556+00
1	115	536693	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 10:00:00.151155+00	2026-12-08 10:00:00.245767+00
1	105	490323	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 00:00:00.177153+00	2026-12-08 00:00:00.212291+00
1	130	606021	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 01:00:00.179281+00	2026-12-09 01:00:00.197507+00
1	116	541322	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 11:00:00.179697+00	2026-12-08 11:00:00.246756+00
1	106	494972	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 01:00:00.184278+00	2026-12-08 01:00:00.202998+00
1	124	578260	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 19:00:00.172838+00	2026-12-08 19:00:00.232879+00
1	107	499577	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 02:00:00.169141+00	2026-12-08 02:00:00.216481+00
1	135	629218	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 06:00:00.154201+00	2026-12-09 06:00:00.214568+00
1	117	545949	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 12:00:00.160001+00	2026-12-08 12:00:00.173485+00
1	108	504187	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 03:00:00.18917+00	2026-12-08 03:00:00.284837+00
1	139	647675	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 10:00:00.181074+00	2026-12-09 10:00:00.250207+00
1	125	582870	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 20:00:00.172354+00	2026-12-08 20:00:00.221268+00
1	109	508796	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 04:00:00.167131+00	2026-12-08 04:00:00.249955+00
1	118	550560	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 13:00:00.163182+00	2026-12-08 13:00:00.251332+00
1	110	513558	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 05:00:00.157084+00	2026-12-08 05:00:00.236846+00
1	131	610630	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 02:00:00.180288+00	2026-12-09 02:00:00.258689+00
1	119	555180	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 14:00:00.170816+00	2026-12-08 14:00:00.228421+00
1	111	518182	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 06:00:00.155981+00	2026-12-08 06:00:00.200814+00
1	126	587491	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 21:00:00.172265+00	2026-12-08 21:00:00.224332+00
1	112	522786	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 07:00:00.167494+00	2026-12-08 07:00:00.20286+00
1	120	559778	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 15:00:00.183644+00	2026-12-08 15:00:00.232962+00
1	113	527410	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 08:00:00.172871+00	2026-12-08 08:00:00.235789+00
1	142	661521	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 13:00:00.182632+00	2026-12-09 13:00:00.276715+00
1	136	633842	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 07:00:00.166021+00	2026-12-09 07:00:00.232525+00
1	132	615247	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 03:00:00.17714+00	2026-12-09 03:00:00.244717+00
1	114	532047	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 09:00:00.184987+00	2026-12-08 09:00:00.244928+00
1	121	564397	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 16:00:00.168743+00	2026-12-08 16:00:00.231011+00
1	127	592113	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 22:00:00.182939+00	2026-12-08 22:00:00.277687+00
1	122	569014	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 17:00:00.17344+00	2026-12-08 17:00:00.225945+00
1	128	596732	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 23:00:00.182878+00	2026-12-08 23:00:00.255388+00
1	123	573647	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-08 18:00:00.192571+00	2026-12-08 18:00:00.214266+00
1	148	689249	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 19:00:00.157626+00	2026-12-09 19:00:00.207084+00
1	133	619865	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 04:00:00.181445+00	2026-12-09 04:00:00.243004+00
1	129	601359	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 00:00:00.185387+00	2026-12-09 00:00:00.206722+00
1	140	652293	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 11:00:00.163983+00	2026-12-09 11:00:00.206983+00
1	137	638448	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 08:00:00.177882+00	2026-12-09 08:00:00.237909+00
1	134	624605	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 05:00:00.172628+00	2026-12-09 05:00:00.246042+00
1	145	675421	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 16:00:00.165736+00	2026-12-09 16:00:00.189984+00
1	143	666154	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 14:00:00.162594+00	2026-12-09 14:00:00.20836+00
1	138	643063	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 09:00:00.175551+00	2026-12-09 09:00:00.247391+00
1	141	656916	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 12:00:00.174985+00	2026-12-09 12:00:00.248717+00
1	147	684641	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 18:00:00.180195+00	2026-12-09 18:00:00.245649+00
1	149	693869	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 20:00:00.174726+00	2026-12-09 20:00:00.214379+00
1	144	670769	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 15:00:00.179136+00	2026-12-09 15:00:00.240822+00
1	146	680031	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 17:00:00.174481+00	2026-12-09 17:00:00.238083+00
1	152	707820	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 23:00:00.181267+00	2026-12-09 23:00:00.276481+00
1	151	703198	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 22:00:00.167306+00	2026-12-09 22:00:00.208146+00
1	150	698504	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-09 21:00:00.157317+00	2026-12-09 21:00:00.202097+00
1	153	712444	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 00:00:00.179333+00	2026-12-10 00:00:00.240959+00
1	154	717106	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 01:00:00.180728+00	2026-12-10 01:00:00.197918+00
1	155	721726	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 02:00:00.172326+00	2026-12-10 02:00:00.240027+00
1	156	726351	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 03:00:00.18077+00	2026-12-10 03:00:00.24099+00
1	167	777355	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 14:00:00.193211+00	2026-12-10 14:00:00.289429+00
2	186	847430	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 05:00:00.194115+00	2026-12-11 05:00:00.256134+00
1	157	730965	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 04:00:00.17697+00	2026-12-10 04:00:00.245395+00
1	187	847431	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 05:00:00.196634+00	2026-12-11 05:00:00.257877+00
1	168	781973	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 15:00:00.168932+00	2026-12-10 15:00:00.232937+00
1	158	735743	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 05:00:00.205668+00	2026-12-10 05:00:00.300687+00
1	176	818904	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 23:00:00.19239+00	2026-12-10 23:00:00.251969+00
1	159	740353	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 06:00:00.174066+00	2026-12-10 06:00:00.232022+00
2	190	856670	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 07:00:00.211359+00	2026-12-11 07:00:00.265517+00
1	169	786590	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 16:00:00.182866+00	2026-12-10 16:00:00.227001+00
1	160	744971	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 07:00:00.161134+00	2026-12-10 07:00:00.233239+00
2	182	838063	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 03:00:00.195685+00	2026-12-11 03:00:00.235595+00
1	177	823523	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 00:00:00.156321+00	2026-12-11 00:00:00.236698+00
1	161	749598	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 08:00:00.183298+00	2026-12-10 08:00:00.265069+00
1	170	791202	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 17:00:00.171675+00	2026-12-10 17:00:00.253091+00
1	162	754208	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 09:00:00.173861+00	2026-12-10 09:00:00.262124+00
1	183	838064	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 03:00:00.198062+00	2026-12-11 03:00:00.23782+00
1	171	795823	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 18:00:00.17208+00	2026-12-10 18:00:00.214215+00
1	163	758862	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 10:00:00.159982+00	2026-12-10 10:00:00.174483+00
1	191	856671	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 07:00:00.213808+00	2026-12-11 07:00:00.267107+00
1	164	763485	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 11:00:00.185155+00	2026-12-10 11:00:00.252597+00
1	172	800447	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 19:00:00.12738+00	2026-12-10 19:00:00.16903+00
1	165	768100	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 12:00:00.168904+00	2026-12-10 12:00:00.227929+00
2	202	884587	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 13:00:00.192785+00	2026-12-11 13:00:00.251932+00
1	179	828755	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 01:00:00.186029+00	2026-12-11 01:00:00.194794+00
1	166	772712	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 13:00:00.180083+00	2026-12-10 13:00:00.275085+00
1	173	805070	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 20:00:00.183351+00	2026-12-10 20:00:00.248995+00
2	178	828754	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 01:00:00.184698+00	2026-12-11 01:00:00.196443+00
1	174	809675	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 21:00:00.167045+00	2026-12-10 21:00:00.231036+00
2	188	852035	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 06:00:00.202736+00	2026-12-11 06:00:00.280346+00
2	184	842674	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 04:00:00.201491+00	2026-12-11 04:00:00.258002+00
1	175	814287	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-10 22:00:00.178558+00	2026-12-10 22:00:00.230737+00
1	185	842675	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 04:00:00.211826+00	2026-12-11 04:00:00.259865+00
2	180	833434	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 02:00:00.191199+00	2026-12-11 02:00:00.266248+00
1	181	833435	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 02:00:00.195209+00	2026-12-11 02:00:00.26793+00
1	189	852036	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 06:00:00.20519+00	2026-12-11 06:00:00.282506+00
2	200	879979	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 12:00:00.205711+00	2026-12-11 12:00:00.259702+00
2	196	870717	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 10:00:00.188163+00	2026-12-11 10:00:00.19737+00
2	194	865931	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 09:00:00.18899+00	2026-12-11 09:00:00.223905+00
2	192	861279	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 08:00:00.209836+00	2026-12-11 08:00:00.246217+00
1	193	861280	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 08:00:00.213702+00	2026-12-11 08:00:00.247827+00
1	195	865932	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 09:00:00.191714+00	2026-12-11 09:00:00.225488+00
1	197	870718	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 10:00:00.189603+00	2026-12-11 10:00:00.199214+00
1	203	884588	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 13:00:00.197653+00	2026-12-11 13:00:00.255511+00
2	198	875353	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 11:00:00.200252+00	2026-12-11 11:00:00.252487+00
1	199	875354	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 11:00:00.202851+00	2026-12-11 11:00:00.254575+00
1	201	879980	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 12:00:00.206895+00	2026-12-11 12:00:00.26117+00
1	205	889206	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 14:00:00.202541+00	2026-12-11 14:00:00.244198+00
2	204	889205	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 14:00:00.197572+00	2026-12-11 14:00:00.24248+00
1	207	893815	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 15:00:00.199641+00	2026-12-11 15:00:00.261711+00
2	206	893814	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 15:00:00.196884+00	2026-12-11 15:00:00.258962+00
2	208	898446	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 16:00:00.202293+00	2026-12-11 16:00:00.272758+00
1	209	898447	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 16:00:00.203532+00	2026-12-11 16:00:00.274244+00
2	238	968134	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 07:00:00.228215+00	2026-12-12 07:00:00.302073+00
1	239	968135	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 07:00:00.232313+00	2026-12-12 07:00:00.30371+00
2	242	977366	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 09:00:00.202413+00	2026-12-12 09:00:00.257088+00
2	234	958907	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 05:00:00.213792+00	2026-12-12 05:00:00.284923+00
2	220	926285	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 22:00:00.179944+00	2026-12-11 22:00:00.265454+00
2	210	903052	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 17:00:00.206659+00	2026-12-11 17:00:00.265737+00
1	211	903053	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 17:00:00.208989+00	2026-12-11 17:00:00.266689+00
1	221	926286	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 22:00:00.181288+00	2026-12-11 22:00:00.267156+00
2	228	944845	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 02:00:00.20174+00	2026-12-12 02:00:00.274219+00
1	229	944846	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 02:00:00.205821+00	2026-12-12 02:00:00.275944+00
2	212	907672	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 18:00:00.207761+00	2026-12-11 18:00:00.288208+00
1	213	907673	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 18:00:00.209523+00	2026-12-11 18:00:00.289803+00
1	235	958908	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 05:00:00.219896+00	2026-12-12 05:00:00.286683+00
2	222	930976	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 23:00:00.211852+00	2026-12-11 23:00:00.27453+00
1	223	930977	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 23:00:00.214555+00	2026-12-11 23:00:00.276903+00
2	214	912283	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 19:00:00.213647+00	2026-12-11 19:00:00.273761+00
1	215	912284	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 19:00:00.214871+00	2026-12-11 19:00:00.276088+00
1	243	977367	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 09:00:00.205186+00	2026-12-12 09:00:00.258764+00
2	230	949504	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 03:00:00.204318+00	2026-12-12 03:00:00.256218+00
2	216	916894	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 20:00:00.203541+00	2026-12-11 20:00:00.269759+00
1	217	916895	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 20:00:00.207181+00	2026-12-11 20:00:00.272185+00
1	231	949505	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 03:00:00.207531+00	2026-12-12 03:00:00.258564+00
2	224	935597	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 00:00:00.199761+00	2026-12-12 00:00:00.267103+00
1	225	935598	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 00:00:00.203313+00	2026-12-12 00:00:00.268751+00
2	218	921516	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 21:00:00.191578+00	2026-12-11 21:00:00.247099+00
1	219	921517	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-11 21:00:00.195356+00	2026-12-11 21:00:00.248618+00
2	254	1005249	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 15:00:00.213898+00	2026-12-12 15:00:00.284983+00
2	236	963522	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 06:00:00.226957+00	2026-12-12 06:00:00.275571+00
1	237	963523	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 06:00:00.220255+00	2026-12-12 06:00:00.277273+00
2	226	940239	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 01:00:00.192432+00	2026-12-12 01:00:00.282675+00
1	227	940240	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 01:00:00.197103+00	2026-12-12 01:00:00.28436+00
2	240	972756	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 08:00:00.221715+00	2026-12-12 08:00:00.297078+00
2	232	954136	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 04:00:00.193005+00	2026-12-12 04:00:00.240439+00
1	233	954137	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 04:00:00.197653+00	2026-12-12 04:00:00.243152+00
1	241	972757	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 08:00:00.223207+00	2026-12-12 08:00:00.298822+00
1	253	1000638	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 14:00:00.213039+00	2026-12-12 14:00:00.263131+00
2	248	991327	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 12:00:00.222195+00	2026-12-12 12:00:00.238502+00
2	246	986580	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 11:00:00.222162+00	2026-12-12 11:00:00.273154+00
2	244	981963	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 10:00:00.210785+00	2026-12-12 10:00:00.257857+00
1	247	986581	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 11:00:00.223893+00	2026-12-12 11:00:00.274694+00
1	245	981964	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 10:00:00.21386+00	2026-12-12 10:00:00.260686+00
1	249	991328	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 12:00:00.225117+00	2026-12-12 12:00:00.240746+00
2	256	1009900	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 16:00:00.196849+00	2026-12-12 16:00:00.262128+00
2	250	996011	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 13:00:00.27713+00	2026-12-12 13:00:00.339333+00
1	251	996012	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 13:00:00.274177+00	2026-12-12 13:00:00.342414+00
2	252	1000637	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 14:00:00.208101+00	2026-12-12 14:00:00.259838+00
1	255	1005250	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 15:00:00.212566+00	2026-12-12 15:00:00.2872+00
1	257	1009901	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 16:00:00.198007+00	2026-12-12 16:00:00.264773+00
1	259	1014529	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 17:00:00.20161+00	2026-12-12 17:00:00.263592+00
2	258	1014528	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 17:00:00.198956+00	2026-12-12 17:00:00.26199+00
2	260	1019139	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 18:00:00.211217+00	2026-12-12 18:00:00.276714+00
2	290	1089236	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 09:00:00.219699+00	2026-12-13 09:00:00.267546+00
1	261	1019140	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 18:00:00.219215+00	2026-12-12 18:00:00.280198+00
1	291	1089237	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 09:00:00.218381+00	2026-12-13 09:00:00.269989+00
2	294	1098466	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 11:00:00.195514+00	2026-12-13 11:00:00.228708+00
2	286	1079893	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 07:00:00.203034+00	2026-12-13 07:00:00.270577+00
2	280	1065552	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 04:00:00.207157+00	2026-12-13 04:00:00.223163+00
2	262	1023753	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 19:00:00.217381+00	2026-12-12 19:00:00.271915+00
1	263	1023754	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 19:00:00.220549+00	2026-12-12 19:00:00.274304+00
2	272	1046853	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 00:00:00.195605+00	2026-12-13 00:00:00.238285+00
1	273	1046854	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 00:00:00.198158+00	2026-12-13 00:00:00.23988+00
1	281	1065553	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 04:00:00.209923+00	2026-12-13 04:00:00.224713+00
2	264	1028399	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 20:00:00.212376+00	2026-12-12 20:00:00.268795+00
1	265	1028400	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 20:00:00.21061+00	2026-12-12 20:00:00.270318+00
1	287	1079894	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 07:00:00.205681+00	2026-12-13 07:00:00.274796+00
2	274	1051533	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 01:00:00.209918+00	2026-12-13 01:00:00.222029+00
1	275	1051534	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 01:00:00.208566+00	2026-12-13 01:00:00.22372+00
2	266	1033011	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 21:00:00.211789+00	2026-12-12 21:00:00.279897+00
1	267	1033012	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 21:00:00.214535+00	2026-12-12 21:00:00.282894+00
1	295	1098467	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 11:00:00.196719+00	2026-12-13 11:00:00.231426+00
2	282	1070538	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 05:00:00.216205+00	2026-12-13 05:00:00.236878+00
2	268	1037622	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 22:00:00.199399+00	2026-12-12 22:00:00.261686+00
1	269	1037623	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 22:00:00.198154+00	2026-12-12 22:00:00.2633+00
1	283	1070539	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 05:00:00.218708+00	2026-12-13 05:00:00.239024+00
2	276	1056243	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 02:00:00.255338+00	2026-12-13 02:00:00.317509+00
1	277	1056244	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 02:00:00.256738+00	2026-12-13 02:00:00.320411+00
1	309	1131070	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 18:00:00.222769+00	2026-12-13 18:00:00.266429+00
2	270	1042222	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 23:00:00.21823+00	2026-12-12 23:00:00.291882+00
1	271	1042223	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-12 23:00:00.215613+00	2026-12-12 23:00:00.294851+00
2	288	1084582	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 08:00:00.198095+00	2026-12-13 08:00:00.262197+00
1	289	1084583	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 08:00:00.2022+00	2026-12-13 08:00:00.265289+00
2	278	1060891	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 03:00:00.212199+00	2026-12-13 03:00:00.252991+00
1	279	1060892	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 03:00:00.21501+00	2026-12-13 03:00:00.255436+00
2	292	1093845	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 10:00:00.215854+00	2026-12-13 10:00:00.267368+00
2	284	1075210	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 06:00:00.275261+00	2026-12-13 06:00:00.306146+00
1	285	1075211	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 06:00:00.276044+00	2026-12-13 06:00:00.308145+00
1	293	1093846	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 10:00:00.220479+00	2026-12-13 10:00:00.270225+00
2	304	1121818	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 16:00:00.208544+00	2026-12-13 16:00:00.225255+00
2	300	1112546	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 14:00:00.202869+00	2026-12-13 14:00:00.24833+00
2	298	1107927	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 13:00:00.218144+00	2026-12-13 13:00:00.275385+00
2	296	1103293	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 12:00:00.189865+00	2026-12-13 12:00:00.261572+00
1	297	1103294	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 12:00:00.191241+00	2026-12-13 12:00:00.265843+00
1	299	1107928	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 13:00:00.220968+00	2026-12-13 13:00:00.277043+00
1	301	1112547	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 14:00:00.207891+00	2026-12-13 14:00:00.251286+00
2	302	1117166	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 15:00:00.221791+00	2026-12-13 15:00:00.27141+00
2	306	1126437	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 17:00:00.226094+00	2026-12-13 17:00:00.287537+00
1	303	1117167	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 15:00:00.22515+00	2026-12-13 15:00:00.273125+00
1	305	1121819	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 16:00:00.20995+00	2026-12-13 16:00:00.227555+00
1	307	1126438	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 17:00:00.22472+00	2026-12-13 17:00:00.289212+00
2	308	1131069	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 18:00:00.220227+00	2026-12-13 18:00:00.263011+00
1	311	1135688	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 19:00:00.227566+00	2026-12-13 19:00:00.274686+00
2	310	1135687	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 19:00:00.225204+00	2026-12-13 19:00:00.271945+00
2	312	1140318	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 20:00:00.208056+00	2026-12-13 20:00:00.257856+00
2	342	1210951	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 11:00:00.227286+00	2026-12-14 11:00:00.24856+00
1	313	1140319	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 20:00:00.215491+00	2026-12-13 20:00:00.261115+00
1	343	1210952	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 11:00:00.230184+00	2026-12-14 11:00:00.250271+00
2	346	1220257	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 13:00:00.200051+00	2026-12-14 13:00:00.219959+00
2	338	1201511	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 09:00:00.217599+00	2026-12-14 09:00:00.290137+00
2	332	1187549	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 06:00:00.22198+00	2026-12-14 06:00:00.295996+00
2	314	1144965	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 21:00:00.212178+00	2026-12-13 21:00:00.304379+00
1	315	1144966	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 21:00:00.213398+00	2026-12-13 21:00:00.307252+00
2	324	1168690	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 02:00:00.219951+00	2026-12-14 02:00:00.236816+00
1	325	1168691	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 02:00:00.221285+00	2026-12-14 02:00:00.241024+00
1	333	1187550	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 06:00:00.223238+00	2026-12-14 06:00:00.298812+00
2	316	1149939	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 22:00:00.22846+00	2026-12-13 22:00:00.240411+00
1	317	1149940	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 22:00:00.232685+00	2026-12-13 22:00:00.242846+00
1	339	1201512	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 09:00:00.221326+00	2026-12-14 09:00:00.292878+00
2	326	1173437	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 03:00:00.210231+00	2026-12-14 03:00:00.286257+00
1	327	1173438	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 03:00:00.212899+00	2026-12-14 03:00:00.287994+00
2	318	1154573	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 23:00:00.180889+00	2026-12-13 23:00:00.221379+00
1	319	1154574	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 23:00:00.179564+00	2026-12-13 23:00:00.223151+00
1	347	1220258	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 13:00:00.202692+00	2026-12-14 13:00:00.222274+00
2	334	1192213	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 07:00:00.203289+00	2026-12-14 07:00:00.259136+00
2	320	1159181	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 00:00:00.224616+00	2026-12-14 00:00:00.304257+00
1	321	1159182	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 00:00:00.227058+00	2026-12-14 00:00:00.306509+00
1	335	1192214	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 07:00:00.204729+00	2026-12-14 07:00:00.262169+00
2	328	1178099	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 04:00:00.221334+00	2026-12-14 04:00:00.273958+00
1	329	1178100	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 04:00:00.223364+00	2026-12-14 04:00:00.27543+00
2	358	1248009	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 19:00:00.226403+00	2026-12-14 19:00:00.266485+00
2	322	1163861	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 01:00:00.209733+00	2026-12-14 01:00:00.230321+00
1	323	1163862	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 01:00:00.212438+00	2026-12-14 01:00:00.231972+00
2	340	1206150	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 10:00:00.207125+00	2026-12-14 10:00:00.239422+00
1	341	1206151	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 10:00:00.210052+00	2026-12-14 10:00:00.24176+00
2	330	1182897	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 05:00:00.202531+00	2026-12-14 05:00:00.255878+00
1	331	1182898	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 05:00:00.203833+00	2026-12-14 05:00:00.259406+00
2	344	1215571	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 12:00:00.222054+00	2026-12-14 12:00:00.266942+00
2	336	1196841	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 08:00:00.221357+00	2026-12-14 08:00:00.27906+00
1	337	1196842	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 08:00:00.226116+00	2026-12-14 08:00:00.28251+00
1	345	1215572	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 12:00:00.223288+00	2026-12-14 12:00:00.269947+00
2	356	1243393	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 18:00:00.240804+00	2026-12-14 18:00:00.296464+00
2	352	1234157	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 16:00:00.218877+00	2026-12-14 16:00:00.271745+00
2	350	1229546	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 15:00:00.231509+00	2026-12-14 15:00:00.328638+00
2	348	1224879	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 14:00:00.192629+00	2026-12-14 14:00:00.256711+00
1	351	1229547	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 15:00:00.232816+00	2026-12-14 15:00:00.331784+00
1	349	1224880	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 14:00:00.195252+00	2026-12-14 14:00:00.259179+00
1	353	1234158	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 16:00:00.221382+00	2026-12-14 16:00:00.273554+00
1	359	1248010	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 19:00:00.228697+00	2026-12-14 19:00:00.270921+00
2	354	1238776	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 17:00:00.208367+00	2026-12-14 17:00:00.29504+00
1	355	1238777	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 17:00:00.210858+00	2026-12-14 17:00:00.298732+00
1	357	1243394	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 18:00:00.243447+00	2026-12-14 18:00:00.298781+00
2	360	1252629	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 20:00:00.222784+00	2026-12-14 20:00:00.277364+00
1	361	1252630	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 20:00:00.223982+00	2026-12-14 20:00:00.279398+00
1	363	1257242	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 21:00:00.20563+00	2026-12-14 21:00:00.253648+00
2	362	1257241	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 21:00:00.200244+00	2026-12-14 21:00:00.251919+00
2	364	1261958	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 22:00:00.190533+00	2026-12-14 22:00:00.279112+00
1	365	1261959	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 22:00:00.191955+00	2026-12-14 22:00:00.280908+00
2	394	1332187	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 13:00:00.215273+00	2026-12-15 13:00:00.292919+00
1	395	1332188	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 13:00:00.216577+00	2026-12-15 13:00:00.295779+00
2	398	1341428	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 15:00:00.202085+00	2026-12-15 15:00:00.278064+00
2	390	1322649	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 11:00:00.166752+00	2026-12-15 11:00:00.173338+00
2	376	1289829	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 04:00:00.229677+00	2026-12-15 04:00:00.289027+00
2	366	1266584	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 23:00:00.199081+00	2026-12-14 23:00:00.258193+00
1	367	1266585	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-14 23:00:00.1985+00	2026-12-14 23:00:00.259143+00
1	377	1289830	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 04:00:00.232379+00	2026-12-15 04:00:00.291315+00
2	384	1308406	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 08:00:00.21165+00	2026-12-15 08:00:00.277482+00
1	385	1308407	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 08:00:00.214719+00	2026-12-15 08:00:00.281327+00
2	368	1271199	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 00:00:00.203606+00	2026-12-15 00:00:00.257962+00
1	369	1271200	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 00:00:00.205426+00	2026-12-15 00:00:00.258952+00
1	391	1322650	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 11:00:00.170148+00	2026-12-15 11:00:00.175613+00
2	378	1294595	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 05:00:00.223482+00	2026-12-15 05:00:00.301118+00
1	379	1294596	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 05:00:00.224873+00	2026-12-15 05:00:00.30428+00
2	370	1275909	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 01:00:00.221329+00	2026-12-15 01:00:00.248298+00
1	371	1275910	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 01:00:00.224251+00	2026-12-15 01:00:00.25006+00
1	399	1341429	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 15:00:00.203493+00	2026-12-15 15:00:00.281377+00
2	386	1313027	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 09:00:00.238286+00	2026-12-15 09:00:00.280146+00
2	372	1280525	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 02:00:00.216486+00	2026-12-15 02:00:00.25759+00
1	373	1280526	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 02:00:00.217757+00	2026-12-15 02:00:00.25979+00
1	387	1313028	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 09:00:00.241533+00	2026-12-15 09:00:00.282427+00
2	380	1299204	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 06:00:00.201279+00	2026-12-15 06:00:00.249558+00
1	381	1299205	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 06:00:00.200056+00	2026-12-15 06:00:00.252736+00
2	374	1285218	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 03:00:00.211434+00	2026-12-15 03:00:00.27403+00
1	375	1285219	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 03:00:00.212809+00	2026-12-15 03:00:00.277146+00
2	410	1369141	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 21:00:00.219143+00	2026-12-15 21:00:00.265677+00
2	392	1327574	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 12:00:00.194595+00	2026-12-15 12:00:00.225355+00
1	393	1327575	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 12:00:00.197436+00	2026-12-15 12:00:00.22769+00
2	382	1303798	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 07:00:00.203237+00	2026-12-15 07:00:00.264008+00
1	383	1303799	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 07:00:00.206541+00	2026-12-15 07:00:00.265572+00
2	396	1336798	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 14:00:00.192918+00	2026-12-15 14:00:00.247045+00
2	388	1317672	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 10:00:00.219626+00	2026-12-15 10:00:00.242012+00
1	389	1317673	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 10:00:00.220983+00	2026-12-15 10:00:00.243639+00
1	397	1336799	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 14:00:00.198731+00	2026-12-15 14:00:00.24928+00
1	409	1364527	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 20:00:00.235767+00	2026-12-15 20:00:00.308253+00
2	404	1355273	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 18:00:00.232321+00	2026-12-15 18:00:00.284934+00
2	402	1350656	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 17:00:00.20722+00	2026-12-15 17:00:00.268164+00
2	400	1346045	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 16:00:00.223242+00	2026-12-15 16:00:00.277188+00
1	401	1346046	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 16:00:00.225327+00	2026-12-15 16:00:00.27875+00
1	403	1350657	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 17:00:00.211263+00	2026-12-15 17:00:00.270449+00
1	405	1355274	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 18:00:00.234319+00	2026-12-15 18:00:00.287281+00
2	412	1373759	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 22:00:00.232282+00	2026-12-15 22:00:00.331599+00
2	406	1359884	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 19:00:00.220922+00	2026-12-15 19:00:00.299702+00
1	407	1359885	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 19:00:00.224257+00	2026-12-15 19:00:00.301258+00
2	408	1364526	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 20:00:00.232576+00	2026-12-15 20:00:00.306617+00
1	411	1369142	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 21:00:00.223113+00	2026-12-15 21:00:00.26719+00
1	413	1373760	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 22:00:00.233521+00	2026-12-15 22:00:00.33382+00
2	416	1383057	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 00:00:00.218309+00	2026-12-16 00:00:00.2781+00
2	414	1378426	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 23:00:00.209208+00	2026-12-15 23:00:00.290908+00
1	415	1378427	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-15 23:00:00.206641+00	2026-12-15 23:00:00.293796+00
1	417	1383058	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 00:00:00.219717+00	2026-12-16 00:00:00.280452+00
2	446	1452685	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 15:00:00.20799+00	2026-12-16 15:00:00.289483+00
1	447	1452686	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 15:00:00.211714+00	2026-12-16 15:00:00.293085+00
2	450	1461949	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 17:00:00.223914+00	2026-12-16 17:00:00.314384+00
2	442	1443450	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 13:00:00.213765+00	2026-12-16 13:00:00.31526+00
1	429	1411055	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 06:00:00.206206+00	2026-12-16 06:00:00.246577+00
2	418	1387709	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 01:00:00.200065+00	2026-12-16 01:00:00.266163+00
1	419	1387710	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 01:00:00.202887+00	2026-12-16 01:00:00.270182+00
2	428	1411054	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 06:00:00.202907+00	2026-12-16 06:00:00.250052+00
2	436	1429530	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 10:00:00.22196+00	2026-12-16 10:00:00.273722+00
1	437	1429531	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 10:00:00.220655+00	2026-12-16 10:00:00.277807+00
2	420	1392321	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 02:00:00.212867+00	2026-12-16 02:00:00.265414+00
1	421	1392322	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 02:00:00.216531+00	2026-12-16 02:00:00.267724+00
1	443	1443451	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 13:00:00.21517+00	2026-12-16 13:00:00.317+00
2	430	1415672	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 07:00:00.206132+00	2026-12-16 07:00:00.265401+00
1	431	1415673	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 07:00:00.209121+00	2026-12-16 07:00:00.268608+00
2	422	1396953	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 03:00:00.208139+00	2026-12-16 03:00:00.312907+00
1	423	1396954	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 03:00:00.20935+00	2026-12-16 03:00:00.31518+00
1	451	1461950	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 17:00:00.225172+00	2026-12-16 17:00:00.317446+00
2	438	1434130	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 11:00:00.228841+00	2026-12-16 11:00:00.335003+00
2	424	1401666	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 04:00:00.227192+00	2026-12-16 04:00:00.295419+00
1	425	1401667	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 04:00:00.228495+00	2026-12-16 04:00:00.297565+00
1	439	1434131	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 11:00:00.23084+00	2026-12-16 11:00:00.337597+00
2	432	1420293	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 08:00:00.212049+00	2026-12-16 08:00:00.288869+00
1	433	1420294	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 08:00:00.210612+00	2026-12-16 08:00:00.291313+00
2	426	1406441	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 05:00:00.195847+00	2026-12-16 05:00:00.271729+00
1	427	1406442	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 05:00:00.193771+00	2026-12-16 05:00:00.273415+00
1	463	1489683	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 23:00:00.217707+00	2026-12-16 23:00:00.278761+00
2	444	1448065	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 14:00:00.212831+00	2026-12-16 14:00:00.281413+00
1	445	1448066	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 14:00:00.216626+00	2026-12-16 14:00:00.284687+00
2	434	1424899	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 09:00:00.207721+00	2026-12-16 09:00:00.268774+00
1	435	1424900	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 09:00:00.209046+00	2026-12-16 09:00:00.270415+00
2	448	1457312	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 16:00:00.215978+00	2026-12-16 16:00:00.264374+00
2	440	1438831	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 12:00:00.214969+00	2026-12-16 12:00:00.304768+00
1	441	1438832	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 12:00:00.218154+00	2026-12-16 12:00:00.306393+00
1	449	1457313	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 16:00:00.217211+00	2026-12-16 16:00:00.267485+00
2	460	1485086	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 22:00:00.209151+00	2026-12-16 22:00:00.280197+00
1	461	1485087	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 22:00:00.206749+00	2026-12-16 22:00:00.282637+00
2	456	1475848	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 20:00:00.207771+00	2026-12-16 20:00:00.296859+00
2	454	1471186	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 19:00:00.235037+00	2026-12-16 19:00:00.301825+00
2	452	1466565	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 18:00:00.213866+00	2026-12-16 18:00:00.267141+00
1	453	1466566	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 18:00:00.212741+00	2026-12-16 18:00:00.269251+00
1	455	1471187	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 19:00:00.233792+00	2026-12-16 19:00:00.303974+00
1	457	1475849	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 20:00:00.212087+00	2026-12-16 20:00:00.301867+00
2	458	1480464	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 21:00:00.225628+00	2026-12-16 21:00:00.240778+00
2	462	1489682	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 23:00:00.214048+00	2026-12-16 23:00:00.28107+00
1	459	1480465	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-16 21:00:00.227029+00	2026-12-16 21:00:00.242388+00
1	465	1494299	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 00:00:00.233217+00	2026-12-17 00:00:00.299404+00
2	464	1494298	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 00:00:00.229443+00	2026-12-17 00:00:00.297753+00
1	467	1498973	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 01:00:00.222897+00	2026-12-17 01:00:00.273861+00
2	466	1498972	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 01:00:00.220115+00	2026-12-17 01:00:00.271057+00
2	468	1503587	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 02:00:00.230571+00	2026-12-17 02:00:00.30313+00
2	498	1573139	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 17:00:00.197635+00	2026-12-17 17:00:00.27572+00
1	469	1503588	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 02:00:00.240321+00	2026-12-17 02:00:00.304774+00
1	499	1573140	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 17:00:00.19886+00	2026-12-17 17:00:00.278094+00
2	502	1582502	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 19:00:00.212115+00	2026-12-17 19:00:00.223406+00
2	494	1563902	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 15:00:00.216085+00	2026-12-17 15:00:00.238178+00
2	488	1549972	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 12:00:00.221989+00	2026-12-17 12:00:00.290456+00
2	470	1508199	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 03:00:00.211413+00	2026-12-17 03:00:00.273595+00
1	471	1508200	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 03:00:00.212725+00	2026-12-17 03:00:00.275246+00
2	480	1531422	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 08:00:00.433929+00	2026-12-17 08:00:00.483437+00
1	481	1531423	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 08:00:00.432313+00	2026-12-17 08:00:00.486194+00
1	489	1549973	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 12:00:00.22325+00	2026-12-17 12:00:00.292752+00
2	472	1512842	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 04:00:00.197465+00	2026-12-17 04:00:00.261107+00
1	473	1512843	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 04:00:00.198783+00	2026-12-17 04:00:00.262739+00
1	495	1563903	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 15:00:00.214781+00	2026-12-17 15:00:00.239792+00
2	482	1536029	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 09:00:00.215983+00	2026-12-17 09:00:00.275781+00
1	483	1536030	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 09:00:00.219008+00	2026-12-17 09:00:00.279024+00
2	474	1517601	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 05:00:00.210137+00	2026-12-17 05:00:00.279898+00
1	475	1517602	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 05:00:00.214549+00	2026-12-17 05:00:00.282262+00
1	503	1582503	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 19:00:00.214731+00	2026-12-17 19:00:00.226607+00
2	490	1554636	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 13:00:00.224579+00	2026-12-17 13:00:00.274779+00
2	476	1522202	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 06:00:00.223381+00	2026-12-17 06:00:00.302645+00
1	477	1522203	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 06:00:00.224699+00	2026-12-17 06:00:00.305491+00
1	491	1554637	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 13:00:00.226038+00	2026-12-17 13:00:00.27885+00
2	484	1540680	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 10:00:00.180397+00	2026-12-17 10:00:00.192395+00
1	485	1540681	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 10:00:00.181514+00	2026-12-17 10:00:00.193884+00
2	514	1610625	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 01:00:00.22283+00	2026-12-18 01:00:00.282815+00
2	478	1526805	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 07:00:00.218586+00	2026-12-17 07:00:00.281375+00
1	479	1526806	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 07:00:00.221802+00	2026-12-17 07:00:00.284469+00
2	496	1568519	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 16:00:00.217077+00	2026-12-17 16:00:00.239801+00
1	497	1568520	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 16:00:00.215876+00	2026-12-17 16:00:00.243266+00
2	486	1545319	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 11:00:00.223178+00	2026-12-17 11:00:00.317041+00
1	487	1545320	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 11:00:00.224485+00	2026-12-17 11:00:00.320494+00
2	500	1577748	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 18:00:00.231112+00	2026-12-17 18:00:00.240382+00
2	492	1559261	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 14:00:00.190073+00	2026-12-17 14:00:00.235596+00
1	493	1559262	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 14:00:00.192617+00	2026-12-17 14:00:00.237115+00
1	501	1577749	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 18:00:00.234973+00	2026-12-17 18:00:00.243116+00
1	513	1605896	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 00:00:00.209477+00	2026-12-18 00:00:00.269527+00
2	508	1596544	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 22:00:00.196012+00	2026-12-17 22:00:00.251549+00
2	506	1591862	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 21:00:00.231026+00	2026-12-17 21:00:00.311532+00
2	504	1587170	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 20:00:00.212587+00	2026-12-17 20:00:00.290472+00
1	507	1591863	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 21:00:00.234631+00	2026-12-17 21:00:00.31371+00
1	505	1587171	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 20:00:00.215391+00	2026-12-17 20:00:00.294534+00
1	509	1596545	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 22:00:00.198008+00	2026-12-17 22:00:00.253813+00
1	517	1615295	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 02:00:00.203933+00	2026-12-18 02:00:00.268449+00
2	510	1601210	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 23:00:00.211128+00	2026-12-17 23:00:00.270792+00
1	511	1601211	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-17 23:00:00.212384+00	2026-12-17 23:00:00.274122+00
2	512	1605895	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 00:00:00.206842+00	2026-12-18 00:00:00.267951+00
1	515	1610626	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 01:00:00.226534+00	2026-12-18 01:00:00.286141+00
2	516	1615294	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 02:00:00.201604+00	2026-12-18 02:00:00.266207+00
2	518	1619976	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 03:00:00.205254+00	2026-12-18 03:00:00.282356+00
1	519	1619977	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 03:00:00.207123+00	2026-12-18 03:00:00.284987+00
2	520	1624644	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 04:00:00.222487+00	2026-12-18 04:00:00.266579+00
1	521	1624645	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 04:00:00.223051+00	2026-12-18 04:00:00.269449+00
2	550	1695341	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 19:00:00.198095+00	2026-12-18 19:00:00.26985+00
1	551	1695342	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 19:00:00.20227+00	2026-12-18 19:00:00.273301+00
2	554	1704694	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 21:00:00.205606+00	2026-12-18 21:00:00.269566+00
2	546	1685982	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 17:00:00.241703+00	2026-12-18 17:00:00.335802+00
2	532	1652833	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 10:00:00.218909+00	2026-12-18 10:00:00.29574+00
2	522	1629485	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 05:00:00.209851+00	2026-12-18 05:00:00.275805+00
1	523	1629486	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 05:00:00.208416+00	2026-12-18 05:00:00.278744+00
1	533	1652834	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 10:00:00.224403+00	2026-12-18 10:00:00.298548+00
2	540	1671937	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 14:00:00.220212+00	2026-12-18 14:00:00.321101+00
1	541	1671938	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 14:00:00.221593+00	2026-12-18 14:00:00.323449+00
2	524	1634159	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 06:00:00.223682+00	2026-12-18 06:00:00.277247+00
1	525	1634160	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 06:00:00.227113+00	2026-12-18 06:00:00.279452+00
1	547	1685983	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 17:00:00.245198+00	2026-12-18 17:00:00.339437+00
2	534	1657663	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 11:00:00.216535+00	2026-12-18 11:00:00.294853+00
1	535	1657664	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 11:00:00.217823+00	2026-12-18 11:00:00.297494+00
2	526	1638830	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 07:00:00.221544+00	2026-12-18 07:00:00.296223+00
1	527	1638831	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 07:00:00.223978+00	2026-12-18 07:00:00.301805+00
1	555	1704695	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 21:00:00.20822+00	2026-12-18 21:00:00.272632+00
2	542	1676616	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 15:00:00.2193+00	2026-12-18 15:00:00.268346+00
2	528	1643491	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 08:00:00.225373+00	2026-12-18 08:00:00.306887+00
1	529	1643492	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 08:00:00.224045+00	2026-12-18 08:00:00.309091+00
1	543	1676617	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 15:00:00.220429+00	2026-12-18 15:00:00.26987+00
2	536	1662447	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 12:00:00.216929+00	2026-12-18 12:00:00.224826+00
1	537	1662448	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 12:00:00.218104+00	2026-12-18 12:00:00.226289+00
2	530	1648162	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 09:00:00.214162+00	2026-12-18 09:00:00.29016+00
1	531	1648163	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 09:00:00.214685+00	2026-12-18 09:00:00.292499+00
2	566	1732804	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 03:00:00.214933+00	2026-12-19 03:00:00.279634+00
2	548	1690665	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 18:00:00.197854+00	2026-12-18 18:00:00.257534+00
1	549	1690666	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 18:00:00.201713+00	2026-12-18 18:00:00.259198+00
2	538	1667185	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 13:00:00.214011+00	2026-12-18 13:00:00.306347+00
1	539	1667186	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 13:00:00.216514+00	2026-12-18 13:00:00.307972+00
2	552	1700016	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 20:00:00.229277+00	2026-12-18 20:00:00.289092+00
2	544	1681314	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 16:00:00.230263+00	2026-12-18 16:00:00.335119+00
1	545	1681315	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 16:00:00.231497+00	2026-12-18 16:00:00.336707+00
1	553	1700017	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 20:00:00.230583+00	2026-12-18 20:00:00.29079+00
1	565	1728134	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 02:00:00.237326+00	2026-12-19 02:00:00.28613+00
2	560	1718736	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 00:00:00.231931+00	2026-12-19 00:00:00.282558+00
2	558	1714048	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 23:00:00.216331+00	2026-12-18 23:00:00.281839+00
1	557	1709365	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 22:00:00.223408+00	2026-12-18 22:00:00.282798+00
1	559	1714049	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 23:00:00.217682+00	2026-12-18 23:00:00.283492+00
2	556	1709364	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-18 22:00:00.221261+00	2026-12-18 22:00:00.28435+00
1	561	1718737	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 00:00:00.233387+00	2026-12-19 00:00:00.285853+00
1	569	1737476	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 04:00:00.212748+00	2026-12-19 04:00:00.296461+00
2	562	1723459	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 01:00:00.216655+00	2026-12-19 01:00:00.305332+00
1	563	1723460	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 01:00:00.218753+00	2026-12-19 01:00:00.308331+00
2	564	1728133	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 02:00:00.233739+00	2026-12-19 02:00:00.283596+00
1	567	1732805	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 03:00:00.213653+00	2026-12-19 03:00:00.281285+00
2	568	1737475	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 04:00:00.20911+00	2026-12-19 04:00:00.293473+00
2	570	1742319	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 05:00:00.181311+00	2026-12-19 05:00:00.257528+00
1	571	1742320	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 05:00:00.18277+00	2026-12-19 05:00:00.260511+00
2	572	1746996	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 06:00:00.205903+00	2026-12-19 06:00:00.265709+00
1	573	1746997	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 06:00:00.208415+00	2026-12-19 06:00:00.267356+00
2	602	1817215	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 21:00:00.222362+00	2026-12-19 21:00:00.287454+00
1	603	1817216	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 21:00:00.225046+00	2026-12-19 21:00:00.290134+00
2	606	1826759	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 23:00:00.206433+00	2026-12-19 23:00:00.311574+00
2	598	1807844	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 19:00:00.232194+00	2026-12-19 19:00:00.300028+00
2	584	1775034	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 12:00:00.204175+00	2026-12-19 12:00:00.275137+00
2	574	1751653	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 07:00:00.204202+00	2026-12-19 07:00:00.282813+00
1	575	1751654	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 07:00:00.208212+00	2026-12-19 07:00:00.284912+00
1	585	1775035	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 12:00:00.208109+00	2026-12-19 12:00:00.278733+00
2	592	1793734	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 16:00:00.191097+00	2026-12-19 16:00:00.241191+00
1	593	1793735	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 16:00:00.193595+00	2026-12-19 16:00:00.242746+00
2	576	1756309	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 08:00:00.209512+00	2026-12-19 08:00:00.270437+00
1	577	1756310	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 08:00:00.207105+00	2026-12-19 08:00:00.272481+00
1	599	1807845	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 19:00:00.234924+00	2026-12-19 19:00:00.302858+00
2	586	1779704	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 13:00:00.191454+00	2026-12-19 13:00:00.249834+00
1	587	1779705	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 13:00:00.194965+00	2026-12-19 13:00:00.251923+00
2	578	1760989	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 09:00:00.221012+00	2026-12-19 09:00:00.275716+00
1	579	1760990	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 09:00:00.224797+00	2026-12-19 09:00:00.278024+00
1	607	1826760	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 23:00:00.208942+00	2026-12-19 23:00:00.314407+00
2	594	1798416	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 17:00:00.213207+00	2026-12-19 17:00:00.297505+00
2	580	1765657	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 10:00:00.214168+00	2026-12-19 10:00:00.27518+00
1	581	1765658	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 10:00:00.215511+00	2026-12-19 10:00:00.277647+00
1	595	1798417	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 17:00:00.215072+00	2026-12-19 17:00:00.300335+00
2	588	1784382	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 14:00:00.198328+00	2026-12-19 14:00:00.278477+00
1	589	1784383	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 14:00:00.199515+00	2026-12-19 14:00:00.28205+00
2	582	1770354	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 11:00:00.24111+00	2026-12-19 11:00:00.343627+00
1	583	1770355	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 11:00:00.246094+00	2026-12-19 11:00:00.345255+00
2	618	1855582	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 05:00:00.222451+00	2026-12-20 05:00:00.31383+00
2	600	1812530	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 20:00:00.220217+00	2026-12-19 20:00:00.263923+00
1	601	1812531	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 20:00:00.221699+00	2026-12-19 20:00:00.265722+00
2	590	1789065	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 15:00:00.207115+00	2026-12-19 15:00:00.246718+00
1	591	1789066	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 15:00:00.208382+00	2026-12-19 15:00:00.250196+00
2	604	1821995	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 22:00:00.253827+00	2026-12-19 22:00:00.277478+00
2	596	1803170	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 18:00:00.234094+00	2026-12-19 18:00:00.338445+00
1	597	1803171	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 18:00:00.235394+00	2026-12-19 18:00:00.343049+00
1	605	1821996	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-19 22:00:00.255236+00	2026-12-19 22:00:00.279235+00
2	616	1850744	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 04:00:00.223681+00	2026-12-20 04:00:00.285007+00
1	613	1841203	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 02:00:00.230613+00	2026-12-20 02:00:00.242383+00
2	610	1836170	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 01:00:00.206287+00	2026-12-20 01:00:00.251185+00
2	608	1831425	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 00:00:00.194222+00	2026-12-20 00:00:00.279123+00
1	611	1836171	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 01:00:00.208687+00	2026-12-20 01:00:00.252767+00
1	609	1831426	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 00:00:00.193063+00	2026-12-20 00:00:00.280702+00
2	612	1841202	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 02:00:00.229433+00	2026-12-20 02:00:00.243899+00
1	619	1855583	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 05:00:00.227032+00	2026-12-20 05:00:00.315371+00
2	614	1846038	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 03:00:00.230994+00	2026-12-20 03:00:00.337715+00
1	615	1846039	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 03:00:00.232843+00	2026-12-20 03:00:00.339313+00
1	617	1850745	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 04:00:00.226193+00	2026-12-20 04:00:00.286513+00
2	620	1860228	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 06:00:00.201871+00	2026-12-20 06:00:00.259491+00
1	621	1860229	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 06:00:00.206071+00	2026-12-20 06:00:00.261585+00
2	622	1864902	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 07:00:00.206145+00	2026-12-20 07:00:00.302168+00
1	623	1864903	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 07:00:00.208477+00	2026-12-20 07:00:00.304297+00
2	624	1869561	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 08:00:00.200884+00	2026-12-20 08:00:00.264413+00
1	625	1869562	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 08:00:00.209082+00	2026-12-20 08:00:00.265912+00
2	626	1874208	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 09:00:00.230737+00	2026-12-20 09:00:00.317466+00
1	627	1874209	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 09:00:00.229596+00	2026-12-20 09:00:00.319598+00
2	628	1878878	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 10:00:00.229694+00	2026-12-20 10:00:00.303603+00
1	629	1878879	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 10:00:00.230838+00	2026-12-20 10:00:00.305938+00
2	630	1883548	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 11:00:00.233572+00	2026-12-20 11:00:00.331459+00
1	631	1883549	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-20 11:00:00.23651+00	2026-12-20 11:00:00.33354+00
\.


--
-- Data for Name: agenda_links; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agenda_links (escola_id, codigo, trocado_em) FROM stdin;
781f2bb4-2592-497e-bd1e-5036b64eb93d	ecea87d3df9749f6a28b	2026-12-13 21:39:51.091023+00
1bf17846-4c05-4e16-b89c-13c00f4040c1	8dd18a06459a41b4b4b4	2026-12-13 21:41:09.156104+00
\.


--
-- Data for Name: agenda_tentativas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agenda_tentativas (id, chave, criado_em) FROM stdin;
1	ip:fe8453a58e6ffdbf5cf5f8b3d4a43d07	2026-12-15 11:38:57.847442+00
2	f:8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-15 11:38:57.847442+00
\.


--
-- Data for Name: agendamentos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.agendamentos (id, escola_id, equipamento_id, funcionario_id, data, horario, origem, criado_por, criado_em, cancelado_em, cancelado_por, cancelado_pelo_professor, cancelado_motivo) FROM stdin;
790812c1-d3fc-4c5e-8cf2-a136bbd2d72a	781f2bb4-2592-497e-bd1e-5036b64eb93d	421ed58e-5310-47a9-8461-4d83e439f01f	5a62c478-6d90-4b18-ac00-66bf44967127	2026-12-13	1	link	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
1d94c2d4-319b-40e9-abf6-eb68bfbce32c	781f2bb4-2592-497e-bd1e-5036b64eb93d	421ed58e-5310-47a9-8461-4d83e439f01f	b94cb0bb-3b83-49e9-8ac0-ba449338b1f6	2026-12-13	2	balcao	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
22ff1e16-67dd-4fe0-9625-e7f6d918e92b	781f2bb4-2592-497e-bd1e-5036b64eb93d	421ed58e-5310-47a9-8461-4d83e439f01f	572c672c-bacb-4422-844d-a2f4f6e63126	2026-12-15	3	link	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
0ab45aa2-966d-486e-8213-c0dfd3d4e7d8	781f2bb4-2592-497e-bd1e-5036b64eb93d	9fccc69e-c15d-4afd-9ecc-37846f6daf4e	01851d77-37b3-446a-9620-823c29995e67	2026-12-13	1	link	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
b5ea0456-dc16-4aff-9def-efb3e93d0e7c	781f2bb4-2592-497e-bd1e-5036b64eb93d	9fccc69e-c15d-4afd-9ecc-37846f6daf4e	01851d77-37b3-446a-9620-823c29995e67	2026-12-13	3	link	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
f7824517-6e85-4497-bc59-6ef9ed014a46	781f2bb4-2592-497e-bd1e-5036b64eb93d	d2f4cd5c-9c9f-4eff-8104-cc9bc31e0297	572c672c-bacb-4422-844d-a2f4f6e63126	2026-12-14	1	link	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
b9e802a7-a198-4362-8a9a-36e7ab4197cf	781f2bb4-2592-497e-bd1e-5036b64eb93d	f8cdd27a-035c-4911-b5f4-3479b25eb85f	5a62c478-6d90-4b18-ac00-66bf44967127	2026-12-14	2	balcao	\N	2026-12-13 21:39:51.091023+00	\N	\N	f	\N
658dc1d9-6fab-424e-9c1f-0c7da9e225d5	1bf17846-4c05-4e16-b89c-13c00f4040c1	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-15	3	link	\N	2026-12-14 01:49:36.728629+00	\N	\N	f	\N
dd4bb200-46f3-4381-8b65-307bcd44364d	1bf17846-4c05-4e16-b89c-13c00f4040c1	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-15	4	link	\N	2026-12-14 01:49:37.000652+00	\N	\N	f	\N
7988d7d4-4de4-4391-8f05-90202b7dd798	1bf17846-4c05-4e16-b89c-13c00f4040c1	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-16	7	link	\N	2026-12-15 10:12:39.128467+00	\N	\N	f	\N
36fdfe8d-2309-4576-a29c-60d0373352c3	1bf17846-4c05-4e16-b89c-13c00f4040c1	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-16	8	link	\N	2026-12-15 10:12:39.98259+00	\N	\N	f	\N
588dc67f-1173-404f-aa24-3957f937a545	1bf17846-4c05-4e16-b89c-13c00f4040c1	8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-16	7	link	\N	2026-12-15 10:12:40.363419+00	\N	\N	f	\N
978bd37b-1c17-432d-b3ae-c1912384f42e	1bf17846-4c05-4e16-b89c-13c00f4040c1	8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-16	8	link	\N	2026-12-15 10:12:41.016533+00	\N	\N	f	\N
946d031a-f03a-45c2-b85c-203165e7283b	1bf17846-4c05-4e16-b89c-13c00f4040c1	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-18	1	link	\N	2026-12-15 11:39:54.231968+00	\N	\N	f	\N
125fe06c-d819-4761-967b-a7014fadb094	1bf17846-4c05-4e16-b89c-13c00f4040c1	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-18	2	link	\N	2026-12-15 11:39:54.593233+00	\N	\N	f	\N
6f69e989-78cb-4fa5-91c9-2295bddc78e3	1bf17846-4c05-4e16-b89c-13c00f4040c1	8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-18	1	link	\N	2026-12-15 11:39:55.166594+00	\N	\N	f	\N
56e362ca-aab2-4706-bff3-e479588b14b6	1bf17846-4c05-4e16-b89c-13c00f4040c1	8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f	8b36e887-51af-4ed4-99f8-c985a3cc314d	2026-12-18	2	link	\N	2026-12-15 11:39:55.499701+00	\N	\N	f	\N
\.


--
-- Data for Name: avisos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.avisos (id, escola_id, destino, tipo, item_id, remessa_id, mensagem, criado_em, lido, lido_por, lido_em) FROM stdin;
d475e2f4-561b-4540-ab67-43272acf67cd	781f2bb4-2592-497e-bd1e-5036b64eb93d	escola	estoque_baixo	36aedcf0-2273-42fd-9f61-4e655e791420	\N	Estoque baixo: [TESTE] Feijão carioca 1 kg (restam 11 pacote).	2026-12-13 21:39:51.091023+00	f	\N	\N
d4195426-12eb-4f92-bb12-a48e518a4269	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	estoque_baixo	36aedcf0-2273-42fd-9f61-4e655e791420	\N	Estoque baixo: [TESTE] Feijão carioca 1 kg (restam 11 pacote).	2026-12-13 21:39:51.091023+00	f	\N	\N
c6ce63b5-d9c4-4239-970d-51ffea6166c7	781f2bb4-2592-497e-bd1e-5036b64eb93d	escola	estoque_baixo	487921fe-f31e-4146-9605-d80a1911d03f	\N	Estoque baixo: [TESTE] Detergente 500 ml (restam 7 frasco).	2026-12-13 21:39:51.091023+00	f	\N	\N
e1d073af-52d8-4114-ad03-358b9803df48	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	estoque_baixo	487921fe-f31e-4146-9605-d80a1911d03f	\N	Estoque baixo: [TESTE] Detergente 500 ml (restam 7 frasco).	2026-12-13 21:39:51.091023+00	f	\N	\N
cb5c32eb-e438-4d49-8065-01eef5526a4a	781f2bb4-2592-497e-bd1e-5036b64eb93d	escola	estoque_baixo	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	\N	Estoque baixo: [TESTE] Alface (restam 6 maço).	2026-12-13 21:39:51.091023+00	f	\N	\N
07c97e0d-8ac3-443f-9895-445c3eefc34a	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	estoque_baixo	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	\N	Estoque baixo: [TESTE] Alface (restam 6 maço).	2026-12-13 21:39:51.091023+00	f	\N	\N
4f6086ee-d89b-4c4c-a987-52047e097e5c	781f2bb4-2592-497e-bd1e-5036b64eb93d	escola	remessa_pendente	\N	a2b31a38-7dd2-497d-8988-387fd007c74d	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 21:39:51.091023+00	f	\N	\N
98955d47-a685-448b-bc29-1eb3ef5c170c	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	remessa_pendente	\N	a2b31a38-7dd2-497d-8988-387fd007c74d	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 21:39:51.091023+00	f	\N	\N
dcfc8a2c-f993-4254-9512-cc351cb3e807	781f2bb4-2592-497e-bd1e-5036b64eb93d	escola	remessa_pendente	\N	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 21:39:51.091023+00	f	\N	\N
aa37dd78-5a54-480b-8b71-e7f342667c2f	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	remessa_pendente	\N	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 21:39:51.091023+00	f	\N	\N
e899be0b-9481-421b-9527-1b822b3f172b	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	diferenca_recebimento	\N	9cbe2674-5010-484b-84e6-8cc43f25f5e7	Remessa recebida com diferença na quantidade.	2026-12-13 21:39:51.091023+00	f	\N	\N
dd3cca23-9b4f-4928-b8cc-5de3cd0a2744	781f2bb4-2592-497e-bd1e-5036b64eb93d	secretaria	entrada_sem_remessa	\N	306689af-8695-4e33-aa59-120217f9cd62	Entrada sem remessa lançada (doação). Aguarda validação.	2026-12-13 21:39:51.091023+00	f	\N	\N
dfac4b75-92da-452f-b2e1-924185983c65	1bf17846-4c05-4e16-b89c-13c00f4040c1	secretaria	remessa_pendente	\N	57cfe7b6-40f4-4f8f-b726-618634cec080	Remessa nº 11 sem confirmação há mais de 24 horas.	2026-12-16 03:00:00.208161+00	f	\N	\N
8cd5fe4d-d6ab-4068-8c28-7c8eb42860ee	1bf17846-4c05-4e16-b89c-13c00f4040c1	escola	remessa_pendente	\N	596f7b4e-e29b-4513-8850-0101404496e8	Remessa nº 12 sem confirmação há mais de 24 horas.	2026-12-16 11:00:00.228869+00	t	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-19 17:14:07.579763+00
67fbd201-5896-465e-bad3-c13a37a2bc66	1bf17846-4c05-4e16-b89c-13c00f4040c1	escola	remessa_pendente	\N	b8fd49c8-25ae-4e16-8751-81018f932d60	Remessa nº 13 sem confirmação há mais de 24 horas.	2026-12-16 11:00:00.228869+00	t	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-19 17:14:12.736604+00
97b5b701-820e-4be2-96f0-b6a95e75ebf1	1bf17846-4c05-4e16-b89c-13c00f4040c1	escola	remessa_pendente	\N	57cfe7b6-40f4-4f8f-b726-618634cec080	Remessa nº 11 sem confirmação há mais de 24 horas.	2026-12-16 03:00:00.208161+00	t	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-19 17:14:32.852214+00
252799d0-5b4c-408b-8289-1c96d18c14b5	b849f236-19ef-460e-92b7-3f2e07472d07	escola	estoque_baixo	8359dfe0-5817-4a25-86c5-8e74388e74d1	\N	Estoque baixo: [TESTE] Cola branca 90 g (restam 4 unidade).	2026-12-20 01:47:33.548992+00	f	\N	\N
2da101f3-9018-4170-8397-b4ee0213a8f6	b849f236-19ef-460e-92b7-3f2e07472d07	secretaria	estoque_baixo	8359dfe0-5817-4a25-86c5-8e74388e74d1	\N	Estoque baixo: [TESTE] Cola branca 90 g (restam 4 unidade).	2026-12-20 01:47:33.548992+00	f	\N	\N
77e30eb5-d3e7-45c8-8b0b-835ff29442ed	1bf17846-4c05-4e16-b89c-13c00f4040c1	secretaria	diferenca_recebimento	\N	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	Remessa nº 16 recebida com diferença em 1 item(ns).	2026-12-20 01:52:19.176111+00	f	\N	\N
1bb67487-4bf1-4d00-83b6-3307504b1d18	1bf17846-4c05-4e16-b89c-13c00f4040c1	secretaria	remessa_pendente	\N	b8fd49c8-25ae-4e16-8751-81018f932d60	Remessa nº 13 sem confirmação há mais de 24 horas.	2026-12-16 11:00:00.228869+00	t	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:53:38.191211+00
2b95c4c7-1f41-4dec-94d2-06871385500d	1bf17846-4c05-4e16-b89c-13c00f4040c1	secretaria	diferenca_recebimento	\N	b8fd49c8-25ae-4e16-8751-81018f932d60	Remessa nº 13 recebida com diferença em 2 item(ns).	2026-12-20 01:53:38.191211+00	t	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-20 02:03:03.841449+00
89601085-8fc2-4fe8-a4bc-506547ec8670	1bf17846-4c05-4e16-b89c-13c00f4040c1	secretaria	remessa_pendente	\N	596f7b4e-e29b-4513-8850-0101404496e8	Remessa nº 12 sem confirmação há mais de 24 horas.	2026-12-16 11:00:00.228869+00	t	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-20 02:03:11.921271+00
\.


--
-- Data for Name: copias_dados; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.copias_dados (id, feita_por, escola_id, origem, feita_em) FROM stdin;
5af2b918-accb-45b3-9e8a-7d07b4b2a280	9593651f-56b5-4062-8aa3-61a6152abf33	\N	download	2026-12-04 21:39:51.091023+00
40dd1e52-9acc-4267-a35f-f454b980dce2	ebceeaa5-7690-41b2-822f-30e3765442af	\N	download	2026-12-20 11:15:15.514759+00
\.


--
-- Data for Name: emprestimos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.emprestimos (id, livro_id, escola_id, leitor_nome, leitor_tipo, ano, professora, turno, retirado_em, prevista_em, devolvido_em, registrado_por, devolvido_por, criado_em) FROM stdin;
4dbe17e1-8dd5-48ca-a1e2-37c71717977f	8699016f-e9fb-4f73-b56a-da207a6cc00a	1bf17846-4c05-4e16-b89c-13c00f4040c1	LUIS HENRIQUE	aluno	5º ano	Mirian	Integral	2026-12-13	2026-12-20	\N	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	2026-12-13 04:43:07.545884+00
8a56a69c-3772-469e-aaf8-3367a476bc2d	cc449de5-34fd-46fa-b03c-654d8ba7ad0e	781f2bb4-2592-497e-bd1e-5036b64eb93d	Pedro Henrique Lima	aluno	4º ano	Cláudia Cristina de Sousa Melo	Tarde	2026-12-11	2026-12-18	\N	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	\N	2026-12-13 21:39:51.091023+00
2b061321-2684-4c38-80a6-992bc5139589	898b5c0a-afef-423b-9875-ad8f5efe35d0	781f2bb4-2592-497e-bd1e-5036b64eb93d	Mariana Souza Lima	aluno	5º ano	Cláudia Cristina de Sousa Melo	Manhã	2026-12-12	2026-12-19	\N	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	\N	2026-12-13 21:39:51.091023+00
a600f660-19e6-4e30-a3a0-d81abff0b45c	cc449de5-34fd-46fa-b03c-654d8ba7ad0e	781f2bb4-2592-497e-bd1e-5036b64eb93d	João Pedro Alves	aluno	3º ano	Amanda Ferreira Santos	Manhã	2026-12-07	2026-12-14	\N	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	\N	2026-12-13 21:39:51.091023+00
95e0b349-3e6d-4e2e-bcaf-4d05358eb765	c938ea53-f2e2-4f06-b4e1-d5d5f0694187	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Eduarda Costa	aluno	Educação infantil	Agatha Christie Simirames de Souza	Tarde	2026-12-02	2026-12-09	\N	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	\N	2026-12-13 21:39:51.091023+00
b6f84cf9-a2a5-4a7d-a031-f5224fd9d0a9	30021fde-aed5-46c1-88a2-f45a30a21b04	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Clara Dias	aluno	4º ano	Amanda Ferreira Santos	Tarde	2026-11-18	2026-11-25	2026-11-24	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	2026-12-13 21:39:51.091023+00
70acd562-0611-4a04-9421-0312b7499a1b	8f11901a-9fc5-4f54-86be-39d73a99d8fc	781f2bb4-2592-497e-bd1e-5036b64eb93d	Carlos Henrique (exemplo)	professor	\N	\N	Manhã	2026-11-23	2026-11-30	2026-11-28	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	2026-12-13 21:39:51.091023+00
fcafb9bc-340c-4bc3-8dde-08b23de21662	f4bef60b-6291-4e0c-8b56-f25468d50703	1bf17846-4c05-4e16-b89c-13c00f4040c1	Debora Gomes	professor	\N	\N	Tarde	2026-12-14	2026-12-21	2026-12-14	d726bb47-d58c-4720-b2a3-44fd5e8d156a	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:48:22.100753+00
2aeadb4f-0c2a-4532-bafc-1a1bbed97570	0c885353-2b0d-426d-b91c-134939cad807	1bf17846-4c05-4e16-b89c-13c00f4040c1	Stephen Dias Barreto	professor	\N	\N	Manhã	2026-12-15	2026-12-29	2026-12-15	d726bb47-d58c-4720-b2a3-44fd5e8d156a	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 10:41:21.1869+00
bb36daef-509f-450b-81cb-1d157d473019	0c885353-2b0d-426d-b91c-134939cad807	1bf17846-4c05-4e16-b89c-13c00f4040c1	Sthepen Dias Barreto	professor	\N	\N	Manhã	2026-12-15	2026-12-29	2026-12-15	d726bb47-d58c-4720-b2a3-44fd5e8d156a	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 11:15:20.756382+00
4ae03758-3ad4-48d8-ac9d-58b3c8ea76e1	f92b4d3b-219e-4345-a43b-6237a35909c9	1bf17846-4c05-4e16-b89c-13c00f4040c1	Thalia	aluno	5º ano	Agatha Christie Simirames de Souza	Integral	2026-12-15	2026-12-29	2026-12-15	d726bb47-d58c-4720-b2a3-44fd5e8d156a	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 11:36:48.859416+00
\.


--
-- Data for Name: emprestimos_externos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.emprestimos_externos (id, escola_id, item, quantidade, qtd_devolvida, quem_levou, setor, retirado_em, prevista_em, foto_path, registrado_por, criado_em, encerrado_em) FROM stdin;
c3c82d0a-a4e3-41f4-92f4-6ae4a3a4b8bc	781f2bb4-2592-497e-bd1e-5036b64eb93d	Pratos de vidro	30	25	Joana Alves	Secretaria de Cultura	2026-12-04	2026-12-11	781f2bb4-2592-497e-bd1e-5036b64eb93d/exemplo-1.jpg	\N	2026-12-13 21:39:51.091023+00	\N
0dac2054-5fd9-4d92-9074-b92af7419929	781f2bb4-2592-497e-bd1e-5036b64eb93d	Cama elástica	1	0	Marcos Pereira	Secretaria de Esportes	2026-12-12	2026-12-19	781f2bb4-2592-497e-bd1e-5036b64eb93d/exemplo-2.jpg	\N	2026-12-13 21:39:51.091023+00	\N
33cee654-3deb-4c10-bf13-eba8a767e08b	781f2bb4-2592-497e-bd1e-5036b64eb93d	Caixa de som grande	1	1	Rita Mendes	Secretaria de Saúde	2026-12-05	2026-12-08	781f2bb4-2592-497e-bd1e-5036b64eb93d/exemplo-3.jpg	\N	2026-12-13 21:39:51.091023+00	2026-12-07
0c378993-16d1-4461-ae49-188ba4f86119	781f2bb4-2592-497e-bd1e-5036b64eb93d	Cama Elastica	1	0	Renan	Secretaria de Cultura	2026-12-15	2026-12-22	781f2bb4-2592-497e-bd1e-5036b64eb93d/9c92a061-51e7-4e14-af06-c0dcb85ff6f5.jpg	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-15 11:47:09.876818+00	\N
\.


--
-- Data for Name: emprestimos_externos_devolucoes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.emprestimos_externos_devolucoes (id, emprestimo_id, escola_id, quantidade, foto_path, devolvido_em, devolvido_por, criado_em) FROM stdin;
\.


--
-- Data for Name: equipamentos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.equipamentos (id, escola_id, nome, quantidade, ativo, criado_em) FROM stdin;
421ed58e-5310-47a9-8461-4d83e439f01f	781f2bb4-2592-497e-bd1e-5036b64eb93d	Projetor	1	t	2026-12-13 21:39:51.091023+00
9fccc69e-c15d-4afd-9ecc-37846f6daf4e	781f2bb4-2592-497e-bd1e-5036b64eb93d	Caixa de som	2	t	2026-12-13 21:39:51.091023+00
d2f4cd5c-9c9f-4eff-8104-cc9bc31e0297	781f2bb4-2592-497e-bd1e-5036b64eb93d	Notebook	3	t	2026-12-13 21:39:51.091023+00
f8cdd27a-035c-4911-b5f4-3479b25eb85f	781f2bb4-2592-497e-bd1e-5036b64eb93d	Televisão	1	t	2026-12-13 21:39:51.091023+00
5df34742-0f18-405b-b954-a1efb02f2ee9	1bf17846-4c05-4e16-b89c-13c00f4040c1	Tv	1	t	2026-12-13 21:42:13.217186+00
8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f	1bf17846-4c05-4e16-b89c-13c00f4040c1	Projetor	1	t	2026-12-13 21:42:24.102614+00
41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	1bf17846-4c05-4e16-b89c-13c00f4040c1	Notebook Dell	1	t	2026-12-13 21:42:42.129112+00
\.


--
-- Data for Name: escolas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.escolas (id, nome, localidade, ativa, criado_em, logo_path, tipo) FROM stdin;
1bf17846-4c05-4e16-b89c-13c00f4040c1	Escola Municipal Epaminondas Alves da Rocha	Curral de Dentro	t	2026-12-11 00:32:03.512754+00	\N	escola
21bf6222-635d-4b6d-9fdf-0d196af12976	Pequeno príncipe	Curral de Dentro	t	2026-12-13 11:20:56.855569+00	\N	escola
781f2bb4-2592-497e-bd1e-5036b64eb93d	[TESTE] Escola de Teste	Curral de Dentro	t	2026-12-13 21:39:51.091023+00	\N	escola
b849f236-19ef-460e-92b7-3f2e07472d07	SME - Secretaria Municipal de Educação	Curral de Dentro	t	2026-12-19 21:40:11.260873+00	\N	sme
\.


--
-- Data for Name: funcionario_contatos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.funcionario_contatos (funcionario_id, escola_id, telefone, atualizado_em) FROM stdin;
5a62c478-6d90-4b18-ac00-66bf44967127	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900001	2026-12-13 21:39:51.091023+00
b94cb0bb-3b83-49e9-8ac0-ba449338b1f6	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900002	2026-12-13 21:39:51.091023+00
01851d77-37b3-446a-9620-823c29995e67	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900003	2026-12-13 21:39:51.091023+00
572c672c-bacb-4422-844d-a2f4f6e63126	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900004	2026-12-13 21:39:51.091023+00
7509e805-ecdc-4766-9888-5fadb440cf37	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900005	2026-12-13 21:39:51.091023+00
f629ac5c-78cc-4f92-b999-6f705c687731	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900006	2026-12-13 21:39:51.091023+00
7172ee33-1502-43d3-8199-df5964dd3f95	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900007	2026-12-13 21:39:51.091023+00
c0d17299-c230-45fc-aed5-8a9b3743d6e4	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900008	2026-12-13 21:39:51.091023+00
f13f5c8a-e376-4fb7-958c-b72d9b7c5620	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900009	2026-12-13 21:39:51.091023+00
ac828fc2-2b28-4b51-b241-4fb21f9edaa7	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900010	2026-12-13 21:39:51.091023+00
2700fd88-9c13-4438-90a9-041de975438a	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900011	2026-12-13 21:39:51.091023+00
7e8f5f69-1464-43c4-8db2-7e493e164f23	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900012	2026-12-13 21:39:51.091023+00
e54d42a8-aec3-461e-83b9-97f8f344e8ee	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900013	2026-12-13 21:39:51.091023+00
c07c8d05-d469-4f9c-b5cc-272310bbc79d	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900014	2026-12-13 21:39:51.091023+00
154861b8-105e-442a-939e-2b89061ea13e	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900015	2026-12-13 21:39:51.091023+00
7479d50d-36c5-4b1b-bf4e-1e6f88526d15	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900016	2026-12-13 21:39:51.091023+00
02a87db0-96f7-487b-9c06-1f69806f02fa	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900017	2026-12-13 21:39:51.091023+00
0643b663-308e-41e7-98a0-0d1113ab4890	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900018	2026-12-13 21:39:51.091023+00
14fc27e1-6079-4667-8258-0b2668e1820f	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900019	2026-12-13 21:39:51.091023+00
624dfd89-8de9-4b01-82cb-40ad545240ba	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900020	2026-12-13 21:39:51.091023+00
58b22444-4f2d-49d3-bc36-d41567bc51b4	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900021	2026-12-13 21:39:51.091023+00
0cda75dc-a82f-4de6-acfd-3fd32d52f7f5	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900022	2026-12-13 21:39:51.091023+00
a8e3bd15-237f-4a87-a3d2-c96b8be5b0a5	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900023	2026-12-13 21:39:51.091023+00
a0e8db55-f375-4a79-b209-6f1fcae6f5da	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900024	2026-12-13 21:39:51.091023+00
0f4ca5b2-3437-4929-8685-517eacdb1488	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900025	2026-12-13 21:39:51.091023+00
380f95a3-afe3-47e9-a970-d2e705510a97	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900026	2026-12-13 21:39:51.091023+00
32335c53-3056-42d0-b5a9-db34f60fe80f	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900027	2026-12-13 21:39:51.091023+00
a237ac96-aa19-417f-bd05-c7a6799d2045	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900028	2026-12-13 21:39:51.091023+00
e6dee1d9-00b9-4cad-a2f9-f28654f0c7d4	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900029	2026-12-13 21:39:51.091023+00
0f61bc0d-fc41-49e3-8e63-2743beb41bc8	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900030	2026-12-13 21:39:51.091023+00
e4ec3b20-8a07-4a31-b559-10293e7b1e76	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900031	2026-12-13 21:39:51.091023+00
ea08e4eb-c438-4c76-9e0e-71d0c0d30b3c	781f2bb4-2592-497e-bd1e-5036b64eb93d	38999900032	2026-12-13 21:39:51.091023+00
8b36e887-51af-4ed4-99f8-c985a3cc314d	1bf17846-4c05-4e16-b89c-13c00f4040c1	38999259308	2026-12-14 01:48:55.038797+00
\.


--
-- Data for Name: funcionarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.funcionarios (id, escola_id, nome, funcao, ativo, criado_em) FROM stdin;
86cd3153-25c9-4f88-afe3-69e5328cdb9a	1bf17846-4c05-4e16-b89c-13c00f4040c1	Kyarah Figueira Abreu	Supervisora	t	2026-12-14 01:16:50.82168+00
dabfe973-06bd-43dc-8da4-416071d52c31	1bf17846-4c05-4e16-b89c-13c00f4040c1	Núbia Caroline Simões	Professora	t	2026-12-14 01:16:50.82168+00
d67c466d-86a4-4cde-9208-0d947ad53edd	1bf17846-4c05-4e16-b89c-13c00f4040c1	Leydy Laylla Brandão	Servente Escolar	t	2026-12-14 01:16:50.82168+00
fb54bfbe-cf33-4a7e-9c65-259aec07e22d	1bf17846-4c05-4e16-b89c-13c00f4040c1	Vailson Gomes dos Santos	Professor de Educação Física	t	2026-12-14 01:16:50.82168+00
d8eb36ac-fba2-433a-a536-d1d762ee5a56	1bf17846-4c05-4e16-b89c-13c00f4040c1	Thalita Franco da Silva	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
8b36e887-51af-4ed4-99f8-c985a3cc314d	1bf17846-4c05-4e16-b89c-13c00f4040c1	Stephen Dias Barreto	Diretor	t	2026-12-14 01:16:50.82168+00
50f2b6de-39f8-4fe4-bc4e-29fc67571801	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maria da Conceição de Jesus Souza	Professora	t	2026-12-14 01:16:50.82168+00
dc5ac739-e875-4963-be8b-01536495f200	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maura Pereira da Silva	Professora	t	2026-12-14 01:16:50.82168+00
43d73e4c-808a-42b4-9abf-affbc73e7520	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maria Pereira Costa	Professora	t	2026-12-14 01:16:50.82168+00
a613510f-eed8-428c-84b7-7c368fed32ac	1bf17846-4c05-4e16-b89c-13c00f4040c1	Herica Pereira Santos	Professora	t	2026-12-14 01:16:50.82168+00
2fb054c9-0b85-4c78-bf91-53a931299f13	1bf17846-4c05-4e16-b89c-13c00f4040c1	Vilma Gomes da Costa	Professora	t	2026-12-14 01:16:50.82168+00
a1fe97bb-4ff6-476a-820b-24e2562ef183	1bf17846-4c05-4e16-b89c-13c00f4040c1	Mirian Matias Rosa	Professora	t	2026-12-14 01:16:50.82168+00
3f1f9b34-e0f3-469b-bc10-5cf5ee470809	1bf17846-4c05-4e16-b89c-13c00f4040c1	Margareth de Souza Almeida	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
f5fabce9-dd8c-48a8-a1d2-a59ae6817f79	1bf17846-4c05-4e16-b89c-13c00f4040c1	Dulcynéia Alves de Oliveira	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
dbbcb962-e2bc-4db6-9ad5-aff088d91d25	1bf17846-4c05-4e16-b89c-13c00f4040c1	Jussania Moreira Almeida	Servente Escolar	t	2026-12-14 01:16:50.82168+00
088d632a-3d7b-49c1-9a04-1dd700c08e01	1bf17846-4c05-4e16-b89c-13c00f4040c1	Zenesina Rodrigues Rosa	Monitora Escolar	t	2026-12-14 01:16:50.82168+00
fc1f2d2b-d0e1-4e0d-838b-8d548a999450	1bf17846-4c05-4e16-b89c-13c00f4040c1	Rosa Maria de Jesus	Professora	t	2026-12-14 01:16:50.82168+00
f2049047-81d3-417e-8655-980a834087f6	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maria Letícia Caçula da Silva	Professora	t	2026-12-14 01:16:50.82168+00
cb1f5858-68aa-41d2-b07a-bfdb1111556a	1bf17846-4c05-4e16-b89c-13c00f4040c1	Genisvaldo Costa Ferreira	Auxiliar de Serviços Gerais	t	2026-12-14 01:16:50.82168+00
7ea73bd6-68e8-4571-8253-dacd94ac2211	1bf17846-4c05-4e16-b89c-13c00f4040c1	Erlice Alves Ferreira	Professora	t	2026-12-14 01:16:50.82168+00
a34f7d4b-4352-4cd6-bca0-bb9477d3fe1e	1bf17846-4c05-4e16-b89c-13c00f4040c1	Sirlene Aparecida Ferreira Lima	Professora	t	2026-12-14 01:16:50.82168+00
e57db1ca-4309-49ba-86f2-ac773949ea72	1bf17846-4c05-4e16-b89c-13c00f4040c1	Rosilene Soares Rodrigues Moreira	Auxiliar de Secretaria / Professora	t	2026-12-14 01:16:50.82168+00
e540bd84-b264-4512-a7e6-1d20068d1fbf	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maria Júlia Santana de Souza Campos	Servente Escolar	t	2026-12-14 01:16:50.82168+00
0dabdc1e-3ae4-4815-a226-a07d2592d461	1bf17846-4c05-4e16-b89c-13c00f4040c1	Fernanda Gomes Silva	Monitora Escolar	t	2026-12-14 01:16:50.82168+00
08842af8-113c-4560-9378-db768e6e72e4	1bf17846-4c05-4e16-b89c-13c00f4040c1	Deborah Gomes Teixeira Rocha	Professora	t	2026-12-14 01:16:50.82168+00
68dcc4f2-b86b-4dad-9838-afeefdb8f0d0	1bf17846-4c05-4e16-b89c-13c00f4040c1	Cláudia Cristina de Sousa Melo	Professora	t	2026-12-14 01:16:50.82168+00
11a4d9cb-aa57-4839-915e-26bbc0cfeaca	1bf17846-4c05-4e16-b89c-13c00f4040c1	Karla Teixeira Cardoso	Professora	t	2026-12-14 01:16:50.82168+00
530fed2d-a2f3-402f-afe8-29af1a805d58	1bf17846-4c05-4e16-b89c-13c00f4040c1	Zilda da Cruz Santos	Professora	t	2026-12-14 01:16:50.82168+00
46eacf97-7635-4b59-948a-152843e41f76	1bf17846-4c05-4e16-b89c-13c00f4040c1	Ewa Vanessa Martins Santos	Servente Escolar	t	2026-12-14 01:16:50.82168+00
fe82d1bb-87ad-4b2c-b9e2-2678a457b689	1bf17846-4c05-4e16-b89c-13c00f4040c1	Evani Cardoso da Cruz	Supervisora	t	2026-12-14 01:16:50.82168+00
e04dc497-c58b-4c5e-9348-fe299f8985a1	1bf17846-4c05-4e16-b89c-13c00f4040c1	Janay Fernando de Souza	Vice-diretora	t	2026-12-14 01:16:50.82168+00
aebd2874-bef7-426a-ac36-a2e30cfec259	1bf17846-4c05-4e16-b89c-13c00f4040c1	Gizélia Pereira Silva	Professora	t	2026-12-14 01:16:50.82168+00
b0242245-d8b8-4d34-90cd-ac94de72ee6b	1bf17846-4c05-4e16-b89c-13c00f4040c1	Fabianna Ferreira de Almeida	Professora	t	2026-12-14 01:16:50.82168+00
f0ba7592-c7af-4fed-bc1b-7b34dc06ad04	1bf17846-4c05-4e16-b89c-13c00f4040c1	Amanda Ferreira Santos	Professora	t	2026-12-14 01:16:50.82168+00
2d91506c-466a-432e-8301-8cca15e77346	1bf17846-4c05-4e16-b89c-13c00f4040c1	Ana Claudia dos Santos Ribeiro	Supervisora	t	2026-12-14 01:16:50.82168+00
2dcb8e96-11b2-4373-a40f-b5bc7c83e4a2	1bf17846-4c05-4e16-b89c-13c00f4040c1	Iraneide Alves Moreira	Servente Escolar	t	2026-12-14 01:16:50.82168+00
5973ec2d-3884-4513-990d-707788c66dd9	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maria Helena de Jesus Pereira	Servente Escolar	t	2026-12-14 01:16:50.82168+00
0e05d54b-11cf-413b-b947-7f85cfbf9e74	1bf17846-4c05-4e16-b89c-13c00f4040c1	Lucinéia Inacia de Araújo	Servente Escolar	t	2026-12-14 01:16:50.82168+00
58c87fc4-2b31-4cb8-9c04-089f7af5bde9	1bf17846-4c05-4e16-b89c-13c00f4040c1	Joelma Assis de Souza	Vice-diretora	t	2026-12-14 01:16:50.82168+00
cd41d21f-bb8a-4d2f-bf73-cb14bb6fb2b7	1bf17846-4c05-4e16-b89c-13c00f4040c1	Giane Costa Lima Sena	Professora	t	2026-12-14 01:16:50.82168+00
9e986d8b-1e07-4a5a-afe9-98cdc386313d	1bf17846-4c05-4e16-b89c-13c00f4040c1	Anizeth Pereira Lucas	Professora	t	2026-12-14 01:16:50.82168+00
ff41841d-b4a6-42e3-8621-34babda54a3d	1bf17846-4c05-4e16-b89c-13c00f4040c1	Leylliane Lorença de Freitas	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
35fedf8e-3c3a-48cf-acf7-79e042fcc0f4	1bf17846-4c05-4e16-b89c-13c00f4040c1	Cledmar Machado Teixeira	Supervisor	t	2026-12-14 01:16:50.82168+00
e7ddfd98-02a0-4ab6-b55f-41f549b513f4	1bf17846-4c05-4e16-b89c-13c00f4040c1	Sandra Maria da Cruz	Servente Escolar	t	2026-12-14 01:16:50.82168+00
f152933f-0b7c-4b08-85d7-5fe84063625c	1bf17846-4c05-4e16-b89c-13c00f4040c1	Edilane Gomes Martins	Professora	t	2026-12-14 01:16:50.82168+00
8ce71332-8002-4881-b6a7-4d856c8fc933	1bf17846-4c05-4e16-b89c-13c00f4040c1	Irene Gonçalves Pereira	Servente Escolar	t	2026-12-14 01:16:50.82168+00
7df17080-7bf2-4b52-9c84-79e6a50d77c8	1bf17846-4c05-4e16-b89c-13c00f4040c1	Daianny Alves Silva	Professora	t	2026-12-14 01:16:50.82168+00
e854c7fb-d121-4609-9406-a68b57c5d015	1bf17846-4c05-4e16-b89c-13c00f4040c1	Deborah Ilza da Rocha	Professora	t	2026-12-14 01:16:50.82168+00
6dccbf91-0e1b-4c60-ad4e-2201bf6f604b	1bf17846-4c05-4e16-b89c-13c00f4040c1	Hosana Martins Meireles Alves	Professora	t	2026-12-14 01:16:50.82168+00
4ec0eefa-5631-4acb-a860-c3d912e8a49b	1bf17846-4c05-4e16-b89c-13c00f4040c1	Milene dos Santos	Servente Escolar	t	2026-12-14 01:16:50.82168+00
087e3cd2-6585-4017-a157-c0e928dd3ba0	1bf17846-4c05-4e16-b89c-13c00f4040c1	Harielle Franco da Silva	Auxiliar de Biblioteca	t	2026-12-14 01:16:50.82168+00
b4ab1d0c-6771-40c9-8fab-1abf89022f2a	1bf17846-4c05-4e16-b89c-13c00f4040c1	Josiane Pereira da Silva	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
ef1f82ae-0280-4a56-a202-0dd8d17754d2	1bf17846-4c05-4e16-b89c-13c00f4040c1	Aline Ferreira dos Santos	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
95052799-fdc9-4417-919b-f83b7427ba7d	1bf17846-4c05-4e16-b89c-13c00f4040c1	Jeane da Silva Borges	Servente Escolar	t	2026-12-14 01:16:50.82168+00
0983b14c-6913-4ff1-80b0-fb4e17b6f43e	1bf17846-4c05-4e16-b89c-13c00f4040c1	Renato Oliveira Silva	Professor de Educação Física	t	2026-12-14 01:16:50.82168+00
4e0244fa-0643-47f7-a1f9-f9cb19fe54da	1bf17846-4c05-4e16-b89c-13c00f4040c1	Joana Nívia Maria dos Santos	Monitor Escolar	t	2026-12-14 01:16:50.82168+00
5cff4b53-4d0b-44a0-bad1-dd1cd8475464	1bf17846-4c05-4e16-b89c-13c00f4040c1	Jâny Gomes Amaral	Professora	t	2026-12-14 01:16:50.82168+00
2f43a5c5-c7e1-46ee-9e00-8db70272e6db	1bf17846-4c05-4e16-b89c-13c00f4040c1	Sandra Izabel Dias	Professora	t	2026-12-14 01:16:50.82168+00
18e17243-e5d8-4982-8f72-58871951d113	1bf17846-4c05-4e16-b89c-13c00f4040c1	Cléia Rosa de Araújo	Servente Escolar	t	2026-12-14 01:16:50.82168+00
b0eadb70-d93d-44b4-bdb6-34da56b97da7	1bf17846-4c05-4e16-b89c-13c00f4040c1	Jucilda Rodrigues da Cruz Oliveira	Professora	t	2026-12-14 01:16:50.82168+00
b4102aea-2bd9-4320-b10c-102ee8025a94	1bf17846-4c05-4e16-b89c-13c00f4040c1	Danyela Batista de Almeida Silva	Supervisora	t	2026-12-14 01:16:50.82168+00
5692d5e0-2894-4b9c-bdbc-542da6b0ebbf	1bf17846-4c05-4e16-b89c-13c00f4040c1	Agatha Christie Simirames de Souza	Professora	t	2026-12-14 01:16:50.82168+00
d2a1f208-b304-4e76-8abf-4672a0e92d87	1bf17846-4c05-4e16-b89c-13c00f4040c1	Munique Mendes Ferreira	Professora de Educação Física	t	2026-12-14 01:16:50.82168+00
71560888-9623-481f-a57f-136b80a6566b	1bf17846-4c05-4e16-b89c-13c00f4040c1	Dayany Xavier Silva	Professora	t	2026-12-14 01:16:50.82168+00
9d2a7c31-1a6c-47ab-88b7-7deabb558bed	1bf17846-4c05-4e16-b89c-13c00f4040c1	Maria Aparecida Dias de Oliveira	Supervisora	t	2026-12-14 01:16:50.82168+00
3947c8f0-a7d3-4e66-8535-ee798360b195	1bf17846-4c05-4e16-b89c-13c00f4040c1	Adriana Gonçalves da Silva	Auxiliar de Secretaria	t	2026-12-14 01:16:50.82168+00
15727fc4-837f-4d27-8b45-b31348131653	21bf6222-635d-4b6d-9fdf-0d196af12976	PP	direção	t	2026-12-13 11:22:46.311721+00
2aa2be29-d730-46ec-b4b8-e9e0b1e76503	781f2bb4-2592-497e-bd1e-5036b64eb93d	Adriana Gonçalves da Silva	Auxiliar de Secretaria	f	2026-12-13 21:39:51.091023+00
5a62c478-6d90-4b18-ac00-66bf44967127	781f2bb4-2592-497e-bd1e-5036b64eb93d	Agatha Christie Simirames de Souza	Professora	t	2026-12-13 21:39:51.091023+00
d6350ed3-1e1f-42e3-9955-778d7c634a4d	781f2bb4-2592-497e-bd1e-5036b64eb93d	Aline Ferreira dos Santos	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
b94cb0bb-3b83-49e9-8ac0-ba449338b1f6	781f2bb4-2592-497e-bd1e-5036b64eb93d	Amanda Ferreira Santos	Professora	t	2026-12-13 21:39:51.091023+00
bf2033d3-a61d-4134-9638-3ecf5f17fd85	781f2bb4-2592-497e-bd1e-5036b64eb93d	Ana Claudia dos Santos Ribeiro	Supervisora	t	2026-12-13 21:39:51.091023+00
01851d77-37b3-446a-9620-823c29995e67	781f2bb4-2592-497e-bd1e-5036b64eb93d	Anizeth Pereira Lucas	Professora	t	2026-12-13 21:39:51.091023+00
572c672c-bacb-4422-844d-a2f4f6e63126	781f2bb4-2592-497e-bd1e-5036b64eb93d	Cláudia Cristina de Sousa Melo	Professora	t	2026-12-13 21:39:51.091023+00
df779893-2f35-435a-9b39-b725e746142a	781f2bb4-2592-497e-bd1e-5036b64eb93d	Cledmar Machado Teixeira	Supervisora	t	2026-12-13 21:39:51.091023+00
7509e805-ecdc-4766-9888-5fadb440cf37	781f2bb4-2592-497e-bd1e-5036b64eb93d	Daianny Alves Silva	Professora	t	2026-12-13 21:39:51.091023+00
57b05b81-98d7-4b7b-a13f-4345b3daa327	781f2bb4-2592-497e-bd1e-5036b64eb93d	Danyela Batista de Almeida Silva	Supervisora	t	2026-12-13 21:39:51.091023+00
f629ac5c-78cc-4f92-b999-6f705c687731	781f2bb4-2592-497e-bd1e-5036b64eb93d	Dayany Xavier Silva	Professora	t	2026-12-13 21:39:51.091023+00
7172ee33-1502-43d3-8199-df5964dd3f95	781f2bb4-2592-497e-bd1e-5036b64eb93d	Deborah Gomes Teixeira Rocha	Professora	t	2026-12-13 21:39:51.091023+00
c0d17299-c230-45fc-aed5-8a9b3743d6e4	781f2bb4-2592-497e-bd1e-5036b64eb93d	Deborah Ilza da Rocha	Professora	t	2026-12-13 21:39:51.091023+00
007c5143-a53a-4f6c-aaad-91e5d40fec10	781f2bb4-2592-497e-bd1e-5036b64eb93d	Dulcynéia Alves de Oliveira	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
f13f5c8a-e376-4fb7-958c-b72d9b7c5620	781f2bb4-2592-497e-bd1e-5036b64eb93d	Edilane Gomes Martins	Professora	t	2026-12-13 21:39:51.091023+00
ac828fc2-2b28-4b51-b241-4fb21f9edaa7	781f2bb4-2592-497e-bd1e-5036b64eb93d	Erlice Alves Ferreira	Professora	t	2026-12-13 21:39:51.091023+00
ea51c051-4990-43d9-92e9-d60599b2d49b	781f2bb4-2592-497e-bd1e-5036b64eb93d	Evani Cardoso da Cruz	Supervisora	t	2026-12-13 21:39:51.091023+00
13e65b5d-755a-4884-95b3-e3835dbd45ed	781f2bb4-2592-497e-bd1e-5036b64eb93d	Ewa Vanessa Martins Santos	Servente Escolar	t	2026-12-13 21:39:51.091023+00
2700fd88-9c13-4438-90a9-041de975438a	781f2bb4-2592-497e-bd1e-5036b64eb93d	Fabianna Ferreira de Almeida	Professora	t	2026-12-13 21:39:51.091023+00
de5122de-4ccc-412d-b85c-6592a99ce415	781f2bb4-2592-497e-bd1e-5036b64eb93d	Fernanda Gomes Silva	Monitora	t	2026-12-13 21:39:51.091023+00
5cb62f56-3f85-45a1-bfc8-9718fbc384be	781f2bb4-2592-497e-bd1e-5036b64eb93d	Genisvaldo Costa Ferreira	Auxiliar de Serviços Gerais	t	2026-12-13 21:39:51.091023+00
7e8f5f69-1464-43c4-8db2-7e493e164f23	781f2bb4-2592-497e-bd1e-5036b64eb93d	Giane Costa Lima Sena	Professora	t	2026-12-13 21:39:51.091023+00
e54d42a8-aec3-461e-83b9-97f8f344e8ee	781f2bb4-2592-497e-bd1e-5036b64eb93d	Gizélia Pereira Silva	Professora	t	2026-12-13 21:39:51.091023+00
0e7f4b13-be99-4e4f-bfc6-e27130fd92b3	781f2bb4-2592-497e-bd1e-5036b64eb93d	Harielle Franco da Silva	Auxiliar de Biblioteca	t	2026-12-13 21:39:51.091023+00
c07c8d05-d469-4f9c-b5cc-272310bbc79d	781f2bb4-2592-497e-bd1e-5036b64eb93d	Herica Pereira Santos	Professora	t	2026-12-13 21:39:51.091023+00
154861b8-105e-442a-939e-2b89061ea13e	781f2bb4-2592-497e-bd1e-5036b64eb93d	Hosana Martins Meireles Alves	Professora	t	2026-12-13 21:39:51.091023+00
86ec577c-ffa8-423c-ba4c-d386aa836064	781f2bb4-2592-497e-bd1e-5036b64eb93d	Iraneide Alves Moreira	Servente Escolar	t	2026-12-13 21:39:51.091023+00
1861b286-89d7-40cc-bf9a-315a8f208013	781f2bb4-2592-497e-bd1e-5036b64eb93d	Irene Gonçalves Pereira	Servente Escolar	t	2026-12-13 21:39:51.091023+00
6812e5f8-b693-4529-b2f0-4cf17956060c	781f2bb4-2592-497e-bd1e-5036b64eb93d	Janay Fernando de Souza	Vice-Diretora	t	2026-12-13 21:39:51.091023+00
7479d50d-36c5-4b1b-bf4e-1e6f88526d15	781f2bb4-2592-497e-bd1e-5036b64eb93d	Jâny Gomes Amaral	Professora	t	2026-12-13 21:39:51.091023+00
3f84f538-322c-483c-a1c8-fb6a8fcaa7db	781f2bb4-2592-497e-bd1e-5036b64eb93d	Jeane da Silva Borges	Servente Escolar	t	2026-12-13 21:39:51.091023+00
bf8a2e0e-774a-4e79-af2e-40e49d43b9f5	781f2bb4-2592-497e-bd1e-5036b64eb93d	Joana Nívia Maria dos Santos	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
1aad2426-a849-405e-9658-e70e15b854d3	781f2bb4-2592-497e-bd1e-5036b64eb93d	Joelma Assis de Souza	Vice-Diretora	t	2026-12-13 21:39:51.091023+00
6948e6e4-cb00-4071-a063-fae1962661d7	781f2bb4-2592-497e-bd1e-5036b64eb93d	Josiane Pereira da Silva	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
02a87db0-96f7-487b-9c06-1f69806f02fa	781f2bb4-2592-497e-bd1e-5036b64eb93d	Jucilda Rodrigues da Cruz Oliveira	Professora	t	2026-12-13 21:39:51.091023+00
2c9649e7-6f2b-45fa-8550-ad5546ebc793	781f2bb4-2592-497e-bd1e-5036b64eb93d	Jussania Moreira Almeida	Servente Escolar	t	2026-12-13 21:39:51.091023+00
0643b663-308e-41e7-98a0-0d1113ab4890	781f2bb4-2592-497e-bd1e-5036b64eb93d	Karla Teixeira Cardoso	Professora	t	2026-12-13 21:39:51.091023+00
1d241aeb-dfab-4c67-b63d-33047cc36889	781f2bb4-2592-497e-bd1e-5036b64eb93d	Kyarah Figueira Abreu	Supervisora	t	2026-12-13 21:39:51.091023+00
42ea9321-2717-447d-93ef-963680d28174	781f2bb4-2592-497e-bd1e-5036b64eb93d	Leydy Laylla Brandão	Servente Escolar	t	2026-12-13 21:39:51.091023+00
2c8d4660-b8f6-4099-a460-efb3de21e6ba	781f2bb4-2592-497e-bd1e-5036b64eb93d	Leylliane Lorença de Freitas	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
012487cb-e0a5-4d70-8f8a-a4378688aa86	781f2bb4-2592-497e-bd1e-5036b64eb93d	Lucinéia Inacia de Araújo	Servente Escolar	t	2026-12-13 21:39:51.091023+00
82528054-e5e5-4075-a594-d46000899257	781f2bb4-2592-497e-bd1e-5036b64eb93d	Margareth de Souza Almeida	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
f412f473-29fe-4f21-a46f-d3a49cccb0f4	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Aparecida Dias de Oliveira	Supervisora	t	2026-12-13 21:39:51.091023+00
14fc27e1-6079-4667-8258-0b2668e1820f	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria da Conceição de Jesus Souza	Professora	t	2026-12-13 21:39:51.091023+00
f13a4b1d-eed4-4e57-8f35-cffde7a1d499	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Helena de Jesus Pereira	Servente Escolar	t	2026-12-13 21:39:51.091023+00
03c3b588-fb73-4cab-9643-c03490e618f7	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Júlia Santana de Souza Campos	Servente Escolar	t	2026-12-13 21:39:51.091023+00
624dfd89-8de9-4b01-82cb-40ad545240ba	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Letícia Caçula da Silva	Professora	t	2026-12-13 21:39:51.091023+00
58b22444-4f2d-49d3-bc36-d41567bc51b4	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maria Pereira Costa	Professora	t	2026-12-13 21:39:51.091023+00
0cda75dc-a82f-4de6-acfd-3fd32d52f7f5	781f2bb4-2592-497e-bd1e-5036b64eb93d	Maura Pereira da Silva	Professora	t	2026-12-13 21:39:51.091023+00
0fae035f-bf8b-4f0f-a6e4-25af357326f3	781f2bb4-2592-497e-bd1e-5036b64eb93d	Milene dos Santos	Servente Escolar	t	2026-12-13 21:39:51.091023+00
a8e3bd15-237f-4a87-a3d2-c96b8be5b0a5	781f2bb4-2592-497e-bd1e-5036b64eb93d	Mirian Matias Rosa	Professora	t	2026-12-13 21:39:51.091023+00
a0e8db55-f375-4a79-b209-6f1fcae6f5da	781f2bb4-2592-497e-bd1e-5036b64eb93d	Munique Mendes Ferreira	Professora de Educação Física	t	2026-12-13 21:39:51.091023+00
0f4ca5b2-3437-4929-8685-517eacdb1488	781f2bb4-2592-497e-bd1e-5036b64eb93d	Núbia Caroline Simões	Professora	t	2026-12-13 21:39:51.091023+00
380f95a3-afe3-47e9-a970-d2e705510a97	781f2bb4-2592-497e-bd1e-5036b64eb93d	Renato Oliveira Silva	Professor de Educação Física	t	2026-12-13 21:39:51.091023+00
32335c53-3056-42d0-b5a9-db34f60fe80f	781f2bb4-2592-497e-bd1e-5036b64eb93d	Rosa Maria de Jesus	Professora	t	2026-12-13 21:39:51.091023+00
d545df71-9975-45da-8d9e-c7fbe89810c7	781f2bb4-2592-497e-bd1e-5036b64eb93d	Rosilene Soares Rodrigues Moreira	Auxiliar de Secretaria e Professora	t	2026-12-13 21:39:51.091023+00
a237ac96-aa19-417f-bd05-c7a6799d2045	781f2bb4-2592-497e-bd1e-5036b64eb93d	Sandra Izabel Dias	Professora	t	2026-12-13 21:39:51.091023+00
aed546e5-3b5b-4fdc-879a-75c18a1c196d	781f2bb4-2592-497e-bd1e-5036b64eb93d	Sandra Maria da Cruz	Servente Escolar	t	2026-12-13 21:39:51.091023+00
e6dee1d9-00b9-4cad-a2f9-f28654f0c7d4	781f2bb4-2592-497e-bd1e-5036b64eb93d	Sirlene Aparecida Ferreira Lima	Professora	t	2026-12-13 21:39:51.091023+00
13f13c34-961e-4821-b4a7-58072126e440	781f2bb4-2592-497e-bd1e-5036b64eb93d	Stephen Dias Barreto	Diretor	t	2026-12-13 21:39:51.091023+00
133f3b93-3d4d-4435-8075-f46f93816b73	781f2bb4-2592-497e-bd1e-5036b64eb93d	Thalita Franco da Silva	Monitor Escolar	t	2026-12-13 21:39:51.091023+00
0f61bc0d-fc41-49e3-8e63-2743beb41bc8	781f2bb4-2592-497e-bd1e-5036b64eb93d	Vailson Gomes dos Santos	Professor de Educação Física	t	2026-12-13 21:39:51.091023+00
e4ec3b20-8a07-4a31-b559-10293e7b1e76	781f2bb4-2592-497e-bd1e-5036b64eb93d	Vilma Gomes da Costa	Professora	t	2026-12-13 21:39:51.091023+00
2f23884f-ba01-46aa-a4a7-ac74fb519785	781f2bb4-2592-497e-bd1e-5036b64eb93d	Zenesina Rodrigues Rosa	Monitora	t	2026-12-13 21:39:51.091023+00
ea08e4eb-c438-4c76-9e0e-71d0c0d30b3c	781f2bb4-2592-497e-bd1e-5036b64eb93d	Zilda da Cruz Santos	Professora	t	2026-12-13 21:39:51.091023+00
59744f1f-d328-4bc0-8c9b-ee01a2915dca	781f2bb4-2592-497e-bd1e-5036b64eb93d	Luthyeny	Auxiliar de Secretaria	t	2026-12-13 21:39:51.091023+00
dda189da-2e4b-4251-b6f9-9eb3ad4c6149	1bf17846-4c05-4e16-b89c-13c00f4040c1	Vinicius	Monitor Escolar	t	2026-12-14 01:44:49.277837+00
b431806f-c481-4c5c-a023-75015cbb0b05	1bf17846-4c05-4e16-b89c-13c00f4040c1	Walêssia	Professora	t	2026-12-14 01:44:49.277837+00
49c3fbd6-ac65-4c27-af65-5408c7bebe19	1bf17846-4c05-4e16-b89c-13c00f4040c1	Luana	Monitora Escolar	t	2026-12-14 01:44:49.277837+00
29bd0dcc-b312-4377-b775-f443b5ce1094	b849f236-19ef-460e-92b7-3f2e07472d07	Verinha	Servidor da SME	t	2026-12-20 01:45:14.70474+00
\.


--
-- Data for Name: inventario_itens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventario_itens (id, inventario_id, sala_id, item_id, qtd_sistema, qtd_contada, diferenca, justificativa) FROM stdin;
d438fed1-9759-4a64-b45b-01f6b41e8a2e	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c148b80f-0243-41cb-b855-a62d243493a9	21.000	\N	\N	\N
49b1c551-c9b2-427f-a17a-6c0156b34219	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	acd02483-51ff-4330-80e2-96928a8eb04b	3.000	\N	\N	\N
b4af75d4-7e94-493a-a440-fc985e08d1f4	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	dd29e843-6ee3-475f-b717-29dd3c767b89	12.500	\N	\N	\N
218092aa-898e-4d4c-b74a-f3dd8516a2a8	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	50b431c8-84fc-40fd-9e1e-8fa9fdf6676e	2.000	\N	\N	\N
3c5a3552-2c3d-41e7-a6f1-3f0341894f1e	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	da12967c-8373-4872-aa08-d25ce4716df5	45.000	\N	\N	\N
912de939-db8f-4891-9445-2f330117d9a1	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	32.000	\N	\N	\N
2d4c4ac8-f11a-44af-92dc-16e6443b5e4c	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	e21e7712-f473-4a97-978d-007aba9a58a5	18.000	\N	\N	\N
77d0a134-54da-4ce0-ad87-752041ffb3af	4d71dfcd-a69f-4782-aaf8-2873b329af1f	43588339-e032-4bbf-936a-d140c4b34410	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	14.000	\N	\N	\N
5d87ad2f-38e9-422e-8e17-edb6a278b31d	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	a0109c35-1ceb-4bad-abc7-674bd94189ad	5.000	\N	\N	\N
24049409-f428-43e0-997e-9dc4fbd0f4d2	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cc47e8ba-3f5d-4403-87f4-aadacabac70f	8.000	\N	\N	\N
a5020a01-ab88-42d3-8504-42b162c1fdff	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	819bd3bc-5aa1-4303-823a-c7216879be95	11.000	\N	\N	\N
9f485d61-8783-45ca-b896-08a8f6a51c71	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	4.000	\N	\N	\N
59629db4-fcfc-4e05-a228-2aa7ea73ce8e	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	1b9c928b-dddf-42ba-9882-36af925739b8	18.000	\N	\N	\N
3abe9798-ed35-40c6-a506-8a83cd7dd532	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	27726837-f8fe-444f-84a1-c0a570f12e80	5.000	\N	\N	\N
6db750a6-c24d-445e-81c7-f4ea2cdee043	4d71dfcd-a69f-4782-aaf8-2873b329af1f	43588339-e032-4bbf-936a-d140c4b34410	487921fe-f31e-4146-9605-d80a1911d03f	7.000	\N	\N	\N
25f94318-aa61-4a1f-8c8b-73694d717d74	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	2fe3f1f1-ee19-40c0-899d-dd9396a945bd	12.000	\N	\N	\N
4ccb7601-ba6a-4501-b556-70dd16d82f10	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	6a579354-ca0c-448a-acad-234d1b2f64a3	7.000	\N	\N	\N
f804a428-3871-4b8b-b62a-cb43be698149	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cc73eb4b-3d97-4173-b5bb-d72c93f062aa	12.000	\N	\N	\N
46c2daa7-c211-4cfb-b83a-2fed474d9b10	4d71dfcd-a69f-4782-aaf8-2873b329af1f	43588339-e032-4bbf-936a-d140c4b34410	442726d7-8c5b-46b5-b83f-c5688659ea92	30.000	\N	\N	\N
464acd97-2fac-4b83-8864-66e8958e60f0	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	9455d5b2-e354-497a-bbc2-bd73e73d5728	260.000	\N	\N	\N
1e06aaa6-d501-416e-8d22-4eedf56e03ce	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	76019acd-c384-4fef-8e87-9fa514e1bf99	9.000	\N	\N	\N
3778fe6c-03c3-4eca-a74e-c7dd3db2caa3	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	4a308bb2-2d3c-474e-8da8-baf08344290b	4.000	\N	\N	\N
da896f0f-3d42-4d2a-a98f-32d6a2658e38	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	8359dfe0-5817-4a25-86c5-8e74388e74d1	3.000	\N	\N	\N
c1dff625-be4a-4b6e-aa85-f26c04550c30	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	60f99516-d767-4599-a785-ee79df23c20e	7.000	\N	\N	\N
a39f67f6-d161-4614-b008-7e0530e618fa	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	67219268-5716-447d-a02f-eab88788a76b	120.000	\N	\N	\N
1207363d-608f-4f79-8d9b-671d8375cfb9	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	18.000	\N	\N	\N
8ccfd6fc-5bcc-4dcb-9ef1-2233de15ce81	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	0.000	\N	\N	\N
71f1a95c-93a2-4218-bfa2-a4b6080d4dec	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	447c448f-6b36-429b-96dd-8507a45fe70d	40.000	\N	\N	\N
11fa3a60-2e2c-4399-8c45-32b5a3bfc6a6	4d71dfcd-a69f-4782-aaf8-2873b329af1f	43588339-e032-4bbf-936a-d140c4b34410	9b27e840-ae27-48d5-a439-f83e857380bb	25.000	\N	\N	\N
2a4ccd4a-2ab1-41f3-b49f-9c4d9922108e	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	85879c4e-515a-4edd-adda-a5bf3b76713d	10.000	\N	\N	\N
67638c1c-44ed-4224-a97b-d3a483595b12	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	84c56cfb-733e-43e2-a44b-f4d28b833d30	25.000	\N	\N	\N
b92d2820-0abf-49e5-ad6e-616d6467df19	4d71dfcd-a69f-4782-aaf8-2873b329af1f	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	aa51bfc9-eba3-4234-9b48-6fb67a012e7b	9.000	\N	\N	\N
75889a27-ec9c-4d0a-9b35-6567644677ce	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	459000f1-4113-45c0-8a8a-193d2f2284cd	6.000	\N	\N	\N
97dc9c44-8774-4119-b19d-0b86e83ea1b3	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c73e2d9e-eca7-4b5d-b640-3a12662de68a	8.000	\N	\N	\N
90a6b57e-fb26-48d6-8216-90ce23494eca	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc	6.000	\N	\N	\N
4fffd10d-6ef9-40b4-831f-463cbeff2f8f	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	36aedcf0-2273-42fd-9f61-4e655e791420	8.000	\N	\N	\N
940e33e2-446c-4e55-88d2-70dda7f48e76	4d71dfcd-a69f-4782-aaf8-2873b329af1f	43588339-e032-4bbf-936a-d140c4b34410	92333257-ce61-4175-8c2a-43a31d10e931	11.000	\N	\N	\N
a9d768ac-4c96-4db9-a432-9bf21f7b38f6	4d71dfcd-a69f-4782-aaf8-2873b329af1f	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	65d74200-e71f-469a-85d5-599c9d989325	14.000	\N	\N	\N
6c03a107-df83-49fd-907b-a967c56cf030	a208666d-7177-4531-bb92-1604bdd443ba	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	92659717-d51b-40c4-b654-efdf3f53d821	0.000	10.000	10.000	tem 10
\.


--
-- Data for Name: inventarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventarios (id, escola_id, situacao, primeiro, iniciado_em, iniciado_por, concluido_em, concluido_por) FROM stdin;
4d71dfcd-a69f-4782-aaf8-2873b329af1f	781f2bb4-2592-497e-bd1e-5036b64eb93d	em_andamento	t	2026-12-18 11:29:32.201697+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	\N	\N
28e931c2-8b42-4d5e-8385-e83e47ee248b	1bf17846-4c05-4e16-b89c-13c00f4040c1	concluido	t	2026-12-18 11:59:57.251851+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-18 12:00:04.594087+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
2ac16403-fe3b-4fff-8de1-f17583d099cb	1bf17846-4c05-4e16-b89c-13c00f4040c1	em_andamento	f	2026-12-19 17:14:33.257672+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	\N
a208666d-7177-4531-bb92-1604bdd443ba	b849f236-19ef-460e-92b7-3f2e07472d07	concluido	t	2026-12-20 01:35:48.752077+00	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:14.605214+00	9593651f-56b5-4062-8aa3-61a6152abf33
\.


--
-- Data for Name: itens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.itens (id, nome, unidade, categoria, ativo, criado_em) FROM stdin;
cbf715f0-fda5-4ca5-a33b-ffb658ea437e	[TESTE] Arroz agulhinha 5 kg	pacote	alimentacao	t	2026-12-13 21:39:51.091023+00
36aedcf0-2273-42fd-9f61-4e655e791420	[TESTE] Feijão carioca 1 kg	pacote	alimentacao	t	2026-12-13 21:39:51.091023+00
c148b80f-0243-41cb-b855-a62d243493a9	[TESTE] Óleo de soja 900 ml	frasco	alimentacao	t	2026-12-13 21:39:51.091023+00
447c448f-6b36-429b-96dd-8507a45fe70d	[TESTE] Macarrão espaguete 500 g	pacote	alimentacao	t	2026-12-13 21:39:51.091023+00
2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	[TESTE] Leite integral 1 L	caixa	alimentacao	t	2026-12-13 21:39:51.091023+00
511fab44-b8f0-442c-99d5-4a3c4bddfb5c	[TESTE] Açúcar cristal 1 kg	pacote	alimentacao	t	2026-12-13 21:39:51.091023+00
cc73eb4b-3d97-4173-b5bb-d72c93f062aa	[TESTE] Farinha de mandioca 1 kg	pacote	alimentacao	t	2026-12-13 21:39:51.091023+00
dd29e843-6ee3-475f-b717-29dd3c767b89	[TESTE] Carne bovina moída	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
60f99516-d767-4599-a785-ee79df23c20e	[TESTE] Frango congelado	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
487921fe-f31e-4146-9605-d80a1911d03f	[TESTE] Detergente 500 ml	frasco	limpeza	t	2026-12-13 21:39:51.091023+00
ef1d326f-95a8-4a20-a425-a8a8ea8a4017	[TESTE] Água sanitária 2 L	frasco	limpeza	t	2026-12-13 21:39:51.091023+00
92333257-ce61-4175-8c2a-43a31d10e931	[TESTE] Desinfetante 2 L	frasco	limpeza	t	2026-12-13 21:39:51.091023+00
9b27e840-ae27-48d5-a439-f83e857380bb	[TESTE] Papel higiênico (4 rolos)	pacote	limpeza	t	2026-12-13 21:39:51.091023+00
442726d7-8c5b-46b5-b83f-c5688659ea92	[TESTE] Sabão em barra	unidade	limpeza	t	2026-12-13 21:39:51.091023+00
67219268-5716-447d-a02f-eab88788a76b	[TESTE] Caderno brochura 80 folhas	unidade	pedagogico	t	2026-12-13 21:39:51.091023+00
9455d5b2-e354-497a-bbc2-bd73e73d5728	[TESTE] Lápis preto	unidade	pedagogico	t	2026-12-13 21:39:51.091023+00
1b9c928b-dddf-42ba-9882-36af925739b8	[TESTE] Papel sulfite A4	resma	pedagogico	t	2026-12-13 21:39:51.091023+00
aa51bfc9-eba3-4234-9b48-6fb67a012e7b	[TESTE] Giz branco	caixa	pedagogico	t	2026-12-13 21:39:51.091023+00
8359dfe0-5817-4a25-86c5-8e74388e74d1	[TESTE] Cola branca 90 g	unidade	pedagogico	t	2026-12-13 21:39:51.091023+00
da12967c-8373-4872-aa08-d25ce4716df5	[TESTE] Tinta guache	unidade	pedagogico	t	2026-12-13 21:39:51.091023+00
50b431c8-84fc-40fd-9e1e-8fa9fdf6676e	[TESTE] Cartucho de tinta	unidade	uso_secretaria_escola	t	2026-12-13 21:39:51.091023+00
e21e7712-f473-4a97-978d-007aba9a58a5	[TESTE] Banana prata	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
2fe3f1f1-ee19-40c0-899d-dd9396a945bd	[TESTE] Maçã	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
84c56cfb-733e-43e2-a44b-f4d28b833d30	[TESTE] Laranja	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
76019acd-c384-4fef-8e87-9fa514e1bf99	[TESTE] Mamão formosa	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
e6368d5c-b8db-4940-a797-361492f2e2c6	[TESTE] Melancia	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
459000f1-4113-45c0-8a8a-193d2f2284cd	[TESTE] Abacaxi	unidade	alimentacao	t	2026-12-13 21:39:51.091023+00
6a579354-ca0c-448a-acad-234d1b2f64a3	[TESTE] Tomate	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
c73e2d9e-eca7-4b5d-b640-3a12662de68a	[TESTE] Cebola	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
65d74200-e71f-469a-85d5-599c9d989325	[TESTE] Batata inglesa	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
acd02483-51ff-4330-80e2-96928a8eb04b	[TESTE] Cenoura	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
819bd3bc-5aa1-4303-823a-c7216879be95	[TESTE] Abóbora	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc	[TESTE] Chuchu	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
cc47e8ba-3f5d-4403-87f4-aadacabac70f	[TESTE] Mandioca	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
a0109c35-1ceb-4bad-abc7-674bd94189ad	[TESTE] Repolho	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
c6348adc-2ad7-4e20-8a7a-2845a7b8e211	[TESTE] Alface	maço	alimentacao	t	2026-12-13 21:39:51.091023+00
85879c4e-515a-4edd-adda-a5bf3b76713d	[TESTE] Couve	maço	alimentacao	t	2026-12-13 21:39:51.091023+00
27726837-f8fe-444f-84a1-c0a570f12e80	[TESTE] Cheiro-verde	maço	alimentacao	t	2026-12-13 21:39:51.091023+00
4a308bb2-2d3c-474e-8da8-baf08344290b	[TESTE] Quiabo	kg	alimentacao	t	2026-12-13 21:39:51.091023+00
6fcaa715-0b0e-43ea-8f42-c2a629ea6faf	Bombril	Pc	limpeza	t	2026-12-15 11:00:54.403028+00
92659717-d51b-40c4-b654-efdf3f53d821	Cartucho de Tinta	UN	pedagogico	t	2026-12-20 01:36:43.915407+00
\.


--
-- Data for Name: limites_estoque; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.limites_estoque (id, escola_id, item_id, referencia, percentual_alerta, atualizado_em) FROM stdin;
25a4a607-e310-4763-9e89-dba6bc5b7d75	781f2bb4-2592-497e-bd1e-5036b64eb93d	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	50.000	30.00	2026-12-13 21:39:51.091023+00
fcd6d5ef-5a53-407e-949e-537c8a99761d	781f2bb4-2592-497e-bd1e-5036b64eb93d	36aedcf0-2273-42fd-9f61-4e655e791420	40.000	30.00	2026-12-13 21:39:51.091023+00
2df546fe-8d84-48b4-9363-c0dc26c8efb2	781f2bb4-2592-497e-bd1e-5036b64eb93d	c148b80f-0243-41cb-b855-a62d243493a9	33.300	30.00	2026-12-13 21:39:51.091023+00
7fcff5e0-2f97-4fde-b640-7e09519c624c	781f2bb4-2592-497e-bd1e-5036b64eb93d	447c448f-6b36-429b-96dd-8507a45fe70d	50.000	30.00	2026-12-13 21:39:51.091023+00
00f590c0-dbf3-4f24-8526-155a5a96083d	781f2bb4-2592-497e-bd1e-5036b64eb93d	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	40.000	30.00	2026-12-13 21:39:51.091023+00
a42694b1-f97a-4c90-a5b0-6814683dc757	781f2bb4-2592-497e-bd1e-5036b64eb93d	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	26.700	30.00	2026-12-13 21:39:51.091023+00
666340a7-4657-4598-8866-1c516f98e743	781f2bb4-2592-497e-bd1e-5036b64eb93d	cc73eb4b-3d97-4173-b5bb-d72c93f062aa	16.700	30.00	2026-12-13 21:39:51.091023+00
6ca7245a-5b68-411e-a8b1-bab6d4b85d32	781f2bb4-2592-497e-bd1e-5036b64eb93d	dd29e843-6ee3-475f-b717-29dd3c767b89	20.000	30.00	2026-12-13 21:39:51.091023+00
ecc216dc-a79a-4400-8bbf-403577e6abee	781f2bb4-2592-497e-bd1e-5036b64eb93d	60f99516-d767-4599-a785-ee79df23c20e	20.000	30.00	2026-12-13 21:39:51.091023+00
704f1683-c718-4dfb-bfa6-c38deb422581	781f2bb4-2592-497e-bd1e-5036b64eb93d	487921fe-f31e-4146-9605-d80a1911d03f	26.700	30.00	2026-12-13 21:39:51.091023+00
84c56393-94be-423b-b105-2184abd7d379	781f2bb4-2592-497e-bd1e-5036b64eb93d	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	20.000	30.00	2026-12-13 21:39:51.091023+00
83619148-1796-494f-9320-a3cd441e109b	781f2bb4-2592-497e-bd1e-5036b64eb93d	92333257-ce61-4175-8c2a-43a31d10e931	20.000	30.00	2026-12-13 21:39:51.091023+00
09db4f80-26a6-4b57-8cca-8c99ff44b0e0	781f2bb4-2592-497e-bd1e-5036b64eb93d	9b27e840-ae27-48d5-a439-f83e857380bb	33.300	30.00	2026-12-13 21:39:51.091023+00
828d50de-95ea-43d0-91c8-c4c3d990fba0	781f2bb4-2592-497e-bd1e-5036b64eb93d	442726d7-8c5b-46b5-b83f-c5688659ea92	33.300	30.00	2026-12-13 21:39:51.091023+00
dfec9011-6f60-4426-a279-84ba5b795cef	781f2bb4-2592-497e-bd1e-5036b64eb93d	67219268-5716-447d-a02f-eab88788a76b	133.300	30.00	2026-12-13 21:39:51.091023+00
0b4584dd-f3f5-450f-a6a4-29edbbc2709c	781f2bb4-2592-497e-bd1e-5036b64eb93d	9455d5b2-e354-497a-bbc2-bd73e73d5728	333.300	30.00	2026-12-13 21:39:51.091023+00
9213262b-e27d-4d01-87e3-697439b2b521	781f2bb4-2592-497e-bd1e-5036b64eb93d	1b9c928b-dddf-42ba-9882-36af925739b8	33.300	30.00	2026-12-13 21:39:51.091023+00
92865903-8ef2-48fb-a080-466991b1406c	781f2bb4-2592-497e-bd1e-5036b64eb93d	aa51bfc9-eba3-4234-9b48-6fb67a012e7b	13.300	30.00	2026-12-13 21:39:51.091023+00
9d0974dd-58be-4181-b5ee-7deef1146fcf	781f2bb4-2592-497e-bd1e-5036b64eb93d	8359dfe0-5817-4a25-86c5-8e74388e74d1	66.700	30.00	2026-12-13 21:39:51.091023+00
5fa83a6b-b3b3-4be9-a82c-d59d67812dad	781f2bb4-2592-497e-bd1e-5036b64eb93d	da12967c-8373-4872-aa08-d25ce4716df5	66.700	30.00	2026-12-13 21:39:51.091023+00
90f6ace4-e3c2-4a40-9a65-44caf8c7ddb7	781f2bb4-2592-497e-bd1e-5036b64eb93d	50b431c8-84fc-40fd-9e1e-8fa9fdf6676e	6.700	30.00	2026-12-13 21:39:51.091023+00
b9cc3206-01f4-48d8-926e-bcba8af4751f	781f2bb4-2592-497e-bd1e-5036b64eb93d	e21e7712-f473-4a97-978d-007aba9a58a5	33.300	30.00	2026-12-13 21:39:51.091023+00
cb224371-186d-41b2-b4ce-67cf26b0f709	781f2bb4-2592-497e-bd1e-5036b64eb93d	2fe3f1f1-ee19-40c0-899d-dd9396a945bd	26.700	30.00	2026-12-13 21:39:51.091023+00
9f0d6c3b-350d-49b5-8234-5022e4d3d735	781f2bb4-2592-497e-bd1e-5036b64eb93d	84c56cfb-733e-43e2-a44b-f4d28b833d30	33.300	30.00	2026-12-13 21:39:51.091023+00
3fd9cb06-03ce-4d60-91ba-165b4ce85002	781f2bb4-2592-497e-bd1e-5036b64eb93d	76019acd-c384-4fef-8e87-9fa514e1bf99	20.000	30.00	2026-12-13 21:39:51.091023+00
4543b6bc-f8c7-4a63-a07c-7109f7473974	781f2bb4-2592-497e-bd1e-5036b64eb93d	e6368d5c-b8db-4940-a797-361492f2e2c6	26.700	30.00	2026-12-13 21:39:51.091023+00
c66fea45-4a9e-4213-a8ec-5c12df2a86c6	781f2bb4-2592-497e-bd1e-5036b64eb93d	459000f1-4113-45c0-8a8a-193d2f2284cd	13.300	30.00	2026-12-13 21:39:51.091023+00
c1900e53-299c-4db2-ae3f-9dc75fdec318	781f2bb4-2592-497e-bd1e-5036b64eb93d	6a579354-ca0c-448a-acad-234d1b2f64a3	20.000	30.00	2026-12-13 21:39:51.091023+00
2a73c97f-9d12-48d3-94c5-49ec6b9475df	781f2bb4-2592-497e-bd1e-5036b64eb93d	c73e2d9e-eca7-4b5d-b640-3a12662de68a	16.700	30.00	2026-12-13 21:39:51.091023+00
d5c845bb-31f9-41c8-9bc5-80fc103e528b	781f2bb4-2592-497e-bd1e-5036b64eb93d	65d74200-e71f-469a-85d5-599c9d989325	26.700	30.00	2026-12-13 21:39:51.091023+00
18aebcae-3116-4c3c-98c6-8744c5ee5a08	781f2bb4-2592-497e-bd1e-5036b64eb93d	acd02483-51ff-4330-80e2-96928a8eb04b	16.700	30.00	2026-12-13 21:39:51.091023+00
8c3258ac-6239-4265-91e0-aa1d5eebaabb	781f2bb4-2592-497e-bd1e-5036b64eb93d	819bd3bc-5aa1-4303-823a-c7216879be95	16.700	30.00	2026-12-13 21:39:51.091023+00
957dbd79-8813-4fc2-9533-e6582f5dad0a	781f2bb4-2592-497e-bd1e-5036b64eb93d	f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc	13.300	30.00	2026-12-13 21:39:51.091023+00
7f701c31-8234-4192-8387-ca80faad7189	781f2bb4-2592-497e-bd1e-5036b64eb93d	cc47e8ba-3f5d-4403-87f4-aadacabac70f	16.700	30.00	2026-12-13 21:39:51.091023+00
650b24b3-188b-4e78-baa9-772104a17423	781f2bb4-2592-497e-bd1e-5036b64eb93d	a0109c35-1ceb-4bad-abc7-674bd94189ad	13.300	30.00	2026-12-13 21:39:51.091023+00
7e5a2596-f052-4512-a178-673879615197	781f2bb4-2592-497e-bd1e-5036b64eb93d	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	20.000	30.00	2026-12-13 21:39:51.091023+00
223be3bb-1737-4479-8153-e3f0845b00b8	781f2bb4-2592-497e-bd1e-5036b64eb93d	85879c4e-515a-4edd-adda-a5bf3b76713d	20.000	30.00	2026-12-13 21:39:51.091023+00
f31f4f04-c35f-4105-8b26-df4c275b15fb	781f2bb4-2592-497e-bd1e-5036b64eb93d	27726837-f8fe-444f-84a1-c0a570f12e80	13.300	30.00	2026-12-13 21:39:51.091023+00
588b9eb1-56e9-4531-9a36-96f69a39cbf6	781f2bb4-2592-497e-bd1e-5036b64eb93d	4a308bb2-2d3c-474e-8da8-baf08344290b	10.000	30.00	2026-12-13 21:39:51.091023+00
\.


--
-- Data for Name: livros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.livros (id, escola_id, codigo_barras, titulo, autor, editora, assunto, exemplares, capa_path, ativo, criado_em, criado_por) FROM stdin;
8699016f-e9fb-4f73-b56a-da207a6cc00a	1bf17846-4c05-4e16-b89c-13c00f4040c1	9788508040742	O Cortiço	Aluísio Azevedo	\N	Romance e contos	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/722ce2b0-04d0-4665-916e-83be76a68a02.jpg	t	2026-12-13 04:40:49.020494+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
9f397fde-88b6-47bc-94aa-c16c84a4eb2d	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000011	Reinações de Narizinho	Monteiro Lobato	\N	Literatura infantil	4	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
2b1c8422-b4a4-4298-92b2-c06ca9f3dc36	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000028	A Moreninha	Joaquim Manuel de Macedo	\N	Romance e contos	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
30021fde-aed5-46c1-88a2-f45a30a21b04	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000035	Iracema	José de Alencar	\N	Romance e contos	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
c938ea53-f2e2-4f06-b4e1-d5d5f0694187	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000042	Dom Casmurro	Machado de Assis	\N	Romance e contos	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
809fbc1e-39a0-4079-9820-95abf0224ba0	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000059	O Cortiço	Aluísio Azevedo	\N	Romance e contos	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
898b5c0a-afef-423b-9875-ad8f5efe35d0	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000066	O Menino Maluquinho	Ziraldo	\N	Literatura infantil	2	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
8f11901a-9fc5-4f54-86be-39d73a99d8fc	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000073	Vidas Secas	Graciliano Ramos	\N	Romance e contos	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
cc449de5-34fd-46fa-b03c-654d8ba7ad0e	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000080	Marcelo, Marmelo, Martelo	Ruth Rocha	\N	Literatura infantil	3	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
fbeaae69-ba7e-4580-ab0b-5f091b6f4aea	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000097	Menina Bonita do Laço de Fita	Ana Maria Machado	\N	Literatura infantil	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
cd01297f-c443-406e-adc2-7886b55abb46	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000103	O Pequeno Príncipe	Antoine de Saint-Exupéry	\N	Literatura juvenil	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
1337a18d-4758-4c15-b046-eeff46247014	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000110	Chapeuzinho Amarelo	Chico Buarque	\N	Literatura infantil	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
916da0b8-e509-4a17-a6c9-6ca0a5457312	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000127	Memórias Póstumas de Brás Cubas	Machado de Assis	\N	Romance e contos	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
24c2dcf7-86d6-40cf-a99d-4c817307e901	781f2bb4-2592-497e-bd1e-5036b64eb93d	7890000000134	Dicionário Escolar da Língua Portuguesa	Vários autores	\N	Didático e consulta	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
cbdfeebc-8338-4f6f-b58d-88cb415ae1f5	781f2bb4-2592-497e-bd1e-5036b64eb93d	EMEAR-0001	Contos Populares do Norte de Minas (exemplo, sem código de barras)	Autor local	\N	Outros	1	\N	t	2026-12-13 21:39:51.091023+00	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef
62863518-9830-4554-b784-8171b9ad3e8c	1bf17846-4c05-4e16-b89c-13c00f4040c1	574445351732	Bagunça Colorida	Suzi Aguiar	\N	Literatura infantil	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/ed824823-2930-486c-9de2-ccb09171e6a8.jpg	t	2026-12-14 10:26:07.604639+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
f92b4d3b-219e-4345-a43b-6237a35909c9	1bf17846-4c05-4e16-b89c-13c00f4040c1	9788542404449	A banana que queria ter sementes	Shefali Kaushik	\N	Literatura infantil	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/5f47f1c6-57cc-48b0-b818-ddfd0f4def1a.jpg	t	2026-12-14 10:27:42.860553+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
0c885353-2b0d-426d-b91c-134939cad807	1bf17846-4c05-4e16-b89c-13c00f4040c1	9788581022727	Animais fofinhos	Cristina Klein	\N	Literatura infantil	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/8b6a5699-8027-490d-b654-c62306be83fa.jpg	t	2026-12-14 10:29:21.954615+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
7719e9f8-729a-474a-8f80-9ea8eec2f9d9	1bf17846-4c05-4e16-b89c-13c00f4040c1	9788585500764	A menina que ia para longe	Marta Lagarta	\N	Literatura infantil	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/204d04e3-536a-463c-8d4a-578c86ea356a.jpg	t	2026-12-14 10:30:57.098607+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
f4bef60b-6291-4e0c-8b56-f25468d50703	1bf17846-4c05-4e16-b89c-13c00f4040c1	9788537612590	O álbum de figurinhas baixa visão	Suelen Kateri e	\N	Literatura infantil	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/fc1eb9ad-29be-4045-a5a4-b73a718b2bf6.jpg	t	2026-12-14 10:35:14.746796+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
\.


--
-- Data for Name: movimentacoes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.movimentacoes (id, tipo, sinal, escola_id, sala_id, item_id, quantidade, funcionario_id, consumo_merenda, data_fato, registrado_em, registrado_por, motivo, remessa_id, remessa_item_id, origem_id, estorna_id, inventario_id) FROM stdin;
01ecd570-f54f-47f3-8b71-0cea0efb1056	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	2.000	\N	t	2026-12-15	2026-12-15 11:05:38.514369+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
7a63b02e-5322-4a75-9e1e-b13a44cb99d4	ajuste_inventario	1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	92659717-d51b-40c4-b654-efdf3f53d821	10.000	\N	f	2026-12-19	2026-12-20 01:37:14.630399+00	9593651f-56b5-4062-8aa3-61a6152abf33	tem 10	\N	\N	\N	\N	a208666d-7177-4531-bb92-1604bdd443ba
e13d11af-034e-4b3c-a9d9-c97957dc693d	envio	-1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	92659717-d51b-40c4-b654-efdf3f53d821	1.000	\N	f	2026-12-19	2026-12-20 01:37:36.675683+00	9593651f-56b5-4062-8aa3-61a6152abf33	Envio à escola (remessa nº 16)	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	cffb373b-1e32-44d1-9ce2-596a41091aa2	\N	\N	\N
e02d98d5-f916-47b5-9010-eb0e61c3f074	retirada	-1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	8359dfe0-5817-4a25-86c5-8e74388e74d1	1.000	29bd0dcc-b312-4377-b775-f443b5ce1094	f	2026-12-19	2026-12-20 01:45:14.773976+00	a900eb86-6fa5-4574-981d-f0272a702857	Uso próprio	\N	\N	\N	\N	\N
83593d65-1a9b-4ec3-b31e-778a66efe142	envio	-1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	8359dfe0-5817-4a25-86c5-8e74388e74d1	4.000	\N	f	2026-12-19	2026-12-20 01:48:22.065645+00	a900eb86-6fa5-4574-981d-f0272a702857	Envio à escola (remessa nº 18)	3bad61b1-d6a6-45b9-bd14-68facafb8c0b	de8ea50c-3d44-433c-b909-0519e9bafc78	\N	\N	\N
b0cba2b7-ad44-4811-a668-2985e5c06a18	entrada	1	1bf17846-4c05-4e16-b89c-13c00f4040c1	7380e755-4883-4b96-a056-e877f812a070	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	1.000	\N	f	2026-12-19	2026-12-20 01:53:38.216025+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	b8fd49c8-25ae-4e16-8751-81018f932d60	4de95fb6-3c36-4275-b43d-7dda51605bf1	\N	\N	\N
a9d79564-0144-4cc0-a1b7-558687e5f8c5	entrada	1	1bf17846-4c05-4e16-b89c-13c00f4040c1	7380e755-4883-4b96-a056-e877f812a070	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	1.000	\N	f	2026-12-19	2026-12-20 01:53:38.229371+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	b8fd49c8-25ae-4e16-8751-81018f932d60	8348afb9-1c0b-4343-a2b1-0d2303a301c0	\N	\N	\N
fe19547a-24d3-4fd8-ba68-aed0fc3f6ded	envio	-1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	92659717-d51b-40c4-b654-efdf3f53d821	1.000	\N	f	2026-12-19	2026-12-20 02:00:08.289391+00	a900eb86-6fa5-4574-981d-f0272a702857	Envio à escola (remessa nº 22)	2d9d0141-b555-4c4c-adf4-925715fdfba9	5e5835ce-2cd9-4356-afec-c0b2e2bfdf89	\N	\N	\N
f421cff3-8d7b-40d2-8d22-ef56d4a1de70	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c73e2d9e-eca7-4b5d-b640-3a12662de68a	2.000	\N	t	2026-12-15	2026-12-15 11:06:44.331979+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
22796594-1ee8-478f-b3d7-74fe9571a251	entrada	1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	8359dfe0-5817-4a25-86c5-8e74388e74d1	20.000	\N	f	2026-12-19	2026-12-20 01:43:31.220619+00	a900eb86-6fa5-4574-981d-f0272a702857	Entrada na SME	cf43b9d3-4209-4055-bb28-efcd9043c95b	f95d9671-8322-4e42-8b29-be4c918e30bd	\N	\N	\N
ad4984da-cf25-44f3-b6f3-73277afe7fd2	retirada	-1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	8359dfe0-5817-4a25-86c5-8e74388e74d1	15.000	29bd0dcc-b312-4377-b775-f443b5ce1094	f	2026-12-19	2026-12-20 01:47:33.560886+00	a900eb86-6fa5-4574-981d-f0272a702857	Uso próprio	\N	\N	\N	\N	\N
b4ebacfc-3258-4bca-84de-ffbacb1d8e66	entrada	1	1bf17846-4c05-4e16-b89c-13c00f4040c1	ad459afa-d4e5-41f6-b548-e61ffca371a7	8359dfe0-5817-4a25-86c5-8e74388e74d1	4.000	\N	f	2026-12-19	2026-12-20 01:51:56.924931+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	3bad61b1-d6a6-45b9-bd14-68facafb8c0b	de8ea50c-3d44-433c-b909-0519e9bafc78	\N	\N	\N
16f50d72-2b58-4b41-a3be-0d8c410143b3	entrada	1	1bf17846-4c05-4e16-b89c-13c00f4040c1	c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb	92659717-d51b-40c4-b654-efdf3f53d821	2.000	\N	f	2026-12-19	2026-12-20 01:52:19.180894+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	cffb373b-1e32-44d1-9ce2-596a41091aa2	\N	\N	\N
d168f645-54e6-460c-8912-93f5f9c3becd	envio	-1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	92659717-d51b-40c4-b654-efdf3f53d821	1.000	\N	f	2026-12-19	2026-12-20 01:57:20.880521+00	a900eb86-6fa5-4574-981d-f0272a702857	Envio à escola (remessa nº 21)	fdc44536-596a-4e67-8300-0fbf337cd996	f5bcbf65-792f-4dae-8575-fd2afdd91e7f	\N	\N	\N
f9a7b38d-696e-46c1-9ad8-35c4f8a60868	entrada	1	b849f236-19ef-460e-92b7-3f2e07472d07	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	92659717-d51b-40c4-b654-efdf3f53d821	1.000	\N	f	2026-12-19	2026-12-20 01:57:44.44075+00	a900eb86-6fa5-4574-981d-f0272a702857	Retorno à SME: remessa nº 21 cancelada.	fdc44536-596a-4e67-8300-0fbf337cd996	f5bcbf65-792f-4dae-8575-fd2afdd91e7f	\N	\N	\N
c59c25e1-70f0-4a31-a432-f7e62a292007	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	27.000	\N	f	2026-12-06	2026-12-13 21:39:51.228212+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
4b8c502a-678f-4268-9388-6cdc62633704	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	36aedcf0-2273-42fd-9f61-4e655e791420	2.000	\N	f	2026-12-06	2026-12-13 21:39:51.233604+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
2ac068da-f7bf-49f3-9824-eb0adac83d19	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c148b80f-0243-41cb-b855-a62d243493a9	23.000	\N	f	2026-12-06	2026-12-13 21:39:51.234491+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
a0519c6d-1f09-4260-92c9-4b78d8bf8678	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	447c448f-6b36-429b-96dd-8507a45fe70d	25.000	\N	f	2026-12-06	2026-12-13 21:39:51.235433+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
028bb0e9-b811-47fd-9031-7abadc239af6	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	10.000	\N	f	2026-12-06	2026-12-13 21:39:51.236357+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
b2e53986-b044-47c6-b11a-9f2b52567a0e	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	21.000	\N	f	2026-12-06	2026-12-13 21:39:51.237297+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
c2f99e48-745f-4bf5-8cd6-c4e94698ff52	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	dd29e843-6ee3-475f-b717-29dd3c767b89	2.500	\N	f	2026-12-06	2026-12-13 21:39:51.23816+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
1e589e78-3e29-4e74-81ca-78268b5f8992	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	60f99516-d767-4599-a785-ee79df23c20e	7.000	\N	f	2026-12-06	2026-12-13 21:39:51.238904+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
0ded3108-b561-4c9d-8e65-335030f65b46	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	16.000	\N	f	2026-12-06	2026-12-13 21:39:51.239659+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
7a68c969-16af-4fc0-8e5e-506c6dc04388	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	8359dfe0-5817-4a25-86c5-8e74388e74d1	8.000	df779893-2f35-435a-9b39-b725e746142a	f	2026-12-07	2026-12-13 21:39:51.293765+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
f5c057e3-591b-4a4c-9010-48a566740635	avaria	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	aa51bfc9-eba3-4234-9b48-6fb67a012e7b	2.000	\N	f	2026-12-07	2026-12-13 21:39:51.294764+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	Caixas molhadas.	\N	\N	\N	\N	\N
906429c5-cc00-4113-97f8-26845814981f	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	3.000	\N	t	2026-12-08	2026-12-13 21:39:51.295572+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
4e2d25f0-8b12-46bd-821e-ae9304b0d836	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	1b9c928b-dddf-42ba-9882-36af925739b8	2.000	5a62c478-6d90-4b18-ac00-66bf44967127	f	2026-12-08	2026-12-13 21:39:51.296618+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
4cff6ff4-e1cf-44ed-bb3b-c02476cf3d03	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	e21e7712-f473-4a97-978d-007aba9a58a5	3.000	\N	t	2026-12-08	2026-12-13 21:39:51.297721+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
230c1207-2cc6-4a03-8ddb-00f0290ca609	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	5.000	\N	t	2026-12-09	2026-12-13 21:39:51.298584+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
77be4431-537f-4abe-af29-2107dd4652cd	perda	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	92333257-ce61-4175-8c2a-43a31d10e931	1.000	\N	f	2026-12-09	2026-12-13 21:39:51.299453+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Frasco rompido durante a limpeza.	\N	\N	\N	\N	\N
670055c1-9751-4e32-b3a6-b2b27963eb24	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	4.000	\N	t	2026-12-10	2026-12-13 21:39:51.300333+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
85aed31b-57b4-44f0-abfc-ec3b74c34575	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	487921fe-f31e-4146-9605-d80a1911d03f	2.000	f13a4b1d-eed4-4e57-8f35-cffde7a1d499	f	2026-12-10	2026-12-13 21:39:51.301445+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
ac4fbc51-0c73-4b63-8b33-01da22682d74	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	6a579354-ca0c-448a-acad-234d1b2f64a3	2.000	\N	t	2026-12-10	2026-12-13 21:39:51.302931+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
d6511e6d-17c5-4c1a-bb06-31adfaeffc3f	devolucao	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	67219268-5716-447d-a02f-eab88788a76b	5.000	5a62c478-6d90-4b18-ac00-66bf44967127	f	2026-12-10	2026-12-13 21:39:51.304402+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	a182984f-9036-4fdc-9f60-9a21ba5eb039	\N	\N
10b7ead6-9dac-4719-ac10-dbb1d367b746	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	36aedcf0-2273-42fd-9f61-4e655e791420	3.000	\N	t	2026-12-11	2026-12-13 21:39:51.306316+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
30deabdb-3c95-40ad-a314-df3dce396fd3	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	67219268-5716-447d-a02f-eab88788a76b	15.000	b94cb0bb-3b83-49e9-8ac0-ba449338b1f6	f	2026-12-11	2026-12-13 21:39:51.307292+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
0a3bf681-20ab-4cbf-8ebb-9f4161bc718e	perda	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	2.000	\N	f	2026-12-11	2026-12-13 21:39:51.308211+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Maços murchos, sem condição de uso.	\N	\N	\N	\N	\N
cc4090de-f527-4071-abfe-503ae1084cd1	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	2.000	\N	t	2026-12-11	2026-12-13 21:39:51.309472+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
5f7642cf-ccd3-4a6b-a438-761bab3569b9	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	447c448f-6b36-429b-96dd-8507a45fe70d	4.000	\N	t	2026-12-12	2026-12-13 21:39:51.310329+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
98e7069c-1b0e-4397-87bf-482f662e4702	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	9455d5b2-e354-497a-bbc2-bd73e73d5728	30.000	380f95a3-afe3-47e9-a970-d2e705510a97	f	2026-12-12	2026-12-13 21:39:51.311336+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
d3d454ee-3ba4-43d0-be85-b60fbfd717eb	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	acd02483-51ff-4330-80e2-96928a8eb04b	1.500	\N	t	2026-12-12	2026-12-13 21:39:51.312239+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
54b3b0b5-321c-40ae-9449-5a85493fbec6	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	3.000	\N	t	2026-12-13	2026-12-13 21:39:51.313139+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
c68f4393-bf05-4092-8d72-36a2c9049242	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	2.000	f13a4b1d-eed4-4e57-8f35-cffde7a1d499	f	2026-12-13	2026-12-13 21:39:51.314164+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
8c2e7e5a-8428-4287-aecb-497fdc11760a	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	e21e7712-f473-4a97-978d-007aba9a58a5	2.000	\N	t	2026-12-13	2026-12-13 21:39:51.315081+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
957f09f1-29b5-4e00-a1eb-c32660a058b3	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	92333257-ce61-4175-8c2a-43a31d10e931	12.000	\N	f	2026-12-06	2026-12-13 21:39:51.240431+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
04cd210d-9d97-44a7-9a62-d39cc0d21fee	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	9b27e840-ae27-48d5-a439-f83e857380bb	29.000	\N	f	2026-12-06	2026-12-13 21:39:51.242123+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
98e30832-15fd-454f-8d76-6142b8efb63a	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	442726d7-8c5b-46b5-b83f-c5688659ea92	30.000	\N	f	2026-12-06	2026-12-13 21:39:51.242918+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
099ae87d-5a59-4d57-a9d7-a4f2311ebdfd	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	67219268-5716-447d-a02f-eab88788a76b	150.000	\N	f	2026-12-06	2026-12-13 21:39:51.24374+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
2eb45167-2c62-42e5-8b46-039a0e53f443	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	9455d5b2-e354-497a-bbc2-bd73e73d5728	330.000	\N	f	2026-12-06	2026-12-13 21:39:51.244558+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
b0cb83fc-d815-43a0-ad9e-f1dbe91ebd79	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	1b9c928b-dddf-42ba-9882-36af925739b8	20.000	\N	f	2026-12-06	2026-12-13 21:39:51.245437+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
d1414a8c-fe61-49d6-8876-af862333926f	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	aa51bfc9-eba3-4234-9b48-6fb67a012e7b	11.000	\N	f	2026-12-06	2026-12-13 21:39:51.246281+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
1d3d9fde-bba2-47bc-b9ba-95fd1015ba8a	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	8359dfe0-5817-4a25-86c5-8e74388e74d1	11.000	\N	f	2026-12-06	2026-12-13 21:39:51.247115+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
444d5af6-5310-42ba-8339-fdaed64eb0d7	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	da12967c-8373-4872-aa08-d25ce4716df5	45.000	\N	f	2026-12-06	2026-12-13 21:39:51.247986+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
e6f4bbd6-33e4-47bd-bb5f-0fd78f2b7269	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	50b431c8-84fc-40fd-9e1e-8fa9fdf6676e	2.000	\N	f	2026-12-06	2026-12-13 21:39:51.24879+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
a33da74f-e646-4677-8b2e-f18183c1944c	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	e21e7712-f473-4a97-978d-007aba9a58a5	23.000	\N	f	2026-12-06	2026-12-13 21:39:51.249608+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
6546f9ab-6eae-4c7d-99b2-38bf4914628e	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	2fe3f1f1-ee19-40c0-899d-dd9396a945bd	12.000	\N	f	2026-12-06	2026-12-13 21:39:51.250478+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
4c6cbd95-0a18-46a0-b6e5-d23b317215f7	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	84c56cfb-733e-43e2-a44b-f4d28b833d30	25.000	\N	f	2026-12-06	2026-12-13 21:39:51.251291+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
64ad25ba-ac70-4d92-8134-3a1974e8a373	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	76019acd-c384-4fef-8e87-9fa514e1bf99	9.000	\N	f	2026-12-06	2026-12-13 21:39:51.252163+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
2664bce9-4da4-4688-bb59-fb158706c1d1	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	459000f1-4113-45c0-8a8a-193d2f2284cd	6.000	\N	f	2026-12-06	2026-12-13 21:39:51.252985+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
6bd7e0ad-3c07-433e-8934-029d91f462ad	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	6a579354-ca0c-448a-acad-234d1b2f64a3	9.000	\N	f	2026-12-06	2026-12-13 21:39:51.253823+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
aec1d12f-3cb4-4a03-8c76-6f64df0fa31c	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c73e2d9e-eca7-4b5d-b640-3a12662de68a	10.000	\N	f	2026-12-06	2026-12-13 21:39:51.254604+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
a50462f5-06ab-49f6-a6eb-c1c706ad2885	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	65d74200-e71f-469a-85d5-599c9d989325	14.000	\N	f	2026-12-06	2026-12-13 21:39:51.255424+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
c441d1b3-f103-452a-9bcf-be528687f49d	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	acd02483-51ff-4330-80e2-96928a8eb04b	4.500	\N	f	2026-12-06	2026-12-13 21:39:51.256266+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
652324ca-f29c-4b60-b662-810a2115b444	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	819bd3bc-5aa1-4303-823a-c7216879be95	11.000	\N	f	2026-12-06	2026-12-13 21:39:51.257081+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
41d6f144-bf88-459c-a556-23ef157b292a	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc	6.000	\N	f	2026-12-06	2026-12-13 21:39:51.257919+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
7675bdce-a8e2-46b7-8efb-e57a01bb8010	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cc47e8ba-3f5d-4403-87f4-aadacabac70f	8.000	\N	f	2026-12-06	2026-12-13 21:39:51.258718+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
57e8b14e-1afc-4d4c-a117-3b3688a90ffa	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	a0109c35-1ceb-4bad-abc7-674bd94189ad	5.000	\N	f	2026-12-06	2026-12-13 21:39:51.259528+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
7be40a1f-2ab5-4462-9ca2-cb4cc958ac86	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	8.000	\N	f	2026-12-06	2026-12-13 21:39:51.260348+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
c77c42b1-94b5-4440-9611-7cc3214afffc	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	85879c4e-515a-4edd-adda-a5bf3b76713d	10.000	\N	f	2026-12-06	2026-12-13 21:39:51.261186+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
3894d1d7-bf0b-40b0-90a1-4b43cc54692d	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	27726837-f8fe-444f-84a1-c0a570f12e80	5.000	\N	f	2026-12-06	2026-12-13 21:39:51.262011+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
1f65ee42-1061-4d7e-9292-69738a38ff3f	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	4a308bb2-2d3c-474e-8da8-baf08344290b	4.000	\N	f	2026-12-06	2026-12-13 21:39:51.262847+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
d4132c24-ebce-4787-b5f1-cd0e902fa539	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	30.000	\N	f	2026-12-06	2026-12-13 21:39:51.264493+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	\N	f362840b-66db-4b69-aed0-a6f8a46246a2	b956e96c-a44c-45db-bbee-c6a0d6c24a5f	\N	\N	\N
383dc678-3153-44c7-a6ef-0dd4bd30f58f	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	447c448f-6b36-429b-96dd-8507a45fe70d	24.000	\N	f	2026-12-06	2026-12-13 21:39:51.265917+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	\N	f362840b-66db-4b69-aed0-a6f8a46246a2	08ec98a8-1d62-4189-9158-532d821e273e	\N	\N	\N
6f7ca776-5b2a-4721-9fea-669f9ca9ba4a	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cc73eb4b-3d97-4173-b5bb-d72c93f062aa	12.000	\N	f	2026-12-06	2026-12-13 21:39:51.267183+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	\N	f362840b-66db-4b69-aed0-a6f8a46246a2	0c58ee0a-8744-4976-b6c1-8d1a26ca275a	\N	\N	\N
08f99af4-086a-4de0-87fc-4d642358bb76	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	36aedcf0-2273-42fd-9f61-4e655e791420	16.000	\N	f	2026-12-06	2026-12-13 21:39:51.268478+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	\N	9cbe2674-5010-484b-84e6-8cc43f25f5e7	1cfe4aee-ec57-408e-a28b-7a2325e6f8d9	\N	\N	\N
7ad33314-74dd-4063-971d-e001631bbf21	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	487921fe-f31e-4146-9605-d80a1911d03f	12.000	\N	f	2026-12-06	2026-12-13 21:39:51.269639+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	\N	9cbe2674-5010-484b-84e6-8cc43f25f5e7	01b07625-98cc-4438-aa3e-94c10e280f78	\N	\N	\N
dc513fa2-36ce-4c87-9d9d-f797b16ccf56	entrada	1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	dd29e843-6ee3-475f-b717-29dd3c767b89	10.000	\N	f	2026-12-08	2026-12-13 21:39:51.272294+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Doação (entrada sem remessa)	306689af-8695-4e33-aa59-120217f9cd62	70c11339-c207-4f76-a5c2-22dac0d50601	\N	\N	\N
2f47351c-2bd0-4e1c-8971-700507c5e3d2	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	5.000	\N	t	2026-12-06	2026-12-13 21:39:51.273297+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
c6faf4a7-f103-49ab-90f6-a4036c13576b	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	36aedcf0-2273-42fd-9f61-4e655e791420	4.000	\N	t	2026-12-06	2026-12-13 21:39:51.277985+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
f3d3bb9f-2c8b-49cc-9a9c-450c56fba96d	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	c148b80f-0243-41cb-b855-a62d243493a9	2.000	\N	t	2026-12-06	2026-12-13 21:39:51.279262+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
b6701b11-7253-45ea-92ba-d887dad5c6dd	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	6.000	\N	t	2026-12-06	2026-12-13 21:39:51.280448+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
323c505f-29c5-4908-8a7c-60942da98a28	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	447c448f-6b36-429b-96dd-8507a45fe70d	5.000	\N	t	2026-12-06	2026-12-13 21:39:51.281657+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
1e3d1edc-63d0-4b21-90e7-ca3f2acec870	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	6.000	\N	t	2026-12-06	2026-12-13 21:39:51.282838+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
2b156f49-d5da-47c3-b2c6-639d38ae23e2	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	4.000	\N	t	2026-12-06	2026-12-13 21:39:51.284051+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
864b5d51-0978-4491-ba47-d2f3d75279d4	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	487921fe-f31e-4146-9605-d80a1911d03f	3.000	f13a4b1d-eed4-4e57-8f35-cffde7a1d499	f	2026-12-06	2026-12-13 21:39:51.285177+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
56d1e6ae-8b0c-4bfa-b9eb-e9fb7c9e92b8	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	43588339-e032-4bbf-936a-d140c4b34410	9b27e840-ae27-48d5-a439-f83e857380bb	4.000	f13a4b1d-eed4-4e57-8f35-cffde7a1d499	f	2026-12-06	2026-12-13 21:39:51.286424+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
a182984f-9036-4fdc-9f60-9a21ba5eb039	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	67219268-5716-447d-a02f-eab88788a76b	20.000	5a62c478-6d90-4b18-ac00-66bf44967127	f	2026-12-06	2026-12-13 21:39:51.288005+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
e67846e5-7bc8-4315-9bf2-8122cc1e1939	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	9455d5b2-e354-497a-bbc2-bd73e73d5728	40.000	380f95a3-afe3-47e9-a970-d2e705510a97	f	2026-12-06	2026-12-13 21:39:51.289741+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	\N	\N	\N	\N	\N	\N
75873933-1dd6-4d9d-91be-9aa5167579c8	retirada	-1	781f2bb4-2592-497e-bd1e-5036b64eb93d	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	36aedcf0-2273-42fd-9f61-4e655e791420	3.000	\N	t	2026-12-07	2026-12-13 21:39:51.290769+00	73f869aa-2d70-4025-a25f-f7b0ae415310	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: preferencias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.preferencias (usuario_id, tema, atualizado_em) FROM stdin;
9d6b7043-53fc-43b0-8256-4d07e09ecf96	petroleo	2026-12-17 09:59:52.818138+00
a900eb86-6fa5-4574-981d-f0272a702857	verde	2026-12-20 01:41:13.244099+00
d726bb47-d58c-4720-b2a3-44fd5e8d156a	petroleo	2026-12-20 01:51:01.486373+00
ebceeaa5-7690-41b2-822f-30e3765442af	vinho	2026-12-20 11:11:58.177134+00
\.


--
-- Data for Name: registro_alteracoes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.registro_alteracoes (id, tabela, registro_id, operacao, escola_id, antes, depois, feito_por, feito_em) FROM stdin;
1	escolas	1bf17846-4c05-4e16-b89c-13c00f4040c1	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nome": "Escola Municipal Epaminondas Alves da Rocha", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "localidade": "Curral de Dentro"}	\N	2026-12-11 00:32:03.512754+00
2	salas	c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb", "nome": "Material pedagógico", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-11 00:32:03.512754+00
3	salas	ad459afa-d4e5-41f6-b548-e61ffca371a7	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "ad459afa-d4e5-41f6-b548-e61ffca371a7", "nome": "Material do tempo integral", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-11 00:32:03.512754+00
4	salas	60a089f1-9558-4a0d-9e64-5b6e75ea267e	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "60a089f1-9558-4a0d-9e64-5b6e75ea267e", "nome": "Almoxarifado de limpeza", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-11 00:32:03.512754+00
5	salas	7380e755-4883-4b96-a056-e877f812a070	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "7380e755-4883-4b96-a056-e877f812a070", "nome": "Sala de merenda", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-11 00:32:03.512754+00
6	usuarios	ebceeaa5-7690-41b2-822f-30e3765442af	INSERT	\N	\N	{"id": "ebceeaa5-7690-41b2-822f-30e3765442af", "nome": "Thalia Cardoso", "ativo": true, "numero": "38998844592", "perfil": "secretaria", "criado_em": "2026-12-11T00:32:16.93448+00:00", "escola_id": null}	\N	2026-12-11 00:32:16.93448+00
7	usuarios	d726bb47-d58c-4720-b2a3-44fd5e8d156a	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "nome": "Stephen", "ativo": true, "numero": "38999259308", "perfil": "direcao", "criado_em": "2026-12-11T00:40:31.690044+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-11 00:40:31.690044+00
8	usuarios	df45170a-f7c6-4056-af26-ccb23f3893b5	INSERT	\N	\N	{"id": "df45170a-f7c6-4056-af26-ccb23f3893b5", "nome": "Teste Diretor", "ativo": true, "numero": "38900000001", "perfil": "nutricionista", "criado_em": "2026-12-11T09:05:49.382262+00:00", "escola_id": null}	\N	2026-12-11 09:05:49.382262+00
9	usuarios	df45170a-f7c6-4056-af26-ccb23f3893b5	DELETE	\N	{"id": "df45170a-f7c6-4056-af26-ccb23f3893b5", "nome": "Teste Diretor", "ativo": true, "numero": "38900000001", "perfil": "nutricionista", "criado_em": "2026-12-11T09:05:49.382262+00:00", "escola_id": null}	\N	\N	2026-12-11 09:33:19.207175+00
446	equipamentos	5df34742-0f18-405b-b954-a1efb02f2ee9	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "5df34742-0f18-405b-b954-a1efb02f2ee9", "nome": "Tv", "ativo": true, "criado_em": "2026-12-13T21:42:13.217186+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "quantidade": 1}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 21:42:13.217186+00
525	emprestimos	fcafb9bc-340c-4bc3-8dde-08b23de21662	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "fcafb9bc-340c-4bc3-8dde-08b23de21662", "ano": null, "turno": "Tarde", "livro_id": "f4bef60b-6291-4e0c-8b56-f25468d50703", "criado_em": "2026-12-14T10:48:22.100753+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Debora Gomes", "leitor_tipo": "professor", "prevista_em": "2026-12-21", "retirado_em": "2026-12-14", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:48:22.100753+00
526	emprestimos	fcafb9bc-340c-4bc3-8dde-08b23de21662	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "fcafb9bc-340c-4bc3-8dde-08b23de21662", "ano": null, "turno": "Tarde", "livro_id": "f4bef60b-6291-4e0c-8b56-f25468d50703", "criado_em": "2026-12-14T10:48:22.100753+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Debora Gomes", "leitor_tipo": "professor", "prevista_em": "2026-12-21", "retirado_em": "2026-12-14", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	{"id": "fcafb9bc-340c-4bc3-8dde-08b23de21662", "ano": null, "turno": "Tarde", "livro_id": "f4bef60b-6291-4e0c-8b56-f25468d50703", "criado_em": "2026-12-14T10:48:22.100753+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Debora Gomes", "leitor_tipo": "professor", "prevista_em": "2026-12-21", "retirado_em": "2026-12-14", "devolvido_em": "2026-12-14", "devolvido_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:49:02.928122+00
548	emprestimos	4ae03758-3ad4-48d8-ac9d-58b3c8ea76e1	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "4ae03758-3ad4-48d8-ac9d-58b3c8ea76e1", "ano": "5º ano", "turno": "Integral", "livro_id": "f92b4d3b-219e-4345-a43b-6237a35909c9", "criado_em": "2026-12-15T11:36:48.859416+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": "Agatha Christie Simirames de Souza", "leitor_nome": "Thalia", "leitor_tipo": "aluno", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	{"id": "4ae03758-3ad4-48d8-ac9d-58b3c8ea76e1", "ano": "5º ano", "turno": "Integral", "livro_id": "f92b4d3b-219e-4345-a43b-6237a35909c9", "criado_em": "2026-12-15T11:36:48.859416+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": "Agatha Christie Simirames de Souza", "leitor_nome": "Thalia", "leitor_tipo": "aluno", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": "2026-12-15", "devolvido_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 11:37:49.05817+00
596	inventarios	2ac16403-fe3b-4fff-8de1-f17583d099cb	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "2ac16403-fe3b-4fff-8de1-f17583d099cb", "primeiro": false, "situacao": "em_andamento", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "iniciado_em": "2026-12-19T17:14:33.257672+00:00", "concluido_em": null, "iniciado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "concluido_por": null}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-19 17:14:33.257672+00
614	funcionarios	29bd0dcc-b312-4377-b775-f443b5ce1094	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "29bd0dcc-b312-4377-b775-f443b5ce1094", "nome": "Verinha", "ativo": true, "funcao": "Servidor da SME", "criado_em": "2026-12-20T01:45:14.70474+00:00", "escola_id": "b849f236-19ef-460e-92b7-3f2e07472d07"}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:45:14.70474+00
623	remessa_itens	8348afb9-1c0b-4343-a2b1-0d2303a301c0	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "8348afb9-1c0b-4343-a2b1-0d2303a301c0", "motivo": null, "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": null, "situacao": "pendente", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 5.000}	{"id": "8348afb9-1c0b-4343-a2b1-0d2303a301c0", "motivo": null, "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": "7380e755-4883-4b96-a056-e877f812a070", "situacao": "recebido", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 10.000, "qtd_recebida": 1.000, "qtd_enviada_original": 5.000}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:53:38.191211+00
447	equipamentos	8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f", "nome": "Projetor", "ativo": true, "criado_em": "2026-12-13T21:42:24.102614+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "quantidade": 1}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 21:42:24.102614+00
448	equipamentos	41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "nome": "Notebook Dell", "ativo": true, "criado_em": "2026-12-13T21:42:42.129112+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "quantidade": 1}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 21:42:42.129112+00
527	remessas	57cfe7b6-40f4-4f8f-b726-618634cec080	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "57cfe7b6-40f4-4f8f-b726-618634cec080", "numero": 11, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-15T02:30:21.87681+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": null, "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-15", "entregue_por": "Renan", "local_compra": "maria", "recebida_por": null, "validada_por": null, "recurso_outro": "Fundeb", "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-15 02:30:21.87681+00
528	remessa_itens	e037b2cd-372d-46a5-8e37-422a56820b13	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "e037b2cd-372d-46a5-8e37-422a56820b13", "motivo": null, "item_id": "459000f1-4113-45c0-8a8a-193d2f2284cd", "sala_id": null, "situacao": "pendente", "remessa_id": "57cfe7b6-40f4-4f8f-b726-618634cec080", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-15 02:30:22.473802+00
529	remessa_itens	a4afc7fc-4d36-4505-a30b-b97b127cbe8b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "a4afc7fc-4d36-4505-a30b-b97b127cbe8b", "motivo": null, "item_id": "e21e7712-f473-4a97-978d-007aba9a58a5", "sala_id": null, "situacao": "pendente", "remessa_id": "57cfe7b6-40f4-4f8f-b726-618634cec080", "qtd_enviada": 50.000, "qtd_recebida": null, "qtd_enviada_original": 50.000}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-15 02:30:22.473802+00
530	remessa_itens	65343246-5ced-431b-982f-3f2aae751fd9	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "65343246-5ced-431b-982f-3f2aae751fd9", "motivo": null, "item_id": "85879c4e-515a-4edd-adda-a5bf3b76713d", "sala_id": null, "situacao": "pendente", "remessa_id": "57cfe7b6-40f4-4f8f-b726-618634cec080", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-15 02:30:22.473802+00
549	agendamentos	946d031a-f03a-45c2-b85c-203165e7283b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "946d031a-f03a-45c2-b85c-203165e7283b", "data": "2026-12-18", "origem": "link", "horario": 1, "criado_em": "2026-12-15T11:39:54.231968+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 11:39:54.231968+00
550	agendamentos	125fe06c-d819-4761-967b-a7014fadb094	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "125fe06c-d819-4761-967b-a7014fadb094", "data": "2026-12-18", "origem": "link", "horario": 2, "criado_em": "2026-12-15T11:39:54.593233+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 11:39:54.593233+00
551	agendamentos	6f69e989-78cb-4fa5-91c9-2295bddc78e3	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "6f69e989-78cb-4fa5-91c9-2295bddc78e3", "data": "2026-12-18", "origem": "link", "horario": 1, "criado_em": "2026-12-15T11:39:55.166594+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 11:39:55.166594+00
552	agendamentos	56e362ca-aab2-4706-bff3-e479588b14b6	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "56e362ca-aab2-4706-bff3-e479588b14b6", "data": "2026-12-18", "origem": "link", "horario": 2, "criado_em": "2026-12-15T11:39:55.499701+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 11:39:55.499701+00
597	escolas	b849f236-19ef-460e-92b7-3f2e07472d07	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "b849f236-19ef-460e-92b7-3f2e07472d07", "nome": "SME - Secretaria Municipal de Educação", "tipo": "sme", "ativa": true, "criado_em": "2026-12-19T21:40:11.260873+00:00", "logo_path": null, "localidade": "Curral de Dentro"}	\N	2026-12-19 21:40:11.260873+00
598	salas	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "nome": "Almoxarifado da SME", "tipo": "regular", "ativa": true, "criado_em": "2026-12-19T21:40:11.260873+00:00", "escola_id": "b849f236-19ef-460e-92b7-3f2e07472d07"}	\N	2026-12-19 21:40:11.260873+00
615	remessas	3bad61b1-d6a6-45b9-bd14-68facafb8c0b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "numero": 18, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:48:22.030316+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:48:22.030316+00
616	remessa_itens	de8ea50c-3d44-433c-b909-0519e9bafc78	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "de8ea50c-3d44-433c-b909-0519e9bafc78", "motivo": null, "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "sala_id": null, "situacao": "pendente", "remessa_id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "qtd_enviada": 4.000, "qtd_recebida": null, "qtd_enviada_original": 4.000}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:48:22.030316+00
449	funcionarios	86cd3153-25c9-4f88-afe3-69e5328cdb9a	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "86cd3153-25c9-4f88-afe3-69e5328cdb9a", "nome": "Kyarah Figueira Abreu", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
450	funcionarios	dabfe973-06bd-43dc-8da4-416071d52c31	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "dabfe973-06bd-43dc-8da4-416071d52c31", "nome": "Núbia Caroline Simões", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
451	funcionarios	d67c466d-86a4-4cde-9208-0d947ad53edd	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "d67c466d-86a4-4cde-9208-0d947ad53edd", "nome": "Leydy Laylla Brandão", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
452	funcionarios	fb54bfbe-cf33-4a7e-9c65-259aec07e22d	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "fb54bfbe-cf33-4a7e-9c65-259aec07e22d", "nome": "Vailson Gomes dos Santos", "ativo": true, "funcao": "Professor de Educação Física", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
453	funcionarios	d8eb36ac-fba2-433a-a536-d1d762ee5a56	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "d8eb36ac-fba2-433a-a536-d1d762ee5a56", "nome": "Thalita Franco da Silva", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
454	funcionarios	8b36e887-51af-4ed4-99f8-c985a3cc314d	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "nome": "Stephen Dias Barreto", "ativo": true, "funcao": "Diretor", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
455	funcionarios	50f2b6de-39f8-4fe4-bc4e-29fc67571801	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "50f2b6de-39f8-4fe4-bc4e-29fc67571801", "nome": "Maria da Conceição de Jesus Souza", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
456	funcionarios	dc5ac739-e875-4963-be8b-01536495f200	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "dc5ac739-e875-4963-be8b-01536495f200", "nome": "Maura Pereira da Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
457	funcionarios	43d73e4c-808a-42b4-9abf-affbc73e7520	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "43d73e4c-808a-42b4-9abf-affbc73e7520", "nome": "Maria Pereira Costa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
458	funcionarios	a613510f-eed8-428c-84b7-7c368fed32ac	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "a613510f-eed8-428c-84b7-7c368fed32ac", "nome": "Herica Pereira Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
459	funcionarios	2fb054c9-0b85-4c78-bf91-53a931299f13	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "2fb054c9-0b85-4c78-bf91-53a931299f13", "nome": "Vilma Gomes da Costa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
460	funcionarios	a1fe97bb-4ff6-476a-820b-24e2562ef183	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "a1fe97bb-4ff6-476a-820b-24e2562ef183", "nome": "Mirian Matias Rosa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
461	funcionarios	3f1f9b34-e0f3-469b-bc10-5cf5ee470809	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "3f1f9b34-e0f3-469b-bc10-5cf5ee470809", "nome": "Margareth de Souza Almeida", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
462	funcionarios	f5fabce9-dd8c-48a8-a1d2-a59ae6817f79	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f5fabce9-dd8c-48a8-a1d2-a59ae6817f79", "nome": "Dulcynéia Alves de Oliveira", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
463	funcionarios	dbbcb962-e2bc-4db6-9ad5-aff088d91d25	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "dbbcb962-e2bc-4db6-9ad5-aff088d91d25", "nome": "Jussania Moreira Almeida", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
464	funcionarios	088d632a-3d7b-49c1-9a04-1dd700c08e01	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "088d632a-3d7b-49c1-9a04-1dd700c08e01", "nome": "Zenesina Rodrigues Rosa", "ativo": true, "funcao": "Monitora Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
465	funcionarios	fc1f2d2b-d0e1-4e0d-838b-8d548a999450	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "fc1f2d2b-d0e1-4e0d-838b-8d548a999450", "nome": "Rosa Maria de Jesus", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
466	funcionarios	f2049047-81d3-417e-8655-980a834087f6	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f2049047-81d3-417e-8655-980a834087f6", "nome": "Maria Letícia Caçula da Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
467	funcionarios	cb1f5858-68aa-41d2-b07a-bfdb1111556a	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "cb1f5858-68aa-41d2-b07a-bfdb1111556a", "nome": "Genisvaldo Costa Ferreira", "ativo": true, "funcao": "Auxiliar de Serviços Gerais", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
468	funcionarios	7ea73bd6-68e8-4571-8253-dacd94ac2211	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "7ea73bd6-68e8-4571-8253-dacd94ac2211", "nome": "Erlice Alves Ferreira", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
469	funcionarios	a34f7d4b-4352-4cd6-bca0-bb9477d3fe1e	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "a34f7d4b-4352-4cd6-bca0-bb9477d3fe1e", "nome": "Sirlene Aparecida Ferreira Lima", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
470	funcionarios	e57db1ca-4309-49ba-86f2-ac773949ea72	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "e57db1ca-4309-49ba-86f2-ac773949ea72", "nome": "Rosilene Soares Rodrigues Moreira", "ativo": true, "funcao": "Auxiliar de Secretaria / Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
471	funcionarios	e540bd84-b264-4512-a7e6-1d20068d1fbf	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "e540bd84-b264-4512-a7e6-1d20068d1fbf", "nome": "Maria Júlia Santana de Souza Campos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
599	usuarios	a900eb86-6fa5-4574-981d-f0272a702857	INSERT	\N	\N	{"id": "a900eb86-6fa5-4574-981d-f0272a702857", "nome": "Vanessa", "ativo": true, "numero": "99990009", "perfil": "recepcionista_sme", "criado_em": "2026-12-20T01:33:00.626167+00:00", "escola_id": null}	\N	2026-12-20 01:33:00.626167+00
472	funcionarios	0dabdc1e-3ae4-4815-a226-a07d2592d461	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "0dabdc1e-3ae4-4815-a226-a07d2592d461", "nome": "Fernanda Gomes Silva", "ativo": true, "funcao": "Monitora Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
473	funcionarios	08842af8-113c-4560-9378-db768e6e72e4	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "08842af8-113c-4560-9378-db768e6e72e4", "nome": "Deborah Gomes Teixeira Rocha", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
474	funcionarios	68dcc4f2-b86b-4dad-9838-afeefdb8f0d0	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "68dcc4f2-b86b-4dad-9838-afeefdb8f0d0", "nome": "Cláudia Cristina de Sousa Melo", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
475	funcionarios	11a4d9cb-aa57-4839-915e-26bbc0cfeaca	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "11a4d9cb-aa57-4839-915e-26bbc0cfeaca", "nome": "Karla Teixeira Cardoso", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
476	funcionarios	530fed2d-a2f3-402f-afe8-29af1a805d58	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "530fed2d-a2f3-402f-afe8-29af1a805d58", "nome": "Zilda da Cruz Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
477	funcionarios	46eacf97-7635-4b59-948a-152843e41f76	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "46eacf97-7635-4b59-948a-152843e41f76", "nome": "Ewa Vanessa Martins Santos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
478	funcionarios	fe82d1bb-87ad-4b2c-b9e2-2678a457b689	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "fe82d1bb-87ad-4b2c-b9e2-2678a457b689", "nome": "Evani Cardoso da Cruz", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
479	funcionarios	e04dc497-c58b-4c5e-9348-fe299f8985a1	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "e04dc497-c58b-4c5e-9348-fe299f8985a1", "nome": "Janay Fernando de Souza", "ativo": true, "funcao": "Vice-diretora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
480	funcionarios	aebd2874-bef7-426a-ac36-a2e30cfec259	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "aebd2874-bef7-426a-ac36-a2e30cfec259", "nome": "Gizélia Pereira Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
481	funcionarios	b0242245-d8b8-4d34-90cd-ac94de72ee6b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "b0242245-d8b8-4d34-90cd-ac94de72ee6b", "nome": "Fabianna Ferreira de Almeida", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
482	funcionarios	f0ba7592-c7af-4fed-bc1b-7b34dc06ad04	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f0ba7592-c7af-4fed-bc1b-7b34dc06ad04", "nome": "Amanda Ferreira Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
483	funcionarios	2d91506c-466a-432e-8301-8cca15e77346	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "2d91506c-466a-432e-8301-8cca15e77346", "nome": "Ana Claudia dos Santos Ribeiro", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
484	funcionarios	2dcb8e96-11b2-4373-a40f-b5bc7c83e4a2	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "2dcb8e96-11b2-4373-a40f-b5bc7c83e4a2", "nome": "Iraneide Alves Moreira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
485	funcionarios	5973ec2d-3884-4513-990d-707788c66dd9	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "5973ec2d-3884-4513-990d-707788c66dd9", "nome": "Maria Helena de Jesus Pereira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
486	funcionarios	0e05d54b-11cf-413b-b947-7f85cfbf9e74	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "0e05d54b-11cf-413b-b947-7f85cfbf9e74", "nome": "Lucinéia Inacia de Araújo", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
487	funcionarios	58c87fc4-2b31-4cb8-9c04-089f7af5bde9	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "58c87fc4-2b31-4cb8-9c04-089f7af5bde9", "nome": "Joelma Assis de Souza", "ativo": true, "funcao": "Vice-diretora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
488	funcionarios	cd41d21f-bb8a-4d2f-bf73-cb14bb6fb2b7	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "cd41d21f-bb8a-4d2f-bf73-cb14bb6fb2b7", "nome": "Giane Costa Lima Sena", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
489	funcionarios	9e986d8b-1e07-4a5a-afe9-98cdc386313d	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "9e986d8b-1e07-4a5a-afe9-98cdc386313d", "nome": "Anizeth Pereira Lucas", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
490	funcionarios	ff41841d-b4a6-42e3-8621-34babda54a3d	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "ff41841d-b4a6-42e3-8621-34babda54a3d", "nome": "Leylliane Lorença de Freitas", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
491	funcionarios	35fedf8e-3c3a-48cf-acf7-79e042fcc0f4	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "35fedf8e-3c3a-48cf-acf7-79e042fcc0f4", "nome": "Cledmar Machado Teixeira", "ativo": true, "funcao": "Supervisor", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
492	funcionarios	e7ddfd98-02a0-4ab6-b55f-41f549b513f4	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "e7ddfd98-02a0-4ab6-b55f-41f549b513f4", "nome": "Sandra Maria da Cruz", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
493	funcionarios	f152933f-0b7c-4b08-85d7-5fe84063625c	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f152933f-0b7c-4b08-85d7-5fe84063625c", "nome": "Edilane Gomes Martins", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
494	funcionarios	8ce71332-8002-4881-b6a7-4d856c8fc933	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "8ce71332-8002-4881-b6a7-4d856c8fc933", "nome": "Irene Gonçalves Pereira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
495	funcionarios	7df17080-7bf2-4b52-9c84-79e6a50d77c8	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "7df17080-7bf2-4b52-9c84-79e6a50d77c8", "nome": "Daianny Alves Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
496	funcionarios	e854c7fb-d121-4609-9406-a68b57c5d015	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "e854c7fb-d121-4609-9406-a68b57c5d015", "nome": "Deborah Ilza da Rocha", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
497	funcionarios	6dccbf91-0e1b-4c60-ad4e-2201bf6f604b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "6dccbf91-0e1b-4c60-ad4e-2201bf6f604b", "nome": "Hosana Martins Meireles Alves", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
498	funcionarios	4ec0eefa-5631-4acb-a860-c3d912e8a49b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "4ec0eefa-5631-4acb-a860-c3d912e8a49b", "nome": "Milene dos Santos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
499	funcionarios	087e3cd2-6585-4017-a157-c0e928dd3ba0	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "087e3cd2-6585-4017-a157-c0e928dd3ba0", "nome": "Harielle Franco da Silva", "ativo": true, "funcao": "Auxiliar de Biblioteca", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
500	funcionarios	b4ab1d0c-6771-40c9-8fab-1abf89022f2a	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "b4ab1d0c-6771-40c9-8fab-1abf89022f2a", "nome": "Josiane Pereira da Silva", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
501	funcionarios	ef1f82ae-0280-4a56-a202-0dd8d17754d2	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "ef1f82ae-0280-4a56-a202-0dd8d17754d2", "nome": "Aline Ferreira dos Santos", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
502	funcionarios	95052799-fdc9-4417-919b-f83b7427ba7d	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "95052799-fdc9-4417-919b-f83b7427ba7d", "nome": "Jeane da Silva Borges", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
503	funcionarios	0983b14c-6913-4ff1-80b0-fb4e17b6f43e	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "0983b14c-6913-4ff1-80b0-fb4e17b6f43e", "nome": "Renato Oliveira Silva", "ativo": true, "funcao": "Professor de Educação Física", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
504	funcionarios	4e0244fa-0643-47f7-a1f9-f9cb19fe54da	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "4e0244fa-0643-47f7-a1f9-f9cb19fe54da", "nome": "Joana Nívia Maria dos Santos", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
505	funcionarios	5cff4b53-4d0b-44a0-bad1-dd1cd8475464	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "5cff4b53-4d0b-44a0-bad1-dd1cd8475464", "nome": "Jâny Gomes Amaral", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
506	funcionarios	2f43a5c5-c7e1-46ee-9e00-8db70272e6db	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "2f43a5c5-c7e1-46ee-9e00-8db70272e6db", "nome": "Sandra Izabel Dias", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
507	funcionarios	18e17243-e5d8-4982-8f72-58871951d113	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "18e17243-e5d8-4982-8f72-58871951d113", "nome": "Cléia Rosa de Araújo", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
508	funcionarios	b0eadb70-d93d-44b4-bdb6-34da56b97da7	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "b0eadb70-d93d-44b4-bdb6-34da56b97da7", "nome": "Jucilda Rodrigues da Cruz Oliveira", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
509	funcionarios	b4102aea-2bd9-4320-b10c-102ee8025a94	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "b4102aea-2bd9-4320-b10c-102ee8025a94", "nome": "Danyela Batista de Almeida Silva", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
510	funcionarios	5692d5e0-2894-4b9c-bdbc-542da6b0ebbf	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "5692d5e0-2894-4b9c-bdbc-542da6b0ebbf", "nome": "Agatha Christie Simirames de Souza", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
511	funcionarios	d2a1f208-b304-4e76-8abf-4672a0e92d87	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "d2a1f208-b304-4e76-8abf-4672a0e92d87", "nome": "Munique Mendes Ferreira", "ativo": true, "funcao": "Professora de Educação Física", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
512	funcionarios	71560888-9623-481f-a57f-136b80a6566b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "71560888-9623-481f-a57f-136b80a6566b", "nome": "Dayany Xavier Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
513	funcionarios	9d2a7c31-1a6c-47ab-88b7-7deabb558bed	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "9d2a7c31-1a6c-47ab-88b7-7deabb558bed", "nome": "Maria Aparecida Dias de Oliveira", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
514	funcionarios	3947c8f0-a7d3-4e66-8535-ee798360b195	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "3947c8f0-a7d3-4e66-8535-ee798360b195", "nome": "Adriana Gonçalves da Silva", "ativo": true, "funcao": "Auxiliar de Secretaria", "criado_em": "2026-12-14T01:16:50.82168+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:16:50.82168+00
531	agendamentos	7988d7d4-4de4-4391-8f05-90202b7dd798	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "7988d7d4-4de4-4391-8f05-90202b7dd798", "data": "2026-12-16", "origem": "link", "horario": 7, "criado_em": "2026-12-15T10:12:39.128467+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 10:12:39.128467+00
532	agendamentos	36fdfe8d-2309-4576-a29c-60d0373352c3	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "36fdfe8d-2309-4576-a29c-60d0373352c3", "data": "2026-12-16", "origem": "link", "horario": 8, "criado_em": "2026-12-15T10:12:39.98259+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 10:12:39.98259+00
515	funcionarios	dda189da-2e4b-4251-b6f9-9eb3ad4c6149	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "dda189da-2e4b-4251-b6f9-9eb3ad4c6149", "nome": "Vinicius", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-14T01:44:49.277837+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:44:49.277837+00
516	funcionarios	b431806f-c481-4c5c-a023-75015cbb0b05	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "b431806f-c481-4c5c-a023-75015cbb0b05", "nome": "Walêssia", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-14T01:44:49.277837+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:44:49.277837+00
517	funcionarios	49c3fbd6-ac65-4c27-af65-5408c7bebe19	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "49c3fbd6-ac65-4c27-af65-5408c7bebe19", "nome": "Luana", "ativo": true, "funcao": "Monitora Escolar", "criado_em": "2026-12-14T01:44:49.277837+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	\N	2026-12-14 01:44:49.277837+00
533	agendamentos	588dc67f-1173-404f-aa24-3957f937a545	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "588dc67f-1173-404f-aa24-3957f937a545", "data": "2026-12-16", "origem": "link", "horario": 7, "criado_em": "2026-12-15T10:12:40.363419+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 10:12:40.363419+00
534	agendamentos	978bd37b-1c17-432d-b3ae-c1912384f42e	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "978bd37b-1c17-432d-b3ae-c1912384f42e", "data": "2026-12-16", "origem": "link", "horario": 8, "criado_em": "2026-12-15T10:12:41.016533+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "8a99db2a-a2cb-47bd-8e4d-cfcf8d11143f", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-15 10:12:41.016533+00
553	emprestimos_externos	0c378993-16d1-4461-ae49-188ba4f86119	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0c378993-16d1-4461-ae49-188ba4f86119", "item": "Cama Elastica", "setor": "Secretaria de Cultura", "criado_em": "2026-12-15T11:47:09.876818+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "foto_path": "781f2bb4-2592-497e-bd1e-5036b64eb93d/9c92a061-51e7-4e14-af06-c0dcb85ff6f5.jpg", "quantidade": 1, "quem_levou": "Renan", "prevista_em": "2026-12-22", "retirado_em": "2026-12-15", "encerrado_em": null, "qtd_devolvida": 0, "registrado_por": "9d6b7043-53fc-43b0-8256-4d07e09ecf96"}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-15 11:47:09.876818+00
602	inventarios	a208666d-7177-4531-bb92-1604bdd443ba	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "a208666d-7177-4531-bb92-1604bdd443ba", "primeiro": true, "situacao": "em_andamento", "escola_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "iniciado_em": "2026-12-20T01:35:48.752077+00:00", "concluido_em": null, "iniciado_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "concluido_por": null}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:35:48.752077+00
617	remessas	3bad61b1-d6a6-45b9-bd14-68facafb8c0b	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "numero": 18, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:48:22.030316+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "numero": 18, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:48:22.030316+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:48:22.030316+00
621	remessas	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "numero": 16, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:37:36.64954+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "numero": 16, "origem": "remessa", "recurso": "outro", "situacao": "recebida_com_diferenca", "criada_em": "2026-12-20T01:37:36.64954+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": "2026-12-20T01:52:19.176111+00:00", "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:52:19.176111+00
518	agendamentos	658dc1d9-6fab-424e-9c1f-0c7da9e225d5	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "658dc1d9-6fab-424e-9c1f-0c7da9e225d5", "data": "2026-12-15", "origem": "link", "horario": 3, "criado_em": "2026-12-14T01:49:36.728629+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-14 01:49:36.728629+00
519	agendamentos	dd4bb200-46f3-4381-8b65-307bcd44364d	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "dd4bb200-46f3-4381-8b65-307bcd44364d", "data": "2026-12-15", "origem": "link", "horario": 4, "criado_em": "2026-12-14T01:49:37.000652+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "41fe7b2e-ca5a-4b76-a4e3-76a8bc4db753", "funcionario_id": "8b36e887-51af-4ed4-99f8-c985a3cc314d", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-14 01:49:37.000652+00
535	emprestimos	2aeadb4f-0c2a-4532-bafc-1a1bbed97570	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "2aeadb4f-0c2a-4532-bafc-1a1bbed97570", "ano": null, "turno": "Manhã", "livro_id": "0c885353-2b0d-426d-b91c-134939cad807", "criado_em": "2026-12-15T10:41:21.1869+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Stephen Dias Barreto", "leitor_tipo": "professor", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 10:41:21.1869+00
554	inventarios	4d71dfcd-a69f-4782-aaf8-2873b329af1f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "primeiro": true, "situacao": "em_andamento", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "iniciado_em": "2026-12-18T11:29:32.201697+00:00", "concluido_em": null, "iniciado_por": "9d6b7043-53fc-43b0-8256-4d07e09ecf96", "concluido_por": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
555	inventario_itens	d438fed1-9759-4a64-b45b-01f6b41e8a2e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "d438fed1-9759-4a64-b45b-01f6b41e8a2e", "item_id": "c148b80f-0243-41cb-b855-a62d243493a9", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 21.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
556	inventario_itens	49b1c551-c9b2-427f-a17a-6c0156b34219	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "49b1c551-c9b2-427f-a17a-6c0156b34219", "item_id": "acd02483-51ff-4330-80e2-96928a8eb04b", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 3.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
557	inventario_itens	b4af75d4-7e94-493a-a440-fc985e08d1f4	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b4af75d4-7e94-493a-a440-fc985e08d1f4", "item_id": "dd29e843-6ee3-475f-b717-29dd3c767b89", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 12.500, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
558	inventario_itens	218092aa-898e-4d4c-b74a-f3dd8516a2a8	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "218092aa-898e-4d4c-b74a-f3dd8516a2a8", "item_id": "50b431c8-84fc-40fd-9e1e-8fa9fdf6676e", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 2.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
559	inventario_itens	3c5a3552-2c3d-41e7-a6f1-3f0341894f1e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "3c5a3552-2c3d-41e7-a6f1-3f0341894f1e", "item_id": "da12967c-8373-4872-aa08-d25ce4716df5", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 45.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
560	inventario_itens	912de939-db8f-4891-9445-2f330117d9a1	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "912de939-db8f-4891-9445-2f330117d9a1", "item_id": "cbf715f0-fda5-4ca5-a33b-ffb658ea437e", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 32.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
561	inventario_itens	2d4c4ac8-f11a-44af-92dc-16e6443b5e4c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2d4c4ac8-f11a-44af-92dc-16e6443b5e4c", "item_id": "e21e7712-f473-4a97-978d-007aba9a58a5", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 18.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
562	inventario_itens	77d0a134-54da-4ce0-ad87-752041ffb3af	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "77d0a134-54da-4ce0-ad87-752041ffb3af", "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": "43588339-e032-4bbf-936a-d140c4b34410", "diferenca": null, "qtd_contada": null, "qtd_sistema": 14.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
563	inventario_itens	5d87ad2f-38e9-422e-8e17-edb6a278b31d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "5d87ad2f-38e9-422e-8e17-edb6a278b31d", "item_id": "a0109c35-1ceb-4bad-abc7-674bd94189ad", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 5.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
564	inventario_itens	24049409-f428-43e0-997e-9dc4fbd0f4d2	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "24049409-f428-43e0-997e-9dc4fbd0f4d2", "item_id": "cc47e8ba-3f5d-4403-87f4-aadacabac70f", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 8.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
565	inventario_itens	a5020a01-ab88-42d3-8504-42b162c1fdff	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a5020a01-ab88-42d3-8504-42b162c1fdff", "item_id": "819bd3bc-5aa1-4303-823a-c7216879be95", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 11.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
566	inventario_itens	9f485d61-8783-45ca-b896-08a8f6a51c71	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9f485d61-8783-45ca-b896-08a8f6a51c71", "item_id": "c6348adc-2ad7-4e20-8a7a-2845a7b8e211", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 4.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
567	inventario_itens	59629db4-fcfc-4e05-a228-2aa7ea73ce8e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "59629db4-fcfc-4e05-a228-2aa7ea73ce8e", "item_id": "1b9c928b-dddf-42ba-9882-36af925739b8", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 18.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
568	inventario_itens	3abe9798-ed35-40c6-a506-8a83cd7dd532	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "3abe9798-ed35-40c6-a506-8a83cd7dd532", "item_id": "27726837-f8fe-444f-84a1-c0a570f12e80", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 5.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
520	livros	62863518-9830-4554-b784-8171b9ad3e8c	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "62863518-9830-4554-b784-8171b9ad3e8c", "ativo": true, "autor": "Suzi Aguiar", "titulo": "Bagunça Colorida", "assunto": "Literatura infantil", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/ed824823-2930-486c-9de2-ccb09171e6a8.jpg", "criado_em": "2026-12-14T10:26:07.604639+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "574445351732"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:26:07.604639+00
536	emprestimos	2aeadb4f-0c2a-4532-bafc-1a1bbed97570	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "2aeadb4f-0c2a-4532-bafc-1a1bbed97570", "ano": null, "turno": "Manhã", "livro_id": "0c885353-2b0d-426d-b91c-134939cad807", "criado_em": "2026-12-15T10:41:21.1869+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Stephen Dias Barreto", "leitor_tipo": "professor", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	{"id": "2aeadb4f-0c2a-4532-bafc-1a1bbed97570", "ano": null, "turno": "Manhã", "livro_id": "0c885353-2b0d-426d-b91c-134939cad807", "criado_em": "2026-12-15T10:41:21.1869+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Stephen Dias Barreto", "leitor_tipo": "professor", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": "2026-12-15", "devolvido_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 10:42:08.756971+00
569	inventario_itens	6db750a6-c24d-445e-81c7-f4ea2cdee043	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "6db750a6-c24d-445e-81c7-f4ea2cdee043", "item_id": "487921fe-f31e-4146-9605-d80a1911d03f", "sala_id": "43588339-e032-4bbf-936a-d140c4b34410", "diferenca": null, "qtd_contada": null, "qtd_sistema": 7.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
570	inventario_itens	25f94318-aa61-4a1f-8c8b-73694d717d74	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "25f94318-aa61-4a1f-8c8b-73694d717d74", "item_id": "2fe3f1f1-ee19-40c0-899d-dd9396a945bd", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 12.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
571	inventario_itens	4ccb7601-ba6a-4501-b556-70dd16d82f10	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "4ccb7601-ba6a-4501-b556-70dd16d82f10", "item_id": "6a579354-ca0c-448a-acad-234d1b2f64a3", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 7.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
572	inventario_itens	f804a428-3871-4b8b-b62a-cb43be698149	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f804a428-3871-4b8b-b62a-cb43be698149", "item_id": "cc73eb4b-3d97-4173-b5bb-d72c93f062aa", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 12.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
573	inventario_itens	46c2daa7-c211-4cfb-b83a-2fed474d9b10	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "46c2daa7-c211-4cfb-b83a-2fed474d9b10", "item_id": "442726d7-8c5b-46b5-b83f-c5688659ea92", "sala_id": "43588339-e032-4bbf-936a-d140c4b34410", "diferenca": null, "qtd_contada": null, "qtd_sistema": 30.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
574	inventario_itens	464acd97-2fac-4b83-8864-66e8958e60f0	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "464acd97-2fac-4b83-8864-66e8958e60f0", "item_id": "9455d5b2-e354-497a-bbc2-bd73e73d5728", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 260.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
575	inventario_itens	1e06aaa6-d501-416e-8d22-4eedf56e03ce	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1e06aaa6-d501-416e-8d22-4eedf56e03ce", "item_id": "76019acd-c384-4fef-8e87-9fa514e1bf99", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 9.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
576	inventario_itens	3778fe6c-03c3-4eca-a74e-c7dd3db2caa3	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "3778fe6c-03c3-4eca-a74e-c7dd3db2caa3", "item_id": "4a308bb2-2d3c-474e-8da8-baf08344290b", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 4.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
577	inventario_itens	da896f0f-3d42-4d2a-a98f-32d6a2658e38	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "da896f0f-3d42-4d2a-a98f-32d6a2658e38", "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 3.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
578	inventario_itens	c1dff625-be4a-4b6e-aa85-f26c04550c30	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c1dff625-be4a-4b6e-aa85-f26c04550c30", "item_id": "60f99516-d767-4599-a785-ee79df23c20e", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 7.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
579	inventario_itens	a39f67f6-d161-4614-b008-7e0530e618fa	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a39f67f6-d161-4614-b008-7e0530e618fa", "item_id": "67219268-5716-447d-a02f-eab88788a76b", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 120.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
580	inventario_itens	1207363d-608f-4f79-8d9b-671d8375cfb9	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1207363d-608f-4f79-8d9b-671d8375cfb9", "item_id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 18.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
581	inventario_itens	8ccfd6fc-5bcc-4dcb-9ef1-2233de15ce81	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "8ccfd6fc-5bcc-4dcb-9ef1-2233de15ce81", "item_id": "2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 0.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
582	inventario_itens	71f1a95c-93a2-4218-bfa2-a4b6080d4dec	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "71f1a95c-93a2-4218-bfa2-a4b6080d4dec", "item_id": "447c448f-6b36-429b-96dd-8507a45fe70d", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 40.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
311	itens	487921fe-f31e-4146-9605-d80a1911d03f	INSERT	\N	\N	{"id": "487921fe-f31e-4146-9605-d80a1911d03f", "nome": "[TESTE] Detergente 500 ml", "ativo": true, "unidade": "frasco", "categoria": "limpeza", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
521	livros	f92b4d3b-219e-4345-a43b-6237a35909c9	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f92b4d3b-219e-4345-a43b-6237a35909c9", "ativo": true, "autor": "Shefali Kaushik", "titulo": "A banana que queria ter sementes", "assunto": "Literatura infantil", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/5f47f1c6-57cc-48b0-b818-ddfd0f4def1a.jpg", "criado_em": "2026-12-14T10:27:42.860553+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "9788542404449"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:27:42.860553+00
537	remessas	596f7b4e-e29b-4513-8850-0101404496e8	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "596f7b4e-e29b-4513-8850-0101404496e8", "numero": 12, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-15T10:55:50.90657+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": null, "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-15", "entregue_por": "Renan", "local_compra": "Bom Preço", "recebida_por": null, "validada_por": null, "recurso_outro": null, "cadastrada_por": "71172bab-1f3c-440c-a9b2-497011b80f98", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:50.90657+00
538	remessa_itens	ec1ce20c-8933-41ff-a0e2-6380508296b7	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "ec1ce20c-8933-41ff-a0e2-6380508296b7", "motivo": null, "item_id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "sala_id": null, "situacao": "pendente", "remessa_id": "596f7b4e-e29b-4513-8850-0101404496e8", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:51.660926+00
539	remessa_itens	d5178cda-e5ef-400b-ad88-d61d36ded8b5	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "d5178cda-e5ef-400b-ad88-d61d36ded8b5", "motivo": null, "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": null, "situacao": "pendente", "remessa_id": "596f7b4e-e29b-4513-8850-0101404496e8", "qtd_enviada": 5.000, "qtd_recebida": null, "qtd_enviada_original": 5.000}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:51.660926+00
540	remessas	b8fd49c8-25ae-4e16-8751-81018f932d60	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "numero": 13, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-15T10:55:52.429217+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": null, "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-15", "entregue_por": "Renan", "local_compra": "Bom Preço", "recebida_por": null, "validada_por": null, "recurso_outro": null, "cadastrada_por": "71172bab-1f3c-440c-a9b2-497011b80f98", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:52.429217+00
541	remessa_itens	4de95fb6-3c36-4275-b43d-7dda51605bf1	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "4de95fb6-3c36-4275-b43d-7dda51605bf1", "motivo": null, "item_id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "sala_id": null, "situacao": "pendente", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:53.06844+00
542	remessa_itens	8348afb9-1c0b-4343-a2b1-0d2303a301c0	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "8348afb9-1c0b-4343-a2b1-0d2303a301c0", "motivo": null, "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": null, "situacao": "pendente", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 5.000, "qtd_recebida": null, "qtd_enviada_original": 5.000}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:53.06844+00
543	remessa_itens	8348afb9-1c0b-4343-a2b1-0d2303a301c0	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "8348afb9-1c0b-4343-a2b1-0d2303a301c0", "motivo": null, "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": null, "situacao": "pendente", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 5.000, "qtd_recebida": null, "qtd_enviada_original": 5.000}	{"id": "8348afb9-1c0b-4343-a2b1-0d2303a301c0", "motivo": null, "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "sala_id": null, "situacao": "pendente", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 5.000}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:56:27.111464+00
583	inventario_itens	11fa3a60-2e2c-4399-8c45-32b5a3bfc6a6	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "11fa3a60-2e2c-4399-8c45-32b5a3bfc6a6", "item_id": "9b27e840-ae27-48d5-a439-f83e857380bb", "sala_id": "43588339-e032-4bbf-936a-d140c4b34410", "diferenca": null, "qtd_contada": null, "qtd_sistema": 25.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
584	inventario_itens	2a4ccd4a-2ab1-41f3-b49f-9c4d9922108e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2a4ccd4a-2ab1-41f3-b49f-9c4d9922108e", "item_id": "85879c4e-515a-4edd-adda-a5bf3b76713d", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 10.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
585	inventario_itens	67638c1c-44ed-4224-a97b-d3a483595b12	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "67638c1c-44ed-4224-a97b-d3a483595b12", "item_id": "84c56cfb-733e-43e2-a44b-f4d28b833d30", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 25.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
586	inventario_itens	b92d2820-0abf-49e5-ad6e-616d6467df19	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b92d2820-0abf-49e5-ad6e-616d6467df19", "item_id": "aa51bfc9-eba3-4234-9b48-6fb67a012e7b", "sala_id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "diferenca": null, "qtd_contada": null, "qtd_sistema": 9.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
587	inventario_itens	75889a27-ec9c-4d0a-9b35-6567644677ce	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "75889a27-ec9c-4d0a-9b35-6567644677ce", "item_id": "459000f1-4113-45c0-8a8a-193d2f2284cd", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 6.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
588	inventario_itens	97dc9c44-8774-4119-b19d-0b86e83ea1b3	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "97dc9c44-8774-4119-b19d-0b86e83ea1b3", "item_id": "c73e2d9e-eca7-4b5d-b640-3a12662de68a", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 8.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
589	inventario_itens	90a6b57e-fb26-48d6-8216-90ce23494eca	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "90a6b57e-fb26-48d6-8216-90ce23494eca", "item_id": "f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 6.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
590	inventario_itens	4fffd10d-6ef9-40b4-831f-463cbeff2f8f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "4fffd10d-6ef9-40b4-831f-463cbeff2f8f", "item_id": "36aedcf0-2273-42fd-9f61-4e655e791420", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 8.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
522	livros	0c885353-2b0d-426d-b91c-134939cad807	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "0c885353-2b0d-426d-b91c-134939cad807", "ativo": true, "autor": "Cristina Klein", "titulo": "Animais fofinhos", "assunto": "Literatura infantil", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/8b6a5699-8027-490d-b654-c62306be83fa.jpg", "criado_em": "2026-12-14T10:29:21.954615+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "9788581022727"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:29:21.954615+00
544	itens	6fcaa715-0b0e-43ea-8f42-c2a629ea6faf	INSERT	\N	\N	{"id": "6fcaa715-0b0e-43ea-8f42-c2a629ea6faf", "nome": "Bombril", "ativo": true, "unidade": "Pc", "categoria": "limpeza", "criado_em": "2026-12-15T11:00:54.403028+00:00"}	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 11:00:54.403028+00
591	inventario_itens	940e33e2-446c-4e55-88d2-70dda7f48e76	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "940e33e2-446c-4e55-88d2-70dda7f48e76", "item_id": "92333257-ce61-4175-8c2a-43a31d10e931", "sala_id": "43588339-e032-4bbf-936a-d140c4b34410", "diferenca": null, "qtd_contada": null, "qtd_sistema": 11.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
592	inventario_itens	a9d768ac-4c96-4db9-a432-9bf21f7b38f6	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a9d768ac-4c96-4db9-a432-9bf21f7b38f6", "item_id": "65d74200-e71f-469a-85d5-599c9d989325", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "diferenca": null, "qtd_contada": null, "qtd_sistema": 14.000, "inventario_id": "4d71dfcd-a69f-4782-aaf8-2873b329af1f", "justificativa": null}	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-18 11:29:32.201697+00
603	itens	92659717-d51b-40c4-b654-efdf3f53d821	INSERT	\N	\N	{"id": "92659717-d51b-40c4-b654-efdf3f53d821", "nome": "Cartucho de Tinta", "ativo": true, "unidade": "UN", "categoria": "pedagogico", "criado_em": "2026-12-20T01:36:43.915407+00:00"}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:36:43.915407+00
604	inventario_itens	6c03a107-df83-49fd-907b-a967c56cf030	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": null, "qtd_contada": null, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": null}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:36:44.204294+00
605	inventario_itens	6c03a107-df83-49fd-907b-a967c56cf030	UPDATE	b849f236-19ef-460e-92b7-3f2e07472d07	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": null, "qtd_contada": null, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": null}	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": null, "qtd_contada": 10.000, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": null}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:36:59.851138+00
606	inventario_itens	6c03a107-df83-49fd-907b-a967c56cf030	UPDATE	b849f236-19ef-460e-92b7-3f2e07472d07	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": null, "qtd_contada": 10.000, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": null}	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": null, "qtd_contada": 10.000, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": "tem 10"}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:12.140505+00
607	inventario_itens	6c03a107-df83-49fd-907b-a967c56cf030	UPDATE	b849f236-19ef-460e-92b7-3f2e07472d07	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": null, "qtd_contada": 10.000, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": "tem 10"}	{"id": "6c03a107-df83-49fd-907b-a967c56cf030", "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "diferenca": 10.000, "qtd_contada": 10.000, "qtd_sistema": 0.000, "inventario_id": "a208666d-7177-4531-bb92-1604bdd443ba", "justificativa": "tem 10"}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:14.605214+00
608	inventarios	a208666d-7177-4531-bb92-1604bdd443ba	UPDATE	b849f236-19ef-460e-92b7-3f2e07472d07	{"id": "a208666d-7177-4531-bb92-1604bdd443ba", "primeiro": true, "situacao": "em_andamento", "escola_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "iniciado_em": "2026-12-20T01:35:48.752077+00:00", "concluido_em": null, "iniciado_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "concluido_por": null}	{"id": "a208666d-7177-4531-bb92-1604bdd443ba", "primeiro": true, "situacao": "concluido", "escola_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "iniciado_em": "2026-12-20T01:35:48.752077+00:00", "concluido_em": "2026-12-20T01:37:14.605214+00:00", "iniciado_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "concluido_por": "9593651f-56b5-4062-8aa3-61a6152abf33"}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:14.605214+00
609	remessas	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "numero": 16, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:37:36.64954+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:36.64954+00
610	remessa_itens	cffb373b-1e32-44d1-9ce2-596a41091aa2	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "cffb373b-1e32-44d1-9ce2-596a41091aa2", "motivo": null, "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": null, "situacao": "pendente", "remessa_id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "qtd_enviada": 1.000, "qtd_recebida": null, "qtd_enviada_original": 1.000}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:36.64954+00
611	remessas	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "numero": 16, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:37:36.64954+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "numero": 16, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:37:36.64954+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:36.64954+00
523	livros	7719e9f8-729a-474a-8f80-9ea8eec2f9d9	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "7719e9f8-729a-474a-8f80-9ea8eec2f9d9", "ativo": true, "autor": "Marta Lagarta", "titulo": "A menina que ia para longe", "assunto": "Literatura infantil", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/204d04e3-536a-463c-8d4a-578c86ea356a.jpg", "criado_em": "2026-12-14T10:30:57.098607+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "9788585500764"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:30:57.098607+00
545	emprestimos	bb36daef-509f-450b-81cb-1d157d473019	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "bb36daef-509f-450b-81cb-1d157d473019", "ano": null, "turno": "Manhã", "livro_id": "0c885353-2b0d-426d-b91c-134939cad807", "criado_em": "2026-12-15T11:15:20.756382+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Sthepen Dias Barreto", "leitor_tipo": "professor", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 11:15:20.756382+00
546	emprestimos	bb36daef-509f-450b-81cb-1d157d473019	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "bb36daef-509f-450b-81cb-1d157d473019", "ano": null, "turno": "Manhã", "livro_id": "0c885353-2b0d-426d-b91c-134939cad807", "criado_em": "2026-12-15T11:15:20.756382+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Sthepen Dias Barreto", "leitor_tipo": "professor", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	{"id": "bb36daef-509f-450b-81cb-1d157d473019", "ano": null, "turno": "Manhã", "livro_id": "0c885353-2b0d-426d-b91c-134939cad807", "criado_em": "2026-12-15T11:15:20.756382+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": null, "leitor_nome": "Sthepen Dias Barreto", "leitor_tipo": "professor", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": "2026-12-15", "devolvido_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 11:15:54.74697+00
593	salas	ad459afa-d4e5-41f6-b548-e61ffca371a7	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "ad459afa-d4e5-41f6-b548-e61ffca371a7", "nome": "Material do tempo integral", "tipo": "regular", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	{"id": "ad459afa-d4e5-41f6-b548-e61ffca371a7", "nome": "Material do tempo integral", "tipo": "integral", "ativa": true, "criado_em": "2026-12-11T00:32:03.512754+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-18 11:59:33.200319+00
226	livros	8699016f-e9fb-4f73-b56a-da207a6cc00a	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "8699016f-e9fb-4f73-b56a-da207a6cc00a", "ativo": true, "autor": "Aluísio Azevedo", "titulo": "O Cortiço", "assunto": "Romance e contos", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/722ce2b0-04d0-4665-916e-83be76a68a02.jpg", "criado_em": "2026-12-13T04:40:49.020494+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "9788508040742"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 04:40:49.020494+00
227	emprestimos	4dbe17e1-8dd5-48ca-a1e2-37c71717977f	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "4dbe17e1-8dd5-48ca-a1e2-37c71717977f", "ano": "5º ano", "turno": "Integral", "livro_id": "8699016f-e9fb-4f73-b56a-da207a6cc00a", "criado_em": "2026-12-13T04:43:07.545884+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": "Mirian", "leitor_nome": "LUIS HENRIQUE", "leitor_tipo": "aluno", "prevista_em": "2026-12-20", "retirado_em": "2026-12-13", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 04:43:07.545884+00
228	escolas	21bf6222-635d-4b6d-9fdf-0d196af12976	INSERT	21bf6222-635d-4b6d-9fdf-0d196af12976	\N	{"id": "21bf6222-635d-4b6d-9fdf-0d196af12976", "nome": "Pequeno príncipe", "ativa": true, "criado_em": "2026-12-13T11:20:56.855569+00:00", "localidade": "Curral de Dentro"}	ebceeaa5-7690-41b2-822f-30e3765442af	2026-12-13 11:20:56.855569+00
229	funcionarios	15727fc4-837f-4d27-8b45-b31348131653	INSERT	21bf6222-635d-4b6d-9fdf-0d196af12976	\N	{"id": "15727fc4-837f-4d27-8b45-b31348131653", "nome": "PP", "ativo": true, "funcao": "direção", "criado_em": "2026-12-13T11:22:46.311721+00:00", "escola_id": "21bf6222-635d-4b6d-9fdf-0d196af12976"}	ebceeaa5-7690-41b2-822f-30e3765442af	2026-12-13 11:22:46.311721+00
230	usuarios	c5c84ee8-46b5-42a1-8d3c-be146c2873f8	INSERT	21bf6222-635d-4b6d-9fdf-0d196af12976	\N	{"id": "c5c84ee8-46b5-42a1-8d3c-be146c2873f8", "nome": "pp teste", "ativo": true, "numero": "12345678", "perfil": "direcao", "criado_em": "2026-12-13T11:41:59.458695+00:00", "escola_id": "21bf6222-635d-4b6d-9fdf-0d196af12976"}	\N	2026-12-13 11:41:59.458695+00
231	escolas	781f2bb4-2592-497e-bd1e-5036b64eb93d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nome": "[TESTE] Escola de Teste", "ativa": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "logo_path": null, "localidade": "Curral de Dentro"}	\N	2026-12-13 21:39:51.091023+00
232	salas	1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1", "nome": "Material pedagógico", "ativa": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
233	salas	8813bebe-5e81-4585-a2c5-b6ea2058492d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "8813bebe-5e81-4585-a2c5-b6ea2058492d", "nome": "Material do tempo integral", "ativa": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
234	salas	43588339-e032-4bbf-936a-d140c4b34410	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "43588339-e032-4bbf-936a-d140c4b34410", "nome": "Almoxarifado de limpeza", "ativa": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
235	salas	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "nome": "Sala de merenda", "ativa": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
236	funcionarios	2aa2be29-d730-46ec-b4b8-e9e0b1e76503	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2aa2be29-d730-46ec-b4b8-e9e0b1e76503", "nome": "Adriana Gonçalves da Silva", "ativo": false, "funcao": "Auxiliar de Secretaria", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
237	funcionarios	5a62c478-6d90-4b18-ac00-66bf44967127	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "5a62c478-6d90-4b18-ac00-66bf44967127", "nome": "Agatha Christie Simirames de Souza", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
238	funcionarios	d6350ed3-1e1f-42e3-9955-778d7c634a4d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "d6350ed3-1e1f-42e3-9955-778d7c634a4d", "nome": "Aline Ferreira dos Santos", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
239	funcionarios	b94cb0bb-3b83-49e9-8ac0-ba449338b1f6	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b94cb0bb-3b83-49e9-8ac0-ba449338b1f6", "nome": "Amanda Ferreira Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
240	funcionarios	bf2033d3-a61d-4134-9638-3ecf5f17fd85	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "bf2033d3-a61d-4134-9638-3ecf5f17fd85", "nome": "Ana Claudia dos Santos Ribeiro", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
241	funcionarios	01851d77-37b3-446a-9620-823c29995e67	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "01851d77-37b3-446a-9620-823c29995e67", "nome": "Anizeth Pereira Lucas", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
242	funcionarios	572c672c-bacb-4422-844d-a2f4f6e63126	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "572c672c-bacb-4422-844d-a2f4f6e63126", "nome": "Cláudia Cristina de Sousa Melo", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
243	funcionarios	df779893-2f35-435a-9b39-b725e746142a	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "df779893-2f35-435a-9b39-b725e746142a", "nome": "Cledmar Machado Teixeira", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
244	funcionarios	7509e805-ecdc-4766-9888-5fadb440cf37	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7509e805-ecdc-4766-9888-5fadb440cf37", "nome": "Daianny Alves Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
245	funcionarios	57b05b81-98d7-4b7b-a13f-4345b3daa327	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "57b05b81-98d7-4b7b-a13f-4345b3daa327", "nome": "Danyela Batista de Almeida Silva", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
246	funcionarios	f629ac5c-78cc-4f92-b999-6f705c687731	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f629ac5c-78cc-4f92-b999-6f705c687731", "nome": "Dayany Xavier Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
247	funcionarios	7172ee33-1502-43d3-8199-df5964dd3f95	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7172ee33-1502-43d3-8199-df5964dd3f95", "nome": "Deborah Gomes Teixeira Rocha", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
248	funcionarios	c0d17299-c230-45fc-aed5-8a9b3743d6e4	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c0d17299-c230-45fc-aed5-8a9b3743d6e4", "nome": "Deborah Ilza da Rocha", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
249	funcionarios	007c5143-a53a-4f6c-aaad-91e5d40fec10	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "007c5143-a53a-4f6c-aaad-91e5d40fec10", "nome": "Dulcynéia Alves de Oliveira", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
250	funcionarios	f13f5c8a-e376-4fb7-958c-b72d9b7c5620	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f13f5c8a-e376-4fb7-958c-b72d9b7c5620", "nome": "Edilane Gomes Martins", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
251	funcionarios	ac828fc2-2b28-4b51-b241-4fb21f9edaa7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "ac828fc2-2b28-4b51-b241-4fb21f9edaa7", "nome": "Erlice Alves Ferreira", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
252	funcionarios	ea51c051-4990-43d9-92e9-d60599b2d49b	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "ea51c051-4990-43d9-92e9-d60599b2d49b", "nome": "Evani Cardoso da Cruz", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
253	funcionarios	13e65b5d-755a-4884-95b3-e3835dbd45ed	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "13e65b5d-755a-4884-95b3-e3835dbd45ed", "nome": "Ewa Vanessa Martins Santos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
254	funcionarios	2700fd88-9c13-4438-90a9-041de975438a	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2700fd88-9c13-4438-90a9-041de975438a", "nome": "Fabianna Ferreira de Almeida", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
255	funcionarios	de5122de-4ccc-412d-b85c-6592a99ce415	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "de5122de-4ccc-412d-b85c-6592a99ce415", "nome": "Fernanda Gomes Silva", "ativo": true, "funcao": "Monitora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
256	funcionarios	5cb62f56-3f85-45a1-bfc8-9718fbc384be	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "5cb62f56-3f85-45a1-bfc8-9718fbc384be", "nome": "Genisvaldo Costa Ferreira", "ativo": true, "funcao": "Auxiliar de Serviços Gerais", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
257	funcionarios	7e8f5f69-1464-43c4-8db2-7e493e164f23	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7e8f5f69-1464-43c4-8db2-7e493e164f23", "nome": "Giane Costa Lima Sena", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
258	funcionarios	e54d42a8-aec3-461e-83b9-97f8f344e8ee	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "e54d42a8-aec3-461e-83b9-97f8f344e8ee", "nome": "Gizélia Pereira Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
259	funcionarios	0e7f4b13-be99-4e4f-bfc6-e27130fd92b3	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0e7f4b13-be99-4e4f-bfc6-e27130fd92b3", "nome": "Harielle Franco da Silva", "ativo": true, "funcao": "Auxiliar de Biblioteca", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
260	funcionarios	c07c8d05-d469-4f9c-b5cc-272310bbc79d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c07c8d05-d469-4f9c-b5cc-272310bbc79d", "nome": "Herica Pereira Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
261	funcionarios	154861b8-105e-442a-939e-2b89061ea13e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "154861b8-105e-442a-939e-2b89061ea13e", "nome": "Hosana Martins Meireles Alves", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
262	funcionarios	86ec577c-ffa8-423c-ba4c-d386aa836064	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "86ec577c-ffa8-423c-ba4c-d386aa836064", "nome": "Iraneide Alves Moreira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
263	funcionarios	1861b286-89d7-40cc-bf9a-315a8f208013	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1861b286-89d7-40cc-bf9a-315a8f208013", "nome": "Irene Gonçalves Pereira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
264	funcionarios	6812e5f8-b693-4529-b2f0-4cf17956060c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "6812e5f8-b693-4529-b2f0-4cf17956060c", "nome": "Janay Fernando de Souza", "ativo": true, "funcao": "Vice-Diretora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
265	funcionarios	7479d50d-36c5-4b1b-bf4e-1e6f88526d15	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7479d50d-36c5-4b1b-bf4e-1e6f88526d15", "nome": "Jâny Gomes Amaral", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
266	funcionarios	3f84f538-322c-483c-a1c8-fb6a8fcaa7db	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "3f84f538-322c-483c-a1c8-fb6a8fcaa7db", "nome": "Jeane da Silva Borges", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
267	funcionarios	bf8a2e0e-774a-4e79-af2e-40e49d43b9f5	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "bf8a2e0e-774a-4e79-af2e-40e49d43b9f5", "nome": "Joana Nívia Maria dos Santos", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
268	funcionarios	1aad2426-a849-405e-9658-e70e15b854d3	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1aad2426-a849-405e-9658-e70e15b854d3", "nome": "Joelma Assis de Souza", "ativo": true, "funcao": "Vice-Diretora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
269	funcionarios	6948e6e4-cb00-4071-a063-fae1962661d7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "6948e6e4-cb00-4071-a063-fae1962661d7", "nome": "Josiane Pereira da Silva", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
270	funcionarios	02a87db0-96f7-487b-9c06-1f69806f02fa	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "02a87db0-96f7-487b-9c06-1f69806f02fa", "nome": "Jucilda Rodrigues da Cruz Oliveira", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
271	funcionarios	2c9649e7-6f2b-45fa-8550-ad5546ebc793	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2c9649e7-6f2b-45fa-8550-ad5546ebc793", "nome": "Jussania Moreira Almeida", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
272	funcionarios	0643b663-308e-41e7-98a0-0d1113ab4890	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0643b663-308e-41e7-98a0-0d1113ab4890", "nome": "Karla Teixeira Cardoso", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
273	funcionarios	1d241aeb-dfab-4c67-b63d-33047cc36889	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1d241aeb-dfab-4c67-b63d-33047cc36889", "nome": "Kyarah Figueira Abreu", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
274	funcionarios	42ea9321-2717-447d-93ef-963680d28174	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "42ea9321-2717-447d-93ef-963680d28174", "nome": "Leydy Laylla Brandão", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
275	funcionarios	2c8d4660-b8f6-4099-a460-efb3de21e6ba	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2c8d4660-b8f6-4099-a460-efb3de21e6ba", "nome": "Leylliane Lorença de Freitas", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
276	funcionarios	012487cb-e0a5-4d70-8f8a-a4378688aa86	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "012487cb-e0a5-4d70-8f8a-a4378688aa86", "nome": "Lucinéia Inacia de Araújo", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
277	funcionarios	82528054-e5e5-4075-a594-d46000899257	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "82528054-e5e5-4075-a594-d46000899257", "nome": "Margareth de Souza Almeida", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
278	funcionarios	f412f473-29fe-4f21-a46f-d3a49cccb0f4	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f412f473-29fe-4f21-a46f-d3a49cccb0f4", "nome": "Maria Aparecida Dias de Oliveira", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
279	funcionarios	14fc27e1-6079-4667-8258-0b2668e1820f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "14fc27e1-6079-4667-8258-0b2668e1820f", "nome": "Maria da Conceição de Jesus Souza", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
280	funcionarios	f13a4b1d-eed4-4e57-8f35-cffde7a1d499	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f13a4b1d-eed4-4e57-8f35-cffde7a1d499", "nome": "Maria Helena de Jesus Pereira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
281	funcionarios	03c3b588-fb73-4cab-9643-c03490e618f7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "03c3b588-fb73-4cab-9643-c03490e618f7", "nome": "Maria Júlia Santana de Souza Campos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
282	funcionarios	624dfd89-8de9-4b01-82cb-40ad545240ba	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "624dfd89-8de9-4b01-82cb-40ad545240ba", "nome": "Maria Letícia Caçula da Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
283	funcionarios	58b22444-4f2d-49d3-bc36-d41567bc51b4	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "58b22444-4f2d-49d3-bc36-d41567bc51b4", "nome": "Maria Pereira Costa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
284	funcionarios	0cda75dc-a82f-4de6-acfd-3fd32d52f7f5	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0cda75dc-a82f-4de6-acfd-3fd32d52f7f5", "nome": "Maura Pereira da Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
285	funcionarios	0fae035f-bf8b-4f0f-a6e4-25af357326f3	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0fae035f-bf8b-4f0f-a6e4-25af357326f3", "nome": "Milene dos Santos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
312	itens	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	INSERT	\N	\N	{"id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "nome": "[TESTE] Água sanitária 2 L", "ativo": true, "unidade": "frasco", "categoria": "limpeza", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
286	funcionarios	a8e3bd15-237f-4a87-a3d2-c96b8be5b0a5	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a8e3bd15-237f-4a87-a3d2-c96b8be5b0a5", "nome": "Mirian Matias Rosa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
287	funcionarios	a0e8db55-f375-4a79-b209-6f1fcae6f5da	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a0e8db55-f375-4a79-b209-6f1fcae6f5da", "nome": "Munique Mendes Ferreira", "ativo": true, "funcao": "Professora de Educação Física", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
288	funcionarios	0f4ca5b2-3437-4929-8685-517eacdb1488	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0f4ca5b2-3437-4929-8685-517eacdb1488", "nome": "Núbia Caroline Simões", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
289	funcionarios	380f95a3-afe3-47e9-a970-d2e705510a97	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "380f95a3-afe3-47e9-a970-d2e705510a97", "nome": "Renato Oliveira Silva", "ativo": true, "funcao": "Professor de Educação Física", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
290	funcionarios	32335c53-3056-42d0-b5a9-db34f60fe80f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "32335c53-3056-42d0-b5a9-db34f60fe80f", "nome": "Rosa Maria de Jesus", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
291	funcionarios	d545df71-9975-45da-8d9e-c7fbe89810c7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "d545df71-9975-45da-8d9e-c7fbe89810c7", "nome": "Rosilene Soares Rodrigues Moreira", "ativo": true, "funcao": "Auxiliar de Secretaria e Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
292	funcionarios	a237ac96-aa19-417f-bd05-c7a6799d2045	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a237ac96-aa19-417f-bd05-c7a6799d2045", "nome": "Sandra Izabel Dias", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
293	funcionarios	aed546e5-3b5b-4fdc-879a-75c18a1c196d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "aed546e5-3b5b-4fdc-879a-75c18a1c196d", "nome": "Sandra Maria da Cruz", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
294	funcionarios	e6dee1d9-00b9-4cad-a2f9-f28654f0c7d4	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "e6dee1d9-00b9-4cad-a2f9-f28654f0c7d4", "nome": "Sirlene Aparecida Ferreira Lima", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
295	funcionarios	13f13c34-961e-4821-b4a7-58072126e440	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "13f13c34-961e-4821-b4a7-58072126e440", "nome": "Stephen Dias Barreto", "ativo": true, "funcao": "Diretor", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
296	funcionarios	133f3b93-3d4d-4435-8075-f46f93816b73	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "133f3b93-3d4d-4435-8075-f46f93816b73", "nome": "Thalita Franco da Silva", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
297	funcionarios	0f61bc0d-fc41-49e3-8e63-2743beb41bc8	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0f61bc0d-fc41-49e3-8e63-2743beb41bc8", "nome": "Vailson Gomes dos Santos", "ativo": true, "funcao": "Professor de Educação Física", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
298	funcionarios	e4ec3b20-8a07-4a31-b559-10293e7b1e76	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "e4ec3b20-8a07-4a31-b559-10293e7b1e76", "nome": "Vilma Gomes da Costa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
299	funcionarios	2f23884f-ba01-46aa-a4a7-ac74fb519785	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2f23884f-ba01-46aa-a4a7-ac74fb519785", "nome": "Zenesina Rodrigues Rosa", "ativo": true, "funcao": "Monitora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
300	funcionarios	ea08e4eb-c438-4c76-9e0e-71d0c0d30b3c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "ea08e4eb-c438-4c76-9e0e-71d0c0d30b3c", "nome": "Zilda da Cruz Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
301	funcionarios	59744f1f-d328-4bc0-8c9b-ee01a2915dca	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "59744f1f-d328-4bc0-8c9b-ee01a2915dca", "nome": "Luthyeny", "ativo": true, "funcao": "Auxiliar de Secretaria", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
302	itens	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	INSERT	\N	\N	{"id": "cbf715f0-fda5-4ca5-a33b-ffb658ea437e", "nome": "[TESTE] Arroz agulhinha 5 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
303	itens	36aedcf0-2273-42fd-9f61-4e655e791420	INSERT	\N	\N	{"id": "36aedcf0-2273-42fd-9f61-4e655e791420", "nome": "[TESTE] Feijão carioca 1 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
304	itens	c148b80f-0243-41cb-b855-a62d243493a9	INSERT	\N	\N	{"id": "c148b80f-0243-41cb-b855-a62d243493a9", "nome": "[TESTE] Óleo de soja 900 ml", "ativo": true, "unidade": "frasco", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
305	itens	447c448f-6b36-429b-96dd-8507a45fe70d	INSERT	\N	\N	{"id": "447c448f-6b36-429b-96dd-8507a45fe70d", "nome": "[TESTE] Macarrão espaguete 500 g", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
306	itens	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	INSERT	\N	\N	{"id": "2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b", "nome": "[TESTE] Leite integral 1 L", "ativo": true, "unidade": "caixa", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
307	itens	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	INSERT	\N	\N	{"id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "nome": "[TESTE] Açúcar cristal 1 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
308	itens	cc73eb4b-3d97-4173-b5bb-d72c93f062aa	INSERT	\N	\N	{"id": "cc73eb4b-3d97-4173-b5bb-d72c93f062aa", "nome": "[TESTE] Farinha de mandioca 1 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
309	itens	dd29e843-6ee3-475f-b717-29dd3c767b89	INSERT	\N	\N	{"id": "dd29e843-6ee3-475f-b717-29dd3c767b89", "nome": "[TESTE] Carne bovina moída", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
310	itens	60f99516-d767-4599-a785-ee79df23c20e	INSERT	\N	\N	{"id": "60f99516-d767-4599-a785-ee79df23c20e", "nome": "[TESTE] Frango congelado", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
313	itens	92333257-ce61-4175-8c2a-43a31d10e931	INSERT	\N	\N	{"id": "92333257-ce61-4175-8c2a-43a31d10e931", "nome": "[TESTE] Desinfetante 2 L", "ativo": true, "unidade": "frasco", "categoria": "limpeza", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
314	itens	9b27e840-ae27-48d5-a439-f83e857380bb	INSERT	\N	\N	{"id": "9b27e840-ae27-48d5-a439-f83e857380bb", "nome": "[TESTE] Papel higiênico (4 rolos)", "ativo": true, "unidade": "pacote", "categoria": "limpeza", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
315	itens	442726d7-8c5b-46b5-b83f-c5688659ea92	INSERT	\N	\N	{"id": "442726d7-8c5b-46b5-b83f-c5688659ea92", "nome": "[TESTE] Sabão em barra", "ativo": true, "unidade": "unidade", "categoria": "limpeza", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
316	itens	67219268-5716-447d-a02f-eab88788a76b	INSERT	\N	\N	{"id": "67219268-5716-447d-a02f-eab88788a76b", "nome": "[TESTE] Caderno brochura 80 folhas", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
317	itens	9455d5b2-e354-497a-bbc2-bd73e73d5728	INSERT	\N	\N	{"id": "9455d5b2-e354-497a-bbc2-bd73e73d5728", "nome": "[TESTE] Lápis preto", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
318	itens	1b9c928b-dddf-42ba-9882-36af925739b8	INSERT	\N	\N	{"id": "1b9c928b-dddf-42ba-9882-36af925739b8", "nome": "[TESTE] Papel sulfite A4", "ativo": true, "unidade": "resma", "categoria": "pedagogico", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
319	itens	aa51bfc9-eba3-4234-9b48-6fb67a012e7b	INSERT	\N	\N	{"id": "aa51bfc9-eba3-4234-9b48-6fb67a012e7b", "nome": "[TESTE] Giz branco", "ativo": true, "unidade": "caixa", "categoria": "pedagogico", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
320	itens	8359dfe0-5817-4a25-86c5-8e74388e74d1	INSERT	\N	\N	{"id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "nome": "[TESTE] Cola branca 90 g", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
321	itens	da12967c-8373-4872-aa08-d25ce4716df5	INSERT	\N	\N	{"id": "da12967c-8373-4872-aa08-d25ce4716df5", "nome": "[TESTE] Tinta guache", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
322	itens	50b431c8-84fc-40fd-9e1e-8fa9fdf6676e	INSERT	\N	\N	{"id": "50b431c8-84fc-40fd-9e1e-8fa9fdf6676e", "nome": "[TESTE] Cartucho de tinta", "ativo": true, "unidade": "unidade", "categoria": "uso_secretaria_escola", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
323	itens	e21e7712-f473-4a97-978d-007aba9a58a5	INSERT	\N	\N	{"id": "e21e7712-f473-4a97-978d-007aba9a58a5", "nome": "[TESTE] Banana prata", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
324	itens	2fe3f1f1-ee19-40c0-899d-dd9396a945bd	INSERT	\N	\N	{"id": "2fe3f1f1-ee19-40c0-899d-dd9396a945bd", "nome": "[TESTE] Maçã", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
325	itens	84c56cfb-733e-43e2-a44b-f4d28b833d30	INSERT	\N	\N	{"id": "84c56cfb-733e-43e2-a44b-f4d28b833d30", "nome": "[TESTE] Laranja", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
326	itens	76019acd-c384-4fef-8e87-9fa514e1bf99	INSERT	\N	\N	{"id": "76019acd-c384-4fef-8e87-9fa514e1bf99", "nome": "[TESTE] Mamão formosa", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
327	itens	e6368d5c-b8db-4940-a797-361492f2e2c6	INSERT	\N	\N	{"id": "e6368d5c-b8db-4940-a797-361492f2e2c6", "nome": "[TESTE] Melancia", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
328	itens	459000f1-4113-45c0-8a8a-193d2f2284cd	INSERT	\N	\N	{"id": "459000f1-4113-45c0-8a8a-193d2f2284cd", "nome": "[TESTE] Abacaxi", "ativo": true, "unidade": "unidade", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
329	itens	6a579354-ca0c-448a-acad-234d1b2f64a3	INSERT	\N	\N	{"id": "6a579354-ca0c-448a-acad-234d1b2f64a3", "nome": "[TESTE] Tomate", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
330	itens	c73e2d9e-eca7-4b5d-b640-3a12662de68a	INSERT	\N	\N	{"id": "c73e2d9e-eca7-4b5d-b640-3a12662de68a", "nome": "[TESTE] Cebola", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
331	itens	65d74200-e71f-469a-85d5-599c9d989325	INSERT	\N	\N	{"id": "65d74200-e71f-469a-85d5-599c9d989325", "nome": "[TESTE] Batata inglesa", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
332	itens	acd02483-51ff-4330-80e2-96928a8eb04b	INSERT	\N	\N	{"id": "acd02483-51ff-4330-80e2-96928a8eb04b", "nome": "[TESTE] Cenoura", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
333	itens	819bd3bc-5aa1-4303-823a-c7216879be95	INSERT	\N	\N	{"id": "819bd3bc-5aa1-4303-823a-c7216879be95", "nome": "[TESTE] Abóbora", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
334	itens	f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc	INSERT	\N	\N	{"id": "f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc", "nome": "[TESTE] Chuchu", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
335	itens	cc47e8ba-3f5d-4403-87f4-aadacabac70f	INSERT	\N	\N	{"id": "cc47e8ba-3f5d-4403-87f4-aadacabac70f", "nome": "[TESTE] Mandioca", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
336	itens	a0109c35-1ceb-4bad-abc7-674bd94189ad	INSERT	\N	\N	{"id": "a0109c35-1ceb-4bad-abc7-674bd94189ad", "nome": "[TESTE] Repolho", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
337	itens	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	INSERT	\N	\N	{"id": "c6348adc-2ad7-4e20-8a7a-2845a7b8e211", "nome": "[TESTE] Alface", "ativo": true, "unidade": "maço", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
338	itens	85879c4e-515a-4edd-adda-a5bf3b76713d	INSERT	\N	\N	{"id": "85879c4e-515a-4edd-adda-a5bf3b76713d", "nome": "[TESTE] Couve", "ativo": true, "unidade": "maço", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
339	itens	27726837-f8fe-444f-84a1-c0a570f12e80	INSERT	\N	\N	{"id": "27726837-f8fe-444f-84a1-c0a570f12e80", "nome": "[TESTE] Cheiro-verde", "ativo": true, "unidade": "maço", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
340	itens	4a308bb2-2d3c-474e-8da8-baf08344290b	INSERT	\N	\N	{"id": "4a308bb2-2d3c-474e-8da8-baf08344290b", "nome": "[TESTE] Quiabo", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T21:39:51.091023+00:00"}	\N	2026-12-13 21:39:51.091023+00
341	usuarios	9593651f-56b5-4062-8aa3-61a6152abf33	INSERT	\N	\N	{"id": "9593651f-56b5-4062-8aa3-61a6152abf33", "nome": "Thalia (teste)", "ativo": true, "numero": "99990001", "perfil": "secretaria", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": null}	\N	2026-12-13 21:39:51.091023+00
342	usuarios	71172bab-1f3c-440c-a9b2-497011b80f98	INSERT	\N	\N	{"id": "71172bab-1f3c-440c-a9b2-497011b80f98", "nome": "Franh (teste)", "ativo": true, "numero": "99990002", "perfil": "nutricionista", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": null}	\N	2026-12-13 21:39:51.091023+00
343	usuarios	9d6b7043-53fc-43b0-8256-4d07e09ecf96	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9d6b7043-53fc-43b0-8256-4d07e09ecf96", "nome": "Direção (teste)", "ativo": true, "numero": "99990003", "perfil": "direcao", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
344	usuarios	36131715-304a-46ec-aa4e-6764c801db7f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "36131715-304a-46ec-aa4e-6764c801db7f", "nome": "Vice-direção (teste)", "ativo": true, "numero": "99990004", "perfil": "vice_direcao", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
345	usuarios	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe", "nome": "Auxiliar de secretaria (teste)", "ativo": true, "numero": "99990005", "perfil": "auxiliar_secretaria", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
346	usuarios	73f869aa-2d70-4025-a25f-f7b0ae415310	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "73f869aa-2d70-4025-a25f-f7b0ae415310", "nome": "Merendeira (teste)", "ativo": true, "numero": "99990006", "perfil": "merendeira", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
347	usuarios	71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "nome": "Auxiliar de biblioteca (teste)", "ativo": true, "numero": "99990007", "perfil": "auxiliar_biblioteca", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
348	usuarios	fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d", "nome": "Bibliotecário(a) (teste)", "ativo": true, "numero": "99990008", "perfil": "bibliotecario", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d"}	\N	2026-12-13 21:39:51.091023+00
349	limites_estoque	25a4a607-e310-4763-9e89-dba6bc5b7d75	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "25a4a607-e310-4763-9e89-dba6bc5b7d75", "item_id": "cbf715f0-fda5-4ca5-a33b-ffb658ea437e", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 50.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
350	limites_estoque	fcd6d5ef-5a53-407e-949e-537c8a99761d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "fcd6d5ef-5a53-407e-949e-537c8a99761d", "item_id": "36aedcf0-2273-42fd-9f61-4e655e791420", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 40.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
351	limites_estoque	2df546fe-8d84-48b4-9363-c0dc26c8efb2	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2df546fe-8d84-48b4-9363-c0dc26c8efb2", "item_id": "c148b80f-0243-41cb-b855-a62d243493a9", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 33.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
352	limites_estoque	7fcff5e0-2f97-4fde-b640-7e09519c624c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7fcff5e0-2f97-4fde-b640-7e09519c624c", "item_id": "447c448f-6b36-429b-96dd-8507a45fe70d", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 50.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
353	limites_estoque	00f590c0-dbf3-4f24-8526-155a5a96083d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "00f590c0-dbf3-4f24-8526-155a5a96083d", "item_id": "2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 40.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
354	limites_estoque	a42694b1-f97a-4c90-a5b0-6814683dc757	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a42694b1-f97a-4c90-a5b0-6814683dc757", "item_id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 26.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
355	limites_estoque	666340a7-4657-4598-8866-1c516f98e743	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "666340a7-4657-4598-8866-1c516f98e743", "item_id": "cc73eb4b-3d97-4173-b5bb-d72c93f062aa", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 16.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
356	limites_estoque	6ca7245a-5b68-411e-a8b1-bab6d4b85d32	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "6ca7245a-5b68-411e-a8b1-bab6d4b85d32", "item_id": "dd29e843-6ee3-475f-b717-29dd3c767b89", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
357	limites_estoque	ecc216dc-a79a-4400-8bbf-403577e6abee	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "ecc216dc-a79a-4400-8bbf-403577e6abee", "item_id": "60f99516-d767-4599-a785-ee79df23c20e", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
358	limites_estoque	704f1683-c718-4dfb-bfa6-c38deb422581	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "704f1683-c718-4dfb-bfa6-c38deb422581", "item_id": "487921fe-f31e-4146-9605-d80a1911d03f", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 26.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
359	limites_estoque	84c56393-94be-423b-b105-2184abd7d379	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "84c56393-94be-423b-b105-2184abd7d379", "item_id": "ef1d326f-95a8-4a20-a425-a8a8ea8a4017", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
360	limites_estoque	83619148-1796-494f-9320-a3cd441e109b	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "83619148-1796-494f-9320-a3cd441e109b", "item_id": "92333257-ce61-4175-8c2a-43a31d10e931", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
361	limites_estoque	09db4f80-26a6-4b57-8cca-8c99ff44b0e0	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "09db4f80-26a6-4b57-8cca-8c99ff44b0e0", "item_id": "9b27e840-ae27-48d5-a439-f83e857380bb", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 33.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
362	limites_estoque	828d50de-95ea-43d0-91c8-c4c3d990fba0	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "828d50de-95ea-43d0-91c8-c4c3d990fba0", "item_id": "442726d7-8c5b-46b5-b83f-c5688659ea92", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 33.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
363	limites_estoque	dfec9011-6f60-4426-a279-84ba5b795cef	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "dfec9011-6f60-4426-a279-84ba5b795cef", "item_id": "67219268-5716-447d-a02f-eab88788a76b", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 133.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
364	limites_estoque	0b4584dd-f3f5-450f-a6a4-29edbbc2709c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0b4584dd-f3f5-450f-a6a4-29edbbc2709c", "item_id": "9455d5b2-e354-497a-bbc2-bd73e73d5728", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 333.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
365	limites_estoque	9213262b-e27d-4d01-87e3-697439b2b521	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9213262b-e27d-4d01-87e3-697439b2b521", "item_id": "1b9c928b-dddf-42ba-9882-36af925739b8", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 33.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
366	limites_estoque	92865903-8ef2-48fb-a080-466991b1406c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "92865903-8ef2-48fb-a080-466991b1406c", "item_id": "aa51bfc9-eba3-4234-9b48-6fb67a012e7b", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 13.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
367	limites_estoque	9d0974dd-58be-4181-b5ee-7deef1146fcf	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9d0974dd-58be-4181-b5ee-7deef1146fcf", "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 66.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
368	limites_estoque	5fa83a6b-b3b3-4be9-a82c-d59d67812dad	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "5fa83a6b-b3b3-4be9-a82c-d59d67812dad", "item_id": "da12967c-8373-4872-aa08-d25ce4716df5", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 66.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
369	limites_estoque	90f6ace4-e3c2-4a40-9a65-44caf8c7ddb7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "90f6ace4-e3c2-4a40-9a65-44caf8c7ddb7", "item_id": "50b431c8-84fc-40fd-9e1e-8fa9fdf6676e", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 6.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
370	limites_estoque	b9cc3206-01f4-48d8-926e-bcba8af4751f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b9cc3206-01f4-48d8-926e-bcba8af4751f", "item_id": "e21e7712-f473-4a97-978d-007aba9a58a5", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 33.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
371	limites_estoque	cb224371-186d-41b2-b4ce-67cf26b0f709	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "cb224371-186d-41b2-b4ce-67cf26b0f709", "item_id": "2fe3f1f1-ee19-40c0-899d-dd9396a945bd", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 26.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
372	limites_estoque	9f0d6c3b-350d-49b5-8234-5022e4d3d735	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9f0d6c3b-350d-49b5-8234-5022e4d3d735", "item_id": "84c56cfb-733e-43e2-a44b-f4d28b833d30", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 33.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
373	limites_estoque	3fd9cb06-03ce-4d60-91ba-165b4ce85002	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "3fd9cb06-03ce-4d60-91ba-165b4ce85002", "item_id": "76019acd-c384-4fef-8e87-9fa514e1bf99", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
374	limites_estoque	4543b6bc-f8c7-4a63-a07c-7109f7473974	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "4543b6bc-f8c7-4a63-a07c-7109f7473974", "item_id": "e6368d5c-b8db-4940-a797-361492f2e2c6", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 26.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
375	limites_estoque	c66fea45-4a9e-4213-a8ec-5c12df2a86c6	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c66fea45-4a9e-4213-a8ec-5c12df2a86c6", "item_id": "459000f1-4113-45c0-8a8a-193d2f2284cd", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 13.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
376	limites_estoque	c1900e53-299c-4db2-ae3f-9dc75fdec318	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c1900e53-299c-4db2-ae3f-9dc75fdec318", "item_id": "6a579354-ca0c-448a-acad-234d1b2f64a3", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
377	limites_estoque	2a73c97f-9d12-48d3-94c5-49ec6b9475df	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2a73c97f-9d12-48d3-94c5-49ec6b9475df", "item_id": "c73e2d9e-eca7-4b5d-b640-3a12662de68a", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 16.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
378	limites_estoque	d5c845bb-31f9-41c8-9bc5-80fc103e528b	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "d5c845bb-31f9-41c8-9bc5-80fc103e528b", "item_id": "65d74200-e71f-469a-85d5-599c9d989325", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 26.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
379	limites_estoque	18aebcae-3116-4c3c-98c6-8744c5ee5a08	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "18aebcae-3116-4c3c-98c6-8744c5ee5a08", "item_id": "acd02483-51ff-4330-80e2-96928a8eb04b", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 16.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
380	limites_estoque	8c3258ac-6239-4265-91e0-aa1d5eebaabb	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "8c3258ac-6239-4265-91e0-aa1d5eebaabb", "item_id": "819bd3bc-5aa1-4303-823a-c7216879be95", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 16.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
381	limites_estoque	957dbd79-8813-4fc2-9533-e6582f5dad0a	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "957dbd79-8813-4fc2-9533-e6582f5dad0a", "item_id": "f6a0fcc5-7830-46d2-a827-9ff1f7c85fdc", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 13.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
382	limites_estoque	7f701c31-8234-4192-8387-ca80faad7189	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7f701c31-8234-4192-8387-ca80faad7189", "item_id": "cc47e8ba-3f5d-4403-87f4-aadacabac70f", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 16.700, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
383	limites_estoque	650b24b3-188b-4e78-baa9-772104a17423	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "650b24b3-188b-4e78-baa9-772104a17423", "item_id": "a0109c35-1ceb-4bad-abc7-674bd94189ad", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 13.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
384	limites_estoque	7e5a2596-f052-4512-a178-673879615197	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7e5a2596-f052-4512-a178-673879615197", "item_id": "c6348adc-2ad7-4e20-8a7a-2845a7b8e211", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
385	limites_estoque	223be3bb-1737-4479-8153-e3f0845b00b8	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "223be3bb-1737-4479-8153-e3f0845b00b8", "item_id": "85879c4e-515a-4edd-adda-a5bf3b76713d", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 20.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
386	limites_estoque	f31f4f04-c35f-4105-8b26-df4c275b15fb	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f31f4f04-c35f-4105-8b26-df4c275b15fb", "item_id": "27726837-f8fe-444f-84a1-c0a570f12e80", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 13.300, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
387	limites_estoque	588b9eb1-56e9-4531-9a36-96f69a39cbf6	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "588b9eb1-56e9-4531-9a36-96f69a39cbf6", "item_id": "4a308bb2-2d3c-474e-8da8-baf08344290b", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "referencia": 10.000, "atualizado_em": "2026-12-13T21:39:51.091023+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 21:39:51.091023+00
388	remessas	f362840b-66db-4b69-aed0-a6f8a46246a2	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f362840b-66db-4b69-aed0-a6f8a46246a2", "numero": 6, "origem": "remessa", "recurso": "PNAE", "situacao": "recebida", "criada_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "[TESTE] R-0011", "recebida_em": "2026-12-06T21:39:51.091023+00:00", "validada_em": null, "acompanhante": "Funcionário de exemplo", "data_remessa": "2026-12-05", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": "9d6b7043-53fc-43b0-8256-4d07e09ecf96", "validada_por": null, "recurso_outro": null, "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 21:39:51.091023+00
389	remessa_itens	0c58ee0a-8744-4976-b6c1-8d1a26ca275a	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0c58ee0a-8744-4976-b6c1-8d1a26ca275a", "motivo": null, "item_id": "cc73eb4b-3d97-4173-b5bb-d72c93f062aa", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "situacao": "recebido", "remessa_id": "f362840b-66db-4b69-aed0-a6f8a46246a2", "qtd_enviada": 12.000, "qtd_recebida": 12.000, "qtd_enviada_original": 12.000}	\N	2026-12-13 21:39:51.091023+00
390	remessa_itens	08ec98a8-1d62-4189-9158-532d821e273e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "08ec98a8-1d62-4189-9158-532d821e273e", "motivo": null, "item_id": "447c448f-6b36-429b-96dd-8507a45fe70d", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "situacao": "recebido", "remessa_id": "f362840b-66db-4b69-aed0-a6f8a46246a2", "qtd_enviada": 24.000, "qtd_recebida": 24.000, "qtd_enviada_original": 24.000}	\N	2026-12-13 21:39:51.091023+00
391	remessa_itens	b956e96c-a44c-45db-bbee-c6a0d6c24a5f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b956e96c-a44c-45db-bbee-c6a0d6c24a5f", "motivo": null, "item_id": "cbf715f0-fda5-4ca5-a33b-ffb658ea437e", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "situacao": "recebido", "remessa_id": "f362840b-66db-4b69-aed0-a6f8a46246a2", "qtd_enviada": 30.000, "qtd_recebida": 30.000, "qtd_enviada_original": 30.000}	\N	2026-12-13 21:39:51.091023+00
392	remessas	9cbe2674-5010-484b-84e6-8cc43f25f5e7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9cbe2674-5010-484b-84e6-8cc43f25f5e7", "numero": 7, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "recebida_com_diferenca", "criada_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "[TESTE] R-0012", "recebida_em": "2026-12-06T21:39:51.091023+00:00", "validada_em": null, "acompanhante": "Funcionário de exemplo", "data_remessa": "2026-12-05", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": "9d6b7043-53fc-43b0-8256-4d07e09ecf96", "validada_por": null, "recurso_outro": null, "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 21:39:51.091023+00
393	remessa_itens	1cfe4aee-ec57-408e-a28b-7a2325e6f8d9	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1cfe4aee-ec57-408e-a28b-7a2325e6f8d9", "motivo": null, "item_id": "36aedcf0-2273-42fd-9f61-4e655e791420", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "situacao": "recebido", "remessa_id": "9cbe2674-5010-484b-84e6-8cc43f25f5e7", "qtd_enviada": 20.000, "qtd_recebida": 16.000, "qtd_enviada_original": 20.000}	\N	2026-12-13 21:39:51.091023+00
394	remessa_itens	01b07625-98cc-4438-aa3e-94c10e280f78	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "01b07625-98cc-4438-aa3e-94c10e280f78", "motivo": null, "item_id": "487921fe-f31e-4146-9605-d80a1911d03f", "sala_id": "43588339-e032-4bbf-936a-d140c4b34410", "situacao": "recebido", "remessa_id": "9cbe2674-5010-484b-84e6-8cc43f25f5e7", "qtd_enviada": 12.000, "qtd_recebida": 12.000, "qtd_enviada_original": 12.000}	\N	2026-12-13 21:39:51.091023+00
395	remessas	a2b31a38-7dd2-497d-8988-387fd007c74d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "numero": 8, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "[TESTE] R-0014", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-11", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": null, "validada_por": null, "recurso_outro": null, "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 21:39:51.091023+00
396	remessa_itens	38c2054e-d698-4918-a3a5-01c67e1af324	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "38c2054e-d698-4918-a3a5-01c67e1af324", "motivo": null, "item_id": "cbf715f0-fda5-4ca5-a33b-ffb658ea437e", "sala_id": null, "situacao": "pendente", "remessa_id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "qtd_enviada": 20.000, "qtd_recebida": null, "qtd_enviada_original": 20.000}	\N	2026-12-13 21:39:51.091023+00
397	remessa_itens	0e826d58-e050-4c2d-8347-c66409091638	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0e826d58-e050-4c2d-8347-c66409091638", "motivo": null, "item_id": "36aedcf0-2273-42fd-9f61-4e655e791420", "sala_id": null, "situacao": "pendente", "remessa_id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "qtd_enviada": 24.000, "qtd_recebida": null, "qtd_enviada_original": 24.000}	\N	2026-12-13 21:39:51.091023+00
398	remessa_itens	6115a998-ebc0-465f-9c44-c9d525de6345	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "6115a998-ebc0-465f-9c44-c9d525de6345", "motivo": null, "item_id": "c148b80f-0243-41cb-b855-a62d243493a9", "sala_id": null, "situacao": "pendente", "remessa_id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "qtd_enviada": 12.000, "qtd_recebida": null, "qtd_enviada_original": 12.000}	\N	2026-12-13 21:39:51.091023+00
399	remessa_itens	7dda81f2-f6c3-4b0c-8bf0-f6f428272a38	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7dda81f2-f6c3-4b0c-8bf0-f6f428272a38", "motivo": null, "item_id": "2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b", "sala_id": null, "situacao": "pendente", "remessa_id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "qtd_enviada": 24.000, "qtd_recebida": null, "qtd_enviada_original": 24.000}	\N	2026-12-13 21:39:51.091023+00
400	remessa_itens	cd9412c8-3bcc-4b0f-ac1a-96de1e64dbfa	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "cd9412c8-3bcc-4b0f-ac1a-96de1e64dbfa", "motivo": null, "item_id": "487921fe-f31e-4146-9605-d80a1911d03f", "sala_id": null, "situacao": "pendente", "remessa_id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "qtd_enviada": 18.000, "qtd_recebida": null, "qtd_enviada_original": 18.000}	\N	2026-12-13 21:39:51.091023+00
401	remessa_itens	7a2fada7-0188-4135-b519-bd7f2edde95d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "7a2fada7-0188-4135-b519-bd7f2edde95d", "motivo": null, "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "sala_id": null, "situacao": "pendente", "remessa_id": "a2b31a38-7dd2-497d-8988-387fd007c74d", "qtd_enviada": 30.000, "qtd_recebida": null, "qtd_enviada_original": 30.000}	\N	2026-12-13 21:39:51.091023+00
402	remessas	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "numero": 9, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "[TESTE] R-0016", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-12", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": null, "validada_por": null, "recurso_outro": null, "cadastrada_por": "9593651f-56b5-4062-8aa3-61a6152abf33", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 21:39:51.091023+00
403	remessa_itens	f5c87e5e-f382-4aa7-8902-7635e7834922	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f5c87e5e-f382-4aa7-8902-7635e7834922", "motivo": null, "item_id": "e21e7712-f473-4a97-978d-007aba9a58a5", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 20.000, "qtd_recebida": null, "qtd_enviada_original": 20.000}	\N	2026-12-13 21:39:51.091023+00
404	remessa_itens	d533039a-29e7-442b-ba63-b0fc9d311afa	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "d533039a-29e7-442b-ba63-b0fc9d311afa", "motivo": null, "item_id": "84c56cfb-733e-43e2-a44b-f4d28b833d30", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 30.000, "qtd_recebida": null, "qtd_enviada_original": 30.000}	\N	2026-12-13 21:39:51.091023+00
405	remessa_itens	c5b305f1-d433-4d5e-88ec-5c3f17f84a98	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c5b305f1-d433-4d5e-88ec-5c3f17f84a98", "motivo": null, "item_id": "e6368d5c-b8db-4940-a797-361492f2e2c6", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 15.000, "qtd_recebida": null, "qtd_enviada_original": 15.000}	\N	2026-12-13 21:39:51.091023+00
406	remessa_itens	993ee1fb-98c2-4b2e-a57c-c8a32896ddec	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "993ee1fb-98c2-4b2e-a57c-c8a32896ddec", "motivo": null, "item_id": "6a579354-ca0c-448a-acad-234d1b2f64a3", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 12.000, "qtd_recebida": null, "qtd_enviada_original": 12.000}	\N	2026-12-13 21:39:51.091023+00
407	remessa_itens	a7b580f4-6ce0-4d57-9fe7-e3ce0a735541	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a7b580f4-6ce0-4d57-9fe7-e3ce0a735541", "motivo": null, "item_id": "acd02483-51ff-4330-80e2-96928a8eb04b", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	\N	2026-12-13 21:39:51.091023+00
408	remessa_itens	25c75218-9091-4b92-8b55-fc6bba96b76c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "25c75218-9091-4b92-8b55-fc6bba96b76c", "motivo": null, "item_id": "c6348adc-2ad7-4e20-8a7a-2845a7b8e211", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 12.000, "qtd_recebida": null, "qtd_enviada_original": 12.000}	\N	2026-12-13 21:39:51.091023+00
409	remessa_itens	ad143034-f357-4aab-9c86-3eec45e76423	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "ad143034-f357-4aab-9c86-3eec45e76423", "motivo": null, "item_id": "85879c4e-515a-4edd-adda-a5bf3b76713d", "sala_id": null, "situacao": "pendente", "remessa_id": "0e34f6be-cb9e-42e5-9ce3-1fae520c95c7", "qtd_enviada": 15.000, "qtd_recebida": null, "qtd_enviada_original": 15.000}	\N	2026-12-13 21:39:51.091023+00
410	remessas	306689af-8695-4e33-aa59-120217f9cd62	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "306689af-8695-4e33-aa59-120217f9cd62", "numero": 10, "origem": "sem_remessa", "recurso": "recurso_proprio", "situacao": "recebida", "criada_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "[TESTE] DOACAO", "recebida_em": "2026-12-08T21:39:51.091023+00:00", "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-08", "entregue_por": "Doador de exemplo (teste)", "local_compra": "Doação (teste)", "recebida_por": "be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe", "validada_por": null, "recurso_outro": null, "cadastrada_por": "be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 21:39:51.091023+00
411	remessa_itens	70c11339-c207-4f76-a5c2-22dac0d50601	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "70c11339-c207-4f76-a5c2-22dac0d50601", "motivo": null, "item_id": "dd29e843-6ee3-475f-b717-29dd3c767b89", "sala_id": "0ae37e8a-71a5-494b-a9d7-a6e3024dccfc", "situacao": "recebido", "remessa_id": "306689af-8695-4e33-aa59-120217f9cd62", "qtd_enviada": 10.000, "qtd_recebida": 10.000, "qtd_enviada_original": 10.000}	\N	2026-12-13 21:39:51.091023+00
412	livros	9f397fde-88b6-47bc-94aa-c16c84a4eb2d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9f397fde-88b6-47bc-94aa-c16c84a4eb2d", "ativo": true, "autor": "Monteiro Lobato", "titulo": "Reinações de Narizinho", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 4, "codigo_barras": "7890000000011"}	\N	2026-12-13 21:39:51.091023+00
413	livros	2b1c8422-b4a4-4298-92b2-c06ca9f3dc36	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2b1c8422-b4a4-4298-92b2-c06ca9f3dc36", "ativo": true, "autor": "Joaquim Manuel de Macedo", "titulo": "A Moreninha", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000028"}	\N	2026-12-13 21:39:51.091023+00
414	livros	30021fde-aed5-46c1-88a2-f45a30a21b04	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "30021fde-aed5-46c1-88a2-f45a30a21b04", "ativo": true, "autor": "José de Alencar", "titulo": "Iracema", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000035"}	\N	2026-12-13 21:39:51.091023+00
415	livros	c938ea53-f2e2-4f06-b4e1-d5d5f0694187	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c938ea53-f2e2-4f06-b4e1-d5d5f0694187", "ativo": true, "autor": "Machado de Assis", "titulo": "Dom Casmurro", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000042"}	\N	2026-12-13 21:39:51.091023+00
416	livros	809fbc1e-39a0-4079-9820-95abf0224ba0	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "809fbc1e-39a0-4079-9820-95abf0224ba0", "ativo": true, "autor": "Aluísio Azevedo", "titulo": "O Cortiço", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000059"}	\N	2026-12-13 21:39:51.091023+00
417	livros	898b5c0a-afef-423b-9875-ad8f5efe35d0	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "898b5c0a-afef-423b-9875-ad8f5efe35d0", "ativo": true, "autor": "Ziraldo", "titulo": "O Menino Maluquinho", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 2, "codigo_barras": "7890000000066"}	\N	2026-12-13 21:39:51.091023+00
418	livros	8f11901a-9fc5-4f54-86be-39d73a99d8fc	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "8f11901a-9fc5-4f54-86be-39d73a99d8fc", "ativo": true, "autor": "Graciliano Ramos", "titulo": "Vidas Secas", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000073"}	\N	2026-12-13 21:39:51.091023+00
419	livros	cc449de5-34fd-46fa-b03c-654d8ba7ad0e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "cc449de5-34fd-46fa-b03c-654d8ba7ad0e", "ativo": true, "autor": "Ruth Rocha", "titulo": "Marcelo, Marmelo, Martelo", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 3, "codigo_barras": "7890000000080"}	\N	2026-12-13 21:39:51.091023+00
420	livros	fbeaae69-ba7e-4580-ab0b-5f091b6f4aea	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "fbeaae69-ba7e-4580-ab0b-5f091b6f4aea", "ativo": true, "autor": "Ana Maria Machado", "titulo": "Menina Bonita do Laço de Fita", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000097"}	\N	2026-12-13 21:39:51.091023+00
421	livros	cd01297f-c443-406e-adc2-7886b55abb46	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "cd01297f-c443-406e-adc2-7886b55abb46", "ativo": true, "autor": "Antoine de Saint-Exupéry", "titulo": "O Pequeno Príncipe", "assunto": "Literatura juvenil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000103"}	\N	2026-12-13 21:39:51.091023+00
422	livros	1337a18d-4758-4c15-b046-eeff46247014	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1337a18d-4758-4c15-b046-eeff46247014", "ativo": true, "autor": "Chico Buarque", "titulo": "Chapeuzinho Amarelo", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000110"}	\N	2026-12-13 21:39:51.091023+00
423	livros	916da0b8-e509-4a17-a6c9-6ca0a5457312	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "916da0b8-e509-4a17-a6c9-6ca0a5457312", "ativo": true, "autor": "Machado de Assis", "titulo": "Memórias Póstumas de Brás Cubas", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000127"}	\N	2026-12-13 21:39:51.091023+00
424	livros	24c2dcf7-86d6-40cf-a99d-4c817307e901	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "24c2dcf7-86d6-40cf-a99d-4c817307e901", "ativo": true, "autor": "Vários autores", "titulo": "Dicionário Escolar da Língua Portuguesa", "assunto": "Didático e consulta", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "7890000000134"}	\N	2026-12-13 21:39:51.091023+00
425	livros	cbdfeebc-8338-4f6f-b58d-88cb415ae1f5	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "cbdfeebc-8338-4f6f-b58d-88cb415ae1f5", "ativo": true, "autor": "Autor local", "titulo": "Contos Populares do Norte de Minas (exemplo, sem código de barras)", "assunto": "Outros", "editora": null, "capa_path": null, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "exemplares": 1, "codigo_barras": "EMEAR-0001"}	\N	2026-12-13 21:39:51.091023+00
426	emprestimos	8a56a69c-3772-469e-aaf8-3367a476bc2d	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "8a56a69c-3772-469e-aaf8-3367a476bc2d", "ano": "4º ano", "turno": "Tarde", "livro_id": "cc449de5-34fd-46fa-b03c-654d8ba7ad0e", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "professora": "Cláudia Cristina de Sousa Melo", "leitor_nome": "Pedro Henrique Lima", "leitor_tipo": "aluno", "prevista_em": "2026-12-18", "retirado_em": "2026-12-11", "devolvido_em": null, "devolvido_por": null, "registrado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef"}	\N	2026-12-13 21:39:51.091023+00
427	emprestimos	2b061321-2684-4c38-80a6-992bc5139589	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2b061321-2684-4c38-80a6-992bc5139589", "ano": "5º ano", "turno": "Manhã", "livro_id": "898b5c0a-afef-423b-9875-ad8f5efe35d0", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "professora": "Cláudia Cristina de Sousa Melo", "leitor_nome": "Mariana Souza Lima", "leitor_tipo": "aluno", "prevista_em": "2026-12-19", "retirado_em": "2026-12-12", "devolvido_em": null, "devolvido_por": null, "registrado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef"}	\N	2026-12-13 21:39:51.091023+00
428	emprestimos	a600f660-19e6-4e30-a3a0-d81abff0b45c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "a600f660-19e6-4e30-a3a0-d81abff0b45c", "ano": "3º ano", "turno": "Manhã", "livro_id": "cc449de5-34fd-46fa-b03c-654d8ba7ad0e", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "professora": "Amanda Ferreira Santos", "leitor_nome": "João Pedro Alves", "leitor_tipo": "aluno", "prevista_em": "2026-12-14", "retirado_em": "2026-12-07", "devolvido_em": null, "devolvido_por": null, "registrado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef"}	\N	2026-12-13 21:39:51.091023+00
429	emprestimos	95e0b349-3e6d-4e2e-bcaf-4d05358eb765	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "95e0b349-3e6d-4e2e-bcaf-4d05358eb765", "ano": "Educação infantil", "turno": "Tarde", "livro_id": "c938ea53-f2e2-4f06-b4e1-d5d5f0694187", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "professora": "Agatha Christie Simirames de Souza", "leitor_nome": "Maria Eduarda Costa", "leitor_tipo": "aluno", "prevista_em": "2026-12-09", "retirado_em": "2026-12-02", "devolvido_em": null, "devolvido_por": null, "registrado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef"}	\N	2026-12-13 21:39:51.091023+00
594	inventarios	28e931c2-8b42-4d5e-8385-e83e47ee248b	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "28e931c2-8b42-4d5e-8385-e83e47ee248b", "primeiro": true, "situacao": "em_andamento", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "iniciado_em": "2026-12-18T11:59:57.251851+00:00", "concluido_em": null, "iniciado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "concluido_por": null}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-18 11:59:57.251851+00
430	emprestimos	b6f84cf9-a2a5-4a7d-a031-f5224fd9d0a9	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b6f84cf9-a2a5-4a7d-a031-f5224fd9d0a9", "ano": "4º ano", "turno": "Tarde", "livro_id": "30021fde-aed5-46c1-88a2-f45a30a21b04", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "professora": "Amanda Ferreira Santos", "leitor_nome": "Maria Clara Dias", "leitor_tipo": "aluno", "prevista_em": "2026-11-25", "retirado_em": "2026-11-18", "devolvido_em": "2026-11-24", "devolvido_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "registrado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef"}	\N	2026-12-13 21:39:51.091023+00
431	emprestimos	70acd562-0611-4a04-9421-0312b7499a1b	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "70acd562-0611-4a04-9421-0312b7499a1b", "ano": null, "turno": "Manhã", "livro_id": "8f11901a-9fc5-4f54-86be-39d73a99d8fc", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "professora": null, "leitor_nome": "Carlos Henrique (exemplo)", "leitor_tipo": "professor", "prevista_em": "2026-11-30", "retirado_em": "2026-11-23", "devolvido_em": "2026-11-28", "devolvido_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef", "registrado_por": "71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef"}	\N	2026-12-13 21:39:51.091023+00
432	equipamentos	421ed58e-5310-47a9-8461-4d83e439f01f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "421ed58e-5310-47a9-8461-4d83e439f01f", "nome": "Projetor", "ativo": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "quantidade": 1}	\N	2026-12-13 21:39:51.091023+00
433	equipamentos	9fccc69e-c15d-4afd-9ecc-37846f6daf4e	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "9fccc69e-c15d-4afd-9ecc-37846f6daf4e", "nome": "Caixa de som", "ativo": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "quantidade": 2}	\N	2026-12-13 21:39:51.091023+00
434	equipamentos	d2f4cd5c-9c9f-4eff-8104-cc9bc31e0297	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "d2f4cd5c-9c9f-4eff-8104-cc9bc31e0297", "nome": "Notebook", "ativo": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "quantidade": 3}	\N	2026-12-13 21:39:51.091023+00
435	equipamentos	f8cdd27a-035c-4911-b5f4-3479b25eb85f	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f8cdd27a-035c-4911-b5f4-3479b25eb85f", "nome": "Televisão", "ativo": true, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "quantidade": 1}	\N	2026-12-13 21:39:51.091023+00
436	agendamentos	790812c1-d3fc-4c5e-8cf2-a136bbd2d72a	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "790812c1-d3fc-4c5e-8cf2-a136bbd2d72a", "data": "2026-12-13", "origem": "link", "horario": 1, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "421ed58e-5310-47a9-8461-4d83e439f01f", "funcionario_id": "5a62c478-6d90-4b18-ac00-66bf44967127", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
437	agendamentos	1d94c2d4-319b-40e9-abf6-eb68bfbce32c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "1d94c2d4-319b-40e9-abf6-eb68bfbce32c", "data": "2026-12-13", "origem": "balcao", "horario": 2, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "421ed58e-5310-47a9-8461-4d83e439f01f", "funcionario_id": "b94cb0bb-3b83-49e9-8ac0-ba449338b1f6", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
438	agendamentos	22ff1e16-67dd-4fe0-9625-e7f6d918e92b	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "22ff1e16-67dd-4fe0-9625-e7f6d918e92b", "data": "2026-12-15", "origem": "link", "horario": 3, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "421ed58e-5310-47a9-8461-4d83e439f01f", "funcionario_id": "572c672c-bacb-4422-844d-a2f4f6e63126", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
439	agendamentos	0ab45aa2-966d-486e-8213-c0dfd3d4e7d8	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0ab45aa2-966d-486e-8213-c0dfd3d4e7d8", "data": "2026-12-13", "origem": "link", "horario": 1, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "9fccc69e-c15d-4afd-9ecc-37846f6daf4e", "funcionario_id": "01851d77-37b3-446a-9620-823c29995e67", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
440	agendamentos	b5ea0456-dc16-4aff-9def-efb3e93d0e7c	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b5ea0456-dc16-4aff-9def-efb3e93d0e7c", "data": "2026-12-13", "origem": "link", "horario": 3, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "9fccc69e-c15d-4afd-9ecc-37846f6daf4e", "funcionario_id": "01851d77-37b3-446a-9620-823c29995e67", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
441	agendamentos	f7824517-6e85-4497-bc59-6ef9ed014a46	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "f7824517-6e85-4497-bc59-6ef9ed014a46", "data": "2026-12-14", "origem": "link", "horario": 1, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "d2f4cd5c-9c9f-4eff-8104-cc9bc31e0297", "funcionario_id": "572c672c-bacb-4422-844d-a2f4f6e63126", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
442	agendamentos	b9e802a7-a198-4362-8a9a-36e7ab4197cf	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "b9e802a7-a198-4362-8a9a-36e7ab4197cf", "data": "2026-12-14", "origem": "balcao", "horario": 2, "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "criado_por": null, "cancelado_em": null, "cancelado_por": null, "equipamento_id": "f8cdd27a-035c-4911-b5f4-3479b25eb85f", "funcionario_id": "5a62c478-6d90-4b18-ac00-66bf44967127", "cancelado_motivo": null, "cancelado_pelo_professor": false}	\N	2026-12-13 21:39:51.091023+00
443	emprestimos_externos	c3c82d0a-a4e3-41f4-92f4-6ae4a3a4b8bc	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "c3c82d0a-a4e3-41f4-92f4-6ae4a3a4b8bc", "item": "Pratos de vidro", "setor": "Secretaria de Cultura", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "foto_path": "781f2bb4-2592-497e-bd1e-5036b64eb93d/exemplo-1.jpg", "quantidade": 30, "quem_levou": "Joana Alves", "prevista_em": "2026-12-11", "retirado_em": "2026-12-04", "encerrado_em": null, "qtd_devolvida": 25, "registrado_por": null}	\N	2026-12-13 21:39:51.091023+00
444	emprestimos_externos	0dac2054-5fd9-4d92-9074-b92af7419929	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "0dac2054-5fd9-4d92-9074-b92af7419929", "item": "Cama elástica", "setor": "Secretaria de Esportes", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "foto_path": "781f2bb4-2592-497e-bd1e-5036b64eb93d/exemplo-2.jpg", "quantidade": 1, "quem_levou": "Marcos Pereira", "prevista_em": "2026-12-19", "retirado_em": "2026-12-12", "encerrado_em": null, "qtd_devolvida": 0, "registrado_por": null}	\N	2026-12-13 21:39:51.091023+00
445	emprestimos_externos	33cee654-3deb-4c10-bf13-eba8a767e08b	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "33cee654-3deb-4c10-bf13-eba8a767e08b", "item": "Caixa de som grande", "setor": "Secretaria de Saúde", "criado_em": "2026-12-13T21:39:51.091023+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "foto_path": "781f2bb4-2592-497e-bd1e-5036b64eb93d/exemplo-3.jpg", "quantidade": 1, "quem_levou": "Rita Mendes", "prevista_em": "2026-12-08", "retirado_em": "2026-12-05", "encerrado_em": "2026-12-07", "qtd_devolvida": 1, "registrado_por": null}	\N	2026-12-13 21:39:51.091023+00
524	livros	f4bef60b-6291-4e0c-8b56-f25468d50703	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f4bef60b-6291-4e0c-8b56-f25468d50703", "ativo": true, "autor": "Suelen Kateri e", "titulo": "O álbum de figurinhas baixa visão", "assunto": "Literatura infantil", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/fc1eb9ad-29be-4045-a5a4-b73a718b2bf6.jpg", "criado_em": "2026-12-14T10:35:14.746796+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "9788537612590"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:35:14.746796+00
547	emprestimos	4ae03758-3ad4-48d8-ac9d-58b3c8ea76e1	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "4ae03758-3ad4-48d8-ac9d-58b3c8ea76e1", "ano": "5º ano", "turno": "Integral", "livro_id": "f92b4d3b-219e-4345-a43b-6237a35909c9", "criado_em": "2026-12-15T11:36:48.859416+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": "Agatha Christie Simirames de Souza", "leitor_nome": "Thalia", "leitor_tipo": "aluno", "prevista_em": "2026-12-29", "retirado_em": "2026-12-15", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-15 11:36:48.859416+00
595	inventarios	28e931c2-8b42-4d5e-8385-e83e47ee248b	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "28e931c2-8b42-4d5e-8385-e83e47ee248b", "primeiro": true, "situacao": "em_andamento", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "iniciado_em": "2026-12-18T11:59:57.251851+00:00", "concluido_em": null, "iniciado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "concluido_por": null}	{"id": "28e931c2-8b42-4d5e-8385-e83e47ee248b", "primeiro": true, "situacao": "concluido", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "iniciado_em": "2026-12-18T11:59:57.251851+00:00", "concluido_em": "2026-12-18T12:00:04.594087+00:00", "iniciado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "concluido_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-18 12:00:04.594087+00
612	remessas	cf43b9d3-4209-4055-bb28-efcd9043c95b	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "cf43b9d3-4209-4055-bb28-efcd9043c95b", "numero": 17, "origem": "entrada_sme", "recurso": "recurso_proprio", "situacao": "recebida", "criada_em": "2026-12-20T01:43:31.171022+00:00", "escola_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "nota_path": null, "observacao": null, "recebida_em": "2026-12-20T01:43:31.171022+00:00", "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "André do Ônibus", "local_compra": "Digitek", "recebida_por": "a900eb86-6fa5-4574-981d-f0272a702857", "validada_por": null, "origem_sme_id": null, "recurso_outro": null, "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:43:31.171022+00
613	remessa_itens	f95d9671-8322-4e42-8b29-be4c918e30bd	INSERT	b849f236-19ef-460e-92b7-3f2e07472d07	\N	{"id": "f95d9671-8322-4e42-8b29-be4c918e30bd", "motivo": null, "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "sala_id": "c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635", "situacao": "recebido", "remessa_id": "cf43b9d3-4209-4055-bb28-efcd9043c95b", "qtd_enviada": 20.000, "qtd_recebida": 20.000, "qtd_enviada_original": 20.000}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:43:31.171022+00
618	remessa_itens	de8ea50c-3d44-433c-b909-0519e9bafc78	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "de8ea50c-3d44-433c-b909-0519e9bafc78", "motivo": null, "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "sala_id": null, "situacao": "pendente", "remessa_id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "qtd_enviada": 4.000, "qtd_recebida": null, "qtd_enviada_original": 4.000}	{"id": "de8ea50c-3d44-433c-b909-0519e9bafc78", "motivo": null, "item_id": "8359dfe0-5817-4a25-86c5-8e74388e74d1", "sala_id": "ad459afa-d4e5-41f6-b548-e61ffca371a7", "situacao": "recebido", "remessa_id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "qtd_enviada": 4.000, "qtd_recebida": 4.000, "qtd_enviada_original": 4.000}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:51:56.89945+00
619	remessas	3bad61b1-d6a6-45b9-bd14-68facafb8c0b	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "numero": 18, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:48:22.030316+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "3bad61b1-d6a6-45b9-bd14-68facafb8c0b", "numero": 18, "origem": "remessa", "recurso": "outro", "situacao": "recebida", "criada_em": "2026-12-20T01:48:22.030316+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": "2026-12-20T01:51:56.89945+00:00", "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:51:56.89945+00
620	remessa_itens	cffb373b-1e32-44d1-9ce2-596a41091aa2	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "cffb373b-1e32-44d1-9ce2-596a41091aa2", "motivo": null, "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": null, "situacao": "pendente", "remessa_id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "qtd_enviada": 1.000, "qtd_recebida": null, "qtd_enviada_original": 1.000}	{"id": "cffb373b-1e32-44d1-9ce2-596a41091aa2", "motivo": null, "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": "c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb", "situacao": "recebido", "remessa_id": "fe950e9d-f3ae-4e8a-b35f-7e5410c4209f", "qtd_enviada": 1.000, "qtd_recebida": 2.000, "qtd_enviada_original": 1.000}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:52:19.176111+00
622	remessa_itens	4de95fb6-3c36-4275-b43d-7dda51605bf1	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "4de95fb6-3c36-4275-b43d-7dda51605bf1", "motivo": null, "item_id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "sala_id": null, "situacao": "pendente", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	{"id": "4de95fb6-3c36-4275-b43d-7dda51605bf1", "motivo": null, "item_id": "511fab44-b8f0-442c-99d5-4a3c4bddfb5c", "sala_id": "7380e755-4883-4b96-a056-e877f812a070", "situacao": "recebido", "remessa_id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "qtd_enviada": 10.000, "qtd_recebida": 1.000, "qtd_enviada_original": 10.000}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:53:38.191211+00
624	remessas	b8fd49c8-25ae-4e16-8751-81018f932d60	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "numero": 13, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-15T10:55:52.429217+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": null, "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-15", "entregue_por": "Renan", "local_compra": "Bom Preço", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": null, "cadastrada_por": "71172bab-1f3c-440c-a9b2-497011b80f98", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "b8fd49c8-25ae-4e16-8751-81018f932d60", "numero": 13, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "recebida_com_diferenca", "criada_em": "2026-12-15T10:55:52.429217+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": null, "recebida_em": "2026-12-20T01:53:38.191211+00:00", "validada_em": null, "acompanhante": "Stephen", "data_remessa": "2026-12-15", "entregue_por": "Renan", "local_compra": "Bom Preço", "recebida_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "validada_por": null, "origem_sme_id": null, "recurso_outro": null, "cadastrada_por": "71172bab-1f3c-440c-a9b2-497011b80f98", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:53:38.191211+00
627	remessas	fdc44536-596a-4e67-8300-0fbf337cd996	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "fdc44536-596a-4e67-8300-0fbf337cd996", "numero": 21, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:57:20.863777+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:57:20.863777+00
628	remessa_itens	f5bcbf65-792f-4dae-8575-fd2afdd91e7f	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "f5bcbf65-792f-4dae-8575-fd2afdd91e7f", "motivo": null, "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": null, "situacao": "pendente", "remessa_id": "fdc44536-596a-4e67-8300-0fbf337cd996", "qtd_enviada": 1.000, "qtd_recebida": null, "qtd_enviada_original": 1.000}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:57:20.863777+00
629	remessas	fdc44536-596a-4e67-8300-0fbf337cd996	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "fdc44536-596a-4e67-8300-0fbf337cd996", "numero": 21, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:57:20.863777+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "fdc44536-596a-4e67-8300-0fbf337cd996", "numero": 21, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:57:20.863777+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:57:20.863777+00
630	remessas	fdc44536-596a-4e67-8300-0fbf337cd996	UPDATE	1bf17846-4c05-4e16-b89c-13c00f4040c1	{"id": "fdc44536-596a-4e67-8300-0fbf337cd996", "numero": 21, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T01:57:20.863777+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "fdc44536-596a-4e67-8300-0fbf337cd996", "numero": 21, "origem": "remessa", "recurso": "outro", "situacao": "cancelada", "criada_em": "2026-12-20T01:57:20.863777+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": "erro", "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:57:44.433253+00
631	remessas	2d9d0141-b555-4c4c-adf4-925715fdfba9	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "2d9d0141-b555-4c4c-adf4-925715fdfba9", "numero": 22, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T02:00:08.260474+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 02:00:08.260474+00
632	remessa_itens	5e5835ce-2cd9-4356-afec-c0b2e2bfdf89	INSERT	781f2bb4-2592-497e-bd1e-5036b64eb93d	\N	{"id": "5e5835ce-2cd9-4356-afec-c0b2e2bfdf89", "motivo": null, "item_id": "92659717-d51b-40c4-b654-efdf3f53d821", "sala_id": null, "situacao": "pendente", "remessa_id": "2d9d0141-b555-4c4c-adf4-925715fdfba9", "qtd_enviada": 1.000, "qtd_recebida": null, "qtd_enviada_original": 1.000}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 02:00:08.260474+00
633	remessas	2d9d0141-b555-4c4c-adf4-925715fdfba9	UPDATE	781f2bb4-2592-497e-bd1e-5036b64eb93d	{"id": "2d9d0141-b555-4c4c-adf4-925715fdfba9", "numero": 22, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T02:00:08.260474+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": null, "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	{"id": "2d9d0141-b555-4c4c-adf4-925715fdfba9", "numero": 22, "origem": "remessa", "recurso": "outro", "situacao": "pendente", "criada_em": "2026-12-20T02:00:08.260474+00:00", "escola_id": "781f2bb4-2592-497e-bd1e-5036b64eb93d", "nota_path": null, "observacao": "Teste de estoque", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-19", "entregue_por": "Ber", "local_compra": "Almoxarifado da SME", "recebida_por": null, "validada_por": null, "origem_sme_id": "b849f236-19ef-460e-92b7-3f2e07472d07", "recurso_outro": "Estoque da SME", "cadastrada_por": "a900eb86-6fa5-4574-981d-f0272a702857", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 02:00:08.260474+00
\.


--
-- Data for Name: remessa_itens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.remessa_itens (id, remessa_id, item_id, qtd_enviada, qtd_enviada_original, situacao, qtd_recebida, sala_id, motivo) FROM stdin;
0c58ee0a-8744-4976-b6c1-8d1a26ca275a	f362840b-66db-4b69-aed0-a6f8a46246a2	cc73eb4b-3d97-4173-b5bb-d72c93f062aa	12.000	12.000	recebido	12.000	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	\N
08ec98a8-1d62-4189-9158-532d821e273e	f362840b-66db-4b69-aed0-a6f8a46246a2	447c448f-6b36-429b-96dd-8507a45fe70d	24.000	24.000	recebido	24.000	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	\N
b956e96c-a44c-45db-bbee-c6a0d6c24a5f	f362840b-66db-4b69-aed0-a6f8a46246a2	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	30.000	30.000	recebido	30.000	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	\N
1cfe4aee-ec57-408e-a28b-7a2325e6f8d9	9cbe2674-5010-484b-84e6-8cc43f25f5e7	36aedcf0-2273-42fd-9f61-4e655e791420	20.000	20.000	recebido	16.000	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	\N
01b07625-98cc-4438-aa3e-94c10e280f78	9cbe2674-5010-484b-84e6-8cc43f25f5e7	487921fe-f31e-4146-9605-d80a1911d03f	12.000	12.000	recebido	12.000	43588339-e032-4bbf-936a-d140c4b34410	\N
38c2054e-d698-4918-a3a5-01c67e1af324	a2b31a38-7dd2-497d-8988-387fd007c74d	cbf715f0-fda5-4ca5-a33b-ffb658ea437e	20.000	20.000	pendente	\N	\N	\N
0e826d58-e050-4c2d-8347-c66409091638	a2b31a38-7dd2-497d-8988-387fd007c74d	36aedcf0-2273-42fd-9f61-4e655e791420	24.000	24.000	pendente	\N	\N	\N
6115a998-ebc0-465f-9c44-c9d525de6345	a2b31a38-7dd2-497d-8988-387fd007c74d	c148b80f-0243-41cb-b855-a62d243493a9	12.000	12.000	pendente	\N	\N	\N
7dda81f2-f6c3-4b0c-8bf0-f6f428272a38	a2b31a38-7dd2-497d-8988-387fd007c74d	2efe05d1-2b5d-4940-a7b5-a4ecf02c7d9b	24.000	24.000	pendente	\N	\N	\N
cd9412c8-3bcc-4b0f-ac1a-96de1e64dbfa	a2b31a38-7dd2-497d-8988-387fd007c74d	487921fe-f31e-4146-9605-d80a1911d03f	18.000	18.000	pendente	\N	\N	\N
7a2fada7-0188-4135-b519-bd7f2edde95d	a2b31a38-7dd2-497d-8988-387fd007c74d	8359dfe0-5817-4a25-86c5-8e74388e74d1	30.000	30.000	pendente	\N	\N	\N
f5c87e5e-f382-4aa7-8902-7635e7834922	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	e21e7712-f473-4a97-978d-007aba9a58a5	20.000	20.000	pendente	\N	\N	\N
d533039a-29e7-442b-ba63-b0fc9d311afa	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	84c56cfb-733e-43e2-a44b-f4d28b833d30	30.000	30.000	pendente	\N	\N	\N
c5b305f1-d433-4d5e-88ec-5c3f17f84a98	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	e6368d5c-b8db-4940-a797-361492f2e2c6	15.000	15.000	pendente	\N	\N	\N
993ee1fb-98c2-4b2e-a57c-c8a32896ddec	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	6a579354-ca0c-448a-acad-234d1b2f64a3	12.000	12.000	pendente	\N	\N	\N
a7b580f4-6ce0-4d57-9fe7-e3ce0a735541	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	acd02483-51ff-4330-80e2-96928a8eb04b	10.000	10.000	pendente	\N	\N	\N
25c75218-9091-4b92-8b55-fc6bba96b76c	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	c6348adc-2ad7-4e20-8a7a-2845a7b8e211	12.000	12.000	pendente	\N	\N	\N
ad143034-f357-4aab-9c86-3eec45e76423	0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	85879c4e-515a-4edd-adda-a5bf3b76713d	15.000	15.000	pendente	\N	\N	\N
70c11339-c207-4f76-a5c2-22dac0d50601	306689af-8695-4e33-aa59-120217f9cd62	dd29e843-6ee3-475f-b717-29dd3c767b89	10.000	10.000	recebido	10.000	0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	\N
e037b2cd-372d-46a5-8e37-422a56820b13	57cfe7b6-40f4-4f8f-b726-618634cec080	459000f1-4113-45c0-8a8a-193d2f2284cd	10.000	10.000	pendente	\N	\N	\N
a4afc7fc-4d36-4505-a30b-b97b127cbe8b	57cfe7b6-40f4-4f8f-b726-618634cec080	e21e7712-f473-4a97-978d-007aba9a58a5	50.000	50.000	pendente	\N	\N	\N
65343246-5ced-431b-982f-3f2aae751fd9	57cfe7b6-40f4-4f8f-b726-618634cec080	85879c4e-515a-4edd-adda-a5bf3b76713d	10.000	10.000	pendente	\N	\N	\N
ec1ce20c-8933-41ff-a0e2-6380508296b7	596f7b4e-e29b-4513-8850-0101404496e8	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	10.000	10.000	pendente	\N	\N	\N
d5178cda-e5ef-400b-ad88-d61d36ded8b5	596f7b4e-e29b-4513-8850-0101404496e8	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	5.000	5.000	pendente	\N	\N	\N
f95d9671-8322-4e42-8b29-be4c918e30bd	cf43b9d3-4209-4055-bb28-efcd9043c95b	8359dfe0-5817-4a25-86c5-8e74388e74d1	20.000	20.000	recebido	20.000	c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	\N
de8ea50c-3d44-433c-b909-0519e9bafc78	3bad61b1-d6a6-45b9-bd14-68facafb8c0b	8359dfe0-5817-4a25-86c5-8e74388e74d1	4.000	4.000	recebido	4.000	ad459afa-d4e5-41f6-b548-e61ffca371a7	\N
cffb373b-1e32-44d1-9ce2-596a41091aa2	fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	92659717-d51b-40c4-b654-efdf3f53d821	1.000	1.000	recebido	2.000	c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb	\N
4de95fb6-3c36-4275-b43d-7dda51605bf1	b8fd49c8-25ae-4e16-8751-81018f932d60	511fab44-b8f0-442c-99d5-4a3c4bddfb5c	10.000	10.000	recebido	1.000	7380e755-4883-4b96-a056-e877f812a070	\N
8348afb9-1c0b-4343-a2b1-0d2303a301c0	b8fd49c8-25ae-4e16-8751-81018f932d60	ef1d326f-95a8-4a20-a425-a8a8ea8a4017	10.000	5.000	recebido	1.000	7380e755-4883-4b96-a056-e877f812a070	\N
f5bcbf65-792f-4dae-8575-fd2afdd91e7f	fdc44536-596a-4e67-8300-0fbf337cd996	92659717-d51b-40c4-b654-efdf3f53d821	1.000	1.000	pendente	\N	\N	\N
5e5835ce-2cd9-4356-afec-c0b2e2bfdf89	2d9d0141-b555-4c4c-adf4-925715fdfba9	92659717-d51b-40c4-b654-efdf3f53d821	1.000	1.000	pendente	\N	\N	\N
\.


--
-- Data for Name: remessas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.remessas (id, numero, origem, escola_id, recurso, recurso_outro, local_compra, data_remessa, entregue_por, observacao, situacao, cadastrada_por, criada_em, recebida_por, recebida_em, acompanhante, validada_por, validada_em, cancelada_motivo, nota_path, nota_anexada_por, nota_anexada_em, origem_sme_id) FROM stdin;
f362840b-66db-4b69-aed0-a6f8a46246a2	6	remessa	781f2bb4-2592-497e-bd1e-5036b64eb93d	PNAE	\N	Fornecedor de exemplo (teste)	2026-12-05	Entregador de exemplo (teste)	[TESTE] R-0011	recebida	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-13 21:39:51.091023+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-06 21:39:51.091023+00	Funcionário de exemplo	\N	\N	\N	\N	\N	\N	\N
9cbe2674-5010-484b-84e6-8cc43f25f5e7	7	remessa	781f2bb4-2592-497e-bd1e-5036b64eb93d	recurso_proprio	\N	Fornecedor de exemplo (teste)	2026-12-05	Entregador de exemplo (teste)	[TESTE] R-0012	recebida_com_diferenca	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-13 21:39:51.091023+00	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-06 21:39:51.091023+00	Funcionário de exemplo	\N	\N	\N	\N	\N	\N	\N
a2b31a38-7dd2-497d-8988-387fd007c74d	8	remessa	781f2bb4-2592-497e-bd1e-5036b64eb93d	recurso_proprio	\N	Fornecedor de exemplo (teste)	2026-12-11	Entregador de exemplo (teste)	[TESTE] R-0014	pendente	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-13 21:39:51.091023+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
0e34f6be-cb9e-42e5-9ce3-1fae520c95c7	9	remessa	781f2bb4-2592-497e-bd1e-5036b64eb93d	recurso_proprio	\N	Fornecedor de exemplo (teste)	2026-12-12	Entregador de exemplo (teste)	[TESTE] R-0016	pendente	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-13 21:39:51.091023+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
306689af-8695-4e33-aa59-120217f9cd62	10	sem_remessa	781f2bb4-2592-497e-bd1e-5036b64eb93d	recurso_proprio	\N	Doação (teste)	2026-12-08	Doador de exemplo (teste)	[TESTE] DOACAO	recebida	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	2026-12-13 21:39:51.091023+00	be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	2026-12-08 21:39:51.091023+00	\N	\N	\N	\N	\N	\N	\N	\N
57cfe7b6-40f4-4f8f-b726-618634cec080	11	remessa	1bf17846-4c05-4e16-b89c-13c00f4040c1	outro	Fundeb	maria	2026-12-15	Renan	\N	pendente	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-15 02:30:21.87681+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
596f7b4e-e29b-4513-8850-0101404496e8	12	remessa	1bf17846-4c05-4e16-b89c-13c00f4040c1	recurso_proprio	\N	Bom Preço	2026-12-15	Renan	\N	pendente	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:50.90657+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
cf43b9d3-4209-4055-bb28-efcd9043c95b	17	entrada_sme	b849f236-19ef-460e-92b7-3f2e07472d07	recurso_proprio	\N	Digitek	2026-12-19	André do Ônibus	\N	recebida	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:43:31.171022+00	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:43:31.171022+00	\N	\N	\N	\N	\N	\N	\N	\N
3bad61b1-d6a6-45b9-bd14-68facafb8c0b	18	remessa	1bf17846-4c05-4e16-b89c-13c00f4040c1	outro	Estoque da SME	Almoxarifado da SME	2026-12-19	Ber	Teste de estoque	recebida	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:48:22.030316+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:51:56.89945+00	\N	\N	\N	\N	\N	\N	\N	b849f236-19ef-460e-92b7-3f2e07472d07
fe950e9d-f3ae-4e8a-b35f-7e5410c4209f	16	remessa	1bf17846-4c05-4e16-b89c-13c00f4040c1	outro	Estoque da SME	Almoxarifado da SME	2026-12-19	Ber	Teste de estoque	recebida_com_diferenca	9593651f-56b5-4062-8aa3-61a6152abf33	2026-12-20 01:37:36.64954+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:52:19.176111+00	\N	\N	\N	\N	\N	\N	\N	b849f236-19ef-460e-92b7-3f2e07472d07
b8fd49c8-25ae-4e16-8751-81018f932d60	13	remessa	1bf17846-4c05-4e16-b89c-13c00f4040c1	recurso_proprio	\N	Bom Preço	2026-12-15	Renan	\N	recebida_com_diferenca	71172bab-1f3c-440c-a9b2-497011b80f98	2026-12-15 10:55:52.429217+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-20 01:53:38.191211+00	Stephen	\N	\N	\N	\N	\N	\N	\N
fdc44536-596a-4e67-8300-0fbf337cd996	21	remessa	1bf17846-4c05-4e16-b89c-13c00f4040c1	outro	Estoque da SME	Almoxarifado da SME	2026-12-19	Ber	Teste de estoque	cancelada	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 01:57:20.863777+00	\N	\N	\N	\N	\N	erro	\N	\N	\N	b849f236-19ef-460e-92b7-3f2e07472d07
2d9d0141-b555-4c4c-adf4-925715fdfba9	22	remessa	781f2bb4-2592-497e-bd1e-5036b64eb93d	outro	Estoque da SME	Almoxarifado da SME	2026-12-19	Ber	Teste de estoque	pendente	a900eb86-6fa5-4574-981d-f0272a702857	2026-12-20 02:00:08.260474+00	\N	\N	\N	\N	\N	\N	\N	\N	\N	b849f236-19ef-460e-92b7-3f2e07472d07
\.


--
-- Data for Name: salas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.salas (id, escola_id, nome, ativa, criado_em, tipo) FROM stdin;
c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb	1bf17846-4c05-4e16-b89c-13c00f4040c1	Material pedagógico	t	2026-12-11 00:32:03.512754+00	regular
60a089f1-9558-4a0d-9e64-5b6e75ea267e	1bf17846-4c05-4e16-b89c-13c00f4040c1	Almoxarifado de limpeza	t	2026-12-11 00:32:03.512754+00	regular
7380e755-4883-4b96-a056-e877f812a070	1bf17846-4c05-4e16-b89c-13c00f4040c1	Sala de merenda	t	2026-12-11 00:32:03.512754+00	regular
1bce36dd-1e5d-45f6-bc26-92ef6c1ee0d1	781f2bb4-2592-497e-bd1e-5036b64eb93d	Material pedagógico	t	2026-12-13 21:39:51.091023+00	regular
8813bebe-5e81-4585-a2c5-b6ea2058492d	781f2bb4-2592-497e-bd1e-5036b64eb93d	Material do tempo integral	t	2026-12-13 21:39:51.091023+00	regular
43588339-e032-4bbf-936a-d140c4b34410	781f2bb4-2592-497e-bd1e-5036b64eb93d	Almoxarifado de limpeza	t	2026-12-13 21:39:51.091023+00	regular
0ae37e8a-71a5-494b-a9d7-a6e3024dccfc	781f2bb4-2592-497e-bd1e-5036b64eb93d	Sala de merenda	t	2026-12-13 21:39:51.091023+00	regular
ad459afa-d4e5-41f6-b548-e61ffca371a7	1bf17846-4c05-4e16-b89c-13c00f4040c1	Material do tempo integral	t	2026-12-11 00:32:03.512754+00	integral
c4c2bfa9-05c4-48fe-9ff9-e58bfc12d635	b849f236-19ef-460e-92b7-3f2e07472d07	Almoxarifado da SME	t	2026-12-19 21:40:11.260873+00	regular
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.usuarios (id, nome, numero, perfil, escola_id, ativo, criado_em) FROM stdin;
ebceeaa5-7690-41b2-822f-30e3765442af	Thalia Cardoso	38998844592	secretaria	\N	t	2026-12-11 00:32:16.93448+00
d726bb47-d58c-4720-b2a3-44fd5e8d156a	Stephen	38999259308	direcao	1bf17846-4c05-4e16-b89c-13c00f4040c1	t	2026-12-11 00:40:31.690044+00
c5c84ee8-46b5-42a1-8d3c-be146c2873f8	pp teste	12345678	direcao	21bf6222-635d-4b6d-9fdf-0d196af12976	t	2026-12-13 11:41:59.458695+00
9593651f-56b5-4062-8aa3-61a6152abf33	Thalia (teste)	99990001	secretaria	\N	t	2026-12-13 21:39:51.091023+00
71172bab-1f3c-440c-a9b2-497011b80f98	Franh (teste)	99990002	nutricionista	\N	t	2026-12-13 21:39:51.091023+00
9d6b7043-53fc-43b0-8256-4d07e09ecf96	Direção (teste)	99990003	direcao	781f2bb4-2592-497e-bd1e-5036b64eb93d	t	2026-12-13 21:39:51.091023+00
36131715-304a-46ec-aa4e-6764c801db7f	Vice-direção (teste)	99990004	vice_direcao	781f2bb4-2592-497e-bd1e-5036b64eb93d	t	2026-12-13 21:39:51.091023+00
be9ba942-3d7c-4b5b-8fb8-40e3d12aacfe	Auxiliar de secretaria (teste)	99990005	auxiliar_secretaria	781f2bb4-2592-497e-bd1e-5036b64eb93d	t	2026-12-13 21:39:51.091023+00
73f869aa-2d70-4025-a25f-f7b0ae415310	Merendeira (teste)	99990006	merendeira	781f2bb4-2592-497e-bd1e-5036b64eb93d	t	2026-12-13 21:39:51.091023+00
71a575a2-842e-43d1-a8e7-1d4cf5ddc9ef	Auxiliar de biblioteca (teste)	99990007	auxiliar_biblioteca	781f2bb4-2592-497e-bd1e-5036b64eb93d	t	2026-12-13 21:39:51.091023+00
fe0ee5ef-4f97-44ea-8ae0-7a248e78d25d	Bibliotecário(a) (teste)	99990008	bibliotecario	781f2bb4-2592-497e-bd1e-5036b64eb93d	t	2026-12-13 21:39:51.091023+00
a900eb86-6fa5-4574-981d-f0272a702857	Vanessa	99990009	recepcionista_sme	\N	t	2026-12-20 01:33:00.626167+00
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: -
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2026-12-03 15:09:57
20211116045059	2026-12-03 15:09:57
20211116050929	2026-12-03 15:09:57
20211116051442	2026-12-03 15:09:57
20211116212300	2026-12-03 15:09:57
20211116213355	2026-12-03 15:09:57
20211116213934	2026-12-03 15:09:57
20211116214523	2026-12-03 15:09:57
20211122062447	2026-12-03 15:09:57
20211124070109	2026-12-03 15:09:57
20211202204204	2026-12-03 15:09:57
20211202204605	2026-12-03 15:09:57
20211210212804	2026-12-03 15:09:57
20211228014915	2026-12-03 15:09:57
20220107221237	2026-12-03 15:09:57
20220228202821	2026-12-03 15:09:57
20220312004840	2026-12-03 15:09:57
20220603231003	2026-12-03 15:09:57
20220603232444	2026-12-03 15:09:57
20220615214548	2026-12-03 15:09:57
20220712093339	2026-12-03 15:09:57
20220908172859	2026-12-03 15:09:57
20220916233421	2026-12-03 15:09:57
20230119133233	2026-12-03 15:09:57
20230128025114	2026-12-03 15:09:57
20230128025212	2026-12-03 15:09:57
20230227211149	2026-12-03 15:09:57
20230228184745	2026-12-03 15:09:57
20230308225145	2026-12-03 15:09:57
20230328144023	2026-12-03 15:09:57
20231018144023	2026-12-03 15:09:57
20231204144023	2026-12-03 15:09:57
20231204144024	2026-12-03 15:09:57
20231204144025	2026-12-03 15:09:57
20240108234812	2026-12-03 15:09:57
20240109165339	2026-12-03 15:09:57
20240227174441	2026-12-03 15:09:57
20240311171622	2026-12-03 15:09:57
20240321100241	2026-12-03 15:09:57
20240401105812	2026-12-03 15:09:57
20240418121054	2026-12-03 15:09:57
20240523004032	2026-12-03 15:09:57
20240618124746	2026-12-03 15:09:57
20240801235015	2026-12-03 15:09:57
20240805133720	2026-12-03 15:09:57
20240827160934	2026-12-03 15:09:57
20240919163303	2026-12-03 15:09:57
20240919163305	2026-12-03 15:09:57
20241019105805	2026-12-03 15:09:57
20241030150047	2026-12-03 15:09:57
20241108114728	2026-12-03 15:09:57
20241121104152	2026-12-03 15:09:57
20241130184212	2026-12-03 15:09:57
20241220035512	2026-12-03 15:09:57
20241220123912	2026-12-03 15:09:57
20241224161212	2026-12-03 15:09:57
20250107150512	2026-12-03 15:09:57
20250110162412	2026-12-03 15:09:57
20250123174212	2026-12-03 15:09:57
20250128220012	2026-12-03 15:09:57
20250506224012	2026-12-03 15:09:57
20250523164012	2026-12-03 15:09:57
20250714121412	2026-12-03 15:09:57
20250905041441	2026-12-03 15:09:57
20251103001201	2026-12-03 15:09:57
20251120212548	2026-12-03 15:09:57
20251120215549	2026-12-03 15:09:57
20260218120000	2026-12-03 15:09:57
20260326120000	2026-12-03 15:09:57
20260514120000	2026-12-03 15:09:57
20260527120000	2026-12-03 15:09:57
20260528120000	2026-12-03 15:09:57
20260603120000	2026-12-03 15:09:57
20260605120000	2026-12-03 15:09:57
20260606110000	2026-12-03 15:09:57
20260616120000	2026-12-03 15:09:57
20260624120000	2026-12-03 15:09:57
20260626120000	2026-12-03 15:09:57
20260706120000	2026-12-03 15:09:57
20260707120000	2026-12-03 15:09:57
20260709120000	2026-12-03 15:09:57
20260714120000	2026-12-03 15:09:57
20260827120000	2026-12-03 15:09:57
20260914120000	2026-12-03 15:09:57
20260916120000	2026-12-03 15:09:57
20260922120000	2026-12-03 15:09:57
20260925120000	2026-12-03 15:09:57
20260928120000	2026-12-03 15:09:57
20261002120000	2026-12-03 15:09:57
20261007120000	2026-12-03 15:09:57
20261008120000	2026-12-03 15:09:57
20261009120000	2026-12-03 15:09:57
20261022120000	2026-12-03 15:09:57
20261027120000	2026-12-03 15:09:57
20261029120000	2026-12-03 15:09:57
20261103130000	2026-12-03 15:09:57
20261107120000	2026-12-03 15:09:57
20261111120000	2026-12-03 15:09:57
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: -
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter, selected_columns) FROM stdin;
\.


--
-- Data for Name: bucket_lifecycle_states; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.bucket_lifecycle_states (bucket_id, generation, next_run_at, claim_id, claim_until, continuation, last_started_at, last_completed_at, last_success_at, last_result, failure_count, last_error, updated_at) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type, versioning_status, lifecycle_configuration, lifecycle_configuration_generation) FROM stdin;
notas-fiscais	notas-fiscais	\N	2026-12-03 15:56:45.157154+00	2026-12-03 15:56:45.157154+00	f	f	10485760	{image/jpeg,image/png,image/webp,application/pdf}	\N	STANDARD	DISABLED	\N	\N
capas-livros	capas-livros	\N	2026-12-13 01:26:07.652373+00	2026-12-13 01:26:07.652373+00	f	f	2097152	{image/jpeg,image/png,image/webp}	\N	STANDARD	DISABLED	\N	\N
logos-escolas	logos-escolas	\N	2026-12-13 11:36:29.876641+00	2026-12-13 11:36:29.876641+00	f	f	1048576	{image/png,image/jpeg,image/webp}	\N	STANDARD	DISABLED	\N	\N
fotos-emprestimos	fotos-emprestimos	\N	2026-12-13 21:33:31.751212+00	2026-12-13 21:33:31.751212+00	f	f	3145728	{image/jpeg,image/png,image/webp}	\N	STANDARD	DISABLED	\N	\N
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: lifecycle_abandoned_artifacts; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.lifecycle_abandoned_artifacts (bucket_id, key, name, version, attempted_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2026-12-03 15:09:57.310364
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2026-12-03 15:09:57.32019
2	storage-schema	cdc19a79b298ce37cc730487821a1a7b06b98105	2026-12-03 15:09:57.325343
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2026-12-03 15:09:57.34027
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2026-12-03 15:09:57.354637
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2026-12-03 15:09:57.35889
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2026-12-03 15:09:57.363486
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2026-12-03 15:09:57.368778
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2026-12-03 15:09:57.37302
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2026-12-03 15:09:57.377696
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2026-12-03 15:09:57.382329
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2026-12-03 15:09:57.386831
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2026-12-03 15:09:57.391688
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2026-12-03 15:09:57.396191
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2026-12-03 15:09:57.401595
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2026-12-03 15:09:57.420806
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2026-12-03 15:09:57.425063
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2026-12-03 15:09:57.433577
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2026-12-03 15:09:57.460962
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2026-12-03 15:09:57.506609
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2026-12-03 15:09:57.511275
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2026-12-03 15:09:57.517053
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2026-12-03 15:09:57.530875
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2026-12-03 15:09:57.541703
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2026-12-03 15:09:57.546719
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2026-12-03 15:09:57.551894
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2026-12-03 15:09:57.557338
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2026-12-03 15:09:57.561374
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2026-12-03 15:09:57.565581
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2026-12-03 15:09:57.569558
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2026-12-03 15:09:57.574428
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2026-12-03 15:09:57.579974
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2026-12-03 15:09:57.583927
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2026-12-03 15:09:57.594697
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2026-12-03 15:09:57.624742
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2026-12-03 15:09:57.634933
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2026-12-03 15:09:57.638657
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2026-12-03 15:09:57.64442
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2026-12-03 15:09:57.649354
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2026-12-03 15:09:57.65889
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2026-12-03 15:09:57.66284
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2026-12-03 15:09:57.666572
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2026-12-03 15:09:57.670701
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2026-12-03 15:09:57.674768
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2026-12-03 15:09:57.679029
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2026-12-03 15:09:57.684212
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2026-12-03 15:09:57.695149
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2026-12-03 15:09:57.699302
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2026-12-03 15:09:57.702965
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-12-03 15:09:57.719451
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-12-03 15:09:57.724055
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-12-03 15:09:57.742704
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-12-03 15:09:57.744713
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-12-03 15:09:57.754698
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-12-03 15:09:57.757162
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-12-03 15:09:57.758929
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-12-03 15:09:57.763696
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-12-03 15:09:57.768995
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-12-03 15:09:57.772977
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-12-03 15:09:57.778459
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-12-03 15:09:57.782894
61	mark-filename-immutable	fe0096517ae9d60aaec1d110172ba9036dc66bb7	2026-12-03 15:09:57.787656
62	object-versioning-core	c6567e688f8c4a76887e7c1b117b2d58f4feccba	2026-12-03 15:09:57.824685
63	fix-search-name-relative-to-prefix	c7485e417624f795ce8bb2da21927f48e088904d	2026-12-03 15:09:57.8317
64	fix-search-by-timestamp-sqli	0af424ecd388a39bb1645184b222185a12149675	2026-12-03 15:09:57.840764
65	objects-key-version-index	da319c4b89ba800ce795d1b699f3a70675138058	2026-12-03 15:09:57.86544
66	objects-current-version-index	191466c93aa2c46a00e36505577c5fcab8d7cb4b	2026-12-03 15:09:57.885118
67	objects-null-version-index	15bfe8c35b66642b6c78ba60060fa8793bd2207a	2026-12-03 15:09:57.903935
68	bucket-lifecycle-configuration	3c08f6f889922f399519722a932b51007c11bebc	2026-12-03 15:09:57.905922
69	validate-bucket-lifecycle-constraints	4febacaaaa0e61e2b783bef081fe03a287e65eb3	2026-12-03 15:09:57.936223
70	list-objects-with-versions	5c17c3777616cd8d7b18b82835525fa3205af57b	2026-12-03 15:09:57.955344
71	objects-delete-marker-index	6d14858e66c66f8d6accf8a2630aefd1527fddba	2026-12-03 15:09:57.994354
72	drop-bucketid-objname-index	302beb09e1b469d7d4db19566f2389d280b64aa3	2026-12-03 15:09:58.000768
73	revoke-grants-to-unused-operations	ba9244051be09f22f714fc0170a2539f8b5f0e68	2026-12-03 15:09:58.002579
74	unlock-object-versioning	dacb58ecb37678de855505b3e1c5aec0d5df7894	2026-12-03 15:09:58.019562
75	enforce-bucket-lifecycle-update-role	8454a556116c985db857d3b99de94a31a68ad273	2026-12-03 15:09:58.035251
76	noncurrent-lifecycle	052cbe11956fd14b85861fc19537c0303b73010e	2026-12-03 15:09:58.045972
77	noncurrent-lifecycle-archived-order-index	d68b03438a987aa1324a0fca68f7078cb2ffb849	2026-12-03 15:09:58.111849
78	noncurrent-lifecycle-archived-due-index	c82ba0e577ec5c3496b1077ff385ce4645497698	2026-12-03 15:09:58.120009
79	lifecycle-writer-coordination	3b38458424d2099e6b2e3cb4233590060f527fe1	2026-12-03 15:09:58.124325
80	revoke-extra-lifecycle-postgres-grants	18cfbf5c5b356469e1e95f3aa1b59ba111d82a06	2026-12-03 15:09:58.15153
81	s3-multipart-uploads-parts-index	ffc7c8ec576435de8231e5d2f5b3f76679fde502	2026-12-03 15:09:58.16275
82	inline-path-helper-functions	f008446378decc202729c220a9f5dec8405732a6	2026-12-15 09:57:55.494828
83	restore-storage-rls	75e8edeb01ff0b52926f1388f7f947ee6c55428c	2026-12-17 09:59:18.215324
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, archived_at, is_delete_marker, is_versioned) FROM stdin;
a7c4c647-0345-432e-976b-03beacfac818	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/722ce2b0-04d0-4665-916e-83be76a68a02.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 04:40:48.576957+00	2026-12-13 04:40:48.576957+00	2026-12-13 04:40:48.576957+00	{"eTag": "\\"660091c4e3d017d5c9870a95c26f7ec3\\"", "size": 25866, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-13T04:40:49.000Z", "contentLength": 25866, "httpStatusCode": 200}	44d45986-5a71-497d-90f5-1512c8302c08	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
2937a6b8-4cf9-4664-b663-5041d80a2ad5	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/ed824823-2930-486c-9de2-ccb09171e6a8.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:26:06.936116+00	2026-12-14 10:26:06.936116+00	2026-12-14 10:26:06.936116+00	{"eTag": "\\"e2d3d74d6fc28c9ee13b543e5152970e\\"", "size": 29532, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-14T10:26:07.000Z", "contentLength": 29532, "httpStatusCode": 200}	42e4aa4e-e244-409a-a055-262b18687ddf	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
3e10be12-c024-4127-8e8e-d8049d8dcbaf	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/5f47f1c6-57cc-48b0-b818-ddfd0f4def1a.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:27:42.59515+00	2026-12-14 10:27:42.59515+00	2026-12-14 10:27:42.59515+00	{"eTag": "\\"e250a499215f3c76826dc08f04cd6be3\\"", "size": 28586, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-14T10:27:43.000Z", "contentLength": 28586, "httpStatusCode": 200}	62a347e1-2fb1-4617-88e3-c90ed048b78a	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
d1bf6cb3-e152-41a2-ba77-213fed181506	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/8b6a5699-8027-490d-b654-c62306be83fa.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:29:21.330803+00	2026-12-14 10:29:21.330803+00	2026-12-14 10:29:21.330803+00	{"eTag": "\\"3fa2ef7a90ce143c2880566e3882ee2c\\"", "size": 35774, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-14T10:29:22.000Z", "contentLength": 35774, "httpStatusCode": 200}	abb39043-4dbf-4e6e-9d34-6cb02eaae282	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
b06709da-8e76-4c32-9b9e-be5fad5b5d93	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/204d04e3-536a-463c-8d4a-578c86ea356a.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:30:56.7205+00	2026-12-14 10:30:56.7205+00	2026-12-14 10:30:56.7205+00	{"eTag": "\\"3b2db862a0eb19657cabae4a051774c4\\"", "size": 30330, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-14T10:30:57.000Z", "contentLength": 30330, "httpStatusCode": 200}	6e39a457-9065-464f-9b92-3ecd17cd819c	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
4365ed55-a6ae-45f5-856d-9c6f285fb6ce	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/fc1eb9ad-29be-4045-a5a4-b73a718b2bf6.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-14 10:35:14.112943+00	2026-12-14 10:35:14.112943+00	2026-12-14 10:35:14.112943+00	{"eTag": "\\"3f25665cc066e04b692590c08cd49c42\\"", "size": 32317, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-14T10:35:15.000Z", "contentLength": 32317, "httpStatusCode": 200}	3cb17ee2-d4b6-44d4-a329-b24097b4a524	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
1a1290a4-6ce4-472a-85e7-ac50816175c6	fotos-emprestimos	781f2bb4-2592-497e-bd1e-5036b64eb93d/9c92a061-51e7-4e14-af06-c0dcb85ff6f5.jpg	9d6b7043-53fc-43b0-8256-4d07e09ecf96	2026-12-15 11:47:08.857458+00	2026-12-15 11:47:08.857458+00	2026-12-15 11:47:08.857458+00	{"eTag": "\\"9a2bf8e29d50eb68b91bbe831eb9a51d\\"", "size": 97424, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-15T11:47:09.000Z", "contentLength": 97424, "httpStatusCode": 200}	657745e9-9ef1-40ee-b16a-0fc83d30b626	9d6b7043-53fc-43b0-8256-4d07e09ecf96	{}	\N	f	f
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: -
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: -
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 87, true);


--
-- Name: jobid_seq; Type: SEQUENCE SET; Schema: cron; Owner: -
--

SELECT pg_catalog.setval('cron.jobid_seq', 2, true);


--
-- Name: runid_seq; Type: SEQUENCE SET; Schema: cron; Owner: -
--

SELECT pg_catalog.setval('cron.runid_seq', 631, true);


--
-- Name: agenda_tentativas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.agenda_tentativas_id_seq', 2, true);


--
-- Name: registro_alteracoes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.registro_alteracoes_id_seq', 633, true);


--
-- Name: remessas_numero_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.remessas_numero_seq', 22, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: -
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_key UNIQUE (mfa_factor_id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_pkey PRIMARY KEY (id);


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_key UNIQUE (user_id);


--
-- Name: mfa_recovery_codes mfa_recovery_codes_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: scim_tokens scim_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_pkey PRIMARY KEY (id);


--
-- Name: scim_users scim_users_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: agenda_links agenda_links_codigo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_links
    ADD CONSTRAINT agenda_links_codigo_key UNIQUE (codigo);


--
-- Name: agenda_links agenda_links_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_links
    ADD CONSTRAINT agenda_links_pkey PRIMARY KEY (escola_id);


--
-- Name: agenda_tentativas agenda_tentativas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_tentativas
    ADD CONSTRAINT agenda_tentativas_pkey PRIMARY KEY (id);


--
-- Name: agendamentos agendamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agendamentos
    ADD CONSTRAINT agendamentos_pkey PRIMARY KEY (id);


--
-- Name: avisos avisos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos
    ADD CONSTRAINT avisos_pkey PRIMARY KEY (id);


--
-- Name: copias_dados copias_dados_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.copias_dados
    ADD CONSTRAINT copias_dados_pkey PRIMARY KEY (id);


--
-- Name: emprestimos_externos_devolucoes emprestimos_externos_devolucoes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos_devolucoes
    ADD CONSTRAINT emprestimos_externos_devolucoes_pkey PRIMARY KEY (id);


--
-- Name: emprestimos_externos emprestimos_externos_id_escola_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos
    ADD CONSTRAINT emprestimos_externos_id_escola_id_key UNIQUE (id, escola_id);


--
-- Name: emprestimos_externos emprestimos_externos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos
    ADD CONSTRAINT emprestimos_externos_pkey PRIMARY KEY (id);


--
-- Name: emprestimos emprestimos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos
    ADD CONSTRAINT emprestimos_pkey PRIMARY KEY (id);


--
-- Name: equipamentos equipamentos_id_escola_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.equipamentos
    ADD CONSTRAINT equipamentos_id_escola_id_key UNIQUE (id, escola_id);


--
-- Name: equipamentos equipamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.equipamentos
    ADD CONSTRAINT equipamentos_pkey PRIMARY KEY (id);


--
-- Name: escolas escolas_nome_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.escolas
    ADD CONSTRAINT escolas_nome_key UNIQUE (nome);


--
-- Name: escolas escolas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.escolas
    ADD CONSTRAINT escolas_pkey PRIMARY KEY (id);


--
-- Name: funcionario_contatos funcionario_contatos_escola_id_telefone_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funcionario_contatos
    ADD CONSTRAINT funcionario_contatos_escola_id_telefone_key UNIQUE (escola_id, telefone);


--
-- Name: funcionario_contatos funcionario_contatos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funcionario_contatos
    ADD CONSTRAINT funcionario_contatos_pkey PRIMARY KEY (funcionario_id);


--
-- Name: funcionarios funcionarios_id_escola_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funcionarios
    ADD CONSTRAINT funcionarios_id_escola_id_key UNIQUE (id, escola_id);


--
-- Name: funcionarios funcionarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funcionarios
    ADD CONSTRAINT funcionarios_pkey PRIMARY KEY (id);


--
-- Name: inventario_itens inventario_itens_inventario_id_sala_id_item_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventario_itens
    ADD CONSTRAINT inventario_itens_inventario_id_sala_id_item_id_key UNIQUE (inventario_id, sala_id, item_id);


--
-- Name: inventario_itens inventario_itens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventario_itens
    ADD CONSTRAINT inventario_itens_pkey PRIMARY KEY (id);


--
-- Name: inventarios inventarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventarios
    ADD CONSTRAINT inventarios_pkey PRIMARY KEY (id);


--
-- Name: itens itens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.itens
    ADD CONSTRAINT itens_pkey PRIMARY KEY (id);


--
-- Name: limites_estoque limites_estoque_escola_id_item_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.limites_estoque
    ADD CONSTRAINT limites_estoque_escola_id_item_id_key UNIQUE (escola_id, item_id);


--
-- Name: limites_estoque limites_estoque_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.limites_estoque
    ADD CONSTRAINT limites_estoque_pkey PRIMARY KEY (id);


--
-- Name: livros livros_id_escola_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_id_escola_id_key UNIQUE (id, escola_id);


--
-- Name: livros livros_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_pkey PRIMARY KEY (id);


--
-- Name: movimentacoes movimentacoes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_pkey PRIMARY KEY (id);


--
-- Name: preferencias preferencias_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.preferencias
    ADD CONSTRAINT preferencias_pkey PRIMARY KEY (usuario_id);


--
-- Name: registro_alteracoes registro_alteracoes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.registro_alteracoes
    ADD CONSTRAINT registro_alteracoes_pkey PRIMARY KEY (id);


--
-- Name: remessa_itens remessa_itens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessa_itens
    ADD CONSTRAINT remessa_itens_pkey PRIMARY KEY (id);


--
-- Name: remessa_itens remessa_itens_remessa_id_item_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessa_itens
    ADD CONSTRAINT remessa_itens_remessa_id_item_id_key UNIQUE (remessa_id, item_id);


--
-- Name: remessas remessas_numero_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_numero_key UNIQUE (numero);


--
-- Name: remessas remessas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_pkey PRIMARY KEY (id);


--
-- Name: salas salas_escola_id_nome_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salas
    ADD CONSTRAINT salas_escola_id_nome_key UNIQUE (escola_id, nome);


--
-- Name: salas salas_id_escola_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salas
    ADD CONSTRAINT salas_id_escola_id_key UNIQUE (id, escola_id);


--
-- Name: salas salas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salas
    ADD CONSTRAINT salas_pkey PRIMARY KEY (id);


--
-- Name: usuarios usuarios_numero_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_numero_key UNIQUE (numero);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: bucket_lifecycle_states bucket_lifecycle_states_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.bucket_lifecycle_states
    ADD CONSTRAINT bucket_lifecycle_states_pkey PRIMARY KEY (bucket_id);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: lifecycle_abandoned_artifacts lifecycle_abandoned_artifacts_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.lifecycle_abandoned_artifacts
    ADD CONSTRAINT lifecycle_abandoned_artifacts_pkey PRIMARY KEY (bucket_id, key);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: idx_users_created_at_desc; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_users_created_at_desc ON auth.users USING btree (created_at DESC);


--
-- Name: idx_users_email; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_users_email ON auth.users USING btree (email);


--
-- Name: idx_users_last_sign_in_at_desc; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_users_last_sign_in_at_desc ON auth.users USING btree (last_sign_in_at DESC);


--
-- Name: idx_users_name; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_users_name ON auth.users USING btree (((raw_user_meta_data ->> 'name'::text))) WHERE ((raw_user_meta_data ->> 'name'::text) IS NOT NULL);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: mfa_recovery_codes_set_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_recovery_codes_set_id_idx ON auth.mfa_recovery_codes USING btree (mfa_recovery_code_set_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_link_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_link_token_hash_hash_idx ON auth.one_time_tokens USING hash (link_token_hash);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: scim_tokens_expires_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_tokens_expires_at_idx ON auth.scim_tokens USING btree (expires_at);


--
-- Name: scim_tokens_revoked_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_tokens_revoked_at_idx ON auth.scim_tokens USING btree (revoked_at);


--
-- Name: scim_tokens_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_tokens_sso_provider_id_idx ON auth.scim_tokens USING btree (sso_provider_id);


--
-- Name: scim_tokens_token_hash_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX scim_tokens_token_hash_key ON auth.scim_tokens USING btree (token_hash);


--
-- Name: scim_users_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_created_at_idx ON auth.scim_users USING btree (sso_provider_id, created_at, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_deleted_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_deleted_at_idx ON auth.scim_users USING btree (deleted_at);


--
-- Name: scim_users_external_id_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX scim_users_external_id_key ON auth.scim_users USING btree (sso_provider_id, external_id) WHERE ((external_id IS NOT NULL) AND (deleted_at IS NULL));


--
-- Name: scim_users_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_id_idx ON auth.scim_users USING btree (sso_provider_id, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_sso_provider_id_idx ON auth.scim_users USING btree (sso_provider_id);


--
-- Name: scim_users_updated_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_updated_at_idx ON auth.scim_users USING btree (sso_provider_id, updated_at, id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_user_id_idx ON auth.scim_users USING btree (user_id);


--
-- Name: scim_users_user_name_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX scim_users_user_name_idx ON auth.scim_users USING btree (sso_provider_id, user_name COLLATE "C", id) WHERE (deleted_at IS NULL);


--
-- Name: scim_users_user_name_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX scim_users_user_name_key ON auth.scim_users USING btree (sso_provider_id, user_name) WHERE (deleted_at IS NULL);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: agend_dia_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX agend_dia_idx ON public.agendamentos USING btree (escola_id, data) WHERE (cancelado_em IS NULL);


--
-- Name: agend_func_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX agend_func_idx ON public.agendamentos USING btree (funcionario_id, data) WHERE (cancelado_em IS NULL);


--
-- Name: agend_slot_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX agend_slot_idx ON public.agendamentos USING btree (equipamento_id, data, horario) WHERE (cancelado_em IS NULL);


--
-- Name: agenda_tent_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX agenda_tent_idx ON public.agenda_tentativas USING btree (chave, criado_em);


--
-- Name: avisos_escola_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX avisos_escola_idx ON public.avisos USING btree (escola_id, lido);


--
-- Name: avisos_estoque_baixo_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX avisos_estoque_baixo_uq ON public.avisos USING btree (escola_id, item_id, destino) WHERE ((tipo = 'estoque_baixo'::text) AND (NOT lido));


--
-- Name: avisos_remessa_pendente_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX avisos_remessa_pendente_uq ON public.avisos USING btree (tipo, remessa_id, destino) WHERE (tipo = 'remessa_pendente'::text);


--
-- Name: emp_escola_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX emp_escola_idx ON public.emprestimos USING btree (escola_id, devolvido_em);


--
-- Name: emp_leitor_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX emp_leitor_idx ON public.emprestimos USING btree (escola_id, lower(leitor_nome));


--
-- Name: emp_livro_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX emp_livro_idx ON public.emprestimos USING btree (livro_id) WHERE (devolvido_em IS NULL);


--
-- Name: empext_escola_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX empext_escola_idx ON public.emprestimos_externos USING btree (escola_id, encerrado_em, prevista_em);


--
-- Name: empextdev_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX empextdev_idx ON public.emprestimos_externos_devolucoes USING btree (emprestimo_id);


--
-- Name: equipamentos_nome_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX equipamentos_nome_uq ON public.equipamentos USING btree (escola_id, lower(btrim(nome)));


--
-- Name: inventarios_um_aberto_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX inventarios_um_aberto_uq ON public.inventarios USING btree (escola_id) WHERE (situacao = 'em_andamento'::text);


--
-- Name: itens_nome_unidade_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX itens_nome_unidade_uq ON public.itens USING btree (lower(btrim(nome)), lower(btrim(unidade)));


--
-- Name: livros_codigo_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX livros_codigo_uq ON public.livros USING btree (escola_id, codigo_barras) WHERE (codigo_barras IS NOT NULL);


--
-- Name: livros_titulo_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX livros_titulo_idx ON public.livros USING btree (escola_id, lower(titulo));


--
-- Name: mov_data_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mov_data_idx ON public.movimentacoes USING btree (escola_id, data_fato);


--
-- Name: mov_escola_item_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mov_escola_item_idx ON public.movimentacoes USING btree (escola_id, item_id);


--
-- Name: mov_func_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mov_func_idx ON public.movimentacoes USING btree (funcionario_id);


--
-- Name: mov_origem_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mov_origem_idx ON public.movimentacoes USING btree (origem_id);


--
-- Name: mov_remessa_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mov_remessa_idx ON public.movimentacoes USING btree (remessa_id);


--
-- Name: mov_sala_item_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX mov_sala_item_idx ON public.movimentacoes USING btree (sala_id, item_id);


--
-- Name: mov_um_estorno_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX mov_um_estorno_uq ON public.movimentacoes USING btree (estorna_id) WHERE (estorna_id IS NOT NULL);


--
-- Name: reg_alt_escola_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX reg_alt_escola_idx ON public.registro_alteracoes USING btree (escola_id, feito_em DESC);


--
-- Name: reg_alt_tabela_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX reg_alt_tabela_idx ON public.registro_alteracoes USING btree (tabela, registro_id);


--
-- Name: remessas_escola_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX remessas_escola_idx ON public.remessas USING btree (escola_id, situacao);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: -
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_replay_index; Type: INDEX; Schema: realtime; Owner: -
--

CREATE INDEX messages_replay_index ON ONLY realtime.messages USING btree (topic, inserted_at DESC, COALESCE(expires_at, 'infinity'::timestamp without time zone)) WHERE ((extension = 'broadcast'::text) AND (private = true));


--
-- Name: subscription_subscription_id_entity_filters_hash_key; Type: INDEX; Schema: realtime; Owner: -
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_hash_key ON realtime.subscription USING btree (subscription_id, entity, realtime.filters_hash(filters), action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucket_lifecycle_states_due_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX bucket_lifecycle_states_due_idx ON storage.bucket_lifecycle_states USING btree (next_run_at, bucket_id) WHERE (next_run_at IS NOT NULL);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_multipart_uploads_parts_upload_part; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_multipart_uploads_parts_upload_part ON storage.s3_multipart_uploads_parts USING btree (upload_id, part_number);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: idx_objects_current_version; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX idx_objects_current_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (archived_at IS NULL);


--
-- Name: idx_objects_delete_markers; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_delete_markers ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE is_delete_marker;


--
-- Name: idx_objects_null_version; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX idx_objects_null_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (NOT is_versioned);


--
-- Name: lifecycle_abandoned_artifacts_attempted_at_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX lifecycle_abandoned_artifacts_attempted_at_idx ON storage.lifecycle_abandoned_artifacts USING btree (attempted_at);


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: objects_archived_due_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX objects_archived_due_idx ON storage.objects USING btree (bucket_id, archived_at, name COLLATE "C") INCLUDE (id, version, is_delete_marker) WHERE (archived_at IS NOT NULL);


--
-- Name: objects_archived_order_uq; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX objects_archived_order_uq ON storage.objects USING btree (bucket_id, name COLLATE "C", archived_at) WHERE (archived_at IS NOT NULL);


--
-- Name: objects_bucket_id_name_version_key; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX objects_bucket_id_name_version_key ON storage.objects USING btree (bucket_id, name COLLATE "C", version) NULLS NOT DISTINCT;


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: agendamentos auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.agendamentos FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: emprestimos auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.emprestimos FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: emprestimos_externos auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.emprestimos_externos FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: emprestimos_externos_devolucoes auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.emprestimos_externos_devolucoes FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: equipamentos auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.equipamentos FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: escolas auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.escolas FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: funcionarios auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.funcionarios FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: inventario_itens auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.inventario_itens FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: inventarios auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.inventarios FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: itens auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.itens FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: limites_estoque auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.limites_estoque FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: livros auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.livros FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: remessa_itens auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.remessa_itens FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: remessas auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.remessas FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: salas auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.salas FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: usuarios auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.usuarios FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


--
-- Name: avisos aviso_lido; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER aviso_lido BEFORE UPDATE ON public.avisos FOR EACH ROW EXECUTE FUNCTION cgd.t_aviso_lido();


--
-- Name: inventario_itens ii_antes_insert; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER ii_antes_insert BEFORE INSERT ON public.inventario_itens FOR EACH ROW EXECUTE FUNCTION cgd.t_ii_antes_insert();


--
-- Name: movimentacoes mov_antes_insert; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER mov_antes_insert BEFORE INSERT ON public.movimentacoes FOR EACH ROW EXECUTE FUNCTION cgd.t_mov_antes_insert();


--
-- Name: movimentacoes mov_depois_insert; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER mov_depois_insert AFTER INSERT ON public.movimentacoes FOR EACH ROW EXECUTE FUNCTION cgd.t_mov_depois_insert();


--
-- Name: movimentacoes mov_sem_alterar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER mov_sem_alterar BEFORE DELETE OR UPDATE ON public.movimentacoes FOR EACH ROW EXECUTE FUNCTION cgd.t_bloquear_alteracao();


--
-- Name: movimentacoes mov_sem_truncar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER mov_sem_truncar BEFORE TRUNCATE ON public.movimentacoes FOR EACH STATEMENT EXECUTE FUNCTION cgd.t_bloquear_alteracao();


--
-- Name: movimentacoes mov_sme_regras; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER mov_sme_regras BEFORE INSERT ON public.movimentacoes FOR EACH ROW EXECUTE FUNCTION cgd.t_mov_sme_regras();


--
-- Name: registro_alteracoes reg_sem_alterar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER reg_sem_alterar BEFORE DELETE OR UPDATE ON public.registro_alteracoes FOR EACH ROW EXECUTE FUNCTION cgd.t_bloquear_alteracao();


--
-- Name: registro_alteracoes reg_sem_truncar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER reg_sem_truncar BEFORE TRUNCATE ON public.registro_alteracoes FOR EACH STATEMENT EXECUTE FUNCTION cgd.t_bloquear_alteracao();


--
-- Name: remessas remessa_sme_retorno; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER remessa_sme_retorno AFTER UPDATE OF situacao ON public.remessas FOR EACH ROW EXECUTE FUNCTION cgd.t_remessa_sme_retorno();


--
-- Name: remessa_itens ri_antes_insert; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER ri_antes_insert BEFORE INSERT ON public.remessa_itens FOR EACH ROW EXECUTE FUNCTION cgd.t_ri_antes_insert();


--
-- Name: remessa_itens ri_sme_travar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER ri_sme_travar BEFORE INSERT OR DELETE OR UPDATE ON public.remessa_itens FOR EACH ROW EXECUTE FUNCTION cgd.t_ri_sme_travar();


--
-- Name: usuarios usuario_sme; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER usuario_sme BEFORE INSERT OR UPDATE OF perfil, escola_id ON public.usuarios FOR EACH ROW EXECUTE FUNCTION cgd.t_usuario_sme();


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: -
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets enforce_versioning_status_transition; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER enforce_versioning_status_transition BEFORE UPDATE OF versioning_status ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_versioning_status_transition();


--
-- Name: buckets protect_active_lifecycle_states; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_active_lifecycle_states BEFORE DELETE ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.protect_active_lifecycle_states();


--
-- Name: buckets protect_bucket_control_insert; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_bucket_control_insert BEFORE INSERT ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.protect_bucket_control_columns('service_role');


--
-- Name: buckets protect_bucket_control_update; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_bucket_control_update BEFORE UPDATE OF lifecycle_configuration, lifecycle_configuration_generation ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.protect_bucket_control_columns();


--
-- Name: buckets protect_bucket_control_update_role; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_bucket_control_update_role AFTER UPDATE OF lifecycle_configuration, lifecycle_configuration_generation ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_lifecycle_service_role('service_role');


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: buckets wake_lifecycle_on_policy_write; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER wake_lifecycle_on_policy_write AFTER INSERT OR UPDATE OF lifecycle_configuration_generation ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.wake_lifecycle_state();


--
-- Name: buckets wake_lifecycle_on_versioning_enable; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER wake_lifecycle_on_versioning_enable AFTER UPDATE OF versioning_status ON storage.buckets FOR EACH ROW WHEN ((new.lifecycle_configuration IS NOT NULL)) EXECUTE FUNCTION storage.wake_lifecycle_state();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_fkey FOREIGN KEY (mfa_factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_recovery_codes mfa_recovery_codes_mfa_recovery_code_set_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_mfa_recovery_code_set_id_fkey FOREIGN KEY (mfa_recovery_code_set_id) REFERENCES auth.mfa_recovery_code_sets(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_tokens scim_tokens_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_users scim_users_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: scim_users scim_users_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: agenda_links agenda_links_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_links
    ADD CONSTRAINT agenda_links_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: agendamentos agendamentos_cancelado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agendamentos
    ADD CONSTRAINT agendamentos_cancelado_por_fkey FOREIGN KEY (cancelado_por) REFERENCES public.usuarios(id);


--
-- Name: agendamentos agendamentos_criado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agendamentos
    ADD CONSTRAINT agendamentos_criado_por_fkey FOREIGN KEY (criado_por) REFERENCES public.usuarios(id);


--
-- Name: agendamentos agendamentos_equipamento_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agendamentos
    ADD CONSTRAINT agendamentos_equipamento_id_escola_id_fkey FOREIGN KEY (equipamento_id, escola_id) REFERENCES public.equipamentos(id, escola_id);


--
-- Name: agendamentos agendamentos_funcionario_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agendamentos
    ADD CONSTRAINT agendamentos_funcionario_id_escola_id_fkey FOREIGN KEY (funcionario_id, escola_id) REFERENCES public.funcionarios(id, escola_id);


--
-- Name: avisos avisos_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos
    ADD CONSTRAINT avisos_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: avisos avisos_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos
    ADD CONSTRAINT avisos_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.itens(id);


--
-- Name: avisos avisos_lido_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos
    ADD CONSTRAINT avisos_lido_por_fkey FOREIGN KEY (lido_por) REFERENCES public.usuarios(id);


--
-- Name: avisos avisos_remessa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos
    ADD CONSTRAINT avisos_remessa_id_fkey FOREIGN KEY (remessa_id) REFERENCES public.remessas(id);


--
-- Name: copias_dados copias_dados_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.copias_dados
    ADD CONSTRAINT copias_dados_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: copias_dados copias_dados_feita_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.copias_dados
    ADD CONSTRAINT copias_dados_feita_por_fkey FOREIGN KEY (feita_por) REFERENCES public.usuarios(id);


--
-- Name: emprestimos emprestimos_devolvido_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos
    ADD CONSTRAINT emprestimos_devolvido_por_fkey FOREIGN KEY (devolvido_por) REFERENCES public.usuarios(id);


--
-- Name: emprestimos_externos_devolucoes emprestimos_externos_devolucoes_devolvido_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos_devolucoes
    ADD CONSTRAINT emprestimos_externos_devolucoes_devolvido_por_fkey FOREIGN KEY (devolvido_por) REFERENCES public.usuarios(id);


--
-- Name: emprestimos_externos_devolucoes emprestimos_externos_devolucoes_emprestimo_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos_devolucoes
    ADD CONSTRAINT emprestimos_externos_devolucoes_emprestimo_id_escola_id_fkey FOREIGN KEY (emprestimo_id, escola_id) REFERENCES public.emprestimos_externos(id, escola_id);


--
-- Name: emprestimos_externos emprestimos_externos_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos
    ADD CONSTRAINT emprestimos_externos_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: emprestimos_externos emprestimos_externos_registrado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos_externos
    ADD CONSTRAINT emprestimos_externos_registrado_por_fkey FOREIGN KEY (registrado_por) REFERENCES public.usuarios(id);


--
-- Name: emprestimos emprestimos_livro_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos
    ADD CONSTRAINT emprestimos_livro_id_escola_id_fkey FOREIGN KEY (livro_id, escola_id) REFERENCES public.livros(id, escola_id);


--
-- Name: emprestimos emprestimos_registrado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos
    ADD CONSTRAINT emprestimos_registrado_por_fkey FOREIGN KEY (registrado_por) REFERENCES public.usuarios(id);


--
-- Name: equipamentos equipamentos_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.equipamentos
    ADD CONSTRAINT equipamentos_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: funcionario_contatos funcionario_contatos_funcionario_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funcionario_contatos
    ADD CONSTRAINT funcionario_contatos_funcionario_id_escola_id_fkey FOREIGN KEY (funcionario_id, escola_id) REFERENCES public.funcionarios(id, escola_id);


--
-- Name: funcionarios funcionarios_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.funcionarios
    ADD CONSTRAINT funcionarios_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: inventario_itens inventario_itens_inventario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventario_itens
    ADD CONSTRAINT inventario_itens_inventario_id_fkey FOREIGN KEY (inventario_id) REFERENCES public.inventarios(id);


--
-- Name: inventario_itens inventario_itens_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventario_itens
    ADD CONSTRAINT inventario_itens_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.itens(id);


--
-- Name: inventario_itens inventario_itens_sala_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventario_itens
    ADD CONSTRAINT inventario_itens_sala_id_fkey FOREIGN KEY (sala_id) REFERENCES public.salas(id);


--
-- Name: inventarios inventarios_concluido_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventarios
    ADD CONSTRAINT inventarios_concluido_por_fkey FOREIGN KEY (concluido_por) REFERENCES public.usuarios(id);


--
-- Name: inventarios inventarios_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventarios
    ADD CONSTRAINT inventarios_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: inventarios inventarios_iniciado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventarios
    ADD CONSTRAINT inventarios_iniciado_por_fkey FOREIGN KEY (iniciado_por) REFERENCES public.usuarios(id);


--
-- Name: limites_estoque limites_estoque_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.limites_estoque
    ADD CONSTRAINT limites_estoque_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: limites_estoque limites_estoque_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.limites_estoque
    ADD CONSTRAINT limites_estoque_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.itens(id);


--
-- Name: livros livros_criado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_criado_por_fkey FOREIGN KEY (criado_por) REFERENCES public.usuarios(id);


--
-- Name: livros livros_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: movimentacoes movimentacoes_estorna_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_estorna_id_fkey FOREIGN KEY (estorna_id) REFERENCES public.movimentacoes(id);


--
-- Name: movimentacoes movimentacoes_funcionario_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_funcionario_id_escola_id_fkey FOREIGN KEY (funcionario_id, escola_id) REFERENCES public.funcionarios(id, escola_id);


--
-- Name: movimentacoes movimentacoes_inventario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_inventario_id_fkey FOREIGN KEY (inventario_id) REFERENCES public.inventarios(id);


--
-- Name: movimentacoes movimentacoes_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.itens(id);


--
-- Name: movimentacoes movimentacoes_origem_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_origem_id_fkey FOREIGN KEY (origem_id) REFERENCES public.movimentacoes(id);


--
-- Name: movimentacoes movimentacoes_registrado_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_registrado_por_fkey FOREIGN KEY (registrado_por) REFERENCES public.usuarios(id);


--
-- Name: movimentacoes movimentacoes_remessa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_remessa_id_fkey FOREIGN KEY (remessa_id) REFERENCES public.remessas(id);


--
-- Name: movimentacoes movimentacoes_remessa_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_remessa_item_id_fkey FOREIGN KEY (remessa_item_id) REFERENCES public.remessa_itens(id);


--
-- Name: movimentacoes movimentacoes_sala_id_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.movimentacoes
    ADD CONSTRAINT movimentacoes_sala_id_escola_id_fkey FOREIGN KEY (sala_id, escola_id) REFERENCES public.salas(id, escola_id);


--
-- Name: preferencias preferencias_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.preferencias
    ADD CONSTRAINT preferencias_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


--
-- Name: remessa_itens remessa_itens_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessa_itens
    ADD CONSTRAINT remessa_itens_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.itens(id);


--
-- Name: remessa_itens remessa_itens_remessa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessa_itens
    ADD CONSTRAINT remessa_itens_remessa_id_fkey FOREIGN KEY (remessa_id) REFERENCES public.remessas(id);


--
-- Name: remessa_itens remessa_itens_sala_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessa_itens
    ADD CONSTRAINT remessa_itens_sala_id_fkey FOREIGN KEY (sala_id) REFERENCES public.salas(id);


--
-- Name: remessas remessas_cadastrada_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_cadastrada_por_fkey FOREIGN KEY (cadastrada_por) REFERENCES public.usuarios(id);


--
-- Name: remessas remessas_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: remessas remessas_nota_anexada_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_nota_anexada_por_fkey FOREIGN KEY (nota_anexada_por) REFERENCES public.usuarios(id);


--
-- Name: remessas remessas_origem_sme_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_origem_sme_id_fkey FOREIGN KEY (origem_sme_id) REFERENCES public.escolas(id);


--
-- Name: remessas remessas_recebida_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_recebida_por_fkey FOREIGN KEY (recebida_por) REFERENCES public.usuarios(id);


--
-- Name: remessas remessas_validada_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remessas
    ADD CONSTRAINT remessas_validada_por_fkey FOREIGN KEY (validada_por) REFERENCES public.usuarios(id);


--
-- Name: salas salas_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salas
    ADD CONSTRAINT salas_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: usuarios usuarios_escola_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_escola_id_fkey FOREIGN KEY (escola_id) REFERENCES public.escolas(id);


--
-- Name: usuarios usuarios_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id);


--
-- Name: bucket_lifecycle_states bucket_lifecycle_states_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.bucket_lifecycle_states
    ADD CONSTRAINT bucket_lifecycle_states_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: agendamentos agend_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY agend_ler ON public.agendamentos FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text]))));


--
-- Name: agenda_links; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.agenda_links ENABLE ROW LEVEL SECURITY;

--
-- Name: agenda_tentativas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.agenda_tentativas ENABLE ROW LEVEL SECURITY;

--
-- Name: agendamentos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.agendamentos ENABLE ROW LEVEL SECURITY;

--
-- Name: avisos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.avisos ENABLE ROW LEVEL SECURITY;

--
-- Name: avisos avisos_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY avisos_ler ON public.avisos FOR SELECT TO authenticated USING (cgd.aviso_visivel(destino, escola_id, tipo, item_id, remessa_id));


--
-- Name: avisos avisos_marcar_lido; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY avisos_marcar_lido ON public.avisos FOR UPDATE TO authenticated USING (cgd.aviso_visivel(destino, escola_id, tipo, item_id, remessa_id)) WITH CHECK (cgd.aviso_visivel(destino, escola_id, tipo, item_id, remessa_id));


--
-- Name: funcionario_contatos contatos_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY contatos_ler ON public.funcionario_contatos FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text]))));


--
-- Name: copias_dados; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.copias_dados ENABLE ROW LEVEL SECURITY;

--
-- Name: copias_dados copias_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY copias_inserir ON public.copias_dados FOR INSERT TO authenticated WITH CHECK (((feita_por = ( SELECT auth.uid() AS uid)) AND (origem = 'download'::text) AND (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) AND (escola_id IS NULL)) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))))));


--
-- Name: copias_dados copias_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY copias_ler ON public.copias_dados FOR SELECT TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: emprestimos emp_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY emp_ler ON public.emprestimos FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_biblioteca'::text, 'bibliotecario'::text]))));


--
-- Name: emprestimos_externos empext_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY empext_ler ON public.emprestimos_externos FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text]))));


--
-- Name: emprestimos_externos_devolucoes empextdev_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY empextdev_ler ON public.emprestimos_externos_devolucoes FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text]))));


--
-- Name: emprestimos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.emprestimos ENABLE ROW LEVEL SECURITY;

--
-- Name: emprestimos_externos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.emprestimos_externos ENABLE ROW LEVEL SECURITY;

--
-- Name: emprestimos_externos_devolucoes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.emprestimos_externos_devolucoes ENABLE ROW LEVEL SECURITY;

--
-- Name: equipamentos equip_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY equip_editar ON public.equipamentos FOR UPDATE TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))) WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: equipamentos equip_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY equip_inserir ON public.equipamentos FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: equipamentos equip_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY equip_ler ON public.equipamentos FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text]))));


--
-- Name: equipamentos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.equipamentos ENABLE ROW LEVEL SECURITY;

--
-- Name: escolas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.escolas ENABLE ROW LEVEL SECURITY;

--
-- Name: escolas escolas_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY escolas_editar ON public.escolas FOR UPDATE TO authenticated USING ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text)) WITH CHECK ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text));


--
-- Name: escolas escolas_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY escolas_inserir ON public.escolas FOR INSERT TO authenticated WITH CHECK ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text));


--
-- Name: escolas escolas_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY escolas_ler ON public.escolas FOR SELECT TO authenticated USING ((( SELECT cgd.meu_perfil() AS meu_perfil) IS NOT NULL));


--
-- Name: funcionarios func_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY func_editar ON public.funcionarios FOR UPDATE TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))))) WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: funcionarios func_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY func_inserir ON public.funcionarios FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: funcionarios func_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY func_ler ON public.funcionarios FOR SELECT TO authenticated USING (cgd.escola_visivel(escola_id));


--
-- Name: funcionarios func_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY func_ler_recep ON public.funcionarios FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: funcionarios func_ler_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY func_ler_sme ON public.funcionarios FOR SELECT TO authenticated USING (cgd.sme_visivel(escola_id));


--
-- Name: funcionario_contatos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.funcionario_contatos ENABLE ROW LEVEL SECURITY;

--
-- Name: funcionarios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.funcionarios ENABLE ROW LEVEL SECURITY;

--
-- Name: inventarios inv_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY inv_ler ON public.inventarios FOR SELECT TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: inventarios inv_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY inv_ler_recep ON public.inventarios FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: inventarios inv_ler_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY inv_ler_sme ON public.inventarios FOR SELECT TO authenticated USING (cgd.sme_visivel(escola_id));


--
-- Name: inventario_itens; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.inventario_itens ENABLE ROW LEVEL SECURITY;

--
-- Name: inventarios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.inventarios ENABLE ROW LEVEL SECURITY;

--
-- Name: inventario_itens invi_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY invi_editar ON public.inventario_itens FOR UPDATE TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (EXISTS ( SELECT 1
   FROM public.inventarios i
  WHERE ((i.id = inventario_itens.inventario_id) AND (i.situacao = 'em_andamento'::text) AND (i.escola_id = ( SELECT cgd.minha_escola() AS minha_escola))))))) WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (EXISTS ( SELECT 1
   FROM public.inventarios i
  WHERE ((i.id = inventario_itens.inventario_id) AND (i.situacao = 'em_andamento'::text) AND (i.escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))))));


--
-- Name: inventario_itens invi_editar_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY invi_editar_sme ON public.inventario_itens FOR UPDATE TO authenticated USING (cgd.inventario_sme_editavel(inventario_id)) WITH CHECK (cgd.inventario_sme_editavel(inventario_id));


--
-- Name: inventario_itens invi_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY invi_inserir ON public.inventario_itens FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (EXISTS ( SELECT 1
   FROM public.inventarios i
  WHERE ((i.id = inventario_itens.inventario_id) AND (i.situacao = 'em_andamento'::text) AND (i.escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))))));


--
-- Name: inventario_itens invi_inserir_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY invi_inserir_sme ON public.inventario_itens FOR INSERT TO authenticated WITH CHECK (cgd.inventario_sme_editavel(inventario_id));


--
-- Name: inventario_itens invi_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY invi_ler ON public.inventario_itens FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.inventarios i
  WHERE (i.id = inventario_itens.inventario_id))));


--
-- Name: itens; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.itens ENABLE ROW LEVEL SECURITY;

--
-- Name: itens itens_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY itens_editar ON public.itens FOR UPDATE TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'nutricionista'::text) AND (categoria = ANY (ARRAY['alimentacao'::text, 'limpeza'::text]))))) WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'nutricionista'::text) AND (categoria = ANY (ARRAY['alimentacao'::text, 'limpeza'::text])))));


--
-- Name: itens itens_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY itens_inserir ON public.itens FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'nutricionista'::text) AND (categoria = ANY (ARRAY['alimentacao'::text, 'limpeza'::text])))));


--
-- Name: itens itens_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY itens_ler ON public.itens FOR SELECT TO authenticated USING ((( SELECT cgd.meu_perfil() AS meu_perfil) IS NOT NULL));


--
-- Name: limites_estoque lim_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY lim_editar ON public.limites_estoque FOR UPDATE TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))))) WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: limites_estoque lim_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY lim_inserir ON public.limites_estoque FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: limites_estoque lim_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY lim_ler ON public.limites_estoque FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND cgd.item_acessivel(item_id)));


--
-- Name: limites_estoque lim_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY lim_ler_recep ON public.limites_estoque FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: limites_estoque; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.limites_estoque ENABLE ROW LEVEL SECURITY;

--
-- Name: livros; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.livros ENABLE ROW LEVEL SECURITY;

--
-- Name: livros livros_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY livros_editar ON public.livros FOR UPDATE TO authenticated USING ((( SELECT cgd.perfil_biblioteca() AS perfil_biblioteca) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))) WITH CHECK ((( SELECT cgd.perfil_biblioteca() AS perfil_biblioteca) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: livros livros_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY livros_inserir ON public.livros FOR INSERT TO authenticated WITH CHECK ((( SELECT cgd.perfil_biblioteca() AS perfil_biblioteca) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: livros livros_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY livros_ler ON public.livros FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_biblioteca'::text, 'bibliotecario'::text]))));


--
-- Name: movimentacoes mov_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mov_inserir ON public.movimentacoes FOR INSERT TO authenticated WITH CHECK ((cgd.escola_visivel(escola_id) AND cgd.item_acessivel(item_id) AND (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (tipo = ANY (ARRAY['retirada'::text, 'devolucao'::text, 'perda'::text, 'avaria'::text, 'vencimento'::text]))) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'auxiliar_secretaria'::text) AND (tipo = ANY (ARRAY['retirada'::text, 'devolucao'::text]))) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'merendeira'::text) AND (tipo = 'retirada'::text)))));


--
-- Name: movimentacoes mov_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mov_ler ON public.movimentacoes FOR SELECT TO authenticated USING ((cgd.escola_visivel(escola_id) AND cgd.item_acessivel(item_id)));


--
-- Name: movimentacoes mov_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mov_ler_recep ON public.movimentacoes FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: movimentacoes mov_ler_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mov_ler_sme ON public.movimentacoes FOR SELECT TO authenticated USING (cgd.sme_visivel(escola_id));


--
-- Name: movimentacoes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.movimentacoes ENABLE ROW LEVEL SECURITY;

--
-- Name: preferencias; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.preferencias ENABLE ROW LEVEL SECURITY;

--
-- Name: preferencias preferencias_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY preferencias_ler ON public.preferencias FOR SELECT TO authenticated USING ((usuario_id = ( SELECT auth.uid() AS uid)));


--
-- Name: registro_alteracoes reg_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY reg_ler ON public.registro_alteracoes FOR SELECT TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: registro_alteracoes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.registro_alteracoes ENABLE ROW LEVEL SECURITY;

--
-- Name: remessas rem_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY rem_editar ON public.remessas FOR UPDATE TO authenticated USING (((origem = 'remessa'::text) AND (situacao = 'pendente'::text) AND ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'nutricionista'::text) AND (cadastrada_por = ( SELECT auth.uid() AS uid)))))) WITH CHECK (((origem = 'remessa'::text) AND (situacao = ANY (ARRAY['pendente'::text, 'cancelada'::text])) AND ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'nutricionista'::text) AND (cadastrada_por = ( SELECT auth.uid() AS uid))))));


--
-- Name: remessas rem_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY rem_inserir ON public.remessas FOR INSERT TO authenticated WITH CHECK ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'nutricionista'::text])));


--
-- Name: remessas rem_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY rem_ler ON public.remessas FOR SELECT TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = 'nutricionista'::text) AND ((cadastrada_por = ( SELECT auth.uid() AS uid)) OR cgd.remessa_tem_cat_nutri(id))) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: remessas rem_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY rem_ler_recep ON public.remessas FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: remessas rem_ler_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY rem_ler_sme ON public.remessas FOR SELECT TO authenticated USING ((cgd.sme_visivel(escola_id) OR cgd.sme_visivel(origem_sme_id)));


--
-- Name: remessa_itens; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.remessa_itens ENABLE ROW LEVEL SECURITY;

--
-- Name: remessas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.remessas ENABLE ROW LEVEL SECURITY;

--
-- Name: remessa_itens remi_apagar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY remi_apagar ON public.remessa_itens FOR DELETE TO authenticated USING ((cgd.remessa_editavel(remessa_id) AND cgd.item_acessivel(item_id)));


--
-- Name: remessa_itens remi_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY remi_editar ON public.remessa_itens FOR UPDATE TO authenticated USING ((cgd.remessa_editavel(remessa_id) AND cgd.item_acessivel(item_id))) WITH CHECK ((cgd.remessa_editavel(remessa_id) AND cgd.item_acessivel(item_id)));


--
-- Name: remessa_itens remi_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY remi_inserir ON public.remessa_itens FOR INSERT TO authenticated WITH CHECK ((cgd.remessa_editavel(remessa_id) AND cgd.item_acessivel(item_id)));


--
-- Name: remessa_itens remi_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY remi_ler ON public.remessa_itens FOR SELECT TO authenticated USING ((cgd.remessa_visivel(remessa_id) AND cgd.item_acessivel(item_id)));


--
-- Name: remessa_itens remi_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY remi_ler_recep ON public.remessa_itens FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: remessa_itens remi_ler_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY remi_ler_sme ON public.remessa_itens FOR SELECT TO authenticated USING (cgd.remessa_sme_visivel(remessa_id));


--
-- Name: salas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.salas ENABLE ROW LEVEL SECURITY;

--
-- Name: salas salas_editar; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY salas_editar ON public.salas FOR UPDATE TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola))))) WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: salas salas_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY salas_inserir ON public.salas FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


--
-- Name: salas salas_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY salas_ler ON public.salas FOR SELECT TO authenticated USING (cgd.escola_visivel(escola_id));


--
-- Name: salas salas_ler_recep; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY salas_ler_recep ON public.salas FOR SELECT TO authenticated USING (cgd.recep_le());


--
-- Name: salas salas_ler_sme; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY salas_ler_sme ON public.salas FOR SELECT TO authenticated USING (cgd.sme_visivel(escola_id));


--
-- Name: usuarios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.usuarios ENABLE ROW LEVEL SECURITY;

--
-- Name: usuarios usuarios_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY usuarios_ler ON public.usuarios FOR SELECT TO authenticated USING (((id = ( SELECT auth.uid() AS uid)) OR (( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text)));


--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: -
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: bucket_lifecycle_states; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.bucket_lifecycle_states ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: objects capas_apagar; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY capas_apagar ON storage.objects FOR DELETE TO authenticated USING (((bucket_id = 'capas-livros'::text) AND ( SELECT cgd.perfil_biblioteca() AS perfil_biblioteca) AND (cgd.uuid_ou_null((storage.foldername(name))[1]) = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: objects capas_enviar; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY capas_enviar ON storage.objects FOR INSERT TO authenticated WITH CHECK (((bucket_id = 'capas-livros'::text) AND ( SELECT cgd.perfil_biblioteca() AS perfil_biblioteca) AND (cgd.uuid_ou_null((storage.foldername(name))[1]) = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: objects capas_ler; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY capas_ler ON storage.objects FOR SELECT TO authenticated USING (((bucket_id = 'capas-livros'::text) AND cgd.escola_visivel(cgd.uuid_ou_null((storage.foldername(name))[1])) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_biblioteca'::text, 'bibliotecario'::text]))));


--
-- Name: objects fotosemp_enviar; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY fotosemp_enviar ON storage.objects FOR INSERT TO authenticated WITH CHECK (((bucket_id = 'fotos-emprestimos'::text) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text])) AND (cgd.uuid_ou_null((storage.foldername(name))[1]) = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: objects fotosemp_ler; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY fotosemp_ler ON storage.objects FOR SELECT TO authenticated USING (((bucket_id = 'fotos-emprestimos'::text) AND cgd.escola_visivel(cgd.uuid_ou_null((storage.foldername(name))[1])) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text]))));


--
-- Name: lifecycle_abandoned_artifacts; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.lifecycle_abandoned_artifacts ENABLE ROW LEVEL SECURITY;

--
-- Name: objects logos_enviar; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY logos_enviar ON storage.objects FOR INSERT TO authenticated WITH CHECK (((bucket_id = 'logos-escolas'::text) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text)));


--
-- Name: objects logos_ler; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY logos_ler ON storage.objects FOR SELECT TO authenticated USING (((bucket_id = 'logos-escolas'::text) AND (( SELECT cgd.meu_perfil() AS meu_perfil) IS NOT NULL)));


--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects notas_enviar; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY notas_enviar ON storage.objects FOR INSERT TO authenticated WITH CHECK (((bucket_id = 'notas-fiscais'::text) AND cgd.pode_anexar_nota(cgd.uuid_ou_null((storage.foldername(name))[1]))));


--
-- Name: objects notas_insert; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY notas_insert ON storage.objects FOR INSERT TO authenticated WITH CHECK (((bucket_id = 'notas-fiscais'::text) AND private.pode_anexar_nota((storage.foldername(name))[1])));


--
-- Name: objects notas_ler; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY notas_ler ON storage.objects FOR SELECT TO authenticated USING (((bucket_id = 'notas-fiscais'::text) AND cgd.remessa_visivel(cgd.uuid_ou_null((storage.foldername(name))[1]))));


--
-- Name: objects notas_update; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY notas_update ON storage.objects FOR UPDATE TO authenticated USING (((bucket_id = 'notas-fiscais'::text) AND private.pode_anexar_nota((storage.foldername(name))[1]))) WITH CHECK (((bucket_id = 'notas-fiscais'::text) AND private.pode_anexar_nota((storage.foldername(name))[1])));


--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: -
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


--
-- PostgreSQL database dump complete
--

\unrestrict gqB5GfZA2shtbssdO1Df86UHFIpTWeYe7rtik6TcHBq3RXfW7g8BWBeYSQPld25

