-- Read only. Export the input column as an object, not an array or quoted string.
with courses as (with covered as materialized(select course_id from security.aer_covered_courses_v1()) select c.course_code as code,c.canonical_title as title,l.name as level,exists(select from covered x where x.course_id=c.id) as covered, c.provider_id, cp.status, (select case when count(*)=1 then max(k.url) end from catalogue.course_links k where k.course_id=c.id and k.link_type='official_course' and k.status='active') official, e.source_url as source,e.id as course_evidence,e.content_hash as course_sha, (regexp_match(j.output->>'text','(?i)\mprogram(?:me)?\s+code\s*:?\s*([0-9]{4})\M'))[1] program, upper((regexp_match(j.output->>'text','(?i)\mcricos\s+(?:course\s+)?code\s*:?\s*([0-9]{6}[A-Z0-9])\M'))[1]) printed
from catalogue.courses c join ref.study_levels l on l.id=c.study_level_id
 left join pipeline.coverage_course_pages cp on cp.course_id=c.id
 left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
 left join lateral(select output from pipeline.reader_job_results j where j.evidence_id=e.id and j.evidence_sha256=e.content_hash and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false' order by j.recorded_at desc limit 1) j on true where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and c.lifecycle_status='active' and c.open_to_international and l.name in ('Bachelor','Bachelor Honours Degree') order by c.course_code),
guide as (
 select a.source_url,a.id,a.content_hash sha256,j.output->>'text' body,
        j.output->>'text_truncated' truncated,j.reader_version,j.job_id
 from pipeline.evidence_artifacts a join pipeline.reader_job_results j
 on j.evidence_id=a.id and a.content_hash=j.evidence_sha256
 where a.id='4ad0ffa9-6e71-4132-99fb-6a75677b2c58' and j.route='page_text_v1' and j.status='ok'
 order by recorded_at desc limit 1
), matrix as (
 select course_label,jsonb_object_agg(qualification_name,coalesce(min_value::text,min_grade)) scores
 from catalogue.provider_entry_matrix where provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b'
 and evidence_id='eacb595d-68e8-470d-8215-15953e3ea12b'
 group by course_label having count(*)=count(distinct qualification_name)
), qualifications as (
 select course_label,jsonb_object_agg(qualification_label,coalesce(min_value::text,min_grade)) scores
 from catalogue.provider_qualification_requirements where provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b'
 and evidence_id='eacb595d-68e8-470d-8215-15953e3ea12b'
 group by course_label having count(*)=count(distinct qualification_label)
)
select jsonb_build_object(
 'guide',(select to_jsonb(g) from guide g),
 'courses',(select jsonb_agg(c order by code) from courses c where code in ('001916C','001919M','001920G')
         or program in ('3409','3502','3543') or title in ('Bachelor of Arts','Bachelor of Commerce (all specialisations)','Bachelor of Economics (All Majors)')),
 'matrix',(select jsonb_agg(m order by course_label) from matrix m),
 'qualifications',(select jsonb_agg(q order by course_label) from qualifications q)
) as input;
