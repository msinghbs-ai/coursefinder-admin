#!/usr/bin/env bash
# S2-English, PC-V74-FEEDBACK-SPRINT-01. Offline regression for the university English policy route. Disposable local PostgreSQL only.
# Usage: PILOT_ROOT=<read-only Coursefinder-Pilot checkout> PGHOST=/tmp PGUSER=postgres bash policy-inherit-harness.sh
# Function bodies are cut from the Pilot checkout at run time (nothing is retyped): the production-parity fixture, migration
# 20261120220000 (plan, apply), 20261124234000 (s1047 inherit, function only), 20261124080000 (s1020 bands gate, function only) and
# supabase/live-capture/baseline/schema.sql (svc_provider_english_add_tests_v1).
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); cd "${PILOT_ROOT:?}"
case "${PGHOST:-/tmp}" in 127.0.0.1|localhost|/tmp|/var/run/postgresql) ;; *) echo 'local PostgreSQL only' >&2; exit 1;; esac
DB=s2e_policy; FX=tests/fixtures/english-requirements; T=$(mktemp -d); chmod 755 "$T"; P="psql -X -q -v ON_ERROR_STOP=1 -d $DB"
trap 'dropdb --if-exists $DB 2>/dev/null; rm -rf "$T"' EXIT
dropdb --if-exists $DB 2>/dev/null; createdb $DB
$P -f $FX/prelude.sql >/dev/null 2>&1
node scripts/prod-parity-capture.mjs fixture $FX/manifests/english-path.json > "$T/fixture.sql"
$P -f "$T/fixture.sql" >/dev/null 2>"$T/fx.err" || { grep -v NOTICE "$T/fx.err"; exit 1; }
node scripts/prod-parity-capture.mjs check-sql $FX/manifests/english-path.json > "$T/check.sql"
$P -At -f "$T/check.sql" > "$T/diff.txt"; echo "fixture differences from the production manifest:"; sed 's/^/  /' "$T/diff.txt"
if grep -vE '^grant\|.*MAINTAIN|^lookup_rows\|ref\.(countries|fields_of_study)\|' "$T/diff.txt" | grep -q .; then echo 'FAIL unexpected fixture difference'; exit 1; fi
$P -f $FX/groups-harness.sql >/dev/null 2>&1
$P -f supabase/migrations-archive/20261106550000_cf247_english_requirements_complete.sql >/dev/null 2>&1
python3 -I "$HERE/cut_functions.py" "$PWD" > "$T/current.sql"
$P -f "$T/current.sql" >/dev/null 2>"$T/cur.err" || { grep -v NOTICE "$T/cur.err"; exit 1; }
node --no-warnings "$HERE/parse-page.mjs" "$PWD" $FX/pages/a1a0f40d-001a-4df2-848e-0a49812a0ac8.md > "$T/page.json"; export S2E_PAGE="$T/page.json"
$P -f "$HERE/policy-inherit-tests.sql" 2>&1 | sed -nE 's/^.*NOTICE: +(PASS|GAP|INFO)/\1/p; /ERROR|FAIL/p' | tee "$T/out"
echo "---"; echo "PASS $(grep -c ^PASS "$T/out")  GAP-reproduced $(grep -c ^GAP "$T/out")  ERROR $(grep -cE 'ERROR|FAIL' "$T/out" || true)"
! grep -qE 'ERROR|FAIL' "$T/out"
