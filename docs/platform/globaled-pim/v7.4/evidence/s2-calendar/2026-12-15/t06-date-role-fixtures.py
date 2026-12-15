# S2-Calendar, 15 Dec 2026 23:5x AEDT. Release case T06 (V74-DELIVERY: "Curtin 018629D application/event dates. False starts
# excluded even if calendar dates coincide. Genuine extra term preserved"), as asked by SS-Programme-Control #2778: positive course
# offer plus calendar, and negative event and application fixtures.
#
# SYNTHETIC lines only (no Curtin page text). The dates are the ones already recorded on main: 28 Jan and 1 Mar 2027 proved by the
# reader at 23:04 from a stored Curtin page and ruled wrong (S1-Build #2768, COORD-S1 recovery-manifest check); Curtin Semester 1
# 2027 = 15 February (same record). No other Curtin date is assumed. Curtin stays paused: this is configuration staged offline.
#
# The role step emulates only the LINE rule of S2-Build-Reader's typed-candidate contract (TYPED-CANDIDATE-CONTRACT.md:
# date_role_patterns "role=pattern"; none -> date_role_unproved; two roles on the deciding line -> date_role_ambiguous; a role other
# than commencement -> date_role_<name>). The column/header rule is not emulated. S2-Build-Reader should run the same lines through
# typedCandidates() at the #2267 head as the authoritative check.
# Usage: python3 -I t06-date-role-fixtures.py
import re, datetime

# Staged rows are PostgreSQL ARE patterns, where the word boundary is \y (\b is a backspace there; S2-Build-Reader #2793).
# The staged JSON (S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json) is the source; Python needs \b, so \y is translated here only.
import json as _json, os as _os
_STAGED = _json.load(open(_os.path.join(_os.path.dirname(_os.path.abspath(__file__)), 'S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json')))['date_role_patterns']
assert all('\\b' not in r for r in _STAGED), 'staged rows must use \\y, not \\b'
ROLES = [(r.split('=', 1)[0], r.split('=', 1)[1].replace('\\y', '\\b')) for r in _STAGED]
CAL = {'semester 1': datetime.date(2027, 2, 15)}  # the only Curtin 2027 start on record; no other is assumed
MON = {m: i for i, m in enumerate(['january', 'february', 'march', 'april', 'may', 'june', 'july', 'august', 'september', 'october', 'november', 'december'], 1)}

def date_of(line):
    m = re.search(r'\b(\d{1,2})\s+(' + '|'.join(MON) + r')\s+(2027)\b', line, re.I)
    return datetime.date(2027, MON[m[2].lower()], int(m[1])) if m else None

def role_of(line):
    hits = sorted({n for n, rx in ROLES if re.search(rx, line, re.I)})
    if not hits: return None, 'date_role_unproved'
    if len(hits) > 1: return None, 'date_role_ambiguous'
    return hits[0], ('ok' if hits[0] == 'commencement' else 'date_role_' + hits[0])

def outcome(line):
    d = date_of(line)
    role, basis = role_of(line)
    if basis != 'ok': return ('EXCLUDED' if basis.startswith('date_role_') and basis not in ('date_role_unproved', 'date_role_ambiguous') else 'HELD'), basis, d
    per = re.search(r'\b(semester|trimester|term|study period|teaching period)\s*(\d+)', line, re.I)
    if not per: return 'HELD', 'commencement_without_period', d
    key = f'{per[1].lower()} {per[2]}'
    if key not in CAL: return 'HELD_FOR_CALENDAR', 'RULE_B_NO_MATCHING_START (period not in the approved calendar; kept, not discarded)', d
    return ('ADMIT' if CAL[key] == d else 'HELD'), ('ROW_VERIFIED' if CAL[key] == d else 'RULE_B_DATE_CONFLICT'), d

CASES = [
    ('P1 positive offer + calendar', 'International students: Semester 1 starts 15 February 2027', 'ADMIT'),
    ('P2 genuine extra term', 'Study Period 4 commences 4 October 2027', 'HELD_FOR_CALENDAR'),
    ('N1 event (recorded wrong date)', 'Upcoming events 28 January 2027 Information session', 'EXCLUDED'),
    ('N2 application close (recorded wrong date)', 'Applications close 1 March 2027', 'EXCLUDED'),
    ('N3 application on the same day as a real start', 'Applications close 15 February 2027', 'EXCLUDED'),
    ('N4 orientation', 'Orientation 8 February 2027', 'EXCLUDED'),
    ('N5 census', 'Census date 31 March 2027', 'EXCLUDED'),
    ('N6 two roles on one line', 'Semester 1 starts and applications close 15 February 2027', 'HELD'),
    ('N7 bare date, no label', '15 February 2027', 'HELD'),
    ('N8 start word, wrong date for the period', 'Semester 1 starts 1 March 2027', 'HELD'),
    # Added 16 Dec 02:05 after S2-Build-Reader #2854: in a multi-line block, a line that prints its own date must not take the role of
    # the line above. Line by line, "21 January 2027" under "Classes start 1 March 2027" has no label of its own, so it is held.
    # Real typed code (S2-Build-Reader #2864, local 6b109479) also holds it, with reason date_role_ambiguous (it sees the line above);
    # this line-only emulation reports date_role_unproved. The outcome (HELD) is the contract; the reason may differ by layer.
    ('N9 dated line under a dated start line (role must not carry over)', '21 January 2027', 'HELD'),
]
fail = 0
for name, line, want in CASES:
    got, why, d = outcome(line)
    ok = got == want; fail += not ok
    print('PASS' if ok else 'FAIL', '|', name, '|', got, '|', why, '|', d)
print('checks', len(CASES), 'fail', fail)
raise SystemExit(1 if fail else 0)
