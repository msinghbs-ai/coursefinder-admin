-- D12 restoration rules (scenarios 08, 09 and 20). 099434M's 2027 fee (key ar:6683, written ADMITTED) goes missing locally in one of four ways:
--   superseded            - the engine's own row superseded with nothing active: restored from the stored page (08, 09: the same source key is reused)
--   withdrawn             - the row made inactive (a deliberate withdrawal): not restored (20)
--   deleted               - the row hard-deleted: nothing is resurrected (20)
--   superseded_then_delete - superseded, then a later fee row of the course deleted: not restored (20)
\set c '61091538-3407-4e76-ae5b-7a43db8d9df0'
\set f '70ba743f-8832-48c5-88c4-887d6fec15fa'
select 'case', :'action';
-- local copy only: the production receipt events of earlier writes are not in the copy; stand-ins are added so the receipt check sees them
insert into pipeline.admin_control_events (id, area, action, target, detail) overriding system value select r, 'fees', 'pilot_write_v1', 'local-stand-in', '{"local": "stand-in for a production receipt"}'::jsonb from (select distinct unnest(receipt_ids) r from pipeline.admit_ready_items where state = 'written') x where not exists (select from pipeline.admin_control_events e where e.id = x.r);
select 'key_before', state, reason from pipeline.admit_ready_items where id = 6683;
-- an out-of-band loss (the supersede guard refuses it through the writers, so it is made with triggers off); a withdrawal and a delete go through the triggers
set session_replication_role = replica;
update catalogue.course_fees set status = 'superseded' where id = :'f' and :'action' in ('superseded', 'superseded_then_delete');
set session_replication_role = origin;
update catalogue.course_fees set status = 'inactive' where id = :'f' and :'action' = 'withdrawn';
delete from catalogue.course_fees where id = :'f' and :'action' = 'deleted';
insert into catalogue.course_fees (course_id, fee_year, audience, fee_type, amount, currency_code, basis, status, source_fee_key)
  select :'c', 2027, 'international', 'provider_current_tuition', 1, 'AUD', 'annual', 'superseded', 'local-test-row' where :'action' = 'superseded_then_delete';
delete from catalogue.course_fees where source_fee_key = 'local-test-row';
select 'missing_now', security.admit_field_missing_v1(:'c', 'fees', 2027), 'restorable', security.admit_fee_restorable_v1(:'c', 2027);
\i common_run.sql
select 'key', id, state, reason, settled_by, settle_detail->>'restore_offers', receipt_ids from pipeline.admit_ready_items where id = 6683;
select 'fee', id, amount, status, source_fee_key from catalogue.course_fees where course_id = :'c' and fee_year = 2027;
select 'receipts', count(*), max(detail->>'restored') from pipeline.admin_control_events where action = 'pilot_write_v1' and detail->>'course_id' = :'c';
