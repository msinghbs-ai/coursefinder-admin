-- Batch 18 reproducibility checks. READ ONLY. Project: fxcwkweaxjtknorudmwp.

-- Exact positive and negative proof counts.
select reason, count(*)
from security.d74_english_proofs_v2(
  '8e1adb6c-e069-43db-9584-bd054255e702'::uuid,
  '594674fc-c900-49ec-a672-64ddbb1658aa'::uuid,
  2027
)
group by reason
order by reason;

-- Candidate identity, values and evidence hashes. Deliberately omits quotes and page bodies.
select p.course_id, c.course_code, c.canonical_title,
       p.overall, p.minimum_band, p.components,
       p.evidence_id, p.sha256, p.reason
from security.d74_english_proofs_v2(
  '8e1adb6c-e069-43db-9584-bd054255e702'::uuid,
  '594674fc-c900-49ec-a672-64ddbb1658aa'::uuid,
  2027
) p
join catalogue.courses c on c.id = p.course_id
where p.reason in ('ROW_SUPERSEDES', 'FIELD_ALREADY_FILLED')
order by p.reason, c.course_code;

-- Current IELTS row only; PTE and TOEFL are not candidates.
select er.id, t.code, er.overall_score, er.component_scores,
       er.evidence_id, er.status, er.valid_from, er.valid_to
from catalogue.course_english_requirements er
join ref.english_tests t on t.id = er.english_test_id
where er.course_id = 'fae30ba0-271b-4339-aad3-4ca6a80772e7'::uuid
  and er.status = 'active'
order by t.code;

-- Active registration and exact evidence metadata.
select id, scheme, registration_code, status, valid_from, valid_to, evidence_id
from catalogue.course_registrations
where course_id = 'fae30ba0-271b-4339-aad3-4ca6a80772e7'::uuid;

select id, source_url, content_hash, captured_at, valid_from, valid_to
from pipeline.evidence_artifacts
where id in (
  '75ee0074-bced-469c-838d-7226a689e83d'::uuid,
  'c6f9c9b2-e500-4ae6-a796-649f05b2f684'::uuid
)
order by id;

-- Job, mapping and rules pins.
select j.id, j.state, j.reader_build, j.settings_sha256 result_settings_sha256,
       m.settings_json_sha256 manifest_settings_sha256, m.mappings
from pipeline.reader_jobs j
join pipeline.reader_job_manifests m on m.job_id = j.id
where j.id = '594674fc-c900-49ec-a672-64ddbb1658aa'::uuid;

select version, state, encode(digest(mapping::text, 'sha256'), 'hex') mapping_sha256
from pipeline.uni_adapter_mapping_versions
where provider_id = '8e1adb6c-e069-43db-9584-bd054255e702'::uuid
  and state = 'active';

select security.d74_rules_sha_v1(
  '8e1adb6c-e069-43db-9584-bd054255e702'::uuid, 2027
);

-- Protections, Layer 4 and same-job receipt gates.
with target as (
  select 'fae30ba0-271b-4339-aad3-4ca6a80772e7'::uuid course_id
)
select
 (select count(*) from pipeline.manual_locks l, target t
  where l.entity_id=t.course_id and lower(coalesce(l.field,'')) ~ 'english|ielts|all') manual_locks,
 (select count(*) from pipeline.locked_field_updates l, target t
  where l.course_id=t.course_id and lower(coalesce(l.field,'')) ~ 'english|ielts'
    and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from workflow.review_queue q, target t
  where q.entity_id=t.course_id and lower(coalesce(q.field_code,'')) ~ 'english|ielts'
    and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r
  where r.provider_id='8e1adb6c-e069-43db-9584-bd054255e702'::uuid
    and r.job_id='594674fc-c900-49ec-a672-64ddbb1658aa'::uuid
    and r.reporting_year=2027 and lower(coalesce(r.field,''))='english') same_job_receipts;
