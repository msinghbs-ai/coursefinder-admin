# S2-Calendar (PC-V74-PARALLEL-01, v7.4.1): offline emulation of the live calendar path, read from Pilot main c0267ba (read-only clone).
# Emulates, line for line in Python, three PostgreSQL routines as they stand after their latest in-place edits:
#   1. security.calendar_decision_record_v1: per quote, the period (or its week-grid period_quote) must be printed; the day and month are
#      the first date printed after the period (else the last before it), in the provider's intakes.calendar_date_forms; the year comes from
#      the quote, else a markdown heading, else an intakes.calendar_year_heading_patterns line.
#      Sources: migrations 20261213246100 (s1810), 20261214110000 (v7.2 close item 1), 20261214012100 (PR-A A6, period_quote).
#   2. security.d74_rule_b_v1: the course row's period (or month) must be printed in its quote; exactly one approved start (distinct dates)
#      for that period (or month); the same date; else RULE_B_*.
#      Sources: migrations 20261213200100 (s1760), 20261213291200 (s1841 period_aliases).
#   3. calendarIntakes() in supabase/functions/coverage-sweep/d74-proof.ts: page intakes of the year first; calendar defaults only when the
#      mapping's calendar block sets default_intakes = "true".
# It reads no database and no page. The calendar lines are the quotes recorded on Admin main (Recovery's Sydney pack; V72-CLOSE item 1 and
# the S2-Calendar La Trobe fixture). "Printed on the stored page" (security.gdam_printed_v1) is NOT emulated: it needs the stored text.
# Usage: python3 -I calendar-path-emulation.py
import re, datetime

MON = 'jan(?:uary)?|feb(?:ruary)?|mar(?:ch)?|apr(?:il)?|may|jun(?:e)?|jul(?:y)?|aug(?:ust)?|sep(?:t(?:ember)?)?|oct(?:ober)?|nov(?:ember)?|dec(?:ember)?'
FORM = {
    'day_month': r'(\d{1,2})(?:st|nd|rd|th)?\s+(' + MON + ')',
    'month_day': r'(' + MON + r')\s+(\d{1,2})(?:st|nd|rd|th)?',
    'day_month_year_slash': r'(\d{1,2})/(\d{1,2})/(\d{4})',
    'day_hyphen_month': r'(\d{1,2})-(' + MON + r')(?:-(\d{4}))?',
    'day_month_year_dot': r'(\d{1,2})\.(\d{1,2})\.(\d{4})',
    'year_month_day': r'(\d{4})-(\d{1,2})-(\d{1,2})',
}
ALL_FORMS = list(FORM)
DEFAULT_FORMS = ['day_month', 'month_day', 'day_month_year_slash']
M3 = ['jan', 'feb', 'mar', 'apr', 'may', 'jun', 'jul', 'aug', 'sep', 'oct', 'nov', 'dec']

def norm(s): return re.sub(r'\s+', ' ', (s or '').replace(',', ' ')).strip().lower()

def date_rx(forms):  # security.calendar_date_rx_v1: whole words, no capture groups
    return r'\b(?:' + '|'.join(re.sub(r'\((?!\?)', '(?:', FORM[f]) for f in forms) + r')\b'

def date_parts(hit, forms):  # security.calendar_date_parts_v1
    for f in forms:
        m = re.fullmatch(FORM[f], hit.strip().lower())
        if not m: continue
        if f == 'day_month': return int(m[1]), M3.index(m[2][:3]) + 1
        if f == 'month_day': return int(m[2]), M3.index(m[1][:3]) + 1
        if f == 'day_hyphen_month': return int(m[1]), M3.index(m[2][:3]) + 1
        if f in ('day_month_year_slash', 'day_month_year_dot'): return int(m[1]), int(m[2])
        if f == 'year_month_day': return int(m[3]), int(m[2])
    return None

def period_pos(text, period):
    m = re.search(r'(^|[^0-9a-z])' + re.escape(period) + r'([^0-9a-z]|$)', text)
    return (m.start() + 1) if m else 0  # 1-based like regexp_instr

def record(q, edition, forms, page_lines, year_heading_patterns):
    """security.calendar_decision_record_v1 for one quote: returns (date, year_basis) or raises ValueError(reason)."""
    period, quote = norm(q['period']), q['quote'].strip()
    date = datetime.date.fromisoformat(q['date'])
    if date.year != edition: raise ValueError(f'{period} is not in edition {edition}')
    nq = norm(quote)
    ppos = period_pos(nq, period)
    if ppos == 0 and q.get('period_quote'):
        if period_pos(norm(q['period_quote']), period) == 0: raise ValueError(f'{period} is not printed in its period_quote')
        nq, ppos = ' ' + nq, 1
    if ppos == 0: raise ValueError(f'{period} is not printed in its quote')
    best = None
    for m in re.finditer(date_rx(forms), nq):
        best = m.group(0)
        if m.start() + 1 > ppos: break
    if best is None: raise ValueError(f'the quote for {period} prints no day and month')
    dm = date_parts(best, forms)
    if dm != (date.day, date.month): raise ValueError(f'{period} is given as {date} but its quote prints {best}')
    if re.search(r'\b' + str(edition) + r'\b', nq): return date, 'quote'
    for ln in page_lines:
        if re.match(r'#{1,6}[^\n]*\b' + str(edition) + r'\b', ln): return date, 'heading'
    for p in year_heading_patterns:
        rx = re.compile('^' + p.replace('{year}', str(edition)) + '$', re.I)
        if any(rx.match(ln.strip()) for ln in page_lines): return date, 'year_heading'
    raise ValueError(f'the year {edition} is printed neither in the quote for {period} nor in a heading of the page')

def rule_b(decision_quotes, year, kind, period, quote, read_date, aliases=()):
    """security.d74_rule_b_v1 (s1760 + s1841 aliases), given one provider's approved decision rows for the year."""
    if read_date is None: return 'RULE_B_NO_MATCHING_START'
    if not decision_quotes: return 'RULE_B_APPROVED_CALENDAR_REQUIRED'
    vq, vp = norm(quote), norm(period)
    labels = {vp} | {norm(c) for p, c in aliases if norm(p) == vp} | {norm(p) for p, c in aliases if norm(c) == vp}
    if kind == 'month':
        mon = read_date.strftime('%B').lower(); ab = read_date.strftime('%b').lower()
        printed = re.search(r'(^|[^0-9a-z])(' + mon + '|' + ab + r')([^0-9a-z]|$)', vq) is not None
    else:
        printed = vp != '' and any(period_pos(vq, l) for l in labels if l)
    if not printed: return 'RULE_B_PERIOD_NOT_IN_QUOTE'
    hits = [q for q in decision_quotes if q['date'].year == year and (
        (q['date'].month == read_date.month and (vp == '' or norm(q['period']) in labels)) if kind == 'month' else norm(q['period']) in labels)]
    dates = {q['date'] for q in hits}
    if not dates: return 'RULE_B_NO_MATCHING_START'
    if len(dates) > 1: return 'RULE_B_AMBIGUOUS_START'
    if read_date not in dates: return 'RULE_B_DATE_CONFLICT'
    return 'PASS'

def run():
    results, fail = [], 0
    def check(name, got, want):
        nonlocal fail
        ok = got == want; fail += not ok
        results.append(('PASS' if ok else 'FAIL', name, got))

    # ---- P1 Sydney research periods (default date forms; the year is printed in each quote) ----
    syd = [{'period': 'Research Period 1', 'date': '2027-01-01', 'quote': 'Research Period 1, 2027 1 January'},
           {'period': 'Research Period 2', 'date': '2027-03-01', 'quote': 'Research Period 2, 2027 1 March'},
           {'period': 'Research Period 3', 'date': '2027-07-01', 'quote': 'Research Period 3, 2027 1 July'}]
    rec = []
    for q in syd:
        try:
            d, basis = record(q, 2027, DEFAULT_FORMS, [], [])
            rec.append({'period': q['period'], 'date': d}); check(f"recorder P1 {q['period']}", (str(d), basis), (q['date'], 'quote'))
        except ValueError as e: check(f"recorder P1 {q['period']}", str(e), 'accepted')
    try: record({'period': 'Research Period 4', 'date': '2027-10-01', 'quote': 'Research Period 4, 2026 1 October'}, 2027, DEFAULT_FORMS, [], [])
    except ValueError as e: check('recorder P1 RP4 2026 line refused (year)', 'refused', 'refused')
    try: record({'period': 'Research Period 1', 'date': '2027-02-01', 'quote': 'Research Period 1, 2027 1 January 21 January 1 Febuary'}, 2027, DEFAULT_FORMS, [], [])
    except ValueError as e: check('recorder P1 census date given as start refused', 'refused', 'refused')
    check('Rule B: page "Research Period 2" row dated 2027-03-01', rule_b(rec, 2027, 'session', 'Research Period 2', 'Commencing Research Period 2', datetime.date(2027, 3, 1)), 'PASS')
    check('Rule B: page row "Research Period 2" with a wrong date', rule_b(rec, 2027, 'session', 'Research Period 2', 'Research Period 2', datetime.date(2027, 3, 21)), 'RULE_B_DATE_CONFLICT')
    check('Rule B: period not printed in the course quote', rule_b(rec, 2027, 'session', 'Research Period 2', 'Apply any time', datetime.date(2027, 3, 1)), 'RULE_B_PERIOD_NOT_IN_QUOTE')
    check('Rule B: "Research Period 4" has no 2027 start', rule_b(rec, 2027, 'session', 'Research Period 4', 'Research Period 4', datetime.date(2027, 10, 1)), 'RULE_B_NO_MATCHING_START')
    check('Rule B: semester row at a provider with only research decisions', rule_b(rec, 2027, 'session', 'Semester 1', 'Semester 1', datetime.date(2027, 2, 22)), 'RULE_B_NO_MATCHING_START')
    check('Rule B: no read date (period only, no calendar block)', rule_b(rec, 2027, 'session', 'Research Period 2', 'Research Period 2', None), 'RULE_B_NO_MATCHING_START')

    # ---- P3 La Trobe week grid (rules 256 day_hyphen_month; 257 "academic year {year}") ----
    lt_forms = ['day_month', 'month_day', 'day_month_year_slash', 'day_hyphen_month']
    lines = ['Academic Year 2027', 'Semester View']
    lt = [('semester 1', '2027-03-01', '1-Mar W10 7-Mar', '1-Mar W10 7-Mar Semester 1 starts'),
          ('semester 2', '2027-07-12', '12-Jul W29 18-Jul', '12-Jul W29 18-Jul Semester 2 starts'),
          ('term 1', '2027-01-04', '4-Jan W02 10-Jan', '4-Jan W02 10-Jan Term 1 starts'),
          ('term 2', '2027-03-01', '1-Mar W10 7-Mar', '1-Mar W10 7-Mar Term 2 starts'),
          ('term 3', '2027-05-03', '3-May W19 9-May', '3-May W19 9-May Term 3 starts'),
          ('term 4', '2027-07-12', '12-Jul W29 18-Jul', '12-Jul W29 18-Jul Term 4 starts'),
          ('term 5', '2027-09-06', '6-Sep W37 12-Sep', '6-Sep W37 12-Sep Term 5 starts'),
          ('term 6', '2027-11-01', '1-Nov W45 7-Nov', '1-Nov W45 7-Nov Term 6 starts'),
          ('summer 27/28', '2027-11-01', '1-Nov W45 7-Nov', '1-Nov W45 7-Nov Summer 27/28 starts')]
    ltrec = []
    for p, d, q, pq in lt:
        try:
            dd, basis = record({'period': p, 'date': d, 'quote': q, 'period_quote': pq}, 2027, lt_forms, lines, ['academic year {year}'])
            ltrec.append({'period': p, 'date': dd}); check(f'recorder P3 {p}', (str(dd), basis), (d, 'year_heading'))
        except ValueError as e: check(f'recorder P3 {p}', str(e), 'accepted')
    try: record({'period': 'semester 1', 'date': '2027-03-01', 'quote': '1-Mar W10 7-Mar', 'period_quote': '1-Mar W10 7-Mar Semester 1 starts'}, 2027, DEFAULT_FORMS, lines, ['academic year {year}'])
    except ValueError as e: check('recorder P3 without rule 256 (day_hyphen_month) refused', 'refused', 'refused')
    # Illustrative negative row (NOT a recorded quote): an orientation week offered as the Semester 1 start.
    try: record({'period': 'semester 1', 'date': '2027-02-22', 'quote': '22-Feb W09 28-Feb', 'period_quote': '22-Feb W09 28-Feb Semester 1 Orientation'}, 2027, lt_forms, lines, ['academic year {year}'])
    except ValueError as e: check('recorder P3 orientation row as Semester 1', 'refused', 'refused')
    else: results.append(('FINDING', 'recorder P3 orientation row offered as Semester 1 is ACCEPTED: the recorder checks the period is printed in '
                          'the period_quote, not that the row is a commencement; only the approver\'s choice of quote excludes it', 'accepted'))
    check('Rule B La Trobe: page "Semester 1" dated 1 Mar', rule_b(ltrec, 2027, 'session', 'Semester 1', 'Start: Semester 1', datetime.date(2027, 3, 1)), 'PASS')
    # Rule B only: a month-only row reaches here dated only if the mapping calendar.months names one period for March (ondemand.ts).
    check('Rule B La Trobe: month-only "March" (Semester 1 and Term 2 share 1 Mar)', rule_b(ltrec, 2027, 'month', '', 'Starts March', datetime.date(2027, 3, 1)), 'PASS')
    check('Rule B La Trobe: month-only "November" (Term 6 and Summer share 1 Nov)', rule_b(ltrec, 2027, 'month', '', 'Starts November', datetime.date(2027, 11, 1)), 'PASS')
    check('Rule B La Trobe: page "Semester 1" dated 22 Feb (orientation)', rule_b(ltrec, 2027, 'session', 'Semester 1', 'Semester 1', datetime.date(2027, 2, 22)), 'RULE_B_DATE_CONFLICT')
    check('Rule B La Trobe: "Trimester 1" not in the calendar', rule_b(ltrec, 2027, 'session', 'Trimester 1', 'Trimester 1', datetime.date(2027, 3, 1)), 'RULE_B_NO_MATCHING_START')
    check('Rule B La Trobe: alias "semester one=semester 1"', rule_b(ltrec, 2027, 'session', 'Semester One', 'Semester One intake', datetime.date(2027, 3, 1), [('semester one', 'semester 1')]), 'PASS')

    # ---- month ambiguity control: two different starts in one month must stay held ----
    amb = [{'period': 'a', 'date': datetime.date(2027, 3, 1)}, {'period': 'b', 'date': datetime.date(2027, 3, 29)}]
    check('Rule B: month with two different starts', rule_b(amb, 2027, 'month', '', 'March intake', datetime.date(2027, 3, 1)), 'RULE_B_AMBIGUOUS_START')
    check('Rule B: no approved decision at all', rule_b([], 2027, 'session', 'Semester 1', 'Semester 1', datetime.date(2027, 3, 1)), 'RULE_B_APPROVED_CALENDAR_REQUIRED')

    # ---- ACU 13 keys (S2-Calendar batch 8): page prints a February/July start; approved teaching starts 1 March / 2 August ----
    acu = [{'period': 'semester 1', 'date': datetime.date(2027, 3, 1)}, {'period': 'semester 2', 'date': datetime.date(2027, 8, 2)}]
    check('acu-1 month-only "February 2027" with a February read date', rule_b(acu, 2027, 'month', '', 'Start dates February 2027, July 2027', datetime.date(2027, 2, 1)), 'RULE_B_NO_MATCHING_START')
    check('acu-2 same quote dated 1 March (a calendar.months February->Semester 1 entry)', rule_b(acu, 2027, 'month', '', 'Start dates February 2027, July 2027', datetime.date(2027, 3, 1)), 'RULE_B_PERIOD_NOT_IN_QUOTE')
    check('acu-3 "July 2027" dated 2 August', rule_b(acu, 2027, 'month', '', 'Start dates February 2027, July 2027', datetime.date(2027, 8, 2)), 'RULE_B_PERIOD_NOT_IN_QUOTE')
    check('acu-4 valid sibling: a page printing "Semester 1" dated 1 March', rule_b(acu, 2027, 'session', 'Semester 1', 'Semester 1, 2027', datetime.date(2027, 3, 1)), 'PASS')

    # ---- JCU 00117J (69 keys): month-heading week grid, a heading "FEBRUARY 2027" and a separate day line (Recovery 14 Dec, section 5) ----
    # V7.2 close item (iv), left out pending approval by name: no configured date form reads a month from a heading above the quote.
    jl = ['FEBRUARY 2027', 'MON 1', 'MON 8', 'MON 15 Trimester 1 begins']
    for name, q in [('jcu-1 day line only, every date form', {'period': 'trimester 1', 'date': '2027-02-15', 'quote': 'MON 15 Trimester 1 begins'}),
                    ('jcu-2 day line with period_quote, every date form', {'period': 'trimester 1', 'date': '2027-02-15', 'quote': 'MON 15', 'period_quote': 'MON 15 Trimester 1 begins'})]:
        try: record(q, 2027, ALL_FORMS, jl, ['{year}', '[a-z]+ {year}'])
        except ValueError as e: check(name + ' (refused: ' + str(e)[:40] + ')', 'refused', 'refused')
        else: check(name, 'accepted', 'refused')
    # valid sibling: if the same start were printed with its month on the line, the recorder accepts it
    try: d, b = record({'period': 'trimester 1', 'date': '2027-02-15', 'quote': 'MON 15 Feb Trimester 1 begins'}, 2027, ALL_FORMS, jl, ['[a-z]+ {year}']); check('jcu-3 valid sibling: day and month on one line', (str(d), b), ('2027-02-15', 'year_heading'))
    except ValueError as e: check('jcu-3 valid sibling: day and month on one line', str(e), 'accepted')

    for r in results: print(*r, sep=' | ')
    print('checks', sum(r[0] != 'FINDING' for r in results), 'fail', fail, 'findings', sum(r[0] == 'FINDING' for r in results))
    return fail

raise SystemExit(1 if run() else 0)
