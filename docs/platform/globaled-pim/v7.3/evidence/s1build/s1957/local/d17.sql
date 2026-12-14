-- D17 governance (scenarios 22, 23, 24, 26), one case per run (:action). 110955M's 2027 fee is absent locally and its proof (key 6888) is offered.
--   identity      - a second active course carries the same CRICOS code: the proof's course cannot be resolved, nothing is written (22)
--   shared_page   - the course page is bound to a second course too: one page, two courses, nothing is written (23)
--   bad_evidence  - the stored page's hash no longer matches its retained copy: nothing is written (24)
--   stale_config  - the university's fee reader rules change after proving (its own year sources): the page is proved again before anything is written (24)
select id as c from catalogue.courses where course_code = '110955M' \gset
select evidence_id as ev, provider_id as pv from pipeline.admit_ready_items where id = 6888 \gset
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = :'c' and fee_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, settle_detail = null,
  course_id = case when :'action' = 'identity' then null else course_id end, course_checked = case when :'action' = 'identity' then false else course_checked end where id = 6888;
-- identity: the reader's printed CRICOS on this page is changed to another course of the university (a wrong identity); the queue key starts unresolved
-- (a second course with the same CRICOS cannot exist: courses_stable_key_key refuses it)
update pipeline.reader_job_results x set output = jsonb_set(x.output, '{cricos}', to_jsonb((select course_code from catalogue.courses where provider_id = :'pv' and id <> :'c' and lifecycle_status = 'active' and course_code ~ '^[0-9]{6}[A-Z]$' order by id limit 1)))
 where x.evidence_id = :'ev' and :'action' = 'identity';
-- shared page: a second course of the university is bound to the same page address (one page per course is the table's key)
update pipeline.coverage_course_pages p set url = (select url from pipeline.coverage_course_pages where course_id = :'c'), status = 'bound', read_status = 'read'
 where p.course_id = (select q.course_id from pipeline.coverage_course_pages q where q.provider_id = :'pv' and q.course_id <> :'c' and q.status = 'bound' order by q.course_id limit 1) and :'action' = 'shared_page';
update pipeline.evidence_artifacts set content_hash = md5(content_hash) where id = :'ev' and :'action' = 'bad_evidence';
set session_replication_role = origin;
create temp table ev0 as select id from pipeline.admin_control_events;
select 'case', :'action';
select 'tick1', left(security.admit_ready_tick_v1()::text, 0);
select 'prove1', security.d74_proof_prove_v1()->>'pages_proved';
select 'proof_key_before', md5(security.d74_proof_key_v1(:'pv', 'fees', 2027)::text);
select setval(pg_get_serial_sequence('pipeline.reader_rules', 'id'), (select max(id) from pipeline.reader_rules)) where :'action' = 'stale_config';
insert into pipeline.reader_rules (scope, provider_id, field, rule_key, value, state, reason, created_by)
select r.scope, r.provider_id, 'fees', 'year_sources', (select g.value from pipeline.reader_rules g where g.provider_id is null and g.field = 'fees' and g.rule_key = 'year_sources' and g.state = 'active' limit 1),
       'active', 's1957 D17 local: the university gets its own fee year sources (same words as the global rule)', r.created_by
  from pipeline.reader_rules r where r.provider_id = :'pv' and r.rule_key = 'path_year_segment' and :'action' = 'stale_config';
select 'proof_key_after', md5(security.d74_proof_key_v1(:'pv', 'fees', 2027)::text), 'build_key', left(security.d74_build_key_v1(), 8);
select 'tick2', left(security.admit_ready_tick_v1()::text, 0);
select 'state_after_tick2', state, reason from pipeline.admit_ready_items where id = 6888;
select 'prove2', security.d74_proof_prove_v1()->>'pages_proved';
select 'tick3', left(security.admit_ready_tick_v1()::text, 0);
select 'tick4', left(security.admit_ready_tick_v1()::text, 0);
select 'key', id, state, reason, settled_by, course_id is not null from pipeline.admit_ready_items where id = 6888;
select 'fee_rows_2027', count(*) from catalogue.course_fees where fee_year = 2027 and course_id in (select id from catalogue.courses where course_code = '110955M');
select 'receipt', e.detail->>'table', (select course_code from catalogue.courses where id = (e.detail->>'course_id')::uuid), e.detail->'after'->>'amount', e.detail->'after'->>'start_date' from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.id not in (select id from ev0);
