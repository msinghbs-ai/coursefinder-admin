-- PASTE-20261204-s1605-description-summary-route.sql (CF-247 s1605, S1-Build, 4 Dec 2026; Platform Admin 4 Dec 16:02 P0)
-- Run once in the Supabase SQL editor of project fxcwkweaxjtknorudmwp (not coursefinder-demo). It widens the route list of pipeline.reader_jobs
-- by one route, description_summary_v1. An applied migration never drops a constraint, so this is a paste file.
-- Nothing else changes; every existing route stays.
begin;
alter table pipeline.reader_jobs drop constraint reader_jobs_route_check;
alter table pipeline.reader_jobs add constraint reader_jobs_route_check
  check (route = any (array['pdf_tables', 'fields_v1', 'calendar_v1', 'crawl_page', 'reparse', 'entry_tables_v1', 'page_meta_v1', 'description_v1', 'description_summary_v1']));
commit;
-- Read back (expect one row naming description_summary_v1):
select conname, pg_get_constraintdef(oid) from pg_constraint where conrelid = 'pipeline.reader_jobs'::regclass and conname = 'reader_jobs_route_check';
