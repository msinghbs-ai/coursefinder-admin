-- Batch 12 read-only reproduction. Do not add writer, re-find or admission calls.
-- Project: fxcwkweaxjtknorudmwp

-- 1. Validate the exact ANU provider rule value.
select security.reader_rule_check_v1(
  'all',
  'course_page_preference',
  '["(?i)^https://programsandcourses[.]anu[.]edu[.]au/{year}/program/(?:7410xmacts|7414xmacct|7420xmactp|basia|bcomm|bcomp|bgene|bmeds|bpnp|cnste|cpast|hcomp|mapac|mapf|vaaad|vantp|vapf)/?(?:[?][^#]*)?(?:#.*)?$"]'::jsonb,
  'e47a940d-186f-4a17-bb22-2b794b73248c'::uuid
);

-- 2. Confirm registration, active mapping and active rules. Later qualified v17 is not active.
select pr.registration_scheme,pr.registration_code,pr.status,pr.evidence_id,e.content_hash
from catalogue.provider_registrations pr
left join pipeline.evidence_artifacts e on e.id=pr.evidence_id
where pr.provider_id='e47a940d-186f-4a17-bb22-2b794b73248c'::uuid;

select version,state,encode(digest(mapping::text,'sha256'),'hex') mapping_sha256,
       qualification->>'reader_build' reader_build
from pipeline.uni_adapter_mapping_versions
where provider_id='e47a940d-186f-4a17-bb22-2b794b73248c'::uuid
order by version desc;

select id,field,rule_key,state,encode(digest(value::text,'sha256'),'hex') value_sha256
from pipeline.reader_rules
where provider_id='e47a940d-186f-4a17-bb22-2b794b73248c'::uuid
order by state,field,rule_key,id;

-- 3. Exact selected cases. Each target is already an active official link.
with selected(course_id,cricos,target_url,target_evidence,target_hash) as (values
 ('5b80fced-cdeb-400e-9eab-339c64a46a87'::uuid,'082710B','https://programsandcourses.anu.edu.au/2027/program/BASIA','370bec7c-7fa6-4150-b630-2d7783bc8e55'::uuid,'9977401e2176450cf30b50c16c4d29569895f7916144898721fe8df0489cf2f9'),
 ('144013da-086f-483a-b1f2-c758251640da'::uuid,'002289F','https://programsandcourses.anu.edu.au/2027/program/bcomm','55b42b2f-caa3-40d4-904f-567eefda3341'::uuid,'71933c19911437584b5e1b4bb43099c7e8d1f690d1d259e15c2cdc8b545c3cfd'),
 ('a5026049-5691-4110-8ea0-4f73f5176038'::uuid,'112692B','https://programsandcourses.anu.edu.au/2027/program/bcomp','23c2fa9f-de0c-43a9-9502-c2996c412412'::uuid,'ca8d6ee66e6f7e69a2fa79872ad1c769d88d9fd84d9fa5492c315db98c508a0d'),
 ('8454d823-b3b4-40c1-bc42-9a66d5bac111'::uuid,'112693A','https://programsandcourses.anu.edu.au/2027/program/hcomp','3ca93583-7073-4e9d-90e4-2b669fbc9def'::uuid,'2fd0311ddc8764c2ffe110ddc6a1f6429d0251cf193cebbd871ac9815b6bd937'),
 ('4b0938d4-2489-49b2-aae9-078053146f2e'::uuid,'064778J','https://programsandcourses.anu.edu.au/2027/program/bgene','980301df-2f14-4e0c-9e01-a5461b4ac8ce'::uuid,'ba501c12fe9b1c39bbdea1e079c4aedf9517a96c78cfaf9118b979dd8ded1948'),
 ('a04e0a76-d762-4644-912b-fd51ddc43eaa'::uuid,'036662J','https://programsandcourses.anu.edu.au/2027/program/BMEDS','33000233-1710-406a-a982-7a57ce2e3486'::uuid,'786905b797f0921d5b66c215aab6db8d46730f088426484331e52e8ad43e1c81'),
 ('b95cb2ac-0131-40d0-bd91-99412e2c5da7'::uuid,'114958J','https://programsandcourses.anu.edu.au/2027/program/bpnp','90bd6959-10dd-449a-a8b6-6e5544912ce7'::uuid,'f488e81066729970c1b673c07ef686c9a8d8d8d58c76420962d38cbe22fb7795'),
 ('0b77bda7-5f7e-4591-a795-59299285a2d2'::uuid,'119190A','https://programsandcourses.anu.edu.au/2027/program/cnste','d64dafa0-8aa9-4566-8b53-815dbf4135ec'::uuid,'ce4f1a241c42b44e9b998858030197801bbbd4ca3d9501d1717ae625047df6cf'),
 ('75bf8aaf-442c-4dab-9788-70a602b131d8'::uuid,'118565E','https://programsandcourses.anu.edu.au/2027/program/cpast','21cc8213-ddac-48be-83e0-7bdf284ea69d'::uuid,'2566b5ce0e2d62a59e3d92d5fd85a7eb7d52e00b586854af5121cf33d83b0ffe'),
 ('d5db8800-277d-4de4-a20a-804ec665358a'::uuid,'050800J','https://programsandcourses.anu.edu.au/2027/program/7414xmacct','538e4575-2a64-4d1c-90b8-9cb4301f1346'::uuid,'8f7f5570cf4d487c09f5ae16776c8f4555bc9838ac6a414d576447c123f3137b'),
 ('31c30d0c-0ec7-43a6-8482-0bd72ed9c086'::uuid,'079658E','https://programsandcourses.anu.edu.au/2027/program/7420xmactp','4b6bba89-c107-4b5f-a2e6-f6d173c69259'::uuid,'b8c08d3680c4d2e7df4eca123787d74d641a4e5de07cd501effc65984c3eb374'),
 ('5c055888-e6b5-4e61-a123-7c33fbf6bffb'::uuid,'050802G','https://programsandcourses.anu.edu.au/2027/program/7410xmacts','21b905e8-b1f4-426f-b889-5b74d95cd479'::uuid,'c7d639d8a88b771edc4ba2f177351cede03d75b625beca1d1194a585c844190e'),
 ('14e4d44f-f7a1-44b5-804c-24b2c66994da'::uuid,'108303K','https://programsandcourses.anu.edu.au/2027/program/VANTP','1167e503-121b-4748-81d9-e63833691fea'::uuid,'618e415d12f3d0bc6337938944f582c7e0bb3ef1702c589f30d9ca25143a032f'),
 ('93e68d2d-f307-4bc2-8ad7-98559e41cd1b'::uuid,'114811F','https://programsandcourses.anu.edu.au/2027/program/MAPF','c1f49444-ddd0-4b3b-b5d4-33e126f1d5f3'::uuid,'29c736fb46490ee1d0b674266733a2cf0162aa96588409cd9a66aea8206e7b1b'),
 ('2a5c5285-c9da-406d-83c2-468deefedc95'::uuid,'114812E','https://programsandcourses.anu.edu.au/2027/program/VAPF','774493dc-31a5-446b-8d8a-304dd44f9dde'::uuid,'0863b02cadc2014a6a2057f3af8be38d961fd92891975d16d27624ae9a835818'),
 ('df34dafe-26fd-45c5-bd84-1bf5329b04c6'::uuid,'103370F','https://programsandcourses.anu.edu.au/2027/program/mapac','601508c5-c8f3-416c-9c0b-19a627f4588e'::uuid,'3082eff41f8f523cb8a631248b60924053c7604328a7111ca31bf27bdf88f76a'),
 ('dce6922a-4c62-46f7-bb23-926a8a6229e3'::uuid,'108305H','https://programsandcourses.anu.edu.au/2027/program/VAAAD','ef60b1bc-1d70-45cc-a378-f5d2960fe76f'::uuid,'ae97669486c98e613f13683b4ce7f722fb2cbf9653834b1adf6b4ae1c318e305')
), reads as (
 select s.*,c.canonical_title,cp.url current_url,cp.evidence_id current_evidence,
        te.content_hash target_live_hash,
        tr.output target_output,cr.output current_output
 from selected s join catalogue.courses c on c.id=s.course_id
 join pipeline.coverage_course_pages cp on cp.course_id=s.course_id
 join pipeline.evidence_artifacts te on te.id=s.target_evidence
 left join pipeline.evidence_artifacts ce on ce.id=cp.evidence_id
 left join lateral (
   select r.output from pipeline.reader_job_results r
   where r.evidence_id=s.target_evidence and r.route='page_text_v1' and r.status='ok'
     and r.evidence_sha256 is not distinct from te.content_hash
   order by r.recorded_at desc limit 1
 ) tr on true
 left join lateral (
   select r.output from pipeline.reader_job_results r
   where r.evidence_id=cp.evidence_id and r.route='page_text_v1' and r.status='ok'
     and r.evidence_sha256 is not distinct from ce.content_hash
   order by r.recorded_at desc limit 1
 ) cr on true
)
select count(*) selected,
 count(*) filter(where target_live_hash=target_hash) target_hashes_match,
 count(*) filter(where target_url ~ '(?i)^https://programsandcourses[.]anu[.]edu[.]au/2027/program/(?:7410xmacts|7414xmacct|7420xmactp|basia|bcomm|bcomp|bgene|bmeds|bpnp|cnste|cpast|hcomp|mapac|mapf|vaaad|vantp|vapf)/?(?:[?][^#]*)?(?:#.*)?$') target_matches,
 count(*) filter(where not (current_url ~ '(?i)^https://programsandcourses[.]anu[.]edu[.]au/2027/program/(?:7410xmacts|7414xmacct|7420xmactp|basia|bcomm|bcomp|bgene|bmeds|bpnp|cnste|cpast|hcomp|mapac|mapf|vaaad|vantp|vapf)/?(?:[?][^#]*)?(?:#.*)?$')) current_excluded,
 count(*) filter(where security.course_page_key_v1('e47a940d-186f-4a17-bb22-2b794b73248c'::uuid,current_url)
                         is distinct from security.course_page_key_v1('e47a940d-186f-4a17-bb22-2b794b73248c'::uuid,target_url)) distinct_page_keys,
 count(*) filter(where exists(select 1 from jsonb_array_elements(case when jsonb_typeof(target_output->'codes')='array' then target_output->'codes' else '[]'::jsonb end)x where coalesce(x->>'kind','cricos')='cricos' and upper(x->>'code')=cricos)) target_prints_cricos,
 count(*) filter(where exists(select 1 from jsonb_array_elements(case when jsonb_typeof(current_output->'codes')='array' then current_output->'codes' else '[]'::jsonb end)x where coalesce(x->>'kind','cricos')='cricos' and upper(x->>'code')=cricos)) current_prints_cricos,
 count(*) filter(where exists(select 1 from catalogue.course_links l where l.course_id=reads.course_id and l.status='active' and l.link_type in('official','official_course') and security.d74_same_course_page_v1('e47a940d-186f-4a17-bb22-2b794b73248c'::uuid,l.url,target_url))) active_target_links,
 (select count(*) from pipeline.d74_proved_rows d where d.evidence_id in(select target_evidence from selected) and d.reporting_year=2027) target_year_proof_rows
from reads;

-- 4. Recheck locks, open official-link work and prior re-find receipts.
with selected(course_id) as (values
 ('5b80fced-cdeb-400e-9eab-339c64a46a87'::uuid),('144013da-086f-483a-b1f2-c758251640da'::uuid),
 ('a5026049-5691-4110-8ea0-4f73f5176038'::uuid),('8454d823-b3b4-40c1-bc42-9a66d5bac111'::uuid),
 ('4b0938d4-2489-49b2-aae9-078053146f2e'::uuid),('a04e0a76-d762-4644-912b-fd51ddc43eaa'::uuid),
 ('b95cb2ac-0131-40d0-bd91-99412e2c5da7'::uuid),('0b77bda7-5f7e-4591-a795-59299285a2d2'::uuid),
 ('75bf8aaf-442c-4dab-9788-70a602b131d8'::uuid),('d5db8800-277d-4de4-a20a-804ec665358a'::uuid),
 ('31c30d0c-0ec7-43a6-8482-0bd72ed9c086'::uuid),('5c055888-e6b5-4e61-a123-7c33fbf6bffb'::uuid),
 ('14e4d44f-f7a1-44b5-804c-24b2c66994da'::uuid),('93e68d2d-f307-4bc2-8ad7-98559e41cd1b'::uuid),
 ('2a5c5285-c9da-406d-83c2-468deefedc95'::uuid),('df34dafe-26fd-45c5-bd84-1bf5329b04c6'::uuid),
 ('dce6922a-4c62-46f7-bb23-926a8a6229e3'::uuid)
)
select
 (select count(*) from pipeline.manual_locks l where l.entity='course' and l.entity_id in(select course_id from selected) and l.field in('official_url','course_url','all')) blocking_locks,
 (select count(*) from pipeline.layer4_review_items i where i.entity_type='course' and i.entity_id in(select course_id from selected) and i.field_code='official_course_link' and i.status in('pending','claimed')) open_link_items,
 (select count(*) from pipeline.course_page_refinds r where r.course_id in(select course_id from selected) and r.reversed_at is null) prior_refinds;

