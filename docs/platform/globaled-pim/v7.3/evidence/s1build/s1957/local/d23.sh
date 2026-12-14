#!/usr/bin/env bash
# D23 2,400 updates across universities (scenarios 29, 32): set-up, then each tick and prover run in its own transaction (as the scheduler
# runs them), then the checks. Local only; disposable copy of the four-university rebuild.
set -uo pipefail
DB=demo_d23; P="psql -h /tmp -p 55432 -U pgf -d $DB -qAt"
psql -h /tmp -p 55432 -U pgf -d postgres -q -c "drop database if exists $DB" -c "create database $DB template ${TEMPLATE:-canon_multi_rc}" >/dev/null
$P -f d23-setup.sql 2>&1 | grep -v NOTICE
t0=$(date +%s.%N); i=0
while :; do i=$((i+1))
  a=$(date +%s.%N); r=$($P -c "select (x->'ready'->>'claimed')||' '||(x->'ready'->>'written')||' '||(x->'ready'->>'woken') from (select security.admit_ready_tick_v1() x) y" 2>/dev/null)
  b=$(date +%s.%N); p=$($P -c "select security.d74_proof_prove_v1()->>'pages_proved'" 2>/dev/null); c=$(date +%s.%N)
  echo "run|$i|claimed written woken: $r|tick_ms $(python3 -c "print(round(($b-$a)*1000))")|proved $p|prove_ms $(python3 -c "print(round(($c-$b)*1000))")"
  left=$($P -c "select count(*) from pipeline.admit_ready_items where id in (select id from pick) and state in ('claimed','waiting_proof','ready')")
  [ "$left" = 0 ] || [ $i -ge 120 ] && break
  w=$($P -c "select greatest(0, ceil(extract(epoch from min(next_at) - now())))::int from pipeline.admit_ready_items where id in (select id from pick) and state = 'ready' and next_at > now()")
  [ -n "$w" ] && [ "$w" -gt 0 ] && [ "$(echo "$r" | cut -d' ' -f1)" = 0 ] && sleep $((w < 30 ? w : 30))
done
echo "elapsed_s|$(python3 -c "print(round($(date +%s.%N)-$t0,1))")|runs|$i"
$P -f d23-check.sql 2>&1 | grep -v NOTICE
