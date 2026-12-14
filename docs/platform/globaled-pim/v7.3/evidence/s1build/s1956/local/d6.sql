-- D6 manual lock: as D2, with a manual lock on the course's fees
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
insert into pipeline.manual_locks (entity, entity_id, field, mode, set_by, set_at) values ('course', (select id from catalogue.courses where course_code = '110955M'), 'fees', 'value', '00000000-0000-0000-0000-000000000000', now());
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
set session_replication_role = origin;
\i common_run.sql
select 'key', id, state, reason, settled_by, receipt_ids from pipeline.admit_ready_items where id = 6888;
select 'fee_rows_2027', count(*) from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
select 'receipts', count(*) from pipeline.admin_control_events where action = 'pilot_write_v1';
select 'locked_update_audit', count(*) from pipeline.locked_field_updates;
