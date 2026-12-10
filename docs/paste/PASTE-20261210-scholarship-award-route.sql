-- PASTE-20261210-scholarship-award-route.sql (S2-Build, 10 Dec 2026; CF-247 PR B "Scholarship award read on the reader container", approved by name
-- by the Platform Admin 10 Dec 2026 10:42 AEDT, COORD-20261210-1045-BUILD). For the Platform Admin to run once.
-- Adds scholarship_award_v1 to the routes a reader job may carry (pipeline.reader_jobs.reader_jobs_route_check). An applied migration never drops a
-- constraint, so the widening is this paste file, as for s1605 and s1628. Nothing else changes; no row is touched.
-- Run after Pilot migration 20261214126000 (PR B) is live. Until then, an award job cannot open (the constraint refuses it), so nothing runs early.
-- Safe to run twice (the check is replaced in one transaction).
begin;
do $chk$
declare v text := pg_get_constraintdef((select oid from pg_constraint where conrelid = 'pipeline.reader_jobs'::regclass and conname = 'reader_jobs_route_check'));
begin
  if to_regprocedure('security.scholarship_award_lane_v1()') is null then
    raise exception 'Pilot migration 20261214126000 (PR B) is not live yet; stop and tell S2-Build';
  end if;
  if v <> 'CHECK ((route = ANY (ARRAY[''pdf_tables''::text, ''fields_v1''::text, ''calendar_v1''::text, ''crawl_page''::text, ''reparse''::text, ''entry_tables_v1''::text, ''page_meta_v1''::text, ''description_v1''::text, ''description_summary_v1''::text, ''page_text_v1''::text])))'
     and v not like '%scholarship_award_v1%' then
    raise exception 'reader_jobs_route_check is not the expected list; stop and tell S2-Build';
  end if;
end $chk$;
alter table pipeline.reader_jobs drop constraint reader_jobs_route_check;
alter table pipeline.reader_jobs add constraint reader_jobs_route_check check (route = any (array['pdf_tables', 'fields_v1', 'calendar_v1', 'crawl_page', 'reparse',
  'entry_tables_v1', 'page_meta_v1', 'description_v1', 'description_summary_v1', 'page_text_v1', 'scholarship_award_v1']));
select pg_get_constraintdef(oid) from pg_constraint where conrelid = 'pipeline.reader_jobs'::regclass and conname = 'reader_jobs_route_check';
commit;
