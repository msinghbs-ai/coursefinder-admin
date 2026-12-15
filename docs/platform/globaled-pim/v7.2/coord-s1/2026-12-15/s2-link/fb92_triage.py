"""S2-Link triage of the 92 general-field feedback cases (COORD-S1 delegation, 15 Dec 20:05).
Offline, from repository files only. Run from the admin repo root; output path is argv[1].
First failed stage per case: LINK (no active official link), BINDING (bound to a wrong page:
S2-Link rebind register), ACQUISITION (link present and not in the register: the field was not
read from the bound page), NEEDS_KEY (no course key on the register row), NOT_IN_SCOPE (course
not in the current AU international cohort)."""
import csv, sys, collections
G = 'docs/platform/globaled-pim/'
C1 = G + 'v7.2/coord-s1/2026-12-15/'
AD = G + 'v7.4/evidence/au-dispatch/2026-12-15/'
CAT = {'Overview', 'Campus', 'Duration', 'Delivery mode', 'Specialisations'}
rows = [r for r in csv.DictReader(open(C1 + 'COORD-FEEDBACK-ROUTING-1935.csv', encoding='utf-8-sig'))
        if r['category'] in CAT and 'S1-UniFinder-Recovery' in r['owner_1935']]
reg = {r['cricos']: r for r in csv.DictReader(open(C1 + 's2-link/S2-LINK-REBIND-REGISTER.csv'))}
pack = {}
for n in ['S2-Link', 'S2-Fee', 'S2-Calendar', 'S2-Reader', 'S2-L1']:
    for r in csv.DictReader(open(AD + n + '.csv', encoding='utf-8-sig')):
        pack.setdefault(r['CRICOS course code'], (n, r))
cohort = {r['course_code']: r for r in csv.DictReader(open(G + 'v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv'))}
out = []
for r in rows:
    c = r['cricos_code']
    p = pack.get(c)
    link, status, src, cap = '', '', '', ''
    if not c:
        stage, why, owner = 'NEEDS_KEY', 'Register row has no course key (provider-level or unlisted course)', 'S1-Feedback-Closure: derive the course key(s); S2-Link re-triages'
    elif c in reg:
        g = reg[c]; link = g['current_link']; src = 'S2-Link rebind register'
        stage, why, owner = 'BINDING', 'Bound to a wrong page (' + g['class_'] + '); fields cannot be read until rebound', 'S2-Link (rebind register), then the field owner'
    elif p and p[0] == 'S2-Link':
        q = p[1]; src = 'au-dispatch S2-Link.csv'; status = q['Reason']
        stage, why, owner = 'LINK', 'No active official link (' + q['Reason'] + ')', 'S2-Link link worklist; route per first failed transition'
    elif p and p[0] == 'S2-L1' and not p[1]['Link sample']:
        q = p[1]; src = 'au-dispatch S2-L1.csv'; status = q['Reason']
        stage, why, owner = 'REGISTRATION', 'Audience or registration unproven (' + q['Reason'] + ')', 'S2-L1'
    elif p:
        q = p[1]; src = 'au-dispatch ' + p[0] + '.csv'; link = q['Link sample']; status = q['Sample link status']; cap = q['Cycle capture']
        stage, why, owner = 'ACQUISITION', 'Active link, not in the rebind register; the field was not read or not configured from the bound page', 'Field owner not named in v7.4.1 (scope question to Programme Control); capture if no stored copy'
    elif c in cohort:
        k = cohort[c]; src = 'S1-BUILD-COHORT-1800 (13 Dec)'
        if k['has_link'] == '1':
            stage, why, owner = 'ACQUISITION', 'Linked and complete on link, fee and intake (not in any 15 Dec worklist); the field itself is not read or not configured', 'Field owner not named in v7.4.1 (scope question to Programme Control)'
        else:
            stage, why, owner = 'LINK', 'No link at 13 Dec and not in the 15 Dec S2-Link worklist; recheck after part 2b-2', 'S2-Link'
    else:
        stage, why, owner = 'NOT_IN_SCOPE', 'Code not in the 13 Dec cohort or any 15 Dec worklist (retired, domestic-only or not international)', 'S2-L1 (registration) / S1-Feedback-Closure'
    out.append([r['tracking_id'], r['register_row'], r['provider'], r['category'], r['status'], c, stage, why, link, status, cap, src, owner, 0])
with open(sys.argv[1], 'w', newline='') as f:
    w = csv.writer(f)
    w.writerow(['tracking_id', 'register_row', 'provider', 'category', 'status', 'cricos', 'first_failed_stage', 'why', 'current_link', 'link_or_search_status', 'cycle_capture', 'source', 'owner', 'verified_gain'])
    w.writerows(out)
print(len(out), collections.Counter(x[6] for x in out).most_common())
print(collections.Counter((x[6], x[3]) for x in out).most_common(12))
print('distinct courses', len({x[5] for x in out if x[5]}))
