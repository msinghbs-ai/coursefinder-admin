-- Read-only, review only. Each row is a lead only. Preserve both evidence IDs and every hold.
-- Title equality ignores case and edge whitespace, and is restricted to the same provider and course cohort.
with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) ,
unmapped as materialized (
select u.pid, u.name as provider,s.id as award_id,s.name as award, s.audience, s.source_url, p.read_status, p.evidence_id, r.state as round_state,r.close_date, d.decision,d.accepted,d.rejected,
 g.candidate_courses,g.matched_courses, g.computed_at, s.application_close_date, s.award_value_type
from uni u join scholarship.scholarships s on s.provider_id=u.pid
left join pipeline.scholarship_pages p on p.scholarship_id=s.id
left join pipeline.scholarship_round_states r on r.scholarship_id=s.id
left join pipeline.scholarship_scope_decisions d on d.scholarship_id=s.id
left join pipeline.scholarship_scope_suggestions g on g.scholarship_id=s.id
where s.lifecycle_status='active' and s.publication_status='published'
and not exists(select from scholarship.course_mappings m where m.scholarship_id=s.id and m.mapping_state='mapped')
), counts as (
select c.scholarship_id, c.status, count(*) as n
from unmapped x join scholarship.course_mapping_candidates c on c.scholarship_id=x.award_id group by 1,2
)
, named as materialized (
 select distinct u.award_id,u.pid,k->>'title' as title
 from unmapped u join pipeline.scholarship_pages p on p.scholarship_id=u.award_id
 cross join lateral jsonb_array_elements(case when jsonb_typeof(p.facts#>'{named_courses,titles}')='array' then p.facts#>'{named_courses,titles}' else '[]'::jsonb end) k
 where nullif(btrim(k->>'title'),'') is not null
), hits as (
 select n.award_id, n.title, count(distinct c.id) as matches, min(c.code) as course_code
 from named n left join courses c on c.pid=n.pid and lower(btrim(c.title))=lower(btrim(n.title)) group by 1,2
), titles as (
 select award_id, count(*) as names_found,count(*) filter(where matches<>1) as ambiguous_or_unmatched,
 string_agg(course_code,'|' order by course_code) filter(where matches=1) as title_leads
 from hits group by 1
), snapshot as (
select x.provider,x.pid as provider_id,x.award_id,x.award,x.audience,x.source_url,x.read_status,x.evidence_id, a.content_hash,
 a.storage_path is not null as stored, (a.source_url=x.source_url) as source_equal,j.reader_build as text_build, same_bytes.evidence_id as alternate_text_evidence, same_bytes.reader_build as alternate_text_build,
 nullif(trim(p.facts->>'eligibility_excerpt'),'') is not null as has_excerpt,
 coalesce(t.names_found,0) as names_found,coalesce(t.ambiguous_or_unmatched,0) as ambiguous_or_unmatched, t.title_leads,
 coalesce(p.facts#>'{named_courses,excluded}' <> '[]'::jsonb,true) as exclusions_or_unknown,
 x.round_state,x.close_date,x.application_close_date,x.award_value_type, x.decision,x.matched_courses,
 coalesce((select string_agg(distinct sc.include_exclude||'_'||sc.scope_type,',') from scholarship.scopes sc where sc.scholarship_id=x.award_id),'') as saved_scope,
 coalesce((select sum(n) from counts c where c.scholarship_id=x.award_id and c.status='needs_review'),0) as pending_pairs,
 coalesce((select sum(n) from counts c where c.scholarship_id=x.award_id and c.status='superseded'),0) as superseded_pairs
from unmapped x left join titles t on t.award_id=x.award_id left join pipeline.scholarship_pages p on p.scholarship_id=x.award_id
left join pipeline.evidence_artifacts a on a.id=x.evidence_id
left join lateral(select j.reader_build from pipeline.reader_job_results j where j.evidence_id=x.evidence_id and j.evidence_sha256=a.content_hash and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false' and nullif(trim(j.output->>'text'),'') is not null order by j.recorded_at desc limit 1) j on true
left join lateral(
 select t.evidence_id,t.reader_build from pipeline.evidence_artifacts b
 join pipeline.reader_job_results t on t.evidence_id=b.id and t.evidence_sha256=b.content_hash
 where j.reader_build is null and a.content_hash=b.content_hash and a.storage_path is not null
 and b.storage_path is not null and b.entity_id=x.award_id and b.evidence_type='scholarship_page' and b.source_url=a.source_url and b.source_url=x.source_url and b.id<>a.id
 and t.route='page_text_v1' and t.status='ok' and t.output->>'text_truncated'='false' and nullif(trim(t.output->>'text'),'') is not null
 order by t.recorded_at desc,t.evidence_id limit 1
) same_bytes on true
)
, checked as materialized (
 select x.*, e.evidence_type as linked_type, s.evidence_id as award_evidence_id,
 e.captured_at as page_captured_at,
 b.id as prepared_id, b.evidence_type as prepared_type, b.entity_id,
 b.captured_at as text_captured_at,
 b.source_url=x.source_url and b.content_hash=x.content_hash as same_source_and_hash,
 security.scholarship_award_item_v1(x.evidence_id) as current_check,
 security.scholarship_award_item_v1(b.id) as input_check
 from snapshot x join scholarship.scholarships s on s.id=x.award_id
 left join pipeline.evidence_artifacts e on e.id=x.evidence_id
 left join pipeline.evidence_artifacts b on b.id=coalesce(x.alternate_text_evidence,x.evidence_id)
), inputs as (
 select c.*, coalesce(input_check#>>'{parts,0,text}','') as body,
 input_check#>>'{parts,0,title}' as page_title,
 (input_check->>'scholarship_id'=award_id::text and input_check->>'provider_id'=provider_id::text and prepared_type='scholarship_page' and entity_id=award_id) as identity_ok
 from checked c
)
select provider,provider_id,award,award_id,round_state,read_status,source_url,evidence_id,linked_type,page_captured_at,award_evidence_id,content_hash,prepared_id,prepared_type,text_captured_at,
 case when not coalesce(identity_ok,false) then 'HOLD' when prepared_id=evidence_id then 'DIRECT' else 'OTHER_ID_CHECK_BOTH' end as binding,
 coalesce(text_build,alternate_text_build) as reader_build,
 coalesce(current_check->>'refused',case when current_check->>'scholarship_id'=award_id::text then 'OWN_PAGE' else 'IDENTITY_HOLD' end) as current_result,
 case when not stored or content_hash !~ '^[0-9a-f]{64}$' or not coalesce(same_source_and_hash,false) then 'SOURCE_HOLD'
 when not coalesce(identity_ok,false) or nullif(trim(body),'') is null then 'IDENTITY_OR_TEXT_HOLD'
 when read_status is distinct from 'read' then 'PAGE_STATUS_HOLD'
 when provider_id='543b87b8-f0dd-4bc7-80d6-76252cfaabec' and position('#award-' in source_url)>0 and body like '%Citizenship Australian citizen New Zealand citizen%' and body like '%Browse by:%' then 'SEARCH_CARD_ONLY'
 when provider_id='543b87b8-f0dd-4bc7-80d6-76252cfaabec' and position(lower(award) in lower(page_title))=0 then 'VERIFY_TITLE'
 else 'REVIEW_DETAIL' end as input_class,
 length(body) as input_chars,
 names_found,ambiguous_or_unmatched, title_leads,exclusions_or_unknown,has_excerpt,close_date,application_close_date,award_value_type,decision,matched_courses,saved_scope,pending_pairs,superseded_pairs
from inputs order by provider,award,award_id;
