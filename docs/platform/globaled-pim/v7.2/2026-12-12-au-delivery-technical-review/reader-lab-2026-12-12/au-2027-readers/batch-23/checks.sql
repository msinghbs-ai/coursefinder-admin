-- Batch 23 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No batch writer, validator, rule-setter or state-changing function is invoked.

select p.oid::regprocedure::text function_name,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_english_proofs_v2','d74_english_batch_v1','d74_rules_sha_v1','reader_rule_check_v1')
order by 1;

-- Exact one-item positive replay.
select p.course_id,c.course_code,c.display_title,p.overall,p.minimum_band,p.components,
       p.evidence_id,p.sha256,p.reason
from security.d74_english_proofs_v2(
 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
 '0798162e-3d94-4d96-bdef-169d4013fb23'::uuid,
 2027
) p join catalogue.courses c on c.id=p.course_id;

-- Shared-job controls. Do not invoke the batch writer on this job from this lane.
select reason,count(*)
from security.d74_english_proofs_v2(
 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
 'e4f71125-55d6-4460-ac0a-83725cc63660'::uuid,
 2027
)
group by reason order by reason;

-- Exact current row and evidence metadata; raw page content is deliberately omitted.
select er.id,er.course_id,er.overall_score,er.component_scores,er.status,
       er.evidence_id,current_e.content_hash current_evidence_sha256,
       candidate_e.id candidate_evidence_id,candidate_e.source_url,
       candidate_e.content_hash candidate_evidence_sha256,candidate_e.captured_at
from catalogue.course_english_requirements er
join pipeline.evidence_artifacts current_e on current_e.id=er.evidence_id
cross join pipeline.evidence_artifacts candidate_e
where er.id='7775193f-ed00-4d8b-af28-7748c442a43c'
  and candidate_e.id='64843ded-1746-4c66-9219-4aa3197e5f96';

select cr.course_id,cr.scheme,cr.registration_code,cr.status,cr.evidence_id,
       e.content_hash registration_evidence_sha256
from catalogue.course_registrations cr
join pipeline.evidence_artifacts e on e.id=cr.evidence_id
where cr.course_id='3855c0b0-a139-429c-8b39-c1fc0d08b0b5'
  and cr.status='active';

-- Mapping, settings and active rules pins.
select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0' and state='active';

select j.id,j.reader_build,j.state,j.items_total,j.items_done,j.items_failed,j.finished_at,
       m.settings_json_sha256 manifest_settings_sha256,m.mappings->0 mapping_manifest,
       array(select distinct r.settings_sha256 from pipeline.reader_job_results r where r.job_id=j.id) result_settings_sha256
from pipeline.reader_jobs j join pipeline.reader_job_manifests m on m.job_id=j.id
where j.id in ('0798162e-3d94-4d96-bdef-169d4013fb23','e4f71125-55d6-4460-ac0a-83725cc63660')
order by j.id;

select security.d74_rules_sha_v1('de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,2027) rules_sha256;

-- Ready-course protection and receipt guardrails.
select
 (select count(*) from pipeline.manual_locks l where l.entity_id='3855c0b0-a139-429c-8b39-c1fc0d08b0b5' and lower(coalesce(l.field,'')) ~ 'english|ielts') manual_locks,
 (select count(*) from pipeline.locked_field_updates l where l.course_id='3855c0b0-a139-429c-8b39-c1fc0d08b0b5' and lower(coalesce(l.field,'')) ~ 'english|ielts' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from workflow.review_queue q where q.entity_id='3855c0b0-a139-429c-8b39-c1fc0d08b0b5' and lower(coalesce(q.field_code,'')) ~ 'english|ielts' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r where r.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0' and r.job_id='0798162e-3d94-4d96-bdef-169d4013fb23' and r.reporting_year=2027 and lower(coalesce(r.field,''))='english') same_job_receipts,
 (select count(*) from pipeline.d74_c23_receipts r where r.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0' and r.reporting_year=2027 and lower(coalesce(r.field,''))='english' and r.receipts::text like '%3855c0b0-a139-429c-8b39-c1fc0d08b0b5%') prior_course_receipts;

-- Provider before/after counts. This docs-only batch must not alter them.
select count(*)::int active_ielts_rows,
       count(*) filter (where er.component_scores='{}'::jsonb)::int empty_components,
       count(*) filter (where er.component_scores<>'{}'::jsonb)::int populated_components
from catalogue.course_english_requirements er
join catalogue.courses c on c.id=er.course_id
join ref.english_tests t on t.id=er.english_test_id
where c.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'
  and er.status='active' and lower(t.code) like '%ielts%';

select (select count(*) from cron.job where active) active_cron,
       (select count(*) from pipeline.manual_locks) manual_locks,
       security.consumer_api_check_v1() consumer_api;
