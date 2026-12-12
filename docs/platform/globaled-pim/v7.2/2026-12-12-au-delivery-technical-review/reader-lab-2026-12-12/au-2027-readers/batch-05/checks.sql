-- Batch 05 read-only reproduction notes. Project: fxcwkweaxjtknorudmwp.
-- Do not run in coursefinder-demo. No statement below mutates state.

-- 1. Current UQ mapping and active provider rules.
select m.provider_id,
       m.version,
       m.state,
       encode(sha256(convert_to(m.mapping::text, 'UTF8')), 'hex') as mapping_sha256,
       security.d74_rules_sha_v1(m.provider_id, 2027) as rules_sha256,
       r.id as rule_id,
       r.field,
       r.rule_key,
       r.value,
       r.state as rule_state
from pipeline.uni_adapter_mapping_versions m
left join pipeline.reader_rules r
  on r.scope = 'provider' and r.provider_id = m.provider_id and r.state = 'active'
where m.provider_id = 'e55396d2-869a-46ef-9d17-841c7eab1313'::uuid
  and m.version = 20
order by r.field, r.rule_key;

-- 2. Classification of each latest bound stored copy under the current and trial rules.
-- `prepared_text` is evaluated in-database and is not selected.
with latest as materialized (
  select distinct on (cp.course_id)
         cp.course_id,
         cp.evidence_id,
         e.content_hash,
         t.output->>'text' as prepared_text
  from catalogue.courses c
  join pipeline.coverage_course_pages cp on cp.course_id = c.id and cp.status = 'bound'
  join pipeline.evidence_artifacts e on e.id = cp.evidence_id
  join lateral (
    select r.output
    from pipeline.reader_job_item_results r
    where r.evidence_id = e.id
      and r.evidence_sha256 = e.content_hash
      and r.status = 'ok'
      and r.route = 'page_text_v1'
    order by r.recorded_at desc, r.job_id
    limit 1
  ) t on true
  where c.provider_id = 'e55396d2-869a-46ef-9d17-841c7eab1313'::uuid
    and c.lifecycle_status = 'active'
    and c.open_to_international
  order by cp.course_id, cp.evidence_id
), classified as (
  select *,
    prepared_text ~* 'Fee information for 2027 is not yet available' as current_match,
    prepared_text ~* '^(?!.*Approximate[[:space:]]+yearly[[:space:]]+cost[[:space:]]+of[[:space:]]+(full-time[[:space:]]+)?tuition.*AUD[[:space:]]*[$][[:space:]]*[0-9]{1,3}(,[0-9]{3})+[[:space:]]+2027([^0-9]|$)).*Fee information for 2027 is not yet available' as trial_match,
    prepared_text ~* 'Approximate[[:space:]]+yearly[[:space:]]+cost[[:space:]]+of[[:space:]]+(full-time[[:space:]]+)?tuition.*AUD[[:space:]]*[$][[:space:]]*[0-9]{1,3}(,[0-9]{3})+[[:space:]]+2027([^0-9]|$)' as explicit_target
  from latest
)
select count(*) as latest_bound_copies,
       count(*) filter (where current_match) as current_rule_matches,
       count(*) filter (where trial_match) as trial_rule_matches,
       count(*) filter (where current_match and explicit_target) as explicit_target_with_current_disclaimer,
       count(*) filter (where trial_match and explicit_target) as false_holds,
       count(*) filter (where current_match and not explicit_target and not trial_match) as false_releases
from classified;

-- Expected at 13 Dec 2026, 08:02 AEDT: 365, 180, 2, 178, 0, 0.

-- 3. Exact positive and negative evidence pins; do not return page bodies.
select r.evidence_id,
       e.content_hash as evidence_sha256,
       e.source_url,
       r.reader_build,
       r.job_id,
       r.settings_sha256,
       r.output->>'cricos' as primary_code,
       r.output->'fee' as fee,
       r.output->>'fee_status' as fee_status
from pipeline.reader_job_item_results r
join pipeline.evidence_artifacts e on e.id = r.evidence_id
where r.route = 'fields_v1'
  and r.status = 'ok'
  and r.evidence_sha256 = e.content_hash
  and r.evidence_id in (
  '88d13ddb-d8a3-4773-bfda-caf47c0a6167'::uuid,
  '07327b2f-6827-4434-b499-e6c61f6d3d82'::uuid,
  '0e3486fb-0f66-4fb9-91cf-d09429ef58a5'::uuid,
  'aa187159-4986-4e4d-a326-ae5cf41bc6b2'::uuid,
  '6198d0ce-1773-4ac0-83cd-f9ccbbf9aeac'::uuid,
  'c33e5b4d-f42d-47d6-acb2-c8fb0a2c0210'::uuid,
  '1c6b92d8-ce60-4d19-aa02-b4b4abfa89bc'::uuid
)
order by r.evidence_id, r.recorded_at desc;

-- 4. Validate and hash the proposed rule value without saving it.
with s as (
  select security.d74_proof_snapshot_v1(
    'e55396d2-869a-46ef-9d17-841c7eab1313'::uuid,
    2027,
    (select mapping->'year_context'
     from pipeline.uni_adapter_mapping_versions
     where provider_id = 'e55396d2-869a-46ef-9d17-841c7eab1313'::uuid
       and version = 20)
  ) as snapshot
), trial as (
  select jsonb_set(
    snapshot - 'registrations' - 'rules_sha',
    '{fees,year_disclaimer_patterns}',
    jsonb_build_array('^(?!.*Approximate[[:space:]]+yearly[[:space:]]+cost[[:space:]]+of[[:space:]]+(full-time[[:space:]]+)?tuition.*AUD[[:space:]]*[$][[:space:]]*[0-9]{1,3}(,[0-9]{3})+[[:space:]]+{year}([^0-9]|$)).*Fee information for {year} is not yet available'),
    false
  ) as proposed
  from s
)
select encode(sha256(convert_to(proposed::text, 'UTF8')), 'hex') as trial_rules_sha256,
       security.reader_rule_check_v1(
         'fees',
         'year_disclaimer_patterns',
         jsonb_build_array('^(?!.*Approximate[[:space:]]+yearly[[:space:]]+cost[[:space:]]+of[[:space:]]+(full-time[[:space:]]+)?tuition.*AUD[[:space:]]*[$][[:space:]]*[0-9]{1,3}(,[0-9]{3})+[[:space:]]+{year}([^0-9]|$)).*Fee information for {year} is not yet available'),
         'e55396d2-869a-46ef-9d17-841c7eab1313'::uuid
       ) as validation_void
from trial;

-- Expected trial SHA: d45efb15850d87c163ed2d861755275215cf908575aad6e536542f381dfece24; validator returns void.

-- 5. Review the service contract without invoking it.
select p.oid::regprocedure::text as signature,
       md5(pg_get_functiondef(p.oid)) as definition_md5,
       p.provolatile
from pg_proc p
where p.oid = 'security.reader_rule_set_v1(text,uuid,text,text,jsonb,text)'::regprocedure;
