-- D15 legacy rollback without duplicate writes (scenario 19): admissions under s1957 (additional intake on 088691G, restored fee on 099434M),
-- then PASTE-S1957-ROLLBACK and PASTE-S1956-ROLLBACK, then the queue runs again: bodies return to the reviewed texts and nothing is written twice.
\set c '15fe6900-bb91-430e-96b6-4591cd8eee9c'
set session_replication_role = replica;
delete from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 and start_date = '2027-08-09';
update pipeline.admit_ready_items set state = 'already_filled', reason = 'FIELD_ALREADY_FILLED', run_id = null where id = 6747;
update catalogue.course_fees set status = 'superseded' where id = '70ba743f-8832-48c5-88c4-887d6fec15fa';
set session_replication_role = origin;
\i common_run.sql
select 'receipts_before_rollback', count(*) from pipeline.admin_control_events where action = 'pilot_write_v1';
\i PASTE-S1957-ROLLBACK.sql
select 'md5_after_s1957_rollback', p.proname, md5(regexp_replace(p.prosrc, '^--[^\n]*(\n|$)', '', 'gn')) in ('59a0e4679de6f0335a544dd193831b88','f7f660de255192861a054edf79935f84','f6dca7db689dabbca2184e6ce6dbc658','cb011bd88c0c9d7cb66518d5915ce6ae','e10ef9866a8cb23810bfc80a114e8dfb','b346fbc5dfbf49c4a25fba9a1c4c4f2e')
  from pg_proc p join pg_namespace n on n.oid = p.pronamespace where n.nspname = 'security' and p.proname in ('native_fee_admit_v1','d74_fee_batch_v1','d74_intake_batch_v1','admit_ready_tick_v1','d74_write_refusal_reasons_v1','admit_no_decision_settle_v1') order by 2;
select 'build_key_kept', security.d74_build_key_v1();
\i common_run.sql
\i common_run.sql
\i /home/claude/coursefinder-admin/docs/paste/PASTE-S1956-ROLLBACK.sql
select 'tick_after_s1956_rollback', md5(regexp_replace(prosrc, '^--[^\n]*(\n|$)', '', 'gn')) = '31ccb6466b359f578ca6d178d0321c76' from pg_proc where oid = 'security.admit_ready_tick_v1()'::regprocedure;
\i common_run.sql
select 'receipts_after_rollbacks', count(*) from pipeline.admin_control_events where action = 'pilot_write_v1';
-- groups holding more than one active row (211 fee and 23 intake groups exist in the baseline copy)
select 'dup_active_rows', (select count(*) from (select course_id, fee_year from catalogue.course_fees where status = 'active' and audience = 'international' group by 1, 2 having count(*) > 1) x),
  (select count(*) from (select course_id, intake_year, start_date, campus_id from catalogue.course_intakes where status = 'active' group by 1, 2, 3, 4 having count(*) > 1) y);
