drop schema if exists pipeline, catalogue, security, auth cascade;
create schema pipeline; create schema catalogue; create schema security; create schema auth;
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('fx.uid', true), '')::uuid $$;
create function security.current_role_rank() returns int language sql stable as $$ select coalesce(nullif(current_setting('fx.rank', true), '')::int, 0) $$;
create function security.pipeline_num_v1(k text, d numeric) returns numeric language sql stable as $$ select d $$;
create function security.admission_value_redact_v1(p jsonb) returns jsonb language sql immutable as $$ select p $$;
create table catalogue.courses (id uuid primary key, course_code text);
create table pipeline.admission_reason_catalogue (reason text primary key, stage text, class text, owner text, explanation text, retry_condition text, updated_at timestamptz default now());
create table pipeline.admit_ready_items (id bigint primary key, provider_id uuid, job_id uuid, field text, reporting_year int, evidence_id uuid, source text, source_row_id bigint,
  ordinal int, course_id uuid, course_checked boolean, backfilled boolean, proof_at timestamptz, queued_at timestamptz, state text, reason text, attempts int, next_at timestamptz,
  run_id bigint, selected_at timestamptz, batch_id uuid, row_number bigint, quote text, receipt_id bigint, receipt_at timestamptz, checked_at timestamptz, updated_at timestamptz,
  receipt_ids bigint[], settled_by text, offers int not null default 0);
create table pipeline.bulk_admission_receipts (id bigint primary key, field text, reporting_year int, course_id uuid, outcome text, reasons text[], received_at timestamptz);
create table pipeline.d74_proved_rows (id bigint primary key, created_at timestamptz, reader_build text, rules_sha text, proof_version text, evidence_sha256 text, route text, reader_version text, stored_by_job uuid, value jsonb, quote text);
create table pipeline.d74_proved_candidates (id bigint primary key, created_at timestamptz, reader_build text, rules_sha text, proof_version text, evidence_sha256 text, route text, reader_version text, stored_by_job uuid, year_source text, value jsonb, quote text, identity jsonb);
create table pipeline.d74_field_batches (id uuid primary key, provider_id uuid, job_id uuid, field text, reporting_year int, created_at timestamptz);
create table pipeline.d74_row_dispositions (batch_id uuid, evidence_id uuid, row_number bigint, course_id uuid, reason text, writer_reason text, receipt_id bigint, proof_ok boolean);
create table pipeline.pilot_write_outcomes (id bigint primary key, receipt_event_id bigint, state text, reason text, validated_at timestamptz, latency_ms int, consumer text);
