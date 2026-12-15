#!/bin/bash
# usage: run-db.sh <pilot-checkout>
# Rebuilds database "sch" on a throw-away local PostgreSQL 16 (socket /tmp, port 54377, user pgsch). Never point this at a shared system.
set -e; H="$(cd "$(dirname "$0")" && pwd)"; S="$(mktemp)"; python3 -I "$H/build-sql.py" "$1" > "$S"
Q="psql -h /tmp -p 54377 -U pgsch"; $Q -d postgres -qc "drop database if exists sch" -c "create database sch"
$Q -d sch -v ON_ERROR_STOP=1 -q -f "$S"; rm -f "$S"
