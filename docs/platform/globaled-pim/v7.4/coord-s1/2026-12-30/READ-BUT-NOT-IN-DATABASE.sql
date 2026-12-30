-- Values the reader has already read from the course's current bound page, for 2027, where the course shows none (COORD-S1, 30 Dec 2026, read only)
with c as (select c.id,c.provider_id from catalogue.courses c join pipeline.mapping_module_state m on m.provider_id=c.provider_id and m.module='intakes' where c.lifecycle_status='active'),
g as (select c.*, pg.evidence_id ev,
  exists(select 1 from catalogue.course_fees f where f.course_id=c.id and f.status='active' and f.fee_year=2027) fee,
  exists(select 1 from catalogue.course_intakes i where i.course_id=c.id and i.status='active' and i.start_date>='2027-01-01') st
  from c join lateral (select p.evidence_id from pipeline.coverage_course_pages p where p.course_id=c.id and p.status='bound' and p.evidence_id is not null order by p.bound_at desc nulls last limit 1) pg on true),
r as (select g.*, x.o from g join lateral (select r.output o from pipeline.reader_job_results r where r.evidence_id=g.ev and r.route='fields_v1' and r.status='ok' order by r.recorded_at desc limit 1) x on true where not (g.fee and g.st)),
k as (select 'fees' f, id, provider_id, ev, o->'fee' v from r where not fee and o->'fee'->>'year'='2027' and o->'fee'->>'amount' is not null
  union all select 'intakes', id, provider_id, ev, o->'intakes' from r where not st and exists (select 1 from jsonb_array_elements(case when jsonb_typeof(o->'intakes')='array' then o->'intakes' else '[]' end) i where i->>'date' like '2027%'))
select k.f, p.canonical_name, k.id course_id, k.ev evidence_id, k.v value_read,
  case when k.f='fees' then exists(select 1 from catalogue.course_fees x where x.course_id=k.id and x.fee_year=2027 and x.fee_type<>'tuition' and x.status<>'active')
       else exists(select 1 from catalogue.course_intakes x where x.course_id=k.id and x.start_date>='2027-01-01' and x.status<>'active') end taken_down_before
from k join catalogue.providers p on p.id=k.provider_id order by 6,1,2;
