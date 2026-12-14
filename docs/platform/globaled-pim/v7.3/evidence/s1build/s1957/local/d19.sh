#!/usr/bin/env bash
# D19 scale (scenarios 18, 28, 30, 31, 32, 33, 38) on a disposable copy. Local only; synthetic queue keys.
# Four producers submit the same 600 keys at once (queue keys for the university's real stored proofs, 600 distinct submissions numbered 1..600,
# each producer sending all 600): exactly 600 keys exist. One tick is cut off by a statement time-out mid-run (validator and writer
# included) and changes nothing. The queue then drains with the prover between runs. Every key ends in a recorded state.
set -uo pipefail
DB=demo_d19; P="psql -h /tmp -p 55432 -U pgf -d $DB -qAt"
psql -h /tmp -p 55432 -U pgf -d postgres -q -c "drop database if exists $DB" -c "create database $DB template ${TEMPLATE:-canon_rc2}" >/dev/null
$P -c "set session_replication_role = replica; delete from catalogue.course_fees f using (select distinct course_id from pipeline.admit_ready_items where field = 'fees' and course_id is not null order by 1 limit 30) c where f.course_id = c.course_id and f.fee_year = 2027"
$P -c "create table public.s1957_base as select * from pipeline.admit_ready_items"
$P -c "select setval(pg_get_serial_sequence('pipeline.admit_ready_items', 'id'), (select max(id) from pipeline.admit_ready_items))" >/dev/null  # local copy: the id sequence is behind the copied rows
t0=$(date +%s.%N)
for n in 1 2 3 4; do ( $P -c "insert into pipeline.admit_ready_items (provider_id, job_id, field, reporting_year, evidence_id, source, source_row_id, ordinal, course_id, course_checked, proof_at)
  select b.provider_id, b.job_id, b.field, b.reporting_year, b.evidence_id, 'candidate', 900000000 + g, b.ordinal, b.course_id, b.course_id is not null, now()
    from generate_series(1, 600) g join lateral (select * from public.s1957_base order by id offset (g - 1) % 324 limit 1) b on true
  on conflict (source, source_row_id) do nothing returning 1" | wc -l | sed "s/^/s28_producer_${n}_inserted|/" ) & done; wait
echo "s28_submit_ms|$(python3 -c "print(round(($(date +%s.%N)-$t0)*1000))")"
$P -c "select 's28_keys', count(*) from pipeline.admit_ready_items where source_row_id > 900000000"
$P -c "select 's28_ready_total', count(*) from pipeline.admit_ready_items where state = 'ready'"
# 38: a run cut off by a time-out changes nothing
$P -c "select security.admit_ready_tick_v1()" >/dev/null; $P -c "select security.d74_proof_prove_v1()" >/dev/null
before=$($P -c "select md5(string_agg(id||state||coalesce(reason,''), ',' order by id)) from pipeline.admit_ready_items")
$P -c "set statement_timeout = '60ms'; select security.admit_ready_tick_v1()" 2>&1 | grep -o "canceling statement.*" | head -1 | sed 's/^/s38_cut_off|/'
after=$($P -c "select md5(string_agg(id||state||coalesce(reason,''), ',' order by id)) from pipeline.admit_ready_items")
echo "s38_unchanged_by_cut_off|$([ "$before" = "$after" ] && echo t || echo f)"
# drain
t1=$(date +%s.%N); i=0
while :; do i=$((i+1))
  r=$($P -c "select (x->'ready'->>'claimed')||' '||(x->'ready'->>'written')||' '||(x->'ready'->>'validated') from (select security.admit_ready_tick_v1() x) y")
  p=$($P -c "select security.d74_proof_prove_v1()->>'pages_proved'")
  echo "s32_run|$i|claimed written validated: $r|proved $p"
  left=$($P -c "select count(*) from pipeline.admit_ready_items where state in ('ready','claimed','waiting_proof')")
  [ "$left" = 0 ] || [ $i -ge 40 ] && break
done
echo "s32_drain_s|$(python3 -c "print(round($(date +%s.%N)-$t1,1))")|runs|$i"
$P -c "select 's33_states', state, coalesce(reason,'-'), count(*) from pipeline.admit_ready_items where source_row_id > 900000000 group by 2,3 order by 4 desc"
$P -c "select 's33_unaccounted', count(*) from pipeline.admit_ready_items where state in ('ready','claimed','waiting_proof') or reason is null"
$P -c "select 's30_fee_dupes_2027', count(*) from (select course_id from catalogue.course_fees where fee_year = 2027 and status = 'active' and audience = 'international' and fee_type = 'provider_current_tuition' group by 1 having count(*) > 1) x"
$P -c "select 's31_fees_back', count(*) from catalogue.course_fees f where f.fee_year = 2027 and f.status = 'active' and f.source_fee_key like '%:d74:2027' and exists (select from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'row_id' = f.id::text and e.created_at > now() - interval '30 minutes')"
$P -c "select 's31_receipts_30min', count(*) from pipeline.admin_control_events where action = 'pilot_write_v1' and created_at > now() - interval '30 minutes'"
