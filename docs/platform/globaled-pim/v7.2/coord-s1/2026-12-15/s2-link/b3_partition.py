"""S2-Link batch 3: partition the planning worklist S2-Link.csv (PC-AU-S2-20261215-02, 2,598 rows) into action classes.
Usage: python3 -I b3_partition.py <S2-Link.csv> <AU-ADMISSION-EXCEPTIONS.csv> <out.csv>"""
import csv,collections,re,sys
R=list(csv.DictReader(open(sys.argv[1],encoding='utf-8-sig')))
exc={r['cricos']:r for r in csv.DictReader(open(sys.argv[2]))}
YR=re.compile(r'/(20\d\d)/')
L4={'117250K','117253G'}
out=[]
for r in R:
    c=r['CRICOS course code']; x=exc.get(c,{}); s=r['Link search']; st=r['No-page status']; kind=r['No-page kind']
    smp=r['Link sample']; y=YR.search(smp); old=bool(y and int(y.group(1))<2026)
    if x.get('reader_cricos'): a,own,ft='EXCLUDED_RECOVERY_105','S1-UniFinder-Recovery','identity (claimed)'
    elif x and (x['coverage'],x['read'],x['search'],x['active_link'])==('bound','read','verified','0'): a,own,ft='EXCLUDED_RECOVERY_66','S1-UniFinder-Recovery','identity (claimed)'
    elif c in L4: a,own,ft='EXCLUDED_HUMAN_REVIEW','Human review (MANDATE)','international availability'
    elif 'Canberra' in r['University']: a,own,ft='EXCLUDED_CANBERRA_S1BUILD','S1-Build (Canberra class A / 94 rebinds)','binding (claimed)'
    elif 'Excelsia' in r['University']: a,own,ft='EXCLUDED_BATCH25','S1-Build integration lane (reader Batch 25)','binding (claimed)'
    elif st in('confirmed_auto',) and s in('queued','found',''): a,own,ft='STATE_CONFLICT_AUTO_NOPAGE','S1-Build (engine: one recorded outcome)','outcome: no-page auto-confirmed while the link search is '+(s or 'blank')
    elif st=='confirmed' or (st=='confirmed_auto' and s=='none'): a,own,ft='RECORDED_NO_PAGE','COORD-S1 (count as exception, verify basis)','outcome recorded: no page'
    elif kind=='conjoint': a,own,ft='CONJOINT_NO_OWN_PAGE','S2-Link review; Layer 4 where proposed/reopened','binding: conjoint award without its own page ('+(st or 'no decision')+')'
    elif st in('proposed','reopened'): a,own,ft='LAYER4_NO_PAGE_OPEN','Layer 4 (human decision)','outcome pending: no-page '+st
    elif st=='rejected': a,own,ft='NO_PAGE_REJECTED_NEEDS_PAGE','S2-Link (candidate) + S1-Build export','binding: no-page rejected, no link yet'
    elif smp and old: a,own,ft='OLD_EDITION_SAMPLE','S2-Link proposal; page-moved route (Platform Admin activation)','identity/edition: sample is a '+y.group(1)+' edition page (C28)'
    elif smp: a,own,ft='CANDIDATE_SAMPLE_UNPROVED','S2-Link + S1-Build export S2L-X1','identity: candidate page '+r['Sample link status']+', no printed-CRICOS proof in the pack'
    elif s=='found': a,own,ft='SEARCH_FOUND_NO_SAMPLE','S1-Build export S2L-X1','identity: search found a page, not in the pack'
    elif s=='verified': a,own,ft='SEARCH_VERIFIED_NO_SAMPLE','S1-Build export S2L-X1','binding: verified search with no link'
    elif s in('queued','sent'): a,own,ft='SEARCH_QUEUED','S1-Build (link search queue throughput)','acquisition: link search queued'
    elif s=='none': a,own,ft='SEARCH_NONE','S2-Link (capture decision not authorised); S1-Build','acquisition: no candidate page'
    elif s=='' and not st: a,own,ft='NOT_QUEUED','S1-Build (link search enqueue)','acquisition: never entered the link search'
    else: a,own,ft='UNCLASSIFIED','S2-Link','unknown'
    out.append({'rank':r['Rank'],'provider_code':r['Provider code'],'university':r['University'],'cricos':c,'title':r['Title'],'course_uuid':r['Course UUID'],'provider_uuid':r['Provider UUID'],
        'priority_missing':r['Priority missing'],'link_search':s,'no_page_status':st,'no_page_kind':kind,'link_sample':smp,'sample_status':r['Sample link status'],
        'action_class':a,'first_failed_transition':ft,'owner':own,'proposed_binding':'','source_hash':'','verified_gain':0})
w=csv.DictWriter(open(sys.argv[3],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
c=collections.Counter(o['action_class'] for o in out)
for k,v in c.most_common(): print(f'{v:5d} {k}')
print('total',sum(c.values()))
