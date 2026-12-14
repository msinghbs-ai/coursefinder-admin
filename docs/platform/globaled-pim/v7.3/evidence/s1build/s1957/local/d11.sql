-- D11 additional intake (scenario 04): 088691G keeps its February 2027 intake; its August intake is absent locally; both proved rows (6746, 6747) are offered.
\set c '15fe6900-bb91-430e-96b6-4591cd8eee9c'
select 'intakes_before', string_agg(start_date::text||':'||status, ' ' order by start_date) from catalogue.course_intakes where course_id = :'c' and intake_year = 2027;
set session_replication_role = replica;
delete from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 and start_date = '2027-08-09';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0 where id in (6746, 6747);
set session_replication_role = origin;
select 'feb_row_id', id from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 and start_date = '2027-02-15' and status = 'active';
\i common_run.sql
select 'key', id, ordinal, state, reason, settled_by, receipt_ids from pipeline.admit_ready_items where id in (6746, 6747) order by id;
select 'intake', id, start_date, status, source_intake_key from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 order by start_date;
select 'receipt', e.detail->>'write', e.detail->'after'->>'start_date' from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'course_id' = :'c';
