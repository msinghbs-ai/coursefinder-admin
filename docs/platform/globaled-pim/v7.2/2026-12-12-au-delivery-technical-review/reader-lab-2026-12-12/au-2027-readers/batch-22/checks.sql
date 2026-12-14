-- Batch 22 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter or other state-changing function is included.

-- Pin the live proof and rule contract.
select p.oid::regprocedure::text as function_name,md5(pg_get_functiondef(p.oid)) as definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_deadline_proofs_v1','d74_deadline_batch_v1','d74_rules_sha_v1','reader_rule_check_v1')
order by 1;

-- Two positive rows and one negative control.
select * from security.d74_deadline_proofs_v1(
  '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,
  '93d768de-b5e8-415c-95da-818df6aa42f4'::uuid,
  2027
) order by reason,course_id;

-- Exact active intakes; all must retain a null application_deadline in this review lane.
select id,course_id,intake_year,intake_label,start_date,application_deadline,status,evidence_id
from catalogue.course_intakes
where id in (
 '51685c06-0b7a-4e91-a478-1dcb3c776328',
 '64fde2c3-2392-4c78-9b3e-cbc49b8465ec',
 'd42a87dd-685e-445e-9fa3-2c8262a23085'
)
order by course_id;

-- Evidence hashes, official URLs and capture times only; do not select raw content.
select id,source_url,content_hash,captured_at,mime_type
from pipeline.evidence_artifacts
where id in (
 'fb24235c-ebd3-492d-af70-35fa305891fa',
 '0929fc56-d485-4208-9381-38397ab59bfe',
 '9484ab6b-d28f-4d6a-8a1b-af83943980f9'
)
order by id;

-- Active registration identities for the exact courses.
select cr.course_id,cr.scheme,cr.registration_code,cr.status,cr.evidence_id,
       ea.content_hash registration_evidence_sha256
from catalogue.course_registrations cr
join pipeline.evidence_artifacts ea on ea.id=cr.evidence_id
where cr.course_id in (
 '5686273a-4117-4f5d-82cc-253abc7bee4f',
 '78e315cf-94ce-435f-80a6-1b62d15ad516',
 '96c4b1f6-dba8-4c20-ac79-2b375c1ae881'
)
order by cr.course_id;

-- Active mapping and rules hash.
select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='188103a5-1aba-4f99-bd3e-0416659086d3' and state='active'
order by version desc;

select security.d74_rules_sha_v1('188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,2027) rules_sha256;

-- Protection and receipt guardrails.
with targets(provider_id,job_id,course_id,intake_id) as (values
 ('188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,'93d768de-b5e8-415c-95da-818df6aa42f4'::uuid,'5686273a-4117-4f5d-82cc-253abc7bee4f'::uuid,'51685c06-0b7a-4e91-a478-1dcb3c776328'::uuid),
 ('188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,'93d768de-b5e8-415c-95da-818df6aa42f4'::uuid,'78e315cf-94ce-435f-80a6-1b62d15ad516'::uuid,'64fde2c3-2392-4c78-9b3e-cbc49b8465ec'::uuid),
 ('188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,'93d768de-b5e8-415c-95da-818df6aa42f4'::uuid,'96c4b1f6-dba8-4c20-ac79-2b375c1ae881'::uuid,'d42a87dd-685e-445e-9fa3-2c8262a23085'::uuid)
)
select t.course_id,t.intake_id,
 (select count(*) from pipeline.manual_locks l where l.entity_id in (t.course_id,t.intake_id) and lower(coalesce(l.field,'')) ~ 'deadline|intake|application') manual_locks,
 (select count(*) from pipeline.locked_field_updates l where l.course_id=t.course_id and lower(coalesce(l.field,'')) ~ 'deadline|intake|application' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from workflow.review_queue q where q.entity_id in (t.course_id,t.intake_id) and lower(coalesce(q.field_code,'')) ~ 'deadline|intake|application' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r where r.provider_id=t.provider_id and r.job_id=t.job_id and r.reporting_year=2027 and lower(coalesce(r.field,'')) in ('deadline','deadlines')) same_job_receipts,
 (select count(*) from pipeline.d74_c23_receipts r where r.provider_id=t.provider_id and r.reporting_year=2027 and lower(coalesce(r.field,'')) in ('deadline','deadlines') and r.receipts::text like '%'||t.course_id::text||'%') prior_course_receipts,
 (select count(*) from catalogue.course_intakes i where i.id=t.intake_id and i.status='active' and i.application_deadline is not null) active_deadlines
from targets t order by t.course_id;

-- Before/after provider counts. This docs-only batch must not change either count.
select count(*) filter (where i.status='active' and i.intake_year=2027) active_2027_intakes,
       count(*) filter (where i.status='active' and i.intake_year=2027 and i.application_deadline is not null) active_2027_deadlines
from catalogue.course_intakes i
join catalogue.courses c on c.id=i.course_id
where c.provider_id='188103a5-1aba-4f99-bd3e-0416659086d3';

-- Final protected controls.
select (select count(*) from cron.job where active) active_cron,
       (select count(*) from pipeline.manual_locks) manual_locks,
       security.consumer_api_check_v1() consumer_api;
