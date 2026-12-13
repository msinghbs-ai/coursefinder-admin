-- Batch 14 read-only checks. Project: fxcwkweaxjtknorudmwp.
-- No writer, validator, rule-setter or other state-changing function is included.

-- Pin the proof and rule contract.
select p.oid::regprocedure::text as function_name, md5(pg_get_functiondef(p.oid)) as definition_md5
from pg_proc p join pg_namespace n on n.oid=p.pronamespace
where n.nspname='security'
  and p.proname in ('d74_deadline_proofs_v1','d74_deadline_batch_v1','d74_english_proofs_v2','engine_english_policy_observation_v1','reader_rule_check_v1')
order by 1;

-- Positive deadline replay: must remain exactly one ROW_VERIFIED row.
select *
from security.d74_deadline_proofs_v1(
  '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,
  '359bcdf5-a49a-4172-bace-8c000a326cc6'::uuid,
  2027
);

-- Recheck the active intake and absence of a live deadline.
select i.id,i.course_id,i.intake_year,i.start_date,i.application_deadline,i.status,i.evidence_id
from catalogue.course_intakes i
where i.id='a7c6afc5-2ddd-4607-8d2e-afd26ba87eda'::uuid;

-- Evidence hash and source URL must remain exact; do not select raw page content.
select e.id,e.source_url,e.content_hash,e.captured_at
from pipeline.evidence_artifacts e
where e.id in (
  'f75abe45-471f-439a-8be2-0d57b6da86c7'::uuid,
  'bcf345a0-99a3-4318-af30-7aecf19b9911'::uuid
)
order by e.id;

-- Recheck active mapping and rules hash.
select version,state,encode(digest(mapping::text,'sha256'),'hex') as mapping_sha256,
       qualification->>'reader_build' as qualified_reader_build,
       qualification->>'settings_sha256' as qualified_settings_sha256,source_ref
from pipeline.uni_adapter_mapping_versions
where provider_id='551383f9-7732-4588-a843-dd2b97c13f6f'::uuid and state='active'
order by version desc limit 1;

select security.d74_rules_sha_v1('551383f9-7732-4588-a843-dd2b97c13f6f'::uuid,2027) as rules_sha256;

-- Protection and receipt guardrails.
with target as (
  select 'c7d3b6d8-cb64-4328-9092-6accd1a073f6'::uuid course_id,
         'a7c6afc5-2ddd-4607-8d2e-afd26ba87eda'::uuid intake_id,
         '551383f9-7732-4588-a843-dd2b97c13f6f'::uuid provider_id
)
select
 (select count(*) from pipeline.manual_locks l,target t where l.entity_id in (t.course_id,t.intake_id) and lower(coalesce(l.field,'')) ~ 'deadline|intake|application') as manual_locks,
 (select count(*) from pipeline.locked_field_updates l,target t where l.course_id=t.course_id and lower(coalesce(l.field,'')) ~ 'deadline|intake|application' and lower(coalesce(l.status,'')) not in ('applied','closed','rejected','superseded','cancelled')) as open_locked_updates,
 (select count(*) from workflow.review_queue q,target t where q.entity_id in (t.course_id,t.intake_id) and lower(coalesce(q.field_code,'')) ~ 'deadline|intake|application' and lower(coalesce(q.status,'')) not in ('completed','closed','rejected','superseded','cancelled','resolved')) as open_layer4,
 (select count(*) from pipeline.d74_c23_receipts r,target t where r.provider_id=t.provider_id and lower(coalesce(r.field,'')) in ('deadline','deadlines') and r.reporting_year=2027) as prior_deadline_receipts,
 (select count(*) from catalogue.course_intakes i,target t where i.course_id=t.course_id and i.status='active' and i.application_deadline is not null) as active_course_deadlines;

-- Negative English replay: every current QUT candidate must remain incomplete.
select reason,count(*)::int as rows
from security.d74_english_proofs_v2(
  '2c4f515c-c146-4e90-ba8a-294130aa1f40'::uuid,
  '5ada98a8-50f7-4ce4-ae99-6ecbb3f279cc'::uuid,
  2027
)
group by reason order by reason;

-- Final protected controls. The batch makes no live change, so before equals after.
select (select count(*) from cron.job where active) as active_cron,
       (select count(*) from pipeline.manual_locks) as manual_locks,
       security.consumer_api_check_v1() as consumer_api;

