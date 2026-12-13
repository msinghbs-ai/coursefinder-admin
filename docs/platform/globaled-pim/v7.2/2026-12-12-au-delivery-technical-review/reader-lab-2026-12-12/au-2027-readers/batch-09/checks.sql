-- Batch 09 read-only reproduction. Do not add writer, refresh or admission calls.
-- Project: fxcwkweaxjtknorudmwp

-- 1. Validate the exact Flinders provider rule value against the live contract.
select security.reader_rule_check_v1(
  'all',
  'course_code_patterns',
  '["(?i)^https://handbook[.]flinders[.]edu[.]au/courses/[0-9]{4}/([a-z0-9]+)/?(?:[?][^#]*)?(?:#.*)?$"]'::jsonb,
  '0a42da16-8df1-4439-a929-4dfdd04b6d83'::uuid
);

-- 2. Emulate the pinned identifier-refresh selection without calling it.
with params as (
  select
    '0a42da16-8df1-4439-a929-4dfdd04b6d83'::uuid provider_id,
    '(?i)^https://handbook[.]flinders[.]edu[.]au/courses/[0-9]{4}/([a-z0-9]+)/?(?:[?][^#]*)?(?:#.*)?$'::text pattern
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

-- 3. Confirm editions and audiences without using them as field applicability.
select substring(l.url from '/courses/([0-9]{4})/') as url_edition,
       l.audience,
       count(*) as links,
       count(*) filter (where l.evidence_id is null) as missing_evidence
from catalogue.courses c
join catalogue.course_links l on l.course_id = c.id
where c.provider_id = '0a42da16-8df1-4439-a929-4dfdd04b6d83'::uuid
  and c.lifecycle_status = 'active'
  and l.status = 'active'
  and l.url ~* '^https://handbook[.]flinders[.]edu[.]au/courses/[0-9]{4}/[a-z0-9]+/?(?:[?][^#]*)?(?:#.*)?$'
group by 1, 2
order by 1, 2;

-- 4. Confirm no live provider rule or identifier was introduced by this review.
select id, field, rule_key, value, state
from pipeline.reader_rules
where provider_id = '0a42da16-8df1-4439-a929-4dfdd04b6d83'::uuid
  and state = 'active'
order by field, rule_key;

select count(*) as provider_course_code_identifiers
from catalogue.course_identifiers
where provider_id = '0a42da16-8df1-4439-a929-4dfdd04b6d83'::uuid
  and scheme = 'provider_course_code';

-- 5. Recheck the eight exact VU deadline evidence objects and active proof snapshot.
select distinct on (r.evidence_id)
       r.evidence_id, r.evidence_sha256, r.reader_build, r.rules_sha,
       r.value, r.checks
from pipeline.d74_proved_rows r
where r.field = 'deadline'
  and r.reporting_year = 2027
  and r.provider_id = 'bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid
  and r.evidence_id in (
    '37bb9a39-f435-428c-a5d0-cc382287538d'::uuid,
    '0eca2a80-0983-46bd-bb4b-39db1db64dde'::uuid,
    'ce77aa79-b6f1-4e26-b032-ce282f7db2f2'::uuid,
    'ecf71641-741a-4f19-b80d-1c97320040bc'::uuid,
    'bcb6e2e7-933a-496d-ba47-69aa0f5a0514'::uuid,
    '3e55d0d6-6060-4cdd-9618-e9327eee480e'::uuid,
    'e5dfe416-9cb0-4c96-9777-ab09f7d7946d'::uuid,
    '9a7706b0-c714-4ee1-b036-2db33d2179eb'::uuid
  )
  and r.rules_sha = 'e3fa4a4f933fd7113206e07dd2a7d0118427107baa3bc164405c752484a167cd'
order by r.evidence_id, r.created_at desc;

