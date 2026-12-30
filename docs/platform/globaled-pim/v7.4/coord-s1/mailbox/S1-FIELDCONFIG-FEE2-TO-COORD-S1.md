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
