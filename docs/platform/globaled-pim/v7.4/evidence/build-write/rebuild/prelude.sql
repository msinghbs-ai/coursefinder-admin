do $$ declare r text; begin foreach r in array array['anon','authenticated','service_role','authenticator','supabase_admin','supabase_auth_admin','supabase_storage_admin','supabase_read_only_user','dashboard_user','supabase_realtime_admin'] loop
 if not exists(select from pg_roles where rolname=r) then execute format('create role %I %s', r, case when r='service_role' then 'bypassrls' else '' end); end if; end loop; end $$;
grant anon, authenticated, service_role to authenticator;
create schema extensions; create schema vault; create schema auth; create schema storage; create schema graphql_public;
grant usage on schema extensions, auth to public;
create table auth.users(id uuid primary key default gen_random_uuid(), email text, raw_app_meta_data jsonb, raw_user_meta_data jsonb, created_at timestamptz default now(), last_sign_in_at timestamptz, banned_until timestamptz, deleted_at timestamptz, updated_at timestamptz, email_confirmed_at timestamptz, invited_at timestamptz, confirmed_at timestamptz, encrypted_password text, aud text, role text);
create table auth.sessions(id uuid primary key default gen_random_uuid(), user_id uuid, created_at timestamptz default now(), updated_at timestamptz, not_after timestamptz);
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$;
create function auth.role() returns text language sql stable as $$ select nullif(current_setting('request.jwt.claim.role',true),'') $$;
create function auth.jwt() returns jsonb language sql stable as $$ select coalesce(nullif(current_setting('request.jwt.claims',true),''),'{}')::jsonb $$;
create table storage.buckets(id text primary key, name text, public bool, file_size_limit bigint, allowed_mime_types text[], created_at timestamptz default now(), updated_at timestamptz);
create table storage.objects(id uuid primary key default gen_random_uuid(), bucket_id text, name text, owner uuid, owner_id text, metadata jsonb, user_metadata jsonb, created_at timestamptz default now(), updated_at timestamptz default now(), last_accessed_at timestamptz, path_tokens text[], version text);
create schema supabase_migrations; create table supabase_migrations.schema_migrations(version text primary key, name text, statements text[]);
