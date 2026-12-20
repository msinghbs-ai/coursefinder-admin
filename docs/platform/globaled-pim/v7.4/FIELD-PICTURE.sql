-- Field picture: one row per university, field and class. Read only.
-- Set the universities in prm.pids (provider ids). Target year = next calendar year in Melbourne.
with prm as (
  select array['22657140-1cb0-4fa7-91df-90518ea8b35b']::uuid[] pids,
         (extract(year from now() at time zone 'Australia/Melbourne')::int + 1) y,
         (select s.value #>> '{}' from pipeline.platform_toolset_settings s
           where s.toolset_key = 'pipeline' and s.key = 'cycle.intended_reader_build') b),
c as (select c.id, c.provider_id, c.course_url from catalogue.courses c, prm
       where c.provider_id = any (prm.pids) and c.lifecycle_status = 'active'),
pg as (select distinct on (p.course_id) p.course_id, p.evidence_id, p.identity_basis
         from pipeline.coverage_course_pages p join c on c.id = p.course_id
        where p.status = 'bound' and p.evidence_id is not null order by p.course_id, p.bound_at desc),
ev as (select distinct l.entity_id course_id from pipeline.evidence_entity_links l join c on c.id = l.entity_id),
fc as (select (jsonb_array_elements_text(d.identity->'course_ids'))::uuid course_id,
              bool_or(d.reader_build = prm.b) cur
         from pipeline.d74_proved_candidates d, prm
        where d.provider_id = any (prm.pids) and d.field = 'fees' and d.reporting_year = prm.y group by 1),
ic as (select pg.course_id, bool_or(r.reader_build = prm.b) cur
         from pg join pipeline.reader_job_results r on r.evidence_id = pg.evidence_id and r.status = 'ok' cross join prm
        where exists (select 1 from jsonb_array_elements(coalesce(r.output->'intakes', '[]'::jsonb)) i
                       where (i->>'year')::int = prm.y and i->>'date' is not null)
        group by 1),
k as (
  select c.provider_id, 'fees' field,
    case when exists (select 1 from catalogue.course_fees x, prm where x.course_id = c.id and x.status = 'active' and x.fee_year = prm.y) then '1 admitted (target year)'
         when fc.cur then '2 extracted on current reader, not admitted'
         when fc.course_id is not null then '3 extracted on an older reader only'
         when pg.course_id is not null then '4 stored page bound, nothing extracted'
         when ev.course_id is not null then '5 evidence linked, no bound page'
         else '6 no stored evidence' end cls
    from c left join fc on fc.course_id = c.id left join pg on pg.course_id = c.id left join ev on ev.course_id = c.id
  union all
  select c.provider_id, 'intakes',
    case when exists (select 1 from catalogue.course_intakes x, prm where x.course_id = c.id and x.status = 'active' and x.intake_year = prm.y and x.start_date is not null) then '1 admitted (target year)'
         when ic.cur then '2 extracted on current reader, not admitted'
         when ic.course_id is not null then '3 extracted on an older reader only'
         when pg.course_id is not null then '4 stored page bound, nothing extracted'
         when ev.course_id is not null then '5 evidence linked, no bound page'
         else '6 no stored evidence' end
    from c left join ic on ic.course_id = c.id left join pg on pg.course_id = c.id left join ev on ev.course_id = c.id
  union all
  select c.provider_id, 'links',
    case when c.course_url is not null then '1 admitted (target year)'
         when pg.identity_basis in ('cricos_code', 'exact_title') then '2 extracted on current reader, not admitted'
         when pg.course_id is not null then '4 stored page bound, nothing extracted'
         when ev.course_id is not null then '5 evidence linked, no bound page'
         else '6 no stored evidence' end
    from c left join pg on pg.course_id = c.id left join ev on ev.course_id = c.id)
select p.canonical_name university, k.field, k.cls, count(*) courses
  from k join catalogue.providers p on p.id = k.provider_id
 group by 1, 2, 3 order by 1, 2, 3;
