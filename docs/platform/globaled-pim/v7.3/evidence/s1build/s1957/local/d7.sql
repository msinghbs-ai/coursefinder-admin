-- D7 duplicate prevention: D2, then the same key is offered twice more and the tick runs repeatedly
\i d2.sql
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
\i common_run.sql
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
\i common_run.sql
select 'dup_key', id, state, reason, settled_by, offers from pipeline.admit_ready_items where id = 6888;
select 'dup_fee_rows_active', count(*) from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027 and status = 'active';
select 'dup_receipts', count(*) from pipeline.admin_control_events where action = 'pilot_write_v1';
select 'dup_dispositions', d.reason, count(*) from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id where b.created_at > now() - interval '1 hour' group by 2;
