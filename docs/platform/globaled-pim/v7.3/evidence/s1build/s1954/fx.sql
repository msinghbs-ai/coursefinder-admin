drop schema if exists pipeline, catalogue, security, auth cascade;
create schema pipeline; create schema catalogue; create schema security; create schema auth;
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('fx.uid', true), '')::uuid $$;
create function security.current_role_rank() returns int language sql stable as $$ select coalesce(nullif(current_setting('fx.rank', true), '')::int, 0) $$;
create function security.pipeline_num_v1(k text, d numeric) returns numeric language sql stable as $$ select d $$;
create table catalogue.courses (id uuid primary key, course_code text);
create table pipeline.admit_ready_items (id bigint primary key, provider_id uuid, job_id uuid, field text, reporting_year int, evidence_id uuid, source text, ordinal int, course_id uuid,
  state text, reason text, settled_by text, offers int, attempts int, run_id bigint);
create table pipeline.d74_field_batches (id uuid primary key, provider_id uuid, job_id uuid, field text, reporting_year int, created_at timestamptz);
create table pipeline.d74_row_dispositions (batch_id uuid, evidence_id uuid, row_number bigint, course_id uuid, reason text, receipt_id bigint);
create table pipeline.d74_row_judgements (provider_id uuid, field text, reporting_year int, evidence_id uuid, row_number bigint, judgement_key text, reason text, batch_id uuid, judged_at timestamptz);
create table pipeline.fx_pages (job_id uuid, evidence_id uuid);
create table pipeline.fx_proofs (job_id uuid, evidence_id uuid, row_number bigint, course_id uuid, reason text);
create function security.d74_course_pages_v1(p uuid, j uuid) returns table(evidence_id uuid) language sql stable as $$ select evidence_id from pipeline.fx_pages where job_id = j $$;
create function security.d74_intake_proofs_v1(p uuid, j uuid, y int) returns table(evidence_id uuid, row_number bigint, course_id uuid, reason text) language sql stable as $$ select evidence_id, row_number, course_id, reason from pipeline.fx_proofs where job_id = j $$;
-- course A (000704A) and B
insert into catalogue.courses values ('00000000-0000-0000-0000-00000000000a','000704A'),('00000000-0000-0000-0000-00000000000b','068924E');
insert into pipeline.d74_field_batches values ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000c1','intakes',2027, now()-interval '5 days');
-- keys: 1 never offered; 2 page not in scope; 3 page in scope, no rows; 4 ordinal not in writer rows; 5 writer row for other course; 6 decided earlier; 7 eligible
insert into pipeline.admit_ready_items select n, '00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000c1','intakes',2027,
  ('00000000-0000-0000-0000-0000000000e'||n)::uuid,'proved_row',2,'00000000-0000-0000-0000-00000000000a','judged','NO_ROW_OFFERED','prior_judgement', case when n=1 then 0 else 1 end, 1, 9
  from generate_series(1,7) n;
insert into pipeline.fx_pages select '00000000-0000-0000-0000-0000000000c1', ('00000000-0000-0000-0000-0000000000e'||n)::uuid from generate_series(3,7) n;
insert into pipeline.fx_proofs values
 ('00000000-0000-0000-0000-0000000000c1','00000000-0000-0000-0000-0000000000e4',1,'00000000-0000-0000-0000-00000000000a','ROW_VERIFIED'),
 ('00000000-0000-0000-0000-0000000000c1','00000000-0000-0000-0000-0000000000e5',2,'00000000-0000-0000-0000-00000000000b','ROW_VERIFIED'),
 ('00000000-0000-0000-0000-0000000000c1','00000000-0000-0000-0000-0000000000e6',2,'00000000-0000-0000-0000-00000000000a','FIELD_ALREADY_FILLED'),
 ('00000000-0000-0000-0000-0000000000c1','00000000-0000-0000-0000-0000000000e7',2,'00000000-0000-0000-0000-00000000000a','ROW_VERIFIED');
insert into pipeline.d74_row_dispositions values ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000e6',2,'00000000-0000-0000-0000-00000000000b','FIELD_ALREADY_FILLED',null);
