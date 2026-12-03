-- PASTE FILE (Platform Admin to run in the Supabase SQL editor, project fxcwkweaxjtknorudmwp). CF-247 s1596, decisions D26, D21, D31.
-- Prepared by S1-Build, 4 Dec 2026 (overnight brief WP2, WP3). Supersedes PASTE-C10-reader-jobs-entry-tables-route-2026-12-03.sql (SS-Pilot project):
-- run this one instead; if C10 has already been run, this one still applies.
--
-- What it does: lets the reader container open jobs on the three routes security.reader_job_open_v2 already serves but the table check on
-- pipeline.reader_jobs.route does not list: entry_tables_v1 (AER tables, s1588/s1590), page_meta_v1 (page outline for new universities, D26,
-- s1592) and description_v1 (course and provider descriptions, D21, s1592). Until it runs, every job on those routes is refused at open and
-- makes no reader_jobs row. Nothing is admitted by any of these routes.
-- Why a paste file: widening a check is a drop and re-add of the constraint, and an applied migration may not drop anything.
-- Safety: one transaction. It stops without changing anything unless the current check is exactly the five-route definition read on
-- 3 Dec 2026 or the six-route definition C10 would leave. Every route accepted today stays accepted; no data, function, setting, job or cron
-- changes. The last query reads the result back. To undo: run the same block with the five original routes.

begin;

do $pre$
declare d text := (select pg_get_constraintdef(c.oid) from pg_constraint c
                    where c.conname = 'reader_jobs_route_check' and c.conrelid = 'pipeline.reader_jobs'::regclass);
begin
  if d is distinct from 'CHECK ((route = ANY (ARRAY[''pdf_tables''::text, ''fields_v1''::text, ''calendar_v1''::text, ''crawl_page''::text, ''reparse''::text])))'
     and d is distinct from 'CHECK ((route = ANY (ARRAY[''pdf_tables''::text, ''fields_v1''::text, ''calendar_v1''::text, ''crawl_page''::text, ''reparse''::text, ''entry_tables_v1''::text])))' then
    raise exception 's1596 pre-check: pipeline.reader_jobs_route_check is not an expected definition; nothing changed (found: %)', d;
  end if;
end $pre$;

alter table pipeline.reader_jobs drop constraint reader_jobs_route_check;
alter table pipeline.reader_jobs add constraint reader_jobs_route_check
  check (route = any (array['pdf_tables', 'fields_v1', 'calendar_v1', 'crawl_page', 'reparse', 'entry_tables_v1', 'page_meta_v1', 'description_v1']::text[]));

comment on constraint reader_jobs_route_check on pipeline.reader_jobs is
  'Routes the reader container serves, the same list as security.reader_job_open_v2. entry_tables_v1, page_meta_v1 and description_v1 added by s1596 (4 Dec 2026; D31, D26, D21).';

commit;

-- Read-back (expect one row ending in 'page_meta_v1'::text, 'description_v1'::text])))):
select pg_get_constraintdef(oid) from pg_constraint
 where conname = 'reader_jobs_route_check' and conrelid = 'pipeline.reader_jobs'::regclass;
