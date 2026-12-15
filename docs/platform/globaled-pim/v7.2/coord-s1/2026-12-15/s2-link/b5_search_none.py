"""S2-Link batch 5: the 402 worklist courses with no candidate page (link search 'none', no no-page outcome).
Usage (repo root): python3 -I b5_search_none.py <out.csv>"""
import csv,re,sys,collections
D='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
P='docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/S2-Link.csv'
pk={r['Course UUID']:r for r in csv.DictReader(open(P,encoding='utf-8-sig'))}
X={r['course_id']:r for r in csv.DictReader(open('docs/platform/globaled-pim/v7.3/evidence/s1build/s2l-x1/S2L-X1-EXPORT.csv'))}
R=[r for r in csv.DictReader(open(D+'S2-LINK-B3-WORKLIST-PARTITION.csv')) if r['action_class']=='SEARCH_NONE']
def kind(t):
    t=t.lower()
    if re.search(r'study abroad|exchange|non-award|non award|cross-institutional|qualifying program|bridging|foundation|elicos|english language',t): return 'NON_AWARD_OR_PATHWAY'
    if re.search(r'doctor of philosophy|master of philosophy|\(research\)|research|phd|mphil|doctorate',t): return 'RESEARCH_DEGREE'
    if re.search(r'/| and bachelor| and master|bachelor of .+ bachelor',t): return 'DOUBLE_DEGREE'
    if re.search(r'honours',t) and not re.search(r'bachelor of .+\(honours\)$',t): return 'HONOURS'
    if re.search(r'graduate certificate|graduate diploma',t): return 'NESTED_AWARD'
    return 'STANDARD_AWARD'
out=[]
for r in R:
    p=pk.get(r['course_uuid'],{}); k=kind(r['title']); x=X.get(r['course_uuid'])
    if k=='NON_AWARD_OR_PATHWAY': prop='candidate evidenced exception: no own course page expected; record only on stored own-site proof'
    elif k=='RESEARCH_DEGREE': prop='research degrees are often published as one generic page per degree type; bind only where that page prints this CRICOS'
    else: prop='acquisition: no candidate; a stored own page printing this CRICOS is needed (capture decision not authorised here)'
    out.append(dict(rank=r['rank'],university=r['university'],cricos=r['cricos'],title=r['title'],course_uuid=r['course_uuid'],priority_missing=r['priority_missing'],
        register_last_seen=p.get('Register last seen UTC',''),kind=k,in_x1='yes' if x else '',x1_pages=(x or {}).get('pages_printing_code',''),
        first_failed_transition='acquisition: link search found no candidate page',proposal=prop,owner='S2-Link (proposal); capture decision Platform Admin',verified_gain=0))
w=csv.DictWriter(open(sys.argv[1],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print(len(out),collections.Counter(o['kind'] for o in out).most_common())
print(collections.Counter(o['university'][:26] for o in out).most_common(12))
print('in X1',sum(o['in_x1']=='yes' for o in out),'x1 pages>0',sum(o['x1_pages'] not in('','0') for o in out))
print(collections.Counter(o['priority_missing'] for o in out))
