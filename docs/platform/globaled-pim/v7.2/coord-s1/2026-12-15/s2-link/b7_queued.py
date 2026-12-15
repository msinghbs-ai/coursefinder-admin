"""S2-Link batch 7: the 835 worklist courses whose link search is queued with no outcome (E1 conflicts excluded).
Usage (repo root): python3 -I b7_queued.py <out_courses.csv> <out_providers.csv>"""
import csv,sys,collections
D='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
P='docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Link.csv'
pack=list(csv.DictReader(open(P,encoding='utf-8-sig')))
R=[r for r in csv.DictReader(open(D+'S2-LINK-B3-WORKLIST-PARTITION.csv')) if r['action_class']=='SEARCH_QUEUED']
prov=collections.defaultdict(collections.Counter)
for r in pack: prov[r['Provider UUID']][r['Link search'] or 'blank']+=1
name={r['Provider UUID']:r['University'] for r in pack}
out=[]
for r in R:
    c=prov[r['provider_uuid']]; t=sum(c.values()); progressed=c['found']+c['verified']
    stalled = progressed==0 or progressed/t<0.05
    out.append(dict(rank=r['rank'],university=r['university'],cricos=r['cricos'],title=r['title'],course_uuid=r['course_uuid'],provider_uuid=r['provider_uuid'],
        provider_rows=t,provider_queued=c['queued'],provider_found_or_verified=progressed,provider_pattern='STALLED_PROVIDER' if stalled else 'PROGRESSING_PROVIDER',
        first_failed_transition='acquisition: link search queued, no result',owner='S3-Build-Links (search progress, generic) / S1-Build (route and spend)' if stalled else 'link search queue (awaits its turn); S2-Link re-checks',verified_gain=0))
w=csv.DictWriter(open(sys.argv[1],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
agg=collections.OrderedDict()
for o in sorted(out,key=lambda o:o['university']):
    a=agg.setdefault(o['provider_uuid'],dict(university=o['university'],provider_uuid=o['provider_uuid'],queued_in_batch=0,provider_rows=o['provider_rows'],provider_queued_all=o['provider_queued'],provider_found_or_verified=o['provider_found_or_verified'],pattern=o['provider_pattern']))
    a['queued_in_batch']+=1
A=sorted(agg.values(),key=lambda a:-a['queued_in_batch'])
w=csv.DictWriter(open(sys.argv[2],'w',newline=''),fieldnames=list(A[0])); w.writeheader(); w.writerows(A)
print(len(out),collections.Counter(o['provider_pattern'] for o in out))
for a in A[:14]: print(a['queued_in_batch'],a['university'][:30],a['provider_found_or_verified'],'/',a['provider_rows'],a['pattern'])
