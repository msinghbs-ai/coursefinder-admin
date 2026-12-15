#!/usr/bin/env bash
# PILOT_ROOT=<read-only checkout of Pilot #2266 f5dc000f6> PGHOST=/tmp PGUSER=postgres bash run.sh [output folder]
# Local only: drops and creates the scratch database s2eng_bands; no network, no platform access. Node 22.18 or later.
set -euo pipefail
cd "$(dirname "$0")"; O=${1:-$(mktemp -d)}; mkdir -p "$O"; W=$(mktemp -d); DB=s2eng_bands
P="psql -d $DB -v ON_ERROR_STOP=1 -q -At"; export PGOPTIONS='-c client_min_messages=warning'
mkdir -p "$W/cand/supabase/functions"; cp -r "$PILOT_ROOT/supabase/functions/coverage-sweep" "$W/cand/supabase/functions/"; [ -d "$PILOT_ROOT/supabase/functions/_shared" ] && cp -r "$PILOT_ROOT/supabase/functions/_shared" "$W/cand/supabase/functions/"
python3 -I apply_candidate.py "$W/cand"
python3 -I build_twin.py "$PILOT_ROOT" > "$W/twin.sql"
psql -q -c "drop database if exists $DB" -c "create database $DB"; $P -f "$W/twin.sql" > /dev/null
settings() { python3 - "$1" <<'PY'
import json, sys
c = json.load(open('config-values.json')); d = {}
if sys.argv[1] in ('config', 'all'): d.update(c['A_settings_only'])
if sys.argv[1] == 'all': k = 'english.every_band_patterns'; d[k] = json.load(open('../../../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-staged.json'))[k]  # S2-Reader's set
for k, v in d.items(): print("insert into pipeline.rr values ('%s', $j$%s$j$) on conflict (k) do update set v = excluded.v;" % (k, json.dumps(v)))
PY
}
one() { local root=$PILOT_ROOT; [ "$1" = cand ] && root="$W/cand"
  node --no-warnings run-ts.mts "$root" "$2" > "$O/ts-$1-$2.jsonl"
  $P -c 'truncate pipeline.rr' -f rules.sql; settings "$2" | $P; $P -v cases="$(cat band-cases.json)" -f run-sql.sql > "$O/sql-$1-$2.jsonl"; }
one base today; one base config; $P -f on-filled.sql > "$O/on-filled-output.txt"
$P -f candidate-twin.sql > /dev/null; one cand today; one cand config; one cand all
python3 summarise.py "$O" | tee "$O/band-output.txt"
