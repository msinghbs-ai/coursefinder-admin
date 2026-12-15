# S2-Calendar (PC-V74-PARALLEL-01): Sydney 00026A 2027 research-period calendar, offline check of the proposed quotes.
# Lines are the stored-text lines recorded word for word in S1-UniFinder-Recovery's approval pack
# (v7.2/coord-s1/2026-12-14/SYDNEY-RESEARCH-CALENDAR-2027-APPROVAL-PACK.md section 2; evidence 391233e0, sha256 d3fd7c01...).
# Rule emulated: take the first day and month after "Research Period N, <year>" on the same line, only when <year> is the target year.
# Not saved; no production access.
import re, datetime
LINES = [
    'Research Period 1, 2027 1 January 21 January 1 Febuary 28 February',
    'Research Period 2, 2027 1 March 21 March 31 March 30 June',
    'Research Period 3, 2027 1 July 21 July 31 August 30 September',
    'Research Period 4, 2026 1 October 21 October 31 October 31 December',
]
MONTHS = {m: i for i, m in enumerate(['january','february','march','april','may','june','july','august','september','october','november','december'], 1)}
RX = re.compile(r'^(Research Period [1-4]),\s*(\d{4})\s+(\d{1,2})\s+([A-Za-z]+)\b')
def read(lines, year=2027):
    out = []
    for ln in lines:
        m = RX.match(ln)
        if not m or int(m.group(2)) != year: continue
        mon = MONTHS.get(m.group(4).lower())
        if not mon: continue
        out.append((m.group(1), datetime.date(year, mon, int(m.group(3))).isoformat(), ln[:m.end()]))
    return out
got = read(LINES)
want = [('Research Period 1','2027-01-01','Research Period 1, 2027 1 January'),
        ('Research Period 2','2027-03-01','Research Period 2, 2027 1 March'),
        ('Research Period 3','2027-07-01','Research Period 3, 2027 1 July')]
checks = [
    ('three 2027 starts with exact quotes', got == want),
    ('Research Period 4 (2026 only) gives no 2027 date', all(p != 'Research Period 4' for p, _, _ in got)),
    ('no enrolment, census or end date used', all(d not in ('2027-01-21','2027-02-01','2027-02-28','2027-03-21','2027-03-31','2027-06-30') for _, d, _ in got)),
    ('each quote is printed on its stored line', all(any(q in ln for ln in LINES) for _, _, q in got)),
    ('a 2028 target gives nothing', read(LINES, 2028) == []),
    ('a month-only line gives nothing', read(['Research Period 2, 2027 March']) == []),
    ('the misspelt "Febuary" census cell is never a start', all('Feb' not in q for _, _, q in got)),
]
fail = 0
for name, ok in checks:
    fail += not ok; print('PASS' if ok else 'FAIL', name)
print('read', got)
print('checks', len(checks), 'fail', fail)
raise SystemExit(1 if fail else 0)
