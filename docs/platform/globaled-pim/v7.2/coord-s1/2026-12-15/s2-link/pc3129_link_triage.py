"""S2-Link triage of S2-Reader's PC #3129 link-first rows (S2-READER-PC3129-FIELD-CHECKS-4.csv, owner_next 'S2-Link').
Usage (repo root): python3 -I pc3129_link_triage.py <out.csv>. Records only, from files on main.
Per course: in S2-Link's rebind register (class, already requested as B1) -> binding fault, waits for B1; not in the register and the
current link is already the university's own course page with no year in its address -> NOT a link fault: the old year comes from the
evidence copy read, so it goes back to the field owner / acquisition (fresh copy), not to a rebind."""
import csv, glob, re, sys, collections
G = 'docs/platform/globaled-pim/'; D = G + 'v7.2/coord-s1/2026-12-15/s2-link/'
F = G + 'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-PC3129-FIELD-CHECKS-4.csv'
def main(out):
    rows = [r for r in csv.DictReader(open(F)) if 'S2-Link' in r['owner_next']]
    reg = {r['course_uuid']: r for r in csv.DictReader(open(D + 'S2-LINK-REBIND-REGISTER.csv'))}
    req = {r['course_uuid']: r['items'] for r in csv.DictReader(open(D + 'S2-LINK-EXPORT-REQUEST-KEYS-0700.csv'))}
    pack = {}
    for f in sorted(glob.glob(G + 'v7.4/evidence/au-dispatch/2026-12-15/S2-*.csv')):
        for r in csv.DictReader(open(f, encoding='utf-8-sig')): pack.setdefault(r['Course UUID'], r)
    cs = collections.OrderedDict()
    for r in rows: cs.setdefault(r['course_uuid'], []).append(r)
    out_rows = []
    for u, rs in cs.items():
        r = rs[0]; link = reg[u]['current_link'] if u in reg else (pack.get(u, {}).get('Link sample') or '')
        if u in reg:
            v, route = 'BINDING_FAULT (register ' + reg[u]['class_'] + ')', 'S2-Link: rebind when B1 shows a stored current own page printing the code; requested ' + req.get(u, '-')
        elif link and not re.search(r'(?<![0-9])20[0-9]{2}(?![0-9])', link):
            v, route = 'NOT_A_LINK_FAULT (current link is the own course page; old year is in the evidence copy read)', 'field owner (intake S2-Calendar / fee S2-Fee) with S3-Build-Acquisition for a fresh copy of the bound page'
        else:
            v, route = 'UNRESOLVED (no register row; link has a year or is unknown)', 'S2-Link to add to the register after B1'
        out_rows.append(dict(provider=r['provider'], cricos=r['cricos'], course_uuid=u, fields='+'.join(x['field'] for x in rs),
                             evidence_ids=' '.join(x['evidence_id'] for x in rs), evidence_url_years=r['url_years'], current_link=link,
                             verdict=v, route=route, verified_gain=0))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(out_rows[0])); w.writeheader(); w.writerows(out_rows)
    print(len(rows), 'rows', len(out_rows), 'courses', collections.Counter((o['provider'], o['verdict'].split(' ')[0]) for o in out_rows))
if __name__ == '__main__':
    main(sys.argv[1])
