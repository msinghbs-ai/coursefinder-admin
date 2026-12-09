-- v7.2 test set measure (read-only). Project fxcwkweaxjtknorudmwp.
-- Test set: active courses open to international students, title containing "nurs" or "diploma",
-- at CQU, CSU, Federation, VU and VU Sydney/Brisbane. Checks: English, academic, India, Nepal, scholarship.
-- Graduate Diploma rule (Platform Admin 9 Dec 2026 08:41): an all-country prior-qualification quote
-- from the university's own page counts for India and Nepal; a lead-in sentence does not.
with ctry as (select id, iso_alpha2 from ref.countries where iso_alpha2 in ('IN','NP')),
ts as (
  select c.id, c.provider_id, c.study_level_id, c.canonical_title t,
         case c.provider_id
           when 'f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6' then 'CQU'
           when 'f34fae5e-b5b9-4c82-a6ca-44bf0803020e' then 'CSU'
           when '9cc8ef21-52ec-4c18-849a-598ba1072459' then 'Federation'
           when 'bac82321-ded7-4e10-a71d-b18f3ae4d1c7' then 'VU'
           else 'VU Sydney/Brisbane' end uni
  from catalogue.courses c
  where c.provider_id in ('f02d9d9b-0eb2-4f0e-8215-27a36ae63aa6','f34fae5e-b5b9-4c82-a6ca-44bf0803020e',
                          '9cc8ef21-52ec-4c18-849a-598ba1072459','bac82321-ded7-4e10-a71d-b18f3ae4d1c7',
                          '0f5373c8-d724-4303-9267-739530a5ce53')
    and c.open_to_international and c.lifecycle_status = 'active'
    and (c.canonical_title ilike '%nurs%' or c.canonical_title ilike '%diploma%')),
lvl as (  -- a row for the course itself, or the university's level row for the course's level
  select ts.id course_id, p.country_code, p.status
  from ts join catalogue.provider_entry_matrix p
    on p.course_id = ts.id
    or (p.course_id is null and p.matrix_kind = 'provider_minimum' and p.provider_id = ts.provider_id and p.study_level_id = ts.study_level_id)
  where p.status = 'active'),
m as (
  select ts.*,
    exists (select 1 from catalogue.course_english_requirements e where e.course_id = ts.id and e.status = 'active') eng,
    exists (select 1 from catalogue.course_entry_requirements r where r.course_id = ts.id and r.status = 'active'
              and r.kind in ('prior_qualification','minimum_grade') and coalesce(r.quote,'') not ilike 'For your application to be considered%')
      or exists (select 1 from lvl where lvl.course_id = ts.id) acad,
    exists (select 1 from catalogue.course_entry_requirements r join ctry on ctry.id = r.country_id and ctry.iso_alpha2 = 'IN' where r.course_id = ts.id and r.status = 'active')
      or exists (select 1 from lvl where lvl.course_id = ts.id and lvl.country_code = 'IN') ind,
    exists (select 1 from catalogue.course_entry_requirements r join ctry on ctry.id = r.country_id and ctry.iso_alpha2 = 'NP' where r.course_id = ts.id and r.status = 'active')
      or exists (select 1 from lvl where lvl.course_id = ts.id and lvl.country_code = 'NP') nep,
    (ts.t ilike 'graduate diploma%' and exists (select 1 from catalogue.course_entry_requirements r where r.course_id = ts.id and r.status = 'active'
       and r.kind = 'prior_qualification' and r.country_id is null and r.quote not ilike 'For your application to be considered%')) gd,
    exists (select 1 from scholarship.course_mappings s where s.course_id = ts.id) sch,
    exists (select 1 from pipeline.enrichment_flags f where f.entity = 'course' and f.entity_key = ts.id::text and f.reason_code = 'not_offered' and f.state = 'raised') l4_not_offered
  from ts)
select uni, count(*) courses,
  count(*) filter (where eng) english,
  count(*) filter (where acad or gd) academic,
  count(*) filter (where ind or gd) india,
  count(*) filter (where nep or gd) nepal,
  count(*) filter (where sch) scholarship,
  count(*) filter (where eng and (acad or gd) and (ind or gd) and (nep or gd) and sch) all_five,
  count(*) filter (where l4_not_offered) awaiting_layer4_not_offered
from m group by rollup (uni) order by uni nulls last;
