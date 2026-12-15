"""S2-Link batch 2: classify the 130 no-link courses (exactly one of fee/intake present, Curtin excluded)
from exported stored evidence only. Inputs: B2-JOIN.csv (built by b2_join.py from admin-repo exports)."""
import csv,collections,sys
R=list(csv.DictReader(open(sys.argv[1])))
L4={'117250K','117253G'}  # MANDATE: CSU international availability, human review (Layer 4)
NONAWARD=('study abroad','international exchange')
out=[]
for r in R:
    c=r['cricos']; t=r['title'].lower()
    if r['claim']:
        cls,owner,ftrans,ctrl,prop='EXCLUDED_CLAIM','S1-UniFinder-Recovery (66 set: bound, read, verified, no link)','identity check (claimed)','not taken','none by S2-Link'
    elif c in L4:
        cls,owner,ftrans,ctrl,prop='EXCLUDED_HUMAN_REVIEW','Platform Admin / human review (MANDATE, Layer 4 Back Burner)','international availability','not taken','none by S2-Link'
    elif r['lock'].startswith('remove_official_url'):
        cls,owner,ftrans,ctrl,prop='PROTECTED_LOCK','Platform Admin route','manual lock (removal intent)',r['lock'],'none; lock preserved'
    elif r['td1_class'].startswith('shared list/fee page') or r['batcha_class']=='fee schedule':
        if any(k in t for k in NONAWARD):
            cls,prop='SHARED_LIST_PAGE_NONAWARD','candidate absence: non-award enrolment, no own course page expected; record through the single admittance flow as absent only on stored own-site proof'
        else:
            cls,prop='SHARED_LIST_PAGE','find a stored own-site course page printing exactly this CRICOS; the fee list stays evidence for fee/audience only'
        owner,ftrans,ctrl='S2-Link (review); S1-Build export','binding: only a multi-CRICOS fee list is known for the course','fee list prints many codes: official_link_admit_v1 / feed_link_admit_v1 correctly refuse (exactly-one-CRICOS rule)'
    elif r['e16_class'].startswith('confirmed sibling'):
        cls,owner,ftrans,ctrl,prop='SIBLING_NESTED_AWARD','S2-Link (review); S1-Build export','identity: shown page is the parent Master (E16 confirmed)','GOLD2 no sibling transfer; E16 quarantine','own nested-award page (e.g. handbook gc-/gd- entry) only if a stored copy prints this CRICOS'
    elif 'robots_disallowed' in r['td1_class']:
        cls,owner,ftrans,ctrl,prop='ROBOTS_DISALLOWED_HANDBOOK','S2-Link (review); S1-Build export','acquisition: candidate is a 2026 handbook page the site robots.txt disallows','robots honoured; C28 earlier handbook year invalid','own degree page on the main site printing this CRICOS, from stored copies only'
    elif r['td1_class']:
        cls,owner,ftrans,ctrl,prop='UNREAD_CANDIDATE','S2-Link (review); S1-Build export','acquisition: 31 Oct candidate never read ('+r['td1_class'].split('|')[1]+')','no new capture authorised','reuse a stored copy if one exists; else capture decision'
    else:
        cls,owner,ftrans,ctrl,prop='NO_EXPORTED_EVIDENCE','S1-Build export','unknown: no stored page, binding or candidate in any authorised export','none tested','export first (request S2L-X1)'
    out.append(dict(pos=r['pos'],provider=r['provider'],cricos=c,course_id=r['course_id'],title=r['title'],has_fee=r['fee'],has_intake=r['intake'],
        exc_coverage=r['exc_cov'],exc_search=r['exc_search'],exc_last_link_status=r['exc_status'],candidate_url=r['td1_url'] or r['batcha_url'] or r['e16_url'],
        class_=cls,first_failed_transition=ftrans,control=ctrl,proposal=prop,owner=owner,proposed_binding='',source_hash='',verified_gain=0))
w=csv.DictWriter(open(sys.argv[2],'w',newline=''),fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
c=collections.Counter(o['class_'] for o in out)
for k,v in c.most_common(): print(v,k)
pc=collections.Counter((o['class_'],o['provider'][:30]) for o in out)
for k,v in sorted(pc.items()): print(' ',v,k)
