-- Read only. Active AU universities and university colleges with active international courses.
-- The two AER sets mirror security.aer_covered_courses_v1 on 12 December 2026. Check drift against the live resolver.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) ,
matrix_hits(course_id) as materialized (

  with lv as (select l.id, array_remove(array[l.id] || array(select l2.id from jsonb_array_elements_text(coalesce(security.toolset_setting('pipeline', 'entry.level_equivalents'), '[]'::jsonb)) p
                                                          join ref.study_levels l2 on l2.short_code = split_part(p, '=', 2) where split_part(p, '=', 1) = l.short_code), null) ids
              from ref.study_levels l),
  pm as (select m.provider_id, array_agg(distinct x) levels
           from catalogue.provider_entry_matrix m
           cross join lateral unnest(array_remove(array[m.study_level_id], null) || coalesce(security.entry_label_levels_v1(m.level_label), '{}'::uuid[])) x
          where m.status = 'active' and m.course_id is null and m.matrix_kind = 'provider_minimum' and m.min_grade is not null and m.grade_scale is distinct from 'none'
          group by 1)
  select co.id from catalogue.courses co join lv on lv.id = co.study_level_id join pm on pm.provider_id = co.provider_id and pm.levels && lv.ids
   where co.lifecycle_status = 'active'
  union
  select m.course_id from catalogue.provider_entry_matrix m
   where m.status = 'active' and m.course_id is not null and m.min_grade is not null and m.grade_scale is distinct from 'none'
), direct_hits(course_id) as materialized (
  select r.course_id from catalogue.course_entry_requirements r
   where r.status = 'active' and r.kind = 'override' and r.audience in ('international', 'all') and (r.min_grade is not null or r.min_entry_score is not null)
  union  -- s1000 (23 Nov 2026): rule 1 of the v3 resolver, the course page's own evidence-backed academic rows
  select r.course_id from catalogue.course_entry_requirements r
   where r.status = 'active' and r.kind in ('minimum_grade', 'prior_qualification', 'subject_prerequisite') and r.audience in ('international', 'all')
     and r.evidence_id is not null and nullif(btrim(r.quote), '') is not null
     and not (r.min_entry_score is not null and (coalesce(r.min_entry_score_basis, '') ~* '(\mage\M|years? (old|of age)|years (or|and) (over|older|above))' or r.quote ~* '(minimum age|years of age|years old)'))

), actual as materialized (select distinct course_id from security.aer_covered_courses_v1()),
flags as materialized (
  select c.pid, c.id, m.course_id is not null as matrix, d.course_id is not null as direct, a.course_id is not null as covered,
         exists(select from catalogue.course_links l where l.course_id=c.id and l.link_type='official_course' and l.status='active') as linked
  from courses c left join matrix_hits m on m.course_id=c.id left join direct_hits d on d.course_id=c.id left join actual a on a.course_id=c.id
), rollup as (
 select pid, count(*) as courses, count(*) filter(where not linked) as missing_links,
 count(*) filter(where not covered) as aer_gaps, count(*) filter(where not covered and linked) as aer_gaps_linked,
 count(*) filter(where matrix and not direct) as matrix_only, count(*) filter(where direct and not matrix) as direct_only, count(*) filter(where matrix and direct) as both,
 count(*) filter(where covered is distinct from (matrix or direct)) as resolver_drift
 from flags group by 1
), sources as (
 select provider_id as pid, count(*) as read_sources, count(*) filter(where read_via='firecrawl') as firecrawl_sources,
 count(*) filter(where exists (select from pipeline.reader_job_results j where j.route='entry_tables_v1' and j.evidence_id=s.evidence_id and j.evidence_sha256=s.content_hash and j.status='ok')) as entry_route_ok
 from pipeline.entry_matrix_sources s where status='read' group by 1
), aw as (
 select s.provider_id as pid, s.id, s.publication_status='published' as pub,
 exists(select from scholarship.course_mappings m where m.scholarship_id=s.id and m.mapping_state='mapped') as mapped,
 exists(select from pipeline.scholarship_pages p where p.scholarship_id=s.id and p.read_status='read') as detail_read,
 exists(select from pipeline.scholarship_pages p where p.scholarship_id=s.id and p.read_status='name_mismatch') as name_mismatch
 from scholarship.scholarships s where s.lifecycle_status='active'
), awards as (
 select pid, count(*) as awards, count(*) filter(where pub) as published, count(*) filter(where pub and not mapped) as unmapped,
 count(*) filter(where pub and not mapped and detail_read) as unmapped_read, count(*) filter(where pub and not mapped and name_mismatch) as unmapped_mismatch
 from aw group by 1
)
select u.name as provider, r.*, coalesce(read_sources,0) as read_sources, coalesce(firecrawl_sources,0) as firecrawl_sources,
 coalesce(entry_route_ok,0) as entry_route_ok, coalesce(awards,0) as awards, coalesce(published,0) as published, coalesce(unmapped,0) as unmapped,
 coalesce(unmapped_read,0) as unmapped_read, coalesce(unmapped_mismatch,0) as unmapped_mismatch
from uni u join rollup r using(pid) left join sources using(pid) left join awards using(pid)
order by r.aer_gaps desc, u.name, u.pid;
