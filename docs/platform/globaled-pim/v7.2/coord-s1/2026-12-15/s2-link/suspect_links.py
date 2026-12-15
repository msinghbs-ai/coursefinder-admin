"""Flag active links in the S2-Reader planning worklist whose own URL shows an earlier edition, a non-course page or a legacy finder.
Usage: python3 -I suspect_links.py <S2-Reader.csv> <S2-LINK-U3-63-BINDING-CHECKS.csv> <out.csv>"""
import csv,re,sys,collections
R=list(csv.DictReader(open(sys.argv[1],encoding='utf-8-sig')))
U3={r['course_uuid'] for r in csv.DictReader(open(sys.argv[2]))}
def flag(u):
    m=re.search(r'(?:/|year=)(20\d\d)(?:/|$|&)',u)
    if m and int(m.group(1))<2026: return 'EARLIER_EDITION_URL',m.group(1)
    if 'coursefinder.uow.edu.au/information' in u: return 'LEGACY_FINDER',''
    if re.search(r'how-to-apply|credit|articulation|tuition-fee|course-fees|/fees',u): return 'NON_COURSE_PAGE',''
    return '',''
out=[]
for r in R:
    if r['Sample link status']!='active' or not r['Link sample']: continue
    f,y=flag(r['Link sample'])
    if not f: continue
    canb='Canberra' in r['University']
    out.append(dict(cricos=r['CRICOS course code'],course_uuid=r['Course UUID'],provider_uuid=r['Provider UUID'],university=r['University'],title=r['Title'],
        active_link=r['Link sample'],flag=f,url_year=y,link_search=r['Link search'],in_u3='yes' if r['Course UUID'] in U3 else '',
        fee_reader=r['Fee reader result'],intake_reader=r['Intake reader result'],
        owner='S1-Build (Canberra class A)' if canb else 'S2-Link proposal; correction via Platform Admin remediation or page-moved route',
        note='URL year may be a course version (check current edition)' if canb else ''))
w=csv.DictWriter(open(sys.argv[3],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print(len(out),collections.Counter(o['flag'] for o in out),collections.Counter((o['fee_reader'],o['intake_reader']) for o in out).most_common(6))
print(collections.Counter(o['university'][:28] for o in out).most_common(20))
