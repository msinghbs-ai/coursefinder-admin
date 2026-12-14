#!/usr/bin/env bash
# local only: canon_rc2 = canon_rc (canonical rebuild + RC1) + s1957, with production-like ownership
set -euo pipefail
P="psql -h /tmp -p 55432 -U pgf"
$P -d postgres -qc "drop database if exists canon_rc2" -c "create database canon_rc2 template canon_rc"
$P -d canon_rc2 -q -f local_privs.sql
$P -d canon_rc2 -v ON_ERROR_STOP=1 -q -1 -f /home/claude/wt-asq/supabase/migrations/20261217160000_cf247_s1957_engine_admission_completion.sql >/dev/null
$P -d canon_rc2 -q -f s1957_owner.sql
$P -d canon_rc2 -Atq -f keys.sql
