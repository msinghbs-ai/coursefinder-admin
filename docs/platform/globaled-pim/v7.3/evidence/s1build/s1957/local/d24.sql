-- D24 scenario 03 (whole row) after the Canberra binding remediation of 106359K (Platform Admin 15 Dec 2026 07:42). Governed route, as the
-- Platform Admin route as run in production (15 Dec 2026 07:52 AEDT): identity, registration, manual protections and blocks are checked; then
--   the university's course_page_preference reader rule (its official year page) is set,
--   security.binding_remediation_apply_v1 takes the plain address off the course (count guard 1) and security.binding_remediation_lift_v1 'release' returns it to the lanes,
--   security.course_page_refind_v1 binds the preferred own page that proves the course by its CRICOS code and records its read,
--   the rule is retired in the same transaction, so no other course moves.
-- (The re-find alone keeps a proven binding, and treats the plain address and its year page as one page, so both steps are needed.)
-- Then the course holds none of its 2027 fee, intakes or English requirement (removed locally) and all its keys are offered: fee, English and
-- intakes are admitted together, each with a receipt and an independent read-back.
\set c '18d3e041-d755-47cb-96bc-04af0e09fc60'
\set pv '0e1532b8-de30-4761-87fe-460684608633'
select 'binding_before', url, status, identity_basis, read_status from pipeline.coverage_course_pages where course_id = :'c';
-- local copy only: the copied rows are ahead of their id sequences
select setval(pg_get_serial_sequence('pipeline.admin_control_events', 'id'), (select max(id) from pipeline.admin_control_events));
select setval(pg_get_serial_sequence('pipeline.reader_rules', 'id'), (select max(id) from pipeline.reader_rules));
begin;
-- 1. identity from the stored evidence: the newest stored copy of the official 2027 page whose container reading prints the course's own CRICOS code
create temp table ev_pick as
  select e.id, e.content_hash from pipeline.evidence_artifacts e
   where e.source_url = 'https://www.canberra.edu.au/course/NPB001/1/2027' and e.content_hash ~ '^[0-9a-f]{64}$'
     and exists (select from pipeline.reader_job_results x where x.evidence_id = e.id and x.route = 'page_text_v1' and x.status = 'ok' and x.evidence_sha256 = e.content_hash)
     and exists (select from pipeline.reader_job_results x where x.evidence_id = e.id and x.route = 'fields_v1' and x.status = 'ok' and x.output->'cricos_codes' ? '106359K')
   order by e.created_at desc limit 1;
select 'identity_evidence', left(id::text, 8), left(content_hash, 12) from ev_pick;
select 'checks', (select lifecycle_status from catalogue.courses where id = :'c'),
  (select string_agg(registration_code || ':' || status, ',') from catalogue.course_registrations where course_id = :'c' and lower(scheme) = 'cricos'),
  (select count(*) from pipeline.manual_locks where entity = 'course' and entity_id = :'c'),
  (select count(*) from pipeline.course_page_blocks where course_id = :'c' and url like 'https://www.canberra.edu.au/course/NPB001/1/2027%'),
  (select count(*) from pipeline.page_rejections where course_id = :'c' and url like 'https://www.canberra.edu.au/course/NPB001/1/2027%'),
  (select count(*) from pipeline.coverage_course_pages where url = 'https://www.canberra.edu.au/course/NPB001/1/2027' and course_id <> :'c');
set local role postgres;
\set why 'Platform Admin 15 Dec 2026 07:42 (conditional release approval, Pilot #2258, item 1): Canberra binding remediation for 106359K to the official 2027 course page'
-- 2. the university's page preference (its official year page), set for this one course
select 'rule_set', security.reader_rule_set_v1('provider', :'pv', 'all', 'course_page_preference',
  jsonb_build_array('^https://www\.canberra\.edu\.au/course/[A-Z0-9]+/[0-9]+/{year}$'), :'why' || '; set for this one course and retired in the same transaction') is not null;
-- 3. the remediation route takes the plain address off the course (count guard 1), and the hold is released
select 'remediate', security.binding_remediation_apply_v1(:'pv', jsonb_build_array(jsonb_build_object('course_id', :'c', 'url', 'https://www.canberra.edu.au/course/NPB001/1',
  'class', 'superseded_by_year_page', 'also_links', '[]'::jsonb)), 1, 'Platform Admin 15 Dec 2026 07:42 (conditional release approval, Pilot #2258, item 1)', :'why') - 'batch_id' - 'note';
select 'lift', security.binding_remediation_lift_v1(:'c', 'release', :'why') ->> 'mode';
-- 4. the re-find binds the preferred own page that proves the course by its CRICOS code and records its read
select 'refind', security.course_page_refind_v1(:'c', :'why', true, 'S1-Build') - 'candidates';
-- 5. the preference is retired in the same transaction (broader Canberra application waits for review of the affected list)
select 'rule_retire', security.reader_rule_set_v1('provider', :'pv', 'all', 'course_page_preference', null, 'retired in the same transaction') is not null;
select 'rule_now_null', security.reader_rule_v1(:'pv', 'all', 'course_page_preference', null) is null;
reset role;
select 'links', string_agg(url || ':' || status, ' | ' order by url) from catalogue.course_links where course_id = :'c' and link_type = 'official_course';
commit;
select 'binding_after', url, status, identity_basis, read_status from pipeline.coverage_course_pages where course_id = :'c';
select 'other_bindings_changed', count(*) from pipeline.coverage_course_pages p where p.provider_id = :'pv' and p.course_id <> :'c' and p.bound_at > now() - interval '5 minutes';
create temp table ev0 as select id from pipeline.admin_control_events;
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = :'c' and fee_year = 2027;
delete from catalogue.course_intakes where course_id = :'c' and intake_year = 2027;
delete from catalogue.course_english_requirements where course_id = :'c';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, settle_detail = null where course_id = :'c';
set session_replication_role = origin;
select 'missing', f, security.admit_field_missing_v1(:'c', f, 2027) from unnest(array['fees', 'intakes', 'english']) f;
\i common_run.sql
\i common_run.sql
select 'key', id, field, state, reason, receipt_ids from pipeline.admit_ready_items where course_id = :'c' order by field, id;
select 'fee', amount, basis, status from catalogue.course_fees where course_id = :'c' and fee_year = 2027 and status = 'active';
select 'intake', start_date, status from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 and status = 'active' order by 2;
select 'english', count(*) from catalogue.course_english_requirements where course_id = :'c' and status = 'active';
select 'receipt', e.id, e.area, e.detail->>'table', coalesce(e.detail->'after'->>'amount', e.detail->'after'->>'start_date', e.detail->'after'->>'overall') from pipeline.admin_control_events e
 where e.id not in (select id from ev0) and e.action = 'pilot_write_v1' and e.detail->>'course_id' = :'c' order by e.id;
select 'readback', e.detail->>'table', exists (
  select from catalogue.course_fees f where e.detail->>'table' = 'catalogue.course_fees' and f.id = (e.detail->>'row_id')::uuid and f.status = 'active'
  union all select from catalogue.course_intakes x where e.detail->>'table' = 'catalogue.course_intakes' and x.id = (e.detail->>'row_id')::uuid and x.status = 'active'
  union all select from catalogue.course_english_requirements r where e.detail->>'table' = 'catalogue.course_english_requirements' and r.id::text = e.detail->>'row_id' and r.status = 'active') equal
 from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1' and e.detail->>'course_id' = :'c' order by e.id;
