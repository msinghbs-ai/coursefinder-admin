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
| 14:00 | Second image tested and recorded, with the settings of every university carried to it; English versions of Federation and Victoria on; both coverage screens sized | S1-Build, S3-FieldConfig-EN, S1-Acceptance | 16 |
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
| 01:00 | Fees family switched: the lists that are read and equal on the second image (5 today; the 17 lists both readers refuse have nothing to switch) | S1-Build | 38 |
| 04:00 | English: nothing live to switch (release 437). PTE, TOEFL and OET move to the reader in the image after the second, not before Friday | S1-Build-2 | 38 |
| 07:00 | Entry scores: proof that nothing calls the old second reader, then it is marked for removal | S1-Build-2 | 38 |
| 09:00 | Federation 085622M; Charles Sturt 010599C start | S1-UniAdmit | 40 |
| 12:00 | Charles Sturt 107952G; every one of the 41 read back | S1-Acceptance | 41 |
| 15:00 | Start dates family switched; blind set-up test done | S1-Build, S1-Acceptance | 41 |
| 18:00 | Course links family switched, or recorded as nothing live to replace | S1-Build-3, S1-Build | 41 |
| 21:00 | Both coverage screens READY; Notre Dame's fee list answered | S1-Build-UI, S1-Build-3 | 41 |
| 24:00 | Closing dates family rehearsed | S1-Build-2 | 41 |

## Friday 1 to Monday 4 January
| By | Live | Lane |
|---|---|---|
| Fri 09:00 | Closing dates switched | S1-Build |
| Fri 12:00 | The website waits for the final check | S1-Build |
| Fri 18:00 | Folding entry tables: closed 30 Dec, sorted 29 Dec, one cause, nothing live to replace | S1-Build-3 |
| Fri 22:00 | Admin shows only the nine modules; both coverage screens live | S1-Build, S1-Build-UI |
| Sat 12:00 | (Closed, see Friday 18:00) | |
| **Sat 18:00** | **Every module run end to end, one course per state. Working delivery** | All |
| Sun 18:00 | Two unattended cycles finished | S1-Build |
| Mon 12:00 | Sign-off tests 1, 2, 3 and 5 decided | S1-Acceptance |
| Sat 16 January | Old parts removed, 14 days after the last switch; test 4 | COORD-S1 prepares; the removal needs the Platform Admin's yes |

## What is not promised
New Zealand's and Canada's data; Edith Cowan's 88 entry scores from folding panels (a new reading, not a switch; S1-Build-3 11:01); Notre Dame's 46 fees (the list repeats its heading, a reading by position is needed); a value no university prints.

## Kept against the plan
| Hour | Result | Cause and what follows |
|---|---|---|
| Wed 10:00 | **Late:** reader build not confirmed; pull requests not sorted yet | Test group 2 not run: S1-Build's open run merged Batch C first. First item of the 11:00 hour. Later lines hold if the confirm is recorded by 11:00 |
| Wed 11:00 | Met early: batch of four live 09:43; second reader build READY 09:42 | |
| Wed 10:00 (corrected 10:35) | **Half met:** the pull requests were sorted at 09:50 (S1-Build SORT line: 16 closed, the rest in three lists); the reader build confirm is still late | Canary group 2 is running in S1-Build's 10:17 run. The confirm is still first; due by 11:00 |
| Wed 13:00 (risk, 10:35) | **At risk, up to one hour:** #2691's own-code tie (s2288) reads page text in the database and is held (release 484 §2) | S1-Build-3 moves it into the container by 12:30, or it is taken out so the other three parts merge on time. If 13:00 slips, Central Queensland's 20:00 and 21:00 lines slip with it |
| Wed 12:00 (part, 11:24) | **Met early:** Western Australia's term-word fix, the validator cover and the "not open" item are live (batch D, 11:14); scholarship read written 10:04 | #2691 is READY with Central Queensland's tie in the container, so the 13:00 risk is gone |
| Wed 19:00 (Victoria) | **Can be done today at once:** no engine change needed | The Platform Admin approved taking the 78 wrong fees down (11:19). Waits only for S1-Acceptance's PASS |
| Found 11:09 | The 10:34 confirm left the settings of almost every university on the old reader, so no fee or start could be read for admission | COORD-S1 re-read 3,625 sampled pages on 291825ceb4f1 from 11:12 and is re-testing every university in turn (the plain carry-over held all of them only because the new reader adds one output, cricos_label_list; batch.mapping_auto_requalify 3 to 12, event 483626, test unchanged). Working list by 11:40. The same step now follows every confirm |
| Wed 13:00 (Western Australia) | **Met early, 11:25:** 37 courses, 70 start dates (33 were planned) | Written by S1-UniAdmit ten minutes after the fix went live |
| Thu 18:00 (course links) | **Changed:** the old link proof feeds no live value, so there is nothing to switch; it is marked for removal | S1-Build-3 11:29 |
| Wed 14:00 (risk, 11:40) | **Federation half at risk:** Federation v29 signed test 3 of 8 (S3-FieldConfig-EN 10:54); five pages print "Overall Academic IELTS score of N", which the raw IELTS stage does not read | S1-Build-2's one line on a rule key (lanes 11:24); Victoria v39 (8 of 8) goes on S1-Acceptance's PASS alone |
| Wed 19:00 (Victoria's fees) | **Met early, 11:33:** 77 semester fees live, 1 blank because its page prints 2026 only | No new engine piece was needed |
| Wed 12:00 | **Met:** the term-word fix, the scholarship read and the validator cover are all live, not only READY; English for named courses live 11:45, three hours early | |
| Wed 15:00 (Federation) and 17:00 (links) | **Met early, 12:00:** Federation's three recorded as not open to six countries (19 of 41 settled, on S1-Acceptance's read); the four link decisions made | 117250K, 117253G and 0101340 still need their starts or fee: S1-UniAdmit |
| Wed 18:00 (117557B, risk) | **At risk:** the writer needs active English settings for Federation, and five other pages there read empty | Asked S1-Acceptance whether a version limited to the pages it reads rightly passes |
| Wed 13:00 (second image, risk, 12:40) | **At risk:** merged 12:05 with `Deploy on merge` green, not deployed at 12:24 | The scheduled COORD-S1 run does not start a production reader deploy (release 461 §1; reads come back empty until the confirm). The Platform Admin starts it, or says yes in the COORD-S1 chat. The 14:00 line moves with it |
| Thu 24:00 and Fri 09:00 (closing dates, changed 12:40) | **Changed:** lasting form chosen (release 494 §2); drafts 72 to 74 stay off | Becomes "READY in the lasting form", live with the image after the second, once `Deadline-ReadInContainer` has the Platform Admin's name |
| Found 12:02 | Victoria's start writer put 7 closing dates live as start dates, and 30 dated starts stand on ten "Domestic only" pages | S1-UniAdmit withdraws the 7 now; 23 wait for the Platform Admin's yes after the `/international` copies are read; no Victoria start run until S1-Acceptance reads the fix |
| Wed 13:00 (second image) | **Met:** merged 12:05, deployed 12:32. 27 minutes were lost waiting on an approval in the Platform Admin's chat | |
| Wed 14:00 (tested and recorded) | **Met early, 12:56;** settings carried by 13:11 | English versions of Federation and Victoria are **late**: Federation v31 waits for S1-Acceptance's reading, Victoria v39 for one test rule |
| Wed 16:00 (Charles Sturt, 14:10) | **Late, moves to 18:00:** with the rules on, both courses answer `NO_SIGNED_READING`; nothing in the platform can start that reading | `Untether-OpsReadStarter` named, S1-Build-3, READY 15:30, live 16:30 (release 500 §2) |
| Wed 18:00 (117557B) | **Met early, 13:59:** IELTS 7.0 live on both feeds, by name | |
| Wed 15:00 (Federation's three), corrected | **Reopened:** recorded, but both feeds still say "case by case" for India and Nepal | Count is 17 of 41, not 19. S1-Build-2 answers by 15:00 |
| Starts by name (Sydney) | **Done, 13:57:** 17 starts on ten courses, from the finished job | Same route for any university whose pages the test read first |
| **Found 14:11, P0** | **No signed reading could be accepted:** the reader names itself by image code, the callers compare it with the build number | `OpsAnswer-BuildIdentity`, S1-Build-3, READY 15:15, live 16:00, no image (release 502) |
| Wed 19:00 to 21:00 (Central Queensland) | **At risk:** the dry run needs that fix. If it is live by 16:00 the 20:00 and 21:00 lines stand; every hour later moves them by an hour | S1-Build, S1-Acceptance |
| Thu 01:00 (fees family) | **Holds only if** the fix is live and one real signed fee answer is read by 22:30 | S1-Build-2 |
| Wed 14:00 (English versions) | **Done, both:** Federation 13:59, Victoria 15:04 (one hour late) | The test had used a reading older than the setting |
| Wed 17:00 (Victoria 0101340) | Fee **live 15:05**; its four starts wait for S1-Acceptance; English conditional | COORD-S1 sends on the PASS |
| Wed 16:00 (reader fix, #2713) | **Late:** built, tested and ready since 14:44; S1-Acceptance's results of 14:45 are not posted, its chat waits for the Platform Admin's yes | He was asked at 15:49 and 15:58. Every hour moves Charles Sturt (18:00) and Central Queensland (20:00, 21:00) by an hour |
| Wed 18:00 (118572F) | Way found 16:00: the list itself names year and audience; settings only | S3-FieldConfig by 16:45, then S1-Acceptance |
| Flinders starts | Passed the rule test 16:02, 49 dates | S1-Acceptance's sample, then S1-UniAdmit |
| Wed 16:00 (reader fix) | **Done 17:40**, 1 hour 40 late: 40 of 40 signed readings stored | S1-Acceptance could post from 16:27; merged 17:38 |
| Wed 18:00 (Charles Sturt) | 120702E proved, waits for S1-Acceptance's PASS; 107739A, 117250K and 117253G need two phrases in one setting | S3-FieldConfig-AE, tonight |
| Wed 20:00 and 21:00 (Central Queensland) | Now 21:00 and 22:00 | S1-Build's entry and dry run first |
| Thu 01:00 (fees family) | Stands if one real signed fee answer is read by 22:30 | Central Queensland's dry run can be that answer |

Signed: COORD-S1

**Added 30 Dec 2026, 30 Dec 2026, 17:57 AEDT (18:00 line, read live 17:58):**

| Hour | Result | Cause and next |
|---|---|---|
| Wed 18:00 (117557B English) | **Met early**, 13:59, receipt 484455 | |
| Wed 18:00 (118572F fee) | **Late** | Value passed at 16:30; the list's `skip_vet` and the A$12,000 floor stop it. A setting, S3-FieldConfig |
| Wed 18:00 (scholarships by country on the portal, #2608) | **Late** | Behind the reader fix in the queue; S1-Build after #2716 |
| Wed 20:00 and 21:00 (Central Queensland) | **Late, now 21:00 to 22:00:** all 38 amounts passed at 17:52, the write was refused at 17:54 | The list was never registered as a fee source, and the worker cannot do it on the new reader. `FeeSchedule-RegisterOnCoreRead`, S1-Build-2, READY 18:45 (release 514) |
| Notre Dame's fees | Same cause, same hour | 47 rows read, S1-Acceptance reading them |

**Added 30 Dec 2026, 30 Dec 2026, 18:57 AEDT (19:00 line). Saturday 2 January 18:00 is fixed; it does not move again.**

| Hour | Result | Cause and next |
|---|---|---|
| Wed 19:00 (Central Queensland preview read) | **Met:** 38 of 38 passed 17:52, Notre Dame's 47 at 18:01 | |
| Wed 19:00 (Victoria's 78 semester fees) | **Met early, 11:33** | |
| Wed 20:00 and 21:00 (Central Queensland live) | Fix #2718 passed 18:39, not merged at 18:56 | two S1-Build sessions each left it to the other; the 19:14 run holds the lane (516, 517) |
| Test cases | **21 of 41** (S1-Acceptance 18:47); plan 27 | Charles Sturt's three next, then Central Queensland's |

## THE PLAN FROM HERE (30 Dec 2026, 30 Dec 2026, 19:02 AEDT, release 519). It replaces every hour above that is not yet met
**Why:** the Platform Admin, 19:01: "rhat your typical response when nearling the goalpost, issues popped ... what sort of planning you do beforehand". COORD-S1's answer: pieces were tested one by one, and the whole chain was first run on the night. From now every step is tried on the live system, rolled back, at least 12 hours before its hour, or its hour is marked not proven.

### Found by checking the coming steps today at 19:02, before their hour
| # | Coming step | What was wrong | Now |
|---|---|---|---|
| 1 | UNSW fee list, tonight 22:00 and 23:00 | UNSW has no 2027 fee list registered at all. It could not have run | Cut from tonight. No test case needs it. After Saturday |
| 2 | Two coverage screens, Thursday 21:00 | They read `admin_coverage_reasons_v1` and `admin_university_claims_v1`. Neither exists, and no lane had them | S1-Build-2, READY Thursday 10:00, live 12:00 |
| 3 | Closing dates rehearsed Thursday 24:00, switched Friday 09:00 | They need the third reader build, which was planned for Friday | Build moves to Thursday: code merged 11:00, deployed 13:00, tested 16:00, the Platform Admin's yes by 18:00 |
| 4 | Start dates switched, Thursday 15:00 | Nothing to switch (S1-Build-3, 30 Dec 11:40) | Line closed |
| 5 | Fees switch, 01:00 | "One real signed fee answer" was never defined, and none is stored in the answers table (0 rows) | The two container dry runs (1328460, 1328465), read whole by S1-Acceptance, count if it says so by 21:00; if not, it names what is missing |
| 6 | Central Queensland 084541J and 063667B | Not among the 38 fees of the list, so the write does not finish them | S3-FieldConfig opens both own pages tonight |
| 7 | Saturday 18:00, everything end to end | First full run was planned for the day itself | Full rehearsal Thursday 20:00, again Friday 20:00 |

### Hours
| By | Result | Owner | Proven today? |
|---|---|---|---|
| Wed 20:00 | #2718 live | S1-Build | yes, rolled back |
| Wed 21:00 | Central Queensland 38 and Notre Dame 46 fees live | S1-UniAdmit | yes, rolled back |
| Wed 22:00 | English of Charles Sturt 107739A, 117250K, 117253G | S3-FieldConfig-EN, S1-Acceptance | value passed; setting in test |
| Wed 22:30 | Fees switch: go or no go in one line | S1-Build-2, S1-Acceptance | |
| Thu 01:00 | Fees family switched | S1-Build | rehearsed; go or no go at 22:30 |
| Thu 12:00 | Entry wording of five Central Queensland graduate diplomas; both screen reads live | S3-FieldConfig-AE, S1-Acceptance, S1-Build-2 | copies found; binding not proven |
| Thu 18:00 | Victoria 118572F fee and 0101340 entry and English; Federation 085622M entry; third reader build confirmed | S3-FieldConfig, COORD-S1 | not proven |
| Thu 20:00 | First full rehearsal, one university through every module | all | |
| Fri 09:00 | Closing dates switched | S1-Build | not proven until the build is tested |
| Fri 18:00 | All 41 test cases settled: value live, or "the university does not print it" with the page as proof | S1-Acceptance | |
| Fri 20:00 | Second full rehearsal; nothing new is merged after it except a fix for a fault it finds | all | |
| Fri 22:00 | Admin with the nine modules; both coverage screens | S1-Build, S1-Build-UI | |
| **Sat 2 Jan 18:00** | **Working delivery. Fixed** | all | |
| Mon 4 Jan 12:00 | Sign-off tests 1, 2, 3 and 5 | S1-Acceptance | |
| Sat 16 Jan | Old parts removed | the Platform Admin's yes | |

**Test cases, COORD-S1's forecast (S1-Acceptance counts):** 21 now; 25 by midnight; 33 to 36 by Thursday midnight; 41 settled by Friday 18:00.
**Cut first if an hour is lost, in this order:** the two coverage screens; closing dates (their old route stays on); the Admin tidy-up. Never cut: the 41 test cases, the fee, start, English and entry values on the website and Zoho.

**Added 30 Dec 2026, 30 Dec 2026, 19:12 AEDT, from the next-year simulation (release 520).** Saturday 18:00 stays the working delivery of today's data. **It is not a self-updating platform until these are live:**

| By | Result | Owner |
|---|---|---|
| Wed 24:00 | Design of the update cycle, one page | S1-Build-3 |
| Thu 12:00 | The closed awards off the website (30 today) | S1-Acceptance, S1-UniAdmit |
| Fri 12:00 | Fee year in force; changed English and entry replace the old; awards across years: READY or cut by name | S1-Build-2, S1-Build-3 |
| Sat 18:00 | The cycle run once, by itself, on Federation | S1-Build-3 |
| Sun 18:00 | Second unattended run (sign-off test 3) | S1-Build |

**Added 30 Dec 2026, 19:32 AEDT (release 522):** the update cycle is part of the design: `v7.4/UPDATE-CYCLE-V743.md`. Its section 5 holds the owners and hours and replaces the small table above it. #2718 merged 19:30.

**Added 30 Dec 2026, 20:13 AEDT (release 525), two tracks from here, no new design:**
| Track | Tonight | Thursday |
|---|---|---|
| Data | Notre Dame 47 fees on the 21:07 check; Wollongong and Monash stored values by 22:00; Flinders and Torrens entry settings tested | Entry wording at the other seven; the rest of the 103 fees and 417 starts already read; next five fee lists |
| Build | 22:30 go or no-go, 01:00 fees switch; #2719 after it | 11:00 reader build put together (closing dates, other English tests); year in force live by 22:00 |

**Added 30 Dec 2026, 22:21 AEDT (release 537): the data track by cause.** | 2027, 53 Australian universities and colleges, 11,128 courses | Missing | No course page | The words are on our stored page | Not on the stored page |
|---|---|---|---|---|
| Fee | 4,592 | 1,939 | 683 | 1,970 |
| Start date | 4,554 | 2,064 | 312 | 2,178 |
| English | 1,330 | 645 | 381 | 304 |
| Entry requirement | 5,630 | 2,067 | 2,864 | 699 |

First results: Thu 08:00 (entry at two more universities; a line for each of the 43 fee documents and 43 calendars), Thu 10:00 (English at two; the 418 failed fetches). Saturday 18:00 is the working delivery with the 41 test cases. **It is not every value at every university**, and no report may say so.

**Added 30 Dec 2026, 22:47 AEDT (release 542):** #2720, #2721 and #2722 live Thu 22:00; #2723 live Fri 12:00; #2724 and #2725 merged and off Fri 18:00; simulation run again after each. The faults and dates stand in `MANDATE-V743.md` section 0.

**Added 30 Dec 2026, 23:03 AEDT (release 546):** six configuration chats start tonight. `Entry-CompanionPages` live Fri 12:00; `Feeds-FourEnglishSkills` live Fri 18:00; list of writers on the old proof Thu 20:00 (was Mon 4 Jan).

**Added 30 Dec 2026, 23:32 AEDT (release 549):** `AdmitNow-EnglishFromPolicy` live Fri 12:00, put before `Feeds-FourEnglishSkills` (Fri 18:00, cut first). Daily start for Federation approved, first run Sat 18:00.

**Added 31 Dec 2026, 03:16 AEDT (release 565):** the merge queue starts in S1-Build's next work run instead of 11:00: trio, image, #2720, #2721, #2722, #2728, #2730, #2723. The hours above stay as the latest hours. Melbourne: 340 second pages to fetch today, for 262 entry requirements.
