#!/usr/bin/env bash
# Engine-AdmissionSingleQueue: load the live schema dump into a local PostgreSQL 16 database (no Supabase project, no network).
set -euo pipefail
DB=${1:-canon}; P="psql -h /tmp -p 55432 -U pgf -v ON_ERROR_STOP=0 -q -X"
cd "$(dirname "$0")"
python3 -I - <<'PY'
import re
s = open('schema-live.sql', encoding='utf-8').read()
s = re.sub(r'(?m)^CREATE EXTENSION IF NOT EXISTS "(pg_cron|pg_net|hypopg|index_advisor|supabase_vault|vector|pgsodium|pg_graphql|pgjwt)"[^\n]*\n', '', s)
s = re.sub(r'"extensions"\."(vector|halfvec)"\(\d+\)', r'"extensions"."\1"', s)
s = re.sub(r'(?m)^CREATE INDEX [^\n]* USING "(hnsw|ivfflat)" [^\n]*\n', '', s)
s = re.sub(r'(?m)^ALTER PUBLICATION [^\n]*\n', '', s)
open('schema-local.sql', 'w', encoding='utf-8').write(s)
PY
psql -h /tmp -p 55432 -U pgf -d postgres -q -c "drop database if exists $DB" -c "create database $DB"
$P -d $DB -f standins.sql > load-standins.log 2>&1
{ echo "set check_function_bodies = off;"; cat schema-local.sql; } | $P -d $DB > load-schema.log 2>&1 || true
grep -c "ERROR" load-schema.log || true
$P -d $DB -Atc "select (select count(*) from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname not in ('pg_catalog','information_schema','extensions','auth','storage','vault','net','cron')), (select count(*) from pg_class c join pg_namespace n on n.oid=c.relnamespace where c.relkind in ('r','p') and n.nspname not in ('pg_catalog','information_schema','extensions','auth','storage','vault','net','cron')), (select count(*) from pg_trigger where not tgisinternal)"
