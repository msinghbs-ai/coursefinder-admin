# S2-Calendar F6 classifier (16 Dec 2026). Reads S1-Build's derived F6 export only (no page text). Deterministic.
import csv, sys, re, collections
APP = re.compile(r'applic|clos|deadline|due|apply|enrol', re.I)
EVENT = re.compile(r'orientation|census|event|open day', re.I)
COMM = re.compile(r'intake|start|commenc|begin', re.I)
def segs(s):
    out = []
    for part in [p.strip() for p in s.split(' | ') if p.strip()]:
        m = re.match(r'L(\d+) md5 (\w+) \[([^\]]*)\]\s*(.*)', part)
        if not m: continue
        kv = dict(re.findall(r'(\w)=([^=]*?)(?=\s\w=|$)', m.group(4)))
        out.append({'line': m.group(1), 'roles': m.group(3), 'm': kv.get('m', '').strip(), 'y': kv.get('y', '').strip(), 'p': kv.get('p', '').strip(), 'd': kv.get('d', '').strip()})
    return out
def classify(r):
    if r['text_status'] != 'READ': return 'HOLD_NO_PAGE_TEXT', ''
    ss = segs(r['intake_lines'])
    if not ss: return 'ABSENT_ON_THIS_COPY', ''
    comm = [s for s in ss if COMM.search(s['roles']) and not APP.search(s['roles']) and not EVENT.search(s['roles'])]
    per = [s for s in ss if s['p'] and not APP.search(s['roles']) and not EVENT.search(s['roles'])]
    cand = comm + [s for s in per if s not in comm]
    y27 = [s for s in cand if '2027' in s['y']]
    # Artefact guard (COORD #3231): a "day" equal to the line's own period number (Term 1 -> 1 March) is the period number, not a day.
    def artefact(x):
        nums = re.findall(r'\d+', x['p']); day = re.match(r'\s*(\d{1,2})\b', x['d'] or '')
        return bool(nums and day and ';' not in x['d'] and day.group(1).lstrip('0') == nums[-1])
    for x in y27:
        if x['d'] and artefact(x): x['d'] = ''; x['art'] = True
    dated27 = [s for s in y27 if s['d'] and '2027' in s['d']]
    if [x for x in dated27 if ';' in x['d']]: return 'DATED_2027_AMBIGUOUS_LINE', ';'.join(f"L{x['line']}:{x['d']}" for x in dated27 if ';' in x['d'])
    if dated27: return 'DATED_2027_START_CANDIDATE', ';'.join(f"L{s['line']}:{s['d']}" + (f"({s['p']})" if s['p'] else '') for s in dated27)
    if [x for x in y27 if x.get('art')]: return 'PERIOD_MONTH_2027_DAY_ARTEFACT', ';'.join(f"L{x['line']}:{x['p']} {x['m']} 2027" for x in y27 if x.get('art'))
    if [s for s in y27 if s['p']]: return 'PERIOD_2027_NEEDS_CALENDAR', ';'.join(f"L{s['line']}:{s['p']}" for s in y27 if s['p'])
    if y27: return 'YEAR_2027_NO_PERIOD_OR_DAY', ';'.join(f"L{s['line']}:m={s['m'] or '-'}" for s in y27)
    mo = [s for s in cand if s['m'] and not s['y']]
    if mo: return 'MONTH_ONLY_NO_YEAR', ';'.join(f"L{s['line']}:{s['m']}" + (f"({s['p']})" if s['p'] else '') for s in mo)
    if cand: return 'OLD_OR_OTHER_YEAR_ONLY', ';'.join(f"L{s['line']}:y={s['y']}" for s in cand)
    return 'ONLY_APPLICATION_OR_EVENT_LINES', ';'.join(f"L{s['line']}:[{s['roles']}]" for s in ss)
NEXT = {
 'DATED_2027_START_CANDIDATE': 'S2-Calendar: Rule B check against an approved provider 2027 calendar decision for the printed period; then a scoped rule row + test. Identity first where the page does not print the CRICOS',
 'DATED_2027_AMBIGUOUS_LINE': 'HOLD date_role_ambiguous: one line prints two dates for one period; never pick one; Rule B against an approved calendar decides, or Layer 4',
 'PERIOD_MONTH_2027_DAY_ARTEFACT': 'the extracted day equals the period number (export artefact, COORD #3231): read as period + month + 2027 with no day; Rule B month-match against the approved calendar gives the date; S1-Build confirms the line prints no separate day',
 'PERIOD_2027_NEEDS_CALENDAR': 'approved provider 2027 calendar decision for the printed label (Rule B); then rule row + test',
 'YEAR_2027_NO_PERIOD_OR_DAY': 'HOLD: year without a period or day cannot be dated; Layer 4 only if a counsellor note is wanted',
 'MONTH_ONLY_NO_YEAR': 'month-only, no year: no date (Rule B); an undated month row at most, under the existing next_year_calendar_pending path',
 'OLD_OR_OTHER_YEAR_ONLY': 'no 2027 on this copy: S3-Build-Acquisition current-edition copy (existing controls), or ABSENT_ON_PAGE if current',
 'ONLY_APPLICATION_OR_EVENT_LINES': 'no commencement line: ABSENT_ON_PAGE for intakes on this copy (application/event dates never become intakes)',
 'ABSENT_ON_THIS_COPY': 'no intake line: ABSENT_ON_PAGE if this copy is the current international page; else acquisition',
 'HOLD_NO_PAGE_TEXT': 'S1-Build: text read missing for this copy',
}
rows = list(csv.DictReader(open(sys.argv[1])))
w = csv.writer(open(sys.argv[2], 'w', newline=''))
w.writerow(['university', 'cricos', 'course_uuid', 'evidence_id', 'cricos_on_document', 'page_names_international', 'f6_class', 'evidence_lines', 'identity_gate', 'next'])
c = collections.Counter(); ci = collections.Counter()
for r in rows:
    k, ev = classify(r)
    idg = 'CRICOS printed' if r['cricos_on_document'] == 'yes' else 'IDENTITY_FIRST (S2-Link: own code or exact unique title; no write before)'
    if r['page_names_international'] == 'no': idg += '; VIEW_UNPROVED'
    c[k] += 1; ci[(k, r['cricos_on_document'])] += 1
    w.writerow([r['university'], r['cricos'], r['course_uuid'], r['evidence_id'], r['cricos_on_document'], r['page_names_international'], k, ev, idg, NEXT[k]])
for k, v in c.most_common(): print(v, k)
print(sorted(ci.items()))
