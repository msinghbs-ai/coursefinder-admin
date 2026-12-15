"""Review S1-Build export S2L-X1 per course. Usage: python3 -I x1_review.py <S2L-X1-EXPORT.csv> <S2-LINK-B3-WORKLIST-PARTITION.csv> <out.csv>"""
import csv,json,sys,collections
P={r['course_uuid']:r for r in csv.DictReader(open(sys.argv[2]))}
out=[]
for r in csv.DictReader(open(sys.argv[1])):
    pages=json.loads(r['pages_json']); p=P.get(r['course_id'],{})
    for g in pages: g['n_codes']=str(g['n_codes'])
    if not pages: outcome,reason='NO_STORED_PAGE','no stored page prints the code (page CRICOS index)'
    elif any(g['n_codes']=='1' for g in pages): outcome,reason='PROPOSED_BINDING',"own-host page prints exactly one code, the course's own"
    elif all('bluelotus' in g['page_host'] for g in pages): outcome,reason='REJECTED_OTHER_HOST',"page is on bluelotus.edu.au, not the university's own site"
    elif any('master-of' in g['url'] for g in pages) and 'Graduate Certificate' in p.get('title',''): outcome,reason='REJECTED_SHARED_PAGE','parent Master page prints '+pages[0]['n_codes']+' codes (nested award)'
    else: outcome,reason='REJECTED_MULTI_CODE_LIST','fee list prints '+'/'.join(sorted({g['n_codes'] for g in pages}))+' codes: fee and audience evidence only'
    best=next((g for g in pages if g['n_codes']=='1'),{})
    out.append(dict(cricos=r['cricos'],course_id=r['course_id'],provider_id=r['provider_id'],university=p.get('university',''),title=p.get('title',''),source_class=r['source_class'],
        pages_printing_code=r['pages_printing_code'],outcome=outcome,reason=reason,proposed_url=best.get('url',''),evidence_id=best.get('evidence_id',''),sha256=best.get('sha256',''),captured_at=best.get('captured_at',''),
        active_link=r['active_official_link'],active_lock=r['active_lock'],verified_gain=0))
w=csv.DictWriter(open(sys.argv[3],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print(collections.Counter(o['outcome'] for o in out))
for o in out:
    if o['outcome']=='PROPOSED_BINDING': print(o)
