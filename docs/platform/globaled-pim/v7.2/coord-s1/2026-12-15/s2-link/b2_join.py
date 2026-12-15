import csv,collections,json,sys,os
# run from any directory: paths are relative to this file (docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/)
A=os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),'../../../../..'))+'/'
C=A+'globaled-pim/v7.2/coord-s1/'
names={r['provider_id']:r['provider'] for r in csv.DictReader(open(C+'2026-12-14/AU-OVERNIGHT-CLOSE.csv'))}
_c=[r for r in csv.DictReader(open(C+'2026-12-13/S1-BUILD-COHORT-1800.csv')) if r['has_link']=='0' and (r['has_fee'],r['has_intake']) in (('1','0'),('0','1')) and not r['provider_id'].startswith('982fb12f')]  # Curtin paused: excluded
_c.sort(key=lambda r:(names.get(r['provider_id'],''),r['course_code']))
q=[dict(pos=str(i),provider=names.get(r['provider_id'],''),provider_id=r['provider_id'],course_id=r['course_id'],cricos=r['course_code'],has_fee=r['has_fee'],has_intake=r['has_intake']) for i,r in enumerate(_c,1)]
exc={r['cricos']:r for r in csv.DictReader(open(C+'2026-12-13/AU-ADMISSION-EXCEPTIONS.csv'))}
def load(path,key):
    d=collections.defaultdict(list)
    for r in csv.DictReader(open(path)): d[r[key]].append(r)
    return d
e16=load(A+'ui-audit/e16-sibling-variant-cohort-2026-11-02.csv','course_code')
e16v=load(A+'ui-audit/e16plan/e16-cohort-award-lane-verdicts.csv','course_code')
td1=load(A+'ui-audit/2026-10-31-ss007-td1-binding-dry-run.csv','course_code')
ba=load(A+'ui-audit/2026-10-31-ss007-batch-a-official-links.csv','course_code')
lk=load(A+'2026-11-29-s1-rm-design-manual-locks/AU-MANUAL-LOCK-CLASSIFICATION-URL.csv','course_code')
out=[]
for r in q:
    c=r['cricos']; x=exc.get(c,{})
    rec=dict(pos=r['pos'],provider=r['provider'][:40],cricos=c,course_id=r['course_id'],fee=r['has_fee'],intake=r['has_intake'],
      exc_cov=x.get('coverage',''),exc_read=x.get('read',''),exc_search=x.get('search',''),exc_status=x.get('last_official_status',''),reader_cricos=x.get('reader_cricos',''),
      claim='',title='',e16_class='',e16_reason='',e16_url='',e16_verdict='',td1_url='',td1_class='',batcha_class='',batcha_url='',lock='')
    if x.get('reader_cricos'): rec['claim']='Recovery-105'
    elif (x.get('coverage'),x.get('read'),x.get('search'),x.get('active_link'))==('bound','read','verified','0'): rec['claim']='Recovery-66'
    for e in e16.get(c,[]): rec.update(title=e['title'],e16_class=e['classification'],e16_reason=e['reason'][:160],e16_url=e['shown_official_course_url'])
    for e in e16v.get(c,[]): rec['e16_verdict']=e['verdict']; rec['title']=rec['title'] or e['title']
    for e in td1.get(c,[]): rec.update(td1_url=e['url'],td1_class=e['classification']+'|'+e['read_status']+'|'+e['identity_basis']); rec['title']=rec['title'] or e['course_title']
    for e in ba.get(c,[]): rec.update(batcha_class=e['page_class'],batcha_url=e['official_url_now']); rec['title']=rec['title'] or e['course_title']
    for e in lk.get(c,[]): rec['lock']=e['action']+'|'+e['tier']+'|'+e['set_on']
    out.append(rec)
w=csv.DictWriter(open(sys.argv[1],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print(collections.Counter(r['claim'] for r in out))
print('e16',collections.Counter(r['e16_class'] for r in out))
print('td1',collections.Counter(r['td1_class'] for r in out))
print('batcha',collections.Counter(r['batcha_class'] for r in out))
print('lock',collections.Counter(r['lock'] for r in out))
print('titled',sum(bool(r['title']) for r in out))
