-- Reference for Engine-TypedCandidateAdmission (S2-Build-Reader, 16 Dec 2026). A DRAFT for S1-Build, not a migration: S1-Build owns the function, its name and where it is called.
-- One decision for each value of one reader result. It reads only its two arguments, so the same call at proof, at admission and at replay gives the same answer, and a live
-- value that has changed since the read turns the answer into a hold. It never says yes without one exact typed record marked as direct proof.
-- p_live: what the database itself holds now for this key: provider_id, evidence_id, sha256, url (the address the course is bound to), mapping_id, mapping_version, mapping_digest,
-- reader_build, target_year, stops (a list: paused, inactive, withdrawn, locked, or any other reason the platform has not to write).
create or replace function typed_gate_v1(p_output jsonb, p_live jsonb)
returns table(field text, ordinal int, value text, ok boolean, reasons text[]) language sql immutable set search_path = '' as $fn$
  with vals as (
    select 'fees'::text f, 1 n, p_output->'fee'->>'amount' v where jsonb_typeof(p_output->'fee') = 'object'
    union all
    select 'intakes', i.ord::int, i.x->>'date' from jsonb_array_elements(case when jsonb_typeof(p_output->'intakes') = 'array' then p_output->'intakes' else '[]'::jsonb end) with ordinality i(x, ord)
  ), recs as (
    select r.x from jsonb_array_elements(case when jsonb_typeof(p_output->'typed_candidates') = 'array' then p_output->'typed_candidates' else '[]'::jsonb end) r(x) where jsonb_typeof(r.x) = 'object'
  ), one as (
    select v.f, v.n, v.v, count(r.x) c, (array_agg(r.x))[1] x from vals v left join recs r on r.x->>'field' = v.f and r.x->>'ordinal' = v.n::text group by 1, 2, 3
  ), pins(name, path, live) as (values
    ('provider', '{identity,provider_id}'::text[], 'provider_id'), ('evidence', '{evidence,evidence_id}', 'evidence_id'), ('source_hash', '{evidence,source_sha256}', 'sha256'), ('address', '{evidence,url}', 'url'),
    ('mapping', '{mapping,id}', 'mapping_id'), ('mapping_version', '{mapping,version}', 'mapping_version'), ('mapping_digest', '{mapping,digest}', 'mapping_digest'), ('reader_build', '{reader,build}', 'reader_build'),
    ('target_year', '{target_year}', 'target_year'), ('observed_year', '{observed_year,value}', 'target_year')
  ), query as (  -- an address that gives one key two different values does not say which page it is
    select exists (select 1 from regexp_split_to_table(split_part(substring(coalesce(p_live->>'url', '') from '[?](.*)$'), '#', 1), '&') q(pair) where q.pair <> ''
                   group by lower(split_part(q.pair, '=', 1)) having count(distinct q.pair) > 1) twice
  ), why as (
    select o.*, array_remove(array[
        case when jsonb_typeof(p_output->'typed_candidates') is distinct from 'array' then 'typed_result_absent' when o.c = 0 then 'record_absent' when o.c > 1 then 'record_repeated' end,
        case when o.c = 1 and o.x->>'v' is distinct from 'typed-candidate-v1' then 'record_version' end,
        case when o.c = 1 and o.x->'proof'->'direct' is distinct from 'true'::jsonb then 'not_direct_proof' end,
        case when o.c = 1 and (o.x->'holds' is distinct from '[]'::jsonb or o.x->'missing' is distinct from '[]'::jsonb or o.x->>'disposition' is distinct from 'candidate') then 'record_held' end,
        case when o.c = 1 and (o.v is null or o.x->'value'->>(case o.f when 'fees' then 'amount' else 'date' end) is distinct from o.v) then 'value_differs' end,
        case when (select q.twice from query q) then 'address_contradicts_itself' end
      ], null)
      || coalesce((select array_agg('pin_' || p.name order by p.name) from pins p where o.c = 1 and (nullif(p_live->>p.live, '') is null or (o.x #>> p.path) is distinct from (p_live->>p.live))), '{}')
      || coalesce((select array_agg('live_' || s order by s) from jsonb_array_elements_text(case when jsonb_typeof(p_live->'stops') = 'array' then p_live->'stops' else '["stops_unknown"]'::jsonb end) s), '{}') w
    from one o
  )
  select f, n, v, cardinality(w) = 0, w from why order by 1, 2
$fn$;
