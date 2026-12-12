-- UNSW read-only follow-up 12 December 2026. Counts only. No review action or activation.
with u as materialized (
  select c.id,c.course_code as code,(select max(l.url) from catalogue.course_links l where l.course_id=c.id and l.link_type='official_course' and l.status='active') as official
  from catalogue.courses c where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and c.lifecycle_status='active' and c.open_to_international
), page as materialized (
 select u.*,p.read_status,p.status as binding,a.source_url,a.storage_path is not null and nullif(a.content_hash,'') is not null as stored,
 j.output->>'text_truncated'='false' as full_text,position(upper(u.code) in upper(j.output->>'text'))>0 as mentions_code,
 upper((regexp_match(j.output->>'text','(?i)\mcricos\s+(?:course\s+)?code\s*:?\s*([0-9]{6}[A-Z0-9])\M'))[1]) as printed,
 (regexp_match(j.output->>'text','(?i)\mprogram(?:me)?\s+code\s*:?\s*([0-9]{4})\M'))[1] as program
 from u left join pipeline.coverage_course_pages p on p.course_id=u.id left join pipeline.evidence_artifacts a on a.id=p.evidence_id
 left join lateral (select output from pipeline.reader_job_results j where j.evidence_id=a.id and j.evidence_sha256=a.content_hash and route='page_text_v1' and status='ok' order by recorded_at desc,reader_version desc limit 1)j on true
), items as (
 select u.id,u.code,l.field_code,l.status,l.proposed_value v,l.id item_id
 from pipeline.layer4_review_items l join u on u.id=l.entity_id where l.id in ('0bb5b1bd-4961-4cb8-84bc-1b50911babd8','00a8a8e4-113e-40f5-b06a-b16d58879508','1c9485ac-765a-4f64-a2fb-e33cd964f812','8a68d6b1-b318-4c11-acf9-6c9693c7c4a8','b540e363-77ad-43fb-8206-fa1c227489f2','ccfd3461-7106-4722-94d6-19ca09b2d92a','071d1a60-ca20-44aa-9de1-9e8bd0b0fa5b','32830ad1-3d34-4a48-b3b4-237995871df9','efbca3ab-a5b4-4ea1-b865-45e347e4183e')
), sw as (
 select *, (select count(*) from catalogue.course_english_requirements r where r.course_id=i.id and r.status='active') active_tests,
 exists(select from pipeline.manual_locks m where m.entity='course' and m.entity_id=i.id and m.field='english') locked
 from items i where field_code='course_english'
), caps as (
 select i.code,i.status,r.status as row_status, i.item_id from items i
 join catalogue.course_entry_requirements r on r.id=(i.v#>>'{sample,0,id}')::uuid and r.course_id=i.id
 where i.field_code='course_entry_first_read' and (i.v->>'rows')::int=1 and r.min_entry_score=99.95 and r.kind='minimum_grade' and r.quote ilike '%maximum international ATAR of 99.95%'
), award as (
 select status,count(*) n from scholarship.course_mapping_candidates where scholarship_id='28e59737-a341-50b2-a972-4afa543c171c' group by status
)
select now() at time zone 'Australia/Melbourne' as melbourne_time,
 count(*) total, count(*) filter(where official is null) missing,
 count(*) filter(where official is null and binding='bound' and stored) as stored_bound_missing,
 count(*) filter(where official is null and full_text and mentions_code) as unlinked_text_hits,
 count(*) filter(where official=source_url and full_text and program is not null and code=printed) as stored_program_pairs,
 count(*) filter(where official=source_url and full_text and printed<>code and not mentions_code) as other_code_only,
 (select jsonb_agg(jsonb_build_array(code,status,jsonb_array_length(v->'english_requirements'),active_tests,locked) order by code) from sw) as english_checks,
 (select count(*) from caps where status='pending' and row_status='proposed') as pending_false_minima,
 (select jsonb_object_agg(status,n) from award) as international_student_award_candidates,
 (select count(*) from scholarship.course_mappings where scholarship_id='28e59737-a341-50b2-a972-4afa543c171c') as award_mappings
from page;
