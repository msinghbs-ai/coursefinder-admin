drop schema if exists pipeline, catalogue, security, auth cascade;
create schema pipeline; create schema catalogue; create schema security; create schema auth;
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('fx.uid', true), '')::uuid $$;
create function security.pipeline_num_v1(k text, d numeric) returns numeric language sql stable as $$ select d $$;
create table catalogue.provider_entry_matrix (id uuid primary key default gen_random_uuid(), provider_id uuid, country_code text not null, level_label text, qualification_name text not null,
  benchmark_band text, min_value numeric, run_id uuid, status text, status_reason text, provenance jsonb,
  row_hash text generated always as (md5(coalesce(country_code,'') || '|' || coalesce(level_label,'') || '|' || coalesce(qualification_name,'') || '|' || coalesce(benchmark_band,''))) stored,
  updated_at timestamptz default now());
create unique index pem_one_active on catalogue.provider_entry_matrix (provider_id, row_hash) where status = 'active';
create table pipeline.admin_control_events (id bigserial primary key, area text, action text, target text, detail jsonb, actor text, created_at timestamptz default now());
