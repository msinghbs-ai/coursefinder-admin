#!/usr/bin/env bash
# PILOT_ROOT=<read-only checkout of the #2269 head> PGHOST=/tmp PGUSER=postgres bash run.sh OUTPUT_FOLDER
# Local only: drops and creates the scratch database s2eng_bands. No network, no platform access. Node 22.18 or later.
set -euo pipefail
cd "$(dirname "$0")"; mkdir -p "$1"; O=$(cd "$1" && pwd); H=../../2026-12-15/band-phrases; DB=s2eng_bands; export PGOPTIONS='-c client_min_messages=warning'
RD=../../../../../v7.2/coord-s1/2026-12-15/s2-reader; P="psql -d $DB -v ON_ERROR_STOP=1 -q -At"
python3 settings.py "$PILOT_ROOT" "$RD" "$H" "$O/settings.json" "$O/cases.json" > "$O/inputs.txt"; cat "$O/inputs.txt"
python3 -I "$H/build_twin.py" "$PILOT_ROOT" > "$O/twin.sql"; python3 -I twin_edits.py "$PILOT_ROOT" > "$O/edits.sql"
psql -q -c "drop database if exists $DB" -c "create database $DB"; $P -f "$O/twin.sql" > /dev/null
$P -c "select 'base body '||p.oid::regprocedure||' '||md5(pg_get_functiondef(p.oid)) from pg_proc p where p.oid in ('security.ielts_block_rules_v1()'::regprocedure,'security.ielts_named_block_v2(text,jsonb)'::regprocedure)" | while read -r l; do
  grep -q "${l##* }" "$PILOT_ROOT"/supabase/migrations/*s1964*.sql && echo "$l matches the migration guard" || echo "$l NOT the body the migration guards"; done | tee "$O/guards.txt"
$P -f "$O/edits.sql" > /dev/null
for m in today A AB; do
  node --no-warnings run-ts.mts "$PILOT_ROOT" "$O/settings.json" "$O/cases.json" $m > "$O/ts-$m.jsonl"
  python3 settings.py --sql "$O/settings.json" $m | $P; $P -v cases="$(cat "$O/cases.json")" -f "$H/run-sql.sql" > "$O/sql-$m.jsonl"
done
python3 summarise.py "$O" | tee "$O/output.txt"; rm -f "$O/twin.sql" "$O/edits.sql"
