-- PASTE-20261205-s1628-page-text-route.sql (S2-Build, 5 Dec 2026; CF-247 s1628, COORD-20261205-067 (2a)). For the Platform Admin to run once.
-- Adds page_text_v1 to the routes a reader job may carry (pipeline.reader_jobs.reader_jobs_route_check). An applied migration never drops a
-- constraint, so the widening is this paste file, as for s1605 (description_summary_v1). Nothing else changes; no row is touched.
-- Run after migration 20261213078600 (s1628) is live. Safe to run twice (the check is replaced in one transaction).
begin;
do $chk$
begin
  if pg_get_constraintdef((select oid from pg_constraint where conrelid = 'pipeline.reader_jobs'::regclass and conname = 'reader_jobs_route_check'))
     <> 'CHECK ((route = ANY (ARRAY[''pdf_tables''::text, ''fields_v1''::text, ''calendar_v1''::text, ''crawl_page''::text, ''reparse''::text, ''entry_tables_v1''::text, ''page_meta_v1''::text, ''description_v1''::text, ''description_summary_v1''::text])))'
     and pg_get_constraintdef((select oid from pg_constraint where conrelid = 'pipeline.reader_jobs'::regclass and conname = 'reader_jobs_route_check')) not like '%page_text_v1%' then
    raise exception 'reader_jobs_route_check is not the expected list; stop and tell S2-Build';
  end if;
end $chk$;
alter table pipeline.reader_jobs drop constraint reader_jobs_route_check;
alter table pipeline.reader_jobs add constraint reader_jobs_route_check check (route = any (array['pdf_tables', 'fields_v1', 'calendar_v1', 'crawl_page', 'reparse',
  'entry_tables_v1', 'page_meta_v1', 'description_v1', 'description_summary_v1', 'page_text_v1']));
select pg_get_constraintdef(oid) from pg_constraint where conrelid = 'pipeline.reader_jobs'::regclass and conname = 'reader_jobs_route_check';
commit;
