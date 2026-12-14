-- D13 additional intake through the queue (scenario 04, unattended): 088691G's August intake is absent locally; its keys keep their settled states
-- (6746 parked, 6747 already filled from an earlier pass). The tick offers 6747 once (presence) and the August intake is written; 6746 stays parked.
\set c '15fe6900-bb91-430e-96b6-4591cd8eee9c'
set session_replication_role = replica;
delete from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 and start_date = '2027-08-09';
update pipeline.admit_ready_items set state = 'not_lacking', reason = 'FIELD_HELD_LEFT_TO_SWEEP', settled_by = 'writer_state', run_id = null where id = 6746;
update pipeline.admit_ready_items set state = 'already_filled', reason = 'FIELD_ALREADY_FILLED', settled_by = 'own_disposition', run_id = null where id = 6747;
set session_replication_role = origin;
\i common_run.sql
\i common_run.sql
select 'key', id, state, reason, settled_by, settle_detail->>'presence_offers', receipt_ids from pipeline.admit_ready_items where id in (6746, 6747) order by id;
select 'intake', id, start_date, status from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 order by start_date;
select 'receipts', count(*) from pipeline.admin_control_events where action = 'pilot_write_v1' and detail->>'course_id' = :'c';
