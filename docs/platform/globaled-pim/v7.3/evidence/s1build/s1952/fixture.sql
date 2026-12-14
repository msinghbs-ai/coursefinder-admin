drop schema if exists pipeline, catalogue, security cascade;
create schema pipeline; create schema catalogue; create schema security;
create function security.pipeline_num_v1(k text, d numeric) returns numeric language sql stable as $$ select d $$;
create table catalogue.courses (id uuid primary key, provider_id uuid, lifecycle_status text);
create table catalogue.course_registrations (course_id uuid, scheme text, registration_code text);
create table pipeline.coverage_course_pages (evidence_id uuid, course_id uuid, status text);
create table pipeline.reader_job_item_results (job_id uuid, evidence_id uuid, status text, route text, output jsonb);
create table pipeline.admit_ready_items (id int primary key, state text, course_id uuid, course_checked boolean default false, evidence_id uuid, provider_id uuid, job_id uuid, field text, source text, updated_at timestamptz);
insert into catalogue.courses values ('9ec4d667-f6cb-5c5b-a953-de776ebd0b82','9c8bd546-2692-5963-8964-989ca2afb9f7','active'),('fcaffaba-ca80-5a66-91b6-6b561aa759e8','9c8bd546-2692-5963-8964-989ca2afb9f7','active'),('d66642f6-9ed3-54bc-ba14-9b96c5cf29a1','9c8bd546-2692-5963-8964-989ca2afb9f7','active'),('36855532-f6c3-53db-bfb5-0041bb13d31d','9c8bd546-2692-5963-8964-989ca2afb9f7','active'),('181ca2e3-ecec-518c-8a35-acb28ba61f03','9c8bd546-2692-5963-8964-989ca2afb9f7','active'),('d3211743-b373-5ead-96cf-c1855c8b14b5','e26773e7-4063-53ed-9652-578fd0f06d90','active');
insert into catalogue.course_registrations values ('9ec4d667-f6cb-5c5b-a953-de776ebd0b82','CRICOS','9ec4d667-f6cb-5c5b-a953-de776ebd0b82'),('fcaffaba-ca80-5a66-91b6-6b561aa759e8','CRICOS','fcaffaba-ca80-5a66-91b6-6b561aa759e8'),('d66642f6-9ed3-54bc-ba14-9b96c5cf29a1','CRICOS','d66642f6-9ed3-54bc-ba14-9b96c5cf29a1'),('36855532-f6c3-53db-bfb5-0041bb13d31d','CRICOS','36855532-f6c3-53db-bfb5-0041bb13d31d'),('181ca2e3-ecec-518c-8a35-acb28ba61f03','CRICOS','181ca2e3-ecec-518c-8a35-acb28ba61f03'),('d3211743-b373-5ead-96cf-c1855c8b14b5','CRICOS','d3211743-b373-5ead-96cf-c1855c8b14b5');
-- ar:180 shape: page E180 bound to 080523K, its reading prints 059113D
insert into pipeline.coverage_course_pages values ('616a74ac-3e85-5466-a5f6-1a8178199881','9ec4d667-f6cb-5c5b-a953-de776ebd0b82','bound'),('25e9f8d0-faff-5a57-836d-a6b6c54f75c2','d66642f6-9ed3-54bc-ba14-9b96c5cf29a1','bound'),('7c4efe61-efa3-59e1-a5e0-c61886661d0c','36855532-f6c3-53db-bfb5-0041bb13d31d','bound'),('44dc6f10-fcc7-5564-8f10-c61174508e35','d66642f6-9ed3-54bc-ba14-9b96c5cf29a1','bound'),('3eb4ddd1-c083-5f41-88e3-5cb1675ff919','d66642f6-9ed3-54bc-ba14-9b96c5cf29a1','bound'),('fb3ebfe5-a858-5fa3-a220-b98dab591793','9ec4d667-f6cb-5c5b-a953-de776ebd0b82','bound');
insert into pipeline.reader_job_item_results values
 ('c3c88f90-9dcf-5ee6-a054-1390ffdadf09','616a74ac-3e85-5466-a5f6-1a8178199881','ok','fields_v1','{"cricos":"059113D"}'),
 ('c3c88f90-9dcf-5ee6-a054-1390ffdadf09','25e9f8d0-faff-5a57-836d-a6b6c54f75c2','ok','fields_v1','{"cricos":"solo1"}'),
 ('c3c88f90-9dcf-5ee6-a054-1390ffdadf09','7c4efe61-efa3-59e1-a5e0-c61886661d0c','ok','fields_v1','{"cricos":"X1"}'),('c3c88f90-9dcf-5ee6-a054-1390ffdadf09','7c4efe61-efa3-59e1-a5e0-c61886661d0c','ok','fields_v1','{"cricos":"X2"}'),
 ('c3c88f90-9dcf-5ee6-a054-1390ffdadf09','44dc6f10-fcc7-5564-8f10-c61174508e35','ok','fields_v1','{"cricos":"NOPE"}'),
 ('c3c88f90-9dcf-5ee6-a054-1390ffdadf09','fb3ebfe5-a858-5fa3-a220-b98dab591793','ok','fields_v1','{"cricos":"OTHERUNI"}');
insert into pipeline.admit_ready_items(id, state, evidence_id, provider_id, job_id, field, source) values
 (1,'ready','616a74ac-3e85-5466-a5f6-1a8178199881','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','intakes','proved_row'),
 (2,'ready','25e9f8d0-faff-5a57-836d-a6b6c54f75c2','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','intakes','proved_row'),
 (3,'ready','7c4efe61-efa3-59e1-a5e0-c61886661d0c','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','intakes','proved_row'),
 (4,'ready','44dc6f10-fcc7-5564-8f10-c61174508e35','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','intakes','proved_row'),
 (5,'ready','3eb4ddd1-c083-5f41-88e3-5cb1675ff919','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','fees','candidate'),
 (6,'ready','fb3ebfe5-a858-5fa3-a220-b98dab591793','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','intakes','proved_row');
insert into pipeline.admit_ready_items(id, state, course_id, course_checked, evidence_id, provider_id, job_id, field, source) values (7,'ready','9ec4d667-f6cb-5c5b-a953-de776ebd0b82',true,'616a74ac-3e85-5466-a5f6-1a8178199881','9c8bd546-2692-5963-8964-989ca2afb9f7','c3c88f90-9dcf-5ee6-a054-1390ffdadf09','intakes','proved_row');
