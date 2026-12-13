-- Batch 15 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter or other state-changing function is included.

-- Pin the live proof and rule contract.
select p.oid::regprocedure::text as function_name,md5(pg_get_functiondef(p.oid)) as definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_deadline_proofs_v1','d74_deadline_batch_v1','d74_rules_sha_v1','reader_rule_check_v1')
order by 1;

-- Positive deadline replays.
select * from security.d74_deadline_proofs_v1(
  'ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,
  'd6312e2f-ebd7-4906-be68-74834b4d190f'::uuid,
  2027
) order by evidence_id,row_number;

select * from security.d74_deadline_proofs_v1(
  '42ea5eb7-d243-4e4d-a780-22858a090377'::uuid,
  '52c51dbe-552c-4e53-96a9-132ca9f537ba'::uuid,
  2027
) order by evidence_id,row_number;

-- Recheck exact active intakes and absence of live deadlines.
select id,course_id,intake_year,intake_label,start_date,application_deadline,status,evidence_id
from catalogue.course_intakes
where id in (
 'b11f8873-6f6c-4c22-ab90-84b1e7b3d383','ca8678a2-86d3-4b14-81b2-85a6fa0da4f6',
 'd5ba7ebb-b18a-49be-8eaa-fc3bf84b97ef','7240634f-19f2-4f62-8b7f-7a266e6d7300'
)
order by course_id;

-- Recheck evidence hashes and official URLs without selecting raw content.
select id,source_url,content_hash,captured_at,mime_type
from pipeline.evidence_artifacts
where id in (
 '89d347c3-a0b5-456a-a4a8-f224cb280f89','c1ce2874-3f14-4fd2-871a-70ec09641fbe',
 'fda0d4db-d8b3-49b1-a819-a7746263005e','34c84953-ab11-4749-8044-232588bcd2cc'
)
order by id;

-- Active mappings and rule hashes.
select provider_id,version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' qualified_reader_build,
       qualification->>'settings_sha256' qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id in ('ec5e44d4-33c9-4d0f-89b1-02fce066d591','42ea5eb7-d243-4e4d-a780-22858a090377')
  and state='active'
order by provider_id,version desc;

select 'NIDA' provider,security.d74_rules_sha_v1('ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,2027) rules_sha256
union all
select 'UniSC',security.d74_rules_sha_v1('42ea5eb7-d243-4e4d-a780-22858a090377'::uuid,2027);

-- Protection and receipt guardrails for all four exact pairs.
with targets(provider_id,job_id,course_id,intake_id) as (values
 ('ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,'d6312e2f-ebd7-4906-be68-74834b4d190f'::uuid,'551e81ca-c783-4d20-af5c-b0bc15cddd91'::uuid,'b11f8873-6f6c-4c22-ab90-84b1e7b3d383'::uuid),
 ('ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,'d6312e2f-ebd7-4906-be68-74834b4d190f'::uuid,'2babfc06-3e73-4262-81b0-6dbf364b987a'::uuid,'ca8678a2-86d3-4b14-81b2-85a6fa0da4f6'::uuid),
 ('ec5e44d4-33c9-4d0f-89b1-02fce066d591'::uuid,'d6312e2f-ebd7-4906-be68-74834b4d190f'::uuid,'afff5e2f-304c-4de9-bda1-7804d9a4ef18'::uuid,'d5ba7ebb-b18a-49be-8eaa-fc3bf84b97ef'::uuid),
 ('42ea5eb7-d243-4e4d-a780-22858a090377'::uuid,'52c51dbe-552c-4e53-96a9-132ca9f537ba'::uuid,'d4a4a7f6-8d51-4f27-9e2e-ab6c471e58c6'::uuid,'7240634f-19f2-4f62-8b7f-7a266e6d7300'::uuid)
)
select t.course_id,t.intake_id,
 (select count(*) from pipeline.manual_locks l where l.entity_id in (t.course_id,t.intake_id) and lower(coalesce(l.field,'')) ~ 'deadline|intake|application') manual_locks,
 (select count(*) from pipeline.locked_field_updates l where l.course_id=t.course_id and lower(coalesce(l.field,'')) ~ 'deadline|intake|application' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) open_locked_updates,
 (select count(*) from workflow.review_queue q where q.entity_id in (t.course_id,t.intake_id) and lower(coalesce(q.field_code,'')) ~ 'deadline|intake|application' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r where r.provider_id=t.provider_id and r.job_id=t.job_id and r.reporting_year=2027 and lower(coalesce(r.field,'')) in ('deadline','deadlines')) same_job_receipts,
 (select count(*) from catalogue.course_intakes i where i.id=t.intake_id and i.status='active' and i.application_deadline is not null) active_deadlines
from targets t order by t.course_id;

-- Final protected controls. The batch makes no live change, so before equals after.
select (select count(*) from cron.job where active) active_cron,
       (select count(*) from pipeline.manual_locks) manual_locks,
       security.consumer_api_check_v1() consumer_api;

