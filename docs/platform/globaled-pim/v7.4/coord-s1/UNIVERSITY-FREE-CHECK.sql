-- University-free check: live database functions that hold a university's id, a course code or a university web address. Read only. Target nought; the number may only fall.
-- 1 January 2027, 21:20: by id 5, by code 1, by address 1 (and one by name, security.admin_layer2_ops_read, found by S2-Build-2): 8.
set transaction read only; set local statement_timeout='100s';
with f as materialized (select n.nspname||'.'||p.proname fn, regexp_replace(regexp_replace(p.prosrc,'--[^\n]*','','g'),'/\*.*?\*/','','gs') s from pg_proc p join pg_namespace n on n.oid=p.pronamespace
  where n.nspname in ('public','security','pipeline','catalogue','api','portal','search','website') and p.prokind in ('f','p')),
ids as (select f.fn, (regexp_matches(f.s,'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}','g'))[1] x from f)
select (select count(*) from f) functions,
 (select jsonb_agg(distinct fn) from ids where exists (select 1 from catalogue.providers p where p.id::text=ids.x)) by_id,
 (select jsonb_agg(distinct fn) from f where s ~ '\m[0-9]{6}[A-Z]\M') by_course_code,
 (select jsonb_agg(distinct fn) from f where s ~ '[a-z0-9-]+\.(edu\.au|ac\.nz)' and s !~ 'example\.(edu\.au|ac\.nz)') by_address;
