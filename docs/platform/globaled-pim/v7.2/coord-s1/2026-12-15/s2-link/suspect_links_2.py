"""S2-Link suspect active links, pass 2 (16 Dec): the calibration replay of score_link_receipts.py over every active
link in the five 15 Dec worklists. Lists courses NOT in the rebind register whose active link fails on structure alone:
handbook host, edition year before 2027 or non-course page; a host other than the provider's main domain is
listed as HOST_REVIEW for a person and is not added to the register. FAIL_OFF_SHAPE alone is NOT
listed (low-frequency shapes need a person). Run from the admin repo root; output path is argv[1]."""
import csv, sys, glob, collections, importlib.util
D = 'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
P = 'docs/platform/globaled-pim/v7.4/evidence/au-dispatch/2026-12-15/'
spec = importlib.util.spec_from_file_location('slr', D + 'score_link_receipts.py'); slr = importlib.util.module_from_spec(spec); sys.dont_write_bytecode = True; spec.loader.exec_module(slr)
# exclude courses already in the register from any other source (so a rebuild that includes this file is stable)
reg = {r['course_uuid'] for r in csv.DictReader(open(D + 'S2-LINK-REBIND-REGISTER.csv')) if r['sources'] != 'S2-Link suspect pass 2 (calibration replay)'}
B = 'docs/platform/globaled-pim/'
# Retired courses (run 93dd62bd; S2-L1 Decision E and S1-Build R5 lists) are never rebound, read or captured (R8)
RETIRED=set()
for _f in ('v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv','v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv'):
    RETIRED|={_r['course_uuid'] for _r in csv.DictReader(open(B+_f,encoding='utf-8-sig'))}
seen = set(); out = []
for f in sorted(glob.glob(P + 'S2-*.csv')):
    for r in csv.DictReader(open(f, encoding='utf-8-sig')):
        u, c = r['Link sample'], r['Course UUID']
        if not u or r['Sample link status'] != 'active' or c in seen: continue
        seen.add(c)
        if c in reg or c in RETIRED: continue
        v = slr.url_verdict(r['Provider UUID'], u)
        if v in ('SHAPE_OK', 'FAIL_OFF_SHAPE', 'NO_URL'): continue
        # a host other than the provider's main domain may be a legacy domain, a new brand domain or a partner college:
        # listed for a person (HOST_REVIEW) and kept out of the register
        cls = ('HOST_REVIEW' if 'NOT_OWN_HOST' in v else 'NON_COURSE_PAGE' if 'NOT_COURSE' in v else
               'EDITION_2026' if 'EDITION_2026' in v else 'EARLIER_EDITION' if 'EDITION_' in v else 'HANDBOOK_NO_VIEW')
        out.append(dict(course_uuid=c, cricos=r['CRICOS course code'], university=r['University'], title=r['Title'],
                        worklist=f.split('/')[-1][:-4], worklist_reason=r['Reason'], current_link=u,
                        sample_audience=r['Sample audience'], verdict=v, class_=cls, verified_gain=0))
with open(sys.argv[1], 'w', newline='') as f:
    w = csv.DictWriter(f, fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print(len(out), collections.Counter(o['class_'] for o in out).most_common())
