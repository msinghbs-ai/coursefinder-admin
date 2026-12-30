# v7.4.3 update cycle: how a value is kept right after it is first written

COORD-S1, 30 Dec 2026, 19:32 AEDT, release 522. Part of the v7.4.3 design beside `MODULE-MAP-V743.md`. Written after the simulation the Platform Admin asked for at 19:02 (`coord-s1/2026-12-30/SIMULATION-NEXT-YEAR-117557B.md`): the design covered the first write of a value and not its change, its year or its end.

**State: design. Nothing in this file is live until its row in section 5 says LIVE with a receipt.**

## 1. The rule
Every live value has three things the platform can answer for: **when it is looked at again, what replaces it, and when it ends.** A value without them is not finished.

## 2. The cycle, module by module
| Step | Module | What happens | Outcome recorded |
|---|---|---|---|
| 1. Due | UniScout | A page or list is due when its time has passed (section 3), or a register or listing shows a change | `DUE` with its reason |
| 2. Look | UniScout | Plain read first, Firecrawl only where the site needs it, within the limits on Settings. Same bytes: stop here | `UNCHANGED` or a new stored copy |
| 3. New address | UniFinder | An address that names a year is looked for again each year: fee lists, handbook pages, entry guides, award pages. A new one is proposed, never assumed | proposal, or `NOT_PUBLISHED_YET` |
| 4. Read | UniRead | The container reads the new copy with the settings that are on | signed answer |
| 5. Compare | UniAdmit | Read value against live value, per field | `SAME`, `CHANGED`, `NEW_YEAR`, `GONE` |
| 6. Allow | UniGovern | The same checks as a first write | allowed, or held with its reason |
| 7. Replace | UniWrite | New in and old out in **one step, two receipts**. If the new one fails, the old one stays | receipts |
| 8. Check | UniValidate | The new row and that the old one is no longer shown | pass or fail |
| 9. Show | UniPublish | The year in force first, the next year beside it (section 4) | both feeds read back |
| 10. Explain | UniTrace | One line per course: looked at, changed or not, why | trace |

## 3. When each field is looked at again
Times are settings on Settings › Pipeline settings, never code. Proposed starting values:

| Field | Again after | Also when | A year change |
|---|---|---|---|
| Course link | 30 days | the page is gone or names another course | an address with a year is looked for again |
| Fee on a course page | 30 days; 7 days from August to January | the university's fee list changes | next year is added, this year stays |
| Fee list | 30 days; 7 days from August to January | | the new year's list is registered as a new list |
| Start dates | 30 days | the calendar changes | next year is added; a past start is no longer offered |
| Closing dates | 14 days | the start changes | follows its start |
| English, entry wording, entry marks | 60 days | the policy or guide has a new edition | replaced in one step |
| Awards | 30 days; 7 days in the last 30 days before closing | the award listing changes | same series, new round |
| Description | 180 days | | |

## 4. Years and ends
- **Year in force:** the fee shown is the one for the year a student would start. A later year is shown beside it as next year, never as current. Additive on v3; the frozen v2 is not touched.
- **First-year fee:** says so by name, and never leaves the amount empty.
- **A start in the past** is not offered. The row stays as history.
- **An award that has closed** is not shown (Platform Admin, 15 November 2026, 11:22: "a closed scholarship is not served"). One that opens again keeps its place with its next round.
- **An award series has no year in its name:** "2027 X" and "2028 X" are rounds of one award.
- **A page that is gone:** the value stays until the course is gone from both the register and the site (archive rule), marked as not confirmed since its date.

## 5. The pieces
| # | Piece | Gap it closes (simulation step) | Owner | READY | State |
|---|---|---|---|---|---|
| 1 | `Fees-ShowYearInForce` | 6 | S1-Build-2 | Thu 18:00 | #2722, code passed 20:50; live Thu 22:00 |
| 2 | `Admit-ReplaceChangedEnglishAndEntry` | 9 | S1-Build-3 | Thu 18:00 | #2721, code passed 20:48; live Thu 22:00 |
| 3 | `Scholarship-SeriesAcrossYears`, with taking closed awards off **by a named list of ids** | 10, 11 | S1-Build-3 | Thu 21:00 | #2723, code passed 21:06; live Fri 12:00 |
| 4 | `Cycle-UpdateAllFields`: steps 1 to 5 over the existing cycle, Admit now steps and settings | 2, 3 | S1-Build-2 (steps 1 to 3), S1-Build-3 (steps 4 and 5) | Fri 18:00 | #2725 on hold for one fix, #2724 waits for the joint test; ships **off** |
| 5 | New reader's proof accepted, so the old database proof can go | 4 | S1-Build with S1-Acceptance | answer Mon 4 Jan 12:00 | question open |

**None goes before the 41 test cases or the 01:00 fees switch.**

## 6. How it starts
The mandate's rule 6 says "On demand, not schedules". Sign-off test 3 needs two unattended cycles. Both cannot hold. **Proposed, waiting for the Platform Admin's yes:** one daily start that works only through what is due, for the universities that are switched on, within the limits on Settings, beginning with one university. Until he says yes, a person starts the cycle; everything else in this file is the same.

**Answered, Platform Admin, 30 Dec 2026, 23:29 ("Yes to all pending ones told you"):** yes, one university, **Federation**, from Saturday 2 January 18:00. Each further university is asked with the result of the one before.

## 7. How it is tested
The simulation is repeated, rolled back, after each piece, and on the live system for one university by Saturday 18:00. It passes when all of these hold:
1. A new year's fee is added and this year's is still the one shown.
2. A changed amount in the same year replaces the old one, two receipts.
3. New starts are added; past starts are not offered.
4. A changed Nepal mark shows on both feeds.
5. A changed English score and a changed entry wording replace the old ones.
6. A closed award is gone from both feeds; its next round takes its place.
7. An unchanged page writes nothing.
8. A failed new value leaves the old one live.
9. The run starts by itself, twice, with one outcome for every course.

Signed: COORD-S1
