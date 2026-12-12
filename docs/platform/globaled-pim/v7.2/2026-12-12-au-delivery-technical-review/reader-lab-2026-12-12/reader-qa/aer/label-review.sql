-- Offline QA only. The suggested registrations below are manual hypotheses, never evidence of a match.
-- List every inactive grid label even when there is no candidate. Retain collisions with other registered courses.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) , covered as materialized (select course_id from security.aer_covered_courses_v1()),
roster as materialized (select c.id as course_id,code,title, l.url, cp.status, cp.evidence_id, e.content_hash, e.source_url,
 (select array_agg(distinct k[1]) from regexp_matches(j.body,'(?i)\mprogram(?:me)?\s+code\s*:?\s*([0-9]{4})\M','g') k) as programs,
 (select array_agg(distinct upper(k[1])) from regexp_matches(j.body,'(?i)\mcricos\s+(?:course\s+)?code\s*:?\s*([0-9]{6}[A-Z0-9])\M','g') k) as printed
 from courses c left join catalogue.course_links l on l.course_id=c.id and l.link_type='official_course' and l.status='active'
 left join pipeline.coverage_course_pages cp on cp.course_id=c.id left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
 left join lateral(select output->>'text' as body from pipeline.reader_job_results j where j.evidence_id=e.id and j.evidence_sha256=e.content_hash and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false' order by j.recorded_at desc limit 1) j on true
 where c.pid='22657140-1cb0-4fa7-91df-90518ea8b35b'
), labels as (
select m.course_label, count(*) as inactive_cells, max(m.evidence_id::text) as grid_evidence, count(distinct m.evidence_id) as grid_sources, max(m.content_hash) as grid_hash
from catalogue.provider_entry_matrix m where m.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and m.status='inactive'
and m.evidence_id='eacb595d-68e8-470d-8215-15953e3ea12b'
group by 1
), hypotheses(label,cricos,reason) as (values
  ('B Actuarial Studies/Law','082787C','Double degree. Confirm Law and Laws equivalent.'),
  ('B Advanced Science (Hons)/B Fine Arts','110670B','Same title also on 088869G.'),
  ('B Combined Law',null,'Umbrella heading. No unique course.'),
  ('B Commerce/B Fine Arts','110682J','Same title also on 077429A.'),
  ('B Cyber Security (Sydney)','119744E','Confirm Sydney campus and anomalous British Columbia cell.'),
  ('B Design','110651E','Same title and code conflict on 097695F.'),
  ('B Economics','001920G','All majors. Verify guide marker.'),
  ('B Economics/B Sc (Advanced Mathematics) (Hons)','088860F','Double degree. Verify abbreviation and honours scope.'),
  ('B Engineering (Hons) (Civil with Architecture)','059439D','Verify Civil Engineering with Architecture specialisation.'),
  ('B Engineering (Hons) (Elec)/M Engineering (Elec)','088841J','Verify both electrical specialisations.'),
  ('B Engineering (Hons) (Materials Science and Engineering)','088873A','Review single award only.'),
  ('B Engineering (Hons) (Mtrls Sc)/B Commerce','088870D','Verify abbreviated materials specialisation and double degree.'),
  ('B Engineering (Hons) (Mtrls Sc)/B Eng Sci (Chem Eng)','089471M','Chemical stream absent from catalogue title.'),
  ('B Engineering (Hons) (Mtrls Sc)/M Biomed Eng','088840K','Check superseded-looking alternative 042704J separately.'),
  ('B Fine Arts','110652D','Same title and code conflict on 097696E.'),
  ('B Food Science and Technology (Hons)','001881J','Technology absent from current catalogue title.'),
  ('B Medical Studies/MD','077423G','Do not include the additional Arts triple award.'),
  ('B Psychology (Hons)/Law','088835G','Verify Law and Laws equivalent.'),
  ('B Science Biotechnology (Hons)','088871C','Science label differs from Biotechnology title.'),
  ('B Science/B Education (Secondary)','075263A','Secondary absent from catalogue title.'),
  ('School B Commerce','001919M','Strip School prefix for review. Verify marker and all specialisations.')
), review as (
select l.*, h.cricos as suggested_only, h.reason, e.state as label_state, r.code, r.title, r.url, r.evidence_id as course_evidence, r.content_hash as course_hash,
 r.programs[1] as program, r.printed[1] as printed,
 (r.status='bound' and r.source_url=r.url and r.content_hash ~ '^[0-9a-f]{64}$' and cardinality(r.printed)=1 and cardinality(r.programs)=1 and r.printed[1]=r.code) as page_agrees,
 (select string_agg(o.code,'|' order by o.code) from roster o where o.code<>r.code and (o.title=r.title or o.url=r.url or o.programs && r.programs)) as check_other_codes,
 case when r.course_id is not null then exists(select from covered a where a.course_id=r.course_id) end as already_covered
from labels l left join hypotheses h on h.label=l.course_label left join roster r on r.code=h.cricos
left join catalogue.entry_course_links e on e.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and e.course_label=l.course_label
)
select case when label_state is distinct from 'unresolved' or grid_sources<>1 or grid_hash is distinct from 'be64345329d911fcaa1fab3b261f4529f39b32cd73832f4962f657f84112b0a9' then 'HOLD_STATE_CHANGED'
when suggested_only is null then 'HOLD_NO_UNIQUE_LABEL'
when page_agrees is not true then 'HOLD_PAGE'
when check_other_codes is not null then 'HOLD_MULTIPLE_IDENTITIES'
else 'HOLD_VERIFY_LABEL_SCOPE_AND_SCORE_TYPE' end as status, review.* from review order by course_label;
