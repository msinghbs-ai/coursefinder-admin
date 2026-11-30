-- S1-API-Frontend-Delivery: Newcastle D13 before/after consumer snapshot (read-only).
-- Guards: G3 (Decision 266) - consumer API frozen; PC-20261130-D12-D13-AUTHORISED (data-only quarantine of e40af1f6 and 9446f6a9).
-- Run the same text before and after the quarantine; diff the two result sets. Only the two entry.min_scores rows may differ.
-- Courses: 0100472 = 4bfb0074-0095-4592-a5d6-b27a26cfdc41 ; 095149D = 0a61a615-6877-4c6e-808c-1ea001ed1fe1
-- Provider: 1822b40a-8b13-44dc-8c37-106ae31bb447, stable key provider:cricos:00109j (The University of Newcastle Language Centre, Sydney)
-- Search items carry no entry key, so the four search-item md5s must be IDENTICAL before and after.
with ids(code, course_id) as (values ('0100472','4bfb0074-0095-4592-a5d6-b27a26cfdc41'::uuid), ('095149D','0a61a615-6877-4c6e-808c-1ea001ed1fe1'::uuid)),
s as (
  select code, 'website_v2_course(code)' surface, public.website_v2_course(code) j from ids
  union all select code, 'website_v2_course(code,IN)', public.website_v2_course(code,'IN') from ids
  union all select code, 'website_v2_course(code,AU)', public.website_v2_course(code,'AU') from ids
  union all select code, 'website_v3_course(code)', public.website_v3_course(code) from ids
  union all select code, 'website_v3_course(code,IN)', public.website_v3_course(code,'IN') from ids
  union all select code, 'website_v3_course(code,AU)', public.website_v3_course(code,'AU') from ids
  union all select code, 'zoho_edge_course_lookup_v1(code)', public.zoho_edge_course_lookup_v1(code) from ids
  union all select code, 'api.zoho_course_lookup_v1(code)', api.zoho_course_lookup_v1(code) from ids
  union all select code, 'zoho_edge_scholarships_v1(code)', public.zoho_edge_scholarships_v1(code) from ids
  union all select code, 'entry_course_payload_v1(course,null)', security.entry_course_payload_v1(course_id, null) from ids
  union all select code, 'entry_course_payload_v1(course,IN)', security.entry_course_payload_v1(course_id, 'IN') from ids
  union all select code, 'entry_resolve_v3(course,IN)', security.entry_resolve_v3(course_id, 'IN') from ids
  union all select code, 'portal_course_snapshot_v1(course,IN)', (select to_jsonb(x) from (select pipeline.portal_course_snapshot_v1(array[course_id],'IN') x) q) from ids
  union all select 'search', 'website_v2_course_search(Mathematics Advanced)', public.website_v2_course_search('{"keyword":"Bachelor of Mathematics (Advanced)","provider_ids":["provider:cricos:00109j"]}'::jsonb,1,50,null)
  union all select 'search', 'website_v3_course_search(keyword Mathematics Advanced)', public.website_v3_course_search('{"keyword":"Bachelor of Mathematics (Advanced)","provider_ids":["provider:cricos:00109j"]}'::jsonb,1,50,null)
  union all select 'search', 'website_v2_course_search(keyword Psychological Science)', public.website_v2_course_search('{"keyword":"Bachelor of Psychological Science","provider_ids":["provider:cricos:00109j"]}'::jsonb,1,50,null)
  union all select 'search', 'website_v3_course_search(keyword Psychological Science)', public.website_v3_course_search('{"keyword":"Bachelor of Psychological Science","provider_ids":["provider:cricos:00109j"]}'::jsonb,1,50,null)
)
-- Volatile fields are removed before hashing: Zoho lookups carry a top-level generated_at and the Portal snapshot a snapshot_at, both set to now().
-- Search surfaces are hashed per course item (the item for the code in the row), not the whole page.
, n as (
  select code, surface,
    case when surface like '%search(%' then
           (select i from jsonb_array_elements(j->'items') i where i->>'course_code' = case when surface like '%Mathematics%' then '0100472' else '095149D' end)
         when jsonb_typeof(j)='object' then j - 'generated_at'
         when jsonb_typeof(j)='array' then (select jsonb_agg(e - 'snapshot_at') from jsonb_array_elements(j) e)
         else j end j
  from s)
select code, surface, md5(coalesce(j::text,'NULL')) md5_stable, length(coalesce(j::text,'')) len,
  coalesce(j::text,'') like '%base ATAR of 95%' has_atar95_text,
  coalesce(j::text,'') like '%$5,000 scholarship%' has_scholarship_quote,
  coalesce(j::text,'') ~ '"score": 95' has_score_95
from n order by code, surface;
