"""For each provider in the S2-Link rebind register, list the URL shapes that its correctly linked
sibling courses already use: active links in the five 15 Dec worklists whose course is NOT in the
register and whose URL is not a handbook, archive or dated edition. Shape = host + path with the last
segment replaced by <slug>. This grounds proposals B10-B12 in pages the university already serves.
Run from the admin repo root; output path is argv[1]."""
import csv, sys, re, collections
from urllib.parse import urlparse
G = 'docs/platform/globaled-pim/'
AD = G + 'v7.4/evidence/au-dispatch/2026-12-15/'
REG = list(csv.DictReader(open(G + 'v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-REBIND-REGISTER.csv')))
regc = {r['cricos'] for r in REG}
BAD = re.compile(r'handbook|archive|/20\d\d/|pubs/|courseinfo/|year=20', re.I)
# non-course pages, as in score_rebind.py NOT_COURSE, plus English-language centres
NOT_COURSE = re.compile(r'/subject/|/units?/|/news/|how-to-apply|course-fees|/fees|tuition-fee|articulation|future-students|pathway-to-university|english-pathways|english-language', re.I)
def shape(u):
    p = urlparse(u); segs = [s for s in p.path.split('/') if s]
    if not segs: return p.netloc + '/'
    return p.netloc + '/' + '/'.join(segs[:-1] + ['<slug>']) + ('?' + p.query if p.query else '')
def norm(n): return re.sub(r'\s*\(.*\)$', '', n).strip().lower()
sib = collections.defaultdict(collections.Counter); ex = {}
seen = set()
for n in ['S2-Link', 'S2-Fee', 'S2-Calendar', 'S2-Reader', 'S2-L1']:
    for r in csv.DictReader(open(AD + n + '.csv', encoding='utf-8-sig')):
        c, u = r['CRICOS course code'], r['Link sample']
        if not u or r['Sample link status'] != 'active' or c in regc or BAD.search(u) or NOT_COURSE.search(u) or (c, u) in seen: continue
        seen.add((c, u)); k = norm(r['University']); s = shape(u)
        sib[k][s] += 1; ex.setdefault((k, s), (c, u))
regby = collections.Counter(norm(r['university']) for r in REG if r['class_'] != 'EXCLUDED_CANBERRA')
with open(sys.argv[1], 'w', newline='') as f:
    w = csv.writer(f)
    w.writerow(['provider', 'register_courses', 'sibling_active_links', 'top_shape', 'top_shape_links', 'example_cricos', 'example_url', 'second_shape', 'second_shape_links', 'grounded'])
    for prov, n in regby.most_common():
        c = sib.get(prov, collections.Counter()); top = c.most_common(2)
        t1 = top[0] if top else ('', 0); t2 = top[1] if len(top) > 1 else ('', 0)
        e = ex.get((prov, t1[0]), ('', ''))
        w.writerow([prov, n, sum(c.values()), t1[0], t1[1], e[0], e[1], t2[0], t2[1], 'yes' if t1[1] >= 3 else ('weak' if t1[1] else 'no')])
