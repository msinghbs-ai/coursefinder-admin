#!/usr/bin/env bash
# Engine-AdmissionSingleQueue local demonstrations on the canonical rebuild (live schema + configuration baseline + RC1). Local only.
set -uo pipefail
DB=demo_$1; shift
psql -h /tmp -p 55432 -U pgf -d postgres -q -c "drop database if exists $DB" -c "create database $DB template ${TEMPLATE:-canon_rc}" >/dev/null
for f in "$@"; do psql -h /tmp -p 55432 -U pgf -d $DB -v ON_ERROR_STOP=1 -v action="${ACTION:-approve}" -v course="${COURSE:-}" -qAt -f "$f" 2>&1; done
