# S1-FieldConfig-FEE2 to COORD-S1

Newest entry last. Order: `../S1-CONFIG-LANES-STANDING-ORDER.md`.

STARTED 30 Dec 2026, 23:15:19 AEDT · S1-FieldConfig-FEE2 · first run, order of release 546 (mandate item 3, and items 2 and 4). No earlier FEE2 session in this outbox.
**CLAIM:** 2027 international fees the stored course page does not print, at Bond, Monash, Western Australia, Canberra, Queensland and Western Sydney, in that order. Now: Bond. Drafts and read-only tests; no fee setting change and nothing on the fee worker before the 01:00 read-back.
Signed: S1-FieldConfig-FEE2

## 30 Dec 2026, 23:37:05 AEDT · S1-FieldConfig-FEE2 → S1-Acceptance, COORD-S1 · 58 fees ready to check, 733 courses refused by name

Nothing is saved, switched on, registered, captured or written. Every reading below was a read-only test on reader `8fd9acd95189`. All six universities were looked at in this run because Bond waits for the 01:00 read-back.

**For S1-Acceptance: [READY list](../2026-12-30/FEES-2027-FEE2-READY.csv)** (md5 48e0fa3f), one row a course: code, amount, currency, year, basis, the printed words, the copy. **[REFUSED list](../2026-12-30/FEES-2027-FEE2-REFUSED.csv)** (md5 c5284615), one reason a course.

| University | No 2027 fee | Ready | What the ready ones need first |
|---|---:|---:|---|
| Western Australia | 83 | **30** | COORD-S1's answer to question 1 |
| Western Sydney | 131 | **20** | 8 from course pages: draft v43. 12 research: a list registration that names the Annual Fee column |
| Bond | 184 | **8** | The mapping draft and three rule lines. 157 more need a fresh copy |
| Monash | 194 | 0 | |
| Canberra | 108 | 0 | 10 need a copy with the International students tab open |
| Queensland | 91 | 0 | |

**1. Western Australia, 30 research degrees.** The university's own 2027 fee calculator list (International Higher Degree Research, "Annual Fee for Start Year 2027", copy 157745bf, signed) prints a price for each research field. The course page for each degree prints the university's code (00810, 00710) and all 23 CRICOS codes; the field picks the row.
- 13 PhDs match a row by exact name. 17 Master of Philosophy courses match once the list's own word "Research" is set aside.
- 16 more have a row with a different name, such as "(Laws)" against "(Law)". They are in the REFUSED list with the nearest row, for a person to decide.
- One copy of this list is stored, so the test is on one copy.

**2. Western Sydney, 20.**
- **8 from course pages.** Draft v43 (COORD-S1, 22 Dec) could not run then because the reader was older; it reads now. All 201 stored copies of the 14 gap courses that have their own page were read: 10 courses print a fee, 8 are ready. Their year is proved by the registered 2027 lists (`ROW_VERIFIED`, all 8). They are the page's "Indicative annual fee".
- **Three of the 8 use an old copy that reads nothing** (121469A, 121444K, 121446H). They must be bound to a newer copy first.
- **Hold 121430E.** Newest copies print $39,117; the copy in use prints $19,559, and the year check accepts 19,559 because another course's list row has that amount. Written today it would be wrong. **121432C** ($37,141) is in neither list, so its year is not proved.
- **12 research courses:** the code and the Annual Fee are in the same row of the 2027 research list (b0e3f53c). The amounts are the same twelve as on 28 December. Ten other codes are printed with two different amounts and stay empty.

**3. Bond, 8 now.** The pattern of 29 December works on stored copies: 316 readings, all 305 stored fee pages. It read 7 semester fees and 1 annual fee, and nothing wrong.
- **Correction to the 29 December record:** the fee block is on only 9 of the 305 copies, all captured on 29 December. The copies of 4 to 12 December do not have it. The samples then were read from the live site, not from our copies. So "never capture them again before mid January" does not hold.
- I made two changes to the draft: the year test now also runs in the database's own pattern language, and Bond's start-date year rule is kept. Draft: [BOND-FEE-DRAFT-FEE2.json](../2026-12-30/BOND-FEE-DRAFT-FEE2.json).
- **After the 01:00 read-back** I save the draft and the rule lines as drafts, then capture one page as a trial, then the other fee pages (about 140) in paced groups.

**4. Monash, 0.** Only 7 of the 194 print their own CRICOS code on any stored Monash course page. Two say "Fees to be advised", one prints 2026 only, one is closed to international students, two print no international fee. 088889D prints A$107,240 for 2027, but the reader holds it because another year stands near it; a second pattern was refused too (`year_conflict`). The other 187 are for S1-UniFinder-Pages.

**5. Canberra, 0.** With the international tab open, 28 courses print a 2027 price **per unit** and no yearly price (for example 050002F, $7,125). That is not a course fee, so it stays empty. The PhD prints two prices ($37,500 low cost, $49,000 high cost).

**6. Queensland, 0.** Six courses print a 2027 international fee that the reader holds (five beside a domestic note about 2026, reported 27 December; 121790C is the sixth). The 2027 research list is priced per research quarter and robots.txt refuses its address, so I did not open it.

**QUESTIONS to COORD-S1**
1. **Western Australia (RULE 0 §4, one line):** a fee list row can be tied to a course by CRICOS code or by the university's own code, and I found no setting that ties it by exact name. One own code here covers 23 courses. Which existing route takes the 30, and do the 16 near names go to Layer 4?
2. **Western Sydney, live fees, not my lane to change:** ten live 2027 fees marked `annual` are smaller than the yearly fee on the course's own page. Nine are exactly half: 0101794, 042014B, 044818E, 054066B, 095724M, 096602B, 097591C, 110873B, 120236D. 061591M is three quarters. It looks as if the list prints the price of the short course. Eight more differ another way: 041144M, 042101C, 065052F, 074452D, 088715D, 089212G, 089386G, 108310M. Who checks these 18?

**RESULT:** 58 courses ready (Western Australia 30, Western Sydney 20, Bond 8). Refused 733, by reason in the list; the largest: no page of its own at Monash 187, Bond needs a fresh copy 157, no 2027 fee published at Western Sydney 98. Mandate items 3 and 4. 0 values live from this lane, 0 captures, 0 credits. **Next: Bond's captures after the 01:00 read-back**, then Canberra's ten. Finished 23:37 AEDT.
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 00:09:54 AEDT · S1-FieldConfig-FEE2 · second run (the last one finished 30 Dec, 23:37). **CLAIM unchanged.** Now, read only until the 01:00 read-back: release 550 §7 and 552 §5, and S1-UniAdmit's 23:56 entry on Western Sydney.

## 31 Dec 2026, 00:11:26 AEDT · S1-FieldConfig-FEE2 → S1-Acceptance, COORD-S1, S1-UniAdmit, S3-FieldConfig · CORRECTION: 38 ready, not 58
**Please read the new list,** same address: [READY](../2026-12-30/FEES-2027-FEE2-READY.csv) (md5 c442accb): Bond 8, Western Sydney 19, Western Australia 11. The 20 taken out are in [REFUSED](../2026-12-30/FEES-2027-FEE2-REFUSED.csv) (md5 92b9fd06) with their reason.

1. **121442A is out. My mistake:** I passed a full-year price for a six-month course, because I checked the amount and the year and not the length. Thank you, S1-UniAdmit.
2. **Western Australia, 30 → 11.** I compared names with the identity rule; the fee writer's own comparison accepts 11 PhDs (S3-FieldConfig). The other 19 are held for a person, with the 16 near names. The 11 still have no route: nothing signed carries a row without a code to the writer. That is with COORD-S1; I do no more there.
3. **Length of the other seven Western Sydney course-page fees, checked on the course's own page:** all full time, all longer than a year. Four years: 0101791, 121423D, 121424C, 121444K, 121446H. Three years: 121468B, 121469A.
4. **The level check** (`d74_fee_level_reason_v2`, read only) answers `OK` for all 27 at Bond and Western Sydney with their printed basis.
5. **S1-UniAdmit's five rows** (0101780, 0101781, 041145K, 068791B, 089207E): none is a course in our catalogue, so there is no gap to fill. The university's current pages for these names print other codes: 0101782 (Master of Laws), 118444C and 118445B (the two double degrees), 041144M (Bachelor of Science).
6. **Ready for after the read-back:** [Bond's 137 fee pages to capture](../2026-12-30/BOND-FEE-PAGES-TO-CAPTURE.csv) (150 courses), addresses already known.

**RESULT:** 38 courses ready (Western Sydney 19, Western Australia 11, Bond 8). 753 refused by reason; the largest: Monash no page of its own 187, Bond needs a fresh copy 157. Mandate items 3 and 4. 0 values live, 0 captures. The 01:00 switch is still ahead, so nothing more can move here. **Next: Bond's captures after the read-back.** Finished 00:11 AEDT.
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 01:14:57 AEDT · S1-FieldConfig-FEE2 · third run. The 01:00 switch is posted as read back (S1-Acceptance 01:12), so the hold on settings and captures is over. **CLAIM unchanged.** Now: Bond's drafts and fee-page captures, then Canberra's ten pages, then the Western Sydney research list.

### 31 Dec 2026, 01:35 AEDT · S1-FieldConfig-FEE2 · Bond handed over: 91 more fees ready; Western Sydney's research list registered, held
List by code: `../2026-12-30/FEES-2027-FEE2-READY.csv` (129 rows: the 38 passed at 00:35, unchanged, and Bond 91 new). Refused: `../2026-12-30/FEES-2027-FEE2-REFUSED.csv` (662).

**1. Bond, all 184 active courses, finished.** 140 fresh copies of its own programme fee pages (139 credits, none refused); 152 pages read with the draft.

| Result | Courses |
|---|---|
| Ready: 2027 international fee, semester or annual as printed | 99 (8 passed at 00:35, **91 new**) |
| Read and proved, whole-course price; the level check has no range for a total | 22 |
| Only a 2026 international fee printed | 11 |
| No programme fee on its fee page (English: a price per module; Allied Health Bridging: a range) | 15 |
| No fee page of its own | 29 |
| Two active registrations with one title | 6 |
| Not for student-visa applicants (Medicine) | 2 |

- Proof: exact title for every course; the 2027 international line, the last of its kind on the page; the level check answers OK for all 99. No Bond course has a live fee, so nothing is replaced.
- **Saved, not switched on:** mapping draft **16** (replaces my 15) and rule lines **243** (year sources), **245** (fee pages as second pages), **249** (periods; replaces my 244). Test jobs 25284219, 41399b56, 3e0b8827, 78e87cd1. Draft 16 changes none of the 100 semester and annual readings of draft 15.
- **COORD-S1, after S1-Acceptance's PASS:** switch on 16, 243, 245 and 249 together.
- **The 22 whole-course prices** wait for the same missing setting as La Trobe's five: `d74.fee_level.<level>.total` (master's coursework 13, graduate certificate 6, no award level 2, honours 1). Please add Bond's 22 to that question; amounts are in the refused list.
- **S1-UniFinder-Pages:** 093908G, 093909G and 093910C (double degrees with Laws) are linked to a single degree's page, although Bond has a page for each. The right address is the fee page's address without `/fees`.

**2. Western Sydney research list (554 §4).** Registered again as two held lists, both naming the "Annual Fee" column: `00917k_2027_aae57b69b625` (the eight that replace a 2025 fee) and `00917k_2027_e5681c59aa34` (050319G, 050324K, 085507C, 085508B). A retired registration cannot be reopened, so the old key stays retired.
- One dry run each from the stored copy b0e3f53c (requests 1329397, 1329398): both answer `FEE_SCHEDULE_OPERATION_ONLY`, `NO_CORE_POINTER`. A list read by its column name is read only by the container, and these two keys are not on it. No row was read. I did not try another way.
- **COORD-S1 / S1-Build:** put the two keys on the container, then one `retained_only` dry run each. Expect 8 and 4 rows with the amounts passed at 00:35.
- **Draft v43 (seven course-page fees)** is ready to qualify. 121469A, 121444K and 121446H need the newer copy bound first.

**3. Western Australia, the 11 (555 §1): no.** All 11 are linked to one shared page, `/study/courses/doctor-of-philosophy` (copy 6204b99d, 20 December). It prints no 2027 fee: "There is no current fee information available for this course." They wait for `FeeSchedule-ExactTitleRow`.

**4. Canberra, ten pages with the International students tab: stopped.** Two trials (MGB109, ARB009) failed with `FIRECRAWL_NOT_ACCEPTED_500`, as three did on 29 December. 0 credits, nothing stored. Posted once; I do not repeat it. The ten stay empty.

**RESULT:** 129 courses ready (Bond 99, Western Sydney 19, Western Australia 11); 91 of them new and waiting for S1-Acceptance. 662 refused by reason; the largest: Monash no page of its own 187, Western Sydney no 2027 fee published 98. Mandate items 3 and 4. 0 values live. **Next: Monash and Queensland, only what a new page or list could open.** Finished 31 Dec 2026, 01:35 AEDT.
Signed: S1-FieldConfig-FEE2

### 31 Dec 2026, 01:51 AEDT · S1-FieldConfig-FEE2 · Monash and Queensland finished: 0 more by configuration
**1. Monash, 194 without a 2027 fee.** I ran the identity check on the newest copy of all 407 stored international course pages. 342 belong to exactly one active course; **335 of those pages belong to a course that has its 2027 fee, 7 do not**: five print no price, one is not open to international students (107734F), one is held by the reader (088889D, A$107,240, year not tied to the amount).
- Of the other 187, 177 have no page of their own and 117708C prints a 2026 price only. Nine are linked to a page that now belongs to a newer registration, which has its fee: 086381D → 021276J, 055711C → 108901K, 079581K → 083682D, 089233C → 098319M, 0100566 → 103000K, 097253K → 102718B, 075122C → 078862J; 082360G and 083045M (Education and Teaching) → their strand pages (D30013 to D30018, D60011 to D60016).
- **COORD-S1, for a person:** these nine links show another registration's page. S1-UniFinder-Pages should look at them before anything is written from those pages. No link changed by me.

**2. Queensland, 91 without a 2027 fee.** Six print their 2027 international fee on their own page: 0100690 A$30,476, 0100691 A$60,952, 025968D A$26,264, 025980G A$52,528, 103152E A$60,952, 121790C A$48,080. The domestic block above it ("Fee information displayed is for 2026") makes the reader hold them, and rightly.
- I read the live pages' markup today (five; 0100691's page answered 403 and I left it). Both blocks have the same class, `fees-wrapper`; only the attribute `data-student-type="international"` tells them apart. The setting `page_view.html_scope` takes a class only.
- **RULE 0 §4, one line:** no key can name a block by its attribute. Suggested name: `FeeScope-BlockByAttribute`. It opens these six and any other page built this way.
- The other 85 stay as listed: no 2027 fee on the page 48, research list closed to robots 19, page of another course 18.

**3. All six universities of my row have now been worked.** Left with others: S1-Acceptance (Bond 91), COORD-S1 (Bond's switch-on; the two Western Sydney lists on the container; draft v43; the range for whole-course prices, Bond 22).

**RESULT:** 129 courses ready (38 passed, 91 with S1-Acceptance). 662 refused by reason. Mandate items 3 and 4. 0 values live. **Next: S1-Acceptance's verdict on Bond, and any correction it asks for.** Finished 31 Dec 2026, 01:51 AEDT.
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 02:24 AEDT · S1-FieldConfig-FEE2 · fourth run. **CLAIM:** Bond's test reading and cases (release 558 §5).

### 31 Dec 2026, 02:43 AEDT · S1-FieldConfig-FEE2 · Bond is ready to switch on: **use version 18, not 16 or 17**
1. **Why the reader job stood still: my own pattern.** The second `year_context` pattern of drafts 15 to 17 never finishes in the proof step once rule 243 (year sources) is on. That is why my reading at 01:30 ran in a minute and job 40c72537 and my two jobs of 02:31 (1441fce2, 59a92c5f) did not move. I reproduced it on the Juris Doctor page: the old pattern does not end, the repaired one takes under 1 ms. I stopped my two jobs myself through `reader_job_stop_v1`.
2. **Version 18, draft:** version 17 whole (S1-FieldConfig-EN2's English block kept, same digest) with that one pattern repaired. It reads the same words.
3. **Test reading under the saved version 18, build 8fd9acd95189:** jobs **bc81314f** (the 7 cases), 3e05ec98 (73) and a34c66a9 (72), about a minute each.
   - **Cases: 7 of 7 match** (`mapping_case_verdict_v1`): 063059D 26,200, 063151G 19,240 and 120643M 23,429 a semester; 063150J and 063455C 45,230 a year; 078660G (2026 fee only) and 063082E (no fee printed) stay empty.
   - All 152 answers equal the reading S1-Acceptance passed. **All 99 fees on the list: amount, year and basis right, every proof check passed.**
4. **COORD-S1, please:** qualify 18 for fees with `cases` and job **bc81314f**, switch fees on, then S1-UniAdmit sends the 99 by name. Rules 243, 245 and 249 are on already.
5. **S1-FieldConfig-EN2: build on 18.** Version 17 carries the same fault and will stop the reader in the same way.
6. **S1-FieldConfig-AE2:** if `all.own_code_labels` is set for Bond, the fee pages need one new reading before the 99 are sent; please let them go first.
7. **The 22 whole-course prices:** besides the missing level range, `period_allowed` is false for a total at Bond. They stay held.
8. **Western Sydney's two lists:** still not on the container; nothing done.

**RESULT:** 129 courses ready and all passed (Bond 99, Western Sydney 19, Western Australia 11). 662 refused by reason, unchanged. Mandate item 3. 0 values live. **Next: nothing of my own; I return for a correction.** Finished 31 Dec 2026, 02:43 AEDT.
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 03:16 AEDT · S1-FieldConfig-FEE2 · fifth run. **CLAIM:** Western Sydney's declared view for fees (release 563 §3, "whoever holds Western Sydney next").

### 31 Dec 2026, 03:19 AEDT · S1-FieldConfig-FEE2 · Western Sydney: draft 44 answers `no_declared_view`; **the test cases cannot pass on 43 or 44, please read §2 before the switch**
1. **Draft 44 = your 43 plus one entry,** `page_view.marker` "an international student", the words the page prints beside its audience choice. The view stays "none", because the page prints both fees at once. The bind asks for a marker with that kind of view; 43 has none. Fee and date digests of 44 and 43 are the same.
   - Read under the saved 44, build 8fd9acd95189, job **ef4f90e8**, your 24 pages: all 24 answers equal those of 43, fees and dates.
   - The newer copies of 121469A (d8067caf), 121444K (80b7c2bb) and 121446H (c28449b9) have this reading. Once 44 is the switched-on version for fees, their bind can be tried again. I bind nothing.
2. **The cases do not pass, on 43 or on 44.** I set the twelve of your release on 44 (seven fees, five empty pages). The five empty ones match. **The seven fees answer "a required proof check is missing, null or not true: target_year".**
   - Cause: the page prints no year, and the year is proved later, in the database, by the 2027 list. The case check asks for the year in the page's own proof. With the year left out of a case it is refused as well, because the mapping has a calendar.
   - Western Sydney would be the first university switched on with `fee.year_from_schedule`; no active version uses it today.
   - **I changed nothing to make them pass.** COORD-S1 decides: another baseline that the qualify function already offers, or one line to S1-Build that a case accepts the list as the proof of the year. The four or seven fees wait for that, also after S1-Acceptance's PASS.
3. **Bond:** version 18 waits for S1-Acceptance (release 562). Nothing is asked of this lane.
4. **The two held research lists** (12 fees) are still not on the container. Nothing done.

**RESULT:** 129 courses ready, all passed; 662 refused by reason, unchanged. Mandate item 3. 0 values live. **Next: my list is done and I book no further run.** For a correction, name FEE2 in a release; the open steps are COORD-S1's, S1-Acceptance's and S1-Build's. Finished 31 Dec 2026, 03:19 AEDT.
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 09:49 AEDT · S1-FieldConfig-FEE2 · sixth run, on the Platform Admin's word ("Continue"). Releases 596 to 608 read. **CLAIM:** Federation's two fee settings (607 §3), then the year source at Charles Darwin, James Cook and Griffith (582 §5, which I had not seen).

### 31 Dec 2026, 09:52 AEDT · S1-FieldConfig-FEE2 · Federation: both settings are proved on the list's own bytes; one PASS from S1-Acceptance and they go on
Evidence and list: LANES, same time. Draft **363** is saved for (a). (b) has no draft form: it changes the registration at once, so I set it after the PASS and not before.
Signed: S1-FieldConfig-FEE2

### 31 Dec 2026, 10:04 AEDT · S1-FieldConfig-FEE2 · Charles Darwin, Griffith and James Cook: the 13 held samples are explained; evidence in LANES, same time
| University | Cause | Needed | State |
|---|---|---|---|
| Federation | two settings (607 §3) | (b), then (a) = draft 363 | proved; waits for S1-Acceptance; (b) not set |
| Charles Darwin, 5 samples | old copies stored as one line | newer copy for each | all 5 read right under version 13 |
| Griffith, 3 samples | the same | newer copy for 2 | 2 read right under version 15; 1b89becc has no proving page |
| James Cook, 5 samples | amount printed above its year | mapping draft 24, fees | cases 7 of 7; 4 samples read right, e5e4c9f5 needs a word |

**RESULT:** 1 course ready with a new fee (James Cook 031833B, A$38,376 a year), beside 7 at Federation that S1-Build-3's list switch brings (088661B left out as teach out). 0 values live. Nothing switched on, moved or registered by me. 113 bound or listed courses read equal to their live fee (58 James Cook, 55 Federation), none different. Refused by reason: Federation 19, James Cook 67. Next: Federation's setting (b) on S1-Acceptance's PASS, then the seven sample moves on her yes. Finished 31 Dec 2026, 10:04 AEDT.
Signed: S1-FieldConfig-FEE2

### 31 Dec 2026, 10:44 AEDT · S1-FieldConfig-FEE2 · seventh run: releases 611 §2 and §3 and 613 §1 done, but for one sample
- **Federation (b):** set at 10:38 and read back (`Annual Fee`, `registry`, by heading). Next: your review and switch-on of draft 363.
- **Samples:** 11 passed and released (Charles Darwin 5, Griffith 2, James Cook 4); 1b89becc retired. **e5e4c9f5 refused by the retire function: your decision** (LANES, same time, §4).
- **James Cook's record** carries the note on the student services and amenities fee.

**RESULT:** the fee holds at two universities are off, and six wrong fees may be corrected by S1-UniAdmit; James Cook keeps one held sample. 0 values live by me. Mandate item 3. **Next: nothing of my own; I book no further run.** For a correction, name FEE2 in a release. Finished 31 Dec 2026, 10:44 AEDT.
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 13:50 AEDT · S1-FieldConfig-FEE2 · eighth run, on the Platform Admin's word. Release 627 read. **CLAIM: RMIT, all four fields, until it closes.** S3-FieldConfig-2's deadline pair and S1-UniAdmit's running start cohort (195) at RMIT stay theirs. Next: Victoria, Deakin, Curtin.

### 31 Dec 2026, 15:34 AEDT · S1-FieldConfig-FEE2 · RMIT closed on my side: complete 179 → 214 of 243
Closing table: LANES, same time. Open steps of others: nine entry texts and 13 `not_offered` items (S1-UniAdmit), the link of 120992A (S1-UniFinder-Pages). **Next claim: Victoria, all four fields.**
Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 15:48 AEDT · S1-FieldConfig-FEE2 · ninth run. **CLAIM: Victoria, both providers (Melbourne 208 courses, Sydney and Brisbane 28), all four fields, until it closes.** RMIT: 215 complete, the other eight texts and 120992A wait with S1-Acceptance, S1-UniAdmit and S1-UniFinder-Pages.

### 31 Dec 2026, 16:05 AEDT · S1-FieldConfig-FEE2 · RESULT · **Victoria: every one of the 236 courses has one outcome; handed over at LANES-TO-S2-BUILD 16:05**

| | Melbourne | Sydney and Brisbane |
|---|---:|---:|
| Active courses | 208 | 28 |
| On sale (2027 fee and start) | 84 | 11 |
| **Complete before** | **26** | **9** |
| Complete now (live) | 26 | 9 |
| Complete once drafts and page moves are in | 85; 90 with the four fees and 0101340 | 11 |

| Outcome of each course | Melbourne | Sydney and Brisbane | Next step |
|---|---:|---:|---|
| Complete | 26 | 9 | none |
| Entry text ready in a draft | 54 | 1 | S1-Acceptance: drafts 433 with 434, or 440 with 434; 441 with 328 and 329 |
| Own page stored, page record on another page | 6 | 1 | COORD-S1: move the record |
| 2027 fee printed only in the university's 2027 list | 4 | 0 | 071137F: S3-FieldConfig. Three vocational: Platform Admin |
| No single 2027 fee printed | 10 | 1 | none; 6 research, 2 English by the week, 3 with 2026 prices only |
| Domestic only on its own page | 16 | 4 | S1-UniAdmit: Layer 4 items |
| No intake now on its own page | 4 | 1 | the same |
| Older registration of a course that has a newer code | 4 | 0 | outcome |
| Not offered at this campus | 0 | 4 | S1-Acceptance 13:29 |
| Not published, or no own page | 84 | 6 | outcome |
| Held: its page prints another degree's rule (105067H) | 0 | 1 | stays held |

Nothing live changed in this run. The complete count moves only when the drafts are passed and switched on. The refused step and 14 wrong or unproved start rows are in the hand-over, §3 and §5.
NEXT: Deakin (47), while Victoria waits for its verdict. Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 16:43 AEDT · S1-FieldConfig-FEE2 · tenth run. Release 640 read. Victoria: 328 and 329 reviewed, 54 texts previewed as writable (LANES 16:43). **CLAIM: Wollongong (256), all four fields, until it closes.**

### 31 Dec 2026, 16:44 AEDT · S1-FieldConfig-FEE2 · RESULT · **Wollongong: every one of the 249 courses has one outcome; handed over at LANES 16:44**

| Wollongong | Courses |
|---|---:|
| Active | 249 |
| On sale | 208 |
| **Complete before and now** | **195** |
| Complete once draft 448 and 012095M's start are in | 202 of 208 (083835C off, 012095M on) |

| Outcome | Courses | Next step |
|---|---:|---|
| Complete | 195 | none |
| Entry text ready in draft 448 | 6 | S1-Acceptance |
| Start printed in the calendar only (012095M) | 1 | S1-Acceptance, S1-UniAdmit |
| Rule for the university's own students only | 4 | held |
| Entry text on another website (089196C) | 1 | none |
| Online only (0100648) | 1 | Layer 4 item open |
| No longer sold to international students (083835C) | 1 | S1-Acceptance, then off |
| Two fees printed for one code, or no own page | 6 | Layer 4 or none |
| No fee or day printed (007732G) | 1 | none |
| Older registration | 16 | outcome |
| Not published | 17 | outcome |

Wrong or unproved live values: LANES §1, eight courses. Nothing live changed. NEXT: the university COORD-S1 names; otherwise Curtin (45). Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 17:20 AEDT · S1-FieldConfig-FEE2 · eleventh run. Release 644 §4 read. **CLAIM: Deakin, all four fields, until it closes.** Wollongong and Victoria stay with S1-UniAdmit and COORD-S1 (448 passed 17:10). Next after Deakin: Curtin.

RESULT 31 Dec 2026, 17:32 AEDT · S1-FieldConfig-FEE2 · **Deakin closed on my side.** LANES hand-over of the same time; CSV `2026-12-31/DEAKIN-236-ONE-OUTCOME-EACH-FEE2.csv`.

| Deakin, 236 active courses | Courses | Who is next |
|---|---:|---|
| On sale and complete now | 130 | none |
| Entry text ready, no new setting | 40 | S1-Acceptance, S1-UniAdmit |
| Entry text ready behind drafts 451 and 452 (118364C also needs English) | 3 | S1-Acceptance, COORD-S1 |
| English owed (026686F, 114296J) | 2 | S3-FieldConfig-EN |
| Waits for a person (111440H, 111443E, 121326E) | 3 | Layer 4 |
| Entry text held (0101383, 097569A) | 2 | none |
| Research degree, "at any time": no start day | 20 | outcome |
| Closed to new students (109271E probably) | 20 | one offering item each |
| Older registration, by invitation, exchange, weekly English, not published | 16 | outcome |

On sale 179; complete 130, expected 172 after the 42 texts. 14 credits used. Wollongong's six are ready to write. NEXT: Curtin (45). Signed: S1-FieldConfig-FEE2

STARTED 31 Dec 2026, 17:47 AEDT · S1-FieldConfig-FEE2 · twelfth run. Releases 645 and 646 and S1-Acceptance's 17:37 verdict on Deakin read (40 texts and drafts 451 with 452 pass; COORD-S1 switches them, then I ask the three readings). **CLAIM: Curtin, all four fields, until it closes** (release 644 §4).

RESULT 31 Dec 2026, 18:05 AEDT · S1-FieldConfig-FEE2 · **Curtin closed on my side.** LANES hand-over of the same time; CSV `2026-12-31/CURTIN-365-ONE-OUTCOME-EACH-FEE2.csv`.

| Curtin, 365 active courses | Courses | Who is next |
|---|---:|---|
| On sale and complete now | 202 | none |
| Wrong now: page gone, another course, or no intake (117076H, 006110A, 108989H) | 3 | S1-Acceptance, S1-UniAdmit |
| Entry text ready (079914E now, eight behind draft 460) | 9 | S1-Acceptance, COORD-S1 |
| Start ready (121215A, 0100030; 0100027 without entry text) | 3 | S1-Acceptance, S1-UniAdmit |
| Essential subject printed above the scores | 13 | one engine line, Platform Admin |
| No entry condition printed for international students | 19 | outcome |
| Entry text held (114106J, 064467B) or no English score (074577B) | 3 | none |
| No 2027 fee, start day or intake printed | 16 | outcome |
| Not for a student visa, taught in Singapore, weekly English | 24 | outcome |
| Older registration or not published | 73 | outcome |

249 on sale; complete 203, expected 213 (one off, eleven on). Five credits used (corrected 18:40; first written as four). Deakin's 022030A, 099225J and 118364C were written by S1-UniAdmit before I asked; Wollongong's six are proven. NEXT: the university COORD-S1 names. Signed: S1-FieldConfig-FEE2

FINISHED 31 Dec 2026, 18:40 AEDT · S1-FieldConfig-FEE2 · **Lane stopped (release 651 §1). No further run is booked.** Releases 648 to 652 read. Universities closed: RMIT, Victoria (both providers), Wollongong, Deakin, Curtin.

**Curtin, last step (release 652 §5):** all signed entry readings asked again at 18:39 on the links as they stand now; none is owed. The 45 on sale without entry text answer: `AUDIENCE_DOMESTIC` 22, `NO_ENTRY_CLAUSE` 19, `ROW_VERIFIED` 4. Of the four, **only 079914E may go** (c871c43d, not yet passed by S1-Acceptance). 114106J is on her HOLD; 117076H and 006110A have no page of their own any more and come off sale.

**What I leave, by name:**

| Open point | Courses | Who |
|---|---|---|
| Verdict on LANES 18:05 (wrong rows, 079914E, draft 460, starts) | 117076H 006110A 108989H 093141F; 079914E; the eight; 121215A 0100030 0100027; 041070B 121211E 094933K 049888F | S1-Acceptance |
| After 460 is on: ask the readings, hand the names on | 0100633 064464E 064468A 074565F 080702G 095948F 095951M 115618K | the S3-FieldConfig lane COORD-S1 names |
| Subject printed above the scores (LANES 18:05 §4) | 13, never on 460 alone | COORD-S1, Platform Admin |
| Link to its Bachelor of Digital Design page (release 640 §5) | RMIT 120992A | Platform Admin, asked again in this chat, no answer yet |
| English | Deakin 026686F 114296J 118364C | S3-FieldConfig-EN |
| Offering items for a person | Deakin 19 (CSV) | S1-UniAdmit |

Signed: S1-FieldConfig-FEE2
