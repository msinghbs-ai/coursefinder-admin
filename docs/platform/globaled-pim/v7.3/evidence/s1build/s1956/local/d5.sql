-- D5 new annual fee: 110955M holds a 2026 fee (its 2027 row is moved to 2026 locally) and no 2027 fee; the 2027 proof (6888) is offered.
set session_replication_role = replica;
update catalogue.course_fees set fee_year = 2026, source_fee_key = '110955M:d74:2026' where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
set session_replication_role = origin;
\i common_run.sql
select 'key', id, state, reason, settled_by, receipt_ids from pipeline.admit_ready_items where id = 6888;
select 'fees', fee_year, amount, status, source_fee_key from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year in (2026, 2027) order by fee_year;
