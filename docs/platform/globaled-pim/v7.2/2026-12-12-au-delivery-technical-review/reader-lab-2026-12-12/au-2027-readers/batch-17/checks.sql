-- Batch 17 reproducibility checks. READ ONLY. Project: fxcwkweaxjtknorudmwp.

-- Exact positive and negative fee proof counts.
select reason, count(*)
from security.d74_fee_proofs_v2(
  '141c895b-9fd5-4c10-9427-bf457593de37'::uuid,
  '8d075ee9-1979-427c-92c1-801b9f73d471'::uuid,
  2027
)
group by reason
order by reason;

-- Candidate identity, value and evidence hash. Deliberately omits quotes/page bodies.
select p.course_id, c.course_code, c.canonical_title,
       p.amount, p.period, p.evidence_id, p.sha256, p.reason
from security.d74_fee_proofs_v2(
  '141c895b-9fd5-4c10-9427-bf457593de37'::uuid,
  '8d075ee9-1979-427c-92c1-801b9f73d471'::uuid,
  2027
) p
join catalogue.courses c on c.id = p.course_id
where p.reason in ('ROW_SUPERSEDES', 'FIELD_ALREADY_FILLED')
order by p.reason, c.course_code;

-- Current target row and both evidence pins; no stored content is selected.
select f.id, f.fee_year, f.audience, f.fee_type, f.amount, f.currency_code,
       f.basis, f.status, f.evidence_id, e.source_url, e.content_hash
from catalogue.course_fees f
join pipeline.evidence_artifacts e on e.id = f.evidence_id
where f.course_id = '73c392bc-57d2-4810-ab3f-baa9585cd1f6'::uuid
  and f.status = 'active'
  and f.fee_year = 2027;

select id, source_url, content_hash, captured_at
from pipeline.evidence_artifacts
where id in (
  '1af18188-b688-4fdf-8914-682453f3a143'::uuid,
  'b8255b7c-41cd-482f-8e4e-bde041131438'::uuid
)
order by id;

-- Job pin, mapping pin and rules drift. Omits result quotes.
select j.id, j.state, j.route, j.reader_build, j.settings_sha256,
       m.fee_year, m.settings_json_sha256, m.mappings, j.finished_at
from pipeline.reader_jobs j
join pipeline.reader_job_manifests m on m.job_id = j.id
where j.id = '8d075ee9-1979-427c-92c1-801b9f73d471'::uuid;

select version, state, qualified_at,
       encode(digest(mapping::text, 'sha256'), 'hex') as mapping_sha256,
       qualification->>'reader_build' as qualification_reader_build
from pipeline.uni_adapter_mapping_versions
where provider_id = '141c895b-9fd5-4c10-9427-bf457593de37'::uuid
  and version = 12;

select module, version, reader_build, saved_at
from pipeline.mapping_module_qualifications
where provider_id = '141c895b-9fd5-4c10-9427-bf457593de37'::uuid
  and version = 12
  and module = 'fees';

select security.d74_active_mapping_v1(
  '141c895b-9fd5-4c10-9427-bf457593de37'::uuid,
  'fees'
) as active_fee_mapping,
security.d74_rules_sha_v1(
  '141c895b-9fd5-4c10-9427-bf457593de37'::uuid,
  2027
) as current_rules_sha;

select output->'d74_proof'->>'rules_sha' as job_rules_sha
from pipeline.reader_job_results
where job_id = '8d075ee9-1979-427c-92c1-801b9f73d471'::uuid
  and evidence_id = 'b8255b7c-41cd-482f-8e4e-bde041131438'::uuid;

-- Intended and historical build confirmation.
select id, build, confirmed_at, superseded_at
from pipeline.reader_build_confirmations
where build in ('8932310b5ecc', '45a0b7eabcb9')
order by confirmed_at desc;

-- Protection and receipt gates for the exact course/job.
select
 (select count(*) from pipeline.manual_locks l
   where l.entity_id = '73c392bc-57d2-4810-ab3f-baa9585cd1f6'::uuid
     and lower(coalesce(l.field,'')) ~ 'fee|tuition|all') as manual_locks,
 (select count(*) from pipeline.locked_field_updates l
   where l.course_id = '73c392bc-57d2-4810-ab3f-baa9585cd1f6'::uuid
     and lower(coalesce(l.field,'')) ~ 'fee|tuition'
     and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) as open_locked_updates,
 (select count(*) from workflow.review_queue q
   where q.entity_id = '73c392bc-57d2-4810-ab3f-baa9585cd1f6'::uuid
     and lower(coalesce(q.field_code,'')) ~ 'fee|tuition'
     and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) as open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r
   where r.provider_id = '141c895b-9fd5-4c10-9427-bf457593de37'::uuid
     and r.job_id = '8d075ee9-1979-427c-92c1-801b9f73d471'::uuid
     and r.reporting_year = 2027
     and lower(coalesce(r.field,'')) in ('fee','fees','tuition')) as same_job_receipts;
