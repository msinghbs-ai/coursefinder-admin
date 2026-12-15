-- Reference for Engine-TypedCandidateAdmission (S2-Build-Reader, 16 Dec 2026). A DRAFT for S1-Build, not a migration. Needs typed-gate.sql.
-- typed_gate_v1 judges each value, so a field with no value gives no row, and nothing would say that it is still missing. This gives one row for every field the job asked for,
-- whatever happened: admit (at least one value may go on), held (values, none may), no_candidate (the page was read and gave none), not_read (the result cannot say).
-- The reasons are the reader's own fee_status and intake_status, the same two the field check ledger already records (s1924, READER_<STATUS>): no new ledger is needed.
-- Each field stands alone: the outcome of one never changes another's. A reason that is the same for the whole result (a paused provider, a changed mapping) shows on each field.
-- v2 (S3-Release-QA, Admin #3079): a value the reader refused (another year, a range, no period) is held, never "none on the page"; a missing or broken pattern is not a reading of the page.
create or replace function typed_fields_v1(p_output jsonb, p_live jsonb, p_fields text[])
returns table(field text, outcome text, go jsonb, held jsonb, reasons text[]) language sql immutable set search_path = '' as $fn$
  with g as (select * from public.typed_gate_v1(p_output, p_live)), refused as (  -- typed records of values the reader gave no reading for
    select r.x->>'field' f, r.x->'holds' h from jsonb_array_elements(case when jsonb_typeof(p_output->'typed_candidates') = 'array' then p_output->'typed_candidates' else '[]'::jsonb end) r(x)
     where jsonb_typeof(r.x) = 'object' and not exists (select 1 from g where g.field = r.x->>'field' and g.ordinal::text = r.x->>'ordinal')), f as (select distinct x from unnest(p_fields) x where x is not null),
  per as (select f.x, count(g.ok) n, count(*) filter (where g.ok) y,
                 coalesce(jsonb_agg(g.value order by g.ordinal) filter (where g.ok), '[]'::jsonb) go,
                 coalesce(jsonb_agg(jsonb_build_object('ordinal', g.ordinal, 'value', g.value, 'reasons', g.reasons) order by g.ordinal) filter (where not g.ok), '[]'::jsonb) held
            from f left join g on g.field = f.x group by f.x),
  said as (select per.*, case when p_output->'ok' is distinct from 'true'::jsonb then null when per.x = 'fees' then nullif(p_output->>'fee_status', '') when per.x = 'intakes' then nullif(p_output->>'intake_status', '') end st,
                  (select jsonb_agg(h.v order by h.v) from refused rf, jsonb_array_elements(case when jsonb_typeof(rf.h) = 'array' then rf.h else '[]'::jsonb end) h(v) where rf.f = per.x) rh from per),
  seen as (select said.*, case when st is null then 'not_read' when st in ('no_match') and rh is null then 'no_candidate' when st in ('no_fee_pattern', 'no_intake_pattern', 'bad_pattern') then 'not_read' else 'held' end how from said),
  stop as (select coalesce(array_agg('live_' || s order by s), '{}') w from jsonb_array_elements_text(case when jsonb_typeof(p_live->'stops') = 'array' then p_live->'stops' else '["stops_unknown"]'::jsonb end) s)
  select s.x, case when s.y > 0 then 'admit' when s.n > 0 then 'held' else s.how end, s.go, s.held,
    case when s.n > 0 then '{}'::text[] when s.st is null then array['result_does_not_say'] || (select w from stop)
         else array[case s.x when 'fees' then 'fee_' else 'intake_' end || s.st] || coalesce((select array_agg(distinct h) from jsonb_array_elements_text(s.rh) h), '{}') || (select w from stop) end
  from seen s order by 1
$fn$;
