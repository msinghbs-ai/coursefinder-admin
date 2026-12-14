-- D4 additional intake: 110955M keeps its February 2027 intake; the August one is missing locally; the intake proofs (21807, 21808) are offered.
set session_replication_role = replica;
delete from catalogue.course_intakes where course_id = (select id from catalogue.courses where course_code = '110955M') and intake_year = 2027 and intake_label = 'August';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id in (21807, 21808);
set session_replication_role = origin;
\i common_run.sql
select 'key', id, ordinal, state, reason, settled_by, offers from pipeline.admit_ready_items where id in (21807, 21808) order by id;
select 'intake', intake_label, start_date, status from catalogue.course_intakes where course_id = (select id from catalogue.courses where course_code = '110955M') and intake_year = 2027 order by start_date;
