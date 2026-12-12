#!/usr/bin/env bash
# usage: run.sh <harness file> <label>  -> pushes candidate+harness to the probe branch and starts the rolled-back rehearsal
set -euo pipefail
H="$1"; L="$2"
cd /home/claude/coursefinder-pilot
git checkout -q s1-engine/stored-evidence-progress-candidate
cp supabase/migrations/20261216230000_cf247_s1939_stored_evidence_progress.sql /tmp/cand.sql
git checkout -q s1-engine/s1939-rehearsal-probe 2>/dev/null || git checkout -q -B s1-engine/s1939-rehearsal-probe origin/main
rm -f supabase/migrations/20261216230000_cf247_s1939_stored_evidence_progress.sql
P=supabase/migrations/20261216230500_cf247_s1939_rehearsal_probe.sql
{ cat /tmp/cand.sql; cat "$H"; } > $P
git add -A supabase/migrations && git commit -q -m "s1939 rehearsal probe $L (rolled back; never merged)" || true
git push -q -f origin s1-engine/s1939-rehearsal-probe 2>&1 | grep -v '^remote:' || true
echo "candidate md5 $(md5sum < /tmp/cand.sql | cut -c1-8)  probe md5 $(md5sum < $P | cut -c1-8)"
gh workflow run db-migration-dry-run.yml --ref s1-engine/s1939-rehearsal-probe -f files=20261216230500_cf247_s1939_rehearsal_probe.sql -f confirm_project=fxcwkweaxjtknorudmwp -f probe="(select substr(r,1,3800) from s1939_out)" 2>&1 | tail -1
git checkout -q s1-engine/stored-evidence-progress-candidate
