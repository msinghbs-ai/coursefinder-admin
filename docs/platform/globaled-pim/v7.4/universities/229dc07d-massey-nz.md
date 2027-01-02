# Massey University, New Zealand (229dc07d): record

## Delivery contract: eight steps
Owner, steps 1 to 5: **S2-FieldConfig**, claimed 2 January 2027, 17:10 AEDT. Order: [`../DELIVERY-CONTRACT.md`](../DELIVERY-CONTRACT.md) section 3. Read this section before each message, update it after each step.

| Step | State | Result | Time |
|---|---|---|---|
| 1 UniScout | **done** | The university's own sitemap was read today: 9,662 addresses (`a1dd249f`). Pages named below | 17:10 |
| 2 Capture | **done** | 164 pages stored, none refused: 157 course pages, seven shared pages | 19:13 |
| 3 Tie | **done** | 156 courses have their own page, and no two share one: 103 open on campus, 20 online from abroad only, 30 closed, 3 without a status. 99 have a register entry only and no page | 19:17 |
| 4 Settings | **done but for starts** | Fees: version 3, on. English: version 7, qualified. Entry and delivery: rules 631, 634, on. **Starts: draft 6 must not be switched on**; it waits for `CalendarDefault-NamedPages` | 19:26 |
| 5 Test and hand in | **done** | One list, 219 lines: [`S2-FIELDCONFIG-MASSEY-HANDIN.md`](../coord-s1/2027-01-02/S2-FIELDCONFIG-MASSEY-HANDIN.md) | 19:30 |
| 6 Check (S2-Acceptance) | next | | |
| 7 Switch on and write (S2-UniAdmit) | | | |
| 8 Read back | | | |

**Held for 2027 at claim, of 255 courses not marked closed:** fee for 2027 110, start in 2027 10, entry requirement 23.

**Pages named in step 1:**
- Course pages: `/study/all-qualifications-and-degrees/…`, 166 tied, 10 of them to courses closed to international students. 25 programme pages in the sitemap have no course tied to them, for example Bachelor of Agricultural Science (UBAGS) and Master of Counselling (PMCNS). To be checked in step 3.
- Fees: each course page, and the international fee list already stored (`4b539942`).
- Calendar: `/study/key-dates-for-semesters-exam-periods-other-events`.
- English: the international entry page already stored (`bf5c0090`), and `/about/university-calendar-and-regulations/english-language-competency/`.
- Entry: each course page, and `/study/entry-requirements-to-study-at-massey`.
- **Shared pages to fetch again in step 2:** key dates (copy of 13 November, `eade11f7`), international fees `/study/fees-and-funding/tuition-fees-for-international-students/` (21 October), international entry `/study/entry-requirements-to-study-at-massey/entry-requirements-for-international-students/` (27 November), and two not stored yet: `english-language-competency` and the general entry page.
- **Starts, corrected 19:30:** the course pages do not name a semester, but each links to "Admission application due dates" (`89f7b3ef`), which gives the semesters for 2027. So starts are published. 88 courses take both semesters.

S1-FieldConfig-NZCA, 30 Dec 2026, 23:54:20 AEDT. Drafts only: nothing switched on, nothing written, no value by hand.
Row by row, with evidence, quote and entry wording: [`MASSEY-SETTINGS-V2.csv`](../coord-s1/2026-12-30/MASSEY-SETTINGS-V2.csv) (md5 d5e415b2ebe825a0835f8591a76efdcc).

## State by field (155 courses open to international students in our catalogue, 265 active)

| Field | Live today | Ready for a pass | What stops the rest |
|---|---|---|---|
| Fee 2027 | 110 | **10 new whole-award fees** (one more needs its link first); 83 read the same as live | 30 programmes are not open to international students (the page says so); 19 print a range; 7 are right in amount but stored as a year when they are the whole award; 5 have no single amount in this form |
| Start dates 2027 | 10 | none | **No common start line.** The newest copies of 169 programme pages were searched (30 Dec 2026, 23:55 AEDT): 158 print no start term; 11 mention one in a sentence of their own, each worded differently (MY0021 MY0108 MY0356 MY0385 MY0337 MY0390 MY0430 MY0426 MY0336 MY0162 and one with no course). The calendar's dates are approved (22 February, 12 July) but do not say which course takes which |
| English | 20 | **96 courses** | 23 closed; 16 print their own score or name no standard |
| Entry wording | 1 | **77 courses** | 30 closed; 30 print "There are no specific entry requirements"; 6 print a further condition after the block; 12 held by the reader |
| India and Nepal | 0 | Not drafted yet | India: school-leaving marks are on the international entry page (bf5c0090); a panel setting is next. Nepal: not among its 40 country headings |
| Description | 149 | Not needed for most | Next |

## Drafts

| Draft | What | sha256 |
|---|---|---|
| Mapping v2 (md5 0b3d552c929227ad54429658ac313868) | fees and English; replaces draft v1 | 25a15f4098b4170420477486bd73170a340b4a93722ea97482cd3473fcb7f149 |
| Rule 224 | entry: headings | 9be66354ad31d08330cd5efbfee04927246247ac98d95388e0f2a30fdd6979b7 |
| Rule 225 | entry: fee lines | 730d1dd2452cec07931474d251b5a1260e7d3e602ec2dc0f3dd0e620818d504d |
| Rule 226 | entry: footnotes | fb8416d8ef9f18033ae494ac855a98579d36fe9a37d53ac257b506ecb90e46fd |
| Rule 227 | "Not open to international students", the page's own status line | 6a75605102655d91ed44170344137d03c116dde20d7d77a4dfa4cae4dea73a0e |
| **Rule 228, before anything else** | the programme's own page only; replaces live rule 527 | 0bc4a70f3fa020b5874f79ba2d17ac91e150b34b0f9abe0d4b2133f9fd8ac696 |

## How it reads, and why
- **Rule 527 is too wide.** It takes a specialisation page under a programme for the programme itself (Farm Management for the Bachelor of Agribusiness, Statistics for the Graduate Diploma in Arts). 118 stored specialisation copies print one fee that would then stand for the whole award. Rule 228 stops that and must be on before the fees.
- 120 credits is a year; 60, 150 and 180 credits are the whole award (`total`), never scaled. A range is never read.
- English: the programme page prints its level and that Massey's standard applies; the international entry page gives undergraduate 6.0 / 5.5 and postgraduate 6.5 / 6.0. Graduate certificates and diplomas print that they take the undergraduate standard.

## Test
- `fields_v1` on **every stored copy: 1,357 copies of 264 pages**, reader 8fd9acd95189, 0 failed. Jobs dac5187d, ed59c678, 985347ff.
- 756 fees read, every container check true on all of them; none on a page marked not open to international students. One page changed over time: Master of Resource and Environmental Planning, 51,700 in October and 37,000 now, which is also what is live and what the central list prints.
- Checked against the university's own international fee list (4b539942): 94 agree, 4 are not in it. **Three differ in form, for S1-Acceptance:** Bachelor of Commercial Music 43,380, Bachelor of Science 43,570 and Bachelor of Screen Arts 46,950 are one amount on their own page (11 December) and a range holding that amount in the list (21 October).
- Address and page title name the same course on every page but four, which differ only in form: MY0057 (Hons), MY0373 and MY0402 (a macron), MY0258 ("of" and "in").

## Tried and closed, do not repeat
- MY0108 Bachelor of Veterinary Science: the page repeats its note, so the load stands too far from the amount for one quote (86,750). The central list proves it (S3-FieldConfig-2, 27 Dec): list route.
- Start terms: no common line on the programme pages; 11 single sentences are not one rule.

## 2 Jan 2027, 20:05 AEDT · S2-FieldConfig · English settings in the form the policy writer reads
Version 9 (qualified) and its rules, drafts 635, 636, 637, wait for S2-Acceptance, then COORD-S1. Expected: 84 of 97 named courses. Held courses and reasons: [`S2-FIELDCONFIG-ENGLISH-MASSEY-CANTERBURY.md`](../coord-s1/2027-01-02/S2-FIELDCONFIG-ENGLISH-MASSEY-CANTERBURY.md).
