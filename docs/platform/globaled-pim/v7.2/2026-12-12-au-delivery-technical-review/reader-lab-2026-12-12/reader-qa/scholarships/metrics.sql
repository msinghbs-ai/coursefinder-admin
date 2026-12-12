-- Read-only AU baseline. The denominator covers all provider types.
-- Mapping counts include rows of any state.
with au as (
  select p.id from catalogue.providers p
  join ref.countries c on c.id=p.country_id
  where c.iso_alpha2='AU'
), pages as (
  select source, count(*) as n,
    count(*) filter (where read_status='read') as read,
    count(*) filter (where admit_status='admitted') as admitted
  from pipeline.scholarship_page_candidates join au on au.id=provider_id
  group by source
), published as (
  select s.id, s.provider_id, p.read_status,
    not exists(select 1 from scholarship.course_mappings m where m.scholarship_id=s.id) as unmapped
  from scholarship.scholarships s
  join au on au.id=s.provider_id
  left join pipeline.scholarship_pages p on p.scholarship_id=s.id
  where s.lifecycle_status='active' and s.publication_status='published'
), scope as (
  select read_status, count(*) as awards, count(*) filter (where unmapped) as unmapped
  from published group by read_status
)
select (select json_agg(pages) from pages) as discovery,
       (select json_agg(scope) from scope) as coverage;
