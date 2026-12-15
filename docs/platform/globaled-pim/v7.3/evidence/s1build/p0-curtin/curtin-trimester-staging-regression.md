# Curtin Trimester patterns and calendar correction: staged, with regression evidence (S1-Build, 15 Dec 2026 11:45 AEDT)

**Authority:** Platform Admin decision of 15 Dec 2026, part B: prepare and stage in the repository only. **Nothing is written to the database.** There is no draft save, qualification, activation, admission or provider resume. Curtin stays paused.

## Staged files

| File | md5 | Content |
|---|---|---|
| `curtin-mapping-v32-staged.json` | a548215bab439e7798ffedeccd98351b | Live v31 without the `dated` pattern (`jsonb` md5 equals live `3c17486a…`) |
| `curtin-mapping-v33-trimester-staged.json` | 57c0878faa9e7d1259a5560a183de5a5 | v32 plus three `session` patterns: `Trimester 1, {year}`, `Trimester 2, {year}` and `Trimester 3, {year}`, with v32's lookahead `(?= (?!Applications unavailable))`. No `dated` pattern |
| `curtin-calendar-trimester-correction-staged.json` | a97eb60b9315b267a1ec8522339044c4 | Proved 2027 starts to add from stored calendar evidence `cf76e279` (captured 8 Dec, approved source, `main_teaching`): Trimester 1, 4 Jan; Trimester 2, 3 May; Trimester 3, 30 Aug. Each carries its verbatim quote, for example "2027 Trimesters Trimester 3 Start date Monday 30 August". The applicability rule is in the file |

## Regression on every available stored Curtin course page

The test covers the 697 stored Curtin course pages in the canonical local copy, plus live checks for the positive cases not in that copy. v33 patterns are applied with `{year}` = 2027. A date comes **only** from the proved calendar, from the staged trimester dates, or from the already-proved Semester 1 (15 Feb) and Semester 2 (19 Jul).

| Measure | Result |
|---|---|
| `dated` patterns in the set | **0** |
| Session candidates with a calendar date | Semester 1: 387 · Semester 2: 310 · **Trimester 1: 20 · Trimester 2: 13 · Trimester 3: 20** |
| Session matches with no proved date: held, no write | Special Study Period 1: 14 · Special Study Period 3: 14 · Full Year - Honours: 6 |
| **Negative controls:** printed 2027 dates on the pages (application windows, events carousel, census and every other date) | 1,951 checked. **0** became a candidate unless it is the proved calendar start of a period the page offers |
| 2028 rows ("Trimester 1, 2028 30 Aug 2027 16 Dec 2027" and similar) | Not matched (the year is 2027) |

**Positive cases** (the decision's mandatory regression cases):

| Course | Evidence | Matches | Result |
|---|---|---|---|
| 074577B | `63fa7e18` (live) | Trimester 1, 2 and 3, 2027 | 4 Jan · 3 May · **30 Aug**; offering from the course page, date from the calendar |
| 074652G | `ba028031` (local and live) | Same | Same |
| 093141F | `9a1541e6` (live) | Same | Same |

In each case 30 Aug 2027 now comes from "Trimester 3, 2027" on the course page and "Trimester 3 Start date Monday 30 August" on the calendar, **not** from the Trimester 1, 2028 application-opening date.

## Before either is applied

1. The engine correction for active-version selection is proven (single selector per provider and module).
2. The recovery paste has run and been verified.
3. The Platform Admin authorises the database steps, in this order:
   - save v33 (or v32 first);
   - qualify and activate it through the governed mapping route;
   - add the calendar proof through the calendar qualification route.
4. Curtin's pending candidates are invalidated and rebuilt from corrected evidence. No candidate from the v31 jobs is replayed.

**Still not covered:**
- Special Study Periods and Full Year - Honours need calendar proof of their starts.
- Block Sessions, Study Blocks, Extended Delivery Periods, Extended Terms and Research Terms need patterns and calendar proof.

These are listed per course in `curtin-118-recovery-cohort.csv`.
