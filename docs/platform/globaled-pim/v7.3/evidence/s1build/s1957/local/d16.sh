#!/usr/bin/env bash
# D16 resilience (scenarios 12, 14, 15, 17) on a disposable copy of the canonical rebuild. Local only.
# 12 four producers start the tick at once; 14 a tick is killed mid-write and the work restarts; 15 a committed run whose answer is lost is
# run again; 17 a proof claim left by a crashed prover is taken up by the next prover run.
set -uo pipefail
DB=demo_d16; P="psql -h /tmp -p 55432 -U pgf -d $DB -qAt"
psql -h /tmp -p 55432 -U pgf -d postgres -q -c "drop database if exists $DB" -c "create database $DB template ${TEMPLATE:-canon_rc2}" >/dev/null
reset_keys() { $P >/dev/null <<'SQL'
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = (select id from catalogue.courses where course_code = '110955M') and fee_year = 2027;
delete from catalogue.course_intakes where course_id = '15fe6900-bb91-430e-96b6-4591cd8eee9c' and intake_year = 2027 and start_date = '2027-08-09';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, receipt_ids = null, receipt_id = null, settle_detail = null where id in (6888, 6747);
set session_replication_role = origin;
SQL
}
state() { $P -c "select '$1', string_agg(id||':'||state||':'||coalesce(reason,'-'), ' ' order by id), (select count(*) from pipeline.admin_control_events where action = 'pilot_write_v1' and detail->>'course_id' in ((select id::text from catalogue.courses where course_code = '110955M'), '15fe6900-bb91-430e-96b6-4591cd8eee9c')) from pipeline.admit_ready_items where id in (6888, 6747)"; }
# 17: the first tick leaves proof claims; the prover "crashes" (never runs) and the claims age; the next prover run takes them up
reset_keys
$P -c "select security.admit_ready_tick_v1()" >/dev/null
$P -c "update pipeline.d74_proof_claims set claimed_at = now() - interval '3 hours', seen_at = now() - interval '3 hours' where state = 'claimed'"
$P -c "select 's17_stale_claims', count(*) from pipeline.d74_proof_claims where state = 'claimed'"
state s17_before
$P -c "select 's17_prove', security.d74_proof_prove_v1()->>'pages_proved'"
$P -c "select 's17_claims_left', count(*) from pipeline.d74_proof_claims where state = 'claimed'"
# 12: four producers start the tick at the same moment
t0=$(date +%s.%N)
for n in 1 2 3 4; do ( $P -c "select 's12_producer_$n', coalesce(security.admit_ready_tick_v1()->'ready'->>'busy', 'ran')" ) & done; wait
echo "s12_ms|$(python3 -c "print(round(($(date +%s.%N)-$t0)*1000))")"
$P -c "select security.admit_ready_tick_v1()" >/dev/null
state s12_after
$P -c "select 's12_dispositions', reason, count(*) from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id where d.course_id in ((select id from catalogue.courses where course_code = '110955M'), '15fe6900-bb91-430e-96b6-4591cd8eee9c') and b.created_at > now() - interval '10 minutes' group by 2"
# 15: the answer of a committed run is lost; the run is simply started again
$P -c "select security.admit_ready_tick_v1()" >/dev/null 2>&1
$P -c "select security.admit_ready_tick_v1()" >/dev/null 2>&1
state s15_after_reruns
# 14: a tick is killed while it waits to write (another session holds the fee and intake tables); the work restarts after.
# Fresh keys of 106359K (its 2027 fee and intakes absent locally; none decided yet in this job's fast path)
$P >/dev/null <<'SQL'
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = '18d3e041-d755-47cb-96bc-04af0e09fc60' and fee_year = 2027;
delete from catalogue.course_intakes where course_id = '18d3e041-d755-47cb-96bc-04af0e09fc60' and intake_year = 2027;
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, settle_detail = null where id in (10255, 10257, 10258);
set session_replication_role = origin;
SQL
$P -c "select security.admit_ready_tick_v1()" >/dev/null; $P -c "select security.d74_proof_prove_v1()" >/dev/null
( psql -h /tmp -p 55432 -U pgf -d $DB -qAt -c "begin; lock table catalogue.course_fees, catalogue.course_intakes in exclusive mode; select pg_sleep(8); commit;" >/dev/null 2>&1 ) &
sleep 1
( $P -c "select security.admit_ready_tick_v1()" >/dev/null 2>&1; echo "s14_killed_tick_exit|$?" ) &
sleep 2
$P -c "select 's14_terminated', count(*) from (select pg_terminate_backend(pid) from pg_stat_activity where datname = '$DB' and query like '%admit_ready_tick_v1%' and pid <> pg_backend_pid()) x"
wait
$P -c "select 's14_after_kill', string_agg(id||':'||state||':'||coalesce(reason,'-'), ' ' order by id), (select count(*) from pipeline.admin_control_events where action = 'pilot_write_v1' and detail->>'course_id' = '18d3e041-d755-47cb-96bc-04af0e09fc60') from pipeline.admit_ready_items where id in (10255, 10257, 10258)"

$P -c "select 's14_claimed_left', count(*) from pipeline.admit_ready_items where state = 'claimed'"
$P -c "select security.admit_ready_tick_v1()" >/dev/null; $P -c "select security.admit_ready_tick_v1()" >/dev/null
$P -c "select 's14_after_restart', string_agg(id||':'||state||':'||coalesce(reason,'-'), ' ' order by id), (select count(*) from pipeline.admin_control_events where action = 'pilot_write_v1' and detail->>'course_id' = '18d3e041-d755-47cb-96bc-04af0e09fc60') from pipeline.admit_ready_items where id in (10255, 10257, 10258)"
$P -c "select 's14_values', (select count(*) from catalogue.course_fees where course_id = '18d3e041-d755-47cb-96bc-04af0e09fc60' and fee_year = 2027 and status = 'active'), (select count(*) from catalogue.course_intakes where course_id = '18d3e041-d755-47cb-96bc-04af0e09fc60' and intake_year = 2027 and status = 'active')"

