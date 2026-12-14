#!/usr/bin/env bash
# local only: fetch, verify, decrypt and load one encrypted university slice export into a given database (rows go in as replica, on conflict
# do nothing, so slices merge); the decrypted rows stay in this workspace and are never committed or published
set -euo pipefail
RUN=$1; DB=$2; W=/home/claude/asq-work
for i in $(seq 1 120); do a=$(gh api repos/msinghbs-ai/Coursefinder-Pilot/actions/runs/$RUN --jq '.status+" "+(.conclusion//"")'); [ "${a%% *}" = completed ] && break; sleep 20; done
echo "run $RUN: $a"
git -C /home/claude/coursefinder-pilot fetch -q origin config-baseline/$RUN
d=$(mktemp -d); out=$W/slice-$RUN; rm -rf $out; mkdir -p $out
for f in key.enc config-baseline.tgz.enc SHA256SUMS; do git -C /home/claude/coursefinder-pilot show FETCH_HEAD:supabase/live-capture/config-baseline/$f > $d/$f; done
(cd $d && sha256sum -c --quiet SHA256SUMS)
key=$(openssl pkeyutl -decrypt -inkey $W/cfg-key.pem -pkeyopt rsa_padding_mode:oaep -in $d/key.enc)
openssl enc -d -aes-256-cbc -pbkdf2 -pass "pass:$key" -in $d/config-baseline.tgz.enc | tar -xz -C $out; unset key; rm -rf $d
python3 -c "
import json; m=json.load(open('$out/config-baseline/MANIFEST.json')); t=m['tables']
print('slice', m['slice_cricos'], m['slice_provider'], 'jobs', m['slice_jobs'], 'evidence', m['slice_evidence'])
print('ok', sum(1 for x in t if x['kind']=='ok'), 'rows', sum(x.get('rows',0) for x in t), 'failed', [x['file'] for x in t if x['kind']!='ok'])"
python3 -I $W/load_config.py $DB $out/config-baseline
