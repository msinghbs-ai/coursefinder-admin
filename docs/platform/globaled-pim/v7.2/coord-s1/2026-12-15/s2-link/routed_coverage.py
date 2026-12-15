"""S2-Link coverage check: every course another lane's file on main routes to S2-Link, against S2-Link's own sets.
Usage (repo root): python3 -I routed_coverage.py <out.csv>. Records only. One row per course NOT already in S2-Link's rebind register,
07:00 request or E1/B7 file, with a disposition:
  NOT_A_LINK_FAULT   S2-Link #3150: bound to the university's own course page; old year from the evidence copy (field owner + acquisition)
  HOST_REVIEW        S2-Link suspect pass 2: the bound host is not the university's registrable domain (legacy or partner domain);
                     kept off the register on purpose (16 Dec 02:xx) until the host is confirmed as the university's own
  U3_NOT_VERIFIED    S2-Reader untraced U3: a sample link exists but is not verified/active; needs the stored-copy proof for a FIRST
                     binding (d74_link_batch_v1 route), requested here as item E-U3, inside the existing item E slot."""
import csv, re, sys, collections
G = 'docs/platform/globaled-pim/'; D = G + 'v7.2/coord-s1/2026-12-15/s2-link/'
FILES = ['v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-BINDING-FIRST-199.csv', 'v7.4/evidence/s2-fee/S2-FEE-DISPOSITIONS.csv',
         'v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH3-MELBOURNE-RECONCILED.csv', 'v7.4/evidence/s2-fee/UNSW-00098G-RECONCILED.csv',
         'v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-BATCH5-UWA-RECONCILED.csv', 'v7.4/evidence/s2-fee/S2-FEE-EARLIER-EDITION-BINDINGS.csv',
         'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-UNTRACED-291.csv', 'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-VIEW-FAILS-ON-HOST-62.csv',
         'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-PC3129-FIELD-CHECKS-4.csv']
U = re.compile(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$')
def uuids(rows):
    for k in rows[0]:
        if k and sum(1 for r in rows[:50] if U.match((r.get(k) or '').strip())) >= min(25, len(rows[:50]) // 2): return k
def main(out):
    reg = {r['course_uuid'] for r in csv.DictReader(open(D + 'S2-LINK-REBIND-REGISTER.csv'))}
    req = {r['course_uuid'] for r in csv.DictReader(open(D + 'S2-LINK-EXPORT-REQUEST-KEYS-0700.csv'))}
    e1b7 = {r['course_uuid'] for r in csv.DictReader(open(D + 'S2-LINK-E1-B7-RECON.csv'))}
    sus = {r['course_uuid']: r for r in csv.DictReader(open(D + 'S2-LINK-SUSPECT-ACTIVE-LINKS-2.csv'))}
    tri = {r['course_uuid']: r for r in csv.DictReader(open(D + 'S2-LINK-PC3129-LINK-TRIAGE.csv'))}
    routed, info = collections.defaultdict(set), {}
    for f in FILES:
        rows = list(csv.DictReader(open(G + f, encoding='utf-8-sig'))); k = uuids(rows)
        for r in rows:
            if any('S2-Link' in v for v in r.values() if isinstance(v, str)):
                routed[r[k]].add(f.split('/')[-1]); info.setdefault(r[k], r)
    out_rows = []
    for u in sorted(set(routed) - reg - req - e1b7):
        r = info[u]; src = ' '.join(sorted(routed[u]))
        if u in tri and tri[u]['verdict'].startswith('NOT_A_LINK_FAULT'): d, own = 'NOT_A_LINK_FAULT', 'S2-Calendar / S2-Fee with S3-Build-Acquisition (fresh copy)'
        elif u in sus and 'FAIL_NOT_OWN_HOST' in (sus[u].get('verdict') or ''): d, own = 'HOST_REVIEW', 'S2-Link hold: confirm the bound host is the university\'s own before any rebind'
        elif (r.get('subclass') or '').startswith('U3_link_not_verified'): d, own = 'U3_NOT_VERIFIED (' + r['subclass'].rsplit('_', 1)[-1] + ')', 'S1-Build item E-U3 facts, then S2-Link first-binding proof'
        else: d, own = 'UNCLASSIFIED', 'S2-Link'
        out_rows.append(dict(course_uuid=u, cricos=r.get('cricos', ''), university=r.get('university') or r.get('provider', ''), routed_by=src,
                             disposition=d, owner=own, sample_link=(r.get('link_sample') or (sus.get(u) or {}).get('current_link') or (tri.get(u) or {}).get('current_link') or ''),
                             verified_gain=0))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(out_rows[0])); w.writeheader(); w.writerows(out_rows)
    print('routed', len(routed), 'register', len(set(routed) & reg), 'request', len(set(routed) & req), 'not covered', len(out_rows),
          collections.Counter(o['disposition'].split(' ')[0] for o in out_rows))
if __name__ == '__main__':
    main(sys.argv[1])
