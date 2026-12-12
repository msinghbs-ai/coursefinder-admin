-- Read-only scholarship-award-v1 quote checks. This query never calls the writer or the model.
with seed(award_id,text_evidence,expected_sha,basis,number_line,year_line,component) as (values
('51f0961d-3389-52c9-ab47-a43b72d44918'::uuid,'dde748f2-aceb-4697-8c2f-0492a323f247'::uuid,'6a3bc180bc5c6711f8e87eea6dffa5c2bb5c71711133f779b7d76e11a1fd0c31','standard_course_duration',582,504,20),
('679025c8-9788-50bd-ade1-a4213ba12ed3'::uuid,'861bdb77-2421-4bc7-86fc-75ca369385df'::uuid,'8c2a1d04ff0613b0bd424ded9500a03b4e5dacafed2e5e4e85e56f5e3e37028c','standard_course_duration',270,205,20),
('add65c4d-5739-535f-a71b-0a349c6eddfa'::uuid,'d2b08148-f558-4c75-bb49-54eace1a5a0f'::uuid,'b8c8d2d56878c383cc2994af041d51ea578b1cb15437586bda03f005b08e1211','first_year_only',218,205,20),
('c6f3ef08-ff69-5c34-a1c6-0852d7f21e39'::uuid,'3bbd914c-2e85-4e88-b710-fcbf0030185c'::uuid,'31b8f7dd7c720ac523df6b589657565d5af0b4d574f29c4229975c6ba692507d','standard_course_duration',216,205,10),
('e4766cf0-bc75-5d64-a94f-952edb8fba8e'::uuid,'915bfe58-4020-4c31-bea6-f00d0b2e0690'::uuid,'963343a8697e5b642befde05f53db7921dd7cc733654a53a4b6ab88292d6ae47','two_instalments',529,504,5000),
('e7019ce9-cd38-5f50-a763-2bae5ba30bb6'::uuid,'37f42dda-910e-4ced-86fd-b336a1ed0c6c'::uuid,'f995cc6b3e990317f8126106ec4bd6da482921a14a3a60c429145f5ec365321f','progression_hold',215,205,15),
('19fe1e58-380c-59d2-a295-1f3c7174bde0'::uuid,'1db00fce-6cc2-4337-accb-5f5c3d6f9410'::uuid,'4ea9dc540dc8fdc7215b1b5ddbb6cfda71c045330a84818bfcdbb7ca9e86e44d','standard_course_duration',580,504,20),
('c07a3a85-4196-54a8-a659-ccbfca67854c'::uuid,'340e479c-6af7-4bdd-9199-957561b20bd1'::uuid,'b620f4c8f99f4e42a6636e78182a57f2cf71eb5387033d054b4a231bf7113295','standard_course_duration',583,504,20)
), copies as (
select s.provider_id,s.source_id,s.name,s.academic_year,s.award_percentage,s.award_amount,s.award_duration_basis,s.study_start_label,s.source_url,p.evidence_id as linked_id, x.*, j.reader_build, j.output->>'text' body,j.output->'headings' headings
from seed x join scholarship.scholarships s on s.id=x.award_id
join pipeline.scholarship_pages p on p.scholarship_id=s.id
join pipeline.evidence_artifacts l on l.id=p.evidence_id and l.content_hash=x.expected_sha and l.source_url=s.source_url
join pipeline.evidence_artifacts a on a.id=x.text_evidence and a.content_hash=x.expected_sha and a.source_url=s.source_url and a.entity_id=s.id and a.evidence_type='scholarship_page'
join lateral(select j.reader_build,j.output from pipeline.reader_job_results j where j.evidence_id=a.id and j.evidence_sha256=x.expected_sha and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false' and j.reader_build='45a0b7eabcb9' order by j.recorded_at desc limit 1) j on true
where s.provider_id='fac03540-a412-4c76-a5ab-cd338d7760db' and s.lifecycle_status='active' and s.publication_status='published' and p.read_status='read' and a.source_url like 'https://www.ecu.edu.au/%'
), calc as (
select *,split_part(body,chr(10),number_line) as q, split_part(body,chr(10),year_line) y from copies
), answers as (
select *,security.scholarship_award_checks_v1(jsonb_build_object('name',name,'value', case when basis='two_instalments' then jsonb_build_object('quote',q,'kind','fixed_amount','amount',component) else jsonb_build_object('quote',q,'kind','percentage','percentage',component) end),body,provider_id) chk from calc
)
select provider_id,source_id,award_id,name,academic_year,study_start_label,award_percentage,award_amount,award_duration_basis,source_url,linked_id,text_evidence,expected_sha,reader_build,basis,component as checked_component,number_line,year_line, 
 (name ~ '^2027 ' and exists(select from jsonb_array_elements(headings) h where h->>'text'=name) and y ~* 'commenc.*2027') as edition_and_start,
 (chk->>'name')::boolean as name_ok, (chk->>'value')::boolean as component_quote_ok
from answers order by 4;
