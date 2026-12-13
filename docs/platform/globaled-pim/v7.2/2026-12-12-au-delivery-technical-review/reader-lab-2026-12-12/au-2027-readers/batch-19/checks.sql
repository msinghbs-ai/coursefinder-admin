-- Batch 19 reproducibility checks. READ ONLY. Project: fxcwkweaxjtknorudmwp.

-- Exact proof counts for both bounded jobs.
with jobs(job_id) as (values
 ('17dae05b-6a58-421e-9b1c-8d6bc09fdb39'::uuid),
 ('3f7310c6-39e9-4fef-a2f7-0b501a652da8'::uuid)
)
select j.job_id,p.reason,count(*) rows
from jobs j
cross join lateral security.d74_english_proofs_v2(
 'f30cd2cd-01fc-458e-a061-b7aa5faa8a00'::uuid,j.job_id,2027
) p
group by j.job_id,p.reason
order by j.job_id,p.reason;

-- Candidate identity and values. Deliberately omits quotes and page bodies.
with jobs(job_id) as (values
 ('17dae05b-6a58-421e-9b1c-8d6bc09fdb39'::uuid),
 ('3f7310c6-39e9-4fef-a2f7-0b501a652da8'::uuid)
)
select j.job_id,p.course_id,c.course_code,c.canonical_title,
       p.overall,p.minimum_band,p.components,p.evidence_id,p.sha256,p.reason
from jobs j
cross join lateral security.d74_english_proofs_v2(
 'f30cd2cd-01fc-458e-a061-b7aa5faa8a00'::uuid,j.job_id,2027
) p
join catalogue.courses c on c.id=p.course_id
where p.reason in ('ROW_SUPERSEDES','FIELD_ALREADY_FILLED')
order by p.reason,c.course_code;

-- Current IELTS rows and active CRICOS registrations.
select c.id course_id,c.course_code,c.canonical_title,c.lifecycle_status,c.publication_status,c.open_to_international,
       er.id row_id,er.overall_score,er.component_scores,er.evidence_id,
       cr.id registration_id,cr.registration_code,cr.status registration_status
from catalogue.courses c
join catalogue.course_english_requirements er on er.course_id=c.id and er.status='active'
join ref.english_tests et on et.id=er.english_test_id and et.code='IELTS'
join catalogue.course_registrations cr on cr.course_id=c.id and cr.scheme='cricos' and cr.status='active'
where c.id in (
 '24b8a04f-1715-46f0-acf7-9fb9ca36b64f'::uuid,
 'c140314c-49cd-4a27-b0af-2a92e4073151'::uuid,
 'cb3cba1b-77bb-481b-94bf-df4a02f9f5aa'::uuid,
 '5503c513-b25f-4ccf-b5f3-3b9571a340db'::uuid,
 'abdfb97e-1d39-498a-a0fa-3b7a23761556'::uuid
)
order by c.course_code;

-- Current and candidate evidence metadata.
select id,source_url,content_hash,captured_at,valid_from,valid_to
from pipeline.evidence_artifacts
where id in (
 '60edd2bc-6939-43c2-b429-ea0097b4feb0'::uuid,'192032a2-ab44-457d-8223-b3170fafc75c'::uuid,
 '5c1a97a2-160b-4d21-83f9-733781f6465c'::uuid,'63f4bf0c-7328-4b33-a604-7e69e3501aab'::uuid,
 '911164e6-ac60-433b-b188-5b8f1abdaf74'::uuid,'e7298880-08d9-4b9b-be0b-476d48f37365'::uuid,
 '2ef70fb3-ae28-46aa-9f0f-d5c8b2fdde96'::uuid,'d5df548c-27a7-4717-b5f9-0af01d7ed88e'::uuid,
 '724256c1-5b55-42de-9aa1-4cfba199f58b'::uuid,'7d874daf-02b8-4580-8007-2cfdd877fd88'::uuid
)
order by source_url,captured_at;

-- Job, mapping and rules pins.
select j.id,j.state,j.reader_build,j.settings_sha256 result_settings_sha256,
       m.settings_json_sha256 manifest_settings_sha256,m.mappings
from pipeline.reader_jobs j
join pipeline.reader_job_manifests m on m.job_id=j.id
where j.id in (
 '17dae05b-6a58-421e-9b1c-8d6bc09fdb39'::uuid,
 '3f7310c6-39e9-4fef-a2f7-0b501a652da8'::uuid
)
order by j.id;

select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256
from pipeline.uni_adapter_mapping_versions
where provider_id='f30cd2cd-01fc-458e-a061-b7aa5faa8a00'::uuid and state='active';

select security.d74_rules_sha_v1('f30cd2cd-01fc-458e-a061-b7aa5faa8a00'::uuid,2027);

-- Protections, Layer 4 and same-job receipt gates.
with targets(course_id) as (values
 ('24b8a04f-1715-46f0-acf7-9fb9ca36b64f'::uuid),
 ('c140314c-49cd-4a27-b0af-2a92e4073151'::uuid),
 ('cb3cba1b-77bb-481b-94bf-df4a02f9f5aa'::uuid),
 ('5503c513-b25f-4ccf-b5f3-3b9571a340db'::uuid),
 ('abdfb97e-1d39-498a-a0fa-3b7a23761556'::uuid)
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
  where r.provider_id='f30cd2cd-01fc-458e-a061-b7aa5faa8a00'::uuid
   and r.job_id in ('17dae05b-6a58-421e-9b1c-8d6bc09fdb39'::uuid,'3f7310c6-39e9-4fef-a2f7-0b501a652da8'::uuid)
   and r.reporting_year=2027 and lower(coalesce(r.field,''))='english') same_job_receipts;
