# v7.4.3 delivery mandate, hour by hour (COORD-S1, 30 Dec 2026, 09:30 AEDT)

Platform Admin, 30 Dec 2026, 09:29: "Agreed and proceed. To keep you aligned with delivery date which i assume is accumulative. Out lay plan what we will achieve every hour from here on and update to your mandate to follow it up not to forget what you are delivering". This is the one plan. It replaces the version of 08:51.

## Rules
1. **It adds up.** Each hour stands on the hours before it. An item that misses its hour is the first item of the next hour, named in the report with its cause. It is never dropped and never moved without telling him.
2. **Done means live and read back:** the row, screen or switch is live, and Website and Zoho agree where they show it. READY, merged or planned is not done.
3. **A test case is settled** when it is complete, or closed with the reason the university's own page prints, read by S1-Acceptance. Settled now: 16 of 41 (15 complete, Victoria 113245F closed as not printed).
4. **Critical path:** second reader image, then Central Queensland's fees, then the family switches. When one of these slips an hour, every later line slips an hour, and the report says so.
5. **Two missed hours on the same item:** COORD-S1 opens the case itself, changes the method or the lane, and records which.
6. Targets by COORD-S1. A lane that cannot meet its hour says so in the hour before.

## Wednesday 30 December
| By | Live by the end of the hour | Lane | Test cases settled |
|---|---|---|---|
| 10:00 | Reader 291825ceb4f1 confirmed after test group 2 and S1-Acceptance; open pull requests sorted | S1-Build, S1-Acceptance, COORD-S1 | 16 |
| 11:00 | Batch of four: "not open to international students" route, entry clause checks, link hold, closed-course check. Second reader build READY with Central Queensland's tie | S1-Build, S1-Build-3 | 16 |
| 12:00 | Western Australia's term-word fix READY; scholarship read written; validator covers the entry writers | S1-Build-2, S1-Build | 16 |
| 13:00 | Term-word fix live; Western Australia's 33 courses written; second reader image merged and deployed by COORD-S1 | S1-Build, S1-UniAdmit, COORD-S1 | 16 |
| 14:00 | Second image tested and recorded; English versions of Federation and Victoria on; both coverage screens sized | S1-Build, S3-FieldConfig-EN, S1-Acceptance | 16 |
| 15:00 | English for named courses live; Federation's three "not open to India and Nepal" recorded | S1-Build-2, S1-Build, S1-Acceptance | 19 |
| 16:00 | Entry wording of Charles Sturt 107739A and 120702E, with their English | S1-UniAdmit | 21 |
| 17:00 | Link decisions live: Victoria 0101340 and 077776D, Charles Sturt 117250K and 117253G | S1-Build-3, S1-UniAdmit | 25 |
| 18:00 | Federation 117557B English; Victoria 118572F fee per semester; scholarships by country on the portal | S1-UniAdmit, S1-Build | 27 |
| 19:00 | Central Queensland fee preview read; Victoria's 78 semester fees corrected | S1-Acceptance, S1-UniAdmit | 27 |
| 20:00 | Central Queensland: nursing, music, IT, arts and business diplomas; the other proved courses of the list | S1-UniAdmit | 32 |
| 21:00 | Central Queensland: six graduate diplomas, fee and entry wording | S1-UniAdmit | 38 |
| 22:00 | UNSW fee list previewed; entry wording of Western Australia, UTS, Sydney and ANU sent by name | S1-UniAdmit, S1-Acceptance | 38 |
| 23:00 | Fees family rehearsed on the new modules; UNSW fees written | S1-Build-2, S1-UniAdmit | 38 |

## Thursday 31 December
| By | Live | Lane | Settled |
|---|---|---|---|
| 01:00 | Fees family switched: the lists read and equal on the second image (5 now, plus reviews that match; release 488 §5) | S1-Build | 38 |
| 04:00 | ~~English family switched~~ (nothing live to switch, 437 §2). Now: PTE, TOEFL iBT and OET read in the container; needs the name `Reader-EnglishOtherTestsInContainer`; date follows the image after the second (488 §6) | S1-Build-2, S1-Build | 38 |
| 07:00 | Entry scores: the second table-reader copy in `coverage-sweep` proved uncalled and marked retiring (488 §6) | S1-Build-2, S1-Acceptance | 38 |
| 09:00 | Federation 085622M; Charles Sturt 010599C start | S1-UniAdmit | 40 |
| 12:00 | Charles Sturt 107952G; every one of the 41 read back | S1-Acceptance | 41 |
| 15:00 | Start dates family switched; blind set-up test done | S1-Build, S1-Acceptance | 41 |
| 18:00 | Course links family switched (rehearsal S1-Build-3, 488 §8) | S1-Build-3, S1-Build | 41 |
| 21:00 | Both coverage screens READY; Notre Dame's fee list answered | S1-Build-UI, S1-Build-3 | 41 |
| 24:00 | Closing dates family rehearsed | S1-Build-2 | 41 |

## Friday 1 to Monday 4 January
| By | Live | Lane |
|---|---|---|
| Fri 09:00 | Closing dates switched | S1-Build |
| Fri 12:00 | The website waits for the final check | S1-Build |
| Fri 18:00 | ~~Folding entry tables: the 1,290 rows sorted and read~~ Done: sorted 29 Dec 20:20; nothing live to replace (438 §1, 488 §7) | S1-Build-3, S1-Acceptance |
| Fri 22:00 | Admin shows only the nine modules; both coverage screens live | S1-Build, S1-Build-UI |
| Sat 12:00 | ~~Folding entry tables switched~~ Nothing to switch (438 §1, 488 §7) | S1-Build |
| **Sat 18:00** | **Every module run end to end, one course per state. Working delivery** | All |
| Sun 18:00 | Two unattended cycles finished | S1-Build |
| Mon 12:00 | Sign-off tests 1, 2, 3 and 5 decided | S1-Acceptance |
| Sat 16 January | Old parts removed, 14 days after the last switch; test 4. The old fee reader stays while any fee list is still read by it (488 §5) | COORD-S1 prepares; the removal needs the Platform Admin's yes |

## What is not promised
New Zealand's and Canada's data; Edith Cowan's 88 entry scores from folding panels (a new reading, 488 §7); Notre Dame's 46 fees (the list repeats its heading, a reading by position is needed); a value no university prints.

## Kept against the plan
| Hour | Result | Cause and what follows |
|---|---|---|
| Wed 10:00 | **Late:** reader build not confirmed; pull requests not sorted yet | Test group 2 not run: S1-Build's open run merged Batch C first. First item of the 11:00 hour. Later lines hold if the confirm is recorded by 11:00 |
| Wed 11:00 | Met early: batch of four live 09:43; second reader build READY 09:42 | |
| Wed 10:00 (corrected 10:35) | **Half met:** the pull requests were sorted at 09:50 (S1-Build SORT line: 16 closed, the rest in three lists); the reader build confirm is still late | Canary group 2 is running in S1-Build's 10:17 run. The confirm is still first; due by 11:00 |
| Wed 13:00 (risk, 10:35) | **At risk, up to one hour:** #2691's own-code tie (s2288) reads page text in the database and is held (release 484 §2) | S1-Build-3 moves it into the container by 12:30, or it is taken out so the other three parts merge on time. If 13:00 slips, Central Queensland's 20:00 and 21:00 lines slip with it |
| Wed 12:00 and 13:00 (11:30) | **Two parts met early:** batch D LIVE 11:14 (Deployed UAT passed 11:17): Western Australia's term-word fix (#2703, so 13:00's "term-word fix live" too) and the validator over the entry writers (#2696), with #2701. #2691 READY 10:53 at 230770 | Scholarship read (#2608) not yet live; #2702 missed batch D and goes before the 13:00 image (488 §3) |
| Wed 10:00 follow-on (11:30) | **Gap after the confirm:** fees and starts ran on the new reader at 1 of 66 universities until the re-reads (11:12) and carry-forward (from 11:17); 8 and 13 at 11:24 | D74-ConfirmSubmitsRequalifyReads not live; after the second confirm COORD-S1 runs both steps; 14:00 is met only when the module plan is back (488 §2) |
| Wed 14:00 (risk, 11:30) | **Federation half at risk:** Federation v29 3/8 (raw IELTS form, 488 §9) | Victoria v39 8/8 goes on S1-Acceptance's PASS alone |

Signed: COORD-S1
