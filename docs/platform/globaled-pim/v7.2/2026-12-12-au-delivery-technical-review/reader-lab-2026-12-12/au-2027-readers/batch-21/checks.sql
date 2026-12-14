-- Batch 21 reproducibility checks. READ ONLY. Project: fxcwkweaxjtknorudmwp.

-- Candidate proof counts.
select reason, count(*)
from security.d74_intake_proofs_v1(
  'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid,
  'fb5a7170-4c41-4627-a306-d0dbff4f0e93'::uuid,
  2027
)
group by reason
order by reason;

-- Candidate identity, value and evidence pins. Deliberately omits quotes/page bodies.
select p.reason, p.course_id, c.course_code, c.canonical_title,
       p.campus_id, p.start_date, p.intake_label, p.evidence_id, p.sha256
from security.d74_intake_proofs_v1(
  'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid,
  'fb5a7170-4c41-4627-a306-d0dbff4f0e93'::uuid,
  2027
) p
join catalogue.courses c on c.id = p.course_id
order by p.reason;

-- The same current evidence on the real reader returns the active row as filled.
select p.reason, p.course_id, p.start_date, p.intake_label,
       p.evidence_id, p.sha256
from security.d74_intake_proofs_v1(
  'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid,
  '056218bc-8ee2-4519-9f07-1e338fb348a9'::uuid,
  2027
) p;

-- Evidence succession; no stored content is selected.
select id, source_url, content_hash, captured_at
from pipeline.evidence_artifacts
where id in (
  'ea1aec98-871d-4e94-a18d-f32f76fb49e8'::uuid,
  '2b981679-cc90-4e89-87e6-6fa86284880b'::uuid,
  'fe9fc4d4-41f4-4eeb-81e1-006c27edad07'::uuid
)
order by captured_at, id;

-- Current active intake rows and exact active CRICOS registration.
select id, status, campus_id, course_id, start_date, intake_year,
       intake_label, evidence_id, source_intake_key
from catalogue.course_intakes
where course_id = '52c7b620-01ca-45f7-99a0-7f06d6b84d14'::uuid
  and status = 'active'
order by start_date nulls last, id;

select id, course_id, scheme, registration_code, status
from catalogue.course_registrations
where course_id = '52c7b620-01ca-45f7-99a0-7f06d6b84d14'::uuid
  and scheme = 'cricos'
order by status, registration_code;

-- Job, mapping, active module and rules pins.
select j.id, j.state, j.route, j.reader_build, j.settings_sha256,
       m.fee_year, m.settings_json_sha256, m.mappings, j.finished_at
from pipeline.reader_jobs j
join pipeline.reader_job_manifests m on m.job_id = j.id
where j.id in (
  'fb5a7170-4c41-4627-a306-d0dbff4f0e93'::uuid,
  '056218bc-8ee2-4519-9f07-1e338fb348a9'::uuid
)
order by j.finished_at;

select v.version, v.state, v.qualified_at,
       encode(digest(v.mapping::text, 'sha256'), 'hex') as mapping_sha256,
       v.qualification->>'reader_build' as qualification_reader_build,
       (v.mapping = security.d74_active_mapping_v1(
          'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid, 'intakes'
        )) as is_active_intake_mapping
from pipeline.uni_adapter_mapping_versions v
where v.provider_id = 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid
  and v.version in (11, 15)
order by v.version;

select provider_id, module, active_version
from pipeline.mapping_module_state
where provider_id = 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid
  and module = 'intakes';

select security.d74_rules_sha_v1(
  'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid, 2027
) as current_rules_sha;

select distinct output->'d74_proof'->>'rules_sha' as job_rules_sha
from pipeline.reader_job_results
where job_id = 'fb5a7170-4c41-4627-a306-d0dbff4f0e93'::uuid;

-- Qualification summary for v15, without sample bodies.
select version, state, qualified_at,
       qualification->>'reader_build' as reader_build,
       qualification->>'bound_at' as bound_at,
       coalesce(qualification->'against_admitted', qualification->'against_pilot')->>'baseline' as baseline,
       coalesce(qualification->'against_admitted', qualification->'against_pilot')->'modules_passed' as modules_passed,
       coalesce(qualification->'against_admitted', qualification->'against_pilot')->>'sample_ok' as sample_ok,
       coalesce(qualification->'against_admitted', qualification->'against_pilot')->>'sample_rows' as sample_rows,
       coalesce(qualification->'against_admitted', qualification->'against_pilot')->>'intake_pages_with_rows' as intake_pages_with_rows,
       coalesce(qualification->'against_admitted', qualification->'against_pilot')->>'intake_pages_read' as intake_pages_read
from pipeline.uni_adapter_mapping_versions
where provider_id = 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid
  and version = 15;

-- Protection and receipt gates for the candidate.
select
 (select count(*) from pipeline.manual_locks l
   where l.entity_id = '52c7b620-01ca-45f7-99a0-7f06d6b84d14'::uuid
     and lower(coalesce(l.field,'')) ~ 'intake|start|all') as manual_locks,
 (select count(*) from pipeline.locked_field_updates l
   where l.course_id = '52c7b620-01ca-45f7-99a0-7f06d6b84d14'::uuid
     and lower(coalesce(l.field,'')) ~ 'intake|start'
     and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) as open_locked_updates,
 (select count(*) from workflow.review_queue q
   where q.entity_id = '52c7b620-01ca-45f7-99a0-7f06d6b84d14'::uuid
     and lower(coalesce(q.field_code,'')) ~ 'intake|start'
     and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) as open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r
   where r.provider_id = 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e'::uuid
     and r.job_id = 'fb5a7170-4c41-4627-a306-d0dbff4f0e93'::uuid
     and r.reporting_year = 2027
     and lower(coalesce(r.field,'')) in ('intake','intakes','start_date')) as candidate_job_receipts;

-- Live function definitions pinned by config-deltas.json.
select p.proname, pg_get_function_identity_arguments(p.oid) as args,
       md5(pg_get_functiondef(p.oid)) as definition_md5
from pg_proc p
join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'security'
  and (
    p.proname in ('d74_intake_proofs_v1', 'd74_intake_batch_v1', 'd74_rules_sha_v1')
    or (p.proname = 'mapping_module_activate_service_v1'
        and pg_get_function_identity_arguments(p.oid) like '%p_actor_label%')
  )
order by p.proname, args;
