#!/usr/bin/env python3
"""S2-L1 offline scorer for S1-Build part 2b-2 (l1:restore-edition-status, l1:consumer-listing).

Usage: python3 -I part2b2_l1_check.py MANIFEST.json RESTORE.csv LISTING.csv OUT.csv
  RESTORE.csv columns: course_uuid, edition_row_present (yes/no/unknown), row_status (active/expired/suspended/absent/unknown), provider_code
  LISTING.csv columns: course_uuid, website_v3 (listed/excluded/unknown), zoho_v3 (listed/excluded/unknown)
Derived values only. No network. Exit 0 only when both key sets match the pinned manifest (sha256), there are no
conflicting duplicates and every row has a verdict other than FAIL; UNKNOWN is reported apart and never counted as PASS.
"""
import csv, hashlib, json, sys

def digest(keys, field, year):
    # same algorithm as S3-Build-DataOps manifest(): sha256 of JSON.stringify(sorted(JSON.stringify([uuid, field, year])))
    items = sorted(json.dumps([k, field, year], separators=(',', ':')) for k in keys)
    return hashlib.sha256(json.dumps(items, separators=(',', ':')).encode()).hexdigest()

# Expected live-register facts gathered by S2-L1 (LIVE-REGISTER-SAMPLE.md, 15 Dec): all four codes have a register page
RESTORE_EXPECT = {
    '03769fc3-de54-4705-9355-9466461c693a': ('00122A', '105791B'),
    'eaa9af45-638b-4b42-896d-f049037be637': ('00122A', '108041E'),
    'e4977265-f830-457c-8385-e29ef171f159': ('00111D', '110207C'),
    'e089bdaf-3c9c-4cd3-b09a-677555a726fe': ('00124K', '111134G'),
}

def load(path, cols):
    rows, dup_conflict, seen = {}, [], {}
    for r in csv.DictReader(open(path, encoding='utf-8-sig')):
        k = (r.get('course_uuid') or '').strip().lower()
        v = tuple((r.get(c) or '').strip().lower() for c in cols)
        if k in seen and seen[k] != v: dup_conflict.append(k)
        seen[k] = v; rows[k] = v
    return rows, sorted(set(dup_conflict))

def main(a):
    man = json.load(open(a[0]))
    req = {q['request']: q for q in man['requests']}
    out, bad = [], 0
    for name, path, cols in (('l1:restore-edition-status', a[1], ('edition_row_present', 'row_status', 'provider_code')),
                             ('l1:consumer-listing', a[2], ('website_v3', 'zoho_v3'))):
        q = req[name]; exp = [k.lower() for k in q['keys']]
        assert digest(exp, q['field'], q['year']) == q['sha256'], 'manifest keys do not match their own sha256'
        rows, conflicts = load(path, cols)
        got = set(rows); missing = sorted(set(exp) - got); extra = sorted(got - set(exp))
        match = digest(sorted(got), q['field'], q['year']) == q['sha256']
        out.append({'request': name, 'course_uuid': '*', 'verdict': 'KEYSET_MATCH' if match else 'KEYSET_MISMATCH',
                    'detail': f'expected {len(exp)} observed {len(got)} missing {len(missing)} extra {len(extra)} conflicting {len(conflicts)}'})
        bad += (not match) + len(conflicts)
        for k in extra: out.append({'request': name, 'course_uuid': k, 'verdict': 'EXTRA', 'detail': 'not in pinned manifest'})
        for k in conflicts: out.append({'request': name, 'course_uuid': k, 'verdict': 'FAIL', 'detail': 'conflicting duplicate rows'})
        for k in exp:
            if k in conflicts: continue
            if k not in rows: out.append({'request': name, 'course_uuid': k, 'verdict': 'MISSING', 'detail': ''}); continue
            v = rows[k]
            if name == 'l1:restore-edition-status':
                present, status, pcode = v; want = RESTORE_EXPECT.get(k, ('', ''))
                if present == 'unknown' or status in ('', 'unknown'): verdict, d = 'UNKNOWN', 'edition status not returned'
                elif pcode and want[0] and pcode.upper() != want[0]: verdict, d = 'FAIL', f'provider code {pcode.upper()} != {want[0]}'
                elif present == 'yes' and status == 'active': verdict, d = 'RESTORE_SUPPORTED', f'{want[1]} active in 1 Dec edition and on the live register: restore proposal stands (Layer 4)'
                elif present == 'no' or status == 'absent': verdict, d = 'EDITION_LAG', f'{want[1]} absent from 1 Dec edition but on the live register: hold; next edition decides'
                elif status in ('expired', 'suspended'): verdict, d = 'RETIRED_CONFIRMED', f'{want[1]} {status} in edition: keep retired control; live page is a historic record'
                else: verdict, d = 'FAIL', f'unrecognised values {v}'
            else:
                web, zoho = v
                if any(x not in ('listed', 'excluded', 'unknown') for x in v): verdict, d = 'FAIL', f'unrecognised values {v}'
                elif 'listed' in v: verdict, d = 'FAIL', f'inactive/suspended course listed (website {web}, zoho {zoho})'
                elif 'unknown' in v: verdict, d = 'UNKNOWN', f'website {web}, zoho {zoho}'
                else: verdict, d = 'PASS', 'excluded on both consumers'
            bad += verdict in ('FAIL',)
            out.append({'request': name, 'course_uuid': k, 'verdict': verdict, 'detail': d})
        bad += len(missing) + len(extra)
    w = csv.DictWriter(open(a[3], 'w', newline=''), fieldnames=['request', 'course_uuid', 'verdict', 'detail'])
    w.writeheader(); w.writerows(out)
    from collections import Counter
    print(dict(Counter((o['request'], o['verdict']) for o in out)))
    return 0 if bad == 0 else 1

if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
