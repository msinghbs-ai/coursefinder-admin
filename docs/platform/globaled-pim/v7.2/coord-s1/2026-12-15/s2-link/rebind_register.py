"""S2-Link rebind register: one row per course from every binding fault routed to S2-Link.
Usage (from repo root): python3 -I rebind_register.py <out.csv>"""
import csv,re,sys,collections
B='docs/platform/globaled-pim/'
# Retired courses (run 93dd62bd; S2-L1 Decision E and S1-Build R5 lists) are never rebound, read or captured (R8)
RETIRED=set()
for _f in ('v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv','v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv'):
    RETIRED|={_r['course_uuid'] for _r in csv.DictReader(open(B+_f,encoding='utf-8-sig'))}
src=[]
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SUSPECT-ACTIVE-LINKS.csv')):
    src.append(('S2-Link suspect (S2-Reader pack)',r['course_uuid'],r['cricos'],r['university'],r['active_link'],r['flag']))
# S2-Link suspect pass 2 (16 Dec): structural failures of active links found by the score_link_receipts.py calibration replay
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SUSPECT-ACTIVE-LINKS-2.csv')):
    if r['class_']=='HOST_REVIEW':
        # COORD-S1 #3193 (16 Dec 11:41) host decision on S2-Link #3190: adelaideuni.edu.au, monash.edu.au and usc.edu.au are the
        # universities' own hosts; unswcollege.edu.au is another provider. A host confirmation is not a binding (GOLD2 still applies).
        h=re.sub(r'^https?://','',r['current_link']).split('/')[0].lower().removeprefix('www.')
        if h.endswith('unswcollege.edu.au'): k='OTHER_PROVIDER_PAGE'
        elif any(h==d or h.endswith('.'+d) for d in ('adelaideuni.edu.au','monash.edu.au','usc.edu.au')):
            k=('NON_COURSE_PAGE' if re.search(r'study-abroad|/exchange|/international/?$',r['current_link']) else
               'EARLIER_EDITION' if 'FAIL_HANDBOOK_HOST' in r['verdict'] else 'CONFIRMED_OWN_HOST')
        else: continue
        src.append(('S2-Link suspect pass 2, host decided by COORD #3193',r['course_uuid'],r['cricos'],r['university'],r['current_link'],k))
        continue
    src.append(('S2-Link suspect pass 2 (calibration replay)',r['course_uuid'],r['cricos'],r['university'],r['current_link'],r['class_']))
# S2-Link shared-link census (16 Dec): a different award bound to another course's page (double degree on a single-degree page,
# associate degree on a bachelor page); GOLD2 holds only if that page prints this course's own CRICOS (gate NEG-3)
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-SHARED-LINK-CENSUS.csv')):
    if r['reading']=='NON_OWNER_ON_OTHER_PAGE':
        src.append(('S2-Link shared-link census (non-owner on another course page)',r['course_uuid'],r['cricos'],r['university'],r['url'],'VARIANT_PAGE'))
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-VIEW-FAILS-ON-HOST-62.csv')):
    src.append(('S2-Reader view-fails-on-host',r['course_uuid'],r['cricos'],r['university'],r['link_sample'],'HANDBOOK_NO_VIEW'))
fee={r['course_id']:r for r in csv.DictReader(open(B+'v7.4/evidence/s2-fee/S2-FEE-EARLIER-EDITION-BINDINGS.csv',encoding='utf-8-sig'))}
for r in csv.DictReader(open(B+'v7.4/evidence/s2-fee/S2-FEE-DISPOSITIONS.csv',encoding='utf-8-sig')):
    if r['first_failed_stage']=='binding':
        e=fee.get(r['course_id'],{})
        src.append(('S2-Fee binding',r['course_id'],r['cricos'],r['provider'],e.get('page_of_record',''),'EARLIER_EDITION' if e else 'HANDBOOK_NO_FEE'))
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-U4-57.csv')):
    if 'S2-Link' in r['proposed_owner']: src.append(('S2-Reader U4',r['course_uuid'],r['cricos'],r['university'],'','BINDING_MISSING'))
CAL=B+'v7.4/evidence/s2-calendar/2026-12-15/'
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH4-FLINDERS-RECONCILED.csv',encoding='utf-8-sig')):
    if r['owner'].startswith('S2-Link'): src.append(('S2-Calendar Flinders batch 4',r['course_uuid'],r['cricos'],'Flinders University',r['link_sample'],'EARLIER_EDITION'))
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH5-UWA-RECONCILED.csv',encoding='utf-8-sig')):
    if r['owner'].startswith('Binding'): src.append(('S2-Calendar UWA batch 5',r['course_uuid'],r['cricos'],'The University of Western Australia',r['link_sample'],'HANDBOOK_NO_VIEW'))
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-VIEW-NEWCASTLE-UQ-MURDOCH-36.csv')):
    if r['next_owner'].startswith('S2-Link') or r['cricos'] in ('0101740','092445J'): src.append(('S2-Reader Newcastle/UQ/Murdoch',r['course_uuid'],r['cricos'],r['university'],r['link_sample'],'HANDBOOK_NO_VIEW'))
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-P1-FOR-S2-LINK-105.csv')):
    if r['where_the_old_year_is']!='copy only': src.append(('S2-Reader P1 old edition',r['course_uuid'],r['cricos'],r['university'],r['link_sample'],'EARLIER_EDITION'))
for r in csv.DictReader(open(B+'v7.4/evidence/s2-fee/ABSENT-ON-PAGE-L5-93.csv',encoding='utf-8-sig')):
    if 'S2-Link' in r['owner']: src.append(('S2-Fee absent-on-page L5',r['course_id'],r['cricos'],r['provider'],r['page_of_record'],'NON_COURSE_PAGE' if any(k in r['page_of_record'] for k in ('cass.','cbe.','asiapacific.','bellschool.','future-students')) else 'HANDBOOK_NO_VIEW'))
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH8-NOTREDAME-ECU-ACU-RECONCILED.csv',encoding='utf-8-sig')):
    if 'S2-Link' in r['owner']: src.append(('S2-Calendar ACU batch 8 (variant page)',r['course_uuid'],r['cricos'],r['university'],r['link_sample'] or r['intake_source_url'],'VARIANT_PAGE'))
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-NO-MATCH-92.csv',encoding='utf-8-sig')):
    if r['next_owner'].startswith('S2-Link'): src.append(('S2-Reader no-match 92',r['course_uuid'],r['cricos'],r['university'],r['copy_read'] or r['link_sample'],'EARLIER_EDITION' if 'earlier-edition' in r['classification'] else 'HANDBOOK_NO_VIEW'))
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH10-CDU-SYDNEY-RECONCILED.csv',encoding='utf-8-sig')):
    if r['owner'].startswith('S2-Link'): src.append(('S2-Calendar CDU batch 10 (year view)',r['course_uuid'],r['cricos'],'Charles Darwin University',r['link_sample'] or r['intake_source_url'],'EARLIER_EDITION'))
    elif 'identity check with S2-Link' in r['owner']: src.append(('S2-Calendar Sydney batch 10 (double-degree identity)',r['course_uuid'],r['cricos'],'The University of Sydney',r['link_sample'] or r['intake_source_url'],'VARIANT_PAGE'))
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH11-FEDERATION-RECONCILED.csv',encoding='utf-8-sig')):
    if r['owner'].startswith('S2-Link'): src.append(('S2-Calendar Federation batch 11',r['course_uuid'],r['cricos'],'Federation University Australia',r['link_sample'] or r['intake_source_url'],'NON_COURSE_PAGE' if 'UNIT' in r['first_failed_transition'] else 'VARIANT_PAGE'))
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH14-UOW-DIVINITY-WSU-NEWCASTLE-RECONCILED.csv',encoding='utf-8-sig')):
    if r['owner'].startswith('S2-Link'):
        u=r['link_sample'] or r['intake_source_url']
        k='NON_COURSE_PAGE' if '/news/' in u else 'LEGACY_FINDER' if 'documents.uow.edu.au' in u else 'VARIANT_PAGE' if r['snapshot_reason']=='CAPTURE_VARIANT_MISMATCH' else 'EARLIER_EDITION'
        src.append(('S2-Calendar batch 14',r['course_uuid'],r['cricos'],r['university'],u,k))
for r in csv.DictReader(open(CAL+'S2-CALENDAR-BATCH15-REMAINDER-RECONCILED.csv',encoding='utf-8-sig')):
    if r['owner'].startswith('S2-Link'):
        u=r['link_sample'] or r['intake_source_url']
        k='NON_COURSE_PAGE' if 'insight.' in u else 'VARIANT_PAGE' if 'VARIANT' in (r['snapshot_reason']+r['first_failed_transition']) else 'EARLIER_EDITION'
        src.append(('S2-Calendar batch 15',r['course_uuid'],r['cricos'],r['university'],u,k))
for fn,label in [('S2-CALENDAR-BATCH3-MELBOURNE-RECONCILED.csv','S2-Calendar Melbourne batch 3'),('S2-CALENDAR-BATCH6-RMIT-RECONCILED.csv','S2-Calendar RMIT batch 6'),('S2-CALENDAR-BATCH9-MONASH-RECONCILED.csv','S2-Calendar Monash batch 9')]:
    for r in csv.DictReader(open(CAL+fn,encoding='utf-8-sig')):
        if 'S2-Link' not in r['owner']: continue
        ft=r['first_failed_transition']+' '+r['snapshot_reason']
        u=r['link_sample'] or r['intake_source_url']
        k='VARIANT_PAGE' if 'VARIANT' in ft else 'BINDING_MISSING' if 'BINDING_MISSING' in ft else 'COPY_NOT_BOUND_LINK' if 'OLD_DOMAIN_COPY' in ft else 'EARLIER_EDITION'
        src.append((label,r['course_uuid'],r['cricos'],r['university'] if 'university' in r else {'Melbourne':'The University of Melbourne (UniMelb)','RMIT':'RMIT University (RMIT)','Monash':'Monash University'}[label.split()[1]],u,k))
# single keys routed in mailbox entries (no file): S2-Calendar 13:07 and 18:26, Griffith link bound to the domestic view
for cid,c,uni,url in [('3a1aec4c-465a-40a5-9acb-eb9881286d5f','049312B','Griffith University','https://www.griffith.edu.au/study/degrees/bachelor-of-forensic-science-1264?location=dom')]:
    src.append(('S2-Calendar mailbox 13:07/18:26 (domestic-view link)',cid,c,uni,url,'NON_INTERNATIONAL_LINK'))
# COORD #3193 / S2-Calendar #3195 (16 Dec 11:4x): UniSC 061061D's bound page prints "CRICOS code N/A" (online program SC713):
# the read page is another variant, not the international page for this CRICOS
# S2-Link 16 Dec 12:52: two Monash keys whose active link is a Monash INDONESIA campus page (S2-Calendar F6 dated 11 January 2027):
# another campus or offering than the CRICOS (Australian) registration; never a source for this course's intake (GOLD2)
for cid,c,url in [('7dd93f02-e72c-4007-a885-63822cf90afc','096697A','https://www.monash.edu/indonesia/our-programs/Master-degrees/master-of-global-business'),
                  ('34a6112f-4f43-4aca-982c-9f9590867644','096866M','https://www.monash.edu/indonesia/study/master/master-of-public-policy-and-management')]:
    src.append(('S2-Link 12:52 (bound to the Monash Indonesia campus page)',cid,c,'Monash University',url,'VARIANT_PAGE'))
src.append(('COORD #3193 F6 read (CRICOS N/A on the bound page)','fc64390f-6f1e-4878-9574-4dfd23010443','061061D','University of the Sunshine Coast',
            'https://www.unisc.edu.au/study/courses-and-programs/postgraduate-degrees/master-of-health-promotion','VARIANT_PAGE'))
# S2-Reader English feedback 38 (20:14): routed as 'no active course link', but the 15 Dec worklist shows an active 2027 handbook link
for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-reader/S2-READER-ENGLISH-FEEDBACK-38.csv',encoding='utf-8-sig')):
    if r['cricos_code']=='058839G': src.append(('S2-Reader English feedback 38 (FB-11D.C25-01)','11360d6b-811b-4159-bfaa-2febf782576e','058839G','The University of Melbourne (UniMelb)','https://handbook.unimelb.edu.au/2027/courses/b-envs','HANDBOOK_NO_VIEW'))
U3={r['course_uuid'] for r in csv.DictReader(open(B+'v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-U3-63-BINDING-CHECKS.csv'))}
def yr(u):
    m=re.search(r'(?:/|year=)(20\d\d)(?:/|$|&)',u); return int(m.group(1)) if m else None
by=collections.OrderedDict()
for s,cid,c,uni,url,f in src:
    if cid in RETIRED: continue
    x=by.setdefault(cid,dict(course_uuid=cid,cricos=c,university=uni,current_link=url,sources=[],flags=set()))
    x['sources'].append(s); x['flags'].add('EARLIER_EDITION_URL' if f=='EARLIER_EDITION' else f)
    if url and not x['current_link']: x['current_link']=url
out=[]
for x in by.values():
    u=x['current_link']; y=yr(u); fl=x['flags']
    if 'Canberra' in x['university']: cls,own='EXCLUDED_CANBERRA','S1-Build'
    elif 'Curtin' in x['university']: cls,own='EXCLUDED_CURTIN_PAUSED','held'
    elif fl & {'NON_COURSE_PAGE','LEGACY_FINDER'}: cls,own=sorted(fl & {'NON_COURSE_PAGE','LEGACY_FINDER'})[0],'S2-Link; Platform Admin remediation decision'
    elif 'NOT_OWN_HOST' in fl: cls,own='NOT_OWN_HOST','S2-Link; the bound address is not the provider own host'
    elif 'OTHER_PROVIDER_PAGE' in fl: cls,own='OTHER_PROVIDER_PAGE','S2-Link hold: bound to another provider\'s page (COORD #3193); needs a stored own course page'
    elif 'CONFIRMED_OWN_HOST' in fl: cls,own='CONFIRMED_OWN_HOST','S2-Link: own host confirmed (COORD #3193); edition and identity by stored copy (B1-style facts)'
    elif 'COPY_NOT_BOUND_LINK' in fl: cls,own='COPY_NOT_BOUND_LINK','S3-Build-Acquisition (copy read is not the bound link); S2-Link confirms the binding'
    elif 'NON_INTERNATIONAL_LINK' in fl: cls,own='NON_INTERNATIONAL_LINK','S2-Link; the bound address selects the domestic view'
    elif 'VARIANT_PAGE' in fl: cls,own='VARIANT_PAGE','S2-Link; the read page is another variant (e.g. a double degree)'
    elif 'BINDING_MISSING' in fl: cls,own='BINDING_MISSING','S2-Link'
    elif y and y<2027: cls,own='EARLIER_EDITION_%d'%y if y<2026 else 'EDITION_2026','S2-Link; needs a stored 2027 own page'
    elif 'EARLIER_EDITION_URL' in fl: cls,own='EARLIER_EDITION_PAGE','S2-Link; needs a stored current own page (edition per the routing lane, not in URL)'
    else: cls,own='HANDBOOK_NO_VIEW','S2-Link; reader rule all.course_page_preference by its owner'
    out.append(dict(course_uuid=x['course_uuid'],cricos=x['cricos'],university=x['university'],current_link=u,url_year=y or '',
        class_=cls.split('_20')[0] if cls.startswith('EARLIER_EDITION') else cls,sources='; '.join(sorted(set(x['sources']))),in_u3='yes' if x['course_uuid'] in U3 else '',
        first_failed_transition='binding',owner=own,
        proposal='rebind to the course own current-edition international page, proven by a stored copy printing exactly this CRICOS; site map or stored link first, built address last (L4)' if not cls.startswith('EXCLUDED') else '',
        evidence_needed='S2L-X2 item 4: stored 2026/2027 copies printing the code' if not cls.startswith('EXCLUDED') else '',proposed_binding='',verified_gain=0))
w=csv.DictWriter(open(sys.argv[1],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print('sources',len(src),'distinct courses',len(out))
print(collections.Counter(o['class_'] for o in out).most_common())
print(collections.Counter(o['university'][:26] for o in out if not o['class_'].startswith('EXCLUDED')).most_common(15))
print('multi-source',sum(';' in o['sources'] for o in out))
