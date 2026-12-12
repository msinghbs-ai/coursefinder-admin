-- Batch 03 read-only recheck. Project fxcwkweaxjtknorudmwp only.
-- No service invocation and no write statement is included.

select build,confirmed_at,superseded_at,reason
from pipeline.reader_build_confirmations
order by confirmed_at desc,id desc limit 3;

with p as (
  select id,display_name from catalogue.providers
  where display_name in (
    'Southern Cross University','Murdoch University','Flinders University',
    'University of New England','The University of Melbourne',
    'Excelsia University College','ACAP University College'
  )
), c as (
  select p.display_name,c.id,
    exists(select 1 from catalogue.course_fees f where f.course_id=c.id
      and f.fee_type='provider_current_tuition' and f.audience='international'
      and f.status='active' and f.fee_year=2027) has_2027,
    exists(select 1 from catalogue.course_fees f where f.course_id=c.id
      and f.fee_type='provider_current_tuition' and f.audience='international'
      and f.status='active' and f.fee_year<2027) has_old
  from p join catalogue.courses c on c.provider_id=p.id
  where c.lifecycle_status='active' and c.open_to_international is not false
)
select display_name,count(*) filter(where has_old and not has_2027) pre2027_only,
       count(*) filter(where has_2027) exact_2027
from c group by display_name order by display_name;

-- Replace the placeholders with one row from qualified-existing-outcomes.csv.
with wanted(course_id,evidence_id,sha256) as (
  values ('00000000-0000-0000-0000-000000000000'::uuid,
          '00000000-0000-0000-0000-000000000000'::uuid,
          repeat('0',64)::text)
)
select w.*,e.content_hash=w.sha256 evidence_unchanged,
       exists(select 1 from pipeline.coverage_course_pages cp
         where cp.course_id=w.course_id and cp.evidence_id=w.evidence_id and cp.status='bound') governed_bound,
       exists(select 1 from catalogue.course_fees f where f.course_id=w.course_id
         and f.fee_type='provider_current_tuition' and f.audience='international'
         and f.status='active' and f.fee_year=2027) already_has_2027,
       exists(select 1 from pipeline.manual_locks l where l.entity='course'
         and l.entity_id=w.course_id and l.field in ('fee','fees','tuition','course_fees')) fee_locked
from wanted w left join pipeline.evidence_artifacts e on e.id=w.evidence_id;

select schedule_key,provider_cricos,url,fee_year,basis,fee_period,state,capture_only,reason
from pipeline.fee_schedule_registrations
where schedule_key in ('flinders_2027_commencing','une_2027','unimelb_intl_fee_tables_2027')
order by schedule_key;
