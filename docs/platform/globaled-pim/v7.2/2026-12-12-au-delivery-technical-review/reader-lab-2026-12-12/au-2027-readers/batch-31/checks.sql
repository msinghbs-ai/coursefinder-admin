-- Batch 31 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter, capture or state-changing function is invoked.

select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_english_proofs_v2','d74_english_proofs_pick_v1','d74_english_batch_v1','d74_rules_sha_v1','d74_write_stop_v1')
order by 1;

-- Exact proof replay. Raw quote is deliberately omitted.
with proofs as (
 select * from security.d74_english_proofs_pick_v1(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid,
  2027
 )
)
select row_number,evidence_id,course_id,sha256,reason,overall,minimum_band,components
from proofs order by evidence_id;

with proofs as (
 select * from security.d74_english_proofs_pick_v1(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid,2027
 )
)
select reason,count(*) evidence_rows,count(distinct course_id) distinct_courses
from proofs group by reason order by reason;

-- Evidence, reader output, current row and registration detail.
with proofs as (
 select * from security.d74_english_proofs_pick_v1(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid,2027
 )
)
select p.evidence_id,p.sha256,p.course_id,c.canonical_title,cr.registration_code,
       c.open_to_international,e.source_url,e.captured_at,e.metadata->>'audience' evidence_audience,
       r.output->>'international_view' international_view,r.reader_build,r.settings_sha256,
       p.reason,p.overall,p.minimum_band,p.components,
       cer.id current_row_id,cer.overall_score current_overall,
       cer.component_scores current_components,cer.evidence_id current_evidence_id
from proofs p
join catalogue.courses c on c.id=p.course_id
join pipeline.evidence_artifacts e on e.id=p.evidence_id
join pipeline.reader_job_results r on r.job_id='54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid and r.evidence_id=p.evidence_id
left join catalogue.course_registrations cr on cr.course_id=p.course_id and lower(cr.scheme)='cricos' and cr.status='active' and cr.valid_to is null
left join catalogue.course_english_requirements cer on cer.course_id=p.course_id and cer.status='active' and cer.valid_to is null
 and cer.english_test_id=(select id from ref.english_tests where code='IELTS')
order by p.evidence_id;

-- Job, manifest, provider registration, active mapping, rules and write-stop pins.
select id,route,reader_version,state,items_total,items_done,items_failed,reader_build,settings_sha256,created_at,finished_at
from pipeline.reader_jobs where id='54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid;

select job_id,route,reader_version,fee_year,mappings,year_context,calendar_refs,items_count,settings_json_sha256,created_at
from pipeline.reader_job_manifests where job_id='54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid;

select pr.registration_scheme,pr.registration_code,pr.status,pr.valid_from,pr.valid_to,
       pr.evidence_id,e.content_hash evidence_sha256
from catalogue.provider_registrations pr
left join pipeline.evidence_artifacts e on e.id=pr.evidence_id
where pr.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid and pr.status='active';

select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid and state='active';

select id,scope,provider_id,field,rule_key,value,state,reason,created_at
from pipeline.reader_rules
where retired_at is null and state='active'
  and ((scope='global' and field='english') or provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid)
order by id;

select security.d74_rules_sha_v1('de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,2027) rules_sha256,
       security.d74_write_stop_v1('de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,'english',2027) write_stop;

-- Exact protection, disposition and receipt guards.
with proofs as (
 select * from security.d74_english_proofs_pick_v1(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  '54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid,2027
 )
), courses as (select distinct course_id from proofs)
select
 (select count(*) from proofs) proof_rows,
 (select count(distinct course_id) from proofs) proof_courses,
 (select count(*) from courses c join catalogue.course_registrations r on r.course_id=c.course_id and lower(r.scheme)='cricos' and r.status='active' and r.valid_to is null) active_cricos,
 (select count(*) from courses p join catalogue.courses c on c.id=p.course_id where c.open_to_international) open_to_international,
 (select count(*) from pipeline.manual_locks l where l.entity_id in (select course_id from courses) and lower(l.field) in ('english','english_requirements','ielts','*')) manual_locks,
 (select count(*) from pipeline.layer4_review_items q where q.entity_id in (select course_id from courses) and lower(q.field_code) in ('english','english_requirements','ielts') and q.status not in ('approved','rejected','closed','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.layer4_course_field_resolutions r where r.course_id in (select course_id from courses) and lower(r.field_code) in ('english','english_requirements','ielts')) resolutions,
 (select count(*) from pipeline.d74_field_batches b where b.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid and b.job_id='54df4fba-7cd0-4194-a3cb-e76c833dc641'::uuid and b.field='english' and b.reporting_year=2027) exact_batches,
 (select count(*) from pipeline.d74_row_dispositions d where d.evidence_id in (select evidence_id from proofs)) exact_dispositions,
 (select count(*) from pipeline.bulk_admission_receipts r where r.evidence_id in (select evidence_id from proofs)) exact_bulk_receipts;

-- Before counts only. Projected counts are arithmetic in the review artefact.
select
 count(*) filter(where c.lifecycle_status='active') active_courses,
 count(distinct cer.course_id) filter(where cer.status='active' and cer.valid_to is null) active_courses_with_any_english,
 count(*) filter(where cer.status='active' and cer.valid_to is null and t.code='IELTS') active_ielts_rows,
 count(*) filter(where cer.status='active' and cer.valid_to is null and t.code='IELTS' and cer.component_scores='{}'::jsonb) active_ielts_rows_empty_components,
 count(*) filter(where cer.status='active' and cer.valid_to is null and t.code='IELTS' and cer.component_scores<>'{}'::jsonb) active_ielts_rows_with_components
from catalogue.courses c
left join catalogue.course_english_requirements cer on cer.course_id=c.id
left join ref.english_tests t on t.id=cer.english_test_id
where c.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid;

-- External authorised-lane receipts after the Batch 30 watermark.
select p.canonical_name,b.field,d.receipt_id,c.course_code,c.canonical_title,
       coalesce(b.last_readback_at,b.completed_at,b.created_at) activity_at
from pipeline.d74_row_dispositions d
join pipeline.d74_field_batches b on b.id=d.batch_id
join catalogue.providers p on p.id=b.provider_id
join catalogue.courses c on c.id=d.course_id
where d.receipt_id is not null and d.proof_ok
  and coalesce(b.last_readback_at,b.completed_at,b.created_at)>'2026-12-15 02:34:56.074678+00'::timestamptz
  and d.receipt_id not in (271157,271158,271159,271160,271161,150001,150002,150003,150004,150005,272691,272861,272862,273977,273978,273979,273980,273981,274754,274756,274758,274760,274762,274764,274766)
order by activity_at,d.receipt_id;
