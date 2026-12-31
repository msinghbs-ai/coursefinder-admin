# Finish v7.4.3: what is left, by hour, for two S2 chats

COORD-S1, 31 Dec 2026, 18:29 AEDT, release 651. Platform Admin, 31 Dec 2026, 18:25: "Prepare what is exactly left in conolsoidated promot to s2 build from here. S1 usuage is running out and I want to conserve for monitoring ... Plan it hour and plan between 2 chats."

**This file is the one order for both chats.** Where an older release or standing order differs, this file wins, except `MANDATE-V743.md`, which wins over everything. Times are Australia/Melbourne.

## 1. Who does what
| Chat | Role | May | May not |
|---|---|---|---|
| **S2-Build** | Sole Pilot integrator from its takeover (§3). Merges, deploys, reads back, runs the rehearsals and the update cycle, screens last | Merge a pull request with S1-Acceptance's PASS at its exact head and green checks | Write catalogue values, decide Layer 4 items, confirm a reader build |
| **S2-Build-2** | Author, and from release 658 also integrator. Takes over the open work of S1-Build-2 and S1-Build-3 | Open and update draft pull requests under the names in §4; **merge and deploy, one release at a time, with the merge line of §8** | Write catalogue values, decide Layer 4 items, confirm a reader build |
| S1-Acceptance | Independent review, in batches at the hours marked **A** | PASS, HOLD, count the test cases | |
| COORD-S1 | Monitoring: once an hour, switches what has passed, reports to the Platform Admin | | |
| S1-UniAdmit | Sends passed values, in batches | | |
| S3 FieldConfig lanes | Settings for the remaining universities, not on S1 usage | Drafts only | |

**The two S2 chats never review each other's code in place of S1-Acceptance.** If S1-Acceptance is silent for two hours after a READY, post one line; the pull request waits. Nobody else signs for her.

## 2. State on 31 December, 18:25
- Live migration head **20261217230894**; Pilot main `ba2856c6`; reader build `7f3a3edb9bc5`; 23 active cron jobs.
- Simulation (Federation 117557B): tests 1 to 3 and 5 to 8 pass. Open: 4 (changed Nepal mark, run again) and 9 (starts by itself, twice).
- Test cases: 30 of 41. Readers on at the 53: starts 47, fees 37, entry 34, English 21.
- 57 open pull requests: 24 are `QA-Untether-Tests`.

## 3. Takeover, so that two integrators never run at once
1. S2-Build posts `STARTED · takeover` in `mailbox/S2-BUILD-TO-COORD-S1.md`, reads the live head and Pilot main, and lists any difference from §2.
2. S1-Build finishes its open run and posts `STAND-DOWN · S2-Build takes over`. **S2-Build merges nothing before that line.** COORD-S1 sees to it and pauses S1-Build's, S1-Build-2's and S1-Build-3's scheduled checks after it.
3. If S2-Build has not posted by **19:20**, S1-Build runs the 20:00 rehearsal and hands over after it.
4. S2-Build-2 posts the same for S1-Build-2 and S1-Build-3, takes their branches as they stand, and pushes to a branch only after its author has stood down.

## 4. Exactly what is left

### 4a. Merge queue (S2-Build), in this order
| # | Pull request | State at 18:25 | Gives |
|---|---|---|---|
| 1 | #2757 `English-PartsBesideOtherTests` `0446ff5b` | PASS | Monash, about 121 courses get the four skills |
| 2 | #2758 `EntryText-TrimEnds` `2328d577` | PASS | clean entry texts |
| 3 | #2755 `English-OverallWithStatedParts` `2d6b8fb1` | HOLD answered, needs A | Technology Sydney 247 pages, Charles Darwin |
| 4 | #2756 `EntryClause-ItemClosesWhenProven` `b058c134` | HOLD answered, needs A | waiting items close when proved |
| 5 | #2759 `English-SharedPageActiveOnly` `d3a60f10` | needs A, after #2755 | 127 courses no longer stopped |
| 6 | #2710 `English-OtherTestsInContainer` `bff99b8f` | PASS; its container part is for the next image | PTE, TOEFL, OET |
| 7 | #2729 `AdmitNow-EnglishFromPolicy` `fb687638` | PASS | **test cases 107739A, 117250K, 117253G**; 21 Charles Sturt courses |
| 8 | #2742, #2738, #2744, #2688, #2740, #2749 | PASS (read the last verdict at each head) | Bond, UQ College, USQ Sydney fees; New Zealand fee lists |
| 9 | #2736 `Awards-CountryListByDecision` | PASS, needs a new number | then #2608 with a fresh PASS |
| 10 | #2725, #2724, #2727 update cycle, steps 1 to 5 | PASS, need new numbers; **ship off** | the yearly update |
| 11 | #2699, #2700, #2539 screens | #2699 needs A; the others after it | why a value is missing; nine modules only |
| 12 | #2747 | PASS; image only on the Platform Admin's "add them" | pages with carriage returns |

If #2755 or #2756 is still held when its turn comes, take the next passed one and renumber the held one (release 645 §2).

### 4b. Still to write (S2-Build-2)
| # | Name (approved, logged) | Case it must close | READY by |
|---|---|---|---|
| 1 | `CoursePageCheck-OwnCodeFromSignedReading` (s2360, 230988, started by S1-Build-3) | **test case Victoria 0101340**; 103253M, 121412G | Thu 21:30 |
| 2 | **HELD, release 654:** `FeeSchedule-VocationalRowsBySetting` (#2760) and `FeeSchedule-YearFromTablesStatement` (not started). Build nothing, merge nothing: both serve one university only. The Platform Admin decides | Victoria 118572F stays open meanwhile | |
| 3 | `Guide-OneRowByName`: one row of the university's own table, by code or exact unique title, gives the start, the entry mark or both | **test cases Central Queensland 0100158, 075040E, 063667B, 084541J; Charles Sturt 010599C, 107952G** | Fri 05:00; first line by Thu 22:00: does it need a reader image |
| 4 | `Outcome-RecordWithRead` (release 650): the run records one outcome for every field it read, in `pipeline.course_field_absence` | "every gap ends in an answer" | Fri 09:00 |
| 5 | `UpdateCycle-DailyStart` (approved 31 Dec 02:19): one daily start, Federation only, built off | simulation test 9 | Fri 11:00 |
| 6 | `HeadingStop-OneCharacter` | Sydney 039859E, closes 6 January | Fri 12:00 |
| 7 | Writer's own test made as strict as #2756 (release 647 §3): count first, then the draft | wrong audience at New Zealand sites | Fri 13:00 |
| 8 | New numbers for #2736, #2725, #2724, #2727 | | Fri 08:00 |

### 4c. Clean-up (S2-Build-2, last)
- The 24 `QA-Untether-Tests` pull requests: keep what still guards a rule in **one** pull request; close the rest with one line why. Closing deletes nothing.
- Close with a note what a merged pull request already holds: check #2728 and #2730 (in #2739), #2684, #2685, #2642 and #2647 (second reader build), #2574, #2578, #2630, #2671, #2672, #2655.
- One table of the 78 switched-off jobs: old name, what replaces it, remove or keep. **No removal**: that is the Platform Admin's yes, not before 16 January.

## 5. Hour by hour
**A** = S1-Acceptance reads what is READY. No merge between 23:00 and 01:00. No database test from 19:30 until a rehearsal ends.

| When | S2-Build | S2-Build-2 |
|---|---|---|
| **Thu 19:00** | Takeover (§3). Write `REHEARSAL-1-RUNSHEET.md`: each module, the call, what must come out | Takeover. Read items 1 to 4 of §4b |
| 19:30 | "Ready" or what is missing | Code item 1, no database tests |
| **20:00** | **Rehearsal 1**: Federation through every module; Southern Cross's 2027 list for the fee step if Federation's is not switched | Watches, writes the fault list with one owner and an hour each |
| 21:00 | Faults to owners; fix what is its own | Item 1 READY 21:30 |
| 22:00 **A** | #2757, #2758 live, read back | Item 3: one line, image or not |
| 23:00 to 01:00 | No merge. #2710 joined on main, tested | Item 2 READY |
| Fri 01:00 | #2755, #2756, #2759 if passed; else #2710 | Item 3 |
| 02:00 | #2710 live | Item 3 |
| 03:00 | **#2729 live**. Then COORD-S1 switches Charles Sturt English version 30, S1-UniAdmit sends 107739A first | Item 3 |
| 04:00 to 06:00 | #2742, #2738, #2744, #2688 | Item 3 READY 05:00, then item 4 |
| 07:00 **A** | Item 1 and item 2 live: Victoria's two test cases can be sent | Item 8 READY 08:00 |
| 08:00 | #2740, #2749. **Next reader image put together** (#2710, #2729, and item 3 if it needs one). One line to the Platform Admin: deploy yes or no | Item 4 READY 09:00 |
| 09:00 | Item 3's database part live | Item 5 |
| 10:00 **A** | Reader image: deployed only on his yes, then tested; he confirms it | Item 5 READY 11:00 |
| 11:00 | Item 4 live: count of recorded outcomes at one university, then all | Item 6 READY 12:00 |
| 12:00 | The 23 closed awards come off through the passed route (reference PA-2026-12-30-2329, cbe71650 not among them), with S1-UniAdmit. #2736 | Item 7 |
| 13:00 | #2725, #2724, #2727 live, **off** | Simulation 117557B, all nine tests, 4 included; nine lines posted |
| 14:00 **A** | Item 5 live, **off** | Fixes from the simulation |
| 15:00 | Item 6, item 7. #2608 if passed | The 11 open test cases, one by one on both feeds: value, or proof it is not published |
| 16:00 | Last general merges | Missing ones to S1-UniAdmit by name |
| **18:00** | **Merge stop**, except a fix for a fault rehearsal 2 finds | **41 test cases handed to S1-Acceptance** |
| **20:00** | **Rehearsal 2**: the same runsheet, with the cycle | Fault list |
| 21:00 to 24:00 | Fault fixes only. #2699, #2700, #2539 at 22:00 if no fault is open | §4c, tests |
| Sat 09:00 | Any fault run again until it passes | §4c, closed pull requests |
| 12:00 | Whole chain once more, rolled back | Table of the 78 jobs |
| 15:00 | Go or no go, one line, with every open fault by name | Module map and SOP mirror brought up to date |
| **Sat 18:00** | **Delivery. Daily start on, Federation only.** Read the result 19:00 | Reads both feeds independently |
| Sun 18:00 | Second run without a hand | Reads it |
| Mon 4 Jan 12:00 | Sign-off tests 1, 2, 3 and 5 with S1-Acceptance | List of writers still on the old proof, by university and field |

**If an hour is lost, cut in this order:** §4c; screens; #2740 and #2749; items 6 and 7; #2608. **Never cut:** rehearsals, the 41 test cases, #2729, items 1 to 5, the update cycle.

**Said plainly, so that no report claims it:** this finishes the v7.4.3 platform. It does not fill every value at all 53 universities, New Zealand and Canada: that is the S3 lanes' and S1-UniAdmit's work on the finished platform. English readers at the other 32 universities wait for the next reader image.

## 6. Rules that do not move
1. RULE 0: no university, country, code, word, amount or date in code. General engine work only, under the names above. A new name: one QUESTION to COORD-S1, carry on meanwhile.
2. A pull request merges only with S1-Acceptance's PASS **at the exact head**, the pre-flight, green checks, and a rolled-back dry run for a migration. No migration holds the tag `$mig$`. One release at a time; numbers above the live head.
3. After every merge: read back live, one LIVE line in `mailbox/LANES-TO-S2-BUILD.md`. **Built, passed, merged and live are four different words.**
4. The frozen consumer API (v2) is not touched. v3 changes are additive.
5. **Only the Platform Admin:** a reader image deploy and its confirm, protected settings, a deletion or removal of old parts, privacy or security, spend beyond the plans, a new screen. One line, once, with the exact action.
6. No catalogue values, captures, Layer 4 decisions or temporary tables by a build chat. The only live switches here are the merges and, at Sat 18:00, the approved Federation start.
7. A refused action or safety check is posted once and left. Never another way round.
8. Supabase project `fxcwkweaxjtknorudmwp` only.

## 7. Check-ins (each S2 chat sets its own, one chain only)
- **S2-Build:** every hour at minute **05**. **S2-Build-2:** every hour at minute **35**.
- Each check: post STARTED; read this file, new lines in `COORD-S1-TO-S1-BUILD.md`, `COORD-S1-TO-LANES.md` and S1-Acceptance's verdicts in `LANES-TO-S2-BUILD.md`; do the row of the hour; post one RESULT line: live now, READY, late and by how much, what waits on whom, finish time.
- **A missed hour is said in that hour,** with the new hour and what was cut.
- Outbox for both: `mailbox/S2-BUILD-TO-COORD-S1.md`, each entry signed with the chat's name.

## 8. Both chats merge; on-demand admission covers every field (Platform Admin, 31 Dec 2026, 20:33; release 658)
His words: "Make sure the s2 build and build 2 can merge and completes the ondemand uniadmit xomplete data fields admittance features".

### 8a. Merging by either chat, never both at once
1. Before a merge, one line in `mailbox/S2-BUILD-TO-COORD-S1.md`: `MERGING #<n> · <chat> · <time>`. It holds until that chat's `LIVE` or `STOPPED` line. While one stands, the other chat merges nothing.
2. **What a merge needs is unchanged:** S2-Acceptance's PASS at the exact head, the pre-flight, green checks, the rolled-back dry run, a number above the live head, and the read-back after it. An author may merge its own pull request, never review it.
3. The order of release 656 §1 stands. No merge from 23:00 to 01:00, and none while a rehearsal runs.

### 8b. What on-demand admission takes today, read live at 20:36
| Field | On demand today | Missing |
|---|---|---|
| Course link, fees, starts, closing date, entry marks by country, English, entry text, description | **yes**, eight steps of `admit_now_enqueue_v1` | English by policy (#2729); one outcome for each field (#2763); description has never been run this way since 20 December |
| Delivery mode | no | `AdmitNow-Field-DeliveryMode` |
| Campus | no | `AdmitNow-Field-Campus` |
| Duration | from the national register | nothing to build; the run reports it |
| Scholarships | no; a person or a delegated decision | `AdmitNow-Scholarships` |
| The university itself (description, logo, contacts) | no; Run now by a person | `AdmitNow-UniversityProfile` |

The four names were approved by the Platform Admin on 21 December (`V743-DECISION-AUTHORITY.md`; `ONDEMAND-PIPELINE-V743.md` §1b). Every university needs them, so release 654 §4 is met.

### 8c. Who builds what
| # | Item | Chat | READY |
|---|---|---|---|
| 1 | `AdmitNow-Field-DeliveryMode` | S2-Build-2 | Fri 11:00 |
| 2 | `AdmitNow-Field-Campus` | S2-Build-2 | Fri 13:00 |
| 3 | `AdmitNow-Scholarships`: discover, read, eligibility and publishing from the university's own pages, through the existing steps and the same checks | S2-Build | Fri 14:00 |
| 4 | `AdmitNow-UniversityProfile` | S2-Build-2 | Fri 16:00 |
| 5 | **One call for a whole university with every field:** all steps in one request, one report at the end: filled, unchanged, not published, held, by field | S2-Build | Fri 16:00 |

- **One line from each chat by Fri 07:00:** can each item be done with the reader build we have? What needs a new one is named then, not on the day.
- **Each is a further step of the same run.** No second queue, no new job, no schedule, no university or country in the code. The page is read in the container; a field that is not switched on for a university is skipped by name.
- **Proof before READY:** one Australian university and one of New Zealand or Canada, rolled back; an unchanged page writes nothing; a held value gives its reason.
- **Rehearsal 2 (Fri 20:00) uses item 5** on Federation. **What is not live by Fri 18:00 is said by name and comes after Saturday's delivery; it does not move Saturday.** The 41 test cases and the update cycle still come first.

### 8d. Rehearsal 1, the three faults
- **F1, a run that writes must be foreseeable.** `public.ondemand_api_v1(<lane key>, 'preview', …)` is documented for lanes (`ONDEMAND-PIPELINE-V743.md`, stage 8). S2-Build tries it first. Only if it cannot show what Admit now would write: `AdmitNow-LanePreview`, read only, for a lane that may already run it. Before Fri 18:00.
- **F2, 43 fee rows without a `pilot_write_v1` receipt:** S2-Build, 22:00. **S2-Acceptance reads the 43 fees against their pages,** because nobody had foreseen them.
- **F3, 131 starts `HELD:WRONG_WRITE`:** S2-Build with F2. The 62 that wait for a calendar: S3-FieldConfig-EN's university (Federation), as a setting.

