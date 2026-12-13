-- Batch 08 read-only reproduction. Do not add writer or refresh calls.
-- Project: fxcwkweaxjtknorudmwp

-- 1. Validate the exact provider rule value against the live service contract.
select security.reader_rule_check_v1(
  'all',
  'course_code_patterns',
  '["(?i)^https://www[.]rmit[.]edu[.]au/study-with-us/levels-of-study/[^?#]*-((?:bp|bh|mc|mr|dr|gc|gd|ad)[0-9]{3}[a-z]?)/?(?:[?][^#]*)?(?:#.*)?$"]'::jsonb,
  '8e1adb6c-e069-43db-9584-bd054255e702'::uuid
);

-- 2. Emulate the pinned refresh selection without calling the mutating function.
with params as (
  select
    '8e1adb6c-e069-43db-9584-bd054255e702'::uuid provider_id,
    '(?i)^https://www[.]rmit[.]edu[.]au/study-with-us/levels-of-study/[^?#]*-((?:bp|bh|mc|mr|dr|gc|gd|ad)[0-9]{3}[a-z]?)/?(?:[?][^#]*)?(?:#.*)?$'::text pattern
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

-- 3. Confirm no live provider rule or identifier was introduced by this review.
select id, field, rule_key, value, state
from pipeline.reader_rules
where provider_id = '8e1adb6c-e069-43db-9584-bd054255e702'::uuid
  and state = 'active'
order by field, rule_key;

select count(*) as provider_course_code_identifiers
from catalogue.course_identifiers
where provider_id = '8e1adb6c-e069-43db-9584-bd054255e702'::uuid
  and scheme = 'provider_course_code';

-- 4. Scholarship year hold: the field is absent and no provider rule key can express it.
select p.canonical_name,
       count(*) filter (where s.lifecycle_status = 'active') as active,
       count(*) filter (where s.lifecycle_status = 'active' and s.academic_year is null) as missing_academic_year,
       count(*) filter (where s.lifecycle_status = 'active' and s.evidence_id is null) as missing_evidence,
       count(*) filter (where s.lifecycle_status = 'active' and s.source_url is null) as missing_url,
       count(*) filter (where s.lifecycle_status = 'active' and s.audience is null) as missing_audience
from catalogue.providers p
join scholarship.scholarships s on s.provider_id = p.id
where p.id in (
  '9109fe0c-9f44-4e2d-a136-eb00dec24701'::uuid,
  '9d22a19e-c3f7-4012-b738-17bc0b481e7f'::uuid
)
group by p.canonical_name
order by p.canonical_name;

select field, rule_key, value_kind, used_by
from pipeline.reader_rule_keys
where field ilike '%scholar%' or rule_key ilike '%academic_year%'
order by field, rule_key;

