-- Engine-AdmissionSingleQueue local canonical rebuild: Supabase platform stand-ins for a plain PostgreSQL 16 server.
-- Only objects the platform provides outside the application schema: roles, auth.uid/jwt, storage, vault, net, cron and the vector type.
-- None of them is on the admission path; each is a minimal stand-in so the live schema dump loads unchanged.
do $r$ declare r text; begin
  foreach r in array array['anon','authenticated','service_role','authenticator','supabase_admin','supabase_auth_admin','supabase_storage_admin',
    'supabase_realtime_admin','supabase_replication_admin','supabase_read_only_user','dashboard_user','pgbouncer','pgsodium_keyholder','pgsodium_keyiduser',
    'pgsodium_keymaker','supabase_functions_admin','postgres'] loop
    if not exists (select from pg_roles where rolname = r) then execute format('create role %I', r); end if;
  end loop;
end $r$;
create schema if not exists extensions;
create schema if not exists auth;
create schema if not exists storage;
create schema if not exists vault;
create schema if not exists net;
create schema if not exists cron;
create schema if not exists realtime;
create schema if not exists graphql;
create schema if not exists graphql_public;
create schema if not exists pgsodium;
create extension if not exists pgcrypto with schema extensions;
create extension if not exists "uuid-ossp" with schema extensions;
create extension if not exists pg_trgm with schema extensions;
create extension if not exists unaccent with schema extensions;
create extension if not exists citext with schema extensions;
create extension if not exists btree_gist with schema extensions;
create extension if not exists pg_stat_statements with schema extensions;
-- vector: a domain stand-in (no similarity operators); the dump's typmods are removed by the loader
create domain extensions.vector as real[];
create domain extensions.halfvec as real[];
-- auth
create table auth.users (id uuid primary key, email text, raw_app_meta_data jsonb, raw_user_meta_data jsonb, created_at timestamptz default now(),
  last_sign_in_at timestamptz, aud text, role text, deleted_at timestamptz, banned_until timestamptz, phone text, is_anonymous boolean default false);
create function auth.uid() returns uuid language sql stable as $f$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $f$;
create function auth.role() returns text language sql stable as $f$ select nullif(current_setting('request.jwt.claim.role', true), '') $f$;
create function auth.jwt() returns jsonb language sql stable as $f$ select coalesce(nullif(current_setting('request.jwt.claims', true), '')::jsonb, '{}'::jsonb) $f$;
create function auth.email() returns text language sql stable as $f$ select auth.jwt()->>'email' $f$;
-- storage
create table storage.buckets (id text primary key, name text, public boolean default false, created_at timestamptz default now(), owner uuid,
  file_size_limit bigint, allowed_mime_types text[]);
create table storage.objects (id uuid primary key default gen_random_uuid(), bucket_id text, name text, owner uuid, metadata jsonb,
  created_at timestamptz default now(), updated_at timestamptz default now(), last_accessed_at timestamptz, path_tokens text[]);
create function storage.foldername(text) returns text[] language sql immutable as $f$ select string_to_array($1, '/') $f$;
create function storage.filename(text) returns text language sql immutable as $f$ select (string_to_array($1, '/'))[array_length(string_to_array($1, '/'), 1)] $f$;
-- vault (no secrets locally)
create table vault.secrets (id uuid primary key default gen_random_uuid(), name text unique, description text, secret text, created_at timestamptz default now());
create view vault.decrypted_secrets as select id, name, description, null::text decrypted_secret, created_at from vault.secrets;
create function vault.create_secret(text, text default null, text default null) returns uuid language sql as $f$ select null::uuid $f$;
-- net: requests are recorded and never sent
create table net.http_request_queue (id bigserial primary key, method text, url text, headers jsonb, body jsonb, at timestamptz default now());
create function net.http_post(url text, body jsonb default '{}'::jsonb, params jsonb default '{}'::jsonb, headers jsonb default '{}'::jsonb, timeout_milliseconds integer default 5000)
returns bigint language sql as $f$ insert into net.http_request_queue (method, url, headers, body) values ('POST', url, headers, body) returning id $f$;
create function net.http_get(url text, params jsonb default '{}'::jsonb, headers jsonb default '{}'::jsonb, timeout_milliseconds integer default 5000)
returns bigint language sql as $f$ insert into net.http_request_queue (method, url, headers) values ('GET', url, headers) returning id $f$;
create table net._http_response (id bigint, status_code integer, content text, created timestamptz default now(), timed_out boolean, error_msg text);
-- cron: schedules are rows only, never run
create table cron.job (jobid bigserial primary key, schedule text, command text, nodename text default 'localhost', nodeport integer default 5432,
  database text default current_database(), username text default current_user, active boolean default true, jobname text);
create table cron.job_run_details (jobid bigint, runid bigserial primary key, job_pid integer, database text, username text, command text, status text,
  return_message text, start_time timestamptz, end_time timestamptz);
create function cron.schedule(job_name text, schedule text, command text) returns bigint language sql as $f$
  insert into cron.job (jobname, schedule, command) values (job_name, schedule, command) returning jobid $f$;
create function cron.schedule(schedule text, command text) returns bigint language sql as $f$
  insert into cron.job (schedule, command) values (schedule, command) returning jobid $f$;
create function cron.unschedule(job_name text) returns boolean language sql as $f$ with d as (delete from cron.job where jobname = job_name returning 1) select count(*) > 0 from d $f$;
create function cron.unschedule(job_id bigint) returns boolean language sql as $f$ with d as (delete from cron.job where jobid = job_id returning 1) select count(*) > 0 from d $f$;
create function cron.alter_job(job_id bigint, schedule text default null, command text default null, database text default null, username text default null, active boolean default null)
returns void language sql as $f$ update cron.job set schedule = coalesce(alter_job.schedule, job.schedule), command = coalesce(alter_job.command, job.command),
  active = coalesce(alter_job.active, job.active) where jobid = job_id $f$;
-- platform stand-ins: the schema privileges Supabase gives its roles
do $g$ declare s text; r text; begin
  foreach s in array array['auth','storage','vault','net','cron','extensions','realtime','graphql','graphql_public','pgsodium'] loop
    foreach r in array array['postgres','anon','authenticated','service_role','supabase_admin','authenticator'] loop
      execute format('grant usage on schema %I to %I', s, r);
      execute format('grant all on all tables in schema %I to postgres, service_role', s);
      execute format('grant execute on all functions in schema %I to %I', s, r);
    end loop;
  end loop;
end $g$;
