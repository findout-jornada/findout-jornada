-- =====================================================================
-- Findout Jornada · Migration 0066 · Desempenho por matéria
-- Rodar no SQL Editor depois da 0065. Idempotente.
--
-- Leitura simples e explicável do quanto o aluno ACERTA em cada matéria,
-- feita direto das tentativas (0046). Não depende do cadastro de
-- habilidades, então vale para as 22 matérias.
--
-- Regras (parametros['desempenho'], todas configuráveis):
--   · conta só a PRIMEIRA vez que o aluno vê cada questão numa sessão
--     (tentativa = 1): a reapresentação depois do erro inflaria o acerto;
--   · janela de 90 dias;
--   · poucos_dados   menos de 15 respostas na janela;
--   · vai_bem        acerto >= 80%;
--   · atencao        acerto <  60%;
--   · andamento      entre os dois;
--   · tendência: acerto dos últimos 30 dias contra o dos 60 anteriores,
--     só quando os dois trechos têm pelo menos 10 respostas
--     (subindo / caindo com diferença de 8 pontos; senão estavel).
--
--   desempenho_materias(p_user)  → uma linha por matéria com respostas
--   desempenho_turma(p_turma)    → resumo da turma + matriz aluno × matéria
-- Permissão igual à do relatorio_aluno / dominio_habilidades: o próprio
-- aluno, super usuário, ou professor/coordenador de uma turma aceita dele.
-- =====================================================================

insert into public.parametros (chave, valor) values
('desempenho', '{"janelaDias":90,"recenteDias":30,"minRespostas":15,"limiarBom":0.8,"limiarAtencao":0.6,"minTendencia":10,"difTendencia":0.08}')
on conflict (chave) do nothing;

create or replace function public.fj_estado_desempenho(p_n int, p_taxa numeric, p_cfg jsonb)
returns text language sql immutable as $$
  select case
    when coalesce(p_n, 0) < coalesce((p_cfg->>'minRespostas')::int, 15) then 'poucos_dados'
    when p_taxa >= coalesce((p_cfg->>'limiarBom')::numeric, 0.8) then 'vai_bem'
    when p_taxa < coalesce((p_cfg->>'limiarAtencao')::numeric, 0.6) then 'atencao'
    else 'andamento'
  end
$$;

create or replace function public.desempenho_materias(p_user uuid default null)
returns table (
  materia_id text, nome text, sigla text, cor text,
  estado text, taxa numeric, n int, acertos int,
  taxa_recente numeric, taxa_anterior numeric, tendencia text, ultima timestamptz
)
language plpgsql stable security definer set search_path = public as $$
#variable_conflict use_column
declare
  u uuid := exigir_login(); alvo uuid;
  cfg jsonb := coalesce(param('desempenho'), '{}'::jsonb);
  v_jan int; v_rec int; v_mint int; v_dif numeric;
begin
  alvo := coalesce(p_user, u);
  v_jan := coalesce((cfg->>'janelaDias')::int, 90);
  v_rec := coalesce((cfg->>'recenteDias')::int, 30);
  v_mint := coalesce((cfg->>'minTendencia')::int, 10);
  v_dif := coalesce((cfg->>'difTendencia')::numeric, 0.08);
  if alvo <> u and not (is_admin() or exists (select 1 from public.turma_alunos ta
      where ta.user_id = alvo and ta.aceito and professor_da_turma(ta.turma_id))) then
    raise exception 'Você não acompanha nenhuma turma deste aluno.' using errcode = '42501';
  end if;
  return query
  with t as (
    select t.materia_id as mid, t.correta as ok, t.criado_em >= now() - make_interval(days => v_rec) as recente, t.criado_em as em
    from public.tentativas t
    where t.user_id = alvo and t.tentativa = 1 and t.materia_id is not null
      and t.criado_em >= now() - make_interval(days => v_jan)
  ), agg as (
    select mid, count(*)::int as n, (count(*) filter (where ok))::int as ac,
      (count(*) filter (where recente))::int as nr, (count(*) filter (where recente and ok))::int as acr,
      (count(*) filter (where not recente))::int as na, (count(*) filter (where not recente and ok))::int as aca,
      max(em) as ult
    from t group by mid
  )
  select m.id, m.nome, m.sigla, m.cor,
    fj_estado_desempenho(a.n, a.ac::numeric / a.n, cfg),
    round(a.ac::numeric / a.n, 2), a.n, a.ac,
    case when a.nr >= v_mint then round(a.acr::numeric / a.nr, 2) end,
    case when a.na >= v_mint then round(a.aca::numeric / a.na, 2) end,
    case when a.nr >= v_mint and a.na >= v_mint then
      case when a.acr::numeric / a.nr - a.aca::numeric / a.na >= v_dif then 'subindo'
           when a.aca::numeric / a.na - a.acr::numeric / a.nr >= v_dif then 'caindo'
           else 'estavel' end
    end,
    a.ult
  from agg a join public.materias m on m.id = a.mid
  order by a.ac::numeric / a.n desc, a.n desc;
end $$;
grant execute on function public.desempenho_materias(uuid) to authenticated;

-- Turma: resumo por matéria (acerto da turma, quantos alunos têm dados,
-- quantos estão em atenção) e a matriz aluno × matéria para o mapa de calor.
create or replace function public.desempenho_turma(p_turma uuid)
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare
  cfg jsonb := coalesce(param('desempenho'), '{}'::jsonb);
  v_jan int := coalesce((cfg->>'janelaDias')::int, 90);
begin
  perform exigir_login();
  if not (is_admin() or professor_da_turma(p_turma)) then
    raise exception 'Você não acompanha esta turma.' using errcode = '42501';
  end if;
  return (
    with al as (
      select ta.user_id, coalesce(nullif(p.nome, ''), 'Sem nome') as nome
      from public.turma_alunos ta left join public.perfis p on p.user_id = ta.user_id
      where ta.turma_id = p_turma and ta.aceito
    ), t as (
      select t.user_id, t.materia_id as mid, count(*)::int as n, (count(*) filter (where t.correta))::int as ac
      from public.tentativas t join al on al.user_id = t.user_id
      where t.tentativa = 1 and t.materia_id is not null and t.criado_em >= now() - make_interval(days => v_jan)
      group by t.user_id, t.materia_id
    ), cel as (
      select t.*, fj_estado_desempenho(t.n, t.ac::numeric / t.n, cfg) as estado from t
    ), mats as (
      select m.id, m.nome, m.sigla, m.cor,
        sum(c.n)::int as n, round(sum(c.ac)::numeric / nullif(sum(c.n), 0), 2) as taxa,
        (count(*) filter (where c.estado <> 'poucos_dados'))::int as alunos_com_dados,
        (count(*) filter (where c.estado = 'atencao'))::int as alunos_atencao,
        (count(*) filter (where c.estado = 'vai_bem'))::int as alunos_bem
      from cel c join public.materias m on m.id = c.mid
      group by m.id, m.nome, m.sigla, m.cor
    )
    select jsonb_build_object(
      'regras', cfg,
      'materias', coalesce((select jsonb_agg(to_jsonb(mats) order by mats.taxa asc nulls last, mats.n desc) from mats), '[]'::jsonb),
      'alunos', coalesce((select jsonb_agg(jsonb_build_object(
          'user_id', al.user_id, 'nome', al.nome,
          'materias', coalesce((select jsonb_object_agg(c.mid, jsonb_build_object('taxa', round(c.ac::numeric / c.n, 2), 'n', c.n, 'estado', c.estado))
                                from cel c where c.user_id = al.user_id), '{}'::jsonb)
        ) order by al.nome) from al), '[]'::jsonb)
    )
  );
end $$;
grant execute on function public.desempenho_turma(uuid) to authenticated;

insert into public.schema_versao (versao) values (66) on conflict do nothing;
