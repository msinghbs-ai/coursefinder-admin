-- For the Platform Admin to paste, once S2-Acceptance has read it. COORD-S1 release 668 section 3. Author: S2-Build, 1 Jan 2027.
-- What: 13 official course links that are right and live in the catalogue, but left out of the search entry, because their source has no approval or is not named.
--   Federation University Australia, 10 courses: their links stand under the older source "official course pages" (www.federation.edu.au), which was never approved for links. Its newer source for the
--     same site is approved. This approves the older one for course links only: no fee, start or English value of it is approved.
--   Western Sydney University, 3 courses (064013K, 111250C, 114981K): their links name no source. They get the university's approved course-page source, which holds its other 257 links.
-- Not in it: Carleton (waits until after 4 January, release 668 section 2) and Monash 104589A (its link was ended on 5 December).
-- Nothing is deleted and no address changes. Tried on 1 Jan 2027 and rolled back: 1 approval, 3 links.
do $paste$
declare n integer;
begin
  insert into search.enrichment_source_gates (projection_code, domain_code, source_id, gate_status, approval_ref, approved_at, created_at, updated_at)
  values ('courses', 'official_course_url', '31c982b0-2e3b-4e32-b940-a8e6b1bbddf0', 'approved', 'COORD-S1 release 668 section 3; Platform Admin paste of 1 Jan 2027', now(), now(), now()) on conflict do nothing;
  get diagnostics n = row_count;
  if n <> 1 then raise exception 'the source has a row already; nothing is changed'; end if;
  update catalogue.course_links l set source_id = '523ab3ba-86be-47b0-83e2-fba0d46372bb', updated_at = now()
   where l.id in ('7abd66dd-14d4-4d49-8acd-be6aaa62d2bf', '0220a5ad-f7cb-4d61-ae07-af8444e872f7', '27770b40-f798-41d5-ab3b-12422376f3dd') and l.source_id is null and l.status = 'active' and l.link_type = 'official_course';
  get diagnostics n = row_count;
  if n <> 3 then raise exception 'expected 3 links without a source, found %; nothing is changed', n; end if;
  insert into search.refresh_requests (requested_by) values ('S2-Build paste: 13 official links');
end $paste$;

-- Read back about 10 minutes later: 13 of 13 shown
select count(*) links, count(*) filter (where d.official_course_url is not null) shown
  from catalogue.course_links l join search.course_documents d on d.course_id = l.course_id
 where l.link_type = 'official_course' and l.status = 'active'
   and (l.source_id = '31c982b0-2e3b-4e32-b940-a8e6b1bbddf0' or l.id in ('7abd66dd-14d4-4d49-8acd-be6aaa62d2bf', '0220a5ad-f7cb-4d61-ae07-af8444e872f7', '27770b40-f798-41d5-ab3b-12422376f3dd'));

-- The way back:
-- update search.enrichment_source_gates set gate_status = 'blocked', updated_at = now() where projection_code = 'courses' and domain_code = 'official_course_url' and source_id = '31c982b0-2e3b-4e32-b940-a8e6b1bbddf0';
-- update catalogue.course_links set source_id = null, updated_at = now() where id in ('7abd66dd-14d4-4d49-8acd-be6aaa62d2bf', '0220a5ad-f7cb-4d61-ae07-af8444e872f7', '27770b40-f798-41d5-ab3b-12422376f3dd');
