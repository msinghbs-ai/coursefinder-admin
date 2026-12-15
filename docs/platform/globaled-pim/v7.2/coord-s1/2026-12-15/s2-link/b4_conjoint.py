"""S2-Link batch 4: the 177 conjoint (double-degree) worklist rows. Usage (repo root): python3 -I b4_conjoint.py <out.csv>"""
import csv,sys,collections
D='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
R=[r for r in csv.DictReader(open(D+'S2-LINK-B3-WORKLIST-PARTITION.csv')) if r['action_class']=='CONJOINT_NO_OWN_PAGE']
out=[]
for r in R:
    st,s=r['no_page_status'],r['link_search']
    if st in('proposed','reopened'): cls,own,ft='LAYER4_OPEN','Layer 4 (human decision)','outcome pending: conjoint no-page '+st
    elif s in('queued','found'): cls,own,ft='CONJOINT_RECORDED_WHILE_SEARCH_'+s.upper(),'S1-Build (scope question for Engine-V74-LinkStateReconciliation; COORD-S1 to decide)','outcome: conjoint recorded while the link search is '+s
    else: cls,own,ft='CONJOINT_RECORDED_SEARCH_NONE','COORD-S1 (verify basis; count apart from gaps)','outcome recorded: conjoint, search none'
    out.append(dict(rank=r['rank'],university=r['university'],cricos=r['cricos'],title=r['title'],course_uuid=r['course_uuid'],no_page_status=st,link_search=s,
        link_sample=r['link_sample'],class_=cls,first_failed_transition=ft,owner=own,
        proposal='double degree: bind its own combined-degree page where the university publishes one, proven by printed CRICOS; otherwise keep the recorded conjoint outcome as an evidenced exception',verified_gain=0))
w=csv.DictWriter(open(sys.argv[1],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print(collections.Counter(o['class_'] for o in out))
print(collections.Counter((o['class_'][:30],o['university'][:20]) for o in out if 'WHILE' in o['class_']).most_common(10))
