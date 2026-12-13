-- Batch 10 read-only reproduction. Do not add writer, refresh or admission calls.
-- Project: fxcwkweaxjtknorudmwp

-- 1. Validate the exact Macquarie provider rule value.
select security.reader_rule_check_v1(
  'all',
  'course_code_patterns',
  '["(?i)^https://coursehandbook[.]mq[.]edu[.]au/[0-9]{4}/courses/([a-z][0-9]{6})/?(?:[?][^#]*)?(?:#.*)?$"]'::jsonb,
  '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid
);

-- 2. Emulate the pinned identifier refresh without calling it.
with params as (
  select
    '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid provider_id,
    '(?i)^https://coursehandbook[.]mq[.]edu[.]au/[0-9]{4}/courses/([a-z][0-9]{6})/?(?:[?][^#]*)?(?:#.*)?$'::text pattern
), codes as (
  select distinct l.course_id, upper(substring(l.url from p.pattern)) code
  from params p
  join catalogue.courses c on c.provider_id = p.provider_id
  join catalogue.course_links l on l.course_id = c.id
  where c.lifecycle_status = 'active'
    and l.status = 'active'
    and l.link_type in ('official_course', 'official')
    and substring(l.url from p.pattern) is not null
), judged as (
  select k.*,
         count(*) over (partition by k.course_id) codes_for_course,
         count(*) over (partition by k.code) courses_for_code
  from codes k
)
select
  count(*) as candidate_course_codes,
  count(*) filter (where codes_for_course = 1 and courses_for_code = 1) as unique_course_code_pairs,
  count(distinct code) filter (where courses_for_code > 1) as reused_codes,
  count(distinct course_id) filter (where courses_for_code > 1 or codes_for_course > 1) as conflict_courses
from judged;

-- 3. Verify editions, evidence and audience without using edition as another field's proof.
select substring(l.url from '/([0-9]{4})/') as url_edition,
       l.audience,
       count(*) as links,
       count(*) filter (where l.evidence_id is null) as missing_evidence
from catalogue.courses c
join catalogue.course_links l on l.course_id = c.id
where c.provider_id = '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid
  and c.lifecycle_status = 'active'
  and l.status = 'active'
  and l.url ~* '^https://coursehandbook[.]mq[.]edu[.]au/[0-9]{4}/courses/[a-z][0-9]{6}/?(?:[?][^#]*)?(?:#.*)?$'
group by 1, 2
order by 1, 2;

-- 4. Confirm no live Macquarie rule or identifier was introduced by this review.
select id, field, rule_key, value, state
from pipeline.reader_rules
where provider_id = '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid
  and state = 'active'
order by field, rule_key;

select count(*) as provider_course_code_identifiers
from catalogue.course_identifiers
where provider_id = '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid
  and scheme = 'provider_course_code';

-- 5. Deakin deadline evidence and dual-active mapping hold.
select r.evidence_id, r.evidence_sha256, r.reader_build, r.rules_sha,
       r.value, r.checks, ea.source_url, ea.content_hash
from pipeline.d74_proved_rows r
join pipeline.evidence_artifacts ea on ea.id = r.evidence_id
where r.evidence_id = '7e18bcf7-5398-481e-80a6-4b16a7fdaea2'::uuid
  and r.field = 'deadline'
  and r.reporting_year = 2027
  and r.rules_sha = 'fe464061a2ecca702e324a6aedcb42477995f2cc8789f2850f30f43fb2c27020'
order by r.created_at desc;

select version, state,
       encode(digest(mapping::text, 'sha256'), 'hex') as mapping_sha256,
       qualification ->> 'reader_build' as reader_build,
       qualification ->> 'settings_sha256' as settings_sha256
from pipeline.uni_adapter_mapping_versions
where provider_id = 'c5c5d225-3d4c-4e41-8275-78eddd261073'::uuid
  and state = 'active'
order by version;

select b.id, b.field, b.reporting_year, b.state, d.receipt_id,
       e.area, e.action, e.detail -> 'after' as written_value
from pipeline.d74_field_batches b
join pipeline.d74_row_dispositions d on d.batch_id = b.id
join pipeline.admin_control_events e on e.id = d.receipt_id
where d.receipt_id = 124863;

-- 6. JCU target-edition hold: target links exist but are inactive.
select l.status, substring(l.url from '/course/([0-9]{4})/') as edition,
       count(*) as links, count(*) filter (where l.evidence_id is not null) as with_evidence
from catalogue.course_links l
join catalogue.courses c on c.id = l.course_id
where c.provider_id = 'fe6af182-f5ca-4a3c-bfb4-b0773ff1b113'::uuid
  and l.url ~* '^https://handbook[.]jcu[.]edu[.]au/course/[0-9]{4}/[a-z0-9]+/?$'
group by l.status, 2
order by 2, l.status;

