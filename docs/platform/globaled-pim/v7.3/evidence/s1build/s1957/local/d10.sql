-- D10 failure recovery (scenarios 13 and 16; back-off set to 10 s locally): the writer fails mid-run (a lock wait timeout on catalogue.course_fees from another session); the key is kept and retried
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null where id = 6888;
set session_replication_role = origin;
update pipeline.platform_toolset_settings set value = to_jsonb(10) where toolset_key = 'pipeline' and key = 'admit.transient_retry_backoff_seconds';
select 'tick1', left(security.admit_ready_tick_v1()::text, 120);
select 'prove', security.d74_proof_prove_v1()->>'pages_proved';
select pg_advisory_lock(42);
\! psql -h /tmp -p 55432 -U pgf -d demo_d10 -qAt -c "begin; lock table catalogue.course_fees in exclusive mode; select pg_sleep(6); commit;" >/dev/null 2>&1 &
select pg_sleep(1);
set lock_timeout = '2s';
select 'tick_during_failure', jsonb_path_query_array(security.admit_ready_tick_v1(), '$.ready.work[*] ? (@.claimed > 0)')::text;
reset lock_timeout;
select 'key_after_failure', id, state, left(reason, 80), settled_by, offers, next_at > now() from pipeline.admit_ready_items where id = 6888;
select 'fee_rows_after_failure', count(*) from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
select pg_sleep(11);
select 'tick_recovered', jsonb_path_query_array(security.admit_ready_tick_v1(), '$.ready.work[*] ? (@.claimed > 0)')::text;
select 'key_recovered', id, state, reason, settled_by, offers, receipt_ids from pipeline.admit_ready_items where id = 6888;
