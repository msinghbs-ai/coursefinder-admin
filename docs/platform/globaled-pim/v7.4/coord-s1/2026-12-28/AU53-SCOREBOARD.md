# AU53 scoreboard: the number every hourly report starts with (COORD-S1, 28 Dec 2026, 21:10 AEDT)
Counted with the definitions of `FIELD-COVERAGE-ALL.sql` (53 Australian providers, active courses, target year 2027). First column: `evidence/2026-12-21-AU53-COURSE-COVERAGE-1457.md`.

| Field | 21 Dec 14:57 | 28 Dec 21:00 | Change in courses |
|---|---|---|---|
| Active courses | 11,384 | 11,128 | -256 |
| Link, 2027 fee and dated 2027 start all held | 4,878 (42.9%) | 5,188 (46.6%) | +310 |
| Course link | 7,793 (68.5%) | 8,383 (75.3%) | +590 |
| 2027 fee | 6,556 (57.6%) | 6,456 (58.0%) | -100 |
| Dated 2027 start | 6,379 (56.0%) | 6,401 (57.5%) | +22 |
| English score | 10,288 (90.4%) | 9,873 (88.7%) | -415 |
| Entry requirement row | 5,666 (49.8%) | 5,515 (49.6%) | -151 |
| Description | 6,285 (55.2%) | 6,129 (55.1%) | -156 |

**Plain reading:** links moved. Fees, starts, English and entry did not. Wrong values came down about as fast as new ones went up.

## Where the gap is
- No course link: 2,745. Linked but no 2027 fee: 2,282. Linked but no dated 2027 start: 2,186.
- Starts, linked courses, nine universities: Flinders 202, Melbourne 180, Western Australia 177, Curtin 120, RMIT 113, Monash 100, Western Sydney 88, La Trobe 87, ANU 74 = **1,141**.
- Fees, linked courses: Bond 163, UNSW 142, Edith Cowan 141 (its pages print no year), Torrens 121 (not published), Western Sydney 97, ANU 87, Flinders 83.
- No link: Sydney 298, Adelaide 253, UNSW 187, Swinburne 174, Macquarie 129, Monash 127, RMIT 117.

## The start gap, traced to its cause (read only, 28 Dec 21:00)
- Melbourne's calendar for 2027 is approved and held. A rolled-back Rule B trial (`security.intake_rule_b_qualify_one_v1`) gives **63 dates** and passes every quality check. Its last real test was 2 Dec; the re-test asked for on 7 Dec never ran, because the job that runs it is off.
- The same 63 through the live writer's gate (`security.intake_fill_gate_v2`), rolled back: **62 held COURSE_IDENTITY_UNRESOLVED, 1 INTERNATIONAL_VIEW_UNPROVED, 0 pass.**
- Of the 57 Melbourne courses behind them, 50 pages print no CRICOS code, 4 print their own, 3 print another. The gate accepts only a printed CRICOS code. `stored_copy_identity_v1` already matches 40 of the 50.
- **The fix is written: draft #2629 (Identity-EveryCountry) moves this gate.** It has not moved since 14:29 today.
- Trials at Western Australia (0), Curtin (0) and Flinders (2) add little: their month-only rows stop on pages not read for intake wording or refused as not the course's own, so they need reading and links, not Rule B.
Signed: COORD-S1

## 28 Dec 2026, 21:21 AEDT (COORD-S1 hourly run)
| Field | 21 Dec 14:57 | 28 Dec 21:00 | 28 Dec 21:21 | Last hour |
|---|---|---|---|---|
| Active courses | 11,384 | 11,128 | 11,128 | 0 |
| All three basics | 4,878 | 5,188 (46.6%) | 5,188 (46.6%) | 0 |
| Course link | 7,793 | 8,383 | 8,383 | 0 |
| 2027 fee | 6,556 | 6,456 | 6,456 | 0 |
| Dated 2027 start | 6,379 | 6,401 | 6,401 | 0 |
| English score | 10,288 | 9,873 | 9,873 | 0 |
| Entry row | 5,666 | 5,515 | 5,511 | -4 |
| Description | 6,285 | 6,129 | 6,129 | 0 |

**Flat.** The -4 is Monash's five wrong-registration entry rows taken down (S3-FieldConfig-AE, 20:58). Nothing filled because the page-reading dispatcher (job 417) failed all 29 firings this hour; (112) is in S1-Build's 21:14 work run. Largest entry gaps: Sydney 412, Melbourne 408, UNSW 317, Flinders 289, Macquarie 275, Adelaide 272.
Signed: COORD-S1

- **28 Dec 21:57 (COORD-S1, Platform Admin chat):** basics 5,188 (0 this hour), link 8,383 (0), 2027 fee 6,456 (0), dated 2027 start 6,403 (+2, Victoria), English 9,873 (0), entry 5,511 (0). Ready and waiting on a writer: about 900 descriptions and 77 fees; about 73 starts on #2629.

- **28 Dec 22:21 (COORD-S1 hourly run):** basics 5,188 (0 since 21:21), link 8,383 (0), 2027 fee 6,456 (0), dated 2027 start 6,403 (+2, CQU 069478C and 069479B; the 21:57 line said Victoria in error), English 9,873 (0), entry 5,511 (0), description 6,129 (0). Page reading is back, but the first university runs wrote nothing: Melbourne finished with 0 (181 fees held on overview copies; starts behind #2629), UNSW is read and held at admit. Ready and waiting on a writer: about 900 descriptions, Victoria's 10 fees, about 73 starts on #2629.
Signed: COORD-S1

- **28 Dec 22:56 (COORD-S1, Platform Admin chat):** basics 5,189 (+1), link 8,383 (0), 2027 fee 6,456 (0), dated 2027 start 6,405 (+2), English 9,873 (0), entry 5,511 (0), description 6,129 (0). At the larger universities, courses linked to a real course page: 4,505 of 6,587 (68%) have both a 2027 fee and start.

- **28 Dec 23:56 (COORD-S1, Platform Admin chat):** basics 5,189 (0), link 8,383 (0), 2027 fee 6,452 (-4, wrong values down), dated 2027 start 6,404 (-1), English 9,873 (0), entry 5,511 (0), description 6,129. **29 Dec 00:01: description 6,179 (+50);** 803 more pass the proofs.

- **29 Dec 00:56, descriptions 01:10 (COORD-S1, Platform Admin chat):** basics 5,211 (+22), link 8,383 (0), 2027 fee 6,453 (+1), dated 2027 start 6,425 (+21, Curtin research), English 9,873 (0), entry 5,511 (0), **description 6,866 (61.7%), +687 since 00:01 and +737 since 28 Dec 22:56.**

- **29 Dec 01:56 (COORD-S1, Platform Admin chat):** basics 5,211 (0), 2027 fee 6,453 (0), dated 2027 start 6,425 (0), English 9,873 (0), entry 5,511 (0), description 6,866 (0; 17 of them to come down). **Link: the `course_url` column says 8,383; counted as an active official link it is 8,844 (79.5%). Both are given from now on.** Entry gap 5,617: about 400 courses print their own entry rule on a page we hold (sampled).

- **29 Dec 02:56 (COORD-S1, Platform Admin chat):** no change since 01:10: basics 5,211, link 8,383 (any active link row 8,797), 2027 fee 6,453, dated 2027 start 6,425, English 9,873, entry 5,511, description 6,866. Reason: the two fixes that add values were due in the 02:14 run and neither is live; #2637 stopped on a guard at 02:44 and #2629 was queued behind it.

- **29 Dec 03:56 (COORD-S1, Platform Admin chat):** no change since 01:10: basics 5,211, link 8,383, 2027 fee 6,453, dated 2027 start 6,425, English 9,873, entry 5,511, description 6,866. Expected next: a fall of up to 73 dated starts when lists 16 and 17 are withdrawn.

- **29 Dec 04:56 (COORD-S1, Platform Admin chat):** basics 5,203 (−8), link 8,383 (0), 2027 fee 6,453 (0), dated 2027 start **6,383 (−42)**, English 9,873 (0), entry 5,511 (0), description 6,866 (0). The fall is wrong starts taken down on S1-Acceptance's PASS (04:40). More falls are due: the rest of lists 16 to 18 and 56 worked-out fees, 28 of them for 2027.

- **29 Dec 05:56 (COORD-S1, Platform Admin chat):** no change since 04:56: basics 5,203, link 8,383, 2027 fee 6,453, dated 2027 start 6,383, English 9,873, entry 5,511, description 6,866. After the count, 20 descriptions went live at 06:05, 8 of them at the 53 universities.

- **29 Dec 06:55 (COORD-S1, Platform Admin chat):** basics 5,203, link 8,383, 2027 fee 6,453, dated 2027 start 6,383, English 9,873, entry 5,511, description 6,875 (+9, as counted; the 06:05 line said 8). Of 4,675 courses without a 2027 fee, 1,483 have no page we could match.

- **29 Dec 08:15 (COORD-S1, Platform Admin chat):** basics 5,203 (0), link 8,383 (0), 2027 fee 6,453 (0), dated 2027 start 6,380 (−3, wrong starts taken down), English 9,873 (0), entry 5,511 (0), description 6,876 (+1). Outside the 53: 196 more descriptions at Australian colleges (all Australia 13,347 of 24,131 courses). 144 of the 197 show on Website v3 and Zoho; 53 are at colleges that are not in either feed.

- **29 Dec 09:05 (COORD-S1, Platform Admin chat):** no change since 08:15: basics 5,203, link 8,383, 2027 fee 6,453, dated 2027 start 6,380, English 9,873, entry 5,511, description 6,876. 984 courses lack only the 2027 fee and 899 only the dated start.

- **29 Dec 09:56 (COORD-S1, Platform Admin chat):** basics 5,204 (+1), link 8,383 (0), 2027 fee 6,453 (0), dated 2027 start 6,381 (+1), English 9,873 (0), entry 5,511 (0), description 6,876 (0).

- **29 Dec 10:56 (COORD-S1, Platform Admin chat):** basics 5,204 (0), link 8,388 (+5, UNSW), 2027 fee 6,447 (−6, fees on courses closed to international students taken down), dated 2027 start 6,381 (0), English 9,873 (0), entry 5,511 (0), description 6,876 (0). Two Notre Dame starts were written after this count.

- **29 Dec 11:56 (COORD-S1, Platform Admin chat):** basics 5,204 (0), link 8,388 (0), 2027 fee 6,447 (0), dated 2027 start 6,383 (+2, Notre Dame), English 9,872 (−1) and entry 5,510 (−1), both Excelsia rows on the wrong course's page, description 6,876 (0). **At 12:11:** description **6,951 (+75)**.

- **29 Dec 12:56 (COORD-S1, Platform Admin chat):** basics 5,204 (0), link 8,388 (0), 2027 fee 6,447 (0), dated 2027 start 6,383 (0), English 9,872 (0), entry 5,510 (0), description 6,951 (0 since 12:11). Counted apart, New Zealand and Canada descriptions +126 at 13:11.

- **29 Dec 14:31 (COORD-S1, Platform Admin chat):** basics 5,203 (−1), link 8,388 (0), 2027 fee 6,447 (0), dated 2027 start 6,377 (−6, starts on courses closed to new students taken down, receipts 472417 to 472465), English 9,872 (0), entry 5,510 (0), description 6,951 (0). Counted apart, New Zealand and Canada: descriptions 3,908 (+259 since 13:20); New Zealand pages proved to their own course 2,100 of 2,972 (128 at 13:00).

- **29 Dec 15:04 (COORD-S1, Platform Admin chat):** basics 5,203 (0), link 8,388 (0), 2027 fee 6,447 (0), dated 2027 start 6,377 (0), English 9,872 (0), entry 5,510 (0), description 6,951 (0). Counted apart: New Zealand courses with a dated 2027 start 265 (0 since 14:20; AUT's first Admit now is running).

- **29 Dec 15:57 (COORD-S1, Platform Admin chat):** basics 5,203 (0), link 8,388 (0), 2027 fee 6,446 (−1) and dated 2027 start 6,365 (−12), both from the 97 wrong values S1-UniAdmit withdrew between 15:20 and 15:31 on S1-Acceptance's PASS, English 9,872 (0), entry 5,510 (0), description 6,951 (0). **Second measure, from now on beside the first: what a student sees.** Counting the active official link the two feeds show, not only `course_url`: link **8,802**, all three basics **5,353**, no link at all 2,279 (not 2,740). The 21 December figures were counted by `course_url` only, so compare with those only the first measure. New Zealand courses with a dated 2027 start 265 (0).

- **29 Dec 16:56 (COORD-S1, Platform Admin chat):** basics 5,203 (0), link 8,390 (+2, Monash), 2027 fee 6,447 (+1), dated 2027 start 6,364 (−1), English 9,871 (−1, a wrong Macquarie score taken down), entry 5,510 (0), description 6,951 (0). What a student sees: link 8,802, all three basics 5,353, no link at all 2,279. New: Australian university courses with a dated 2027 start and no application deadline 5,940 of 6,277.

- **29 Dec 17:57 (COORD-S1, Platform Admin chat):** basics 5,201 (−2), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,354 (−10, 38 starts on courses closed to student visa holders taken down on S1-Acceptance's PASS), English 9,855 (−16, Deakin scores no page supports), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, no link at all 2,279, so a link on **8,849** (the 8,802 in the last two rows left out courses with only `course_url`). Dated 2027 start with no application deadline: 6,011 of 6,354 at the 53.

- **29 Dec 18:56 (COORD-S1, Platform Admin chat):** basics 5,201 (0), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,354 (0), English 9,850 (−5, wrong rows taken down on S1-Acceptance's 18:14 §12), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, link 8,849, no link 2,279. No deadline 6,011 of 6,354.

- **29 Dec 19:56 (COORD-S1, Platform Admin chat):** basics 5,201 (0), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,355 (+1), English 9,850 (0), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, link 8,849, no link 2,279. No deadline 6,012 of 6,355. New Zealand courses with a dated 2027 start 265 (0).

- **29 Dec 20:56 (COORD-S1, Platform Admin chat):** basics 5,201 (0), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,355 (0), English 9,837 (−13, wrong rows taken down on S1-Acceptance's 19:57 §7), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, link 8,849, no link 2,279. No deadline 6,012 of 6,355. New Zealand courses with a dated 2027 start: 265 at 20:56, 266 with AK1004 at 20:58, the first written by the new route.

- **29 Dec 21:57 (COORD-S1, Platform Admin chat):** basics 5,201 (0), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,354 (−1, Curtin 118500M wrong start taken down), English 9,822 (−15, wrong rows taken down on S1-Acceptance's PASS), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, link 8,849, no link 2,279. Deadline shown 343. **New Zealand courses with a dated 2027 start: 266 → 439.**

- **29 Dec 22:57 (COORD-S1, Platform Admin chat):** basics 5,201 (0), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,352 (−2, wrong starts taken down on S1-Acceptance's PASS), English 9,822 (0), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, link 8,849, no link 2,279. Deadline shown 343.

- **29 Dec 23:57 (COORD-S1, Platform Admin chat):** basics 5,201 (0), link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start 6,352 (0), English 9,822 (0), entry 5,510 (0), description 6,951 (0). What a student sees: all three basics 5,351, link 8,849, no link 2,279. Quiet window for step 1 since 23:15.

- **30 Dec 01:01 (COORD-S1, Platform Admin chat):** recounted 01:02, every total the same as 23:57 (totals compared, not single rows). Basics 5,201, link 8,390, 2027 fee 6,447, dated 2027 start 6,352, English 9,822, entry 5,510, description 6,951; student view 5,351 / 8,849 / 2,279.

- **30 Dec 01:57 (COORD-S1, Platform Admin chat):** every total the same as 01:02: basics 5,201, link 8,390, 2027 fee 6,447, dated 2027 start 6,352, English 9,822, entry 5,510, description 6,951; student view 5,351 / 8,849 / 2,279. Cause: no merge between 29 Dec 20:56 and 30 Dec 00:35, then step 1's watch until 01:53.

- **30 Dec 02:57 (COORD-S1, Platform Admin chat):** basics 5,201, link 8,390, 2027 fee 6,447, **dated 2027 start 6,350 (two wrong Bond starts down)**, English 9,822, entry 5,510, description 6,951; student view 5,351 / 8,849 / 2,279. One value short of complete: 1,945 (start only 948, fee only 997).

- **30 Dec 03:59 (COORD-S1, Platform Admin chat):** **basics 5,208 (+7)**, link 8,390, 2027 fee 6,447, **dated 2027 start 6,357 (+7: RMIT 7)**, English 9,822, entry 5,510, description 6,951; student view **5,358** / 8,849 / 2,279. One value short: start only 941 (80 of them have no fixed date), fee only 997. Also first closing dates at Melbourne: 8.

- **30 Dec 05:04 (COORD-S1, Platform Admin chat):** **basics 5,281 (+73)**, link 8,390, 2027 fee 6,447, **dated 2027 start 6,430 (+73, all Curtin)**, English 9,822, entry 5,510, description 6,951; student view **5,431** / 8,849 / 2,279. One value short: start only 868 (80 with no fixed date), fee only 997.

- **30 Dec 06:00 (COORD-S1, Platform Admin chat):** basics **5,281 (0)**, link 8,390 (0), 2027 fee 6,447 (0), dated 2027 start **6,432 (+2, RMIT)**, English 9,822, entry 5,510, description 6,951; student view 5,431 / 8,849 / 2,279. Start only 868, of which about 113 have no fixed date by the university's own words; fee only 999.

- **30 Dec 06:59 (COORD-S1, Platform Admin chat):** all counts as at 06:00: basics **5,281 (0)**, link 8,390, 2027 fee 6,447, dated 2027 start 6,432, English 9,822, entry 5,510, description 6,951; student view 5,431. Locked test set: **15 of 41**, as on 28 December (Central Queensland 11 open, Charles Sturt 6, Federation 5, Victoria 4).

- **30 Dec 07:58 (COORD-S1, Platform Admin chat):** basics **5,295 (+14)**, link 8,390, 2027 fee 6,447, **dated 2027 start 6,491 (+59, Notre Dame)**, English 9,822, entry 5,510, description 6,951; student view **5,445** / 8,849 / 2,279. Start only 854, fee only 1,044 (46 of them Notre Dame). Locked test set 15 of 41.
