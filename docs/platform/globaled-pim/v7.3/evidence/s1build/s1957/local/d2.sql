-- D2 single-field admission: 110955M holds no 2027 fee (removed locally); its undecided fee proof (key 6888) is offered.
\set c '(select id from catalogue.courses where course_code = ''110955M'')'
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
set session_replication_role = origin;
select 'fee_before', count(*) from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027 and status = 'active';
\i common_run.sql
select 'key', id, state, reason, settled_by, offers, receipt_ids from pipeline.admit_ready_items where id = 6888;
select 'fee_after', amount, status, basis, source_fee_key from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027 and status = 'active';
select 'receipt', e.id, e.action, e.detail->>'by', e.detail#>>'{after,amount}' from pipeline.admin_control_events e where e.action = 'pilot_write_v1';
select 'validation', o.state, o.receipt_event_id from pipeline.pilot_write_outcomes o where o.receipt_event_id in (select id from pipeline.admin_control_events where action = 'pilot_write_v1');
select 'batch', b.state, d.reason, d.receipt_id from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id = b.id where b.created_at > now() - interval '10 minutes';
