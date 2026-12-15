"""S2-Link rebind/link scorer. Scores stored-copy facts (derived facts only, no page text) against GOLD2 and the S2-Link rules.
A PASS is a *proposed* binding only: it still needs a live route, a D74 proof where the route requires one, and a fresh fields read.
Usage (repo root):
  python3 -I score_rebind.py <export.csv> <out.csv>
Accepted export shapes:
  (a) S2L-X1 shape: course_id, cricos, provider_id, pages_json (list of {evidence_id, sha256, url, captured_at, n_codes, page_host}), active_lock
  (b) flat shape: course_id, cricos, provider_id, evidence_id, sha256, url, captured_at, n_codes, page_host[, view][, active_lock]
Provider own domains are derived from the 15 Dec planning pack (most common registrable domain of each provider's own links)."""
import csv,json,re,sys,collections,glob
PACK='docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/'
def regdom(h):
    h=(h or '').lower().split(':')[0]
    p=h.split('.')
    return '.'.join(p[-3:]) if h.endswith('.au') else '.'.join(p[-2:])
def host(u): return regdom(re.sub(r'^https?://','',u or '').split('/')[0])
own=collections.defaultdict(collections.Counter)
for f in glob.glob(PACK+'S2-*.csv'):
    for r in csv.DictReader(open(f,encoding='utf-8-sig')):
        for k in ('Link sample','Fee source URL','Intake source URL'):
            if r.get(k): own[r['Provider UUID']][host(r[k])]+=1
OWN={p:c.most_common(1)[0][0] for p,c in own.items()}
NOT_COURSE=re.compile(r'/subject/|/units?/|/news/|how-to-apply|course-fees|/fees|tuition-fee|articulation|future-students|pathway-to-university',re.I)
DOMESTIC=re.compile(r'location=dom|students=domestic|studentType=dom|residency=domestic',re.I)
YEAR=re.compile(r'(?:/|year=|handbook-|handbooks?/|archive/)(20\d\d)(?:\D|$)')
def score(course,cricos,prov,page,lock):
    u=page.get('url',''); reasons=[]
    if lock: reasons.append('FAIL_LOCK')
    dom=OWN.get(prov)
    if not dom: reasons.append('UNKNOWN_OWN_DOMAIN')
    elif regdom(page.get('page_host') or host(u))!=dom: reasons.append('FAIL_NOT_OWN_HOST')
    if str(page.get('n_codes'))!='1': reasons.append('FAIL_CODES_PRINTED_%s'%page.get('n_codes'))
    m=YEAR.search(u)
    if m and int(m.group(1))<2027: reasons.append('FAIL_EDITION_%s'%m.group(1))
    if DOMESTIC.search(u) or page.get('view','')=='domestic': reasons.append('FAIL_DOMESTIC_VIEW')
    if NOT_COURSE.search(u): reasons.append('FAIL_NOT_COURSE_PAGE')
    return 'PASS_PROPOSED' if not reasons else 'FAIL', ';'.join(reasons)
out=[]
for r in csv.DictReader(open(sys.argv[1],encoding='utf-8-sig')):
    pages=json.loads(r['pages_json']) if 'pages_json' in r else [r]
    lock=(r.get('active_lock') or '').strip()
    if not pages: out.append(dict(course_id=r['course_id'],cricos=r['cricos'],result='NO_STORED_PAGE',reasons='',url='',evidence_id='',sha256='',captured_at='')); continue
    best=None
    for g in pages:
        res,why=score(r['course_id'],r['cricos'],r['provider_id'],g,lock)
        row=dict(course_id=r['course_id'],cricos=r['cricos'],result=res,reasons=why,url=g.get('url',''),evidence_id=g.get('evidence_id',''),sha256=g.get('sha256',''),captured_at=g.get('captured_at',''))
        if best is None or (res=='PASS_PROPOSED' and best['result']!='PASS_PROPOSED'): best=row
    out.append(best)
w=csv.DictWriter(open(sys.argv[2],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
c=collections.Counter(o['result'] for o in out); print(c)
print(collections.Counter(x for o in out for x in o['reasons'].split(';') if x).most_common(10))
for o in out:
    if o['result']=='PASS_PROPOSED': print('PASS',o['cricos'],o['course_id'],o['url'],o['evidence_id'][:8])
