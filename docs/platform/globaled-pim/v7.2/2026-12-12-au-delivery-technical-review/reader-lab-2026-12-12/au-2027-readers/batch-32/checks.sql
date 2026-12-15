-- Batch 32 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter or other state-changing function is included.

-- 1. Pin the live proof and writer contract definitions.
select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security' and p.proname in (
 'd74_deadline_proofs_pick_v1','d74_deadline_batch_v1','d74_rules_sha_v1',
 'd74_write_stop_v1','d74_job_mapping_qualified_v1')
order by 1;

-- 2. Exact positive and cross-edition negative replays.
select 2027 reporting_year,p.*
from security.d74_deadline_proofs_pick_v1(
 '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
 'a32279e9-e048-415b-94bf-3703b71766b0'::uuid,2027) p;

select 2026 reporting_year,p.*
from security.d74_deadline_proofs_pick_v1(
 '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
 'a32279e9-e048-415b-94bf-3703b71766b0'::uuid,2026) p;

select 2028 reporting_year,p.*
from security.d74_deadline_proofs_pick_v1(
 '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
 'a32279e9-e048-415b-94bf-3703b71766b0'::uuid,2028) p;

-- 3. Exact job and manifest pins.
select id,route,reader_version,settings_sha256,reader_build,state,items_total,items_done,
       items_failed,items_reused,items_missing,created_at,finished_at
from pipeline.reader_jobs
where id='a32279e9-e048-415b-94bf-3703b71766b0'::uuid;

select route,domains,reader_version,fee_year,mappings,year_context,calendar_refs,
       items_count,settings_json_sha256,created_at
from pipeline.reader_job_manifests
where job_id='a32279e9-e048-415b-94bf-3703b71766b0'::uuid;

-- 4. Evidence metadata and proved-row checks; no page body is selected.
select e.id,e.source_url,e.content_hash,e.captured_at,e.mime_type,
       s.audience_signal,s.audience_signals,s.audience_proof,s.detector_version
from pipeline.evidence_artifacts e
left join pipeline.evidence_audience_signals s on s.evidence_id=e.id
where e.id='2a08b101-fbbb-4a3d-8b4b-c01286e34d97'::uuid;

select id,field,ordinal,reporting_year,evidence_sha256,portable,why,value,quote,checks,
       reader_build,rules_sha,proof_version,created_at
from pipeline.d74_proved_rows
where provider_id='551383f9-7732-4588-a843-dd2b97c13f6f'::uuid
  and stored_by_job='a32279e9-e048-415b-94bf-3703b71766b0'::uuid
  and evidence_id='2a08b101-fbbb-4a3d-8b4b-c01286e34d97'::uuid
  and field='deadline';

-- 5. Exact provider/course registration and target intake.
select r.registration_scheme,r.registration_code,r.status,r.valid_from,r.valid_to,r.evidence_id,
       e.content_hash evidence_sha256
from catalogue.provider_registrations r
left join pipeline.evidence_artifacts e on e.id=r.evidence_id
where r.provider_id='551383f9-7732-4588-a843-dd2b97c13f6f'::uuid
  and r.registration_scheme='cricos';

select c.id,c.display_title,c.course_code,c.lifecycle_status,c.open_to_international,c.course_url,
       r.registration_code,r.status registration_status,r.valid_from,r.valid_to,r.evidence_id,
       e.content_hash registration_evidence_sha256
from catalogue.courses c
left join catalogue.course_registrations r on r.course_id=c.id and r.scheme='cricos'
left join pipeline.evidence_artifacts e on e.id=r.evidence_id
where c.id='c7d3b6d8-cb64-4328-9092-6accd1a073f6'::uuid;

select id,course_id,intake_year,intake_label,start_date,application_deadline,status,evidence_id
from catalogue.course_intakes
where id='a7c6afc5-2ddd-4607-8d2e-afd26ba87eda'::uuid;

-- 6. Current mapping, rules and write stop.
select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref,qualified_at
from pipeline.uni_adapter_mapping_versions
where provider_id='551383f9-7732-4588-a843-dd2b97c13f6f'::uuid and state='active'
order by version desc;

select security.d74_job_mapping_qualified_v1(
 '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
 'a32279e9-e048-415b-94bf-3703b71766b0'::uuid) mapping_qualified,
 security.d74_rules_sha_v1('551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,2027) rules_sha,
 security.d74_job_rules_v1(
  '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
  'a32279e9-e048-415b-94bf-3703b71766b0'::uuid,'deadline',2027) job_rules,
 security.d74_write_stop_v1(
  '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,'deadline',2027) write_stop;

-- 7. Exact protection, prior-attempt and overlap guards.
with t as (select
 '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid provider_id,
 'a32279e9-e048-415b-94bf-3703b71766b0'::uuid job_id,
 'c7d3b6d8-cb64-4328-9092-6accd1a073f6'::uuid course_id,
 'a7c6afc5-2ddd-4607-8d2e-afd26ba87eda'::uuid intake_id,
 '2a08b101-fbbb-4a3d-8b4b-c01286e34d97'::uuid evidence_id)
select
 (select count(*) from pipeline.manual_locks l where l.entity_id in (t.course_id,t.intake_id) and lower(coalesce(l.field,'')) ~ 'deadline|intake|application') manual_locks,
 (select count(*) from pipeline.locked_field_updates l where l.course_id=t.course_id and lower(coalesce(l.field,'')) ~ 'deadline|intake|application' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from workflow.review_queue q where q.entity_id in (t.course_id,t.intake_id) and lower(coalesce(q.field_code,'')) ~ 'deadline|intake|application' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_field_batches b where b.provider_id=t.provider_id and b.job_id=t.job_id and b.field='deadline' and b.reporting_year=2027) exact_batches,
 (select count(*) from pipeline.d74_c23_receipts r where r.provider_id=t.provider_id and r.job_id=t.job_id and r.field='deadline' and r.reporting_year=2027) exact_receipt_batches,
 (select count(*) from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id where b.provider_id=t.provider_id and b.job_id=t.job_id and b.field='deadline' and b.reporting_year=2027 and d.evidence_id=t.evidence_id and d.course_id=t.course_id) exact_dispositions,
 (select count(*) from pipeline.reader_jobs j join pipeline.reader_job_manifests m on m.job_id=j.id where j.id<>t.job_id and j.state in ('queued','claimed','running','requested') and m.mappings @> jsonb_build_array(jsonb_build_object('provider_id',t.provider_id::text))) active_overlap_jobs
from t;

-- 8. Before/after baseline. This docs-only batch does not change these counts.
select count(*) filter(where c.lifecycle_status='active' and c.open_to_international) active_international_courses,
       count(distinct c.id) filter(where c.lifecycle_status='active' and c.open_to_international and i.status='active' and i.application_deadline is not null) courses_with_deadlines,
       count(*) filter(where i.status='active' and i.intake_year=2027) active_2027_intakes,
       count(*) filter(where i.status='active' and i.intake_year=2027 and i.application_deadline is not null) active_2027_intakes_with_deadlines
from catalogue.courses c left join catalogue.course_intakes i on i.course_id=c.id
where c.provider_id='551383f9-7732-4588-a843-dd2b97c13f6f'::uuid;

-- 9. External authorised-lane admissions after the Batch 31 watermark.
select p.display_name,b.field,count(distinct d.receipt_id) receipts,count(distinct d.course_id) courses,
       min(d.receipt_id) min_receipt,max(d.receipt_id) max_receipt,
       min(b.created_at) first_batch_at,max(coalesce(b.completed_at,b.created_at)) last_batch_at
from pipeline.d74_field_batches b
join catalogue.providers p on p.id=b.provider_id
join pipeline.d74_row_dispositions d on d.batch_id=b.id
where b.created_at>'2026-12-15T04:34:15.273796Z' and d.receipt_id is not null
group by p.display_name,b.field order by first_batch_at;

-- 10. Final platform controls. No values are changed by this batch.
select (select count(*) from cron.job where active) active_cron,
       (select count(*) from pipeline.manual_locks) manual_locks,
       security.consumer_api_check_v1() consumer_api;

