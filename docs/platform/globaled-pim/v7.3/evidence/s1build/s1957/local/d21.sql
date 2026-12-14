-- D21 missing events (scenario 35): 110955M's fee is admitted with its receipt; the receipt event is then removed (simulated loss);
-- the next run holds the key RECEIPT_MISSING for its owner instead of reporting it admitted.
select id as c from catalogue.courses where course_code = '110955M' \gset
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = :'c' and fee_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0 where id = 6888;
set session_replication_role = origin;
\i common_run.sql
select 'key_written', id, state, reason, receipt_ids from pipeline.admit_ready_items where id = 6888;
set session_replication_role = replica;
delete from pipeline.admin_control_events where id in (select unnest(receipt_ids) from pipeline.admit_ready_items where id = 6888);
set session_replication_role = origin;
select 'tick', left(security.admit_ready_tick_v1()::text, 0);
select 'key_after_loss', id, state, reason, settle_detail->>'earlier_reason' from pipeline.admit_ready_items where id = 6888;
select 'reason_catalogued', class, owner from pipeline.admission_reason_catalogue where reason = 'RECEIPT_MISSING';
