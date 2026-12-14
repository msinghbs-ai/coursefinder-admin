-- D1 missing-field restoration and single-field admission: the 2027 fee of 099434M (ar:6683) is removed locally, the key is offered again.
\set c '61091538-3407-4e76-ae5b-7a43db8d9df0'
set session_replication_role = replica;
update catalogue.course_fees set status = 'superseded' where id = '70ba743f-8832-48c5-88c4-887d6fec15fa';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, offers = 0, attempts = 0, run_id = null, receipt_ids = null, receipt_id = null,
  batch_id = null, next_at = null, settle_detail = null where id = 6683;
set session_replication_role = origin;
select 'missing_before', security.admit_field_missing_v1(:'c', 'fees', 2027);
select 'tick1', left(security.admit_ready_tick_v1()::text, 300);
select 'prove', security.d74_proof_prove_v1()::text;
select 'tick2', left(security.admit_ready_tick_v1()::text, 600);
select 'tick3', left(security.admit_ready_tick_v1()::text, 300);
select 'key', id, state, reason, settled_by, offers, receipt_ids, settle_detail::text from pipeline.admit_ready_items where id = 6683;
select 'fee', id, amount, status, source_fee_key from catalogue.course_fees where course_id = :'c' and fee_year = 2027 order by status;
select 'receipts', id, target, detail->>'by', detail#>>'{after,amount}' from pipeline.admin_control_events where action = 'pilot_write_v1';
select 'validation', state, count(*) from pipeline.pilot_write_outcomes where receipt_event_id in (select id from pipeline.admin_control_events) group by 1, 2;
select 'trace', kind, detail->>'writer_state', detail->>'writer_reason', detail->'settled', detail->'items' from pipeline.admit_stage_trace order by id;
