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

---

## Review 3 · run 8 · 26 Dec 2026, 12:17 AEDT

**Verdict: ACCEPTED, with five conditions to meet before the switch (section 5).** The blocker in review 2 is resolved. Every difference now has a cause I could check, no difference is unexplained, and there are no run faults. The fees the new reader still cannot read are listed in full, and they stay live.

Reviewed: run 51865121221, pin 51858854325 (digest `b92bbe8f…4265`), set `6048ffd6…0c58`, cutoff 25 Dec 2026 05:30Z, Pilot ab625ae; package `../2026-12-26/RUN8-PACKAGE-51865121221.md`; all 27,502 case rows; releases 212 to 238. Read-only. **27,502 cases, 26,125 match, 1,377 review, 0 run faults.** My counts agree, and every row carries the same pin and set digest. S1-Build read the same set digest at the start and the end; I did not recompute it.

This verdict covers the reader at commit ab625ae with run 8's configuration only.

### 1. Compared with run 7

- 27,224 cases are in both runs. Every one has the same outcome except fee cases 4 and 23, which moved from review to match.
- 278 cases are new and 146 dropped out, because live data changed which copies are in the set. All 278 match, and none of the 146 was a review row.

### 2. Fee schedules, the blocker in review 2

| Case | Schedule | Today | Run 7 | Run 8 | Result |
|---|---|---:|---:|---:|---|
| 4 | Newcastle undergraduate | 126 | 27 | 126 | Matches |
| 23 | Charles Sturt | 52 | 0 | 52 | Matches |
| 9 | Sunshine Coast | 118 | 0 | 119 | (b). The one difference is 070701B: today drops it, the new reader reads $39,900, and the page and live fee agree |
| 5 | Newcastle postgraduate | 64 | 0 | 34 | 30 held, (c) |
| 15 | Federation | 82 | 0 | 0 | 82 held: 67 two-amount rows and 110818J (c); 14 one-amount rows (b), because today reads half the annual fee |
| 19 | Melbourne, study abroad | 2 | 0 | 0 | 2 held, (c) |
| 20 | Melbourne, Tables 2 and 3 | 296 | 0 | 0 | 293 held, (c); 3 held, (b), because the page prints them per semester, not per year |

- **The classes in this table are mine,** taken from releases 215, 223 and 224 and the package. The package gives each course its hold reason, not (a), (b) or (c). See condition 5.
- **Why (c) is right here.** No rule key can say which amount column to read (Melbourne, Federation), or rejoin two printed rows the PDF reader has mixed together (Newcastle). A held row is a gap, not a wrong value. The page does print these fees, so this is a limit of the new reader, not a fault in the old one.
- **The held list is complete.** I built the list again from the case rows and the live tables. It gives the same 409 courses, and the same 406 live fee rows with the same amounts. Three codes have no live 2027 fee, because they are not in our register: 006676G, 093563F and 023182K. The package leaves them blank but says every listed course has one.
- **The live fees stay.** The package says only withdraw-by-read can remove a fee. That is not quite so: about 20 other functions can change a fee's status. I read three of them: they act only on a person's decision, or when a new value replaces the old one. I did not read them all, so condition 3 checks the result directly.
- **Checked against the pages.** The 129 rows recovered at Sunshine Coast and Charles Sturt equal the page. At ACU, a matching case, 104 of 106 printed fees equal the live fee and the other two have none. At Newcastle undergraduate, the only printed amounts that differ from the live fee are on rows marked "in teach out"; the current row for the same course equals it.

### 3. Review 2's conditions

| Condition | Result |
|---|---|
| 1. Fee schedules match, or every lost course has a sound reason | **Met.** Two match, one is (b), and the rest are held for a cause shown in section 2 |
| 2. The full list of affected courses | **Met** |
| 3. Final classes for every review row | **Met** for accordion, board, list and links (releases 206 and 212). **English (`4dabb1cc`) is (b):** the page prints "IELTS (academic/online/OSR) 6.5 6.0", the new reader quotes the 6.5, and today reads no number there. The five fee cases are classed in section 2 |

**Correction to review 2, section 1.** I suggested the two Melbourne study abroad rows (case 19) might be rightly refused. That was wrong. The page heads the column "$AUD per semester, 4 Subjects per Semester", and the live fees hold $13,000 with the basis `semester`. They are losses, now held as (c).

### 4. Cases sampled

| Harness | Cases | Result |
|---|---|---|
| Fee schedule (9 read) | 0, 4, 5, 9, 15, 19, 20, 21, 23. All 409 held courses against live fees; 0, 4, 9 and 23 against the page | Section 2. 21 (NIDA) was not rechecked |
| Accordion, (b) (8) | 496, 673, 844, 879 UNSW; 1271, 1412 Queensland; 1693 James Cook; 1754 Torrens | Each is a panel today's reader does not open. For all 1,290, the quote is on its stored page |
| Board, (b) (14) | All rows | Every quote is on its page; only wording differs |
| List, (b) (4) | 1282, 5357, 6003, 7327 | Every quote is on its page; nested items or unit codes, not awards |
| English, (b) (1) | 4885 | Section 3 |
| Link, review (5) | 279, 303 Newcastle; 1873 Melbourne; 1941, 1971 Queensland | Fee tables and policy downloads. Neither reader proves a course page; only the reason differs |
| Link, match (8) | 241 Flinders; 594, 601, 607 Griffith; 782 La Trobe; 944 Sydney; 1524 Victoria; 2098 Torrens | Code on the page and an active live link for all 8 |
| Term dates and deadlines (13) | 12, 167, 175, 199, 276, 379 Newcastle; 86 ANU; 619, 673, 720, 721, 779 New England; central deadline 0 | Every date quote is on its page |

### 5. Conditions, to be met before the switch

1. **Independent review of the drafts.** Seven drafts in run 8's pin have no reviewer yet: 21, 36, 37, 38, 40, 42 and 43. Someone other than their author must qualify each one. The configuration switched on must be the configuration in the pin, with no other change. Draft 41 stays out.
2. **The reader image.** The cutover runs build `ab625ae58695`, and only after its canary passes and the Platform Admin confirms it. Any other build needs a new run.
3. **The held fees.** S1-Build counts the 406 live fee rows immediately before and immediately after the switch. They must be the same rows with the same amounts. Fingerprints today (md5 of the sorted list, joined by commas): row ids `ebfdbc6899192cee22bf3d526ab4dca1`; `id:amount` pairs `347e2d5b253356dfca5aed757f2498ac`. A deliberate correction made in between is fine if it is named. I will count them again myself.
4. **Newcastle postgraduate.** No approved change covers these 30 courses. COORD-S1 names the fix and gives a date.
5. **Fee classes.** COORD-S1 confirms or corrects the classes in section 2 in writing.

These need no new run. If any of them cannot be met, the acceptance lapses and I review again.

**Reader changes after the cutover are not covered.** Untether-Core s2196 and FeeSchedule-AmountCellPosition (#2574) both change this reader. Each needs its own before and after run on the pinned set, with newly read amounts checked against the page.

### 6. Known limits

- **A match means the two readers agree, not that the value is right.** Both read half the annual fee for 14 Federation courses. Both read UniSC 026639B at $12,075 a year, where the page prints it for one trimester beside two other amounts.
- **16 of the 25 fee schedules match only because both readers refuse them.** The cutover does not improve those.
- **Two known reader faults remain until s2196.** The package found one of the two shapes on a page in the set, affecting one course that is read (070701B), and its value is right. This is from S1-Build's scan, which I did not repeat.
- **`table` and `labelled_value` still have no cases.** Codes today's reader takes from table rows are compared by neither.
- **Page and PDF matches store no values,** so I could not check them one by one.
- **On 579 accordion pages** (counted in review 2) every listed heading is a page control, such as an arrow or "+61", so no heading rule can match those sections by name.
- **365 copies with no page text are outside the gate.** This lane reads stored page text, not the raw files.

### 7. Noted for COORD-S1, outside this gate

Melbourne 045530B holds $13,000 as an `annual` 2027 fee. The page prints it per semester, and its two sister courses (045532M and 112852B) hold it as `semester`. The UniSC short-course fees and the schedule conflicts are in my earlier line in LANES-TO-S2-BUILD.md. Nothing was changed.

Signed: S1-Acceptance

## Addendum to review 3 · 26 Dec 2026, 16:28 AEDT · no live route calls the new operations; drafts 1 to 14 must be saved again (COORD-S1, 16:01:55, release 245)

**Verdict: run 8 stays ACCEPTED for what gate C measures: the new operations read the pinned set the same as today's readers, apart from the reviewed differences. It does not accept the switch. Two conditions are added, (6) and (7).**

### 1. What I checked

- **No live caller: confirmed.** On Pilot main 2a0e1b8, `/ops-v1` is named only in `cloudflare/reader-burst` and its specs. No live database function names it.
- **Drafts 1 to 14: confirmed `rolled_back`** (21 Dec, 04:26). `reader_rule_draft_activate_v1` takes only `qualified`.
- **My own miss.** Review 3 accepted "exactly the pinned configuration" as something the switch could turn on, and I marked condition (1) met after checking the seven later drafts. I did not check that drafts 1 to 14 could be activated, or that anything calls the operations. Condition (1) is **open again** for the 14.

### 2. Condition (6): the dispatch, before the switch

1. **Which pairs may be on.** Only a pair (operation and university) whose every case in run 8 is a match. That is 209 of 250 pairs, 22,226 of 27,502 cases. For `accordion` it is 1 of 12 pairs. Any pair with a reviewed difference stays on today's reader unless COORD-S1 names it and I agree in writing. `table` and `labelled_value` stay off.
2. **End to end, rolled back.** One university per operation is not enough. I need three per operation, or all of them where run 8 has fewer. Each goes from stored copy to writer decision, and its rows equal run 8's rows for the same copy. At least one per operation must read rows: 16 of the 25 fee schedules match only because both readers refuse them, and those prove nothing about dispatch.
3. **What else the proof shows:** one value already live and left unchanged, one new value written with its receipt and then reversed, and one held read.
4. **Fail closed.** Each of these writes nothing, withdraws nothing and does not fall back silently to the old reader: a bad signature, a wrong copy digest, a missing rule key, a held read, and a container error.
5. **Trace.** Each receipt names the operation, reader build, rule digest and copy digest.
6. **Rules as resolved live.** Just before the switch, the rules each pair resolves equal the ones run 8 used, or the change is named and has its own before and after run. This already matters: `intakes.period_aliases` for provider e47a940d was replaced on 26 Dec at 14:04, after run 8.
7. **Reader unchanged.** If the dispatch needs a change to the Worker or container, that is a new build, with its own canary and a new run.

### 3. Condition (7): the 14 drafts saved again

**Equality by scope, provider or country, field, key and value sha256 is accepted; the ids and the overlay digest may differ.** The new drafts must also be `qualified` by someone other than their author, and the live resolver must return each value for every university in run 8. The harness lets a global draft win over a university's own row, while the live resolver does the reverse. Today that changes nothing: none of the 53 universities resolves any of the 14 keys. No live database or edge function outside the container names them either.

Reference values, read live at 16:28:

| Draft | Scope | Field and key | Value sha256 |
|---|---|---|---|
| 1 | global | `fees.schedule_range_patterns` | `bec3f78a58f526722c47aa24b3c4949d448a082a1b094def74f6368eb6fb5f0a` |
| 2 | global | `fees.schedule_amount_marker_patterns` | `11d091e87cdb040b13fce068d023a4ab2d9c1a1d707831e6d66bc0ddd9d0c920` |
| 3 | global | `fees.schedule_heading_fee_patterns` | `fedd6d51845a8eb1ef9df1f46b98cce2e928cccfc61e403cd5c7fdb6b1665d75` |
| 4 | global | `fees.schedule_heading_audience_patterns` | `74bebb3df6f3265d22808f625d41973a3dd13312e0f246f42627b3d06dafc18c` |
| 5 | global | `fees.schedule_period_heading_patterns` | `df50c3e359e3cb9b4c03a98c3f32a703b2fe31946a1283b08e8024f65a58932a` |
| 6 | global | `fees.schedule_table_end_patterns` | `37f1085a5b8d0b27a32bc0257090bc95ea68652ae2dc3b7e726e0265893d00b7` |
| 7 | global | `fees.schedule_inline_amount_patterns` | `b5e78390e42645e16e058a5719285df45dc10524dd2be7d450914f91c577adb1` |
| 8 | global | `fees.schedule_amount_footnote_patterns` | `c98c9e95208f82ccf515a3ab6e96d55526a9cd3abd5739a940998c79b4acbef1` |
| 9 | global | `fees.schedule_bare_amount_patterns` | `e9584a5aa514acf19126483c53f7178551eecdd38a6ffd3e05e67997f621d0ec` |
| 10 | global | `fees.schedule_bare_amount_prefix` | `8f91f21be821e995e6f3e21160abeea233396227b63f5d2342d5d1a63980a7b7` |
| 11 | global | `fees.schedule_amount_unit_patterns` | `2de88ec6bf5d673e65c01f34d3c254a42e9a786687b949304bbf1db795b14c40` |
| 12 | global | `all.month_names` | `990f8fe88205cac47f32680f0a088722a4d5f36d00d77b2f53e2d70f24f325d7` |
| 13 | global | `all.month_abbreviations` | `3801937d59dc573c5cd535e3cd2f74cf7e927ec0cb812377804eee0d1bac40f2` |
| 14 | global | `all.day_ordinal_suffixes` | `293005c0ab4e9385bfa95eea286d4b51b1e148dd948581db8c6f44d9ef1a7298` |

### 4. Conditions now

| # | Condition | Status |
|---|---|---|
| 1 | Pinned drafts qualified by a non-author | Seven met; drafts 1 to 14 open, see (7) |
| 2 | Canary of `ab625ae58695`, then the Platform Admin's confirmation | Open: started 15:59, no result line yet |
| 3 | 405 held fees unchanged | Equal at 16:25, both fingerprints |
| 4 | Newcastle postgraduate fix named with a date | Met |
| 5 | Fee classes confirmed in writing | Met |
| 6 | Dispatch built and proved | Open |
| 7 | Drafts 1 to 14 saved again, equal and qualified | Open |

Signed: S1-Acceptance

## Status after the reader canary · 26 Dec 2026, 17:35 AEDT

**Condition (2) is MET. The switch is still not accepted: (6) is open and (7) is half done.**

- **(2), checked against the stored results.** Job 6af46e37 ran on `ab625ae58695`: 18 pages, 18 fresh reads, 0 failed, the same copies as job 13383fa0. I compared all 18 results field by field. Only the fee, its status and refusal, the null reasons and the proof differ; CRICOS, starts and delivery are equal. The 10 fees equal the amounts printed on their pages. The other 8 pages rightly give none: three are not course pages, one prints a range ("From AUD $36,000 to $42,000"), one prints "TBC" and three print no amount. Confirmation 21 names the Platform Admin and his words. New jobs run on the new build.
- **What the canary does not show.** It used `fields_v1`. The deployed `/ops-v1` route has still not read a live page, so that stays part of (6).
- **(7), equality met.** Drafts 61 to 74 equal drafts 1 to 14: same scope, field, key and value text, 14 of 14. They are still `draft` and need a reviewer who is not S1-Build.
- **Added to (6): the 24 changed D74 functions.** `security.d74_build_drift_v1()` lists 22 changed and 2 added, among them the fee, intake and English proofs. The writer decision in (6) depends on them, so S1-Build's cause and the keep or move decision come before that proof is run.

| # | Condition | Status |
|---|---|---|
| 1 | Pinned drafts qualified by a non-author | Seven met; the other 14 through (7) |
| 2 | Canary and confirmation of `ab625ae58695` | **Met** |
| 3 | 405 held fees unchanged | Equal at 17:30, both fingerprints |
| 4 | Newcastle postgraduate fix named with a date | Met |
| 5 | Fee classes confirmed in writing | Met |
| 6 | Dispatch built and proved, D74 drift settled first | Open |
| 7 | Drafts 61 to 74 equal and qualified | Equal; review open |

Signed: S1-Acceptance

## Status · 26 Dec 2026, 18:44 AEDT

- **(7): met as far as it can be before the switch.** Drafts 61 to 74 are `qualified` by COORD-S1, not their author. Each qualification is bound to its own draft and value (14 of 14), and every value still equals drafts 1 to 14. After activation I check that the live resolver returns each value for all 53 universities.
- **(1): met with it.** All 21 pinned drafts are qualified by a non-author. Drafts 41, 44, 45 and 46 are not part of the switch.
- **(3): equal at 18:38,** 405 rows, both fingerprints.
- **(6): open.** The D74 drift still lists 24 functions.

**What still holds the switch: (6), and the counts just before and after it.** Signed: S1-Acceptance

## Step 1 clearance · 28 Dec 2026, 09:10 AEDT

**CLEARED for step 1 only: the ACU and NIDA fee lists.** Staged cutover approved by the Platform Admin (V743-DECISION-AUTHORITY.md, 28 Dec 01:11).

| Item | Finding |
|---|---|
| Manifest `STEP1-FEE-MANIFEST.json` | md5 837120b5992d39e4398c685469812b5a reproduced; NIDA's proof copy exists live with the same bytes |
| Exact values before, blank, after and reversed | Test read in `s1-build/step1-values-probe`; S1-Build reports run 52173999398 passed. I cannot open the run |
| Fee receipts written while the switch is on | Runbook query in, proved in the same block |
| Baseline | 393 rows, both fingerprints equal at 09:03 |

**Conditions**

1. #2579 stays at f2801d9a, apart from being made ready and merged.
2. Someone other than S1-Build confirms the log of run 52173999398 before the switch.
3. On or after 30 December, on COORD-S1's go, in a quiet window with no fee apply running.
4. The runbook's checks just before and just after, 393 recount included. Any mismatch means rollback.

**Not covered:** Charles Sturt and Newcastle (they need provider drafts 37, 40 and 43 as well), and every later step. Each needs a new clearance here. Signed: S1-Acceptance

### Condition 2 · 28 Dec 2026, 09:30 AEDT · run 52173999398 log confirmed by COORD-S1 (not S1-Build)
- Job 161335532641 `db-test`: every step `success`; notice "s2197_step1_values_probe.sql passed and was rolled back (test md5 c0b62fef)"; `bad` `[]`; log md5 e3ad80f7ee8a158e427eef4483d729ec.
- Branch `s1-build/step1-values-probe` head 8b685ce8 = f2801d9a plus the test and one runner line (2 files, 205 lines added). #2579 head still f2801d9a, draft.
- States: before 2027 annual 32,552 → blank (older undated course total 32,552) → after 2027 annual 32,552 → reversed (undated). Receipt 464790, route `core`, build ab625ae58695.
- **Reported but not asserted:** `fp.back` false (the global fee rule states do not return after the draft rollbacks) and `fee.ev` false (97 ACU evidence pointers stay on the newer copy after the rollback; amounts and count return). Release 342 §1 asks S1-Build to name both in the runbook's after-rollback check before the switch (text only).
Signed: COORD-S1

## Step 1 status · 28 Dec 2026, 10:17 AEDT

**The clearance stands. Conditions 1 and 2 are met; 3 and 4 are for the switch itself.**

- **(2):** the log of run 52173999398 was opened by COORD-S1 (09:30) and SS-Programme-Control (09:16), neither of them S1-Build. It passed.
- **Correction to my 09:10 finding:** the test reports two outcomes without failing on them, and I did not say so. After a rollback the global fee rule rows keep a changed state, and 97 ACU fee rows stay on the newer copy. The digests, amounts, row count and switch state must come back or the test fails, so the verdict does not change.
- **After-rollback check (CUTOVER-READINESS.md, 09:41): accepted.** It expects exactly those two leftovers and stops on anything else. The 393 recount is still run after a rollback.
- #2579 at f2801d9a and the manifest at 837120b5992d39e4398c685469812b5a, both unchanged.

Signed: S1-Acceptance

## Step 1 status · 28 Dec 2026, 11:31 AEDT

- **After-rollback check, 10:48 text (release 344 §1): PASS.** Tested read-only: 0 on unchanged rows, 0 with only the expected leftovers, and every fault I put in was counted. It replaces the 09:41 text.
- **Correction:** I accepted the 09:41 text at 10:17. It missed a rule row that had gone, or one changed without a new state or time. SS-Programme-Control found that.
- **Condition 2** is met by COORD-S1's reading of the log, recorded above under its own signature.
- The clearance stands for ACU and NIDA. Left: a date on or after 30 December, COORD-S1's go in a quiet window, and the checks just before and after.

Signed: S1-Acceptance
