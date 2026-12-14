-- Batch 20 reproducibility checks. READ ONLY. Project: fxcwkweaxjtknorudmwp.

-- Exact positive and negative proof counts.
select reason,count(*) rows
from security.d74_english_proofs_v2(
 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
 'b8f23ccd-35a6-4094-a9ac-4f439b09c142'::uuid,
 2027
)
group by reason order by reason;

-- Candidate identity and values. Deliberately omits quotes and page bodies.
select p.course_id,c.course_code,c.canonical_title,p.overall,p.minimum_band,p.components,
       p.evidence_id,p.sha256,p.reason,e.source_url
from security.d74_english_proofs_v2(
 'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
 'b8f23ccd-35a6-4094-a9ac-4f439b09c142'::uuid,
 2027
) p
join catalogue.courses c on c.id=p.course_id
join pipeline.evidence_artifacts e on e.id=p.evidence_id
where p.reason in ('ROW_SUPERSEDES','FIELD_ALREADY_FILLED')
order by p.reason,c.course_code;

-- Current rows and registrations for the exact positive cohort.
with targets as (
 select * from security.d74_english_proofs_v2(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  'b8f23ccd-35a6-4094-a9ac-4f439b09c142'::uuid,2027
 ) where reason='ROW_SUPERSEDES'
)
select c.id,c.course_code,c.canonical_title,er.id current_row_id,er.overall_score,
       er.component_scores,er.evidence_id current_evidence_id,
       cr.id registration_id,cr.registration_code,cr.status registration_status
from targets t
join catalogue.courses c on c.id=t.course_id
join catalogue.course_english_requirements er on er.course_id=c.id and er.status='active'
join ref.english_tests et on et.id=er.english_test_id and et.code='IELTS'
join catalogue.course_registrations cr on cr.course_id=c.id and cr.scheme='cricos' and cr.status='active'
order by cr.registration_code;

-- Job, sole active mapping, rules and stored settings pins.
select j.id,j.state,j.finished_at,j.reader_build,j.settings_sha256 result_settings_sha256,
       m.settings_json_sha256 manifest_settings_sha256,m.mappings
from pipeline.reader_jobs j
join pipeline.reader_job_manifests m on m.job_id=j.id
where j.id='b8f23ccd-35a6-4094-a9ac-4f439b09c142'::uuid;

select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256
from pipeline.uni_adapter_mapping_versions
where provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid and state='active';

select security.d74_rules_sha_v1('de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,2027);

-- Protections, Layer 4 and same-job receipt gates.
with targets as (
 select course_id from security.d74_english_proofs_v2(
  'de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid,
  'b8f23ccd-35a6-4094-a9ac-4f439b09c142'::uuid,2027
 ) where reason='ROW_SUPERSEDES'
)
select
 (select count(*) from pipeline.manual_locks l join targets t on l.entity_id=t.course_id
  where lower(coalesce(l.field,'')) ~ 'english|ielts|all') manual_locks,
 (select count(*) from pipeline.locked_field_updates l join targets t on l.course_id=t.course_id
  where lower(coalesce(l.field,'')) ~ 'english|ielts'
   and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from workflow.review_queue q join targets t on q.entity_id=t.course_id
  where lower(coalesce(q.field_code,'')) ~ 'english|ielts'
   and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r
  where r.provider_id='de2201a1-69ee-40ff-b6aa-0e54e535e6c0'::uuid
   and r.job_id='b8f23ccd-35a6-4094-a9ac-4f439b09c142'::uuid
   and r.reporting_year=2027 and lower(coalesce(r.field,''))='english') same_job_receipts;

-- Function pins.
select p.proname,md5(pg_get_functiondef(p.oid)) definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security' and p.proname in
 ('d74_english_proofs_v2','d74_english_batch_v1','d74_rules_sha_v1','reader_rule_check_v1')
order by p.proname;
