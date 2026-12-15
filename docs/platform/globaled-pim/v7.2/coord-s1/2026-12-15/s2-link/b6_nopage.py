"""S2-Link batch 6: no-page outcomes in the worklist: 133 open (Layer 4 proposed/reopened) and 90 recorded (confirmed or automatic with search none).
Judges plausibility from the title only; it proves nothing. Usage (repo root): python3 -I b6_nopage.py <out.csv>"""
import csv,re,sys,collections
D='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
R=[r for r in csv.DictReader(open(D+'S2-LINK-B3-WORKLIST-PARTITION.csv')) if r['action_class'] in('LAYER4_NO_PAGE_OPEN','RECORDED_NO_PAGE')]
def kind(t):
    t=t.lower()
    if re.search(r'study abroad|exchange|non-award|non award|cross-institutional|qualifying|bridging|foundation|elicos|english|enabling|pathway',t): return 'NON_AWARD_OR_PATHWAY'
    if re.search(r'doctor of philosophy|master of philosophy|research|phd|mphil|doctorate',t): return 'RESEARCH_DEGREE'
    if re.search(r'graduate certificate|graduate diploma',t): return 'NESTED_AWARD'
    if re.search(r'honours',t): return 'HONOURS'
    return 'STANDARD_AWARD'
out=[]
for r in R:
    k=kind(r['title'])
    plaus='plausible exception' if k in('NON_AWARD_OR_PATHWAY','RESEARCH_DEGREE','NESTED_AWARD','HONOURS') else 'doubtful: a standard award usually has its own page'
    out.append(dict(rank=r['rank'],university=r['university'],cricos=r['cricos'],title=r['title'],course_uuid=r['course_uuid'],
        no_page_status=r['no_page_status'],link_search=r['link_search'],group='OPEN_LAYER4' if r['action_class']=='LAYER4_NO_PAGE_OPEN' else 'RECORDED',
        kind=k,title_plausibility=plaus,owner='Layer 4 (human)' if r['action_class']=='LAYER4_NO_PAGE_OPEN' else 'COORD-S1 (exception count; verify basis)',verified_gain=0))
w=csv.DictWriter(open(sys.argv[1],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
for g in('OPEN_LAYER4','RECORDED'):
    x=[o for o in out if o['group']==g]
    print(g,len(x),collections.Counter(o['kind'] for o in x).most_common(),collections.Counter(o['no_page_status'] for o in x))
    print('  doubtful by provider',collections.Counter(o['university'][:22] for o in x if o['title_plausibility'].startswith('doubtful')).most_common(8))
