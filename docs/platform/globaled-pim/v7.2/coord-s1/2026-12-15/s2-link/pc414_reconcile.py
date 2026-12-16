"""S2-Link reconciliation of Programme Control's 414 S2-Link pairs (PC-V74-READER-954.csv lead_chat S2-Link, #3163).
Usage (repo root): python3 -I pc414_reconcile.py <out.csv>. Records only; one row per (course, field); never a write queue.
Dispositions:
  REBIND_REQUESTED_B1        in S2-Link's rebind register and the 07:00 request (B1/A1): waits for B1, then score_rebind rev4.
  CANBERRA_S1BUILD           in the register as EXCLUDED_CANBERRA: Canberra rebinds are S1-Build's (07:00 request 'Not requested'); no item E extension.
  SHARED_PAGE_SAME_TITLE     the course's link is shared with same-title sibling courses (S2-Link census SHARED_EXACT_TITLE): the link is
                             NOT assumed bad; each course's value must come from the shared page's row for ITS OWN CRICOS (the shared-page
                             package, Pilot #2270, S1-Build); no rebind, no value copied across siblings (GOLD2).
  SHARED_PAGE_MIXED_TITLES   shared with differently titled courses and no address names this course (census MIXED_NO_SLUG_OWNER):
                             identity unproven; HOLD until a stored copy printing exactly this CRICOS is shown (B1/E facts), else Layer 4.
  SHARED_COPY_NOT_LINK       the shared item is the evidence COPY (PC copy_group), not the link (course not in the census): field-read
                             identity issue for the shared-page package, not a link fault.
  CURRENT_LINK_STALE_COPY    edition_check rows whose bound link carries no year: the link is current; the old edition is in the copy
                             read -> fresh copy of the bound page (S3-Build-Acquisition), field owner after."""
import csv, glob, re, sys, collections
G = 'docs/platform/globaled-pim/'; P = G + 'v7.2/coord-s1/2026-12-15/'; D = P + 's2-link/'
def main(out):
    rows = [r for r in csv.DictReader(open(P + 'PC-V74-READER-954.csv')) if r['lead_chat'] == 'S2-Link']
    act = {(r['course_uuid'], r['field']): r for r in csv.DictReader(open(P + 'PC-V74-READER-ACTIONS-954.csv'))}
    reg = {r['course_uuid']: r for r in csv.DictReader(open(D + 'S2-LINK-REBIND-REGISTER.csv'))}
    req = {r['course_uuid']: r['items'] for r in csv.DictReader(open(D + 'S2-LINK-EXPORT-REQUEST-KEYS-0700.csv'))}
    cen = {}
    for r in csv.DictReader(open(D + 'S2-LINK-SHARED-LINK-CENSUS.csv')): cen.setdefault(r['course_uuid'], r)
    pack = {}
    for f in sorted(glob.glob(G + 'v7.4/evidence/au-dispatch/2026-12-15/S2-*.csv')):
        for r in csv.DictReader(open(f, encoding='utf-8-sig')): pack.setdefault(r['Course UUID'], r)
    out_rows = []
    for r in rows:
        u, a = r['course_uuid'], act.get((r['course_uuid'], r['field']), {})
        p = pack.get(u, {}); link = (reg.get(u) or {}).get('current_link') or (cen.get(u) or {}).get('url') or p.get('Link sample', '')
        if r['review_route'] == 'rebind_register':
            d = 'CANBERRA_S1BUILD' if (reg.get(u) or {}).get('class_') == 'EXCLUDED_CANBERRA' else ('REBIND_REQUESTED_B1' if u in req else 'REBIND_NOT_REQUESTED')
        elif r['review_route'] == 'shared_identity_check':
            rd = (cen.get(u) or {}).get('reading', '')
            d = {'SHARED_EXACT_TITLE': 'SHARED_PAGE_SAME_TITLE', 'MIXED_NO_SLUG_OWNER': 'SHARED_PAGE_MIXED_TITLES'}.get(rd, 'SHARED_COPY_NOT_LINK' if not rd else 'SHARED_' + rd)
        elif r['review_route'] == 'edition_check':
            d = 'CURRENT_LINK_STALE_COPY' if link and not re.search(r'(?<![0-9])20[0-9]{2}(?![0-9])', link) else 'EDITION_LINK'
        else:
            d = 'UNROUTED'
        out_rows.append(dict(course_uuid=u, cricos=p.get('CRICOS course code') or (reg.get(u) or {}).get('cricos', ''), university=p.get('University') or (reg.get(u) or {}).get('university', ''),
                             field=r['field'], pc_route=r['review_route'], copy_group=a.get('copy_group', ''), group_multi=a.get('multiple_courses_in_group', ''),
                             current_link=link, s2link_disposition=d, verified_gain=0))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(out_rows[0])); w.writeheader(); w.writerows(out_rows)
    c = collections.Counter(o['s2link_disposition'] for o in out_rows)
    cc = collections.Counter(); seen = set()
    for o in out_rows:
        if (o['course_uuid'], o['s2link_disposition']) not in seen: seen.add((o['course_uuid'], o['s2link_disposition'])); cc[o['s2link_disposition']] += 1
    print(len(out_rows), 'pairs', len({o['course_uuid'] for o in out_rows}), 'courses'); print('pairs', dict(c)); print('courses', dict(cc))
if __name__ == '__main__':
    main(sys.argv[1])
