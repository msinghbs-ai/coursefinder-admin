#!/usr/bin/env bash
# local only: canon_multi_rc = canon_multi (canon_data plus the loaded university slices) + RC1 + s1957, with production-like ownership
set -euo pipefail
P="psql -h /tmp -p 55432 -U pgf"
$P -d postgres -qc "drop database if exists canon_multi_rc" -c "create database canon_multi_rc template canon_multi"
$P -d canon_multi_rc -v ON_ERROR_STOP=1 -q -1 -f /home/claude/wt-asq/supabase/migrations/20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql >/dev/null
$P -d canon_multi_rc -q -f rc_owner.sql
$P -d canon_multi_rc -q -f local_privs.sql
$P -d canon_multi_rc -v ON_ERROR_STOP=1 -q -1 -f /home/claude/wt-asq/supabase/migrations/20261217160000_cf247_s1957_engine_admission_completion.sql >/dev/null
$P -d canon_multi_rc -q -f s1957_owner.sql
$P -d canon_multi_rc -Atqc "select 'build '||security.d74_build_key_v1(), (select count(distinct provider_id) from pipeline.admit_ready_items)"
