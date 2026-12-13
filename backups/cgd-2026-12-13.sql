--
-- PostgreSQL database dump
--

\restrict WxknibxhWutaUfz5CYaGZ5AVYJ6bae31McbeZljvn1UZ4AbdKvs3S6gWRTo1aBI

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
    SET search_path TO ''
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
    SET search_path TO ''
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
    SET search_path TO ''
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
    SET search_path TO ''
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
    SET search_path TO ''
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
    SET search_path TO ''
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
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    SELECT string_to_array(name, '/') INTO _parts;
    RETURN _parts[array_length(_parts, 1)];
END
$$;


--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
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
-- Name: escolas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.escolas (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    nome text NOT NULL,
    localidade text NOT NULL,
    ativa boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    logo_path text,
    CONSTRAINT escolas_localidade_check CHECK ((localidade = ANY (ARRAY['Curral de Dentro'::text, 'Maristela'::text, 'Zona rural'::text]))),
    CONSTRAINT escolas_nome_check CHECK ((length(btrim(nome)) > 0))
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
    CONSTRAINT movimentacoes_quantidade_check CHECK ((quantidade > (0)::numeric)),
    CONSTRAINT movimentacoes_sinal_check CHECK ((sinal = ANY (ARRAY[1, '-1'::integer]))),
    CONSTRAINT movimentacoes_tipo_check CHECK ((tipo = ANY (ARRAY['entrada'::text, 'retirada'::text, 'devolucao'::text, 'perda'::text, 'avaria'::text, 'vencimento'::text, 'ajuste_inventario'::text, 'estorno'::text])))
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
    CONSTRAINT remessas_check CHECK (((recurso <> 'outro'::text) OR (length(btrim(COALESCE(recurso_outro, ''::text))) > 0))),
    CONSTRAINT remessas_check1 CHECK (((situacao <> 'cancelada'::text) OR (length(btrim(COALESCE(cancelada_motivo, ''::text))) > 0))),
    CONSTRAINT remessas_entregue_por_check CHECK ((length(btrim(entregue_por)) > 0)),
    CONSTRAINT remessas_local_compra_check CHECK ((length(btrim(local_compra)) > 0)),
    CONSTRAINT remessas_origem_check CHECK ((origem = ANY (ARRAY['remessa'::text, 'sem_remessa'::text]))),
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
    CONSTRAINT salas_nome_check CHECK ((length(btrim(nome)) > 0))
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
    CONSTRAINT usuarios_check CHECK ((((perfil = ANY (ARRAY['secretaria'::text, 'nutricionista'::text])) AND (escola_id IS NULL)) OR ((perfil <> ALL (ARRAY['secretaria'::text, 'nutricionista'::text])) AND (escola_id IS NOT NULL)))),
    CONSTRAINT usuarios_nome_check CHECK ((length(btrim(nome)) > 0)),
    CONSTRAINT usuarios_numero_check CHECK ((numero ~ '^[0-9]{4,15}$'::text)),
    CONSTRAINT usuarios_perfil_check CHECK ((perfil = ANY (ARRAY['secretaria'::text, 'nutricionista'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_secretaria'::text, 'merendeira'::text, 'auxiliar_biblioteca'::text, 'bibliotecario'::text])))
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
f6b2cb67-cb60-41fe-b87a-fb74dc731894	f6b2cb67-cb60-41fe-b87a-fb74dc731894	{"sub": "f6b2cb67-cb60-41fe-b87a-fb74dc731894", "email": "99990001@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	45661359-2ff6-49ed-bbbb-da5241640076
55ed247b-025c-4391-9fe8-de0d98a90397	55ed247b-025c-4391-9fe8-de0d98a90397	{"sub": "55ed247b-025c-4391-9fe8-de0d98a90397", "email": "99990002@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	8ff0c78b-e986-42a0-9f04-6553998e6735
41151c7c-c2ee-4fb6-8708-f9302ec2add5	41151c7c-c2ee-4fb6-8708-f9302ec2add5	{"sub": "41151c7c-c2ee-4fb6-8708-f9302ec2add5", "email": "99990003@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	a38cbf1a-7298-4801-a99c-3efd53880e48
ca2555fb-a34a-42cb-b4d4-9c73b0faf70a	ca2555fb-a34a-42cb-b4d4-9c73b0faf70a	{"sub": "ca2555fb-a34a-42cb-b4d4-9c73b0faf70a", "email": "99990004@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	961bf26a-d6d9-4711-aa84-ebdbab6faee8
da914117-2af9-4dc7-8ee2-1cd9602bacdc	da914117-2af9-4dc7-8ee2-1cd9602bacdc	{"sub": "da914117-2af9-4dc7-8ee2-1cd9602bacdc", "email": "99990005@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	7498043b-e29f-4ee4-ba82-47e0fc52945e
7e6ac24a-a8bc-4add-beb0-d89b2c755346	7e6ac24a-a8bc-4add-beb0-d89b2c755346	{"sub": "7e6ac24a-a8bc-4add-beb0-d89b2c755346", "email": "99990006@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	94fa4566-726d-4ad0-8384-32d1c23e7a31
aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	{"sub": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "email": "99990007@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	9877ac4f-2821-4814-8eb6-2bdff7d9f4f9
11368d91-5a8b-448e-8e02-2a098836d5e2	11368d91-5a8b-448e-8e02-2a098836d5e2	{"sub": "11368d91-5a8b-448e-8e02-2a098836d5e2", "email": "99990008@cgd.local", "email_verified": true}	email	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	6320ec3f-1c80-44db-b137-6b1ec0fd5133
c5c84ee8-46b5-42a1-8d3c-be146c2873f8	c5c84ee8-46b5-42a1-8d3c-be146c2873f8	{"sub": "c5c84ee8-46b5-42a1-8d3c-be146c2873f8", "email": "12345678@cgd.local", "email_verified": false, "phone_verified": false}	email	2026-12-13 11:41:59.296535+00	2026-12-13 11:41:59.296607+00	2026-12-13 11:41:59.296607+00	d3b8fc89-08e3-4c27-8c77-dfc17258eb4c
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
de899198-9c1b-45f3-877f-4b0d9b3e7dd4	2026-12-13 11:43:06.620835+00	2026-12-13 11:43:06.620835+00	password	75e9c1dc-b9a0-4657-ad28-8f4e2a70f62b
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
00000000-0000-0000-0000-000000000000	27	jv525zjtd745	ebceeaa5-7690-41b2-822f-30e3765442af	f	2026-12-13 11:43:06.617232+00	2026-12-13 11:43:06.617232+00	\N	de899198-9c1b-45f3-877f-4b0d9b3e7dd4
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
de899198-9c1b-45f3-877f-4b0d9b3e7dd4	ebceeaa5-7690-41b2-822f-30e3765442af	2026-12-13 11:43:06.613043+00	2026-12-13 11:43:06.613043+00	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0	191.37.20.196	\N	\N	\N	\N	\N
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
00000000-0000-0000-0000-000000000000	f6b2cb67-cb60-41fe-b87a-fb74dc731894	authenticated	authenticated	99990001@cgd.local	$2a$06$sxhTZ6X2Mt0EG34fXuJzt.pGx/EKXx7u3ncYPSoHWiiDAjfdDKjdO	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	55ed247b-025c-4391-9fe8-de0d98a90397	authenticated	authenticated	99990002@cgd.local	$2a$06$EI0B7JRgygLn.gShptqQiuaRU/AZfRO9isKTHlSMze4d9K2H8JYmi	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	41151c7c-c2ee-4fb6-8708-f9302ec2add5	authenticated	authenticated	99990003@cgd.local	$2a$06$DRASCHFeEG2A1cwSFONQLu.kSaQCnABcYMs/03SDQFHrmYRsBa8j2	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	ca2555fb-a34a-42cb-b4d4-9c73b0faf70a	authenticated	authenticated	99990004@cgd.local	$2a$06$qYfTBLc9QVT4e0rz/bLqEuP0RBqFvu2SOTnaGAOFmiX5iMWhw/FlS	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	da914117-2af9-4dc7-8ee2-1cd9602bacdc	authenticated	authenticated	99990005@cgd.local	$2a$06$asanqvVMHQ/8CKJLYG40XOpjIZkACSwfHeHYE.ooQofuHZlZZZDna	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	7e6ac24a-a8bc-4add-beb0-d89b2c755346	authenticated	authenticated	99990006@cgd.local	$2a$06$FvddkRG.D2yRYDscXyi8w.o1uAd2o/VF0fLo0LkjX7f23GvwJ.mAW	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	11368d91-5a8b-448e-8e02-2a098836d5e2	authenticated	authenticated	99990008@cgd.local	$2a$06$qAVwf/poRTHvnVmlZ8VSNeFdrZLVNLsvnq3BS7OuNvx3MuIfoiwTW	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 04:18:14.980848+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	d726bb47-d58c-4720-b2a3-44fd5e8d156a	authenticated	authenticated	38999259308@cgd.local	$2a$10$PsjpcqXL3KCIhBdzkFXcoeeK0zZtg/owxCEx.A0cRQiY7b/pld75a	2026-12-11 00:36:36.720267+00	\N		\N		\N			\N	2026-12-13 04:27:10.022084+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-11 00:36:36.697904+00	2026-12-13 04:27:10.077087+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	c5c84ee8-46b5-42a1-8d3c-be146c2873f8	authenticated	authenticated	12345678@cgd.local	$2a$10$2Rzzs94Rn09nEg7YanSMz.yVYG53b2BvZvW8CoTX2n/cAg2.EYfSa	2026-12-13 11:41:59.30619+00	\N		\N		\N			\N	2026-12-13 11:42:17.705429+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-13 11:41:59.279771+00	2026-12-13 11:42:17.73954+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	ebceeaa5-7690-41b2-822f-30e3765442af	authenticated	authenticated	38998844592@cgd.local	$2a$10$XZGuJbXd7gcbkcI8uYPTaeX2IgW87f89y24sHrhH0o47LnF6/2w02	2026-12-11 00:09:27.743306+00	\N		\N		\N			\N	2026-12-13 11:43:06.612254+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-11 00:09:27.722924+00	2026-12-13 11:43:06.620325+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	authenticated	authenticated	99990007@cgd.local	$2a$06$TIxL6aqotQGmh9AUKH9LDOYhLd5oNSM/NAyTCneefHZxC.S2UUdXa	2026-12-13 04:18:14.980848+00	\N		\N		\N			\N	2026-12-13 11:13:48.611127+00	{"provider": "email", "providers": ["email"]}	{}	\N	2026-12-13 04:18:14.980848+00	2026-12-13 11:13:48.645608+00	\N	\N			\N		0	\N		\N	f	\N	f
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
1	313	1140319	postgres	postgres	select public.gerar_avisos_remessa_pendente()	succeeded	1 row	2026-12-13 20:00:00.215491+00	2026-12-13 20:00:00.261115+00
\.


--
-- Data for Name: avisos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.avisos (id, escola_id, destino, tipo, item_id, remessa_id, mensagem, criado_em, lido, lido_por, lido_em) FROM stdin;
6a62c9d1-3edb-4bf8-8835-8480aaf7d907	81752222-1619-4d1a-913c-d437948a6a7c	escola	estoque_baixo	1be52709-7e90-4121-8651-f75b19778bdf	\N	Estoque baixo: [TESTE] Feijão carioca 1 kg (restam 11 pacote).	2026-12-13 04:18:14.980848+00	f	\N	\N
758a53d8-3fee-4926-bb4a-0366a7a24b1d	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	estoque_baixo	1be52709-7e90-4121-8651-f75b19778bdf	\N	Estoque baixo: [TESTE] Feijão carioca 1 kg (restam 11 pacote).	2026-12-13 04:18:14.980848+00	f	\N	\N
1a6fd4f5-8c2a-4ecd-a4c5-1528a38e84b2	81752222-1619-4d1a-913c-d437948a6a7c	escola	estoque_baixo	f09a428f-85b6-4be6-982e-20ad2e1a1f72	\N	Estoque baixo: [TESTE] Detergente 500 ml (restam 7 frasco).	2026-12-13 04:18:14.980848+00	f	\N	\N
33ac0c78-4f27-4f13-bcb0-26fb0e696b0e	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	estoque_baixo	f09a428f-85b6-4be6-982e-20ad2e1a1f72	\N	Estoque baixo: [TESTE] Detergente 500 ml (restam 7 frasco).	2026-12-13 04:18:14.980848+00	f	\N	\N
5dd5b25e-d6f1-43df-91c9-245cb1a07716	81752222-1619-4d1a-913c-d437948a6a7c	escola	estoque_baixo	bbe100de-5790-4844-9055-fb31eec5eec0	\N	Estoque baixo: [TESTE] Alface (restam 6 maço).	2026-12-13 04:18:14.980848+00	f	\N	\N
dc5e3884-c6b5-4ce9-aab7-973ee0c8f36d	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	estoque_baixo	bbe100de-5790-4844-9055-fb31eec5eec0	\N	Estoque baixo: [TESTE] Alface (restam 6 maço).	2026-12-13 04:18:14.980848+00	f	\N	\N
3323e682-6cb1-4564-a23d-842b72d61bbe	81752222-1619-4d1a-913c-d437948a6a7c	escola	remessa_pendente	\N	58f741ae-b102-408b-bb22-468aa215717f	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 04:18:14.980848+00	f	\N	\N
47421bc8-ed2c-4bf8-9482-9dfa3ce7284b	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	remessa_pendente	\N	58f741ae-b102-408b-bb22-468aa215717f	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 04:18:14.980848+00	f	\N	\N
0c8a31af-537e-4bf6-8f18-b5fe1d38f2dc	81752222-1619-4d1a-913c-d437948a6a7c	escola	remessa_pendente	\N	3249f36b-e301-435f-a7a6-4a3c58b013c2	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 04:18:14.980848+00	f	\N	\N
37b036e1-1ec1-49b8-91d1-d61ab3c80c0c	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	remessa_pendente	\N	3249f36b-e301-435f-a7a6-4a3c58b013c2	Remessa pendente de recebimento: confira os itens que chegaram.	2026-12-13 04:18:14.980848+00	f	\N	\N
ba6b3728-6622-423b-ac1c-1cf2bbbe5ec7	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	diferenca_recebimento	\N	982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	Remessa recebida com diferença na quantidade.	2026-12-13 04:18:14.980848+00	f	\N	\N
ad79cece-11fe-4802-b71f-15cd00f4212f	81752222-1619-4d1a-913c-d437948a6a7c	secretaria	entrada_sem_remessa	\N	2e9d3e81-c161-49d4-a84c-f22350127936	Entrada sem remessa lançada (doação). Aguarda validação.	2026-12-13 04:18:14.980848+00	f	\N	\N
\.


--
-- Data for Name: copias_dados; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.copias_dados (id, feita_por, escola_id, origem, feita_em) FROM stdin;
bb3d4167-343d-4114-9096-10e2b8b690d1	f6b2cb67-cb60-41fe-b87a-fb74dc731894	\N	download	2026-12-04 04:18:14.980848+00
\.


--
-- Data for Name: emprestimos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.emprestimos (id, livro_id, escola_id, leitor_nome, leitor_tipo, ano, professora, turno, retirado_em, prevista_em, devolvido_em, registrado_por, devolvido_por, criado_em) FROM stdin;
2686de91-7ac8-484f-8976-b2239674aea8	016ef98e-f9d9-45c8-acba-0038c2168a93	81752222-1619-4d1a-913c-d437948a6a7c	Pedro Henrique Lima	aluno	4º ano	Cláudia Cristina de Sousa Melo	Tarde	2026-12-11	2026-12-18	\N	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	\N	2026-12-13 04:18:14.980848+00
09206166-ef4e-4554-975b-9116f1bd05ee	080030ac-eb59-45c6-88ff-e25cecfcec00	81752222-1619-4d1a-913c-d437948a6a7c	Mariana Souza Lima	aluno	5º ano	Cláudia Cristina de Sousa Melo	Manhã	2026-12-12	2026-12-19	\N	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	\N	2026-12-13 04:18:14.980848+00
dda9c845-3095-421f-846a-5a4e37e781c9	016ef98e-f9d9-45c8-acba-0038c2168a93	81752222-1619-4d1a-913c-d437948a6a7c	João Pedro Alves	aluno	3º ano	Amanda Ferreira Santos	Manhã	2026-12-07	2026-12-14	\N	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	\N	2026-12-13 04:18:14.980848+00
39524256-fbcb-42e5-9468-e088f206d8fc	c467c8bc-6a78-4c9b-9042-9b83de2118de	81752222-1619-4d1a-913c-d437948a6a7c	Maria Eduarda Costa	aluno	Educação infantil	Agatha Christie Simirames de Souza	Tarde	2026-12-02	2026-12-09	\N	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	\N	2026-12-13 04:18:14.980848+00
6f84111f-38cf-4ce7-aa9b-a5bb55ecfd77	8868f247-4b5d-48f4-9d43-9bfcdd731404	81752222-1619-4d1a-913c-d437948a6a7c	Maria Clara Dias	aluno	4º ano	Amanda Ferreira Santos	Tarde	2026-11-18	2026-11-25	2026-11-24	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	2026-12-13 04:18:14.980848+00
3ca93780-5bf0-4193-b9f7-e5c86760fa44	58bbba11-1ab3-47f8-8657-806ac3448c0b	81752222-1619-4d1a-913c-d437948a6a7c	Carlos Henrique (exemplo)	professor	\N	\N	Manhã	2026-11-23	2026-11-30	2026-11-28	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	2026-12-13 04:18:14.980848+00
4dbe17e1-8dd5-48ca-a1e2-37c71717977f	8699016f-e9fb-4f73-b56a-da207a6cc00a	1bf17846-4c05-4e16-b89c-13c00f4040c1	LUIS HENRIQUE	aluno	5º ano	Mirian	Integral	2026-12-13	2026-12-20	\N	d726bb47-d58c-4720-b2a3-44fd5e8d156a	\N	2026-12-13 04:43:07.545884+00
\.


--
-- Data for Name: escolas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.escolas (id, nome, localidade, ativa, criado_em, logo_path) FROM stdin;
1bf17846-4c05-4e16-b89c-13c00f4040c1	Escola Municipal Epaminondas Alves da Rocha	Curral de Dentro	t	2026-12-11 00:32:03.512754+00	\N
81752222-1619-4d1a-913c-d437948a6a7c	[TESTE] Escola de Teste	Curral de Dentro	t	2026-12-13 04:18:14.980848+00	\N
21bf6222-635d-4b6d-9fdf-0d196af12976	Pequeno príncipe	Curral de Dentro	t	2026-12-13 11:20:56.855569+00	\N
\.


--
-- Data for Name: funcionarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.funcionarios (id, escola_id, nome, funcao, ativo, criado_em) FROM stdin;
34fdefee-6731-4774-9611-b09c4ecef25f	81752222-1619-4d1a-913c-d437948a6a7c	Adriana Gonçalves da Silva	Auxiliar de Secretaria	f	2026-12-13 04:18:14.980848+00
a6ae0278-41a7-43a6-bcd9-315e31e119c8	81752222-1619-4d1a-913c-d437948a6a7c	Agatha Christie Simirames de Souza	Professora	t	2026-12-13 04:18:14.980848+00
e1df6ff9-998f-4469-8660-5c10cf0dfae5	81752222-1619-4d1a-913c-d437948a6a7c	Aline Ferreira dos Santos	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
1928c0bb-ba4b-4c07-bdc2-3c358bde2caa	81752222-1619-4d1a-913c-d437948a6a7c	Amanda Ferreira Santos	Professora	t	2026-12-13 04:18:14.980848+00
47b5a424-a0c1-4e58-ab44-fbd5357e026b	81752222-1619-4d1a-913c-d437948a6a7c	Ana Claudia dos Santos Ribeiro	Supervisora	t	2026-12-13 04:18:14.980848+00
a7e7a21b-0d28-4845-8409-d769b5867269	81752222-1619-4d1a-913c-d437948a6a7c	Anizeth Pereira Lucas	Professora	t	2026-12-13 04:18:14.980848+00
08c2f109-6cc0-4990-94c2-8929e5539ad9	81752222-1619-4d1a-913c-d437948a6a7c	Cláudia Cristina de Sousa Melo	Professora	t	2026-12-13 04:18:14.980848+00
bfff5934-1d40-4126-bef5-c941a687beb1	81752222-1619-4d1a-913c-d437948a6a7c	Cledmar Machado Teixeira	Supervisora	t	2026-12-13 04:18:14.980848+00
35169e6d-a754-439d-b5a8-0aed66fa0737	81752222-1619-4d1a-913c-d437948a6a7c	Daianny Alves Silva	Professora	t	2026-12-13 04:18:14.980848+00
3d6d19ce-e5c9-4194-9b8a-8c98b22c0fda	81752222-1619-4d1a-913c-d437948a6a7c	Danyela Batista de Almeida Silva	Supervisora	t	2026-12-13 04:18:14.980848+00
7fdda0f0-1fbf-4f0a-885f-1cc5c0a0f56c	81752222-1619-4d1a-913c-d437948a6a7c	Dayany Xavier Silva	Professora	t	2026-12-13 04:18:14.980848+00
8f6eb7cb-3008-4bb3-af07-9aed944d68e9	81752222-1619-4d1a-913c-d437948a6a7c	Deborah Gomes Teixeira Rocha	Professora	t	2026-12-13 04:18:14.980848+00
3a4f3a7c-4605-43e8-bc6f-1fa31b9b37d1	81752222-1619-4d1a-913c-d437948a6a7c	Deborah Ilza da Rocha	Professora	t	2026-12-13 04:18:14.980848+00
494a6677-0288-468c-82de-eead8c1fd9b3	81752222-1619-4d1a-913c-d437948a6a7c	Dulcynéia Alves de Oliveira	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
cbc34cfc-1411-418d-ae52-eb19a37f93da	81752222-1619-4d1a-913c-d437948a6a7c	Edilane Gomes Martins	Professora	t	2026-12-13 04:18:14.980848+00
fa0b9437-df71-45f9-947e-e3eff8c8a2e4	81752222-1619-4d1a-913c-d437948a6a7c	Erlice Alves Ferreira	Professora	t	2026-12-13 04:18:14.980848+00
4b5ec42e-ad41-4801-9c2f-deac5226ca7c	81752222-1619-4d1a-913c-d437948a6a7c	Evani Cardoso da Cruz	Supervisora	t	2026-12-13 04:18:14.980848+00
f6b2b192-66af-491d-b2f5-37f856353929	81752222-1619-4d1a-913c-d437948a6a7c	Ewa Vanessa Martins Santos	Servente Escolar	t	2026-12-13 04:18:14.980848+00
a82fcf4b-eaed-4e7f-8c9a-ac123800a8d6	81752222-1619-4d1a-913c-d437948a6a7c	Fabianna Ferreira de Almeida	Professora	t	2026-12-13 04:18:14.980848+00
9238c17d-aede-44bc-8f9a-ec62df5ea418	81752222-1619-4d1a-913c-d437948a6a7c	Fernanda Gomes Silva	Monitora	t	2026-12-13 04:18:14.980848+00
f73a231b-4a9e-4b08-b005-9ab7e4b88727	81752222-1619-4d1a-913c-d437948a6a7c	Genisvaldo Costa Ferreira	Auxiliar de Serviços Gerais	t	2026-12-13 04:18:14.980848+00
40bb0bdc-25e7-45de-a10a-320f6963a3f8	81752222-1619-4d1a-913c-d437948a6a7c	Giane Costa Lima Sena	Professora	t	2026-12-13 04:18:14.980848+00
ece96d5b-eb20-46a3-81ca-88b8a70229f8	81752222-1619-4d1a-913c-d437948a6a7c	Gizélia Pereira Silva	Professora	t	2026-12-13 04:18:14.980848+00
e90b6d69-da12-4737-81f2-7a42a6000f1f	81752222-1619-4d1a-913c-d437948a6a7c	Harielle Franco da Silva	Auxiliar de Biblioteca	t	2026-12-13 04:18:14.980848+00
c6281009-f07a-433b-abb4-823fa06a85f6	81752222-1619-4d1a-913c-d437948a6a7c	Herica Pereira Santos	Professora	t	2026-12-13 04:18:14.980848+00
22c731de-2cbe-4a80-8e49-ec414b797f5f	81752222-1619-4d1a-913c-d437948a6a7c	Hosana Martins Meireles Alves	Professora	t	2026-12-13 04:18:14.980848+00
965f3458-d2cb-4f47-a2c3-317ac266370c	81752222-1619-4d1a-913c-d437948a6a7c	Iraneide Alves Moreira	Servente Escolar	t	2026-12-13 04:18:14.980848+00
fe17623e-6fd4-46c8-a2a5-3ca72665a8a6	81752222-1619-4d1a-913c-d437948a6a7c	Irene Gonçalves Pereira	Servente Escolar	t	2026-12-13 04:18:14.980848+00
60520050-68e0-43ec-b87c-af25149018a2	81752222-1619-4d1a-913c-d437948a6a7c	Janay Fernando de Souza	Vice-Diretora	t	2026-12-13 04:18:14.980848+00
b31a1f2c-6839-43bb-8bee-18dc8a58aa67	81752222-1619-4d1a-913c-d437948a6a7c	Jâny Gomes Amaral	Professora	t	2026-12-13 04:18:14.980848+00
45f6641f-27c1-43c8-b356-e6e0f696e634	81752222-1619-4d1a-913c-d437948a6a7c	Jeane da Silva Borges	Servente Escolar	t	2026-12-13 04:18:14.980848+00
36ab7e2b-55dc-49c7-8952-ae3b320e02b8	81752222-1619-4d1a-913c-d437948a6a7c	Joana Nívia Maria dos Santos	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
76456a10-5cab-4378-91ff-c412cc1914f6	81752222-1619-4d1a-913c-d437948a6a7c	Joelma Assis de Souza	Vice-Diretora	t	2026-12-13 04:18:14.980848+00
ec013164-24e9-44e9-94d0-9faad1fcb15a	81752222-1619-4d1a-913c-d437948a6a7c	Josiane Pereira da Silva	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
58ce2c69-2ceb-452d-82f5-eb80399f535b	81752222-1619-4d1a-913c-d437948a6a7c	Jucilda Rodrigues da Cruz Oliveira	Professora	t	2026-12-13 04:18:14.980848+00
60cb2aa7-69a8-43d6-b5f2-6bf22b182f03	81752222-1619-4d1a-913c-d437948a6a7c	Jussania Moreira Almeida	Servente Escolar	t	2026-12-13 04:18:14.980848+00
d7582e97-deda-4366-83d2-a353c2b647d4	81752222-1619-4d1a-913c-d437948a6a7c	Karla Teixeira Cardoso	Professora	t	2026-12-13 04:18:14.980848+00
9d1013dd-98ae-4b2c-906b-a3351246deae	81752222-1619-4d1a-913c-d437948a6a7c	Kyarah Figueira Abreu	Supervisora	t	2026-12-13 04:18:14.980848+00
b8497129-72d3-4ff2-a0e3-0bb71d266dfd	81752222-1619-4d1a-913c-d437948a6a7c	Leydy Laylla Brandão	Servente Escolar	t	2026-12-13 04:18:14.980848+00
3d7986e8-6ed1-496a-8142-243943cd9b29	81752222-1619-4d1a-913c-d437948a6a7c	Leylliane Lorença de Freitas	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
a2089a56-7574-4a54-9a54-e965383f6a2e	81752222-1619-4d1a-913c-d437948a6a7c	Lucinéia Inacia de Araújo	Servente Escolar	t	2026-12-13 04:18:14.980848+00
789d9033-7b23-41f3-8d21-782e3cc7506b	81752222-1619-4d1a-913c-d437948a6a7c	Margareth de Souza Almeida	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
dca33967-980f-43bc-9e88-671ac642242f	81752222-1619-4d1a-913c-d437948a6a7c	Maria Aparecida Dias de Oliveira	Supervisora	t	2026-12-13 04:18:14.980848+00
b4098c88-73ca-4a02-a3c9-9806b10c21eb	81752222-1619-4d1a-913c-d437948a6a7c	Maria da Conceição de Jesus Souza	Professora	t	2026-12-13 04:18:14.980848+00
a3873a03-1e17-48da-9ec5-005f2e8f5727	81752222-1619-4d1a-913c-d437948a6a7c	Maria Helena de Jesus Pereira	Servente Escolar	t	2026-12-13 04:18:14.980848+00
4afc21ae-5b46-41a4-8298-ed52134ca243	81752222-1619-4d1a-913c-d437948a6a7c	Maria Júlia Santana de Souza Campos	Servente Escolar	t	2026-12-13 04:18:14.980848+00
876d0ec9-a964-42bd-b93b-7c16be760470	81752222-1619-4d1a-913c-d437948a6a7c	Maria Letícia Caçula da Silva	Professora	t	2026-12-13 04:18:14.980848+00
f1b6db65-1947-443b-afa8-cfaa9d77e525	81752222-1619-4d1a-913c-d437948a6a7c	Maria Pereira Costa	Professora	t	2026-12-13 04:18:14.980848+00
7d0e0c55-1fbc-4862-950f-f6555238169e	81752222-1619-4d1a-913c-d437948a6a7c	Maura Pereira da Silva	Professora	t	2026-12-13 04:18:14.980848+00
b1534e85-2081-4f9b-bce8-9872c05ddc29	81752222-1619-4d1a-913c-d437948a6a7c	Milene dos Santos	Servente Escolar	t	2026-12-13 04:18:14.980848+00
c0ed2ce8-6187-48ed-892f-3a72839e698e	81752222-1619-4d1a-913c-d437948a6a7c	Mirian Matias Rosa	Professora	t	2026-12-13 04:18:14.980848+00
65be7ee8-127e-4afc-8736-c53872ed371d	81752222-1619-4d1a-913c-d437948a6a7c	Munique Mendes Ferreira	Professora de Educação Física	t	2026-12-13 04:18:14.980848+00
449bbc3b-36f3-4516-a515-e505f264cddc	81752222-1619-4d1a-913c-d437948a6a7c	Núbia Caroline Simões	Professora	t	2026-12-13 04:18:14.980848+00
ca82cab0-1253-45ef-9a67-8fb28313c0cb	81752222-1619-4d1a-913c-d437948a6a7c	Renato Oliveira Silva	Professor de Educação Física	t	2026-12-13 04:18:14.980848+00
32c809ea-49b8-4f37-8baa-99f59965fed3	81752222-1619-4d1a-913c-d437948a6a7c	Rosa Maria de Jesus	Professora	t	2026-12-13 04:18:14.980848+00
585a76a5-30ad-4a9c-9696-319764c5959e	81752222-1619-4d1a-913c-d437948a6a7c	Rosilene Soares Rodrigues Moreira	Auxiliar de Secretaria e Professora	t	2026-12-13 04:18:14.980848+00
13995f76-1868-436d-8da8-ac898cdcd271	81752222-1619-4d1a-913c-d437948a6a7c	Sandra Izabel Dias	Professora	t	2026-12-13 04:18:14.980848+00
705a03c2-347a-40b1-9acd-a82062dfa15a	81752222-1619-4d1a-913c-d437948a6a7c	Sandra Maria da Cruz	Servente Escolar	t	2026-12-13 04:18:14.980848+00
73841752-84de-48fe-bb71-8dc5c38a12a4	81752222-1619-4d1a-913c-d437948a6a7c	Sirlene Aparecida Ferreira Lima	Professora	t	2026-12-13 04:18:14.980848+00
a3d21f0b-fc28-4962-850a-bdc46826575a	81752222-1619-4d1a-913c-d437948a6a7c	Stephen Dias Barreto	Diretor	t	2026-12-13 04:18:14.980848+00
059586c0-19bb-44b7-b902-69328524a12b	81752222-1619-4d1a-913c-d437948a6a7c	Thalita Franco da Silva	Monitor Escolar	t	2026-12-13 04:18:14.980848+00
994fdd17-8b57-4ee2-9ea1-6a801fc49b44	81752222-1619-4d1a-913c-d437948a6a7c	Vailson Gomes dos Santos	Professor de Educação Física	t	2026-12-13 04:18:14.980848+00
33896730-5446-424f-aec9-c31bec1f1a2f	81752222-1619-4d1a-913c-d437948a6a7c	Vilma Gomes da Costa	Professora	t	2026-12-13 04:18:14.980848+00
ef452763-f813-4cea-bd39-d569af0bc74e	81752222-1619-4d1a-913c-d437948a6a7c	Zenesina Rodrigues Rosa	Monitora	t	2026-12-13 04:18:14.980848+00
f11038b7-e626-43a5-bdd0-dc47e8f33a9c	81752222-1619-4d1a-913c-d437948a6a7c	Zilda da Cruz Santos	Professora	t	2026-12-13 04:18:14.980848+00
790a55c1-e0a1-488b-afc6-90e2501280bb	81752222-1619-4d1a-913c-d437948a6a7c	Luthyeny	Auxiliar de Secretaria	t	2026-12-13 04:18:14.980848+00
15727fc4-837f-4d27-8b45-b31348131653	21bf6222-635d-4b6d-9fdf-0d196af12976	PP	direção	t	2026-12-13 11:22:46.311721+00
\.


--
-- Data for Name: inventario_itens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventario_itens (id, inventario_id, sala_id, item_id, qtd_sistema, qtd_contada, diferenca, justificativa) FROM stdin;
\.


--
-- Data for Name: inventarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventarios (id, escola_id, situacao, primeiro, iniciado_em, iniciado_por, concluido_em, concluido_por) FROM stdin;
\.


--
-- Data for Name: itens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.itens (id, nome, unidade, categoria, ativo, criado_em) FROM stdin;
0e0acd8d-0d61-4311-adda-c432308a5cab	[TESTE] Arroz agulhinha 5 kg	pacote	alimentacao	t	2026-12-13 04:18:14.980848+00
1be52709-7e90-4121-8651-f75b19778bdf	[TESTE] Feijão carioca 1 kg	pacote	alimentacao	t	2026-12-13 04:18:14.980848+00
888d6fe0-9958-44b3-9dac-31232337d29c	[TESTE] Óleo de soja 900 ml	frasco	alimentacao	t	2026-12-13 04:18:14.980848+00
43482f40-0411-4d11-a742-1a272940521d	[TESTE] Macarrão espaguete 500 g	pacote	alimentacao	t	2026-12-13 04:18:14.980848+00
241b4ad5-7a60-4f73-b790-2b7e866e4e41	[TESTE] Leite integral 1 L	caixa	alimentacao	t	2026-12-13 04:18:14.980848+00
e2dcc0e3-b729-40f0-9fd3-450bc0f6c306	[TESTE] Açúcar cristal 1 kg	pacote	alimentacao	t	2026-12-13 04:18:14.980848+00
e47a2a7b-4b58-4266-a2e4-7a0239a66bf5	[TESTE] Farinha de mandioca 1 kg	pacote	alimentacao	t	2026-12-13 04:18:14.980848+00
eefc4925-9a77-466b-922a-67125f63f400	[TESTE] Carne bovina moída	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
8d772e84-c9f1-45bc-a189-6ead9245a8ef	[TESTE] Frango congelado	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
f09a428f-85b6-4be6-982e-20ad2e1a1f72	[TESTE] Detergente 500 ml	frasco	limpeza	t	2026-12-13 04:18:14.980848+00
cb5460ba-fd02-498c-a504-afe3104006f3	[TESTE] Água sanitária 2 L	frasco	limpeza	t	2026-12-13 04:18:14.980848+00
2dc3fe7c-3080-464c-b2b1-ece54ab08798	[TESTE] Desinfetante 2 L	frasco	limpeza	t	2026-12-13 04:18:14.980848+00
a9a8e0d4-a524-4dad-90d9-a4b6084ea31b	[TESTE] Papel higiênico (4 rolos)	pacote	limpeza	t	2026-12-13 04:18:14.980848+00
7b23423c-5d3d-440b-aa6b-b9dc191ca636	[TESTE] Sabão em barra	unidade	limpeza	t	2026-12-13 04:18:14.980848+00
3962f8d7-73f2-40ab-8f13-2dbfa34253bb	[TESTE] Caderno brochura 80 folhas	unidade	pedagogico	t	2026-12-13 04:18:14.980848+00
8ded649d-8767-45d5-b19d-9227de50a29a	[TESTE] Lápis preto	unidade	pedagogico	t	2026-12-13 04:18:14.980848+00
4445e06e-0568-45cd-9f93-b16a64c34a25	[TESTE] Papel sulfite A4	resma	pedagogico	t	2026-12-13 04:18:14.980848+00
f0256402-4f40-4789-ac72-2d257cbf402d	[TESTE] Giz branco	caixa	pedagogico	t	2026-12-13 04:18:14.980848+00
f1afa72f-dfc5-4f00-90b5-aae8f9e877eb	[TESTE] Cola branca 90 g	unidade	pedagogico	t	2026-12-13 04:18:14.980848+00
a29cf581-ecae-4d26-98da-877c95a5700f	[TESTE] Tinta guache	unidade	pedagogico	t	2026-12-13 04:18:14.980848+00
69a92d13-9fc0-4208-93ef-f6814a35d7a9	[TESTE] Cartucho de tinta	unidade	uso_secretaria_escola	t	2026-12-13 04:18:14.980848+00
8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	[TESTE] Banana prata	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
5fe6f634-696d-413f-9587-185f5b7e933f	[TESTE] Maçã	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
12e4cda9-f11a-4297-86d5-c39d1472cec2	[TESTE] Laranja	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
cde618d3-f60c-425c-9227-17ef730a27d4	[TESTE] Mamão formosa	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
efca7cb8-cb9d-4adb-ac95-e4e203cc4944	[TESTE] Melancia	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
a4513b95-6dc6-45f8-90fe-5bdf3eaf3c88	[TESTE] Abacaxi	unidade	alimentacao	t	2026-12-13 04:18:14.980848+00
adee86d3-948b-43a4-a230-b0c195b48330	[TESTE] Tomate	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
565c2441-7f0a-4d42-8649-947e4f599764	[TESTE] Cebola	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
1804a74e-e0a9-458e-b609-6a8d8b1937db	[TESTE] Batata inglesa	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
c2c6fea1-8f6c-43d7-bc73-8fe51998dd10	[TESTE] Cenoura	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
d36f6093-7855-4c53-bf56-1292c5870c5d	[TESTE] Abóbora	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
a7975348-067a-4f52-aadf-bc2bb7951ee8	[TESTE] Chuchu	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
65bbcce4-ede9-4e74-ae82-fc692cf49809	[TESTE] Mandioca	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
72eb2d30-2455-4b48-9a83-10320280a085	[TESTE] Repolho	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
bbe100de-5790-4844-9055-fb31eec5eec0	[TESTE] Alface	maço	alimentacao	t	2026-12-13 04:18:14.980848+00
30948562-c60c-49f3-b0e0-cafdb074dc03	[TESTE] Couve	maço	alimentacao	t	2026-12-13 04:18:14.980848+00
5d468023-5651-4363-be9b-ed4a5811957a	[TESTE] Cheiro-verde	maço	alimentacao	t	2026-12-13 04:18:14.980848+00
5fcd6c51-3fd0-484b-9968-c7d4c6841a55	[TESTE] Quiabo	kg	alimentacao	t	2026-12-13 04:18:14.980848+00
\.


--
-- Data for Name: limites_estoque; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.limites_estoque (id, escola_id, item_id, referencia, percentual_alerta, atualizado_em) FROM stdin;
b9d0fb81-344a-44b4-bf98-9dc5cc254ab7	81752222-1619-4d1a-913c-d437948a6a7c	0e0acd8d-0d61-4311-adda-c432308a5cab	50.000	30.00	2026-12-13 04:18:14.980848+00
166e5316-8693-4883-ab7d-2102a9d1d9bb	81752222-1619-4d1a-913c-d437948a6a7c	1be52709-7e90-4121-8651-f75b19778bdf	40.000	30.00	2026-12-13 04:18:14.980848+00
6815f9fd-af54-4fbd-bbd7-714112343aa2	81752222-1619-4d1a-913c-d437948a6a7c	888d6fe0-9958-44b3-9dac-31232337d29c	33.300	30.00	2026-12-13 04:18:14.980848+00
93964f08-f7b5-4afe-af77-80e2f0d34463	81752222-1619-4d1a-913c-d437948a6a7c	43482f40-0411-4d11-a742-1a272940521d	50.000	30.00	2026-12-13 04:18:14.980848+00
b106c757-ea8f-4565-9b87-15eabfacd358	81752222-1619-4d1a-913c-d437948a6a7c	241b4ad5-7a60-4f73-b790-2b7e866e4e41	40.000	30.00	2026-12-13 04:18:14.980848+00
25f4a187-086e-46ae-b544-7bd15b7db14d	81752222-1619-4d1a-913c-d437948a6a7c	e2dcc0e3-b729-40f0-9fd3-450bc0f6c306	26.700	30.00	2026-12-13 04:18:14.980848+00
0148b810-2b53-4209-a999-2736413afde9	81752222-1619-4d1a-913c-d437948a6a7c	e47a2a7b-4b58-4266-a2e4-7a0239a66bf5	16.700	30.00	2026-12-13 04:18:14.980848+00
76c5d48a-d12e-4a06-ac8d-683d3b8a7e66	81752222-1619-4d1a-913c-d437948a6a7c	eefc4925-9a77-466b-922a-67125f63f400	20.000	30.00	2026-12-13 04:18:14.980848+00
43c385a2-2231-4408-9665-078a49083a6e	81752222-1619-4d1a-913c-d437948a6a7c	8d772e84-c9f1-45bc-a189-6ead9245a8ef	20.000	30.00	2026-12-13 04:18:14.980848+00
6f903449-0780-4741-9ca9-df3615fa3dd6	81752222-1619-4d1a-913c-d437948a6a7c	f09a428f-85b6-4be6-982e-20ad2e1a1f72	26.700	30.00	2026-12-13 04:18:14.980848+00
9596ad1f-29be-4d8f-b2c7-d81aa42228ee	81752222-1619-4d1a-913c-d437948a6a7c	cb5460ba-fd02-498c-a504-afe3104006f3	20.000	30.00	2026-12-13 04:18:14.980848+00
9cd302a4-4044-4cc1-802b-e49f0517adf5	81752222-1619-4d1a-913c-d437948a6a7c	2dc3fe7c-3080-464c-b2b1-ece54ab08798	20.000	30.00	2026-12-13 04:18:14.980848+00
4ce6b27b-3292-4381-b907-939bfb462b99	81752222-1619-4d1a-913c-d437948a6a7c	a9a8e0d4-a524-4dad-90d9-a4b6084ea31b	33.300	30.00	2026-12-13 04:18:14.980848+00
73b20daf-f520-4228-962e-9a881ef8cdef	81752222-1619-4d1a-913c-d437948a6a7c	7b23423c-5d3d-440b-aa6b-b9dc191ca636	33.300	30.00	2026-12-13 04:18:14.980848+00
4bd758ad-7336-4db2-b32e-03ef90c52d18	81752222-1619-4d1a-913c-d437948a6a7c	3962f8d7-73f2-40ab-8f13-2dbfa34253bb	133.300	30.00	2026-12-13 04:18:14.980848+00
53d2648f-1539-478e-b160-c68f0d3b8ffc	81752222-1619-4d1a-913c-d437948a6a7c	8ded649d-8767-45d5-b19d-9227de50a29a	333.300	30.00	2026-12-13 04:18:14.980848+00
6f29763b-592c-47fa-8a8d-04ea57f44991	81752222-1619-4d1a-913c-d437948a6a7c	4445e06e-0568-45cd-9f93-b16a64c34a25	33.300	30.00	2026-12-13 04:18:14.980848+00
b175dd7b-e04a-4b4d-8101-cc252ac5d25b	81752222-1619-4d1a-913c-d437948a6a7c	f0256402-4f40-4789-ac72-2d257cbf402d	13.300	30.00	2026-12-13 04:18:14.980848+00
0348d863-c3ca-48fd-8c2e-a8891f9cd04b	81752222-1619-4d1a-913c-d437948a6a7c	f1afa72f-dfc5-4f00-90b5-aae8f9e877eb	66.700	30.00	2026-12-13 04:18:14.980848+00
79888e5e-41ed-433c-be7f-0abdfb746909	81752222-1619-4d1a-913c-d437948a6a7c	a29cf581-ecae-4d26-98da-877c95a5700f	66.700	30.00	2026-12-13 04:18:14.980848+00
24d69544-7c16-4b90-9167-eb3ab07cb8a8	81752222-1619-4d1a-913c-d437948a6a7c	69a92d13-9fc0-4208-93ef-f6814a35d7a9	6.700	30.00	2026-12-13 04:18:14.980848+00
7a4d8e9b-11e4-4eb5-8846-3e2acbb8ab9b	81752222-1619-4d1a-913c-d437948a6a7c	8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	33.300	30.00	2026-12-13 04:18:14.980848+00
0f50424e-c376-4f50-adf5-0d9b02198b2f	81752222-1619-4d1a-913c-d437948a6a7c	5fe6f634-696d-413f-9587-185f5b7e933f	26.700	30.00	2026-12-13 04:18:14.980848+00
76935aae-625b-4ab0-90fa-cf56021ba598	81752222-1619-4d1a-913c-d437948a6a7c	12e4cda9-f11a-4297-86d5-c39d1472cec2	33.300	30.00	2026-12-13 04:18:14.980848+00
d573d350-30a1-4a66-8389-26c8639e4852	81752222-1619-4d1a-913c-d437948a6a7c	cde618d3-f60c-425c-9227-17ef730a27d4	20.000	30.00	2026-12-13 04:18:14.980848+00
d9aeb5e8-d856-42c4-b20c-d77a77f80a95	81752222-1619-4d1a-913c-d437948a6a7c	efca7cb8-cb9d-4adb-ac95-e4e203cc4944	26.700	30.00	2026-12-13 04:18:14.980848+00
5fb94c1c-8a84-4554-a35c-dae0b4b10487	81752222-1619-4d1a-913c-d437948a6a7c	a4513b95-6dc6-45f8-90fe-5bdf3eaf3c88	13.300	30.00	2026-12-13 04:18:14.980848+00
2ea44658-d1c2-434c-b455-400d4e8ef70f	81752222-1619-4d1a-913c-d437948a6a7c	adee86d3-948b-43a4-a230-b0c195b48330	20.000	30.00	2026-12-13 04:18:14.980848+00
a4650327-d583-49e7-ac63-372ea240b360	81752222-1619-4d1a-913c-d437948a6a7c	565c2441-7f0a-4d42-8649-947e4f599764	16.700	30.00	2026-12-13 04:18:14.980848+00
d2c56ce9-7db1-4a45-bf3c-c5efd9058f83	81752222-1619-4d1a-913c-d437948a6a7c	1804a74e-e0a9-458e-b609-6a8d8b1937db	26.700	30.00	2026-12-13 04:18:14.980848+00
98fdb311-f6f6-4c12-9dfb-4568c03f8d7d	81752222-1619-4d1a-913c-d437948a6a7c	c2c6fea1-8f6c-43d7-bc73-8fe51998dd10	16.700	30.00	2026-12-13 04:18:14.980848+00
d5c189b6-8feb-4f81-ad34-29e2399f10ea	81752222-1619-4d1a-913c-d437948a6a7c	d36f6093-7855-4c53-bf56-1292c5870c5d	16.700	30.00	2026-12-13 04:18:14.980848+00
125f4805-fd06-4dff-adf3-453423281849	81752222-1619-4d1a-913c-d437948a6a7c	a7975348-067a-4f52-aadf-bc2bb7951ee8	13.300	30.00	2026-12-13 04:18:14.980848+00
daf6ddf6-3e59-4301-a7b0-8c0810a768c6	81752222-1619-4d1a-913c-d437948a6a7c	65bbcce4-ede9-4e74-ae82-fc692cf49809	16.700	30.00	2026-12-13 04:18:14.980848+00
0ada3ad6-6162-44f1-bd19-28b0a06d97ee	81752222-1619-4d1a-913c-d437948a6a7c	72eb2d30-2455-4b48-9a83-10320280a085	13.300	30.00	2026-12-13 04:18:14.980848+00
1dadc6eb-98d0-4ea9-8af2-b540bde37866	81752222-1619-4d1a-913c-d437948a6a7c	bbe100de-5790-4844-9055-fb31eec5eec0	20.000	30.00	2026-12-13 04:18:14.980848+00
a050ee34-5501-43d7-b3e1-fbeedab1efe0	81752222-1619-4d1a-913c-d437948a6a7c	30948562-c60c-49f3-b0e0-cafdb074dc03	20.000	30.00	2026-12-13 04:18:14.980848+00
de0edaac-9711-4515-9f70-74855e5ef2eb	81752222-1619-4d1a-913c-d437948a6a7c	5d468023-5651-4363-be9b-ed4a5811957a	13.300	30.00	2026-12-13 04:18:14.980848+00
407e8514-4d4c-42da-b3ee-8f6be405daec	81752222-1619-4d1a-913c-d437948a6a7c	5fcd6c51-3fd0-484b-9968-c7d4c6841a55	10.000	30.00	2026-12-13 04:18:14.980848+00
\.


--
-- Data for Name: livros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.livros (id, escola_id, codigo_barras, titulo, autor, editora, assunto, exemplares, capa_path, ativo, criado_em, criado_por) FROM stdin;
e695d8a4-0e48-4ad5-97bf-7814f20e9d0e	81752222-1619-4d1a-913c-d437948a6a7c	7890000000011	Reinações de Narizinho	Monteiro Lobato	\N	Literatura infantil	4	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
0ac94e3c-616e-4d5f-8834-8000272adda0	81752222-1619-4d1a-913c-d437948a6a7c	7890000000028	A Moreninha	Joaquim Manuel de Macedo	\N	Romance e contos	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
8868f247-4b5d-48f4-9d43-9bfcdd731404	81752222-1619-4d1a-913c-d437948a6a7c	7890000000035	Iracema	José de Alencar	\N	Romance e contos	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
c467c8bc-6a78-4c9b-9042-9b83de2118de	81752222-1619-4d1a-913c-d437948a6a7c	7890000000042	Dom Casmurro	Machado de Assis	\N	Romance e contos	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
2d07dcf2-f507-4fb5-990d-3d9e56e266f2	81752222-1619-4d1a-913c-d437948a6a7c	7890000000059	O Cortiço	Aluísio Azevedo	\N	Romance e contos	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
080030ac-eb59-45c6-88ff-e25cecfcec00	81752222-1619-4d1a-913c-d437948a6a7c	7890000000066	O Menino Maluquinho	Ziraldo	\N	Literatura infantil	2	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
58bbba11-1ab3-47f8-8657-806ac3448c0b	81752222-1619-4d1a-913c-d437948a6a7c	7890000000073	Vidas Secas	Graciliano Ramos	\N	Romance e contos	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
016ef98e-f9d9-45c8-acba-0038c2168a93	81752222-1619-4d1a-913c-d437948a6a7c	7890000000080	Marcelo, Marmelo, Martelo	Ruth Rocha	\N	Literatura infantil	3	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
66132023-c7e5-4aaf-b9e1-d08eeccc0cb7	81752222-1619-4d1a-913c-d437948a6a7c	7890000000097	Menina Bonita do Laço de Fita	Ana Maria Machado	\N	Literatura infantil	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
802d8ea9-af18-404c-90a1-7d8065c6056a	81752222-1619-4d1a-913c-d437948a6a7c	7890000000103	O Pequeno Príncipe	Antoine de Saint-Exupéry	\N	Literatura juvenil	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
a9cab8ca-4c5d-4d73-a167-2921c40c4c68	81752222-1619-4d1a-913c-d437948a6a7c	7890000000110	Chapeuzinho Amarelo	Chico Buarque	\N	Literatura infantil	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
c133208a-3ea6-4fdc-9895-dc4709b50fee	81752222-1619-4d1a-913c-d437948a6a7c	7890000000127	Memórias Póstumas de Brás Cubas	Machado de Assis	\N	Romance e contos	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
0825da97-c0a9-4ba1-9b5c-ef689a591f9e	81752222-1619-4d1a-913c-d437948a6a7c	7890000000134	Dicionário Escolar da Língua Portuguesa	Vários autores	\N	Didático e consulta	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
7f92b72b-ba44-4d13-8199-fa7881b04276	81752222-1619-4d1a-913c-d437948a6a7c	EMEAR-0001	Contos Populares do Norte de Minas (exemplo, sem código de barras)	Autor local	\N	Outros	1	\N	t	2026-12-13 04:18:14.980848+00	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d
8699016f-e9fb-4f73-b56a-da207a6cc00a	1bf17846-4c05-4e16-b89c-13c00f4040c1	9788508040742	O Cortiço	Aluísio Azevedo	\N	Romance e contos	1	1bf17846-4c05-4e16-b89c-13c00f4040c1/722ce2b0-04d0-4665-916e-83be76a68a02.jpg	t	2026-12-13 04:40:49.020494+00	d726bb47-d58c-4720-b2a3-44fd5e8d156a
\.


--
-- Data for Name: movimentacoes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.movimentacoes (id, tipo, sinal, escola_id, sala_id, item_id, quantidade, funcionario_id, consumo_merenda, data_fato, registrado_em, registrado_por, motivo, remessa_id, remessa_item_id, origem_id, estorna_id, inventario_id) FROM stdin;
36c385be-11f8-47c4-b5da-a81597d01ce1	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	27.000	\N	f	2026-12-06	2026-12-13 04:18:15.128709+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
c7e07b5b-09d1-424a-97b0-7411a8707904	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	1be52709-7e90-4121-8651-f75b19778bdf	2.000	\N	f	2026-12-06	2026-12-13 04:18:15.133426+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
b366de1e-ed60-470e-90fb-e19c7a90f000	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	888d6fe0-9958-44b3-9dac-31232337d29c	23.000	\N	f	2026-12-06	2026-12-13 04:18:15.134351+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
fe5312e5-05d2-473a-b82e-370a934eb4cb	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	43482f40-0411-4d11-a742-1a272940521d	25.000	\N	f	2026-12-06	2026-12-13 04:18:15.135298+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
31b33d87-458d-4548-8a43-698938f4d05a	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	241b4ad5-7a60-4f73-b790-2b7e866e4e41	10.000	\N	f	2026-12-06	2026-12-13 04:18:15.136254+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
786f6935-3e6f-465f-ace4-d49224e7bf76	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	e2dcc0e3-b729-40f0-9fd3-450bc0f6c306	21.000	\N	f	2026-12-06	2026-12-13 04:18:15.13719+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
4ea8e38b-00ba-4a24-b127-b27cdbacebf3	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	eefc4925-9a77-466b-922a-67125f63f400	2.500	\N	f	2026-12-06	2026-12-13 04:18:15.13811+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
5be80caa-4236-4c21-917f-f32d539743d7	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	8d772e84-c9f1-45bc-a189-6ead9245a8ef	7.000	\N	f	2026-12-06	2026-12-13 04:18:15.138847+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
5e0bdc81-84f7-4db9-bcf1-129d33ce8e11	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	cb5460ba-fd02-498c-a504-afe3104006f3	16.000	\N	f	2026-12-06	2026-12-13 04:18:15.139563+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
79fd05b1-19ee-40de-b512-65c68005f210	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	2dc3fe7c-3080-464c-b2b1-ece54ab08798	12.000	\N	f	2026-12-06	2026-12-13 04:18:15.140348+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
ed2b4a97-ac69-4403-be18-75c788d040e7	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	a9a8e0d4-a524-4dad-90d9-a4b6084ea31b	29.000	\N	f	2026-12-06	2026-12-13 04:18:15.141132+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
3d455523-f71d-444f-94f5-a9d21052cf3a	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	7b23423c-5d3d-440b-aa6b-b9dc191ca636	30.000	\N	f	2026-12-06	2026-12-13 04:18:15.141917+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
67a740d6-232a-4f58-a658-c293ce911f2c	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	3962f8d7-73f2-40ab-8f13-2dbfa34253bb	150.000	\N	f	2026-12-06	2026-12-13 04:18:15.142731+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
55dd912d-2e72-4790-8c16-3bba52c2bbbf	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	8ded649d-8767-45d5-b19d-9227de50a29a	330.000	\N	f	2026-12-06	2026-12-13 04:18:15.143553+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
054b04e4-6679-42d9-8dcc-415c895b3382	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	4445e06e-0568-45cd-9f93-b16a64c34a25	20.000	\N	f	2026-12-06	2026-12-13 04:18:15.144343+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
02e0baa8-8c18-496f-bea2-bcc9bffeaf01	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	f0256402-4f40-4789-ac72-2d257cbf402d	11.000	\N	f	2026-12-06	2026-12-13 04:18:15.145138+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
61968caa-cfe4-40ea-be7f-9d38b0d22acf	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	f1afa72f-dfc5-4f00-90b5-aae8f9e877eb	11.000	\N	f	2026-12-06	2026-12-13 04:18:15.145967+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
5b99b39f-2097-4869-a117-5be246f5b0aa	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	a29cf581-ecae-4d26-98da-877c95a5700f	45.000	\N	f	2026-12-06	2026-12-13 04:18:15.146813+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
18d6fb4b-85a0-43e4-ac01-f403addf31f7	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	69a92d13-9fc0-4208-93ef-f6814a35d7a9	2.000	\N	f	2026-12-06	2026-12-13 04:18:15.147649+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
a2a7ad7c-7370-42a5-a440-35805190766c	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	23.000	\N	f	2026-12-06	2026-12-13 04:18:15.148435+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
34e478d7-619d-4094-b700-b129819859ca	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	5fe6f634-696d-413f-9587-185f5b7e933f	12.000	\N	f	2026-12-06	2026-12-13 04:18:15.149245+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
3481a595-8560-4e2c-a860-d94c83a39fac	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	12e4cda9-f11a-4297-86d5-c39d1472cec2	25.000	\N	f	2026-12-06	2026-12-13 04:18:15.150038+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
386473b5-a321-4a7b-b16b-21e47a532bdc	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	cde618d3-f60c-425c-9227-17ef730a27d4	9.000	\N	f	2026-12-06	2026-12-13 04:18:15.150777+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
380c10d7-2429-43bf-99ec-741f155fd247	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	a4513b95-6dc6-45f8-90fe-5bdf3eaf3c88	6.000	\N	f	2026-12-06	2026-12-13 04:18:15.151626+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
5946c291-da64-45f7-828a-9677607423a4	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	adee86d3-948b-43a4-a230-b0c195b48330	9.000	\N	f	2026-12-06	2026-12-13 04:18:15.152396+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
62dcc18d-fd88-4a1e-b5f1-a83aa66675ea	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	565c2441-7f0a-4d42-8649-947e4f599764	10.000	\N	f	2026-12-06	2026-12-13 04:18:15.153171+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
88c09692-43f6-48eb-9150-443e469db7b9	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	1804a74e-e0a9-458e-b609-6a8d8b1937db	14.000	\N	f	2026-12-06	2026-12-13 04:18:15.153939+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
c3ca2099-2202-4e7b-af04-d072dacda24e	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	c2c6fea1-8f6c-43d7-bc73-8fe51998dd10	4.500	\N	f	2026-12-06	2026-12-13 04:18:15.154731+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
98c4b399-0155-41eb-841a-a154ba02588f	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	d36f6093-7855-4c53-bf56-1292c5870c5d	11.000	\N	f	2026-12-06	2026-12-13 04:18:15.155514+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
4f560d64-a055-4fc5-a210-7e0aadbd1368	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	a7975348-067a-4f52-aadf-bc2bb7951ee8	6.000	\N	f	2026-12-06	2026-12-13 04:18:15.156306+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
a416fe65-d038-4c22-8be2-f0601f1b5464	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	65bbcce4-ede9-4e74-ae82-fc692cf49809	8.000	\N	f	2026-12-06	2026-12-13 04:18:15.157074+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
ab12cd2d-3be7-4050-b85c-32be66071251	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	72eb2d30-2455-4b48-9a83-10320280a085	5.000	\N	f	2026-12-06	2026-12-13 04:18:15.157856+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
6e965104-2339-4869-9e2a-e1602d3876d6	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	bbe100de-5790-4844-9055-fb31eec5eec0	8.000	\N	f	2026-12-06	2026-12-13 04:18:15.158654+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
cf7152fb-1dd7-49b5-9fb2-110150e5e993	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	30948562-c60c-49f3-b0e0-cafdb074dc03	10.000	\N	f	2026-12-06	2026-12-13 04:18:15.159487+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
03a11ded-cb7c-4feb-8340-902fafba4442	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	5d468023-5651-4363-be9b-ed4a5811957a	5.000	\N	f	2026-12-06	2026-12-13 04:18:15.16028+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
2b7efa47-fe59-42ac-9bb1-b9366d815fb9	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	5fcd6c51-3fd0-484b-9968-c7d4c6841a55	4.000	\N	f	2026-12-06	2026-12-13 04:18:15.161111+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Saldo inicial do ambiente de teste	\N	\N	\N	\N	\N
f2842a17-f585-4ff2-9195-b5d5edd8ba84	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	30.000	\N	f	2026-12-06	2026-12-13 04:18:15.162789+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	\N	28b896cd-3fdc-404a-9b29-5ed7170665e0	559e8cac-77cf-49d5-9b33-2459b4c396ee	\N	\N	\N
7f4a4387-4f65-469c-9248-f08a6c893189	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	43482f40-0411-4d11-a742-1a272940521d	24.000	\N	f	2026-12-06	2026-12-13 04:18:15.16442+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	\N	28b896cd-3fdc-404a-9b29-5ed7170665e0	a759c7d4-c979-4baa-b985-8f4781a1f2b3	\N	\N	\N
b0a867af-6812-402c-9a27-207fef4f2462	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	e47a2a7b-4b58-4266-a2e4-7a0239a66bf5	12.000	\N	f	2026-12-06	2026-12-13 04:18:15.165597+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	\N	28b896cd-3fdc-404a-9b29-5ed7170665e0	db35ca01-7bfe-46c0-ab4f-291998ec1b2a	\N	\N	\N
5621b175-42fc-4a4a-b122-3b1d0828dfb6	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	1be52709-7e90-4121-8651-f75b19778bdf	16.000	\N	f	2026-12-06	2026-12-13 04:18:15.166846+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	\N	982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	d921b4a3-5773-4c16-b8b1-c4b1ab7ab4b2	\N	\N	\N
37211ce2-d9e9-444e-9ee9-2fe76db5166e	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	f09a428f-85b6-4be6-982e-20ad2e1a1f72	12.000	\N	f	2026-12-06	2026-12-13 04:18:15.167984+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	\N	982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	42e2cd58-285a-4d3a-ba74-f80ea26acc3d	\N	\N	\N
52e47bba-e4f3-4c46-bc23-a97500d88b2b	entrada	1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	eefc4925-9a77-466b-922a-67125f63f400	10.000	\N	f	2026-12-08	2026-12-13 04:18:15.170574+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Doação (entrada sem remessa)	2e9d3e81-c161-49d4-a84c-f22350127936	cceac53f-16fd-4d97-a056-bb12309256b6	\N	\N	\N
d6367bec-6ea6-4b41-8f6a-318d72fff5c7	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	5.000	\N	t	2026-12-06	2026-12-13 04:18:15.171482+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
8995c770-918c-4a1f-add5-8c5e2088dd44	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	1be52709-7e90-4121-8651-f75b19778bdf	4.000	\N	t	2026-12-06	2026-12-13 04:18:15.175987+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
84cf5631-f80c-4970-8936-e7e07ba402a3	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	888d6fe0-9958-44b3-9dac-31232337d29c	2.000	\N	t	2026-12-06	2026-12-13 04:18:15.177197+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
43d17574-83fa-4ca2-be13-5b61c095e6eb	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	6.000	\N	t	2026-12-06	2026-12-13 04:18:15.178355+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
5be9a2de-399a-44a9-8ed0-d16a113fd6b3	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	43482f40-0411-4d11-a742-1a272940521d	5.000	\N	t	2026-12-06	2026-12-13 04:18:15.179553+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
9f9617be-8d74-419c-8f5a-a63e10d1b99d	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	241b4ad5-7a60-4f73-b790-2b7e866e4e41	6.000	\N	t	2026-12-06	2026-12-13 04:18:15.180746+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
2e9eaf24-2954-4b76-b281-41aa53194979	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	4.000	\N	t	2026-12-06	2026-12-13 04:18:15.181953+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
592579ec-5d4e-45f1-8827-2b93dada3449	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	f09a428f-85b6-4be6-982e-20ad2e1a1f72	3.000	a3873a03-1e17-48da-9ec5-005f2e8f5727	f	2026-12-06	2026-12-13 04:18:15.183195+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
0b6814d2-cf85-49a2-9e8a-1957fadc3641	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	a9a8e0d4-a524-4dad-90d9-a4b6084ea31b	4.000	a3873a03-1e17-48da-9ec5-005f2e8f5727	f	2026-12-06	2026-12-13 04:18:15.1845+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
b7a3ed2f-3c4a-4fcd-85e9-9833ce373ffb	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	3962f8d7-73f2-40ab-8f13-2dbfa34253bb	20.000	a6ae0278-41a7-43a6-bcd9-315e31e119c8	f	2026-12-06	2026-12-13 04:18:15.185651+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
a435fd21-ea70-4789-8762-ed108b29e3b8	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	8ded649d-8767-45d5-b19d-9227de50a29a	40.000	ca82cab0-1253-45ef-9a67-8fb28313c0cb	f	2026-12-06	2026-12-13 04:18:15.186758+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
0cd6e09f-e71f-42d0-b219-03b7e9b93f05	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	1be52709-7e90-4121-8651-f75b19778bdf	3.000	\N	t	2026-12-07	2026-12-13 04:18:15.187781+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
5210009b-cc33-48e0-a01b-8fbdcf6e08ce	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	f1afa72f-dfc5-4f00-90b5-aae8f9e877eb	8.000	bfff5934-1d40-4126-bef5-c941a687beb1	f	2026-12-07	2026-12-13 04:18:15.191646+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
e504878f-1631-429c-9f0c-406fd814e4aa	avaria	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	f0256402-4f40-4789-ac72-2d257cbf402d	2.000	\N	f	2026-12-07	2026-12-13 04:18:15.192704+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	Caixas molhadas.	\N	\N	\N	\N	\N
c1a5a89f-7ec3-432d-8a70-fab96789405d	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	e2dcc0e3-b729-40f0-9fd3-450bc0f6c306	3.000	\N	t	2026-12-08	2026-12-13 04:18:15.193549+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
3e5ba468-494b-4b20-b8f0-1ed323dc6c92	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	4445e06e-0568-45cd-9f93-b16a64c34a25	2.000	a6ae0278-41a7-43a6-bcd9-315e31e119c8	f	2026-12-08	2026-12-13 04:18:15.194629+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
6c008042-a7b9-42fe-8062-d93b07522309	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	3.000	\N	t	2026-12-08	2026-12-13 04:18:15.195651+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
1048e169-6a38-49fc-807a-20db355069e7	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	5.000	\N	t	2026-12-09	2026-12-13 04:18:15.196525+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
a2245aaf-74cf-4749-b508-855253486965	perda	-1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	2dc3fe7c-3080-464c-b2b1-ece54ab08798	1.000	\N	f	2026-12-09	2026-12-13 04:18:15.197409+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Frasco rompido durante a limpeza.	\N	\N	\N	\N	\N
b991d927-08ee-46e8-b6ee-d4000dba91a2	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	241b4ad5-7a60-4f73-b790-2b7e866e4e41	4.000	\N	t	2026-12-10	2026-12-13 04:18:15.198276+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
b6b4416a-bb0c-41a6-86bc-bed329a42e02	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	f09a428f-85b6-4be6-982e-20ad2e1a1f72	2.000	a3873a03-1e17-48da-9ec5-005f2e8f5727	f	2026-12-10	2026-12-13 04:18:15.199365+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
5cc5e760-5233-43b6-8abc-d192c586ab2c	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	adee86d3-948b-43a4-a230-b0c195b48330	2.000	\N	t	2026-12-10	2026-12-13 04:18:15.200931+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
a9baca14-5c5f-4190-9204-683ee2762b44	devolucao	1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	3962f8d7-73f2-40ab-8f13-2dbfa34253bb	5.000	a6ae0278-41a7-43a6-bcd9-315e31e119c8	f	2026-12-10	2026-12-13 04:18:15.202408+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	b7a3ed2f-3c4a-4fcd-85e9-9833ce373ffb	\N	\N
9443f025-e6f2-4bee-b8f7-fb5eb0a88f31	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	1be52709-7e90-4121-8651-f75b19778bdf	3.000	\N	t	2026-12-11	2026-12-13 04:18:15.20421+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
3e62ccd8-732f-46e0-a8bb-6d0f5ee62148	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	3962f8d7-73f2-40ab-8f13-2dbfa34253bb	15.000	1928c0bb-ba4b-4c07-bdc2-3c358bde2caa	f	2026-12-11	2026-12-13 04:18:15.205294+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
70ef3fb5-876a-4fae-a904-62067d0ec811	perda	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	bbe100de-5790-4844-9055-fb31eec5eec0	2.000	\N	f	2026-12-11	2026-12-13 04:18:15.206238+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	Maços murchos, sem condição de uso.	\N	\N	\N	\N	\N
d8725196-556a-40b6-9052-e1df89c127c2	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	bbe100de-5790-4844-9055-fb31eec5eec0	2.000	\N	t	2026-12-11	2026-12-13 04:18:15.207505+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
efc0de2f-8a5c-48a4-9f19-394e4d42fcdb	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	43482f40-0411-4d11-a742-1a272940521d	4.000	\N	t	2026-12-12	2026-12-13 04:18:15.208357+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
958f58b5-6495-4286-b782-955f25eb1a00	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	c01d8c30-5134-40ef-a3fe-899c5382b915	8ded649d-8767-45d5-b19d-9227de50a29a	30.000	ca82cab0-1253-45ef-9a67-8fb28313c0cb	f	2026-12-12	2026-12-13 04:18:15.209358+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
d2dea316-7b38-49ab-bceb-0d7714bb03f9	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	c2c6fea1-8f6c-43d7-bc73-8fe51998dd10	1.500	\N	t	2026-12-12	2026-12-13 04:18:15.210269+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
823ee2c1-3841-478c-9a26-081cf286b194	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	0e0acd8d-0d61-4311-adda-c432308a5cab	3.000	\N	t	2026-12-13	2026-12-13 04:18:15.211107+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
0c0738e3-cd51-4025-a01f-1957ead38205	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	0f2aab08-b4fd-44c4-807a-f3e5273f5507	cb5460ba-fd02-498c-a504-afe3104006f3	2.000	a3873a03-1e17-48da-9ec5-005f2e8f5727	f	2026-12-13	2026-12-13 04:18:15.212125+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	\N	\N	\N	\N	\N	\N
03686f3e-b7c3-405c-bb56-6439fa4f3d2f	retirada	-1	81752222-1619-4d1a-913c-d437948a6a7c	2adce735-abb0-4d8f-91ad-628cbf75c569	8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	2.000	\N	t	2026-12-13	2026-12-13 04:18:15.213115+00	7e6ac24a-a8bc-4add-beb0-d89b2c755346	\N	\N	\N	\N	\N	\N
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
25	escolas	81752222-1619-4d1a-913c-d437948a6a7c	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "81752222-1619-4d1a-913c-d437948a6a7c", "nome": "[TESTE] Escola de Teste", "ativa": true, "criado_em": "2026-12-13T04:18:14.980848+00:00", "localidade": "Curral de Dentro"}	\N	2026-12-13 04:18:14.980848+00
26	salas	c01d8c30-5134-40ef-a3fe-899c5382b915	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "c01d8c30-5134-40ef-a3fe-899c5382b915", "nome": "Material pedagógico", "ativa": true, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
27	salas	48ef05ae-0f4f-4107-8023-9af9f657fa28	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "48ef05ae-0f4f-4107-8023-9af9f657fa28", "nome": "Material do tempo integral", "ativa": true, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
28	salas	0f2aab08-b4fd-44c4-807a-f3e5273f5507	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0f2aab08-b4fd-44c4-807a-f3e5273f5507", "nome": "Almoxarifado de limpeza", "ativa": true, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
29	salas	2adce735-abb0-4d8f-91ad-628cbf75c569	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "2adce735-abb0-4d8f-91ad-628cbf75c569", "nome": "Sala de merenda", "ativa": true, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
30	funcionarios	34fdefee-6731-4774-9611-b09c4ecef25f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "34fdefee-6731-4774-9611-b09c4ecef25f", "nome": "Adriana Gonçalves da Silva", "ativo": false, "funcao": "Auxiliar de Secretaria", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
31	funcionarios	a6ae0278-41a7-43a6-bcd9-315e31e119c8	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a6ae0278-41a7-43a6-bcd9-315e31e119c8", "nome": "Agatha Christie Simirames de Souza", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
32	funcionarios	e1df6ff9-998f-4469-8660-5c10cf0dfae5	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "e1df6ff9-998f-4469-8660-5c10cf0dfae5", "nome": "Aline Ferreira dos Santos", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
33	funcionarios	1928c0bb-ba4b-4c07-bdc2-3c358bde2caa	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "1928c0bb-ba4b-4c07-bdc2-3c358bde2caa", "nome": "Amanda Ferreira Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
34	funcionarios	47b5a424-a0c1-4e58-ab44-fbd5357e026b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "47b5a424-a0c1-4e58-ab44-fbd5357e026b", "nome": "Ana Claudia dos Santos Ribeiro", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
35	funcionarios	a7e7a21b-0d28-4845-8409-d769b5867269	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a7e7a21b-0d28-4845-8409-d769b5867269", "nome": "Anizeth Pereira Lucas", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
36	funcionarios	08c2f109-6cc0-4990-94c2-8929e5539ad9	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "08c2f109-6cc0-4990-94c2-8929e5539ad9", "nome": "Cláudia Cristina de Sousa Melo", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
37	funcionarios	bfff5934-1d40-4126-bef5-c941a687beb1	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "bfff5934-1d40-4126-bef5-c941a687beb1", "nome": "Cledmar Machado Teixeira", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
38	funcionarios	35169e6d-a754-439d-b5a8-0aed66fa0737	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "35169e6d-a754-439d-b5a8-0aed66fa0737", "nome": "Daianny Alves Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
39	funcionarios	3d6d19ce-e5c9-4194-9b8a-8c98b22c0fda	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "3d6d19ce-e5c9-4194-9b8a-8c98b22c0fda", "nome": "Danyela Batista de Almeida Silva", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
40	funcionarios	7fdda0f0-1fbf-4f0a-885f-1cc5c0a0f56c	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "7fdda0f0-1fbf-4f0a-885f-1cc5c0a0f56c", "nome": "Dayany Xavier Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
41	funcionarios	8f6eb7cb-3008-4bb3-af07-9aed944d68e9	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "8f6eb7cb-3008-4bb3-af07-9aed944d68e9", "nome": "Deborah Gomes Teixeira Rocha", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
42	funcionarios	3a4f3a7c-4605-43e8-bc6f-1fa31b9b37d1	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "3a4f3a7c-4605-43e8-bc6f-1fa31b9b37d1", "nome": "Deborah Ilza da Rocha", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
43	funcionarios	494a6677-0288-468c-82de-eead8c1fd9b3	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "494a6677-0288-468c-82de-eead8c1fd9b3", "nome": "Dulcynéia Alves de Oliveira", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
44	funcionarios	cbc34cfc-1411-418d-ae52-eb19a37f93da	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "cbc34cfc-1411-418d-ae52-eb19a37f93da", "nome": "Edilane Gomes Martins", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
45	funcionarios	fa0b9437-df71-45f9-947e-e3eff8c8a2e4	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "fa0b9437-df71-45f9-947e-e3eff8c8a2e4", "nome": "Erlice Alves Ferreira", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
46	funcionarios	4b5ec42e-ad41-4801-9c2f-deac5226ca7c	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "4b5ec42e-ad41-4801-9c2f-deac5226ca7c", "nome": "Evani Cardoso da Cruz", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
47	funcionarios	f6b2b192-66af-491d-b2f5-37f856353929	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "f6b2b192-66af-491d-b2f5-37f856353929", "nome": "Ewa Vanessa Martins Santos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
48	funcionarios	a82fcf4b-eaed-4e7f-8c9a-ac123800a8d6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a82fcf4b-eaed-4e7f-8c9a-ac123800a8d6", "nome": "Fabianna Ferreira de Almeida", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
49	funcionarios	9238c17d-aede-44bc-8f9a-ec62df5ea418	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "9238c17d-aede-44bc-8f9a-ec62df5ea418", "nome": "Fernanda Gomes Silva", "ativo": true, "funcao": "Monitora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
50	funcionarios	f73a231b-4a9e-4b08-b005-9ab7e4b88727	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "f73a231b-4a9e-4b08-b005-9ab7e4b88727", "nome": "Genisvaldo Costa Ferreira", "ativo": true, "funcao": "Auxiliar de Serviços Gerais", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
51	funcionarios	40bb0bdc-25e7-45de-a10a-320f6963a3f8	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "40bb0bdc-25e7-45de-a10a-320f6963a3f8", "nome": "Giane Costa Lima Sena", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
52	funcionarios	ece96d5b-eb20-46a3-81ca-88b8a70229f8	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "ece96d5b-eb20-46a3-81ca-88b8a70229f8", "nome": "Gizélia Pereira Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
53	funcionarios	e90b6d69-da12-4737-81f2-7a42a6000f1f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "e90b6d69-da12-4737-81f2-7a42a6000f1f", "nome": "Harielle Franco da Silva", "ativo": true, "funcao": "Auxiliar de Biblioteca", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
54	funcionarios	c6281009-f07a-433b-abb4-823fa06a85f6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "c6281009-f07a-433b-abb4-823fa06a85f6", "nome": "Herica Pereira Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
55	funcionarios	22c731de-2cbe-4a80-8e49-ec414b797f5f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "22c731de-2cbe-4a80-8e49-ec414b797f5f", "nome": "Hosana Martins Meireles Alves", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
56	funcionarios	965f3458-d2cb-4f47-a2c3-317ac266370c	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "965f3458-d2cb-4f47-a2c3-317ac266370c", "nome": "Iraneide Alves Moreira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
57	funcionarios	fe17623e-6fd4-46c8-a2a5-3ca72665a8a6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "fe17623e-6fd4-46c8-a2a5-3ca72665a8a6", "nome": "Irene Gonçalves Pereira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
58	funcionarios	60520050-68e0-43ec-b87c-af25149018a2	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "60520050-68e0-43ec-b87c-af25149018a2", "nome": "Janay Fernando de Souza", "ativo": true, "funcao": "Vice-Diretora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
59	funcionarios	b31a1f2c-6839-43bb-8bee-18dc8a58aa67	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b31a1f2c-6839-43bb-8bee-18dc8a58aa67", "nome": "Jâny Gomes Amaral", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
60	funcionarios	45f6641f-27c1-43c8-b356-e6e0f696e634	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "45f6641f-27c1-43c8-b356-e6e0f696e634", "nome": "Jeane da Silva Borges", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
61	funcionarios	36ab7e2b-55dc-49c7-8952-ae3b320e02b8	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "36ab7e2b-55dc-49c7-8952-ae3b320e02b8", "nome": "Joana Nívia Maria dos Santos", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
62	funcionarios	76456a10-5cab-4378-91ff-c412cc1914f6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "76456a10-5cab-4378-91ff-c412cc1914f6", "nome": "Joelma Assis de Souza", "ativo": true, "funcao": "Vice-Diretora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
63	funcionarios	ec013164-24e9-44e9-94d0-9faad1fcb15a	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "ec013164-24e9-44e9-94d0-9faad1fcb15a", "nome": "Josiane Pereira da Silva", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
64	funcionarios	58ce2c69-2ceb-452d-82f5-eb80399f535b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "58ce2c69-2ceb-452d-82f5-eb80399f535b", "nome": "Jucilda Rodrigues da Cruz Oliveira", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
65	funcionarios	60cb2aa7-69a8-43d6-b5f2-6bf22b182f03	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "60cb2aa7-69a8-43d6-b5f2-6bf22b182f03", "nome": "Jussania Moreira Almeida", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
66	funcionarios	d7582e97-deda-4366-83d2-a353c2b647d4	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "d7582e97-deda-4366-83d2-a353c2b647d4", "nome": "Karla Teixeira Cardoso", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
67	funcionarios	9d1013dd-98ae-4b2c-906b-a3351246deae	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "9d1013dd-98ae-4b2c-906b-a3351246deae", "nome": "Kyarah Figueira Abreu", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
68	funcionarios	b8497129-72d3-4ff2-a0e3-0bb71d266dfd	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b8497129-72d3-4ff2-a0e3-0bb71d266dfd", "nome": "Leydy Laylla Brandão", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
69	funcionarios	3d7986e8-6ed1-496a-8142-243943cd9b29	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "3d7986e8-6ed1-496a-8142-243943cd9b29", "nome": "Leylliane Lorença de Freitas", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
70	funcionarios	a2089a56-7574-4a54-9a54-e965383f6a2e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a2089a56-7574-4a54-9a54-e965383f6a2e", "nome": "Lucinéia Inacia de Araújo", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
71	funcionarios	789d9033-7b23-41f3-8d21-782e3cc7506b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "789d9033-7b23-41f3-8d21-782e3cc7506b", "nome": "Margareth de Souza Almeida", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
72	funcionarios	dca33967-980f-43bc-9e88-671ac642242f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "dca33967-980f-43bc-9e88-671ac642242f", "nome": "Maria Aparecida Dias de Oliveira", "ativo": true, "funcao": "Supervisora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
73	funcionarios	b4098c88-73ca-4a02-a3c9-9806b10c21eb	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b4098c88-73ca-4a02-a3c9-9806b10c21eb", "nome": "Maria da Conceição de Jesus Souza", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
98	itens	888d6fe0-9958-44b3-9dac-31232337d29c	INSERT	\N	\N	{"id": "888d6fe0-9958-44b3-9dac-31232337d29c", "nome": "[TESTE] Óleo de soja 900 ml", "ativo": true, "unidade": "frasco", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
74	funcionarios	a3873a03-1e17-48da-9ec5-005f2e8f5727	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a3873a03-1e17-48da-9ec5-005f2e8f5727", "nome": "Maria Helena de Jesus Pereira", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
75	funcionarios	4afc21ae-5b46-41a4-8298-ed52134ca243	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "4afc21ae-5b46-41a4-8298-ed52134ca243", "nome": "Maria Júlia Santana de Souza Campos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
76	funcionarios	876d0ec9-a964-42bd-b93b-7c16be760470	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "876d0ec9-a964-42bd-b93b-7c16be760470", "nome": "Maria Letícia Caçula da Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
77	funcionarios	f1b6db65-1947-443b-afa8-cfaa9d77e525	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "f1b6db65-1947-443b-afa8-cfaa9d77e525", "nome": "Maria Pereira Costa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
78	funcionarios	7d0e0c55-1fbc-4862-950f-f6555238169e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "7d0e0c55-1fbc-4862-950f-f6555238169e", "nome": "Maura Pereira da Silva", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
79	funcionarios	b1534e85-2081-4f9b-bce8-9872c05ddc29	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b1534e85-2081-4f9b-bce8-9872c05ddc29", "nome": "Milene dos Santos", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
80	funcionarios	c0ed2ce8-6187-48ed-892f-3a72839e698e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "c0ed2ce8-6187-48ed-892f-3a72839e698e", "nome": "Mirian Matias Rosa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
81	funcionarios	65be7ee8-127e-4afc-8736-c53872ed371d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "65be7ee8-127e-4afc-8736-c53872ed371d", "nome": "Munique Mendes Ferreira", "ativo": true, "funcao": "Professora de Educação Física", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
82	funcionarios	449bbc3b-36f3-4516-a515-e505f264cddc	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "449bbc3b-36f3-4516-a515-e505f264cddc", "nome": "Núbia Caroline Simões", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
83	funcionarios	ca82cab0-1253-45ef-9a67-8fb28313c0cb	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "ca82cab0-1253-45ef-9a67-8fb28313c0cb", "nome": "Renato Oliveira Silva", "ativo": true, "funcao": "Professor de Educação Física", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
84	funcionarios	32c809ea-49b8-4f37-8baa-99f59965fed3	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "32c809ea-49b8-4f37-8baa-99f59965fed3", "nome": "Rosa Maria de Jesus", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
85	funcionarios	585a76a5-30ad-4a9c-9696-319764c5959e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "585a76a5-30ad-4a9c-9696-319764c5959e", "nome": "Rosilene Soares Rodrigues Moreira", "ativo": true, "funcao": "Auxiliar de Secretaria e Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
86	funcionarios	13995f76-1868-436d-8da8-ac898cdcd271	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "13995f76-1868-436d-8da8-ac898cdcd271", "nome": "Sandra Izabel Dias", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
87	funcionarios	705a03c2-347a-40b1-9acd-a82062dfa15a	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "705a03c2-347a-40b1-9acd-a82062dfa15a", "nome": "Sandra Maria da Cruz", "ativo": true, "funcao": "Servente Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
88	funcionarios	73841752-84de-48fe-bb71-8dc5c38a12a4	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "73841752-84de-48fe-bb71-8dc5c38a12a4", "nome": "Sirlene Aparecida Ferreira Lima", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
89	funcionarios	a3d21f0b-fc28-4962-850a-bdc46826575a	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a3d21f0b-fc28-4962-850a-bdc46826575a", "nome": "Stephen Dias Barreto", "ativo": true, "funcao": "Diretor", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
90	funcionarios	059586c0-19bb-44b7-b902-69328524a12b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "059586c0-19bb-44b7-b902-69328524a12b", "nome": "Thalita Franco da Silva", "ativo": true, "funcao": "Monitor Escolar", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
91	funcionarios	994fdd17-8b57-4ee2-9ea1-6a801fc49b44	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "994fdd17-8b57-4ee2-9ea1-6a801fc49b44", "nome": "Vailson Gomes dos Santos", "ativo": true, "funcao": "Professor de Educação Física", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
92	funcionarios	33896730-5446-424f-aec9-c31bec1f1a2f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "33896730-5446-424f-aec9-c31bec1f1a2f", "nome": "Vilma Gomes da Costa", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
93	funcionarios	ef452763-f813-4cea-bd39-d569af0bc74e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "ef452763-f813-4cea-bd39-d569af0bc74e", "nome": "Zenesina Rodrigues Rosa", "ativo": true, "funcao": "Monitora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
94	funcionarios	f11038b7-e626-43a5-bdd0-dc47e8f33a9c	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "f11038b7-e626-43a5-bdd0-dc47e8f33a9c", "nome": "Zilda da Cruz Santos", "ativo": true, "funcao": "Professora", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
95	funcionarios	790a55c1-e0a1-488b-afc6-90e2501280bb	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "790a55c1-e0a1-488b-afc6-90e2501280bb", "nome": "Luthyeny", "ativo": true, "funcao": "Auxiliar de Secretaria", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
96	itens	0e0acd8d-0d61-4311-adda-c432308a5cab	INSERT	\N	\N	{"id": "0e0acd8d-0d61-4311-adda-c432308a5cab", "nome": "[TESTE] Arroz agulhinha 5 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
97	itens	1be52709-7e90-4121-8651-f75b19778bdf	INSERT	\N	\N	{"id": "1be52709-7e90-4121-8651-f75b19778bdf", "nome": "[TESTE] Feijão carioca 1 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
99	itens	43482f40-0411-4d11-a742-1a272940521d	INSERT	\N	\N	{"id": "43482f40-0411-4d11-a742-1a272940521d", "nome": "[TESTE] Macarrão espaguete 500 g", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
100	itens	241b4ad5-7a60-4f73-b790-2b7e866e4e41	INSERT	\N	\N	{"id": "241b4ad5-7a60-4f73-b790-2b7e866e4e41", "nome": "[TESTE] Leite integral 1 L", "ativo": true, "unidade": "caixa", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
101	itens	e2dcc0e3-b729-40f0-9fd3-450bc0f6c306	INSERT	\N	\N	{"id": "e2dcc0e3-b729-40f0-9fd3-450bc0f6c306", "nome": "[TESTE] Açúcar cristal 1 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
102	itens	e47a2a7b-4b58-4266-a2e4-7a0239a66bf5	INSERT	\N	\N	{"id": "e47a2a7b-4b58-4266-a2e4-7a0239a66bf5", "nome": "[TESTE] Farinha de mandioca 1 kg", "ativo": true, "unidade": "pacote", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
103	itens	eefc4925-9a77-466b-922a-67125f63f400	INSERT	\N	\N	{"id": "eefc4925-9a77-466b-922a-67125f63f400", "nome": "[TESTE] Carne bovina moída", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
104	itens	8d772e84-c9f1-45bc-a189-6ead9245a8ef	INSERT	\N	\N	{"id": "8d772e84-c9f1-45bc-a189-6ead9245a8ef", "nome": "[TESTE] Frango congelado", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
105	itens	f09a428f-85b6-4be6-982e-20ad2e1a1f72	INSERT	\N	\N	{"id": "f09a428f-85b6-4be6-982e-20ad2e1a1f72", "nome": "[TESTE] Detergente 500 ml", "ativo": true, "unidade": "frasco", "categoria": "limpeza", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
106	itens	cb5460ba-fd02-498c-a504-afe3104006f3	INSERT	\N	\N	{"id": "cb5460ba-fd02-498c-a504-afe3104006f3", "nome": "[TESTE] Água sanitária 2 L", "ativo": true, "unidade": "frasco", "categoria": "limpeza", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
107	itens	2dc3fe7c-3080-464c-b2b1-ece54ab08798	INSERT	\N	\N	{"id": "2dc3fe7c-3080-464c-b2b1-ece54ab08798", "nome": "[TESTE] Desinfetante 2 L", "ativo": true, "unidade": "frasco", "categoria": "limpeza", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
108	itens	a9a8e0d4-a524-4dad-90d9-a4b6084ea31b	INSERT	\N	\N	{"id": "a9a8e0d4-a524-4dad-90d9-a4b6084ea31b", "nome": "[TESTE] Papel higiênico (4 rolos)", "ativo": true, "unidade": "pacote", "categoria": "limpeza", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
109	itens	7b23423c-5d3d-440b-aa6b-b9dc191ca636	INSERT	\N	\N	{"id": "7b23423c-5d3d-440b-aa6b-b9dc191ca636", "nome": "[TESTE] Sabão em barra", "ativo": true, "unidade": "unidade", "categoria": "limpeza", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
110	itens	3962f8d7-73f2-40ab-8f13-2dbfa34253bb	INSERT	\N	\N	{"id": "3962f8d7-73f2-40ab-8f13-2dbfa34253bb", "nome": "[TESTE] Caderno brochura 80 folhas", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
111	itens	8ded649d-8767-45d5-b19d-9227de50a29a	INSERT	\N	\N	{"id": "8ded649d-8767-45d5-b19d-9227de50a29a", "nome": "[TESTE] Lápis preto", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
112	itens	4445e06e-0568-45cd-9f93-b16a64c34a25	INSERT	\N	\N	{"id": "4445e06e-0568-45cd-9f93-b16a64c34a25", "nome": "[TESTE] Papel sulfite A4", "ativo": true, "unidade": "resma", "categoria": "pedagogico", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
113	itens	f0256402-4f40-4789-ac72-2d257cbf402d	INSERT	\N	\N	{"id": "f0256402-4f40-4789-ac72-2d257cbf402d", "nome": "[TESTE] Giz branco", "ativo": true, "unidade": "caixa", "categoria": "pedagogico", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
114	itens	f1afa72f-dfc5-4f00-90b5-aae8f9e877eb	INSERT	\N	\N	{"id": "f1afa72f-dfc5-4f00-90b5-aae8f9e877eb", "nome": "[TESTE] Cola branca 90 g", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
115	itens	a29cf581-ecae-4d26-98da-877c95a5700f	INSERT	\N	\N	{"id": "a29cf581-ecae-4d26-98da-877c95a5700f", "nome": "[TESTE] Tinta guache", "ativo": true, "unidade": "unidade", "categoria": "pedagogico", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
116	itens	69a92d13-9fc0-4208-93ef-f6814a35d7a9	INSERT	\N	\N	{"id": "69a92d13-9fc0-4208-93ef-f6814a35d7a9", "nome": "[TESTE] Cartucho de tinta", "ativo": true, "unidade": "unidade", "categoria": "uso_secretaria_escola", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
117	itens	8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	INSERT	\N	\N	{"id": "8bbd0b21-1cc5-4d94-af96-2b4d74d89f55", "nome": "[TESTE] Banana prata", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
118	itens	5fe6f634-696d-413f-9587-185f5b7e933f	INSERT	\N	\N	{"id": "5fe6f634-696d-413f-9587-185f5b7e933f", "nome": "[TESTE] Maçã", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
119	itens	12e4cda9-f11a-4297-86d5-c39d1472cec2	INSERT	\N	\N	{"id": "12e4cda9-f11a-4297-86d5-c39d1472cec2", "nome": "[TESTE] Laranja", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
120	itens	cde618d3-f60c-425c-9227-17ef730a27d4	INSERT	\N	\N	{"id": "cde618d3-f60c-425c-9227-17ef730a27d4", "nome": "[TESTE] Mamão formosa", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
121	itens	efca7cb8-cb9d-4adb-ac95-e4e203cc4944	INSERT	\N	\N	{"id": "efca7cb8-cb9d-4adb-ac95-e4e203cc4944", "nome": "[TESTE] Melancia", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
122	itens	a4513b95-6dc6-45f8-90fe-5bdf3eaf3c88	INSERT	\N	\N	{"id": "a4513b95-6dc6-45f8-90fe-5bdf3eaf3c88", "nome": "[TESTE] Abacaxi", "ativo": true, "unidade": "unidade", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
123	itens	adee86d3-948b-43a4-a230-b0c195b48330	INSERT	\N	\N	{"id": "adee86d3-948b-43a4-a230-b0c195b48330", "nome": "[TESTE] Tomate", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
124	itens	565c2441-7f0a-4d42-8649-947e4f599764	INSERT	\N	\N	{"id": "565c2441-7f0a-4d42-8649-947e4f599764", "nome": "[TESTE] Cebola", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
125	itens	1804a74e-e0a9-458e-b609-6a8d8b1937db	INSERT	\N	\N	{"id": "1804a74e-e0a9-458e-b609-6a8d8b1937db", "nome": "[TESTE] Batata inglesa", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
126	itens	c2c6fea1-8f6c-43d7-bc73-8fe51998dd10	INSERT	\N	\N	{"id": "c2c6fea1-8f6c-43d7-bc73-8fe51998dd10", "nome": "[TESTE] Cenoura", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
127	itens	d36f6093-7855-4c53-bf56-1292c5870c5d	INSERT	\N	\N	{"id": "d36f6093-7855-4c53-bf56-1292c5870c5d", "nome": "[TESTE] Abóbora", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
128	itens	a7975348-067a-4f52-aadf-bc2bb7951ee8	INSERT	\N	\N	{"id": "a7975348-067a-4f52-aadf-bc2bb7951ee8", "nome": "[TESTE] Chuchu", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
129	itens	65bbcce4-ede9-4e74-ae82-fc692cf49809	INSERT	\N	\N	{"id": "65bbcce4-ede9-4e74-ae82-fc692cf49809", "nome": "[TESTE] Mandioca", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
130	itens	72eb2d30-2455-4b48-9a83-10320280a085	INSERT	\N	\N	{"id": "72eb2d30-2455-4b48-9a83-10320280a085", "nome": "[TESTE] Repolho", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
131	itens	bbe100de-5790-4844-9055-fb31eec5eec0	INSERT	\N	\N	{"id": "bbe100de-5790-4844-9055-fb31eec5eec0", "nome": "[TESTE] Alface", "ativo": true, "unidade": "maço", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
132	itens	30948562-c60c-49f3-b0e0-cafdb074dc03	INSERT	\N	\N	{"id": "30948562-c60c-49f3-b0e0-cafdb074dc03", "nome": "[TESTE] Couve", "ativo": true, "unidade": "maço", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
133	itens	5d468023-5651-4363-be9b-ed4a5811957a	INSERT	\N	\N	{"id": "5d468023-5651-4363-be9b-ed4a5811957a", "nome": "[TESTE] Cheiro-verde", "ativo": true, "unidade": "maço", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
134	itens	5fcd6c51-3fd0-484b-9968-c7d4c6841a55	INSERT	\N	\N	{"id": "5fcd6c51-3fd0-484b-9968-c7d4c6841a55", "nome": "[TESTE] Quiabo", "ativo": true, "unidade": "kg", "categoria": "alimentacao", "criado_em": "2026-12-13T04:18:14.980848+00:00"}	\N	2026-12-13 04:18:14.980848+00
135	usuarios	f6b2cb67-cb60-41fe-b87a-fb74dc731894	INSERT	\N	\N	{"id": "f6b2cb67-cb60-41fe-b87a-fb74dc731894", "nome": "Thalia (teste)", "ativo": true, "numero": "99990001", "perfil": "secretaria", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": null}	\N	2026-12-13 04:18:14.980848+00
136	usuarios	55ed247b-025c-4391-9fe8-de0d98a90397	INSERT	\N	\N	{"id": "55ed247b-025c-4391-9fe8-de0d98a90397", "nome": "Franh (teste)", "ativo": true, "numero": "99990002", "perfil": "nutricionista", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": null}	\N	2026-12-13 04:18:14.980848+00
137	usuarios	41151c7c-c2ee-4fb6-8708-f9302ec2add5	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "41151c7c-c2ee-4fb6-8708-f9302ec2add5", "nome": "Direção (teste)", "ativo": true, "numero": "99990003", "perfil": "direcao", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
138	usuarios	ca2555fb-a34a-42cb-b4d4-9c73b0faf70a	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "ca2555fb-a34a-42cb-b4d4-9c73b0faf70a", "nome": "Vice-direção (teste)", "ativo": true, "numero": "99990004", "perfil": "vice_direcao", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
139	usuarios	da914117-2af9-4dc7-8ee2-1cd9602bacdc	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "da914117-2af9-4dc7-8ee2-1cd9602bacdc", "nome": "Auxiliar de secretaria (teste)", "ativo": true, "numero": "99990005", "perfil": "auxiliar_secretaria", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
140	usuarios	7e6ac24a-a8bc-4add-beb0-d89b2c755346	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "7e6ac24a-a8bc-4add-beb0-d89b2c755346", "nome": "Merendeira (teste)", "ativo": true, "numero": "99990006", "perfil": "merendeira", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
141	usuarios	aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "nome": "Auxiliar de biblioteca (teste)", "ativo": true, "numero": "99990007", "perfil": "auxiliar_biblioteca", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
142	usuarios	11368d91-5a8b-448e-8e02-2a098836d5e2	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "11368d91-5a8b-448e-8e02-2a098836d5e2", "nome": "Bibliotecário(a) (teste)", "ativo": true, "numero": "99990008", "perfil": "bibliotecario", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c"}	\N	2026-12-13 04:18:14.980848+00
143	limites_estoque	b9d0fb81-344a-44b4-bf98-9dc5cc254ab7	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b9d0fb81-344a-44b4-bf98-9dc5cc254ab7", "item_id": "0e0acd8d-0d61-4311-adda-c432308a5cab", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 50.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
144	limites_estoque	166e5316-8693-4883-ab7d-2102a9d1d9bb	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "166e5316-8693-4883-ab7d-2102a9d1d9bb", "item_id": "1be52709-7e90-4121-8651-f75b19778bdf", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 40.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
145	limites_estoque	6815f9fd-af54-4fbd-bbd7-714112343aa2	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "6815f9fd-af54-4fbd-bbd7-714112343aa2", "item_id": "888d6fe0-9958-44b3-9dac-31232337d29c", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 33.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
146	limites_estoque	93964f08-f7b5-4afe-af77-80e2f0d34463	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "93964f08-f7b5-4afe-af77-80e2f0d34463", "item_id": "43482f40-0411-4d11-a742-1a272940521d", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 50.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
147	limites_estoque	b106c757-ea8f-4565-9b87-15eabfacd358	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b106c757-ea8f-4565-9b87-15eabfacd358", "item_id": "241b4ad5-7a60-4f73-b790-2b7e866e4e41", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 40.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
148	limites_estoque	25f4a187-086e-46ae-b544-7bd15b7db14d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "25f4a187-086e-46ae-b544-7bd15b7db14d", "item_id": "e2dcc0e3-b729-40f0-9fd3-450bc0f6c306", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 26.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
149	limites_estoque	0148b810-2b53-4209-a999-2736413afde9	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0148b810-2b53-4209-a999-2736413afde9", "item_id": "e47a2a7b-4b58-4266-a2e4-7a0239a66bf5", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 16.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
150	limites_estoque	76c5d48a-d12e-4a06-ac8d-683d3b8a7e66	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "76c5d48a-d12e-4a06-ac8d-683d3b8a7e66", "item_id": "eefc4925-9a77-466b-922a-67125f63f400", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
151	limites_estoque	43c385a2-2231-4408-9665-078a49083a6e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "43c385a2-2231-4408-9665-078a49083a6e", "item_id": "8d772e84-c9f1-45bc-a189-6ead9245a8ef", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
152	limites_estoque	6f903449-0780-4741-9ca9-df3615fa3dd6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "6f903449-0780-4741-9ca9-df3615fa3dd6", "item_id": "f09a428f-85b6-4be6-982e-20ad2e1a1f72", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 26.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
153	limites_estoque	9596ad1f-29be-4d8f-b2c7-d81aa42228ee	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "9596ad1f-29be-4d8f-b2c7-d81aa42228ee", "item_id": "cb5460ba-fd02-498c-a504-afe3104006f3", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
154	limites_estoque	9cd302a4-4044-4cc1-802b-e49f0517adf5	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "9cd302a4-4044-4cc1-802b-e49f0517adf5", "item_id": "2dc3fe7c-3080-464c-b2b1-ece54ab08798", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
155	limites_estoque	4ce6b27b-3292-4381-b907-939bfb462b99	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "4ce6b27b-3292-4381-b907-939bfb462b99", "item_id": "a9a8e0d4-a524-4dad-90d9-a4b6084ea31b", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 33.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
156	limites_estoque	73b20daf-f520-4228-962e-9a881ef8cdef	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "73b20daf-f520-4228-962e-9a881ef8cdef", "item_id": "7b23423c-5d3d-440b-aa6b-b9dc191ca636", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 33.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
157	limites_estoque	4bd758ad-7336-4db2-b32e-03ef90c52d18	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "4bd758ad-7336-4db2-b32e-03ef90c52d18", "item_id": "3962f8d7-73f2-40ab-8f13-2dbfa34253bb", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 133.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
158	limites_estoque	53d2648f-1539-478e-b160-c68f0d3b8ffc	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "53d2648f-1539-478e-b160-c68f0d3b8ffc", "item_id": "8ded649d-8767-45d5-b19d-9227de50a29a", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 333.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
159	limites_estoque	6f29763b-592c-47fa-8a8d-04ea57f44991	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "6f29763b-592c-47fa-8a8d-04ea57f44991", "item_id": "4445e06e-0568-45cd-9f93-b16a64c34a25", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 33.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
160	limites_estoque	b175dd7b-e04a-4b4d-8101-cc252ac5d25b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b175dd7b-e04a-4b4d-8101-cc252ac5d25b", "item_id": "f0256402-4f40-4789-ac72-2d257cbf402d", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 13.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
161	limites_estoque	0348d863-c3ca-48fd-8c2e-a8891f9cd04b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0348d863-c3ca-48fd-8c2e-a8891f9cd04b", "item_id": "f1afa72f-dfc5-4f00-90b5-aae8f9e877eb", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 66.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
162	limites_estoque	79888e5e-41ed-433c-be7f-0abdfb746909	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "79888e5e-41ed-433c-be7f-0abdfb746909", "item_id": "a29cf581-ecae-4d26-98da-877c95a5700f", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 66.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
163	limites_estoque	24d69544-7c16-4b90-9167-eb3ab07cb8a8	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "24d69544-7c16-4b90-9167-eb3ab07cb8a8", "item_id": "69a92d13-9fc0-4208-93ef-f6814a35d7a9", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 6.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
164	limites_estoque	7a4d8e9b-11e4-4eb5-8846-3e2acbb8ab9b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "7a4d8e9b-11e4-4eb5-8846-3e2acbb8ab9b", "item_id": "8bbd0b21-1cc5-4d94-af96-2b4d74d89f55", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 33.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
165	limites_estoque	0f50424e-c376-4f50-adf5-0d9b02198b2f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0f50424e-c376-4f50-adf5-0d9b02198b2f", "item_id": "5fe6f634-696d-413f-9587-185f5b7e933f", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 26.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
166	limites_estoque	76935aae-625b-4ab0-90fa-cf56021ba598	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "76935aae-625b-4ab0-90fa-cf56021ba598", "item_id": "12e4cda9-f11a-4297-86d5-c39d1472cec2", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 33.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
167	limites_estoque	d573d350-30a1-4a66-8389-26c8639e4852	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "d573d350-30a1-4a66-8389-26c8639e4852", "item_id": "cde618d3-f60c-425c-9227-17ef730a27d4", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
168	limites_estoque	d9aeb5e8-d856-42c4-b20c-d77a77f80a95	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "d9aeb5e8-d856-42c4-b20c-d77a77f80a95", "item_id": "efca7cb8-cb9d-4adb-ac95-e4e203cc4944", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 26.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
169	limites_estoque	5fb94c1c-8a84-4554-a35c-dae0b4b10487	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "5fb94c1c-8a84-4554-a35c-dae0b4b10487", "item_id": "a4513b95-6dc6-45f8-90fe-5bdf3eaf3c88", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 13.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
170	limites_estoque	2ea44658-d1c2-434c-b455-400d4e8ef70f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "2ea44658-d1c2-434c-b455-400d4e8ef70f", "item_id": "adee86d3-948b-43a4-a230-b0c195b48330", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
171	limites_estoque	a4650327-d583-49e7-ac63-372ea240b360	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a4650327-d583-49e7-ac63-372ea240b360", "item_id": "565c2441-7f0a-4d42-8649-947e4f599764", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 16.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
172	limites_estoque	d2c56ce9-7db1-4a45-bf3c-c5efd9058f83	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "d2c56ce9-7db1-4a45-bf3c-c5efd9058f83", "item_id": "1804a74e-e0a9-458e-b609-6a8d8b1937db", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 26.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
173	limites_estoque	98fdb311-f6f6-4c12-9dfb-4568c03f8d7d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "98fdb311-f6f6-4c12-9dfb-4568c03f8d7d", "item_id": "c2c6fea1-8f6c-43d7-bc73-8fe51998dd10", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 16.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
174	limites_estoque	d5c189b6-8feb-4f81-ad34-29e2399f10ea	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "d5c189b6-8feb-4f81-ad34-29e2399f10ea", "item_id": "d36f6093-7855-4c53-bf56-1292c5870c5d", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 16.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
175	limites_estoque	125f4805-fd06-4dff-adf3-453423281849	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "125f4805-fd06-4dff-adf3-453423281849", "item_id": "a7975348-067a-4f52-aadf-bc2bb7951ee8", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 13.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
176	limites_estoque	daf6ddf6-3e59-4301-a7b0-8c0810a768c6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "daf6ddf6-3e59-4301-a7b0-8c0810a768c6", "item_id": "65bbcce4-ede9-4e74-ae82-fc692cf49809", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 16.700, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
177	limites_estoque	0ada3ad6-6162-44f1-bd19-28b0a06d97ee	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0ada3ad6-6162-44f1-bd19-28b0a06d97ee", "item_id": "72eb2d30-2455-4b48-9a83-10320280a085", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 13.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
178	limites_estoque	1dadc6eb-98d0-4ea9-8af2-b540bde37866	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "1dadc6eb-98d0-4ea9-8af2-b540bde37866", "item_id": "bbe100de-5790-4844-9055-fb31eec5eec0", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
179	limites_estoque	a050ee34-5501-43d7-b3e1-fbeedab1efe0	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a050ee34-5501-43d7-b3e1-fbeedab1efe0", "item_id": "30948562-c60c-49f3-b0e0-cafdb074dc03", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 20.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
180	limites_estoque	de0edaac-9711-4515-9f70-74855e5ef2eb	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "de0edaac-9711-4515-9f70-74855e5ef2eb", "item_id": "5d468023-5651-4363-be9b-ed4a5811957a", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 13.300, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
181	limites_estoque	407e8514-4d4c-42da-b3ee-8f6be405daec	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "407e8514-4d4c-42da-b3ee-8f6be405daec", "item_id": "5fcd6c51-3fd0-484b-9968-c7d4c6841a55", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "referencia": 10.000, "atualizado_em": "2026-12-13T04:18:14.980848+00:00", "percentual_alerta": 30.00}	\N	2026-12-13 04:18:14.980848+00
182	remessas	28b896cd-3fdc-404a-9b29-5ed7170665e0	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "28b896cd-3fdc-404a-9b29-5ed7170665e0", "numero": 1, "origem": "remessa", "recurso": "PNAE", "situacao": "recebida", "criada_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "nota_path": null, "observacao": "[TESTE] R-0011", "recebida_em": "2026-12-06T04:18:14.980848+00:00", "validada_em": null, "acompanhante": "Funcionário de exemplo", "data_remessa": "2026-12-05", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": "41151c7c-c2ee-4fb6-8708-f9302ec2add5", "validada_por": null, "recurso_outro": null, "cadastrada_por": "f6b2cb67-cb60-41fe-b87a-fb74dc731894", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 04:18:14.980848+00
183	remessa_itens	559e8cac-77cf-49d5-9b33-2459b4c396ee	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "559e8cac-77cf-49d5-9b33-2459b4c396ee", "motivo": null, "item_id": "0e0acd8d-0d61-4311-adda-c432308a5cab", "sala_id": "2adce735-abb0-4d8f-91ad-628cbf75c569", "situacao": "recebido", "remessa_id": "28b896cd-3fdc-404a-9b29-5ed7170665e0", "qtd_enviada": 30.000, "qtd_recebida": 30.000, "qtd_enviada_original": 30.000}	\N	2026-12-13 04:18:14.980848+00
184	remessa_itens	a759c7d4-c979-4baa-b985-8f4781a1f2b3	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a759c7d4-c979-4baa-b985-8f4781a1f2b3", "motivo": null, "item_id": "43482f40-0411-4d11-a742-1a272940521d", "sala_id": "2adce735-abb0-4d8f-91ad-628cbf75c569", "situacao": "recebido", "remessa_id": "28b896cd-3fdc-404a-9b29-5ed7170665e0", "qtd_enviada": 24.000, "qtd_recebida": 24.000, "qtd_enviada_original": 24.000}	\N	2026-12-13 04:18:14.980848+00
185	remessa_itens	db35ca01-7bfe-46c0-ab4f-291998ec1b2a	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "db35ca01-7bfe-46c0-ab4f-291998ec1b2a", "motivo": null, "item_id": "e47a2a7b-4b58-4266-a2e4-7a0239a66bf5", "sala_id": "2adce735-abb0-4d8f-91ad-628cbf75c569", "situacao": "recebido", "remessa_id": "28b896cd-3fdc-404a-9b29-5ed7170665e0", "qtd_enviada": 12.000, "qtd_recebida": 12.000, "qtd_enviada_original": 12.000}	\N	2026-12-13 04:18:14.980848+00
186	remessas	982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab", "numero": 2, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "recebida_com_diferenca", "criada_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "nota_path": null, "observacao": "[TESTE] R-0012", "recebida_em": "2026-12-06T04:18:14.980848+00:00", "validada_em": null, "acompanhante": "Funcionário de exemplo", "data_remessa": "2026-12-05", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": "41151c7c-c2ee-4fb6-8708-f9302ec2add5", "validada_por": null, "recurso_outro": null, "cadastrada_por": "f6b2cb67-cb60-41fe-b87a-fb74dc731894", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 04:18:14.980848+00
187	remessa_itens	d921b4a3-5773-4c16-b8b1-c4b1ab7ab4b2	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "d921b4a3-5773-4c16-b8b1-c4b1ab7ab4b2", "motivo": null, "item_id": "1be52709-7e90-4121-8651-f75b19778bdf", "sala_id": "2adce735-abb0-4d8f-91ad-628cbf75c569", "situacao": "recebido", "remessa_id": "982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab", "qtd_enviada": 20.000, "qtd_recebida": 16.000, "qtd_enviada_original": 20.000}	\N	2026-12-13 04:18:14.980848+00
188	remessa_itens	42e2cd58-285a-4d3a-ba74-f80ea26acc3d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "42e2cd58-285a-4d3a-ba74-f80ea26acc3d", "motivo": null, "item_id": "f09a428f-85b6-4be6-982e-20ad2e1a1f72", "sala_id": "0f2aab08-b4fd-44c4-807a-f3e5273f5507", "situacao": "recebido", "remessa_id": "982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab", "qtd_enviada": 12.000, "qtd_recebida": 12.000, "qtd_enviada_original": 12.000}	\N	2026-12-13 04:18:14.980848+00
189	remessas	58f741ae-b102-408b-bb22-468aa215717f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "58f741ae-b102-408b-bb22-468aa215717f", "numero": 3, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "nota_path": null, "observacao": "[TESTE] R-0014", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-11", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": null, "validada_por": null, "recurso_outro": null, "cadastrada_por": "f6b2cb67-cb60-41fe-b87a-fb74dc731894", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 04:18:14.980848+00
190	remessa_itens	02da3ce4-f207-417b-9624-b6a1c3fc737f	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "02da3ce4-f207-417b-9624-b6a1c3fc737f", "motivo": null, "item_id": "0e0acd8d-0d61-4311-adda-c432308a5cab", "sala_id": null, "situacao": "pendente", "remessa_id": "58f741ae-b102-408b-bb22-468aa215717f", "qtd_enviada": 20.000, "qtd_recebida": null, "qtd_enviada_original": 20.000}	\N	2026-12-13 04:18:14.980848+00
191	remessa_itens	48bc54c0-cf1e-4b56-82f3-e1aab5900524	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "48bc54c0-cf1e-4b56-82f3-e1aab5900524", "motivo": null, "item_id": "1be52709-7e90-4121-8651-f75b19778bdf", "sala_id": null, "situacao": "pendente", "remessa_id": "58f741ae-b102-408b-bb22-468aa215717f", "qtd_enviada": 24.000, "qtd_recebida": null, "qtd_enviada_original": 24.000}	\N	2026-12-13 04:18:14.980848+00
192	remessa_itens	000d0e30-4c83-4860-87a9-6136d7cbbff0	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "000d0e30-4c83-4860-87a9-6136d7cbbff0", "motivo": null, "item_id": "888d6fe0-9958-44b3-9dac-31232337d29c", "sala_id": null, "situacao": "pendente", "remessa_id": "58f741ae-b102-408b-bb22-468aa215717f", "qtd_enviada": 12.000, "qtd_recebida": null, "qtd_enviada_original": 12.000}	\N	2026-12-13 04:18:14.980848+00
193	remessa_itens	063284fe-f5c1-4444-bdc8-9dfd65aebd62	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "063284fe-f5c1-4444-bdc8-9dfd65aebd62", "motivo": null, "item_id": "241b4ad5-7a60-4f73-b790-2b7e866e4e41", "sala_id": null, "situacao": "pendente", "remessa_id": "58f741ae-b102-408b-bb22-468aa215717f", "qtd_enviada": 24.000, "qtd_recebida": null, "qtd_enviada_original": 24.000}	\N	2026-12-13 04:18:14.980848+00
194	remessa_itens	ac862865-9a87-44a6-b666-c4458457b9ee	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "ac862865-9a87-44a6-b666-c4458457b9ee", "motivo": null, "item_id": "f09a428f-85b6-4be6-982e-20ad2e1a1f72", "sala_id": null, "situacao": "pendente", "remessa_id": "58f741ae-b102-408b-bb22-468aa215717f", "qtd_enviada": 18.000, "qtd_recebida": null, "qtd_enviada_original": 18.000}	\N	2026-12-13 04:18:14.980848+00
195	remessa_itens	2f3d9efb-dcd3-4ca9-802f-9afa230cfc7e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "2f3d9efb-dcd3-4ca9-802f-9afa230cfc7e", "motivo": null, "item_id": "f1afa72f-dfc5-4f00-90b5-aae8f9e877eb", "sala_id": null, "situacao": "pendente", "remessa_id": "58f741ae-b102-408b-bb22-468aa215717f", "qtd_enviada": 30.000, "qtd_recebida": null, "qtd_enviada_original": 30.000}	\N	2026-12-13 04:18:14.980848+00
196	remessas	3249f36b-e301-435f-a7a6-4a3c58b013c2	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "numero": 4, "origem": "remessa", "recurso": "recurso_proprio", "situacao": "pendente", "criada_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "nota_path": null, "observacao": "[TESTE] R-0016", "recebida_em": null, "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-12", "entregue_por": "Entregador de exemplo (teste)", "local_compra": "Fornecedor de exemplo (teste)", "recebida_por": null, "validada_por": null, "recurso_outro": null, "cadastrada_por": "f6b2cb67-cb60-41fe-b87a-fb74dc731894", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 04:18:14.980848+00
197	remessa_itens	c98ccd82-147f-4973-9b0a-7fd6c5909827	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "c98ccd82-147f-4973-9b0a-7fd6c5909827", "motivo": null, "item_id": "8bbd0b21-1cc5-4d94-af96-2b4d74d89f55", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 20.000, "qtd_recebida": null, "qtd_enviada_original": 20.000}	\N	2026-12-13 04:18:14.980848+00
198	remessa_itens	cf9b5dbe-9379-4407-86aa-c4db168804f6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "cf9b5dbe-9379-4407-86aa-c4db168804f6", "motivo": null, "item_id": "12e4cda9-f11a-4297-86d5-c39d1472cec2", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 30.000, "qtd_recebida": null, "qtd_enviada_original": 30.000}	\N	2026-12-13 04:18:14.980848+00
199	remessa_itens	18a375e6-dfba-449b-88ab-c7f77070c09d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "18a375e6-dfba-449b-88ab-c7f77070c09d", "motivo": null, "item_id": "efca7cb8-cb9d-4adb-ac95-e4e203cc4944", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 15.000, "qtd_recebida": null, "qtd_enviada_original": 15.000}	\N	2026-12-13 04:18:14.980848+00
200	remessa_itens	b7ab9731-aa10-49c7-9d28-d65dffa29dc1	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "b7ab9731-aa10-49c7-9d28-d65dffa29dc1", "motivo": null, "item_id": "adee86d3-948b-43a4-a230-b0c195b48330", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 12.000, "qtd_recebida": null, "qtd_enviada_original": 12.000}	\N	2026-12-13 04:18:14.980848+00
201	remessa_itens	74ab49b9-a5cc-470c-ae4c-aa723264d87d	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "74ab49b9-a5cc-470c-ae4c-aa723264d87d", "motivo": null, "item_id": "c2c6fea1-8f6c-43d7-bc73-8fe51998dd10", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 10.000, "qtd_recebida": null, "qtd_enviada_original": 10.000}	\N	2026-12-13 04:18:14.980848+00
202	remessa_itens	14a051cf-d2bf-408d-a383-e98e57143d4e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "14a051cf-d2bf-408d-a383-e98e57143d4e", "motivo": null, "item_id": "bbe100de-5790-4844-9055-fb31eec5eec0", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 12.000, "qtd_recebida": null, "qtd_enviada_original": 12.000}	\N	2026-12-13 04:18:14.980848+00
203	remessa_itens	bf1982e6-fbea-4da5-99e4-916c73aba4fe	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "bf1982e6-fbea-4da5-99e4-916c73aba4fe", "motivo": null, "item_id": "30948562-c60c-49f3-b0e0-cafdb074dc03", "sala_id": null, "situacao": "pendente", "remessa_id": "3249f36b-e301-435f-a7a6-4a3c58b013c2", "qtd_enviada": 15.000, "qtd_recebida": null, "qtd_enviada_original": 15.000}	\N	2026-12-13 04:18:14.980848+00
204	remessas	2e9d3e81-c161-49d4-a84c-f22350127936	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "2e9d3e81-c161-49d4-a84c-f22350127936", "numero": 5, "origem": "sem_remessa", "recurso": "recurso_proprio", "situacao": "recebida", "criada_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "nota_path": null, "observacao": "[TESTE] DOACAO", "recebida_em": "2026-12-08T04:18:14.980848+00:00", "validada_em": null, "acompanhante": null, "data_remessa": "2026-12-08", "entregue_por": "Doador de exemplo (teste)", "local_compra": "Doação (teste)", "recebida_por": "da914117-2af9-4dc7-8ee2-1cd9602bacdc", "validada_por": null, "recurso_outro": null, "cadastrada_por": "da914117-2af9-4dc7-8ee2-1cd9602bacdc", "nota_anexada_em": null, "cancelada_motivo": null, "nota_anexada_por": null}	\N	2026-12-13 04:18:14.980848+00
205	remessa_itens	cceac53f-16fd-4d97-a056-bb12309256b6	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "cceac53f-16fd-4d97-a056-bb12309256b6", "motivo": null, "item_id": "eefc4925-9a77-466b-922a-67125f63f400", "sala_id": "2adce735-abb0-4d8f-91ad-628cbf75c569", "situacao": "recebido", "remessa_id": "2e9d3e81-c161-49d4-a84c-f22350127936", "qtd_enviada": 10.000, "qtd_recebida": 10.000, "qtd_enviada_original": 10.000}	\N	2026-12-13 04:18:14.980848+00
206	livros	e695d8a4-0e48-4ad5-97bf-7814f20e9d0e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "e695d8a4-0e48-4ad5-97bf-7814f20e9d0e", "ativo": true, "autor": "Monteiro Lobato", "titulo": "Reinações de Narizinho", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 4, "codigo_barras": "7890000000011"}	\N	2026-12-13 04:18:14.980848+00
207	livros	0ac94e3c-616e-4d5f-8834-8000272adda0	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0ac94e3c-616e-4d5f-8834-8000272adda0", "ativo": true, "autor": "Joaquim Manuel de Macedo", "titulo": "A Moreninha", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000028"}	\N	2026-12-13 04:18:14.980848+00
208	livros	8868f247-4b5d-48f4-9d43-9bfcdd731404	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "8868f247-4b5d-48f4-9d43-9bfcdd731404", "ativo": true, "autor": "José de Alencar", "titulo": "Iracema", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000035"}	\N	2026-12-13 04:18:14.980848+00
209	livros	c467c8bc-6a78-4c9b-9042-9b83de2118de	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "c467c8bc-6a78-4c9b-9042-9b83de2118de", "ativo": true, "autor": "Machado de Assis", "titulo": "Dom Casmurro", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000042"}	\N	2026-12-13 04:18:14.980848+00
210	livros	2d07dcf2-f507-4fb5-990d-3d9e56e266f2	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "2d07dcf2-f507-4fb5-990d-3d9e56e266f2", "ativo": true, "autor": "Aluísio Azevedo", "titulo": "O Cortiço", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000059"}	\N	2026-12-13 04:18:14.980848+00
211	livros	080030ac-eb59-45c6-88ff-e25cecfcec00	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "080030ac-eb59-45c6-88ff-e25cecfcec00", "ativo": true, "autor": "Ziraldo", "titulo": "O Menino Maluquinho", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 2, "codigo_barras": "7890000000066"}	\N	2026-12-13 04:18:14.980848+00
212	livros	58bbba11-1ab3-47f8-8657-806ac3448c0b	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "58bbba11-1ab3-47f8-8657-806ac3448c0b", "ativo": true, "autor": "Graciliano Ramos", "titulo": "Vidas Secas", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000073"}	\N	2026-12-13 04:18:14.980848+00
213	livros	016ef98e-f9d9-45c8-acba-0038c2168a93	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "016ef98e-f9d9-45c8-acba-0038c2168a93", "ativo": true, "autor": "Ruth Rocha", "titulo": "Marcelo, Marmelo, Martelo", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 3, "codigo_barras": "7890000000080"}	\N	2026-12-13 04:18:14.980848+00
214	livros	66132023-c7e5-4aaf-b9e1-d08eeccc0cb7	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "66132023-c7e5-4aaf-b9e1-d08eeccc0cb7", "ativo": true, "autor": "Ana Maria Machado", "titulo": "Menina Bonita do Laço de Fita", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000097"}	\N	2026-12-13 04:18:14.980848+00
215	livros	802d8ea9-af18-404c-90a1-7d8065c6056a	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "802d8ea9-af18-404c-90a1-7d8065c6056a", "ativo": true, "autor": "Antoine de Saint-Exupéry", "titulo": "O Pequeno Príncipe", "assunto": "Literatura juvenil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000103"}	\N	2026-12-13 04:18:14.980848+00
216	livros	a9cab8ca-4c5d-4d73-a167-2921c40c4c68	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "a9cab8ca-4c5d-4d73-a167-2921c40c4c68", "ativo": true, "autor": "Chico Buarque", "titulo": "Chapeuzinho Amarelo", "assunto": "Literatura infantil", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000110"}	\N	2026-12-13 04:18:14.980848+00
217	livros	c133208a-3ea6-4fdc-9895-dc4709b50fee	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "c133208a-3ea6-4fdc-9895-dc4709b50fee", "ativo": true, "autor": "Machado de Assis", "titulo": "Memórias Póstumas de Brás Cubas", "assunto": "Romance e contos", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000127"}	\N	2026-12-13 04:18:14.980848+00
218	livros	0825da97-c0a9-4ba1-9b5c-ef689a591f9e	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "0825da97-c0a9-4ba1-9b5c-ef689a591f9e", "ativo": true, "autor": "Vários autores", "titulo": "Dicionário Escolar da Língua Portuguesa", "assunto": "Didático e consulta", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "7890000000134"}	\N	2026-12-13 04:18:14.980848+00
219	livros	7f92b72b-ba44-4d13-8199-fa7881b04276	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "7f92b72b-ba44-4d13-8199-fa7881b04276", "ativo": true, "autor": "Autor local", "titulo": "Contos Populares do Norte de Minas (exemplo, sem código de barras)", "assunto": "Outros", "editora": null, "capa_path": null, "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "criado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "exemplares": 1, "codigo_barras": "EMEAR-0001"}	\N	2026-12-13 04:18:14.980848+00
220	emprestimos	2686de91-7ac8-484f-8976-b2239674aea8	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "2686de91-7ac8-484f-8976-b2239674aea8", "ano": "4º ano", "turno": "Tarde", "livro_id": "016ef98e-f9d9-45c8-acba-0038c2168a93", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "professora": "Cláudia Cristina de Sousa Melo", "leitor_nome": "Pedro Henrique Lima", "leitor_tipo": "aluno", "prevista_em": "2026-12-18", "retirado_em": "2026-12-11", "devolvido_em": null, "devolvido_por": null, "registrado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d"}	\N	2026-12-13 04:18:14.980848+00
221	emprestimos	09206166-ef4e-4554-975b-9116f1bd05ee	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "09206166-ef4e-4554-975b-9116f1bd05ee", "ano": "5º ano", "turno": "Manhã", "livro_id": "080030ac-eb59-45c6-88ff-e25cecfcec00", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "professora": "Cláudia Cristina de Sousa Melo", "leitor_nome": "Mariana Souza Lima", "leitor_tipo": "aluno", "prevista_em": "2026-12-19", "retirado_em": "2026-12-12", "devolvido_em": null, "devolvido_por": null, "registrado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d"}	\N	2026-12-13 04:18:14.980848+00
222	emprestimos	dda9c845-3095-421f-846a-5a4e37e781c9	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "dda9c845-3095-421f-846a-5a4e37e781c9", "ano": "3º ano", "turno": "Manhã", "livro_id": "016ef98e-f9d9-45c8-acba-0038c2168a93", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "professora": "Amanda Ferreira Santos", "leitor_nome": "João Pedro Alves", "leitor_tipo": "aluno", "prevista_em": "2026-12-14", "retirado_em": "2026-12-07", "devolvido_em": null, "devolvido_por": null, "registrado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d"}	\N	2026-12-13 04:18:14.980848+00
223	emprestimos	39524256-fbcb-42e5-9468-e088f206d8fc	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "39524256-fbcb-42e5-9468-e088f206d8fc", "ano": "Educação infantil", "turno": "Tarde", "livro_id": "c467c8bc-6a78-4c9b-9042-9b83de2118de", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "professora": "Agatha Christie Simirames de Souza", "leitor_nome": "Maria Eduarda Costa", "leitor_tipo": "aluno", "prevista_em": "2026-12-09", "retirado_em": "2026-12-02", "devolvido_em": null, "devolvido_por": null, "registrado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d"}	\N	2026-12-13 04:18:14.980848+00
224	emprestimos	6f84111f-38cf-4ce7-aa9b-a5bb55ecfd77	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "6f84111f-38cf-4ce7-aa9b-a5bb55ecfd77", "ano": "4º ano", "turno": "Tarde", "livro_id": "8868f247-4b5d-48f4-9d43-9bfcdd731404", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "professora": "Amanda Ferreira Santos", "leitor_nome": "Maria Clara Dias", "leitor_tipo": "aluno", "prevista_em": "2026-11-25", "retirado_em": "2026-11-18", "devolvido_em": "2026-11-24", "devolvido_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "registrado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d"}	\N	2026-12-13 04:18:14.980848+00
225	emprestimos	3ca93780-5bf0-4193-b9f7-e5c86760fa44	INSERT	81752222-1619-4d1a-913c-d437948a6a7c	\N	{"id": "3ca93780-5bf0-4193-b9f7-e5c86760fa44", "ano": null, "turno": "Manhã", "livro_id": "58bbba11-1ab3-47f8-8657-806ac3448c0b", "criado_em": "2026-12-13T04:18:14.980848+00:00", "escola_id": "81752222-1619-4d1a-913c-d437948a6a7c", "professora": null, "leitor_nome": "Carlos Henrique (exemplo)", "leitor_tipo": "professor", "prevista_em": "2026-11-30", "retirado_em": "2026-11-23", "devolvido_em": "2026-11-28", "devolvido_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d", "registrado_por": "aeafb37d-db3c-43a7-9eaa-30dcb765ce7d"}	\N	2026-12-13 04:18:14.980848+00
226	livros	8699016f-e9fb-4f73-b56a-da207a6cc00a	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "8699016f-e9fb-4f73-b56a-da207a6cc00a", "ativo": true, "autor": "Aluísio Azevedo", "titulo": "O Cortiço", "assunto": "Romance e contos", "editora": null, "capa_path": "1bf17846-4c05-4e16-b89c-13c00f4040c1/722ce2b0-04d0-4665-916e-83be76a68a02.jpg", "criado_em": "2026-12-13T04:40:49.020494+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "criado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a", "exemplares": 1, "codigo_barras": "9788508040742"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 04:40:49.020494+00
227	emprestimos	4dbe17e1-8dd5-48ca-a1e2-37c71717977f	INSERT	1bf17846-4c05-4e16-b89c-13c00f4040c1	\N	{"id": "4dbe17e1-8dd5-48ca-a1e2-37c71717977f", "ano": "5º ano", "turno": "Integral", "livro_id": "8699016f-e9fb-4f73-b56a-da207a6cc00a", "criado_em": "2026-12-13T04:43:07.545884+00:00", "escola_id": "1bf17846-4c05-4e16-b89c-13c00f4040c1", "professora": "Mirian", "leitor_nome": "LUIS HENRIQUE", "leitor_tipo": "aluno", "prevista_em": "2026-12-20", "retirado_em": "2026-12-13", "devolvido_em": null, "devolvido_por": null, "registrado_por": "d726bb47-d58c-4720-b2a3-44fd5e8d156a"}	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 04:43:07.545884+00
228	escolas	21bf6222-635d-4b6d-9fdf-0d196af12976	INSERT	21bf6222-635d-4b6d-9fdf-0d196af12976	\N	{"id": "21bf6222-635d-4b6d-9fdf-0d196af12976", "nome": "Pequeno príncipe", "ativa": true, "criado_em": "2026-12-13T11:20:56.855569+00:00", "localidade": "Curral de Dentro"}	ebceeaa5-7690-41b2-822f-30e3765442af	2026-12-13 11:20:56.855569+00
229	funcionarios	15727fc4-837f-4d27-8b45-b31348131653	INSERT	21bf6222-635d-4b6d-9fdf-0d196af12976	\N	{"id": "15727fc4-837f-4d27-8b45-b31348131653", "nome": "PP", "ativo": true, "funcao": "direção", "criado_em": "2026-12-13T11:22:46.311721+00:00", "escola_id": "21bf6222-635d-4b6d-9fdf-0d196af12976"}	ebceeaa5-7690-41b2-822f-30e3765442af	2026-12-13 11:22:46.311721+00
230	usuarios	c5c84ee8-46b5-42a1-8d3c-be146c2873f8	INSERT	21bf6222-635d-4b6d-9fdf-0d196af12976	\N	{"id": "c5c84ee8-46b5-42a1-8d3c-be146c2873f8", "nome": "pp teste", "ativo": true, "numero": "12345678", "perfil": "direcao", "criado_em": "2026-12-13T11:41:59.458695+00:00", "escola_id": "21bf6222-635d-4b6d-9fdf-0d196af12976"}	\N	2026-12-13 11:41:59.458695+00
\.


--
-- Data for Name: remessa_itens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.remessa_itens (id, remessa_id, item_id, qtd_enviada, qtd_enviada_original, situacao, qtd_recebida, sala_id, motivo) FROM stdin;
559e8cac-77cf-49d5-9b33-2459b4c396ee	28b896cd-3fdc-404a-9b29-5ed7170665e0	0e0acd8d-0d61-4311-adda-c432308a5cab	30.000	30.000	recebido	30.000	2adce735-abb0-4d8f-91ad-628cbf75c569	\N
a759c7d4-c979-4baa-b985-8f4781a1f2b3	28b896cd-3fdc-404a-9b29-5ed7170665e0	43482f40-0411-4d11-a742-1a272940521d	24.000	24.000	recebido	24.000	2adce735-abb0-4d8f-91ad-628cbf75c569	\N
db35ca01-7bfe-46c0-ab4f-291998ec1b2a	28b896cd-3fdc-404a-9b29-5ed7170665e0	e47a2a7b-4b58-4266-a2e4-7a0239a66bf5	12.000	12.000	recebido	12.000	2adce735-abb0-4d8f-91ad-628cbf75c569	\N
d921b4a3-5773-4c16-b8b1-c4b1ab7ab4b2	982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	1be52709-7e90-4121-8651-f75b19778bdf	20.000	20.000	recebido	16.000	2adce735-abb0-4d8f-91ad-628cbf75c569	\N
42e2cd58-285a-4d3a-ba74-f80ea26acc3d	982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	f09a428f-85b6-4be6-982e-20ad2e1a1f72	12.000	12.000	recebido	12.000	0f2aab08-b4fd-44c4-807a-f3e5273f5507	\N
02da3ce4-f207-417b-9624-b6a1c3fc737f	58f741ae-b102-408b-bb22-468aa215717f	0e0acd8d-0d61-4311-adda-c432308a5cab	20.000	20.000	pendente	\N	\N	\N
48bc54c0-cf1e-4b56-82f3-e1aab5900524	58f741ae-b102-408b-bb22-468aa215717f	1be52709-7e90-4121-8651-f75b19778bdf	24.000	24.000	pendente	\N	\N	\N
000d0e30-4c83-4860-87a9-6136d7cbbff0	58f741ae-b102-408b-bb22-468aa215717f	888d6fe0-9958-44b3-9dac-31232337d29c	12.000	12.000	pendente	\N	\N	\N
063284fe-f5c1-4444-bdc8-9dfd65aebd62	58f741ae-b102-408b-bb22-468aa215717f	241b4ad5-7a60-4f73-b790-2b7e866e4e41	24.000	24.000	pendente	\N	\N	\N
ac862865-9a87-44a6-b666-c4458457b9ee	58f741ae-b102-408b-bb22-468aa215717f	f09a428f-85b6-4be6-982e-20ad2e1a1f72	18.000	18.000	pendente	\N	\N	\N
2f3d9efb-dcd3-4ca9-802f-9afa230cfc7e	58f741ae-b102-408b-bb22-468aa215717f	f1afa72f-dfc5-4f00-90b5-aae8f9e877eb	30.000	30.000	pendente	\N	\N	\N
c98ccd82-147f-4973-9b0a-7fd6c5909827	3249f36b-e301-435f-a7a6-4a3c58b013c2	8bbd0b21-1cc5-4d94-af96-2b4d74d89f55	20.000	20.000	pendente	\N	\N	\N
cf9b5dbe-9379-4407-86aa-c4db168804f6	3249f36b-e301-435f-a7a6-4a3c58b013c2	12e4cda9-f11a-4297-86d5-c39d1472cec2	30.000	30.000	pendente	\N	\N	\N
18a375e6-dfba-449b-88ab-c7f77070c09d	3249f36b-e301-435f-a7a6-4a3c58b013c2	efca7cb8-cb9d-4adb-ac95-e4e203cc4944	15.000	15.000	pendente	\N	\N	\N
b7ab9731-aa10-49c7-9d28-d65dffa29dc1	3249f36b-e301-435f-a7a6-4a3c58b013c2	adee86d3-948b-43a4-a230-b0c195b48330	12.000	12.000	pendente	\N	\N	\N
74ab49b9-a5cc-470c-ae4c-aa723264d87d	3249f36b-e301-435f-a7a6-4a3c58b013c2	c2c6fea1-8f6c-43d7-bc73-8fe51998dd10	10.000	10.000	pendente	\N	\N	\N
14a051cf-d2bf-408d-a383-e98e57143d4e	3249f36b-e301-435f-a7a6-4a3c58b013c2	bbe100de-5790-4844-9055-fb31eec5eec0	12.000	12.000	pendente	\N	\N	\N
bf1982e6-fbea-4da5-99e4-916c73aba4fe	3249f36b-e301-435f-a7a6-4a3c58b013c2	30948562-c60c-49f3-b0e0-cafdb074dc03	15.000	15.000	pendente	\N	\N	\N
cceac53f-16fd-4d97-a056-bb12309256b6	2e9d3e81-c161-49d4-a84c-f22350127936	eefc4925-9a77-466b-922a-67125f63f400	10.000	10.000	recebido	10.000	2adce735-abb0-4d8f-91ad-628cbf75c569	\N
\.


--
-- Data for Name: remessas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.remessas (id, numero, origem, escola_id, recurso, recurso_outro, local_compra, data_remessa, entregue_por, observacao, situacao, cadastrada_por, criada_em, recebida_por, recebida_em, acompanhante, validada_por, validada_em, cancelada_motivo, nota_path, nota_anexada_por, nota_anexada_em) FROM stdin;
28b896cd-3fdc-404a-9b29-5ed7170665e0	1	remessa	81752222-1619-4d1a-913c-d437948a6a7c	PNAE	\N	Fornecedor de exemplo (teste)	2026-12-05	Entregador de exemplo (teste)	[TESTE] R-0011	recebida	f6b2cb67-cb60-41fe-b87a-fb74dc731894	2026-12-13 04:18:14.980848+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	2026-12-06 04:18:14.980848+00	Funcionário de exemplo	\N	\N	\N	\N	\N	\N
982f5dea-c6f7-48a5-8b2a-1e9dc499d0ab	2	remessa	81752222-1619-4d1a-913c-d437948a6a7c	recurso_proprio	\N	Fornecedor de exemplo (teste)	2026-12-05	Entregador de exemplo (teste)	[TESTE] R-0012	recebida_com_diferenca	f6b2cb67-cb60-41fe-b87a-fb74dc731894	2026-12-13 04:18:14.980848+00	41151c7c-c2ee-4fb6-8708-f9302ec2add5	2026-12-06 04:18:14.980848+00	Funcionário de exemplo	\N	\N	\N	\N	\N	\N
58f741ae-b102-408b-bb22-468aa215717f	3	remessa	81752222-1619-4d1a-913c-d437948a6a7c	recurso_proprio	\N	Fornecedor de exemplo (teste)	2026-12-11	Entregador de exemplo (teste)	[TESTE] R-0014	pendente	f6b2cb67-cb60-41fe-b87a-fb74dc731894	2026-12-13 04:18:14.980848+00	\N	\N	\N	\N	\N	\N	\N	\N	\N
3249f36b-e301-435f-a7a6-4a3c58b013c2	4	remessa	81752222-1619-4d1a-913c-d437948a6a7c	recurso_proprio	\N	Fornecedor de exemplo (teste)	2026-12-12	Entregador de exemplo (teste)	[TESTE] R-0016	pendente	f6b2cb67-cb60-41fe-b87a-fb74dc731894	2026-12-13 04:18:14.980848+00	\N	\N	\N	\N	\N	\N	\N	\N	\N
2e9d3e81-c161-49d4-a84c-f22350127936	5	sem_remessa	81752222-1619-4d1a-913c-d437948a6a7c	recurso_proprio	\N	Doação (teste)	2026-12-08	Doador de exemplo (teste)	[TESTE] DOACAO	recebida	da914117-2af9-4dc7-8ee2-1cd9602bacdc	2026-12-13 04:18:14.980848+00	da914117-2af9-4dc7-8ee2-1cd9602bacdc	2026-12-08 04:18:14.980848+00	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: salas; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.salas (id, escola_id, nome, ativa, criado_em) FROM stdin;
c4dcac0d-51e8-477c-ba9b-73c3afcfe6cb	1bf17846-4c05-4e16-b89c-13c00f4040c1	Material pedagógico	t	2026-12-11 00:32:03.512754+00
ad459afa-d4e5-41f6-b548-e61ffca371a7	1bf17846-4c05-4e16-b89c-13c00f4040c1	Material do tempo integral	t	2026-12-11 00:32:03.512754+00
60a089f1-9558-4a0d-9e64-5b6e75ea267e	1bf17846-4c05-4e16-b89c-13c00f4040c1	Almoxarifado de limpeza	t	2026-12-11 00:32:03.512754+00
7380e755-4883-4b96-a056-e877f812a070	1bf17846-4c05-4e16-b89c-13c00f4040c1	Sala de merenda	t	2026-12-11 00:32:03.512754+00
c01d8c30-5134-40ef-a3fe-899c5382b915	81752222-1619-4d1a-913c-d437948a6a7c	Material pedagógico	t	2026-12-13 04:18:14.980848+00
48ef05ae-0f4f-4107-8023-9af9f657fa28	81752222-1619-4d1a-913c-d437948a6a7c	Material do tempo integral	t	2026-12-13 04:18:14.980848+00
0f2aab08-b4fd-44c4-807a-f3e5273f5507	81752222-1619-4d1a-913c-d437948a6a7c	Almoxarifado de limpeza	t	2026-12-13 04:18:14.980848+00
2adce735-abb0-4d8f-91ad-628cbf75c569	81752222-1619-4d1a-913c-d437948a6a7c	Sala de merenda	t	2026-12-13 04:18:14.980848+00
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.usuarios (id, nome, numero, perfil, escola_id, ativo, criado_em) FROM stdin;
ebceeaa5-7690-41b2-822f-30e3765442af	Thalia Cardoso	38998844592	secretaria	\N	t	2026-12-11 00:32:16.93448+00
d726bb47-d58c-4720-b2a3-44fd5e8d156a	Stephen	38999259308	direcao	1bf17846-4c05-4e16-b89c-13c00f4040c1	t	2026-12-11 00:40:31.690044+00
f6b2cb67-cb60-41fe-b87a-fb74dc731894	Thalia (teste)	99990001	secretaria	\N	t	2026-12-13 04:18:14.980848+00
55ed247b-025c-4391-9fe8-de0d98a90397	Franh (teste)	99990002	nutricionista	\N	t	2026-12-13 04:18:14.980848+00
41151c7c-c2ee-4fb6-8708-f9302ec2add5	Direção (teste)	99990003	direcao	81752222-1619-4d1a-913c-d437948a6a7c	t	2026-12-13 04:18:14.980848+00
ca2555fb-a34a-42cb-b4d4-9c73b0faf70a	Vice-direção (teste)	99990004	vice_direcao	81752222-1619-4d1a-913c-d437948a6a7c	t	2026-12-13 04:18:14.980848+00
da914117-2af9-4dc7-8ee2-1cd9602bacdc	Auxiliar de secretaria (teste)	99990005	auxiliar_secretaria	81752222-1619-4d1a-913c-d437948a6a7c	t	2026-12-13 04:18:14.980848+00
7e6ac24a-a8bc-4add-beb0-d89b2c755346	Merendeira (teste)	99990006	merendeira	81752222-1619-4d1a-913c-d437948a6a7c	t	2026-12-13 04:18:14.980848+00
aeafb37d-db3c-43a7-9eaa-30dcb765ce7d	Auxiliar de biblioteca (teste)	99990007	auxiliar_biblioteca	81752222-1619-4d1a-913c-d437948a6a7c	t	2026-12-13 04:18:14.980848+00
11368d91-5a8b-448e-8e02-2a098836d5e2	Bibliotecário(a) (teste)	99990008	bibliotecario	81752222-1619-4d1a-913c-d437948a6a7c	t	2026-12-13 04:18:14.980848+00
c5c84ee8-46b5-42a1-8d3c-be146c2873f8	pp teste	12345678	direcao	21bf6222-635d-4b6d-9fdf-0d196af12976	t	2026-12-13 11:41:59.458695+00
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
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: -
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, archived_at, is_delete_marker, is_versioned) FROM stdin;
a7c4c647-0345-432e-976b-03beacfac818	capas-livros	1bf17846-4c05-4e16-b89c-13c00f4040c1/722ce2b0-04d0-4665-916e-83be76a68a02.jpg	d726bb47-d58c-4720-b2a3-44fd5e8d156a	2026-12-13 04:40:48.576957+00	2026-12-13 04:40:48.576957+00	2026-12-13 04:40:48.576957+00	{"eTag": "\\"660091c4e3d017d5c9870a95c26f7ec3\\"", "size": 25866, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-12-13T04:40:49.000Z", "contentLength": 25866, "httpStatusCode": 200}	44d45986-5a71-497d-90f5-1512c8302c08	d726bb47-d58c-4720-b2a3-44fd5e8d156a	{}	\N	f	f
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

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 27, true);


--
-- Name: jobid_seq; Type: SEQUENCE SET; Schema: cron; Owner: -
--

SELECT pg_catalog.setval('cron.jobid_seq', 2, true);


--
-- Name: runid_seq; Type: SEQUENCE SET; Schema: cron; Owner: -
--

SELECT pg_catalog.setval('cron.runid_seq', 313, true);


--
-- Name: registro_alteracoes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.registro_alteracoes_id_seq', 230, true);


--
-- Name: remessas_numero_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.remessas_numero_seq', 5, true);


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
-- Name: emprestimos emprestimos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emprestimos
    ADD CONSTRAINT emprestimos_pkey PRIMARY KEY (id);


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
-- Name: emprestimos auditar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER auditar AFTER INSERT OR DELETE OR UPDATE ON public.emprestimos FOR EACH ROW EXECUTE FUNCTION cgd.t_auditar();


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
-- Name: registro_alteracoes reg_sem_alterar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER reg_sem_alterar BEFORE DELETE OR UPDATE ON public.registro_alteracoes FOR EACH ROW EXECUTE FUNCTION cgd.t_bloquear_alteracao();


--
-- Name: registro_alteracoes reg_sem_truncar; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER reg_sem_truncar BEFORE TRUNCATE ON public.registro_alteracoes FOR EACH STATEMENT EXECUTE FUNCTION cgd.t_bloquear_alteracao();


--
-- Name: remessa_itens ri_antes_insert; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER ri_antes_insert BEFORE INSERT ON public.remessa_itens FOR EACH ROW EXECUTE FUNCTION cgd.t_ri_antes_insert();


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
-- Name: emprestimos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.emprestimos ENABLE ROW LEVEL SECURITY;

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
-- Name: funcionarios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.funcionarios ENABLE ROW LEVEL SECURITY;

--
-- Name: inventarios inv_ler; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY inv_ler ON public.inventarios FOR SELECT TO authenticated USING (((( SELECT cgd.meu_perfil() AS meu_perfil) = 'secretaria'::text) OR ((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))));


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
-- Name: inventario_itens invi_inserir; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY invi_inserir ON public.inventario_itens FOR INSERT TO authenticated WITH CHECK (((( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['direcao'::text, 'vice_direcao'::text])) AND (EXISTS ( SELECT 1
   FROM public.inventarios i
  WHERE ((i.id = inventario_itens.inventario_id) AND (i.situacao = 'em_andamento'::text) AND (i.escola_id = ( SELECT cgd.minha_escola() AS minha_escola)))))));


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
-- Name: movimentacoes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.movimentacoes ENABLE ROW LEVEL SECURITY;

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
-- Name: objects capas_enviar; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY capas_enviar ON storage.objects FOR INSERT TO authenticated WITH CHECK (((bucket_id = 'capas-livros'::text) AND ( SELECT cgd.perfil_biblioteca() AS perfil_biblioteca) AND (cgd.uuid_ou_null((storage.foldername(name))[1]) = ( SELECT cgd.minha_escola() AS minha_escola))));


--
-- Name: objects capas_ler; Type: POLICY; Schema: storage; Owner: -
--

CREATE POLICY capas_ler ON storage.objects FOR SELECT TO authenticated USING (((bucket_id = 'capas-livros'::text) AND cgd.escola_visivel(cgd.uuid_ou_null((storage.foldername(name))[1])) AND (( SELECT cgd.meu_perfil() AS meu_perfil) = ANY (ARRAY['secretaria'::text, 'direcao'::text, 'vice_direcao'::text, 'auxiliar_biblioteca'::text, 'bibliotecario'::text]))));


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

\unrestrict WxknibxhWutaUfz5CYaGZ5AVYJ6bae31McbeZljvn1UZ4AbdKvs3S6gWRTo1aBI

