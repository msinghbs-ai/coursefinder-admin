"""S2-Link GOLD2 step-2/3 candidates for S2-Calendar's F6 IDENTITY_FIRST keys (S2-CALENDAR-F6-129-CLASSIFIED.csv, #3223).
Usage (repo root): python3 -I f6_identity_candidates.py <out.csv>. Records only; no match is made here.
For each key whose stored copy prints no CRICOS: the bound address (15 Dec planning pack), an own-course-code token found in the address
(step 2 CANDIDATE only: the address is not proof), the course title (step 3 needs the page's main heading to equal it exactly and the title
to be unique at the university), and whether S2-Reader's I26 request (#3214) already asks for the same evidence. Keys in S2-Link's
register are marked: their binding is the first question, not identity."""
import csv, glob, re, sys, collections
G = 'docs/platform/globaled-pim/'; D = G + 'v7.2/coord-s1/2026-12-15/s2-link/'
CAL = G + 'v7.4/evidence/s2-calendar/2026-12-15/S2-CALENDAR-F6-129-CLASSIFIED.csv'
I26 = G + 'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-IDENTITY-26.csv'
CODE = re.compile(r'(?:^|[-/_.])((?:[a-z]{1,5}\d{1,5}[a-z0-9]*(?:\.[a-z0-9]+)?)|(?:\d{2,4}[a-z]{1,3}))(?:$|[-/_?#])', re.I)
def token(u):
    path = re.sub(r'^https?://[^/]+', '', u or '').split('?')[0].rstrip('/')
    seg = path.split('/')[-1] if path else ''
    # a trailing all-digit course code (SCU '...-2206351'), added 16 Dec 13:12 after S2-Link #3239
    m = CODE.search(seg) or re.search(r'-(\d{6,8})$', seg) or (re.search(r'/(?:course|program|programs|requirements/program)/([A-Za-z]?\d{3,5}[A-Za-z]?)(?:/|$)', path))
    return (m.group(1).upper() if m else ''), seg
def main(out):
    pack = {}
    for f in sorted(glob.glob(G + 'v7.4/evidence/au-dispatch/2026-12-15/S2-*.csv')):
        for r in csv.DictReader(open(f, encoding='utf-8-sig')): pack.setdefault(r['Course UUID'], r)
    reg = {r['course_uuid']: r for r in csv.DictReader(open(D + 'S2-LINK-REBIND-REGISTER.csv'))}
    i26 = {r['course_uuid'] for r in csv.DictReader(open(I26))}
    rows = [r for r in csv.DictReader(open(CAL)) if 'IDENTITY_FIRST' in r['identity_gate']]
    out_rows = []
    for r in rows:
        u = r['course_uuid']; p = pack.get(u, {}); link = (reg.get(u) or {}).get('current_link') or p.get('Link sample', '')
        tok, seg = token(link)
        if u in reg: route = 'BINDING_FIRST (S2-Link register ' + reg[u]['class_'] + '): identity on this copy is moot until the binding is settled'
        elif tok: route = 'STEP2_CANDIDATE: own course code ' + tok + ' in the address; ask whether the stored text prints it and it is the catalogue code for this course'
        elif p.get('Title'): route = 'STEP3_CANDIDATE: ask whether the stored page main heading equals the course title exactly; uniqueness at the university to be confirmed'
        else: route = 'NO_CANDIDATE: no bound address or title on main'
        out_rows.append(dict(university=r['university'], cricos=r['cricos'], course_uuid=u, evidence_id=r['evidence_id'], f6_class=r['f6_class'],
                             bound_link=link, address_token=tok, title=p.get('Title', ''), in_s2reader_i26='yes' if u in i26 else '',
                             s2link_route=route, verified_gain=0))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(out_rows[0])); w.writeheader(); w.writerows(out_rows)
    c = collections.Counter(o['s2link_route'].split(' ')[0].split(':')[0] for o in out_rows)
    print(len(out_rows), dict(c), 'already in I26:', sum(1 for o in out_rows if o['in_s2reader_i26']))
    print(collections.Counter(o['f6_class'] for o in out_rows if not o['s2link_route'].startswith('BINDING')).most_common())
if __name__ == '__main__':
    main(sys.argv[1])
