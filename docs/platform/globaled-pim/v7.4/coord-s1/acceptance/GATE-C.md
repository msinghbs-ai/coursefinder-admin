# Gate C verdict (UNTETHER-01 phase 4)

Written by S1-Acceptance only. No other lane edits this file.

## Review 1 · run 5 · 25 Dec 2026, 17:53 AEDT

**Verdict: NOT ACCEPTED.** Run 5 is sound as a run (0 faults, every case accounted for), but its differences are not all explained: 15 rows have no final class, and most of the class (b) rows carry no value a reviewer can check.

Reviewed: GitHub run 51705592697, pin `b5dad24d…ad2a`, set digest `6eaa8f32…7880`, cutoff 25 Dec 2026 01:00Z; report `../2026-12-24/PHASE4-RUN-51705592697.md`; case rows `pipeline.untether_phase4_run_cases`; releases 163 §3, 185 §1, 187 §8, 202 and 204 §5; Pilot `scripts/untether/equivalence.mjs` and its harnesses. Read-only throughout. Run 6 (51732563211) was still running and is not part of this verdict.

## 1. The gate, test by test

| Test | Result | Basis |
|---|---|---|
| Zero run faults | **Met** | 27,370 case rows, one pin, one set digest, no fault reason on any row |
| Counts agree with the report | **Met** | 25,895 match, 0 configuration gap, 1,475 review, the same per harness |
| Pinned copies left out are out of scope | **Met** | I rebuilt the newest-copy part of the pin rule at the cutoff: 386 copies have no page text. 23 are course pages at four universities whose stored files do not read back, which the runner swaps for a readable copy of the same address. The other 363 match the report's count: scholarship copies, register and QILT files, plain-text copies and one JSON file, as release 187 §8 allows |
| Every difference has a reviewed class | **Not met** | 15 rows are open by COORD-S1's own record (release 204 §5): 13 "(b) candidates", `659fcb5b` and `21d65cbe` |
| Classes are correct and supported | **Not met** | Findings A to D |
| No protected value changed | **Met by design** | Every read of the run is a read-only transaction and the runner has no write path to live values |

## 2. Findings

**A. The proof release 202 §2 relies on is not in the record (1,383 rows).** Release 163 §3 accepts (b) only where the new value is quoted. Release 202 says the case row's `new_value` is that quote. It is empty, and so is `old_value`, on all 1,377 accordion (1,290), list (86) and English band (1) rows. The 6 fee rows hold only the word "read" on both sides, with no course or amount. Under release 163 §3 these 1,383 rows stay under review. The 57 link rows do hold their values.

**B. The reason given for the 84 list "award" rows is not established.** The record says today's reader attaches an award to the wrong item.
- The codes are unit codes on course pages, not scholarship awards. On all 86 list pages no code is printed near the word "scholarship".
- The harness looks for the code in the first list item that prints it. When today's reader took the code from a **table row**, the two places differ and the note appears even though both readers are right. I reproduced this offline with the harness's own code.
- The page texts fit that cause: 85 of the 86 pages print a unit code more than once. Adelaide `00a50da5` prints RESE5000 in a study plan and again in a "Course name / Course code / Units" row.
- So these rows may be a fault of the comparison, not (b).

**C. Five of the 19 class (a) rows are in the wrong class, and the planned fix would be harmful.** The five Monash University rows (cases 819, 829, 843, 851, 853) are recorded as missing ownership facts.
- Each page prints a CRICOS code of **Monash College**: 086068B, 045084G, 043634K, 061625F, 043633M. The Monash University courses are 116962H, 116953J, 116958D, 116952K, 116957E.
- The new operation is right to refuse; today's reader matched on title alone. That is **(b)**.
- Ownership is read from the catalogue's active registrations. There is no rule key to draft, and adding these codes to Monash University would break GOLD2. **Please do not add them.**
- Case 2023 (University of Divinity) prints two other universities' codes in a policy document. Both sides refuse and nothing is written: explained, not a configuration gap.

**D. `58d0b028` (NIDA) is not class (c).** Class (c) means the design cannot express the case. Release 204 §5 says the operation will be corrected to carry the missing proof span, so it is a defect in the new operation. It stays open until a run shows it backed. Six active 2027 NIDA fees cite this copy today.

**E. The 13 term rows are correctly (a), but nothing has been configured.** They are two universities, not one: ANU 9, New England 4. ANU has only the alias "Semester 2=July" and New England has none; neither has a draft. Seven more ANU cases have the same gap and count as matches because both sides hold.

**F. The board rows look harmless, and there is a likely cause.** The operation cleans Markdown marks (line breaks, bold, escapes) out of a cell; the harness's copy of today's reading does not. On rows rebuilt from the page texts, 8 of the 14 pages gave label-only differences, with the same minimum, value and scale. A line break inside a printed minimum shortens the words without changing the value, which could explain `659fcb5b`. My rebuild put the line breaks in, so this is a lead for S1-Build, not proof.

## 3. Limits of a pass on this run

These do not block the gate. They should be known at cutover.
- **22,649 of the 25,895 matches** (accordion, both band ladders, list, PDF grid) store no values. They rest on the harness's own flags, and the rows do not say how many matched because neither side found anything.
- **Fee schedules:** 16 of the 17 matches are both sides refusing. Only the ACU schedule was read and found equal.
- **`labelled_value` and `table`:** no cases, so nothing is proved for them.

## 4. Cases sampled

Stored page = the `page_text_v1` reading signed with the copy's own hash. This lane cannot open the raw stored files, so page markup (for example, whether a section is an ARIA panel) was not checked.

| Harness | Cases | What I checked | Result |
|---|---|---|---|
| Link, match (9) | 339 UNSW, 577 Griffith, 630 Sunshine Coast, 1166 Tasmania, 1856 Melbourne, 1975 Queensland, 1987 Southern Cross, 2075 Avondale, 2111 Torrens | Printed code or title against the live course and link | 9 agree. 2111's address is a listing page that prints the course's code |
| Link, (b) (3) | 392 Swinburne, 1167 Tasmania, 1945 Queensland | Seven-digit code on the page | **(b) reasoning holds:** 0101744, 0101853 and 0101742 are printed; the stored reading had found no code |
| Link, (a) (6) | 819, 829, 843, 851, 853 Monash; 2023 Divinity | Printed codes against their owners | Class wrong (finding C) |
| Term row, match (8) | 44, 110, 358, 525 ANU; 608, 645, 678, 702 New England | Quote on the page; date against the live intake | 8 quotes on the page. 6 dates equal live; 110 and 525 give 1 Dec 2026, now past, and live holds none |
| Term row, (a) (13) | 125, 225, 252, 397, 433, 440, 473, 535, 557 ANU; 640, 641, 642, 732 New England | Live label against the layout and aliases | Class right (finding E) |
| Term date, match (4) | 67, 179, 188, 308 Newcastle | Quote, live start date | 188 agrees with the page and live; the other 3 hold on both sides |
| Central term, match (1) | 0 Newcastle | All 5 terms | Every line is on the page |
| Band ladder, board (14) | all 14 rows | Rebuilt rows through both readers | Finding F |
| Band ladder, English (1) | 4832 UTS | Page rows through both readers | Difference not reproduced from the page text; needs the row |
| List (12) | 1042 Macquarie; 1248, 1282 UNSW; 3796, 3835 RMIT; 5303 Notre Dame; 5306, 5466 Adelaide; 6156, 6199 ANU; 7248, 7294 Torrens | Where the codes are printed | (b) reasoning not supported (finding B) |
| Accordion (22) | 1, 46 ACU; 277, 288 Flinders; 616, 631 UNSW; 911, 981 Federation; 996, 1029 Victoria; 1148, 1274 Queensland; 1434, 1435 Charles Sturt; 1479, 1509 New England; 1544, 1583 Edith Cowan; 1672, 1730 James Cook; 1768, 1787 Torrens | Stored reading and harness logic | The code gives this note only when every extra section is an ARIA panel, so the reason is plausible. No section is recorded, so none could be checked |
| Fee schedule, review (5) | 5 Newcastle, 9 Sunshine Coast, 15 Federation, 21 NIDA, 23 Charles Sturt | Two live fees each against the page | All 10 amounts are printed on the page for that course. What differs between the two readers is not recorded |

**(b) reasoning, 41 sampled rows:** it holds for the 3 link rows; it is not supported for the 12 list rows; it cannot be checked from the record for the 22 accordion, 1 English and 3 classified fee rows (9, 15, 23).

## 5. What would make this ACCEPTED

On run 6 or a later run, with no other change to the gate:
1. **A final class for every review row,** including the 13 board candidates, `659fcb5b` and `21d65cbe`.
2. **The proof for (b).** For accordion, list and English rows: the new reading's quoted words, or at least how many sections or items differ with one quote per row. For fee rows: course code, old amount, new amount and the typed reason. The rows are in the database only, so no page text reaches the public log.
3. **The list comparison corrected or the 84 rows explained** (finding B).
4. **Monash reclassed to (b), Divinity explained, and no ownership facts added** (finding C).
5. **NIDA backed by a proof span,** or its case put to the Platform Admin as a true (c) (finding D).
6. **The 13 term rows** configured and shown on a run, or accepted by name as open (a) items that must close before cutover.

## 6. Noted for COORD-S1, outside this gate

The same five Monash College pages support active February, June and October intakes on the five Monash University diplomas. Those pages print another provider's CRICOS codes, so the intakes may not meet GOLD2. Nothing was changed.

Signed: S1-Acceptance

---

## Review 2 · run 7 · 25 Dec 2026, 22:15 AEDT

**Verdict: NOT ACCEPTED.** Most of review 1 is closed. The new proof, however, shows that the new fee schedule reader loses correct 2027 fees at five universities. Those rows are recorded as (b), "old code wrong"; for most of them the old code is right.

Reviewed: run 51765930969, fresh pin `bd5b7f15…fadf`, set digest `d66a0582…3ba7`, cutoff 25 Dec 2026 05:30Z, Pilot c6fb7212 (#2566); report `../2026-12-25/PHASE4-RUN-51765930969.md`; all 27,370 case rows and their `detail.proof`; releases 206 to 211. Read-only. 25,991 match, 1,379 review, 0 run faults; my counts agree with the report.

### 1. The blocker: fee schedules (7 rows)

Rows read from each stored schedule, from `proof.rows_read`:

| Case | Schedule | Today | New reader | Reasons given |
|---|---|---:|---:|---|
| 4 | Newcastle undergraduate | 126 | 27 | OTHER_YEAR |
| 5 | Newcastle postgraduate | 64 | 0 | OTHER_YEAR, TABLE_END, 5 with none |
| 9 | Sunshine Coast | 118 | 0 | OTHER_YEAR |
| 15 | Federation | 82 | 0 | OTHER_YEAR, AMBIGUOUS_AMOUNT |
| 19 | Melbourne, study abroad | 2 | 0 | AMBIGUOUS_AMOUNT |
| 20 | Melbourne, Tables 2 and 3 | 296 | 0 | TABLE_END |
| 23 | Charles Sturt | 52 | 0 | OTHER_YEAR |
| | **Total** | **740** | **27** | |

- **The old amounts are mostly right.** The proof lists up to 50 courses a schedule, 302 in all. On the stored pages, 301 have today's amount printed beside the course code. 279 equal the course's live 2027 fee.
- **"Other year" is not what the documents say.** All seven are registered as 2027 schedules and print 2027 in their titles or table headings. The reason names the first boundary line met when no proven heading was found above the row (`op-fee-schedule-block.ts`, `bindRows` and `boundary`). It does not show that the fee belongs to another year.
- **Part of Federation is a real (b).** For 9 listed courses today's reader takes the half-year amount, not the annual one (for example 115404B and 116395A). The new reader does not correct them; it drops the whole schedule. The two Melbourne study abroad rows may also be rightly refused, because the registration says "per semester".
- **Effect at cutover.** 598 active 2027 fees cite these six documents. They would not disappear on the day, but the new reader could not confirm or refresh them. Only 2 of the 25 schedules (ACU and NIDA) are read in full by both readers; both refuse 16.

These rows need class (a) if a rule value fixes them, or an open defect in the new operation if not. They cannot be (b) as a group.

### 2. Review 1's conditions

| Condition | Result | Basis |
|---|---|---|
| 1. A final class for every row | **Not met** | No final class is posted on run 7. The 1,290 accordion rows are ready for one. Still open are the 14 board rows, the 4 list rows, the English row and `21d65cbe`, which has 5 courses with no reason |
| 2. Proof for (b) | **Met,** except English | All 1,290 accordion rows carry a quote, and every quote is on its stored page. Fee rows carry codes, amounts and reasons. The English row quotes the test name but not the number that differs |
| 3. List comparison | **Met** | 82 of the 86 rows now match. The correction is sound: it compares list items with list items |
| 4. Monash and Divinity | **Met** | Classed (b) in release 206; no ownership facts added |
| 5. NIDA backed | **Met** | `58d0b028` now matches and is backed |
| 6. The 13 term rows | **Met** | All 13 agree on both sides. The aliases are printed on the universities' own pages |

### 3. My reading of the other open rows

Offered as evidence; the classes are COORD-S1's to post.
- **Accordion (1,290):** (b) is supported. Every differing section is an ARIA panel that today's reader does not open. **Known limit:** on 579 of these pages every listed heading is a page control, such as an arrow icon, "+61" or "View transcript". No heading rule can match those sections by name.
- **Board (14):** harmless. The quotes show the new reader's cleaned labels, and only wording differs. `659fcb5b` differs in the printed words of 7 minimums, not in value or scale.
- **List (4):** 1282 and 5303 are nested items that today merges. 5948 and 7273 are unit codes in study notes, not awards. No value is at stake.

### 4. Cases sampled

| Harness | Cases | Result |
|---|---|---|
| Fee schedule (7) | 4, 5, 9, 15, 19, 20, 23: all 302 listed courses against page and live fee | Section 1 |
| Accordion (22) | 36, 68 ACU; 216, 296 Flinders; 637, 766 UNSW; 934, 980 Federation; 1018, 1090 Victoria; 1247, 1291 Queensland; 1436, 1438 Charles Sturt; 1503, 1507 New England; 1616, 1623 Edith Cowan; 1642, 1704 James Cook; 1755, 1785 Torrens | Every listed heading is on the stored page |
| Term row (20) | 20, 43, 86, 224, 346, 357, 414 ANU now dated; 125, 225, 252, 397, 433, 440, 473, 535, 557 ANU and 640, 641, 642, 732 New England now matching | 7 quotes on the page, giving 1 Dec 2026 on both sides; 13 hold for the same reason on both sides |
| Link, match (10) | 545 Swinburne, 864 Monash, 1207 Tasmania, 1434 UTS, 1515 Victoria, 1801 Adelaide, 1821 Melbourne, 1953 Queensland, 1986 Southern Cross, 2101 Torrens | Code on the page and an active live link for all 10 |
| Band ladder (15) | all rows | Every quote is on the page |
| List (4) | 1282, 5303, 5948, 7273 | Section 3 |

### 5. What would make this ACCEPTED

1. **Fee schedules:** each of the 7 rows matches, or every course still lost has a reason shown to be right on the page. Correct the rules or the operation, then run again on a fresh pin. A course may stay (b) only where today's amount is wrong, as with Federation's half-year amounts.
2. **The full list of affected courses** for these schedules. The proof stops at 50, so 411 or more lost rows are not named.
3. **Final classes** posted for every review row: accordion (1,290), board (14), list (4), English (1) and `21d65cbe`. For English, quote the cell that holds the number.

Nothing else from review 1 is open.

### 6. Known limits to carry to cutover

- `table` and `labelled_value` still have no cases. Codes that today's reader takes from table rows are now compared by neither harness.
- 22,731 page and PDF matches store no values, as in review 1.
- This lane reads stored page text, not the raw files.

### 7. Noted for COORD-S1, outside this gate

Federation 116454F holds a live 2027 fee from an older schedule file. The current schedule prints a lower annual amount. Nothing was changed.

Signed: S1-Acceptance
