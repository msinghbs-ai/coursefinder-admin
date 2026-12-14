-- D3 two-field admission: 110955M holds neither its 2027 fee nor its 2027 intakes; fee key 6888 and intake keys 21807 (row 1) and 21808 (row 2) are offered.
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
delete from catalogue.course_intakes where course_id = (select id from catalogue.courses where course_code = '110955M') and intake_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id in (6888, 21807, 21808);
set session_replication_role = origin;
\i common_run.sql
select 'prove_again', security.d74_proof_prove_v1()->>'pages_proved';
select 'tick4', jsonb_path_query_array(security.admit_ready_tick_v1(), '$.ready.work[*] ? (@.claimed > 0)')::text;
select 'tick5_validated', security.admit_ready_tick_v1()#>>'{ready,validated}';
select 'key', id, field, ordinal, state, reason, settled_by, offers, receipt_ids from pipeline.admit_ready_items where id in (6888, 21807, 21808) order by id;
select 'fee', amount, status from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027 and status = 'active';
select 'intake', intake_label, start_date, status from catalogue.course_intakes where course_id = (select id from catalogue.courses where course_code = '110955M') and intake_year = 2027 order by start_date;
select 'receipts', area, count(*) from pipeline.admin_control_events where action = 'pilot_write_v1' group by area;
select 'validation', area, state, reason, count(*) from pipeline.pilot_write_outcomes where receipt_event_id in (select id from pipeline.admin_control_events) group by area, state, reason;
