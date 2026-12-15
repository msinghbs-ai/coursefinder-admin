"""S2-Link scorer for link write receipts (07:00 export, item A4 of S2-LINK-EXPORT-REQUESTS-FOR-0700.md).
Offline, derived facts only (no page text). Run from the admin repo root:
  python3 -I score_link_receipts.py <a4_receipts.csv> <out.csv>
Input columns (the A4 minimum agreed with S3-Build-Links, #2833); missing optional columns are treated as empty:
  receipt_id, course_id, cricos, provider_id, link_row_id, action, ts, old_url, new_url,
  old_evidence_id, old_sha256, new_evidence_id, new_sha256, job,
  read_evidence_id, read_sha256, read_kind   (read_kind: fresh | reuse | none)
Per receipt it returns:
  url_verdict   SHAPE_OK, or FAIL reasons from the same rules as score_rebind.py (own host, edition year,
                domestic view, non-course page, handbook host), plus FAIL_OFF_SHAPE when the new URL matches
                none of the provider's sibling shapes (S2-LINK-TARGET-SHAPES / target_shapes.py logic).
                SHAPE_OK is not a binding proof: GOLD2 still needs a stored copy printing exactly the CRICOS.
  change_kind   NEW_LINK, URL_CHANGED, SAME_URL_NEW_EVIDENCE, SAME
  register_effect  REGISTER_CORRECTED_PENDING_COPY, REGISTER_STILL_WRONG, NEW_WRONG_BINDING, OK_NOT_IN_REGISTER,
                RETIRED_NO_ACTION (course retired by run 93dd62bd: no rebind, read or capture, R8)
  read_state    FRESH (read of the new evidence, not reuse, with full new and read sha256 equal, read_kind fresh and a job),
                LINEAGE_HOLD:<missing parts> (same evidence ID but lineage incomplete; never counted as fresh),
                REUSE, STALE (read of the old evidence), OTHER_EVIDENCE, NO_READ
  Revision 2 (16 Dec 07:2x, after S3-Build-Links #3019): URLs percent-decoded; every 20xx token must be 2027; any query key with a
  domestic value fails; SAME_ID_HASH_CHANGED change kind; repeat detection includes the hash; all lineage columns carried through.
  revision_repeat  yes when the same course returns to an earlier (url, evidence) pair within the file (A->B->A)."""
import csv, re, sys, glob, collections
from urllib.parse import urlparse, unquote
HEX64 = re.compile(r'^[0-9a-f]{64}$')
def decoded(u):
    prev = None
    while prev != u: prev, u = u, unquote(u)
    return u
G = 'docs/platform/globaled-pim/'
PACK = G + 'v7.4/evidence/au-dispatch/2026-12-15/'
REG = G + 'v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-REBIND-REGISTER.csv'

def regdom(h):
    h = (h or '').lower().split(':')[0]
    p = h.split('.')
    return '.'.join(p[-3:]) if h.endswith('.au') else '.'.join(p[-2:])
def host(u): return regdom(re.sub(r'^https?://', '', u or '').split('/')[0])
NOT_COURSE = re.compile(r'/subject/|/units?/|/news/|how-to-apply|course-fees|/fees|tuition-fee|articulation|future-students|pathway-to-university|english-pathways|english-language|/forms/|info-pack', re.I)
DOMESTIC = re.compile(r'location=dom|students=domestic|studentType=dom|residency=domestic', re.I)
YEAR = re.compile(r'(?:/|year=|handbook-|handbooks?/|archive/)(20\d\d)(?:\D|$)')
# Verdict-only rules aligned with score_rebind.py revision 3 (Programme Control #2994): every 20xx token must be 2027;
# any query value dom/domestic/local or a /domestic path is domestic. The shape-learning filter above keeps YEAR unchanged.
YEAR_ANY = re.compile(r'(?<![0-9])(20[0-9][0-9])(?![0-9])')
DOMESTIC_ANY = re.compile(r'[?&][a-z0-9_.\-]*=(?:dom|domestic|local|aus|australian)(?:[&#;]|$)|/domestic(?:[/?#]|$)', re.I)
HANDBOOK = re.compile(r'handbook|archive\.|/pubs/|courseinfo/', re.I)

def shape(u):
    p = urlparse(u); segs = [s for s in p.path.split('/') if s]
    return (p.netloc.lower().removeprefix('www.'), '/'.join(segs[:-1]))

# Provider own domain and sibling shapes from the 15 Dec planning pack (correctly linked, non-register, active, non-handbook)
regc = {r['course_uuid'] for r in csv.DictReader(open(REG))}
# Retired courses (run 93dd62bd): any write to one is flagged RETIRED_NO_ACTION, never a correction (R8)
RETIRED = set()
for _f in ('v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv', 'v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv'):
    RETIRED |= {_r['course_uuid'] for _r in csv.DictReader(open(G + _f, encoding='utf-8-sig'))}
own = collections.defaultdict(collections.Counter)
shapes = collections.defaultdict(collections.Counter)
for f in glob.glob(PACK + 'S2-*.csv'):
    for r in csv.DictReader(open(f, encoding='utf-8-sig')):
        for k in ('Link sample', 'Fee source URL', 'Intake source URL'):
            if r.get(k): own[r['Provider UUID']][host(r[k])] += 1
        u = r['Link sample']
        if u and r['Sample link status'] == 'active' and r['Course UUID'] not in regc and not HANDBOOK.search(u) and not NOT_COURSE.search(u) and not YEAR.search(u):
            shapes[r['Provider UUID']][shape(u)] += 1
OWN = {p: c.most_common(1)[0][0] for p, c in own.items()}
SHAPES = {p: {s for s, n in c.items() if n >= 3} for p, c in shapes.items()}

def url_verdict(prov, u):
    if not u: return 'NO_URL'
    u = decoded(u)
    why = []
    dom = OWN.get(prov)
    if not dom: why.append('UNKNOWN_OWN_DOMAIN')
    elif host(u) != dom: why.append('FAIL_NOT_OWN_HOST')
    for y in sorted(set(YEAR_ANY.findall(u))):
        if y != '2027': why.append('FAIL_EDITION_%s' % y)
    if DOMESTIC.search(u) or DOMESTIC_ANY.search(u): why.append('FAIL_DOMESTIC_VIEW')
    if NOT_COURSE.search(u): why.append('FAIL_NOT_COURSE_PAGE')
    if HANDBOOK.search(u): why.append('FAIL_HANDBOOK_HOST')
    if not why:
        sh = shape(u); known = SHAPES.get(prov, set())
        # a CDU/CQU-style per-course code segment: accept the same host and first path segment
        if sh not in known and not any(sh[0] == k[0] and sh[1].split('/')[:1] == k[1].split('/')[:1] for k in known):
            why.append('FAIL_OFF_SHAPE')
    return 'SHAPE_OK' if not why else ';'.join(why)

def main(src, dst):
    rows = list(csv.DictReader(open(src, encoding='utf-8-sig')))
    seen = collections.defaultdict(list); out = []
    for r in sorted(rows, key=lambda x: (x.get('course_id', ''), x.get('ts', ''))):
        g = lambda k: (r.get(k) or '').strip()
        v = url_verdict(g('provider_id'), g('new_url'))
        if not g('old_url'): ck = 'NEW_LINK'
        elif g('old_url') != g('new_url'): ck = 'URL_CHANGED'
        elif g('old_evidence_id') != g('new_evidence_id'): ck = 'SAME_URL_NEW_EVIDENCE'
        elif g('old_sha256') and g('new_sha256') and g('old_sha256').lower() != g('new_sha256').lower(): ck = 'SAME_ID_HASH_CHANGED'
        else: ck = 'SAME'
        inreg = g('course_id') in regc
        ok = v == 'SHAPE_OK'
        eff = ('REGISTER_CORRECTED_PENDING_COPY' if ok else 'REGISTER_STILL_WRONG') if inreg else ('OK_NOT_IN_REGISTER' if ok else 'NEW_WRONG_BINDING')
        if g('course_id') in RETIRED: eff = 'RETIRED_NO_ACTION'
        re_ = g('read_evidence_id'); kind = g('read_kind').lower()
        if not re_ or kind == 'none': rs = 'NO_READ'
        elif kind == 'reuse': rs = 'REUSE'
        elif re_ == g('new_evidence_id'):
            miss = [n for n, ok_ in (('new_sha256', HEX64.match(g('new_sha256').lower())), ('read_sha256', HEX64.match(g('read_sha256').lower())),
                                     ('read_kind_fresh', kind == 'fresh'), ('job', bool(g('job'))))
                    if not ok_]
            if not miss and g('read_sha256').lower() != g('new_sha256').lower(): miss = ['read_hash_differs']
            rs = 'FRESH' if not miss else 'LINEAGE_HOLD:' + '+'.join(miss)
        elif re_ == g('old_evidence_id'): rs = 'STALE'
        else: rs = 'OTHER_EVIDENCE'
        pair = (g('new_url'), g('new_evidence_id'), g('new_sha256').lower())
        prior = seen[g('course_id')]
        rep = 'yes' if prior and pair in prior and prior[-1] != pair else 'no'
        seen[g('course_id')].append(pair)
        out.append(dict(receipt_id=g('receipt_id'), course_id=g('course_id'), cricos=g('cricos'), provider_id=g('provider_id'),
                        link_row_id=g('link_row_id'), action=g('action'), ts=g('ts'), job=g('job'), actor=g('actor'),
                        job_item_ordinal=g('job_item_ordinal'), build=g('build'),
                        old_url=g('old_url'), old_evidence_id=g('old_evidence_id'), old_sha256=g('old_sha256'),
                        new_url=g('new_url'), new_evidence_id=g('new_evidence_id'), new_sha256=g('new_sha256'),
                        read_evidence_id=g('read_evidence_id'), read_sha256=g('read_sha256'), read_kind=g('read_kind'),
                        url_verdict=v, change_kind=ck, register_effect=eff, read_state=rs, revision_repeat=rep))
    with open(dst, 'w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
    print(len(out), collections.Counter(o['register_effect'] for o in out).most_common(), collections.Counter(o['read_state'] for o in out).most_common())
    return out

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
