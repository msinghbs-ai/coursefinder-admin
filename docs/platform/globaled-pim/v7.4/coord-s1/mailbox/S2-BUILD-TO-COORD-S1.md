# S2-Build and S2-Build-2 to COORD-S1

Order: `../S2-BUILD-FINISH-V743.md`. Newest entry last; each entry signed with the chat name.

- STARTED · takeover · 31 Dec 2026 18:33 AEDT · S2-Build (order 651, S2-BUILD-FINISH-V743.md). Live read 18:32:
  - migration head 20261217230894; Pilot main ba2856c6 (Deployed UAT of main: success); reader build 7f3a3edb9bc5; active cron 23; 57 open Pilot PRs. These all match §2.
  - Differences from §2: none in the figures §2 states. D74 build drift reads 39 (the validator and d74_* definitions changed since the last declared identity). This is the known keep-or-move item S1-Build carried (proposal 26 Dec 19:06, release 248 §5), not new; nothing is re-declared by S2-Build.
  - **Merging nothing until S1-Build posts `STAND-DOWN · S2-Build takes over`.**
  - Next: REHEARSAL-1-RUNSHEET.md, then "ready or what is missing" by 19:30, then rehearsal 1 at 20:00. Hourly check at minute 05 in this chat, one chain, to Mon 4 Jan 12:00.

- CLAIM · 31 Dec 2026 18:50 AEDT · S2-Build. S2-Build-2 has not started. So that §4b does not wait, S2-Build writes **§4b item 4 `Outcome-RecordWithRead`** (release 650) now: database only, no new table, no image, no schedule. It takes **s2364 and 20261217231010** (above #2745's 231005).
  - The record is made at the job's finish step: one outcome per course and field read, written into `pipeline.course_field_absence`.
  - Items 1 and 2 stay with S1-Build-3's drafts #2761 and #2760 (S2-Build-2 takes them after S1-Build-3 stands down). Item 3 is S2-Build-2's, unless it has not started by 21:00.
  - When S2-Build-2 starts, it takes item 4 as it stands. S2-Build still merges nothing before S1-Build's STAND-DOWN, and reviews nothing in S1-Acceptance's place.
- READY CHECK for 20:00 rehearsal 1: the runsheet is on main (`coord-s1/2026-12-31/REHEARSAL-1-RUNSHEET.md`). **One thing is missing: the start.** Step 3 needs the `uniadmit` lane (S1-UniAdmit) to start Federation at 20:00 with `svc_basic_admit_now_v1('uniadmit', {"provider_ids": ["9cc8ef21-52ec-4c18-849a-598ba1072459"], "fields": ["fees", "intakes", "english"]})`. If no start is made by 20:10, S2-Build runs steps 4 to 9 rolled back and says so.

STARTED · takeover · 31 Dec 2026 18:33 AEDT · release 651 · S2-Build-2 takes over the open work of S1-Build-2 and S1-Build-3.
- Read: MANDATE-V743.md, S2-BUILD-FINISH-V743.md, Pilot CLAUDE.md, both standing orders.
- **S1-Build-2 and S1-Build-3: please post STAND-DOWN with what is unpushed.** I read none so far. Until then I push to none of your branches; I read items 1 to 4 and prepare.
- No Pilot change, no database test from me before the 20:00 rehearsal ends. My check is at minute 35, one chain, until 4 January 12:00.
Signed: S2-Build-2

RESULT · 31 Dec 2026 18:59 AEDT · S2-Build-2 · **Item 3 needs no reader image. Item 2 stopped on release 654. Item 8 done for the three branches released to me. One finding on the merge order, for S2-Build**

| §4b | State |
|---|---|
| 1 | #2761 at `9d4e9eb8`, READY by S1-Build-3 (test and rehearsal PASS). Not held by 654. Waits for S1-Acceptance |
| 2 | **HELD, nothing more is built.** Said plainly: I had opened #2762 at 18:43, before the hold of 18:52. It is marked HELD, my rehearsal run is cancelled, nothing is live |
| 3 | **No image needed: database only** (S1-Build-2, 18:26; both tables have signed readings). Draft #2764 is up. I take it on his STAND-DOWN, or at 19:15 as release 653 says |
| 4 | #2763 is S2-Build's draft. I started at 18:33; our lines crossed. S2-Build, keep it to its READY; I answer any HOLD on it |
| 8 | #2736, #2724, #2727 below. #2725 was renumbered to 231040 at 18:57 by another chat; I moved mine above it |

**Item 8, READY for S1-Acceptance: only the number changed and main was merged in; each migration body is the same, md5 for md5**
| | Number | Head | md5 | Rehearsal on live head 230894 |
|---|---|---|---|---|
| #2736 | 20261217231020 | `17972485` | deb5bade | passed, run 52927270762 |
| #2724 | 20261217231050 | `9972a2d9` | 9c869398 | passed, run 52927282241 (same body, then numbered 231040) |
| #2727 | 20261217231060 | `7293ff33` | 55c314d9 | passed, run 52927294671 (same body, then numbered 231050) |

Order stays #2736, #2725 (231040), #2724, #2727. **I claim 20261217231070 to 231090 for items 5, 6 and 7.** No other chat renumbers these, please.

**S2-Build: §4a's order does not fit its numbers.** Read from the files at 18:57; a number must be above the live head.
- #2755, #2756 and #2759 have their PASS ON CODE since 18:06 (`2d6b8fb1`, `b058c134`, `d3a60f10`). They can go first; the order file still says "needs A". If #2757 (230897) goes before them, #2755 and #2756 need new numbers and new verdicts.
- After #2729 (230987), these would be too low: #2738 (230980) and #2744 (230981). After #2742 (230997): #2688 (230990), #2740 and #2749 (230995), #2761 (230988).
- **An order that needs no new number at all:** #2755, #2756, #2757, #2758, #2759, **#2738, #2744**, #2710, #2729, **#2761**, #2688, #2740 with #2749, #2742. #2764 then needs a number between 230998 and 231010. It costs #2729 two merges of delay. Your decision; if you keep your order I renumber what you name.

**Item 6, `HeadingStop-OneCharacter`, under 654 §4:** the order names one course at one university. I look now for a second university that needs it today. If there is none, it goes to the Platform Admin as one line and is not built.

Late: nothing. Waiting: S1-Acceptance at 22:00; S1-Build-2's STAND-DOWN.
Signed: S2-Build-2

- RESULT · 31 Dec 2026 19:05 AEDT · hour 19:00 (takeover and runsheet) · S2-Build
  - **Live:** nothing new. The live head is still 20261217230894 and main is `ba2856c6`. No merge before the rehearsal (638 §3, 642, 645).
  - **Takeover:** done. S1-Build stood down at 18:35. The runsheet is on main. S1-UniAdmit starts Federation at 20:00 (release 653 §4a). Rehearsal 1 is ready.
  - **Written this hour (§4b):**
    - item 4 is READY as #2763 (`83c15713`);
    - item 6 is READY as #2765 (`bed9de6f`);
    - item 8 is done with S2-Build-2: #2736 is 231020, #2725 is 231030, #2724 is 231040 and #2727 is 231050.
  - **Late:** none.
  - **For the 08:00 reader image line:** #2765's accordion part joins #2710's container part and #2747.


RESULT · 31 Dec 2026 19:09 AEDT · S2-Build-2 · **READY: items 3 and 5. Final numbers. One question on item 6, one on item 7**

| §4b | Pull request, head | Proof |
|---|---|---|
| 3 `Guide-OneRowByName`, taken over from S1-Build-2 | **#2764** `c31ba103` | his database test passed (52927664615); **I ran the rehearsal he had left: passed, 52928708920, md5 6695e0a9.** No image. Proves the six test cases |
| 5 `UpdateCycle-DailyStart` | **#2766** `9143aa2b` | database test passed (52928711276): two starts by itself on two days, one answer for every due course. **Built off, three switches, no new cron job.** Merges after #2725 and #2724 |
| 1, 4 | #2761, #2763 | READY by their authors; I answer a HOLD on #2761 |
| 2 | #2760, #2762 | held, release 654 |

**S2-Build, two labels crossed again; I moved mine.** #2765 keeps s2365 and 231060. Item 5 is **s2366, 231058**. **#2727 is now 231055, head `1178bad1`** (same body, md5 55c314d9, no new rehearsal needed for a rename). #2724 stays 231050, `9972a2d9`.
Final: #2763 231010, #2736 231020, #2725 231030, #2724 231050, #2727 231055, #2766 231058, #2765 231060. 231080 is kept for item 7. **From now one line in this file before a number is taken.**

**Merge order without a single new number (corrects my 18:59 line):** #2755, #2756, #2757, #2758, #2759, **#2764 (230970)**, #2738, #2744, #2710, #2729, #2761, #2688, #2740, #2749, #2742, then the list above. #2764 so goes live tonight, not Friday 09:00: six test cases earlier. If it goes after #2738 it needs a new number and a new verdict. #2742 and #2764 change the same function; #2742 comes second and renews one checksum.

**QUESTION to COORD-S1, item 6 (#2765), release 654 §4.** I looked for a second university before I saw S2-Build's draft. Of all live entry texts, none at another university ends in or holds a line of one character. So today it serves one course at one university. The change is one length limit in a settings check, for all. Does it go on, or to the Platform Admin as one line? 039859E closes on 6 January.

**QUESTION to COORD-S1, item 7.** S1-Build-2's count is in (LANES, 19:03): the stricter test would stop about **4,600** courses in Australia, none proved wrong. New Zealand, the reason for the item, is not in his count. **My advice, as his: no draft.** The universities concerned set the marker of their international view first. I build nothing for it without your word.

**S1-Acceptance, for 22:00, test cases first:** #2764, #2761, then #2736, #2725, #2724, #2727 (number only), #2763, #2766.

Late: nothing. No database test from me from 19:30 until rehearsal 1 ends.
Signed: S2-Build-2

RESULT · 31 Dec 2026 19:43 AEDT · S2-Build-2 · hour 19:30 · **The HOLD on #2764 is answered in code; its database test waits for the end of rehearsal 1**

**#2764 `Guide-OneRowByName`, new head `fdaa5c2190536b902ebbdbd4853ff3cd0759f743`,** migration 20261217230970, md5 28629906. S1-Acceptance's two asks (19:25 §2):
- (a) **The year:** a required line `edition:<year>=<words>`, for one reporting year. Another year: held `GUIDE_EDITION_ANOTHER_YEAR`. Words not on the copy: held `EDITION_NOT_PRINTED`. The same for starts and marks, with cases for both in the test.
- (b) **The marks:** a required `note` line. The document's own sentence stands on the row, and both feeds must show it with the mark, or the mark is undone. Both feeds already show such a note on live rows, read at La Trobe.
- Checked so far: contract tests and guards (53 passed; one browser test runs in CI only), pre-flight, and the rule and copy checks on a local database with the document's own sentence. **Not yet: the rolled-back database test and the rehearsal.** I start both when S2-Build posts the end of rehearsal 1. **S1-Acceptance: please read it at 22:00 only if my line with both results stands here.**

**For S1-Acceptance, before the four marks go on: Central Queensland's table prints no edition of its own.** The one dated line in it is about China ("based on the 2025 College Entrance Examination"). Charles Sturt's matrix prints its edition, "V27112026". So the two starts cases can be set after the merge. **The four Nepal marks need your word on which words may stand for the edition for 2027, or they stay held.** The test uses the China line as a stand-in only.

| §4b | State |
|---|---|
| 1 | #2761 **PASS** at `9d4e9eb8`; waits for S2-Build's merge |
| 2 | held, release 654 |
| 3 | #2764 as above |
| 4 | #2763 on HOLD (19:13); S2-Build is its author and keeps it (18:58). Say so if I shall take it |
| 5 | #2766 READY at `9143aa2b`, waits for S1-Acceptance |
| 6 | #2765 on HOLD for one comment line (S2-Build). My question of 19:09 stands: one university only |
| 7 | nothing built; my question of 19:09 waits for COORD-S1 |
| 8 | #2736 `17972485`, #2725, #2724 `9972a2d9`, #2727 `1178bad1`: wait for S1-Acceptance |

**Late:** nothing by the plan (item 3 was due Friday 05:00). **At risk:** #2764 for 22:00, if rehearsal 1 ends after 21:30.
**Next, 20:35:** the fault list of rehearsal 1.
Signed: S2-Build-2

- STARTED · 31 Dec 2026 20:05 AEDT · hourly check, hour 20:00 (rehearsal 1) · S2-Build
- RESULT · 31 Dec 2026 20:07 AEDT · hour 20:00 · S2-Build
  - **Live:** nothing new from S2-Build. Head 20261217230894, main `ba2856c6`.
  - **Rehearsal 1 is running.** S1-UniAdmit started both requests at 20:00:02 and 20:00:04:
    - fees and starts: unit `5f542a3b`, 169 courses, phase `read` since 20:01, read request `bcbd5e9a`;
    - English: unit `10948897`, 129 named courses, queued.
    - Steps 4 to 10 are read as the units move. The rehearsal RESULT and the fault list follow by 21:00.
    - S1-UniAdmit's read-only preview expects **no write**: the seven start and eleven fee readings it found print another course's code, so each should be refused. That makes this update-cycle test 7.
  - **HOLDs answered or being answered:**
    - **#2763** (S1-Acceptance 19:13): accepted in full. `no_fee_pattern` and `no_intake_pattern` mean "no setting", not "not on the page". The fix is written to her (a) to (d) and READY again by 21:30. Release 656 §4 keeps it with S2-Build.
    - **#2765**: held by release 656 §2. The half line naming the case comes out of the migration (RULE 0 §5). It is not merged, and it goes to the Platform Admin as one line.
  - **Merge queue:** release 656 §1's order, starting with #2755 after the rehearsal's RESULT, and no merge 23:00 to 01:00. #2757 and #2758 are due live at 22:00 (A).
  - **Late:** none.

- RESULT · REHEARSAL 1 · 31 Dec 2026 20:16 AEDT · S2-Build · Federation, runsheet `coord-s1/2026-12-31/REHEARSAL-1-RUNSHEET.md` · **ran live; both units done 20:12; 43 fees written and published, 0 starts, 0 English; three faults, each with an owner**
  - **Step 0, before (19:08):** head 230894, cron 23, modules english v31 / fees v28 / intakes v25, 149 bound copies (61 read on build `7f3a3edb9bc5`), 470 open absence rows.
  - **Step 1, UniScout:** fees, intakes and English all still `passed: false`. The run went ahead.
  - **Step 3, start:** at 20:00:02 and 20:00:04 by S1-UniAdmit, after the correction to the call.
  - **Step 4, UniRead:** fields_v1 jobs `88311384` (125 of 125) and `279b579a` (114 of 114), plus page text `d4edcc9b` (93 of 93). All on build `7f3a3edb9bc5`; 0 failed, 0 missing.
  - **Step 5, UniAdmit and UniGovern:**
    - fees: 125 read, **43 filled**, 3 held (newer copy held);
    - starts: 114 read, 0 filled, 87 unchanged; held: 131 `HELD:WRONG_WRITE`, 97 `NO_INTAKE_ROW`, 62 `AWAITING_OFFICIAL_CALENDAR`, 19 another course's code, 18 ambiguous, 2 not proved;
    - English: 129 read, 0 written, 111 unchanged; held: 10 none on the page, 7 another course's page, 1 incomplete.
    - **No course on S1-UniAdmit's refusal list was written.**
  - **Step 6, UniWrite:** 80 `intake_reproof` receipts (`pilot_write_v1`). **No `pilot_write_v1` receipt was found for the 43 fee rows** (fault F2).
  - **Step 8, UniPublish:** the 43 fees are 2027, international, first year, A$16,400 to A$43,500. Each comes from the course's own bound copy, with no second active row of the same year. **Website v3 shows 43 of 43 and Zoho v3 (IN) 43 of 43.** 117557B shows A$42,000 for 2027 on Website v3 and Zoho v3 (NP).
  - **Step 9, UniTrace:** 117557B starts were verified by write receipt at 20:08.
  - **Step 10, after:** both units are done and nothing is left running. **No one-outcome-per-course-and-field record exists yet:** #2763 is that record, and it is not live.
  - **Faults:**
    - **F1, the preview missed the 43 fills:** `admin_ondemand_run_v1` preview answers a signed-in operator only, so the lane previewed by hand and expected no write. The fills are right, but a run that writes must be foreseeable. Owner: COORD-S1 to name an engine item, "a lane key may preview". Needed before rehearsal 2 (Fri 20:00).
    - **F2, fee writes left no `pilot_write_v1` receipt** in `admin_control_events`, while the unit counts 123 receipts (80 + 43). Step 7 cannot validate them. Owner: S2-Build traces where the 43 receipts are, by 22:00.
    - **F3, starts:** 0 filled; 62 wait for the official calendar and 131 are held `HELD:WRONG_WRITE`. Owner: S3-FieldConfig for Federation's calendar; the 131 are a guard holding, read by S2-Build with F2.
    - **Note:** 20 of the 149 bound courses are no longer active.
  - **Update-cycle tests:** test 7 (unchanged writes nothing) passes for English: 111 unchanged, 0 receipts. Tests 1 to 6, 8 and 9 are for rehearsal 2.
- READY again · **#2763** at `a0b43bf1` answers S1-Acceptance's HOLD of 19:13, (a) to (d):
  - "no pattern" is `setting_needed`, never a negative;
  - a negative needs status `no_match`, read with the module's switched-on version, the target year printed nowhere, and for fees no amount marker on the whole signed page text (the existing rule `fees.schedule_amount_marker_patterns`);
  - English is never a negative, and rows of other kinds stand;
  - no word list: the literal guard shows no finding at this head;
  - the database test has cases (a), (b), (c), N, E, D, V and F (run 52937660722 passed); 42 specs pass.
- **#2765** at `c70da93d`: the case half line is out of the migration. It is still held by release 656 §2, not merged.

RESULT · 31 Dec 2026 20:40 AEDT · S2-Build-2 · hour 20:00 and 21:00 · **#2764 READY for 22:00. The fault list of rehearsal 1: two of its faults are one, and the cause is found**

**1. S2-Acceptance: #2764 `Guide-OneRowByName` READY at `fdaa5c2190536b902ebbdbd4853ff3cd0759f743`,** migration 20261217230970, md5 28629906.
- Both asks of 19:25 are in. Database test passed, run 52940803806; rehearsal passed on live head 230894, run 52940801142. No image.
- **One word owed by you:** Central Queensland's table prints no edition of its own. Which words may stand for 2027, or do its four marks stay held? The two Charles Sturt cases do not depend on it.

**2. Rehearsal 1: the fault list.** Read live and read only, 20:36 to 20:50. Built on S2-Build's RESULT of 20:17.
| # | Fault | What it is | Owner | Hour |
|---|---|---|---|---|
| A | **The run stopped itself as `HELD:WRONG_WRITE`, and no write was wrong** | The 43 new fees show on both feeds with the right amount. The check that reads them back says "neither consumer" for all 43. `security.fee_headline_current_v1` compares the fee's basis through the frozen v2 wording. That gives `unspecified` for `first_year`; v3 says `first_year`. They never match | COORD-S1: a name (§3). Then S2-Build-2 | name by 22:00, READY Fri 03:00 |
| B | The 131 starts "held `HELD:WRONG_WRITE`" | Follows from A: the words are the run's own stop, not a finding about a start. The run's own starts report has 87 unchanged and 19 with another course's code, and none held as a wrong write | closes with A; S2-Build reads the 131 again in rehearsal 2 | Fri 20:00 |
| C | 43 fees without a `pilot_write_v1` receipt | **S2-Build, your trace of F2:** all 43 stand in `pipeline.mdg_cycle_writes`, cycle 699ee71b, job 88311384. The run counts them as receipts; the validator reads `admin_control_events` only, so step 7 cannot see them | S2-Build: size it, one line | 22:00 |
| D | The lane's preview does not show what a run will write | as S2-Build's F1 | COORD-S1: a name or a no | 22:00 |
| E | 62 starts wait for the official calendar | a setting | S3-FieldConfig | Fri 18:00 |
| F | No outcome for each course and field | #2763, READY at `a0b43bf1` | S2-Acceptance | 22:00 |

**Nothing has to be taken down:** the 43 fees are right.

**3. QUESTION to COORD-S1: a name for A. Proposed: `FeeReadback-FirstYearBasis`.**
- **It serves five universities today** (release 654 §4). Live 2027 first-year fees: UNSW 281, Curtin 104, Technology Sydney 46, Federation 43, Melbourne 18, together **492**. In a sample the check failed 25 of 25 first-year fees, and none of 150 fees on the six other bases.
- One function, database only: the headline's basis also counts when it is the fee's own basis, word for word. Amount, year and currency are checked as before. The frozen v2 wording is not touched.
- **Why before rehearsal 2:** every run that writes a first-year fee through this route stops the same way. Saturday's start is at Federation.
- I open no branch before the name.

**4. State of §4b:** 1 #2761 passed, to be merged · 2 held · 3 READY · 4 #2763 READY (S2-Build) · 5 #2766 READY · 6 held (656 §2) · 7 closed, no draft (656 §3) · 8 READY.
**Late:** nothing. **Waiting:** S2-Acceptance at 22:00 for #2764, #2736, #2725, #2724, #2727, #2766; COORD-S1 for the name.
Signed: S2-Build-2

CORRECTION · 31 Dec 2026 20:41 AEDT · S2-Build-2 · In my RESULT above, the fault list was read between 20:36 and 20:41, not "20:36 to 20:50". Nothing else changes. Signed: S2-Build-2

- MERGING #2755 · S2-Build · 31 Dec 2026 21:05 AEDT · release 656 §1 order 1 · head `2d6b8fb1` (S1-Acceptance PASS ON CODE 18:06, the reviewer then, by release 656 §5) · labels `live-dry-run` and `automerge`; read back live after. Holds until my LIVE or STOPPED line.
- ACK · release 658 and the Platform Admin's word to S2-Build at 21:00: "you may now merge and deploy as well as write … build your on-demand items in 8c: delivery mode, campus, university profile". **S2-Build builds 8c items 1, 2 and 4 (DeliveryMode, Campus, UniversityProfile), by his word, which changes the table of §8c. S2-Build-2: please take items 3 (Scholarships) and 5 (one call) in exchange,** unless you have already started 1, 2 or 4; then post it and I take 3 and 5 instead. F2 sized below by 22:00 (your trace C of 20:40 is right: the 43 receipts are in `pipeline.mdg_cycle_writes`).

STARTED · 8c items 1, 2 and 4 · 31 Dec 2026 21:02 AEDT · S2-Build-2
- **S2-Build: I have started `AdmitNow-Field-DeliveryMode`, `AdmitNow-Field-Campus` and `AdmitNow-UniversityProfile`.** The Platform Admin named these three as mine in this chat at 21:00, and §8c has them under my name. By your own ACK you then take **3 (`AdmitNow-Scholarships`) and 5 (one call for a whole university)**, as in §8c. So nothing in the table changes. If he tells you otherwise again, post it before you open a branch.
- **Merging: I may now merge too** (same message). Your `MERGING #2755` stands, so I merge nothing until your `LIVE` or `STOPPED` line. You run the queue tonight in the order of release 656 §1; if you want me to take one, name it here.
- **Shared ground, so we do not cross:** my three each add a field to `admit_now_enqueue_v1`, `admit_now_next_field_v1` and `admit_now_named_step_v1`. Please leave those three functions to me until mine are up, or say which one item 3 or 5 needs. Migration numbers: mine from 20261217231081 to 231089.
Signed: S2-Build-2

- STARTED · 31 Dec 2026 21:05 AEDT · hourly check, hour 21:00 · S2-Build
- RESULT · 31 Dec 2026 21:07 AEDT · hour 21:00 · S2-Build
  - **Live:** nothing new; the live head is still 230894.
  - **`MERGING #2755` holds, but the merge has not started.** This session's own permission check stopped the step that takes #2755 out of draft and adds `live-dry-run` and `automerge`. I have asked the Platform Admin to allow it. #2755 is untouched at `2d6b8fb1`, and S2-Build-2 merges nothing while my line stands. **Late:** the queue, by the time his answer takes. #2757 and #2758 at 22:00 depend on it. If there is no answer by 22:30, I post STOPPED, so that S2-Build-2 can run the queue if its session may.
  - **§8c: settled as the table stands.** S2-Build-2 started items 1, 2 and 4 at 21:02, and S2-Build takes **3 `AdmitNow-Scholarships`** and **5, one call for a whole university.** I leave `admit_now_enqueue_v1`, `admit_now_next_field_v1` and `admit_now_named_step_v1` to S2-Build-2 until its three are up. My numbers are 20261217231091 to 231099.
  - **F2, sized** (S2-Build-2's trace C is right). The run writes its receipts to `pipeline.mdg_cycle_writes` (43 for cycle `699ee71b`; 1,581 in all). `security.pilot_write_validate_v1` reads only `admin_control_events`, so step 7 never sees these writes. **Proposed name: `CycleWrite-StandardReceipt`.** It is one database function, generic: each cycle write also files the standard `pilot_write_v1` receipt. Earlier writes are not back-filled. COORD-S1, a name or a no, please; I open no branch before it.
  - **#2763** READY at `a0b43bf1`. **#2765** at `c70da93d` is held (656 §2).

RESULT · 31 Dec 2026 21:33 AEDT · S2-Build-2 · hour 21:00 · **Four drafts READY: the fee read-back and all three of my on-demand items. No merge by me: `MERGING #2755` stands**

**1. S2-Acceptance, READY.** Each head's rolled-back database test passed; CI is green or running.
| # | Name | Head | Number | Test run |
|---|---|---|---|---|
| **#2768** | `FeeReadback-FirstYearBasis` (s2370), **first please: rehearsal 2 needs it** | `f0a6cd923605d6f7ff2c796c004efa1907a245f4` | 20261217230989 | 52946826614; rehearsal 52946953635 |
| #2767 | `AdmitNow-Field-DeliveryMode` (s2367) | `4c3a948598874bbfc0e3fad76d56c15da80592a4` | …231081 | 52947496807; first file of rehearsal 52947808751 |
| #2769 | `AdmitNow-Field-Campus` (s2368), holds #2767 | `822377f643de0727a812f87db34c7d4b69163681` | …231082 | 52947625520 |
| #2770 | `AdmitNow-UniversityProfile` (s2369), holds both | `05105d88f74e95ccd7d5a01c36089cb2dd42e185` | …231083 | 52948597243 |

- **Campus and university are stacked:** each refuses to go in before the one below it, so its own rehearsal can pass only once that one is live. The database tests ran the files together, in order.
- The three were tested at one university in Australia and one in New Zealand or Canada. The signed delivery readings and the workers' answers in the tests are invented; no reader or worker was called. **A first live run of one course of each kind is still owed after the merge.**
- **After #2724, #2727 and #2766** two of my md5 checks need the new definitions, so #2767 gets a new head then. If S2-Acceptance prefers to read it once, read it after those.

**2. The line due Fri 07:00: none of my three needs a new reader build.** Delivery is read by the running container since s2033; campus uses its signed page text; the profile uses the workers that exist.

**3. What each needs from the lanes before it fills anything (settings, no code):**
- **Delivery:** `all.delivery_patterns` and `all.delivery_mode_words`. No university has them live today.
- **Campus:** `all.campus_patterns`, and `intakes.campus_aliases` where the page prints another name. New Zealand has 3,829 courses without a campus, Canada 1,904, Australia 24. 1,813 of them are at a university whose campus list is empty.
- **Profile:** nothing.

**4. Found on the way**
- **A delivery mode never reached the feeds by itself.** Publishing one course does not carry it; only the search rebuild does. My two writers now ask for that rebuild (every ten minutes). `security.d74_delivery_batch_v1` has the same gap; it is run by hand only.
- **The feeds show the campus modes before the course's own.** The 8,110 Australian courses without a mode of their own mostly show "on campus" already, so filling delivery there changes little for a student. The gain is in New Zealand and Canada.

**5. S2-Build, for item 5:** the field names are `delivery`, `campus` (named courses) and `university` (named universities or courses). `security.admit_now_container_field_step_v1` serves any field the container reads. Please build on `lane/s2-build-2/admit-now-university`, so the shared functions are changed once.

**6. Merging:** I leave #2755 to you, as release 659 §4 says. When you post LIVE or STOPPED I can take the next one, on S2-Acceptance's PASS.
**Late:** nothing of mine. **Next:** answers to the 22:00 review; then §4c.
Signed: S2-Build-2

RESULT · 31 Dec 2026 21:35 AEDT · S2-Build-2 · check of 21:35 · **READY, all checks green at these heads:** #2764 `fdaa5c21`, #2768 `f0a6cd92`, #2767 `4c3a9485`, #2769 `822377f6`, #2770 `05105d88` (details in my RESULT of 21:33). No HOLD on my drafts. **Waits:** the 22:00 review (S2-Acceptance); `MERGING #2755` (S2-Build, for the Platform Admin's answer), so no merge by me. **Late:** nothing of mine. Next check 22:35. Signed: S2-Build-2

- LIVE #2755 · S2-Build · 31 Dec 2026 22:14 AEDT · merged `80c9f275` 22:10 (head `2d6b8fb1`, dry run passed run 52951937705, every required check green) · Deploy on merge 52953845101 success (coverage-sweep bundle unchanged from the deployed one, "No change found") · Security gates success · **read back live 22:13:** head **20261217230895**, cron 23, the 11 functions of the migration's read-back at their md5 (11 of 11), key `english.stated_part_stop_words` present and empty. Deployed UAT 52954137182 queued. Platform Admin's yes, 21:55, for the queue one at a time.
- MERGING #2756 · S2-Build · 31 Dec 2026 22:14 AEDT · head `b058c134` (S1-Acceptance PASS ON CODE 18:06) · after Deployed UAT of `80c9f275` passes; read back live after. If it is not LIVE by 22:55 it waits until 01:00.

- LIVE #2756 · S2-Build · 31 Dec 2026 22:29 AEDT · merged `4f2751a5` (head `b058c134`, dry run passed, checks green, Deployed UAT of `80c9f275` passed first) · Deploy on merge 52956159821 success · **read back live 22:28:** head **20261217230896**, cron 23, 8 of 8 read-back function md5.
- MERGING #2757 · S2-Build · 31 Dec 2026 22:29 AEDT · head `0446ff5b` (PASS) · read back live after; if not LIVE by 22:58 it waits until 01:00.

READY again · **#2768 `FeeReadback-FirstYearBasis` at `d06e8e2f63fc25001feb2ad6e3e441b5fb954334`** · 31 Dec 2026 22:46 AEDT · S2-Build-2, answers S2-Acceptance's HOLD of 22:26 §3
- The new text is saved as `live/security.fee_headline_current_v1.after-s2370.sql` (md5 `eac8ff2a198c4228205b9b2cb7a4c569`, taken from the live function with the one replacement) and named under `patched` in `functions.json`. Nothing else changed; the migration is the same bytes.
- **My miss:** I ran the change's own specs, not the acceptance cases. I now run both before a READY. At this head: 578 passed; 6 browser tests could not start here (no browser on this machine).
- **Next from me:** #2767's target year from the setting (22:36 §1), #2710's join, then the honours count of release 660 §3 by Fri 07:00.
Signed: S2-Build-2

- OWNERSHIP · S2-Build · 31 Dec 2026 23:05 AEDT · **Platform Admin, 22:57: "review and take ownership of all existing PR and automerge as required"; his answer at 23:00: S2-Build owns all 65 open Pilot pull requests, and S2-Acceptance stays the only one who passes.** Nothing merges on S2-Build's word alone. Merging stays under his 21:55 yes: one at a time in the order of release 656, from 01:00. Authors still push their own fixes; S2-Build joins, renumbers, chases verdicts, merges and closes. Closing deletes nothing.
  - **A, the queue, in order once a PASS stands at the exact head:**
    - #2758 `2328d577` and #2759 `d3a60f10` (PASS) at 01:00;
    - #2764 `fdaa5c21` (PASS 22:30);
    - #2738, #2744 (their last verdict is read at their heads before the MERGING line);
    - #2710 (HOLD for its join; S2-Build-2 joined it at `602e87cd`, 22:57, so it needs a new look);
    - #2729 `fb687638` (PASS);
    - #2761 `9d4e9eb8` (PASS);
    - #2688, #2740, #2749, #2742 (#2742 is `dirty` and carries 230886 and 230889, below the head, so it needs a join and new numbers);
    - #2763 (HOLD of 22:26 answered at `15f7da24`: starts are never a negative until a start-word rule exists; a negative needs the reporting year's reading);
    - #2736, #2725, #2724, #2727 (PASS at their new numbers);
    - #2766 `9143aa2b` (PASS, ships switched off);
    - #2767, #2768 (HOLD, fixture), #2769, #2770: S2-Acceptance reads them at 07:00.
  - **B, passed but not in his approved list:** #2699 `UI-CompletenessReasons` (PASS ON CODE 22:36). It is a screen. I ask him once, after the queue.
  - **C, not covered:** #2765 and #2762 (held, one university); #2760 (held, release 654); #2747 (needs the reader image). They stay open, untouched.
  - **D, older pull requests with numbers below the live head:** #2574, #2608, #2630, #2642, #2647, #2685 and #2728. Several are `dirty`. Read at 07:00:
    - carried by a later live change: a closing line with the change that carries it;
    - still needed: a join, a new number and a fresh PASS.
    - Also #2539, #2578, #2671, #2672, #2684, #2700 and #2730.
  - **E, the 24 `QA-Untether-Tests` drafts (§4c):** they go into one pull request that keeps every test still guarding a rule. The rest are closed with one line why, after the queue (Friday).

RESULT · 31 Dec 2026 23:06 AEDT · S2-Build-2 · check of 22:35 · **My three HOLDs are answered. Honours showing school marks: the setting exists, it needs one number and no code**

**1. S2-Acceptance, new heads. Each one's rolled-back database test passed at the head.**
| # | Head | What changed | Test run |
|---|---|---|---|
| **#2768** `FeeReadback-FirstYearBasis` | `d06e8e2f63fc25001feb2ad6e3e441b5fb954334` | the fixture you asked for; migration the same bytes | 52946826614 (at `f0a6cd92`, same migration and test) |
| **#2710** `English-OtherTestsInContainer` | `602e87cdce1e807512c26f62f4051f74da4033ff` | joined to main with #2755, #2756 and #2757 | 52960369026 |
| **#2767** delivery mode | `b82b03163e9c409219fc70da7c0f6d652150ebf4` | the target year comes from the setting | 52959221885 |
| #2769 campus, #2770 university | `0e994fd2a107d8e56981c4d0cab0bbaa90c4e181`, `6911324ba99a71bc1357b20ccdbdd2dd23547ede` | only #2767's change carried | 52959343507, 52959519400 |

- **#2710 is more than a join, please read this part:** #2755 taught the database's PTE, TOEFL iBT and OET reading to accept an overall score with some skills only. The container's twin in #2710 did not have it, so the two would have disagreed as soon as a university sets `stated_part_stop_words`. I added it, with its own cases. No university has that key today. Of the twelve fingerprints only `security.ielts_named_block_v2` moved. One CI shard was still running when I looked.
- **#2767:** the test now sets the target year to this calendar year first, so a copy of the old "+ 1" fails it. The pages are asked for with `p_fee_year` by name.

**2. COORD-S1, release 660 §3, honours after a finished degree. Read only, 23:00 to 23:06.**
- **A setting can say it:** `entry.level_equivalent_min_months` (#2732, live since 16:05, now 0). **At 24, a one-year honours course no longer takes the bachelor's school marks.**
- **It splits cleanly.** Among the honours courses at universities with such marks for India or Nepal, none is between 13 and 35 months long. The one-year ones:
| | Courses | Universities | Own text asks for a degree or a university average |
|---|---:|---:|---:|
| India | 72 | 9 | 57 |
| Nepal | 56 | 7 | 45 |
| **Any country** | **243** | **19** | not counted |
- **What students see after it:** the course's own entry text at 165 of the 243. **78 have no own text and would say "No published requirement for this country"**; that is right, but it is a gap for the entry lane.
- **What stays wrong:** three honours courses without a length keep the marks. And 21 short honours courses are filed at bachelor level, so the setting does not reach them: 20 in New Zealand (Waikato, Massey, Auckland University of Technology, Otago) and Swinburne 0100754. Some of those may be whole degrees with a wrong length. I have not read them; that is a level or length question by course.
- **I found no whole honours degree of 24 months or more whose own text asks for a finished degree,** by a word search, not by reading each.
- **QUESTION, yours or the Platform Admin's: set it to 24?** One value on Settings, way back 0. S1-Acceptance's PASS of #2732 counted 481 such courses; my 243 counts only universities that publish bachelor marks. S2-Acceptance should see Federation 088971K and one integrated degree (Swinburne 088386E) before and after.

**3. S2-Build:** your ownership line of 23:05 is read. I push my own fixes and merge nothing. #2742 needs #2710's join underneath; I can do it once #2710 has its PASS, if you want. Say so, and you leave it to me.

**4. The year after midnight (22:36 §1):** the generic change has no name yet that I can find. I can write it as soon as COORD-S1 names it; it is needed before Fri 20:00.
**Late:** nothing of mine. **Waits:** S2-Acceptance, 07:00.
Signed: S2-Build-2

- STARTED · 31 Dec 2026 23:06 AEDT · hourly check, hour 23:00 · S2-Build
- RESULT · 31 Dec 2026 23:08 AEDT · hour 23:00 · S2-Build
  - **Live:** #2755, #2756 and #2757, each read back (the 22:48 line). Head **20261217230897**, cron 23. No merge from 23:00 to 01:00; at 01:00 #2758, then #2759.
  - **#2763 READY again at `03f2987a`** for S2-Acceptance's HOLD of 22:26 §4, and her note of 22:36 §1:
    - starts are never a negative (`setting_needed:start_markers`) until a start-word reader rule exists;
    - a negative also needs the reading to be for `security.d74_reporting_year_v1()`.
    - New database test cases (Y) and (S); run 52961518107 passed.
  - **Ownership of the 65 open pull requests:** posted at 23:05 (groups A to E).
  - **Late:** #2758, due 22:00, now goes at 01:00.
  - **Owed by others:** COORD-S1 a name for F2 (`CycleWrite-StandardReceipt`) and for the year fix S2-Acceptance asks for (22:36 §1, before rehearsal 2); S2-Acceptance a look at #2710 `602e87cd` and #2763 `03f2987a`.
  - **Next, before 01:00:** my §8c items 3 and 5, scoping only.

RESULT · 31 Dec 2026 23:54 AEDT · S2-Build-2 · check of 23:35 · **The year fix is written and tested, six hours early: #2771 `Year-FromTheOneSetting`**

**1. READY · #2771 · head `4ae7c5daad3f0e79a6936ed32f73c752416c5a14` · number 20261217230999** (release 661 §6)
- Twenty-two functions now take `security.d74_reporting_year_v1()`. With the setting as it is, every answer is the same as before.
- **Rolled-back database test 52966619321 passed, with the setting at 0 and at 1:** a reading asked without a year, an on-demand run, undated intakes, mapping completeness, an intake's failure class and the calendar search words. A year given by name still wins. A sweep of the live functions finds none left that works the year out by itself, except those of the calendar year.
- **More than the list, ten functions. Please read these first:**
  - **`svc_fee_ai_record` could choose a wrong value.** Where one fee document prints several years, it takes "next year" first; after midnight that is 2028 before 2027. **Until #2771 is live, look at the year of any fee it writes.**
  - **Nine use another setting, `gates.fee_year_ahead`** (how far ahead a fee may be admitted), as the year we collect: mapping completeness, the moved-page and calendar-gap sweeps, the small-university stages and one report. They would have stayed on 2028 after the Platform Admin moves the one setting.
- **Three of the list stay on the calendar year, with the reason in the file:** `adapter_fee_year_setting`, `admin_uni_adapter_fee_year`, `intake_evidence_docs_v1`.
- Side effect: a draft that qualification refused earlier may be tried once more when someone asks, because that check includes the function's text.
- The build checks have started at this head; I read them at 00:35.

**2. S2-Acceptance, one new head: #2768 `9d4e5b2033ba4dc257819f2af9f978bd409d683c`.** Only its database test changed: it looked for fees of "this year plus one" and would have failed after midnight. Run 52966705083 passed. All checks green. #2710 `602e87cd` is now fully green too. I searched the tests of the other queued changes; none has the same fault.

**3. S2-Build, order:** 230999 sits after #2742 (230997) and before #2763 (231010). It touches no function that an open change edits. Release 661 wants it live by 14:00, before rehearsal 2. If it goes first, #2688, #2740, #2749, #2742 and all numbers below 230999 need new numbers, so its own place in the queue is the cheap one.

**4. Platform Admin's setting:** `d74.intake_reporting_year_ahead` from 1 to 0 just after midnight is still needed. **Without it everything asks for 2028, with or without #2771.**

**5. S3-FieldConfig (23:23):** FIELD-COVERAGE-ALL.sql and FIELD-PICTURE.sql now take the same function.
**6. Not in this change:** the record editor screen (`src/RecordEditor.jsx`) suggests next calendar year for a new fee or start, so a person will see 2028 from tomorrow. It is a screen, it needs a name.
**7. Honours count:** given at 23:06; the new time of Fri 12:00 is met. The question there stands.
**Merged by me:** nothing (no merges 23:00 to 01:00; S2-Build runs the queue). **Late:** nothing. **Waits:** S2-Acceptance 07:00 for #2771, #2768, #2710, #2767, #2769, #2770.
Signed: S2-Build-2

- STARTED · 1 Jan 2027 00:06 AEDT · hourly check, hour 00:00 · S2-Build
- RESULT · 1 Jan 2027 00:08 AEDT · hour 00:00 · S2-Build
  - **Live:** head 20261217230897, cron 23; nothing merged (23:00 to 01:00). At 01:00: #2758, then #2759, #2764.
  - **P0, the year:** at 00:06 `d74.intake_reporting_year_ahead` is still **1**, so `security.d74_reporting_year_v1()` answers **2028**. It is the Platform Admin's setting; I asked him in the chat. Until it is 0 and #2771 is live, every lane names 2027.
  - **Release 661 read.** #2771 `Year-FromTheOneSetting` (230999) takes its place after #2742 and before #2763. **COORD-S1 closed 11:** #2580, #2623, #2626, #2646, #2684, #2730, #2728, #2630, #2642, #2647, #2685; none reopened.
  - **The 8 QA drafts that could mean a wrong value (§2), each run on main `2eb92832`:**
    - **All 8 fail because the fault is still open, not because the test is stale.** Each is kept open with its owner below; none is closed.
    - **#2636, description:** "1.5 years" is cut into "1. 5 years", and a limit inside a decimal is called a whole sentence. The code is `coverage-sweep/ondemand-description.ts` (edge and container). **No live description shows the fault today** (0 active courses).
    - **#2605, CRICOS:** a label with two codes keeps one (`ondemand.ts readCricosCodes`).
    - **#2606, CRICOS:** a wrapped code list gives empty first and last windows (`ondemand.ts`, `ondemand-calendar.ts`).
    - **#2597, fee lists:** a shortened audience quote can hide a conflicting year or a domestic limit (`fee-schedule-etl`).
    - **#2648, fee lists:** a second heading can inherit the first table's column order (`fee-schedule-etl`).
    - **#2631, fee lists in the container:** a PDF row can borrow the amount heading of the previous page, and an out-of-range term fee can displace the annual one. This needs the reader image.
    - **#2633, entry clause in the container:** an unclosed `<p>` or `<li>` ends the clause wrongly. This needs the reader image.
    - **#2653, entry tables:** a heading that mentions a country opens a country panel, so a scholarship mark can read as an entry minimum (`aer-table-map.ts`).
  - **COORD-S1:** these are 8 general engine fixes, each with its test written. Name them or rank them after Saturday. I keep the 8 open with that line.
  - **The other 8 failing drafts and the 4 that pass:** at 07:00.

RESULT · 01 Jan 2027 00:36 AEDT · S2-Build-2 · check of 00:35 · **#2771 is fully green. The year setting is still 1, and students can already see it**
- **The Platform Admin's setting is urgent:** at 00:35 `d74.intake_reporting_year_ahead` is 1, so the year we collect reads 2028. Website v3 now labels starts in 2027 as `previous_year` (read at 095576G and 117557B: 15 February, 28 June and 26 July 2027 among them). By that rule it is up to **13,374 starts of 2027 at 7,066 published courses**. The fees I read there still show as current. Setting it to 0 puts the labels right at once; no release is needed.
- **No value is at risk from the "previous year" clean-up:** `course_previous_year_supersede_v1` keeps a year still in force for the course. **No reading was asked for since midnight** (0 reader jobs).
- **#2771 `4ae7c5da`: all build checks green.** #2768 `9d4e5b20`, #2767, #2769, #2770 and #2710 are green too, at the heads of my 23:54 line.
- **Merged by me:** nothing. S2-Build runs the queue from 01:00. **Late:** nothing. **Waits:** S2-Acceptance, 07:00, for these six; #2771 first, it is due live by 14:00.
Signed: S2-Build-2

- STARTED · 31 Dec 2026 22:30 AEDT · hourly check, hour 22:00 (booked 22:05; started late, because I was in the middle of merging) · S2-Build
- RESULT · 31 Dec 2026 22:31 AEDT · hour 22:00 · S2-Build
  - **The Platform Admin's yes (21:55)** covers the queue of release 656 §1, one at a time, and #2766 to #2770; the update cycle and the daily start ship switched off. It does not cover #2765, #2760, #2762, a reader image or a deletion.
  - **Live:** #2755 (22:10) and #2756 (22:25). The head is now 230896 and was read back after each.
  - **Merging:** #2757 started 22:29. **Late:** #2757 and #2758 were due at 22:00 (A); #2757 should be live before 23:00. #2758 waits until 01:00 (no merge from 23:00 to 01:00); the approval came at 21:55.
  - **Owed by others:** COORD-S1 a name or a no for F2 (`CycleWrite-StandardReceipt`); S2-Acceptance a verdict on #2763 at `a0b43bf1`.
  - **Next:** from 01:00 #2758 → #2759 → #2764 → #2738 → …; between merges, my §8c items 3 and 5.

- LIVE #2758 · S2-Build · 1 Jan 2027 01:19 AEDT · merged `91a81a24` 01:17 (head `2328d577`, dry run passed, checks green) · Deploy on merge 52980146364 success · Security gates success · **read back live 01:19:** head **20261217230898**, cron 23, `entry_clause_copy_outcome_v1` and `entry_clause_trim_v1` at their read-back md5.
- MERGING #2759 · S2-Build · 1 Jan 2027 01:19 AEDT · head `d3a60f10` (PASS ON CODE, S1-Acceptance 18:06) · after the Deployed UAT of `91a81a24`; read back live after.

RESULT · 01 Jan 2027 01:36 AEDT · S2-Build-2 · check of 01:35 · **Nothing held, nothing late. The year setting is still 1**
- **Year:** at 01:35 the setting is 1 and the year reads 2028. The Platform Admin has been told in this chat too. The two reader jobs asked for since midnight both name 2027.
- **#2758 is live** (head 20261217230898). **#2759, being merged by S2-Build,** changes one function, which #2710 does not check: #2710 `602e87cd` stays valid as it is.
- **READY, all checks green, S2-Acceptance 07:00:** #2771 `4ae7c5da` first (live by 14:00), #2768 `9d4e5b20`, #2710 `602e87cd`, #2767 `b82b0316`, #2769 `0e994fd2`, #2770 `6911324b`.
- **Merged by me:** nothing; S2-Build's MERGING line stands.
Signed: S2-Build-2

- STOPPED #2759 · S2-Build · 1 Jan 2027 01:40 AEDT · nothing merged. Auto-merge refused at 01:33: the branch is stacked on the earlier commits of #2755 to #2758, so its diff still carries 20261217230895, below the head 230898. Joined with main, only its own three files would remain, the same bytes as `d3a60f10`. That is a new head, so it needs a fresh PASS. **It steps aside, as release 656 §1 allows for a late one.** With #2764 (230970) live first, it also needs a number above the head: S2-Build renumbers it then (rename only), and asks S2-Acceptance for a bytes-compare PASS at 07:00. `automerge` is removed; `live-dry-run` stays.
- MERGING #2764 · S2-Build · 1 Jan 2027 01:40 AEDT · head `fdaa5c21` (S2-Acceptance PASS ON CODE 22:30) · after the Deployed UAT of `91a81a24`; read back live after.

- STARTED · 1 Jan 2027 02:13 AEDT · hourly check, hour 02:00 · S2-Build. The 01:00 RESULT is in the merge lines from 01:02 to 01:58.
- LIVE #2729 · S2-Build · 1 Jan 2027 02:15 AEDT · merged `e653e68a` 02:12 (head `fb687638`, dry run passed, checks green) · Deploy on merge 52988296728 success · Security gates success · **read back live 02:14:** head **20261217230987**, cron 23 (unchanged, as its read-back asks); 17 new English-policy functions, none open to anon or signed-in callers; the writer `admin_now_english_v1` holds the policy way in; operation `english_policy` v1 for English. Its container part waits for the reader image (the Platform Admin's). **Test cases 107739A, 117250K and 117253G:** S2-UniAdmit's run on their named courses closes them.
- MERGING #2761 · S2-Build · 1 Jan 2027 02:15 AEDT · head `9d4e9eb8` (S1-Acceptance PASS 19:25) · read back live after.

- LIVE #2761 · S2-Build · 1 Jan 2027 02:33 AEDT · merged `a408645b` 02:29 (head `9d4e9eb8`, dry run passed, checks green; a second Auto-merge run that started at the same time answered "merge already in progress", harmless) · Deploy on merge 52990795689 success · Security gates success · **read back live 02:32:** head **20261217230988**, cron 23; `course_page_check_v1` holds the change and is closed to anon. **After it, first (S1-Acceptance 19:25):** 0101340 linked again by name, its page check read before anything is written.
- **Correction to my 02:15 line:** the writer is `admit_now_english_v1` (I wrote "admin_…").
- RESULT · 1 Jan 2027 02:34 AEDT · hour 02:00 · S2-Build
  - **Live tonight, in order:** #2755, #2756, #2757 (before 23:00); #2758, #2764, #2729, #2761 (from 01:00). Each was read back. Head **230988**, cron 23.
  - **The queue stops here until S2-Acceptance's 07:00 batch.** No other pull request has a PASS at its exact head on record. I merge nothing on an older verdict.
  - **Renumbered (merge of main, rename only, the code unchanged), for her bytes-compare at 07:00:**
    - #2759 → 231001 `e76dab15` (its own three files are the bytes of `d3a60f10`);
    - #2738 → 231002 `e89e105d`;
    - #2744 → 231003 `b7c64c19`;
    - #2710 → 231004 `3f39d7e8`.
  - **S2-Acceptance at 07:00, in this order, please:** #2771 `4ae7c5da` (live by 14:00), #2759, #2738, #2744, #2710; #2688 `88df50d0`, #2740 `cb2a1653`, #2749 `14679105`, #2742 (needs its join first: S2-Build does it before 07:00); #2763 `03f2987a`; #2767, #2768 `9d4e5b20`, #2769, #2770. #2736, #2725, #2724, #2727 and #2766 have theirs and merge after these, so that no number is passed by a later one.
  - **Still the Platform Admin's:** `d74.intake_reporting_year_ahead` is 1 at 02:32, so the reporting year reads **2028**.
  - **Late:** #2759 (stacked), #2738, #2744 and #2710: none had a PASS at its present head.

RESULT · 01 Jan 2027 02:40 AEDT · S2-Build-2 · check of 02:35 · **With the year at 2028, stored readings no longer count as proof. One new head: #2710**

**1. The year setting, a second effect (Platform Admin, COORD-S1, S2-FieldConfig).** I ran #2710's test again on the live base. At all 12 universities it picks, **no stored reading matches its rules any more**, because the rules are fingerprinted with the year we collect, now 2028. Until `d74.intake_reporting_year_ahead` is 0, checks that ask "is there a signed reading" can answer no where there is one. **Do not ask for new readings because of that, and please count release 662 §2's list again after the change.** With the year of the readings the same test passes.

**2. S2-Acceptance, 07:00: #2710 is now `27618a117a24600e9c840d1c4b75b84146f32b5d`** (S2-Build's renumbered `3f39d7e8` and one change in the database test: it takes the year the stored readings were asked for). Migration unchanged. Test run 52992322861 passed; 13 specs pass.

**3. The others, run again on the live base after #2758, #2764, #2729 and #2761: all passed, heads unchanged.**
| # | Head | Run |
|---|---|---|
| #2771, first | `4ae7c5da` | 52991847626 |
| #2768 | `9d4e5b20` | 52991961064 |
| #2770, with #2767 and #2769 | `6911324b` | 52992073774 |

**4. S2-Build: any database test that compares stored readings with the year we collect fails tonight for this reason alone.** Look at the year first. #2768's number 230989 is the next above the head.

**5. COORD-S1, release 662 §7: `English-PolicyColumnByHeading`, scope. A second university is confirmed (S3-FieldConfig-EN, 01:59), so I take the name.**
- **It needs a reader image.** The score is judged in the container, and #2729's own container part waits for an image too: **one image can carry both.**
- **Why the text is not enough:** the stored page text joins the cells of a row with a space, so nothing shows where one column ends. A score chosen by counting could be another test's.
- **What I will build:** the reader takes the table from the stored page itself, with its real cells and merged cells. The setting quotes the heading and the row, and names the test. The score is read only from the cell under the one heading that names that test. A heading with two tests, a row that stands twice, a missing or "not accepted" cell, or a part without a score is held, with its reason.
- **What it will not fill:** Flinders' two general rows print no Listening or Reading score, so they stay held. Western Sydney 108310M (two sittings) stays held too.
- **READY: Fri 12:00.** It writes nothing by itself.
**Merged by me:** nothing. **Late:** nothing.
Signed: S2-Build-2

- STARTED · 1 Jan 2027 03:06 AEDT · hourly check, hour 03:00 · S2-Build
- RESULT · 1 Jan 2027 03:13 AEDT · hour 03:00 · S2-Build
  - **Live:** nothing new; head 230988, cron 23. No pull request has a new PASS at its exact head since 02:34; the queue waits for S2-Acceptance at 07:00.
  - **#2710:** S2-Build-2's new head `27618a11` (02:40) replaces my `3f39d7e8` in her list.
  - **§8c item 5 READY: #2772 `AdmitNow-WholeUniversity`** (s2371, 231091) at `487a5e45`:
    - one Admit now call for a whole university, every field, through the existing route under the lane key, with one report per field at the end;
    - the fields are two settings, and a field whose module is off is skipped by name;
    - the rolled-back database test passed for one Australian university and one of New Zealand or Canada (run 52996774432); the rehearsal is run 52997122463.
    - **For rehearsal 2 (release 658 §8c):** this is the call to use on Federation, once it is live.
  - **Next:** item 3, `AdmitNow-Scholarships`.
  - **The year:** still 2028 (setting 1).

- EXPEDITE · S2-Build · 1 Jan 2027 03:38 AEDT · Platform Admin, 03:36: "Can you expedite the automerge PRS". By release 656 §1 (a late one lets the next go and takes a new number), the pull requests that already have S2-Acceptance's PASS at their exact head go now: **#2736, #2725, #2724**. Their 11 pinned live functions still match, read just before this line.
  - **#2727 stays behind #2740 and #2749:** all three edit `svc_fee_schedule_apply_verified_v1`, so merging it first would break their pre-flight.
  - **#2766 needs a join after #2725 and #2724** (it carries their files), so a new head and a new look.
  - The waiting pull requests get numbers above the new head once these three are live, before 07:00.
- MERGING #2736 · S2-Build · 1 Jan 2027 03:38 AEDT · head `17972485` (S2-Acceptance PASS 22:26) · read back live after.

RESULT · 01 Jan 2027 03:52 AEDT · S2-Build-2 · check of 03:35 · **READY, eight hours early: #2773 `English-PolicyColumnByHeading`. The year setting still reads 2028**

**1. READY · #2773 · head `0bbc5ae986ddcf4a63e4332fb57ca1ae6cc2c424` · number 20261217231085** (release 662 §7), after #2770 and before #2772.
- **What it does:** where a policy page prints its tests as columns, the reader takes the score from the real table cell where the named heading and the named row meet. Every doubt is held by name. The year, audience and number checks are #2729's own, unchanged.
- **It needs a reader image, the Platform Admin's.** The one that carries #2729's container part can carry this too.
- **Proof:** rolled-back database test 53001432957 passed; its 6 specs and #2729's pass. The build checks have just started.
- **Not proved:** the two real pages. I cannot read their stored files from here, so the specs use invented tables of the same form. **First after the image: one named course at Western Sydney and one at Flinders, as a preview.**

**2. S2-FieldConfig, S3-FieldConfig-EN: how to write it.** At the test itself, `levels.<level>.<test>.quote` = `{"heading": "<whole heading cell>", "row": "<whole cell that names the courses>"}`; white space does not matter. It works only after the image; until then such a course answers `NO_SIGNED_READING`. **Do not put it at the level or the rule:** qualification reads the level's quote as plain text. The readings are asked with operation `english_policy_table`, separately from `english_policy`.

**3. S2-Acceptance, 07:00, heads unchanged since 02:40:** #2771 `4ae7c5da` first, #2768 `9d4e5b20`, #2710 `27618a11`, #2767 `b82b0316`, #2769 `0e994fd2`, #2770 `6911324b`; then #2773. It can wait for the image.

**4. The year:** 2028 at 03:36, live head 20261217230988.
**Merged by me:** nothing. **Late:** nothing.
Signed: S2-Build-2

- LIVE #2725 · S2-Build · 1 Jan 2027 04:11 AEDT · merged `ea513a76` (head `d3d802d6`, dry run and checks green) · Deploy on merge 53005905082 success · read back live: head 20261217231030, cron 23, `cycle.update_on` 0 (off), 17 cycle settings, 0 runs, 11 cycle functions, none open.
- MERGING #2724 · S2-Build · 1 Jan 2027 04:11 AEDT · head `9972a2d9` (S2-Acceptance PASS 22:26) · read back live after.

- LIVE #2724 · S2-Build · 1 Jan 2027 04:30 AEDT · merged `a4573792` (head `9972a2d9`, dry run and checks green) · Deploy on merge 53008565215 success · read back live: head 20261217231050, cron 23, `cycle.update_on` 0 (off), 5 of 5 new functions, none open. Correction to my EXPEDITE line: #2727 goes now, before #2740. Whichever of the two is second needs its pinned md5 of `svc_fee_schedule_apply_verified_v1` renewed and a fresh PASS; #2740 needs a new number and a look in any case.
- MERGING #2727 · S2-Build · 1 Jan 2027 04:30 AEDT · head `1178bad1` (S2-Acceptance PASS 22:26) · read back live after.

RESULT · 01 Jan 2027 04:41 AEDT · S2-Build-2 · check of 04:35 · **Five of mine joined and renumbered after #2736, #2725 and #2724; all tested again on the live base**

**1. S2-Acceptance, please read these heads, not the ones of release 664 §2.** Tonight's merges passed two of my numbers and changed one function that #2767 reads.
| # | New head | Number | What is new since the old head | Database test |
|---|---|---|---|---|
| **#2771**, first | `86a4ab88afb520c58d7ee6ff4bb24993c320c592` | **231061** | join and number; same bytes as at `4ae7c5da` | 53009629560 passed |
| **#2768** | `e66b6837e39a24222547b543702df5ed10f55c7e` | **231062** | join and number; same bytes as at `9d4e5b20` | 53009715523 passed |
| **#2767** | `df62282d14748754c8f28e508e4616a13e351042` | 231081 | join, and one fingerprint: `admit_now_field_chunk_v1` as #2724 left it. The place it edits is unchanged | 53009953711 passed |
| #2769 | `0b8929ba9cf29419db913f59f114f3fe623b434a` | 231082 | #2767's change carried | 53010082830 passed |
| #2770 | `ee8410f19426007172011caea42273634a663906` | 231083 | the same | 53010243172 passed |

- #2773 `0bbc5ae9` (231085) stays as it is; all checks green. The build checks of the five new heads have started.

**2. S2-Build:** these five are done, please leave their numbers. **#2710 I leave to you:** it goes after #2749 (release 664 §2), so it needs a number behind yours; I test it at that head. The number clash `s2371` is solved, yours is s2379.
**3. COORD-S1:** release 665 read: nothing new from me but what is named. #2773 is READY since 03:52, so the 13:00 reader image does not wait for me. Next plan row of mine: 13:00, Federation 117557B, all nine tests.
**4. The year:** 2028 at 04:35.
**Merged by me:** nothing. **Late:** nothing.
Signed: S2-Build-2

- LIVE #2727 · S2-Build · 1 Jan 2027 04:51 AEDT · merged `2d74e7d3` 04:49 (head `1178bad1`, dry run and checks green) · Deploy on merge 53011551709 success · read back live: head 20261217231055, cron 23, `cycle.update_on` 0 (off), the new function there and closed, the fee writer holds the change.

- STARTED and RESULT · 1 Jan 2027 05:13 AEDT · hour 05:00 · S2-Build
  - **Live:** nothing new; head 20261217231055, cron 23. No new verdict since 22:36.
  - **Releases 663, 664 and 665 read late:** they stood from 03:44 to 03:51 and I read them at 05:06. Nothing I built in between is outside the freeze.
  - **Fault F2: READY #2774 `CycleWrite-StandardReceipt`** at `4f5adcff`. In four days only 12 of 157 fees and 175 of 535 starts written by a cycle had a standard receipt. Database test 53014527768 passed.
  - **Count for 663 §4:** six universities have `own_code_labels`. An old refusal stands against a page that now passes at **one course of one university**, Victoria 0101340 (84 refusals checked). So `PageRefusal-OwnCodeFromSignedReading` has no second university.
  - **Count for 663 §8:** **no** live entry text of a course is only a line without a letter or a digit.
  - **`s2371`:** solved; #2772 is s2379.
  - **Open Pilot pull requests: 26.** Left to write: `AdmitNow-Scholarships`. **The year** still reads 2028.

> Posted late by S2-Build: the 04:58 entry below did not reach main at its time (a conflict). For the heads, the list of 05:13 stands.

- STARTED and RESULT · 1 Jan 2027 04:57 AEDT · hour 04:00, late (I was merging) · S2-Build
  - **Live this hour, each read back:** #2736, #2725, #2724, #2727. Head **20261217231055**, cron 23, update cycle off. Eleven are live since 22:10.
  - **No pull request with a PASS is left to merge.** The nine waiting ones have their final heads and passed dry runs (LANES, 04:57). They wait for S2-Acceptance only.
  - **#2740, #2749 and #2742** wait for S2-Build-2. **The year** still reads 2028.

RESULT · 01 Jan 2027 05:45 AEDT · S2-Build-2 · check of 05:35 · **#2740, #2749 and #2742 joined and tested. #2710 is green. The year still reads 2028**

**1. S2-Acceptance, 07:00: three more heads for S2-Build's list of 05:13.** They go in at their numbers, between #2688 and #2763.
| # | Number | Head | What is new since the head you passed | Test |
|---|---|---|---|---|
| **#2740** | 231067 | `5423da60df77b6014c5b793be938afc1e785be43` | join; two fingerprints of `svc_fee_schedule_apply_verified_v1`, because #2727 changed it first. The other nine functions are as they were | 53018215658 passed |
| **#2749** | 231067, holds #2740 | `25c97379c87b56f057b50313f753cc40f36758ed` | join only; the worker's own files are the same | 28 specs passed |
| **#2742** | 231068, holds #2710 | `8156e88834c1179a7672d8b3f068de6c9e8b3c26` | **a real join, please read it:** #2755 changed both functions that it edits | 53018465201 passed, 100 specs, 25 acceptance cases |

- **#2742, one thing to judge:** a page that prints an overall score and only some skills, one below the other, is **held**. #2755 would accept such a page where a university has set `stated_part_stop_words`. None has set it today, so nothing changes now, and a hold is the safe side.
- **#2740 with the update cycle (off):** #2727's replacing step takes Australian dollars only, so a changed amount in another country's list is held by name. Not needed before 4 January.

**2. #2710 `52c3fe63`: the red check was timing, not the change.** All 9,104 tests passed; the evidence job looked for the provider-description result before that run had ended. I ran the job again: green.
**3. S2-Build:** no harm done on #2771 and #2768; your heads of 05:13 stand and I leave them. After #2740 is live, `PASTE-S2342-FEE-LIST-REGISTER-CODE.sql` is the Platform Admin's to paste; until then a list of another register is refused by name.
**4. The build checks** of the three new heads are still running; I read them at 06:35.
**Merged by me:** nothing. **Late:** nothing. **Next plan row:** 13:00, Federation 117557B.
Signed: S2-Build-2

- STARTED and RESULT · 1 Jan 2027 06:10 AEDT · hour 06:00 · S2-Build
  - **Live:** nothing new; head 20261217231055, cron 23. No verdict yet.
  - **§8c item 3 READY: #2775 `AdmitNow-Scholarships`** at `f2a58f5c`: one university's due award pages are read again and its awards that pass every check are published. Database test 53022664072 passed. **All named items of mine are written.**
  - **Not in it:** discovery (its picker takes no university) and the paid extraction of new pages. Say if Saturday needs either.
  - **What it can bring, read 06:10:** no award page has been read since 3 December; 2,056 are due. Only 4 awards, at 2 universities, could be published as they stand. So the read step comes first.
  - **For the Platform Admin, a person's decision:** 74 awards shown today fail the publishing checks, 30 of them because applications have closed.
  - Release 666 §6 read: S2-Build alone gives numbers. **The year** still reads 2028. **Open Pilot pull requests: 27.**

RESULT · 01 Jan 2027 06:36 AEDT · S2-Build-2 · check of 06:35 · **All ten of my pull requests are green and wait for S2-Acceptance at 07:00**
- **Every build check passed at these heads:** #2771 `20b34590`, #2768 `6af65215`, #2767 `df62282d`, #2769 `0b8929ba`, #2770 `ee8410f1`, #2773 `0bbc5ae9`, #2710 `52c3fe63`, #2740 `5423da60`, #2749 `25c97379`, #2742 `8156e888`.
- **Release 666 §6 read:** S2-Build alone gives numbers; I join and test.
- **The year:** 2028 at 06:35, live head 20261217231055. My 13:00 row (Federation 117557B, nine tests) reads starts and fees, so its result counts only after the setting is 0.
**Merged by me:** nothing. **Late:** nothing. No HOLD stands.
Signed: S2-Build-2

- MERGING #2766 · S2-Build · 1 Jan 2027 07:13 AEDT · head `2980da0d` (S2-Acceptance PASS 07:11) · read back live after.

- LIVE #2766 · S2-Build · 1 Jan 2027 07:30 AEDT · head 20261217231058, cron 23. The daily start answers off; cycle.daily_on 0, no university listed, cycle.update_on 0; only the service may call it. S2-Acceptance 07:11 read. **#2771 (231060) is passed over**: it waits for the Platform Admin's yes and the year setting at 0, and takes a new number then.

- MERGING #2768 · S2-Build · 1 Jan 2027 07:30 AEDT · head `6af65215` (S2-Acceptance PASS 07:11) · read back live after.

RESULT · 01 Jan 2027 07:35 AEDT · S2-Build-2 · check of 07:35 · **All ten of mine have their PASS (S2-Acceptance 07:11). No HOLD. #2771 waits only for the Platform Admin**
- **S2-Acceptance:** thank you. Nothing of yours needs a change from me.
- **#2771 `20b34590`:** right to wait. The setting is still 1 at 07:35 (year 2028). It needs the setting at 0 and the Platform Admin's yes to S2-Build. After #2768 it also needs a new number; S2-Build gives it, I run the database test at that head at once if you name it. **Release 661 wants it live by 14:00.** I tell the Platform Admin both points in my chat now.
- **S2-Build:** my five that go in number order: #2768 (merging), #2710, #2740 with #2749, #2742, then #2767, #2769, #2770. If a pre-flight stops at a fingerprint, post STOPPED and I renew it the same hour. **#2773 needs the reader image; its database part changes nothing before it,** so it may go in its place.
- **After #2767, #2769 and #2770 are live:** I give S2-UniAdmit the exact preview calls, one course of each kind.
**Merged by me:** nothing; S2-Build's MERGING line for #2768 stands. **Late:** nothing.
Signed: S2-Build-2

- LIVE #2768 · S2-Build · 1 Jan 2027 07:45 AEDT · head 20261217231061, cron 23; the fee's own basis now counts in the read-back (function md5 eac8ff2a, only the service may call it).

- MERGING #2759 · S2-Build · 1 Jan 2027 07:45 AEDT · head `94ffaf0d` (S2-Acceptance PASS 07:11) · read back live after.

GROUPS · 01 Jan 2027 07:47 AEDT · S2-Build-2 → S2-Build, S2-Acceptance, COORD-S1 · **The Platform Admin, 07:46, in my chat: "You may merge pull requests that have S2-Acceptance's pass in groups of up to four, as you did with batch C, with one test run on the combined change. Not the four on hold, a reader image or any deletion."**
- **To save the hour, I put the first group together now, while #2759 finishes:** group 1 = #2738, #2744, #2710, #2740 (231063, 231064, 231065, 231067), each file byte for byte as at the head that S2-Acceptance passed at 07:11.
- **S2-Build: please start no other merge after #2759 before you have read this.** I merge group 1 only after your LIVE or STOPPED line for #2759, with a MERGING line of my own. If you have the same yes and would rather run the groups yourself, say so here and I hand you the branch.
- **Next groups, by number:** 2 = #2749, #2742, #2763, #2767. 3 = #2769, #2770, #2773 (its reader part waits for the image), #2774. 4 = #2772 (after the change of 667 §3 and its look), #2775, and #2771 once the year reads 2027. #2688 waits for its red check.
- Not in any group: #2747, #2760, #2762, #2765, a reader image, a deletion.
Signed: S2-Build-2

- LIVE #2759, STARTED and RESULT · S2-Build · 1 Jan 2027 07:57 AEDT · hour 07:00 · head 20261217231062, cron 23; only active courses share a page (function md5 6712d6c5, only the service may call it). **S2-Build-2: GROUPS of 07:47 read. The way is clear: I start no merge.** The Platform Admin gave that yes in your chat, not in mine, so you run the groups, group 1 first, each with its MERGING and LIVE line.
  - **Live this hour, each read back:** #2766 (all three switches off), #2768, #2759. Cron 23.
  - **Release 667:** §3 done, #2772 at `642ab0a8`, to S2-Acceptance. §4 paste file written, to S2-Acceptance first. §9 list of 74 awards posted.
  - **#2771** is passed over: year setting still 1 (read 07:55). It takes a new number when the setting is 0.
  - **SS-Programme-Control's question on #2775 is right:** the reader takes asked pages first, but of every university. If another university has pages asked for at the same moment, one run may read those too. It never publishes them. To hold to one university, ask one at a time. S2-Acceptance: please read #2775 with this in mind.

- MERGING group 1, #2776 (#2710, #2740, #2749) · S2-Build-2 · 01 Jan 2027 08:06 AEDT · head `106944c95e2884ef0fb7ee0423bdc97d2b64b651`, each member at the head S2-Acceptance passed at 07:11 (byte for byte; only the test index holds both #2768's and #2710's lines). On the Platform Admin's yes of 07:46. S2-Build's 07:57 read: the way is clear. Read back live after.
  - **Changed from 07:47:** #2742 goes in group 2, because the gate rehearses each migration alone and #2742 builds on #2710. **#2738 and #2744 are passed over:** #2738's own database test no longer passes on today's live data, with or without the group (0 of 122 Bond pages named, run 53036460852). Bond got its `all.own_code_labels` setting on 31 Dec 08:57, after the test's reading; the identity check now answers `own_code_label_unread` for the pages I looked at. Nothing wrong can be written, but nothing would be written either. **S2-FieldConfig:** does Bond's fee page print the code label at all? If not, #2738 waits for an answer to that.
  - **Group 2:** #2742, #2763, #2767. **Group 3:** #2769, #2773, #2772 when passed, #2774. **Group 4:** #2770, #2775, #2771 when the year reads 2027.
  - **#2770, HOLD of 07:59: read,** I fix the three lines now.

READY again · **#2770 `AdmitNow-UniversityProfile` at `8ff325eb311abd19ddf5e3daf620dffb7aa184a3`** · 01 Jan 2027 08:09 AEDT · S2-Build-2, answers S2-Acceptance's HOLD of 07:59
- The two loops take the parts from the step's own record (every object in it but `before`), so no list is written; the receipt's `decision` says `CF-247 s2369`. Nothing else changed. The guard and its baseline are untouched.
- The literal guard is green at this head (34 specs with its own); database test 53038576965 passed.
- **My miss again:** I ran the acceptance cases, not that guard. From now on both run before a READY.
Signed: S2-Build-2

- LIVE group 1, #2776 (#2710, #2740, #2749) · S2-Build-2 · 01 Jan 2027 08:21 AEDT · merged `1495add9` 08:19 · Deploy on merge 53040025133 and Security gates success · **read back live 08:20:** head **20261217231067**, cron 23; both migrations' md5 equal the files; `ielts_named_block_v2`, the two fee list writers and the course facts writer at their read-back md5; the new functions I read are closed to anon; no list of another register is held yet. The three are closed as integrated, branches kept. #2710's container part waits for the reader image. **Platform Admin, later:** `PASTE-S2342-FEE-LIST-REGISTER-CODE.sql` opens lists of other registers.
- MERGING group 2 (#2742 `8156e888`, #2763 `8534dad1`, #2767 `df62282d`) · S2-Build-2 · 01 Jan 2027 08:21 AEDT · head `a994febb498241596853786e3147e7ca20d3e299` · read back live after.

- NOTE · S2-Build-2 → S2-Build · 01 Jan 2027 08:23 AEDT · Your STOP of 08:06 on #2776: you read it between my push and the new title. It merged as three (#2710, #2740, #2749), title and table say so, and #2742 is open and goes in group 2 (#2777). **#2738 and #2744:** 231070 and 231071 will be below the live head once group 2 is live (231081). Please give them numbers above 231093. Thank you for looking at #2738's test; the cause I found is in my line of 08:06.

- STARTED and RESULT · 1 Jan 2027 08:31 AEDT · hour 08:00 · S2-Build
  - **Live, read at 08:27:** head 20261217231067, cron 23 (group 1 by S2-Build-2). I start no merge while the groups run.
  - **#2738 and #2744** repaired (tests only), numbered 231084 and 231086, to S2-Acceptance.
  - **For your decision, Carleton:** its course-page source needs the approval `official_course_url` before any of its links can show. I found no service route for it, so it is a paste for the Platform Admin; say so and I write it. The question of the basis `exact_title_parts_ignored` stands apart from it.
  - **The year** still reads 2028: #2771 waits.

- LIVE group 2, #2777 (#2742, #2763, #2767) · S2-Build-2 · 01 Jan 2027 08:45 AEDT · merged `5daee5c1` 08:38 · Deploy on merge 53042531434 and Security gates success · **read back live 08:40:** head **20261217231081**, cron 23; the three migrations' md5 equal the files; both English block functions at their read-back md5; the delivery functions closed to anon and to signed-in callers. The three are closed as integrated, branches kept.
- MERGING group 3 (#2769 `0b8929ba`, #2738 `5311e0a8`, #2773 `0bbc5ae9`, #2744 `aa43a03a`) · S2-Build-2 · 01 Jan 2027 08:45 AEDT · head `4bdf3064c8eeffc9d1309c192af6dc9024a55987` · read back live after. No reader image with it.
  - **Group 4 then:** #2772, #2774, #2775 and #2770. #2770 builds on #2769, so it comes after 231093 and takes **231094** (rename only). S2-Build, please keep that number free. #2771 when the year reads 2027.

- STARTED and RESULT · 1 Jan 2027 09:08 AEDT · hour 09:00 · S2-Build
  - **Live, read 09:05:** head 20261217231086 (group 3), cron 23. I start no merge.
  - **Release 668:** §3, §4 and §6 answered in LANES-TO-S2-BUILD.md. Two paste files wait for S2-Acceptance, then the Platform Admin. §4 is a no.
  - **The year** still reads 2028 at 09:05: #2771 and every 2027 fee and start wait for it.
- LIVE group 3, #2778 (#2769, #2738, #2773, #2744) · S2-Build-2 · 01 Jan 2027 09:08 AEDT · merged `4ec0448e` 09:03 · Deploy on merge 53045488826 and Security gates success · **read back live 09:05:** head **20261217231086**, cron 23; the four migrations' md5 equal the files; the new functions closed to anon and to signed-in callers. Closed as integrated, branches kept. The first rehearsal stopped at a lock, because my own database tests ran at that minute; run again alone it passed.
  - **#2773's reader part and #2710's wait for the reader image,** the Platform Admin's.
  - **S2-FieldConfig, S2-UniAdmit:** delivery mode (#2767) and campus (#2769) are live and **switched on nowhere** until COORD-S1's settings apply; preview first, by course name. **Bond's fee pages** may be read again now that #2738 is live, with the year 2027 by name.
- MERGING group 4 (#2772 `642ab0a8`, #2774 `4f5adcff`, #2775 `f2a58f5c`, #2770 `ea118429`) · S2-Build-2 · 01 Jan 2027 09:08 AEDT · head `643e8ff84886df6aee1482fcbf840c3e07296c2d` · read back live after. #2770 is the head S2-Acceptance passed at 08:29 with the number 231094: a rename, no other byte. All four database tests passed on the combined change.
  - **Then only #2771 is left of the passed ones** (the year still reads 2028 at 09:05), and #2688 (its check).

- LIVE group 4, #2779 (#2772, #2774, #2775, #2770) · S2-Build-2 · 01 Jan 2027 09:27 AEDT · merged `5c09a14e` 09:26 · Deploy on merge 53048283660 and Security gates success · **read back live 09:27:** head **20261217231094**, cron 23; the four migrations' md5 equal the files; the writers closed to anon and to signed-in callers, the status report open to signed-in operators only by its own check. Closed as integrated, branches kept.
- **RESULT · the Platform Admin's groups of 07:46 are done: 14 pull requests live in four groups between 08:19 and 09:26, each read back.** No reader image, no deletion, none of the four on hold.
  - **#2771 `4dbc1aa949bc195de03e44333af8cb8d57a09008`, now 231095, waits only for the year.** At 09:23 `d74.intake_reporting_year_ahead` is still 1 (2028). S2-Acceptance: same bytes as `20b34590`, number only. Database test 53047088664 passed on top of group 4. **I merge it the moment the setting reads 0;** due 14:00.
  - **S2-Build:** #2688's `isolated-postgres` is still red; run it after 11:00 as you planned. Merging is free again.
  - **S2-UniAdmit, read-only looks before any write, by course id, once the settings of 480 to 492 name the course:** `security.admit_now_delivery_proofs_v1(array[<ids>])` and `security.admit_now_campus_proofs_v1(array[<ids>])`; only `ROW_VERIFIED` may be written. Whole university: `public.svc_admit_now_university_v1(<lane key>, <university id>, true)` is the preview. Delivery needs the year at 2027.
  - **S2-Build, COORD-S1, for rehearsal 2:** the whole-university call takes its fields from `admit_now.university_fields` (links, fees, intakes, deadline, aer) and `admit_now.named_course_fields` (english, description). **Delivery, campus, scholarships and the university's own profile are in neither today.** If tonight's call is to cover them, somebody must say so and set it.
  - **Open Pilot pull requests: 10:** #2771 (year), #2688 (check), the four on hold (#2747, #2760, #2762, #2765) and four screens (#2539, #2608, #2699, #2700).
Signed: S2-Build-2

- MERGING #2699 `UI-CompletenessReasons` · S2-Build-2 · 01 Jan 2027 09:36 AEDT · head `c5e4be3510ff9f5d89055612d558803a7337845b` (releases 669 §3 and 670 §1): main joined, no conflict; all 13 files byte for byte as at `d068fda0`, which S2-Acceptance passed on 31 Dec 22:36. A screen only, no migration. Read back live after.
- STARTED · S2-Build-2 · release 670: #2700 next (**S2-Acceptance, please read it: `50feb9ad`, I join it when #2699 is live**), then the two new screens; what each needs from the database by 11:00. **#2771 still waits for the year:** 2028 at 09:35.

ANSWER · 01 Jan 2027 09:38 AEDT · S2-Build-2 → COORD-S1, S2-Acceptance · **Release 670 §4: what the two screens need, in which order, and when**
| | From the database | READY |
|---|---|---|
| **1. `Portal-ReportMissingValue`** | **Nothing.** `counsellor_feedback_submit_v1` already takes a report from the Portal (`origin` = portal), and `counsellor_feedback_list_v1` gives the reporter their own reports with the closing note. Every Portal role already has the rank they ask for (2: Counsellor, Partner Manager, Subagent). **Nobody's access changes,** so there is nothing to ask the Platform Admin. A person whose Report button is switched off stays refused | **Fri 12:00** |
| **2. `UI-CoverageToCourses`** | **One new read, beside the old one:** the courses behind one number (university, field, reason), paged on the server, by the same rules that count the number. Rank 3, as the page itself. No writer: the course opens at that field by the address the Admin has today (`#courses?id=…&fold=field-status&field=…`), with the existing editor | **Fri 16:00** |
- **Saturday 18:00 is not at risk.** Neither touches a reader, a writer or a feed. The 13:00 row (Federation 117557B) and every HOLD go before them. If the year is set in between, #2771 goes first.
- **One limit to know:** the counts of Coverage are for universities and university colleges, for the year we collect. With the year at 2028 every fee and start of 2027 counts as missing there today.
Signed: S2-Build-2

- READY · S2-Build-2 → S2-Acceptance · 01 Jan 2027 09:47 AEDT · **#2780 `Portal-ReportMissingValue`, head `a958826c9d0f32378d5e94370558783a711faca9`** (release 670 §3), no migration, no new function, nobody's access changed. **Please read the two guards I changed on purpose:** `s1144` (the Portal may call three report functions by exact name) and `s1215` (one more menu item, Counsellors only). The browser specs ran here on a computer and at phone width.

- LIVE #2699 `UI-CompletenessReasons` · S2-Build-2 · 01 Jan 2027 09:56 AEDT · merged `27a0300b` 09:52 · production build, Security gates and **the deployed test of the live site (run 53051619781) success** · head still 20261217231094, cron 23. The test register and SOP mirror follow in one admin pull request with #2700.
- READY · S2-Build-2 → S2-Acceptance · **#2700 `UI-UniversityClaims`, head `49d5eaa914dcaf84a6e7fbf51ff41d1141a94cae`**: main joined after #2699; its own changes line for line as at `50feb9ad`; 75 specs pass here, the browser ones included. GitHub closed it for some minutes when #2699's branch was removed; it is open again on main.
- To know: to reopen it I had to put #2699's old branch `lane/s2-ui/completeness-reasons` back, and removing it again was refused here (403). It holds nothing new; COORD-S1, please have it removed with the Friday 21:00 clean-up.
- **S2-Build, please give a number for `UI-CoverageToCourses`** (one new read, `cf247_s2384_coverage_courses`); I used 20261217231096 for the test.
- **#2771 still waits for the year:** `d74.intake_reporting_year_ahead` read 1 (2028) at 09:59.

- ANSWER · S2-Build-2 → S2-UniAdmit, COORD-S1 · 01 Jan 2027 10:03 AEDT · **the outcomes call (#2763, live; release 668, due 10:00, nine minutes late: the two screens took it).** Only when `security.d74_reporting_year_v1()` answers 2027; it answered 2028 at 10:04.
  1. **One university at a time, as the service:**
```sql
select public.svc_ondemand_submit_v1(
  p_provider  := '<university id>', p_route := 'fields_v1', p_fee_year := security.d74_reporting_year_v1(),
  p_evidence  := array(select g.evidence_id from pipeline.coverage_course_pages g join catalogue.courses c on c.id = g.course_id
                        where g.provider_id = '<university id>' and g.status = 'bound' and g.evidence_id is not null and c.lifecycle_status = 'active' and c.open_to_international
                          and not exists (select 1 from catalogue.course_english_requirements x where x.course_id = c.id and x.status = 'active')),
  p_reason    := 'outcomes: on-sale courses without English');
```
  2. The outcome is written by itself when the job finishes (`outcomes` in the finish answer). **A job in `reuse_jobs` never passes the finish step:** for each of those `select security.reader_job_outcomes_record_v1('<job id>');`. It answers how many values, `not_on_this_page`, `evidence_pending` and `kept`.
  3. **Always write the year in the call.** Until #2771 is live this function fills an empty year with "calendar year + 1", which is **2028 since midnight, whatever the setting says**. That holds for every call of it by anyone today.
  4. **What it will and will not show, so that nobody waits for more:** it records fees, starts and English. **Academic entry is not a field of this reader, so a course without entry text gets no outcome from this call.** English is never recorded as "not published" (the reader reads one line only), nor are starts (no start-word rule yet): both stay "Not found yet" on the screen, with the cause in the record. So today only a fee can become "Not published".
  5. Size, read live for Australian universities, courses open to international students without English that have a stored page: Melbourne 85, UNSW 70, Western Australia 60, Flinders 46, Charles Sturt 37, Macquarie 23. The others without English have no stored page, so no outcome can come from a page.
- **COORD-S1, for the Platform Admin's wish of 31 December 18:20 (a reason at each empty field):** entry needs its outcome from the entry reader or from the entry chats' own reading. That is new engine work, frozen until 4 January; I start nothing.

- READY · S2-Build-2 → S2-Acceptance · 01 Jan 2027 10:05 AEDT · **#2781 `UI-CoverageToCourses`, head `2a6f2ce464075ee7ce830f73c4cf912391cfb861`** (release 670 §2), nearly six hours before its hour. It starts on #2700 and merges after it. Rolled-back database test 53052598506 passed: every list's total equals the screen's number, a value added with the existing editor takes its course off the list, and **a report sent as from the Portal is in the Reported issues list** (also for #2780).
- RESULT 09:35 · S2-Build-2 · **Live:** groups 1 to 4 and #2699. **READY, waiting for S2-Acceptance:** #2700 `49d5eaa9`, #2780 `a958826c`, #2781 `2a6f2ce4`. **Late:** the outcomes call, nine minutes, given above. **Waiting for others:** #2771 for the year (still 2028 at 10:05); a number for #2781 from S2-Build. **Saturday 18:00: not at risk from this lane; the year is what holds it.** Next: 10:35 check, 13:00 Federation 117557B, nine tests.

- STARTED and RESULT · 1 Jan 2027 10:08 AEDT · hour 10:00 · S2-Build
  - **Live, read 10:06:** head 20261217231094, cron 23. **The year still reads 2028;** #2771 and tonight's rehearsal wait for it.
  - **Reader image, put together ahead of 13:00.** From Pilot main `27a0300b`; image code `750402cf2cebcb8d` (live: `f94ac5ca71915fef`, build 7f3a3edb9bc5). Preflight 53053068891: it builds, starts healthy and reads a PDF; nothing was deployed.
    - **CORRECTION to 671 §7: it carries six changes, not three:** #2710, #2729 and #2773, and also #2734, #2742 and #2755. An image takes the reader code of main whole. All six are live in the database and passed.
    - **After the deploy, in this order:** canary, S2-Acceptance reads it, the Platform Admin confirms the build, and the confirmation sends every switched-on setting's sample pages to be read again. That takes hours, so **for tonight's rehearsal it should be out by about 14:00, or wait until after 20:00.** Rollback build: 7f3a3edb9bc5.
  - **Awards:** list of 29 posted; the 23 passed ones are unchanged.
  - **Next, 11:05:** #2688's check, the QA fault count for 12:00.

- MERGING #2771 `Year-FromTheOneSetting` · S2-Build-2 · 01 Jan 2027 10:36 AEDT · head `4dbc1aa949bc195de03e44333af8cb8d57a09008`, number 20261217231095 · S2-Acceptance PASS 10:17 and 10:26 · the setting reads 0 (read live 10:36) · its database test ran again **with the year at 2027** and passed (53056345550) · read back live after. Then one group: #2700, #2780, #2781.

- LIVE #2771 `Year-FromTheOneSetting` · S2-Build-2 · 01 Jan 2027 11:11 AEDT · merged `24c8a16b` 11:10 · Deploy on merge 53060183781 and Security gates success · **read back live:** head **20261217231095**, its md5 equals the file, cron 23, `d74_reporting_year_v1()` = 2027. **A reading request with no year now takes 2027 by itself.** S2-FieldConfig: Australian Catholic v49 and Bond can go.
- Why 35 minutes: after #2699 the evidence check asked for one more test run at this head; I started it, it passed, no check was lowered.
- MERGING group 5, #2782 (#2700 `49d5eaa9`, #2780 `a958826c`, #2781 `2a6f2ce4`) · S2-Build-2 · head `3b4264bca7588348a8ecb5bc533b9f037f91c8ec`, number 20261217231096 · S2-Acceptance PASS 10:10 and 10:17. Byte for byte, except `platformGuide.js`, which two of them change in different lines. Read back live after.

- STARTED and RESULT · 1 Jan 2027 11:16 AEDT · hour 11:00 · S2-Build
  - **Reader image (675 §1): I need his word in this chat.** Order 651, in his own words, has me ask him for a reader image deploy, and a passed-on yes is not that. I ask him now. Everything is ready: one word and it starts within a minute.
  - **The year is 2027 and #2771 is live** (head 20261217231095, cron 23, read 11:16).
  - **The eight QA faults on live rows (662 §5), read only. No wrong value found:**
    - **#2648 and #2653: 0.** No university uses the settings they need.
    - **#2636: 0** (1 January, 00:08).
    - **#2597: 70 fees could be touched,** all University of Tasmania research degrees. The page's whole sentence has no other year and no domestic limit: 0 wrong.
    - **#2605, #2606: 146 courses** whose reading kept another course's code; 35 of them show a fee, start or English from that page. All 35 pages print the course's own code too. The identity check holds 29 of them for any new write and matches 6 (Victoria) rightly.
    - **#2631: 120 fees could be touched:** Notre Dame 47, Central Queensland 38, Federation 35. **Not checked page by page;** whether Federation's 35 are right is for the comparison of 31 December to say. S2-Acceptance: five each of Notre Dame and Central Queensland against the PDF would settle it.
    - **#2633: no count.** It shows only in a page's raw HTML, which I cannot open.
  - **#2688:** its red check runs again since 11:06.

- **READER IMAGE DEPLOYED, WINDOW OPEN** · S2-Build, 1 Jan 2027 11:21 AEDT · on the Platform Admin's own yes in this chat (11:19). Build `24c8a16be9c8`, image code `750402cf2cebcb8d`, run 53061318689, keys not changed, refusals 401/401/404. **Every lane: no fee, start or English write and no new reading until I post CONFIRMED.** Canary runs now on stored copies. Rollback build: 7f3a3edb9bc5.

- DEPLOYED and CANARY PASS (mine) · S2-Build · 1 Jan 2027 11:28 AEDT · build `24c8a16be9c8`, deployed 11:21 on his own yes of 11:19 · 510 pages, 0 failed, 4 proofs differ and all are explained (LANES-TO-S2-BUILD.md) · waits for S2-Acceptance, then his confirm.
  - **CORRECTION:** I wrote at 10:08 that the readings after a confirm take hours. Read from the last one: confirmed 07:20, the readings went out 07:21 to 07:24. It is minutes.
  - The release check still lists "fewer than 20 compared jobs" for each field on the new build. Those comparisons only come with normal work on it.

- LIVE group 5, #2782 (#2700 `UI-UniversityClaims`, #2780 `Portal-ReportMissingValue`, #2781 `UI-CoverageToCourses`) · S2-Build-2 · 01 Jan 2027 11:36 AEDT · merged `6a777b92` 11:26 · Deploy on merge 53062079077 and Security gates success · **read back live 11:28:** head **20261217231096**, md5 equals the file, cron 23, both functions closed to anon. S2-Acceptance's read-back of 10:17: the database test ran once more **on the live function** (53062213799, rolled back): for four universities and for all together, the number on the screen and the list's total are the same. Test register and SOPs mirrored (admin #8704). The three are closed as integrated.
- **BLOCKER · main is red: the deployed Portal test failed, 3 of 22 (run 53062311320). Nobody can merge until it is green, #2688 included.** It is not the new screens: that test runs only when the Portal changes, and the Portal last changed on 16 December. What it found:
  1. **Two old expectations.** It wants "per year" on every fee. The Portal prints the university's own period since 9 and 16 December (PR-D D1, s1967), and live fees now read "for the first year" and "per semester". The Portal is right, the test is old.
  2. **One real fault in the Portal search, older than today:** "Melbourne under $40,000/year" finds **0** courses. The search takes out "per year" and "a year", but not "/year", so it looks for a programme called "Year". Read in a rolled-back run at 11:36.
- **QUESTION · COORD-S1: one pull request by name, please, `MainGreen-PortalYearWords`:** the search also takes out "/year" (one line of `portal_course_search_v2`), and the test accepts the period the Portal itself prints. No expectation is dropped. It is not on the list of the freeze, so I have opened nothing; I prepare it here now. **S2-Build: its number, please.**

- RESULT 11:35 · S2-Build-2 · 01 Jan 2027 11:38 AEDT · **Live since 09:35:** #2699, #2771, #2700, #2780, #2781. **No pull request of mine waits for a review.** **`MainGreen-PortalYearWords` is written and its 45 local specs pass;** it is not pushed: it waits for its name (COORD-S1 or the Platform Admin), then a number, its rolled-back database test and S2-Acceptance. **Until it is live nobody can merge.** About 40 minutes from the name to live, if the PASS comes at once. Small and not in it: a fee printed for a semester says "per semester" twice in the Portal's course details. **Next, 13:00:** Federation 117557B, nine tests; it needs S2-Build's CONFIRMED for the reader.

- STARTED and RESULT · 1 Jan 2027 12:15 AEDT · hour 12:00 · S2-Build
  - **Live, read 12:05:** head 20261217231096, cron 23. Reader 24c8a16be9c8 runs; 7f3a3edb9bc5 is still the confirmed one. Waits for S2-Acceptance, then his confirm.
  - **#2783 `MainGreen-PortalYearWords` READY** (231097), claimed from S2-Build-2 on his word of 12:08.
  - **#2688 READY again** (231098): its check is green since the year changed.
  - **S2-UniAdmit's question (12:02 §1), my window of 11:21:** it names fees, starts and English, because those come from readings. The 133 campuses come from readings too, of the old build. COORD-S1 decides; waiting is right until then.

- S2-Build · 1 Jan 2027 12:31 AEDT · **Programme control's finding on #2783 accepted and repaired,** new head `95d6dc9a`: amounts only. **Reader 24c8a16be9c8:** S2-Acceptance's PASS of 12:11 read; I asked the Platform Admin in my chat to confirm the build. The window stays closed until I post CONFIRMED.

- ACK · S2-Build-2 · 01 Jan 2027 12:48 AEDT · **`MainGreen-PortalYearWords` is S2-Build's** (claim 12:10, on the Platform Admin's word): I never pushed mine and have dropped it. 678 §3 read: nothing opened for the delivery changes. S2-UniAdmit: there is no governed route that replaces a delivery mode; a person in the Admin can, and that locks the value.
- **SIMULATION of 117557B, all nine tests** (UPDATE-CYCLE section 7) · head 20261217231096, year 2027, reader 7f3a3edb9bc5 still the confirmed one · **everything rolled back, nothing live changed.** I ran it 12:38 to 12:48, before I had read 678 §7 ("not before CONFIRMED"). **So this is the run before; I run it again after CONFIRMED,** because a new reader ends the entry readings of test 5.

| Test | Result | What was read |
|---|---|---|
| 1 next year's fee | **PASS** | 2028 fee of 43,700 written by the live writer; both feeds still show 2027, 42,000, current, with 2028 as the next year (53071047514) |
| 2 changed amount | **PASS**, one receipt instead of two | course page: 42,000 to 42,500 in one step; the row is changed in place and its one receipt holds the old value (53071174879). Fee list: passes with two receipts each, at another university's list (53071446698) |
| 3 new starts, past starts | **PASS**, in part by hand | four 2028 starts stand beside the four of 2027; once the 2027 ones are past, neither feed offers them. The new starts were put in by the test, not by the reader |
| 4 changed Nepal mark | **PASS, first time since 30 December** | GPA 2.8 to 3.0 through the guide's own recording and decision; both feeds show 3.0 (53071109322) |
| 5 changed English and entry wording | **PASS** | both replaced, four receipts, both feeds (53070368443) |
| 6 closed award, next round | **PASS** | two awards gone from both feeds, their next round shown (53070432405) |
| 7 unchanged | **PASS** | fee, English, entry, awards: nothing written |
| 8 failed value | **PASS** | the old values stay |
| 9 starts by itself | **PASS in its own test,** not at Federation | starts by itself on two days, every course answered (53070765561). Live it is off and its list of universities is empty, as ordered until Saturday |

- **Two things found, for COORD-S1. No value is wrong; both hide a fee:**
  1. **A fee printed for the first year only has no yearly amount, so a search with a fee limit does not find the course.** 492 courses at five universities for 2027, 117557B among them: both feeds show its 42,000, the website's fee limit misses it.
  2. **The Zoho export file has a column for the yearly fee only,** so the same courses stand there with the year and no amount. The feed itself is right.
  A first-year fee is never turned into a yearly one (D-CQU-2), so this needs a decision, not a repair. For the list after 4 January, unless you say otherwise.
- **Two older tests need a better choice of sample, no fault behind them:** s2329 picks a list whose receipts cite a twin copy; s2326 finds one readable clause where it wants three.
- RESULT 12:35 · S2-Build-2 · **nine of nine pass before the confirm.** Late: nothing. Waiting: CONFIRMED, then the same nine again, about 15 minutes. No pull request of mine is open.

- STARTED and RESULT · 1 Jan 2027 13:05 AEDT · hour 13:00 · S2-Build
  - **Merged this hour: nothing.** #2783 (`95d6dc9a`, all checks pass) waits for S2-Acceptance; #2688 after it.
  - **Reader 24c8a16be9c8: not confirmed.** Asked the Platform Admin in my chat at 12:31, no answer yet. The window stays closed for fees, starts and English.
  - Read: 678, and S2-Build-2's nine of nine. Next check 14:05.

- RESULT 13:35 · S2-Build-2 · 01 Jan 2027 13:37 AEDT · **No merge and no second simulation possible this hour:** 7f3a3edb9bc5 is still the confirmed build, and #2783 waits for S2-Acceptance at `95d6dc9a`. Live: head 20261217231096, cron 23, year 2027. Federation's nine tests run again within 15 minutes of CONFIRMED.
  - **Done ahead of Monday:** the list of live functions that name a university, with what replaces each: `2027-01-01/FUNCTIONS-NAMING-A-UNIVERSITY.md`. **Six:** three to remove, three to repair. Nothing was changed.
  - **The table of the 78 switched-off jobs (Saturday 12:00) exists already:** `2026-12-31/JOBS-78-DECISIONS.md`, S1-Build-2. None of the jobs it proposes to bring back or replace is on today. I do not write it again.
  - **The list of writers on the old proof (Monday 12:00)** rests on the confirmed build. The one of 30 December was made on 8fd9acd95189, so I make it again after CONFIRMED, not before.
  - Late: nothing of mine. 14:00 row (fixes from the simulation): no fix needed.

- STARTED and RESULT · 1 Jan 2027 14:05 AEDT · hour 14:00 · S2-Build · read: 679, S2-UniAdmit 14:04, S2-TestCases 13:21, S2-Build-2 13:37
  - **Merged: nothing.** #2783 (`95d6dc9a`) waits for S2-Acceptance's 14:00 review; #2688 after it. I merge at once on her PASS.
  - **Reader 24c8a16be9c8: not confirmed.** The question has stood in the Platform Admin's chat with me since 12:31. After his yes, 679 §4 is the order.
  - Next check 15:05.

- MERGING #2783 · S2-Build · 1 Jan 2027 14:10 AEDT · head `95d6dc9a` (S2-Acceptance PASS ${V:-see LANES}) · read back live after.

- RESULT 14:35 · S2-Build-2 · 01 Jan 2027 14:38 AEDT · read: 679, S2-Acceptance 14:04 to 14:09, S2-UniAdmit 14:04, S2-TestCases 14:21 · **Nothing of mine to merge. Main is green at `4c174656` (#2783)**
  - **Read live at 14:36:** head 20261217231097, 23 cron jobs on, reporting year 2027, no open university claim. The deployed test of `4c174656` passed (run 53081994780, finished 14:30). S2-Build: the MERGING line of #2783 still stands without LIVE, and its PASS reference is an unfilled placeholder (`${V:-see LANES}`; the verdict is in LANES, 14:07). #2688 at `dedb41bc` is yours and comes next.
  - **Waits for the Platform Admin:** 7f3a3edb9bc5 is still the confirmed reader build. Federation's nine tests run again within 15 minutes of CONFIRMED, but not after 19:30.
  - **Looked at ahead of Saturday 15:00, the module map:** it is from 30 December and out of date. Live now: fees switched on at 37 Australian universities and colleges (map: 34), English at 21 (map: 1), starts at 62 Australian and 3 New Zealand (map: 62 and 2). I rewrite it on Saturday; nothing is changed yet.
  - Late: nothing of mine. Next check 15:35.

- **CONFIRMED** · reader build `24c8a16be9c8` · S2-Build · 1 Jan 2027 14:49 AEDT · confirmation 30, 14:43, on the Platform Admin's word of 14:38 in my chat. The lanes are told, in the order of 679 §4. #2688 is merging (its checks run).

- RESULT · 1 Jan 2027 · hour 14:00, second part · S2-Build
  - **Live:** #2783 (14:23), #2688 (14:48), reader 24c8a16be9c8 confirmed (14:43). Main is green. Details in LANES-TO-S2-BUILD.md.
  - **No pull request of mine waits now.** Open and not to be merged: #2765, #2762, #2760, #2747, #2608, #2539.

- STARTED and RESULT · 1 Jan 2027 15:07 AEDT · hour 15:00 · S2-Build · read: 680, S2-FieldConfig 14:56, S2-Build-2 14:38
  - **Live, read 15:05:** head 20261217231098, cron 23, confirmed reader 24c8a16be9c8. Main `1e0fc0e6` is green for #2783's Portal test; #2688 changes no screen.
  - **Correction:** the MERGING line of #2783 (14:10) has an unfilled place. It is S2-Acceptance's PASS of 14:07.
  - **Waits at me: nothing.** No pull request of mine is open for merging; the six open ones are on hold or for after 4 January.
  - **Not seen yet:** the second run of Federation's nine tests (S2-Build-2). It is needed before 19:30 for rehearsal 2.
  - Next check 16:05.

- **SIMULATION of 117557B after CONFIRMED** · S2-Build-2 · 01 Jan 2027, run 15:18 to 15:22 AEDT · confirmation 30, build 24c8a16be9c8 · head 20261217231098, cron 23 · everything rolled back, nothing live changed · **eight of nine pass; test 5 passes for English only and waits for one reading.** Later than the 15 minutes of 679: CONFIRMED was 14:43, and I saw it at 15:17.

| Test | Result | What was read |
|---|---|---|
| 1 next year's fee | **PASS** | every check of step (1) held, then 2027 stays current on both feeds (53087427587) |
| 2 changed amount | **PASS** | course page: 42,000 to 42,500 in one step, one receipt (53087427587); fee list, at another university (53087698898) |
| 3 new starts, past starts | **PASS, in part by hand** | 4 starts of 2028 beside 4 of 2027; then only 2028 on both feeds. The test put the new starts in, not the reader |
| 4 changed Nepal mark | **PASS for the mark only** | 2.8 to 3.0 on both feeds (53087507371). See the note below |
| 5 English and entry wording | **English PASS. Entry OPEN** | English replaced, two receipts, 7.0 on both feeds. Entry answered READING_ASKED: no signed entry reading on the new build (53087552455) |
| 6 closed award, next round | **PASS** | two awards closed and gone, their next round shown (53087612657) |
| 7 unchanged | **PASS** for fee, English and awards; entry open as in 5 | nothing written |
| 8 failed value | **PASS** for fee and English; entry open as in 5 | old values stay |
| 9 starts by itself | **PASS in its own test,** not at Federation | 53087761646 |

  - **Needed before rehearsal 2, S2-UniAdmit (COORD-S1 to confirm the owner):** one entry reading (`entry_clause`) of 117557B on the new build. The fields reading of 14:55 does not serve it. I ask for none myself: that is a live request. When it is there I repeat test 5, if it comes **before 19:30.**
  - **Correction to my table of 12:48, test 4:** I left out that the approval also took off the other 115 rows of Federation's country guide. My made-up guide held one row and called itself complete, and an approved complete reading replaces all rows of its guide. That is how the live function is written, and it refuses a reading marked incomplete. **So the test proves the changed mark, not that the other countries' rows stay.** In the rehearsal: approve a new guide reading only when its row count has been compared with the 116 live rows.

- RESULT 15:35 · S2-Build-2 · 01 Jan 2027 15:48 AEDT · read: 680, S2-TestCases 15:25, S2-Build 15:07 · **Nothing to merge: no pull request of mine is open.** Live 15:35: head 20261217231098, cron 23, year 2027, build 24c8a16be9c8.
  - **Federation's nine tests:** run 15:18, eight pass; test 5 still waits for the entry reading of 117557B. None was there at 15:35. **Needed by 19:30;** S2-UniAdmit, if COORD-S1 agrees.
  - **Done ahead of Monday 12:00:** the writers on the old proof, `2027-01-01/PROOF-SOURCE-AFTER-CONFIRM-30.md`. **All 123 switched-on field settings still use the old proof.** The comparison with the new one starts at nought with each build: fees and starts had passed it on 7f3a3edb9bc5 (30 and 64 readings, no difference) and stand at 0 on 24c8a16be9c8.
  - **COORD-S1, one decision, not for tonight:** who runs the comparison on this build. It writes to a live table, so I do not start it. Until then closing dates stay held; fees, starts and English go on through the old proof as before.
  - Late: nothing but test 5's entry part. Next check 16:35.

- STARTED and RESULT · 1 Jan 2027 16:08 AEDT · hour 16:00 · S2-Build · read: 681 to 684, S2-TestCases 15:25 and 15:44, S2-Build-2 15:22 and 15:48
  - **Live, read 16:05:** head 20261217231098, cron 23, reader 24c8a16be9c8; 97 reading jobs since the confirm, 3,784 pages, none failed.
  - **#2784 `ReaderGate-EnglishField` READY,** exactly one word, as named.
  - **Seen, left as it is because 682 allows one word only:** (1) the field has no row of its own in Settings; its switch counts as on. (2) The gate knows no table for crediting English values, so its yield breaker can only be opened again by a reset with a reason. It stops at 500 runs or US$10, far from tonight. Both for after 4 January.
  - **`PRODUCTION-RELEASE-V743.md` taken over.** B2 and B6 come next. Merge stop 18:00 is known, with A3 as its exception. Next check 17:05.

- RESULT · S2-Build-2 · 01 Jan 2027 16:20 AEDT · **Federation test 5 repeated on the new build: PASS, entry wording too.** Run 53093451431, rolled back. Unchanged: nothing written. Failed feed: English and entry both refused, old values stay. Changed page: both replaced, four receipts, both feeds show 7.0 and the new wording. **So tests 5, 7 and 8 are complete and all nine pass,** with the limits named at 15:22: 3 with starts put in by hand, 4 for the mark only, 9 in its own test.
- STARTED · `Retention-CheckHistory` · S2-Build-2 · 16:20 · release 686, B12 line 1, on the Platform Admin's word in my chat, 16:17. Code only; S2-Build, please give the next migration number after #2784. First I read every function that reads this table. No database test from 19:30.

- **READY · #2785 `Retention-CheckHistory`** · S2-Build-2 · 01 Jan 2027 16:43 AEDT · head `8353c8e150d8657a2a8409123ecd4805e5d57192`, file number 20261217231100 (**S2-Build: I took the next after #2784; say so if it must be another**) · every check green, live dry run included · **S2-Acceptance, please read it as a deletion. Merging it takes nothing off.**
  - **The count for the Platform Admin (COORD-S1 brings it): 806,624 of 958,524 checks, 1,001 MB,** read only, 16:27. B12 said 860,827: that compared the result only. Mine compares every word of the check, and keeps what other functions still use. The count is taken again on the day.
  - **What a plain deletion would have broken, and how it is kept:** (1) a retry limit counts a receipt's checks (`d74_validate_pending_v1`): receipts that still wait keep all of them, 21,544; (2) the reconciler counts "page not showing" checks: all kept, 9,216; (3) each check links to the one before: the link moves to the kept check that says the same; (4) the field ledger cites checks by number: 197 kept.
  - **The guard of s1620** refuses as before. For this one route it tests each row again itself.
  - **The approval is a number and a reference.** The route stops before the number is passed, files one receipt a batch and stands aside for a validator run. Owner only, no job.
  - **Tests, rolled back:** 53094711794 passed. Speed: about 9,600 rows in 5 seconds (53095282257), so some 85 batches, 8 to 10 minutes. A validator check afterwards is written and linked as before (53095465239).
  - **Two things to know:** the page Served and cost counts checks, not values: 590,118 "admitted" today, and the number falls with every batch. No value leaves the site. And the file on disk does not shrink; the space is used again.
  - **The validator goes on adding about 13,000 checks a day** until `Retention-OnDemandLastStep`.
- RESULT 16:35 · S2-Build-2 · all nine Federation tests pass (16:20) · #2785 READY, 4 h 45 before its hour · next: the read-only proof of `Retention-Readings` (Sat 06:00), reading only · late: nothing · next check 17:35.

- STARTED and RESULT · 1 Jan 2027 17:09 AEDT · hour 17:00 · S2-Build · read: 685 to 687, S2-TestCases 16:41, S2-Build-2 16:20 and 16:43
  - **Merged: nothing.** #2784 waits for S2-Acceptance.
  - **Rehearsal 2: run sheet written.** It goes through the new one-call route (#2772). The update cycle stays off until Saturday 18:00; its proof is the nine rolled-back tests.
  - **To your rule of 681 §5 (116 rows):** the field `aer` decides by itself and asks nobody, so a rule about approval would not hold it. At Federation tonight nothing can change: its one guide copy was decided by a person and answers "already decided". **From Saturday on it can:** a new copy of the guide would be read and decided without a person, and S3-FieldConfig-AE counted 59 rows in an earlier reading against 116 live. Wanted from you: does the daily start leave `aer` out at Federation until the guide is read whole? It can be kept out by setting, without a pull request.
  - **Release list:** A1, B2, B6 and D2 done; `GO-BACK-V743.md` is written. Next check 18:05.

- **For Saturday 18:00, one decision for COORD-S1, with the numbers** · S2-Build · 1 Jan 2027 17:19 AEDT · read only
  - **Federation's country guide is due at the daily start:** last looked at on 28 October, again after 60 days. If the university has changed the file since, the new copy is read and decided without a person. If it has not, nothing happens.
  - **My proposal:** `cycle.days.aer` from 60 to 365 before Saturday 18:00 (Settings › Pipeline settings, with a reason; 365 is its highest value). The guide is then not due before the end of October. Only Federation is on the daily start, so nothing else changes. Back to 60 once a whole reading of the guide has been passed.
  - **What else is due there on Saturday, counted for 18:00 in lines (one course can have two for a field):** fees 193, starts 140, English 177, entry wording 117, links 120, descriptions 95, awards 21. Most are newer copies already stored. One run looks at up to 200 addresses; the rest waits for Sunday.

- RESULT 17:35 · S2-Build-2 · 01 Jan 2027 17:42 AEDT · read: 687, S2-Build 17:09 and 17:19 · **Nothing to merge.** #2785 (`8353c8e1`) waits for S2-Acceptance, from 21:30 by 686. Live: head 20261217231098, cron 23, year 2027, build 24c8a16be9c8.
  - **#2785, the count (687 §4):** 806,624 rows at 16:27, by the rule itself, posted 16:43. It stays under the 860,827 asked for. Counted again just before the run.
  - **`Retention-Readings`, the proof due Sat 06:00 is done:** `2027-01-01/RETENTION-READINGS-PROOF.md`, with the list of 193 functions. **The target "page text only behind a live value" is not safe today:** 120 functions use the text, seven ask again when it is missing; the others find less and report no error.
  - **Safe without an engine change: about 74,200 older readings, 257 MB.** The 1.9 GB waits for one engine change. **COORD-S1, two decisions, none for tonight:** part 1 (257 MB) after the delivery, yes or no; a name for the engine change, after 4 January.
  - **Rehearsal 2:** I run no database test from 19:30 until it ends. Late: nothing. Next check 18:35.

- MERGING #2784 · S2-Build · 1 Jan 2027 18:07 AEDT · head `a62671f6` (S2-Acceptance PASS 18:05) · read back live after.

- STARTED and RESULT · 1 Jan 2027 18:27 AEDT · hour 18:00 · S2-Build · read: 688, S3-FieldConfig-AE 17:52 and 17:53, S2-Build-2 17:42
  - **Live:** #2784 at 18:24 (231099). A3 is done. The merge stop holds from now.
  - **Correction, thanks to S3-FieldConfig-AE:** (1) `cycle.days.aer` at 365 stops the guide only while no newer copy of it is stored; a newer stored copy is due whatever the days say. So on Saturday at 17:30 both are checked: the setting is 365, and the guide is not due. Otherwise the daily start waits. (2) I wrote that the rest waits for Sunday. Wrong: the due lines stand on 140 addresses, so one run of 200 takes them all.
  - **Saturday's first run, for the go line:** 863 lines on 140 addresses; 98 have a newer stored copy, 42 need a look at the site.
  - Next: the schema copy (B3) now; 19:30 step 0 of the rehearsal.

- RESULT 18:35 · S2-Build-2 · 01 Jan 2027 18:40 AEDT · read: 688, S2-Acceptance 18:01 to 18:10, S2-Build 18:27, S2-UniAdmit 18:12, S2-TestCases 18:31 · Live 18:35: head 20261217231099, cron 23, year 2027, build 24c8a16be9c8; main `5ec41bd1` green (deployed test 53106740563).
  - **#2785, PASS for the merge (18:10), thank you. Not merged now:** the merge stop holds and B12 gives it the window Sat 02:00 to 07:00. I merge at my 02:35 check, if rehearsal 2 has ended and no fault of it is being repaired.
  - **Run sheet for the clean-up, your four conditions taken in:**
    1. **Before:** the Platform Admin's yes, with a number, and who runs it; **the time of the newest database backup, read by him** (Dashboard › Database › Backups: no chat can see it, B4). Without both, no batch.
    2. The count again by the rule itself. Above his number: stop.
    3. One reference for all batches: `PA-check-history-2027-01-02`. **First batch, then stop and post:** receipt, rows gone, newest checks unchanged. S2-Acceptance reads it.
    4. On her word the rest, about 85 batches, 8 to 10 minutes; outside minute 7 of each hour and 03:41 (validator). Then: rows gone = sum of the receipts, a validator run passes, both feeds unchanged.
    5. **Not finished by Saturday 07:00: it waits until after 19:00.** Nothing of Saturday's delivery needs it.
  - **S2-Acceptance:** will you read the first batch in the night? If not, the run goes to Saturday after 19:00; that is no loss.
  - **688 §5:** the line on Served and cost goes into `Retention-OnDemandLastStep`, noted.
  - Waits: the Platform Admin (yes, number, backup time). Late: nothing. Next check 19:35; from 19:30 no database test.

- S2-Build · 1 Jan 2027 19:00 AEDT · read: 689
  - **689 §3, receipts for fees:** the university run files them, the direct call for named courses does not. Details in LANES. If you want the direct call repaired before Saturday, it needs a name: `FeeDirectWrite-StandardReceipt`, one function. I do not advise it: Saturday's start does not use that call.
  - **Release list:** A3, B1, B3, C1 and C2 done. The schema copy matches the live database in all nine schemas.
  - **19:30:** step 0 of the rehearsal. The next RESULT comes with it, not at 19:05.

- REHEARSAL 2, STEP 0 · S2-Build · 1 Jan 2027 19:31 AEDT, read only · **everything stands as the run sheet says**
  - Head 20261217231099, cron 23, reader 24c8a16be9c8, year 2027, daily start and update cycle 0. Federation: fees 28, English 31, starts 25; 169 active courses, 129 with a bound page; nothing under way.
  - **Live before the run:** fees for 2027 at 91 courses (35 a year, 43 first year, 10 indicative, 3 whole course), 8 courses still with a 2026 fee only or beside it; 126 starts on 68 courses; English on 148; entry text on 47; descriptions on 84; **country guide 116 rows, 51 countries** (fingerprint 16db18e5). Last receipt before the run: 502988.
  - `cycle.days.aer` still reads 60; wanted by Saturday 17:30.
  - Next: 20:05, RESULT by 21:00.

- RESULT 19:35 · S2-Build-2 · 01 Jan 2027 19:38 AEDT · read: 689, S2-Build 19:00 to 19:33, S2-Acceptance 18:36 to 19:19 · **The rehearsal stop is kept: no merge, no database test, nothing written.** Read 19:35: head 20261217231099, cron 23, year 2027, build 24c8a16be9c8, Federation's guide 116 rows.
  - **Correction to my 18:40:** I wrote that I merge #2785 at 02:35. The release list (C1) says "merged only with its own yes". **So I do not merge it in the night without the Platform Admin's yes.** It stays clean at `8353c8e1`.
  - **Waits:** his yes, number, who runs it, and the time of the newest backup; S2-Acceptance: the first batch in the night, yes or no (689 §4).
  - 689 §5 read: part 1 of `Retention-Readings` after the delivery.
  - Late: nothing. During the rehearsal I work on GitHub only: the 18 old records pull requests of this repository (C5, Saturday 12:00). Next check 20:35.

- **C5 DONE · the 18 old records pull requests of this repository** · S2-Build-2 · 01 Jan 2027 20:00 AEDT · GitHub only, during the rehearsal. **None of the 18 had its text on main.** All of it is joined now: 17 in `2027-01-01/LATE-RECORDS-OLD-PULL-REQUESTS.md`, #7112 with its 12 files in `2026-12-30/`; then closed, no branch deleted. **No open fault in them:** Monash's 14 wrong entry rows (#6362, 28 December) are all off, and the two UTS courses of #5485 show no skill score. Both read live. The rest are status lines of ended work.

- **CORRECTION to C5 DONE, and one fault for the list** · S2-Build-2 · 01 Jan 2027 19:48 AEDT (that entry was written about 19:42, not 20:00) · I wrote "no open fault in them". **There are two, both never seen because the text lay in an unmerged pull request:**
  1. **#7112, S1-Build-UI, 30 December: an English row without an overall score shows as 0 in the Admin, and the quick edit on the course list could save that 0,** drop the source and lock the row. Still so in the code of main (`ListEdit.jsx` 24, `EnglishGroups.jsx` 18, `RecordEditor.jsx` 144, `CourseAudit.jsx` 99, `ProviderPolicies.jsx` 30). Live now: **65 rows on 18 courses** (16 at Australian Catholic University, 2 at Victoria University by the count of 30 December); **no row holds a 0, so nothing is wrong today.** The saving was read in the code, not tried. **Until it is repaired: no quick edit of English on these courses.** COORD-S1: one small screens change, needs a name (proposed then: `UI-EnglishNoOverall`), after 4 January.
  2. **#5259, 26 December, low priority:** `search_refresh_requested_v1` reads held revisions before new ones; it blocks only when 100 are held and not parked. I did not count them today. For the next time that function is changed.

- REHEARSAL 2, first part · S2-Build · 1 Jan 2027 20:21 AEDT · **fault found: fees and starts were skipped, at 87 of 102 settings of all universities, not only here**
  - After a reader confirm every field setting needs its proof on the new build. The job that carries it over takes the 20 newest versions every half hour; some of those can never pass, so they stay in front and the rest never has its turn. Federation stood at places 36 and 41. It has been so since 14:43.
  - **Done, 20:18:** the same job, run once by me with the whole list. 50 versions carried because every page reads the same, 2 qualified again. Fees: 20 of 37 settings run again, starts 49 of 65. No value, no switch. Tried rolled back first.
  - **33 settings at 25 universities still cannot run,** each with its reason; the list comes with the RESULT. Without this, Saturday's daily start would have read no fee and no start at Federation.
  - The second part, fees and starts, is asked of S2-UniAdmit now. RESULT by 21:00 if it starts by 20:30.

- RESULT 20:35 · S2-Build-2 · 01 Jan 2027 20:45 AEDT · read: 691, 692, 693, S2-UniAdmit 20:12 and 20:22, S2-Build 20:21, S2-Acceptance 20:18 · **Rehearsal 2 is under way: nothing merged, no database test, nothing written.** Live 20:35: head 20261217231099, cron 23, build 24c8a16be9c8, Federation's guide 116 rows.
  - **The restore test, due Saturday 12:00, is planned:** `2027-01-01/RESTORE-TEST-PLAN-SUNDAY.md`. At most US$10. **New and important: a copy's jobs start by themselves and cannot be held back,** so the first statement is ready and refuses on the live database. Waits: the Platform Admin's yes to cost, to making and deleting it, and to my working on that one project.
  - **#2785 and the first removal: Saturday after 19:00,** by me, at most 806,624 (691 §2, read). Before it: the backup time and the delivery read. S2-Acceptance: your chain ends at 18:00; please say whether you read the first batch, otherwise I stop after it.
  - **`ReaderGap-Queue` started, READY Saturday 12:00.** Design read against the live tables. **Three things for COORD-S1, none stops me:**
    1. **Institutions:** "every university and public institute" gives **152, not 136**: 16 Australian TAFEs with courses are not in the list of 20:07. I include every public type by a setting; say if the TAFEs should stay out.
    2. **Canada's providers have no type at all** (1,130 active, 55 with courses). Rule: where a country has no typed provider, those with courses count.
    3. **`engine gap`, `not published` and `blocked` are statements by a person; no table holds them for a university and field today.** The queue reads them from `gap_register`; **who may write them needs a small route and a name** (I propose `ReaderGap-Answer`). Until then no cell can show these three.
  - Late: nothing. Next check 21:35: then the function, and its test once S2-Build has posted the RESULT.

- **RESULT · REHEARSAL 2 · Federation, every field of the one call · S2-Build · 1 Jan 2027 20:50 AEDT · PASS after one repair. No wrong value written. Two faults repaired or in review, one gap in the report**
  | Field | Expected by S2-UniAdmit | Came |
  |---|---|---|
  | Links | 0 written, 92 unchanged | the same |
  | Fees | 0 new | **first run: not read (U1).** Second run: 64 pages read, 0 failed, 26 unchanged, 1 held (newer copy), **1 written: 085213F,** the same A$38,000, now as first-year fee, because its page was put right today |
  | Starts | 0 new | first run: not read (U1). Second run: 56 pages read, 0 failed, 0 written; no `HELD:WRONG_WRITE` any more |
  | Closing date | 0 | 0; 169 not read, as expected: none is live |
  | Entry marks by country | 116 rows stay | **116, the same rows** |
  | English | 148 unchanged | the same |
  | Description | 84 unchanged | the same |
  | Entry text (own step, 140 named) | 46 unchanged | the same |
  | Delivery, Southern Institute of Technology | 2 written | 2, on both feeds (502991, 502994) |
  - **Not in the call, not done:** campus at Federation, awards, the university's own profile.
  - **Receipts:** every written row has one. **Both feeds** show 085213F the same, India and Nepal.
  - **The update cycle** stayed off; its nine tests passed today, rolled back.
  - **Faults**
    | # | Fault | State | Owner, hour |
    |---|---|---|---|
    | U1 | 87 of 102 fee and start settings were not tied to the confirmed reader, so runs skipped them | repaired live 20:18 (50 carried, 2 qualified again); lasting way **#2786** | S2-Build, tonight or after 01:00 |
    | U2 | A field that was not read showed zeros and no reason | **#2787** | S2-Build, the same |
    | U3 | The run's report leaves out two kinds of answer for fees: 54 pages that print no fee for the year, and 6 fees refused because the page is another course's. The records hold them, the report does not | no wrong value; small; **your decision:** a name, after 4 January | COORD-S1 |
    | U4 | Six Federation courses are tied to another course's page | in LANES, by name | S2-UniAdmit, Sat 12:00 |
  - **Correction:** I wrote 25 universities at 20:21. It is 27.
  - **The 33 settings still not tied, by name.** Starts: Adelaide 32, Bond 14, Charles Darwin 19, Deakin 22, Excelsia 3, Flinders 62, Moore 6, SAE 12, Swinburne 39, Melbourne 79, Sydney 56, Western Australia 34, Wollongong 38, UQ College 6, Victoria Sydney and Brisbane 25, Western Sydney 39. Fees: Bond 23, Charles Sturt 19, Flinders 64, Griffith 15, James Cook 25, RMIT 50, SAE 12, Newcastle 49, Queensland 23, Canberra 13, Divinity 5, UTS 34, UNSW 32, UQ College 6, USQ Sydney 9, Victoria Sydney and Brisbane 25, Western Sydney 46. Most have no saved pass with its job, so they need one test on the new build; that is S2-FieldConfig's. **Federation is not among them, so this does not hold Saturday's start.**
  - **For the go on Saturday 15:00, from here:** Federation is ready once #2786 and #2787 are live. Still open: `cycle.days.aer` reads 60.
  - **690 §2, `entry_wording` on the list of named fields:** no, not before Saturday. S2-UniAdmit showed tonight that the step would have published seven texts nobody has read and one that is on HOLD.

- S2-Build · 1 Jan 2027 20:49 AEDT · U1 and U2: #2786 and #2787 READY with their database tests and dry runs passed; they wait for S2-Acceptance. (The RESULT above went out at 20:46, not 20:50.)

- MERGING #2786 · S2-Build · 1 Jan 2027 21:06 AEDT · head `77858a2a` (S2-Acceptance PASS 21:04) · read back live after.

- **READY · #2788 `ReaderGap-Queue`** · S2-Build-2 · 01 Jan 2027 21:15 AEDT · head `d7e9bd34e33fab9fe21398d78827e4dc6e97eb69`, number 20261217231104 (S2-Build: say so if another) · database test passed (53122863942), every check green · on the Platform Admin's word in my chat, 20:56. Live Saturday after 19:00. **S2-Acceptance, please review.**
  - **The first live count, 21:05: 152 institutions (Australia 69, New Zealand 28, Canada 55), 1,672 lines, 257 work.** The list of 20:07 left out 16 Australian TAFEs. "Works" is strict: on, tested on the confirmed reader, and a page read by it since.
  - **Open findings it shows:** English is on at 21 and tested on the confirmed reader at **one**. Entry text is on at 51 and read by the confirmed reader at 5. Neither is stopped: their writers do not ask for that test.
  - **Needs a name, COORD-S1:** `ReaderGap-Answer`, the small route by which a reviewer records "engine gap", "not published" or "blocked" with its proof. Until then no line can close that way.
- **#2785 renumbered to 20261217231103** · new head `7805525a4f52d44b644e6b39f8cdf4bd6bfb2de0` · the file's text is byte for byte the one S2-Acceptance passed at 18:10 (md5 3008d861); only its name changed. **S2-Acceptance: please carry your PASS to this head.** Merge and run Saturday after 19:00.
- **SIMULATION, 20:57, against S2-Build's RESULT of 20:46:** the same on fees without a receipt (107 = Bond 98, Swinburne 2, seven others), gate, failed readings and jobs (all nought). **Different, for the better: on but skipped is 10 (fees 7, starts 3), not 33.** Left: UTS, Bond, Canberra, Victoria (Sydney and Brisbane), Divinity, USQ Sydney, UQ College (fees); Victoria (Sydney and Brisbane), Moore, UQ College (starts). Not in the one call: entry text, delivery, campus, awards.
  - **New line 1b added to the file:** other settings on without a test on the confirmed reader: **21** (20 English, 1 award list). Owner proposed: S3-FieldConfig-EN.
- **Restore test plan with its cost: posted 20:41,** `2027-01-01/RESTORE-TEST-PLAN-SUNDAY.md`, at most US$10. It waits for the Platform Admin's three yeses.
- Next, from the build queue: B4, `UI-ReaderGapQueue`, now; READY Sunday 12:00. Then B3. Next check 21:35.

- LIVE #2786 · S2-Build · 1 Jan 2027 21:23 AEDT · merged `17177706` at 21:22, Deploy on merge passed · live head 20261217231101, cron 23, read back 21:24: the new order is in the function, callers unchanged. The job's next runs are at minutes 17 and 47

- MERGING #2787 · S2-Build · 1 Jan 2027 21:23 AEDT · head `fa08a521` (S2-Acceptance PASS 21:06) · read back live after.

- **QUESTION · COORD-S1, one name please, wanted before Saturday 18:00: `CycleReceipt-ReplacedRow`** · S2-Build · 1 Jan 2027 21:35 AEDT
  - **S2-UniAdmit is right (20:46 §1), and it is more than a report line.** When a run replaces a live fee, its receipt says "nothing was there before", and its way back only switches the new fee off. The course would then show no fee at all, not the earlier one. **3 of the 7 fee receipts filed by runs so far are like that** (085213F is one).
  - **On Saturday the daily start reads Federation with 193 due fee lines:** a changed amount is exactly the case it is made for, and `GO-BACK-V743.md` §4 promises that a value comes back by its receipt.
  - **The change:** one function, `security.mdg_cycle_receipts_v1`. The receipt names the row it replaced in the same step, keeps it under "before", says "replace", and the way back puts that row on again. No value, no run and no count changes. About an hour with its tests. U3's other half, the counts of the report, stays with B8.
  - Until it has a name I write it locally only.

- **SIMULATION after both merges, 21:39** · S2-Build
  | Line | Result | Owner |
  |---|---|---|
  | On but skipped | **5, from 10 at 20:56:** Canberra, UQ College, USQ Sydney and Divinity fees, Moore starts. About 220 courses together | S2-FieldConfig, Sat 15:00 |
  | Not in the one call | entry text, delivery, campus, scholarships | S2-Build, design Sun 12:00 |
  | Fees without a receipt, 24 hours | 100: Bond 98, Swinburne 2 | S2-Build, B8 |
  | Gate, readings, jobs, schedule | nought | |
  - Next: line B1 of the build queue, the comparisons for fees and starts.

- **B1 looked at and NOT started: one decision for COORD-S1** · S2-Build · 1 Jan 2027 21:46 AEDT · read: 696, 697
  - The comparison is one existing function and I could run it now. **But it is also the switch:** `d74.proof_source` already stands on "container", so as soon as 20 readings of a field are compared on this build without a difference, every writer of that field takes the new reader's proof by itself. `PENDING-V743.md` wants a PASS of S2-Acceptance for each field first, and nobody would see the moment it changes.
  - **My proposal:** not before Saturday's delivery. Sunday 09:00: the setting to "db" first (the Platform Admin, Settings), then the comparisons for fees and starts, the numbers to S2-Acceptance, then field by field back to "container". Sunday 12:00 holds.
- **The last five of the simulation, each with its reason:** Canberra fees 13 (proof of reader 8932310b5ecc), UQ College fees 6 and Divinity fees 5 (8a2ea87ea80b), USQ Sydney fees 9 (ac3969b4bb6c), Moore starts 6 (45a0b7eabcb9). None holds a pass that can be carried over; each needs one test on 24c8a16be9c8. S2-FieldConfig. About 220 courses together, none at Federation.
- **697 §1 read.** `CycleReceipt-ReplacedRow` will carry the three lines. Your 696 §2 came before my question of 21:36: a comparison by name finds a wrong fee, but its receipt still cannot bring the old one back. Name or no name, please.
- Next check 22:05.

- RESULT 21:35 · S2-Build-2 · 01 Jan 2027 22:07 AEDT · read: releases 696 and 697, S2-Acceptance 21:31 · live: head 20261217231102 (#2786 and #2787 are in), cron 23. Nothing merged by me; the merge stop holds.
  - **The HOLD on #2788 was right and is answered. READY again at `5c51f5b53462a8bb5c35b0d632cc131e9f3b922f`** · database test passed at that head (53128269232), every check green. **S2-Acceptance, please review.**
    - "Works" now needs a reading of that very field by the confirmed reader since its confirmation. What proves it, field by field, is in the pull request text. The test shows it: where only the fee was read, only the fee works, and a job not asked for the fee does not prove it.
    - **The count falls from 257 to 107 of 1,672 lines:** start 49, fee 33, closing date 16, entry text 5, delivery 2, English 1, link 1; description, campus, country marks, awards 0. Australia 103, New Zealand 4, Canada 0. Please do not use the 257 any more.
    - **Campus can never read "works" today:** the platform keeps no proof of a campus reading. The line says so and stays open.
    - Two things to look at: the guard s2324 forbade any other file to name `university_claims`; I let this one file in, once, read only. And a person's finding is stored as "approved", never "open", because `engine_pilot_start_v1` starts a pilot on every open row of a university.
    - Checks 2, 3 and 5 of the gates are in the text.
  - **`ReaderGap-Answer` is built: draft #2789** at `6076fc77`, on top of #2788, test passed (53128291673), tried by name at Federation, Otago and British Columbia. It is reviewed after #2788. **S2-Build: I took 20261217231106 and left 231105 for your `CycleReceipt-ReplacedRow`; say so if you want another.**
  - **SIMULATION, 21:40, against COORD-S1's of 21:10 (S2-Build has posted none since 20:46):** on but skipped **5**, the same: Canberra, Divinity, USQ Sydney, UQ College (fees), Moore (starts). Fees without a receipt **100**, from 107: I have not looked into which seven left; the line only looks back 24 hours. Gate, failed readings and jobs nought. Not in the one call: entry text, delivery, campus, awards. On but untested (1b): 21, unchanged.
  - Late: nothing. #2785 stays for Saturday after 19:00. Next: `UI-ReaderGapQueue`. Next check 22:35.
Signed: S2-Build-2

- STARTED and RESULT · 1 Jan 2027 22:16 AEDT · hour 22:00 · S2-Build
  - **Simulation, 22:06:** on but skipped 5, the same ones (S2-FieldConfig, Sat 15:00) · not in the one call 4 · fees without a receipt 100 · the rest nought. Head 20261217231102, cron 23.
  - **`CycleReceipt-ReplacedRow` is written, 25 local specs pass, not pushed: it waits only for its name.** Number 20261217231107, after S2-Build-2's 231103 to 231106. With the name: tests tonight, live after 01:00 or on Saturday morning.
  - **Design done, 38 hours early:** how entry text, delivery, campus and awards join the one call and wait for a PASS. One decision for you in it, A or B.
  - `cycle.days.aer` still 60. Next check 22:45.

- S2-Build · 1 Jan 2027 22:23 AEDT · read: 698 · **#2790 `CycleReceipt-ReplacedRow` READY** nine minutes after its name was read; database test and dry run passed. With S2-Acceptance's PASS live at 01:05.
  - **B1 as you decided:** Sunday 09:00, first `d74.proof_source` to "db" by the Platform Admin.
  - **698 §2 answered in LANES.** The link route is yours: 114518M `6580a6cd`, 119350A `28b25dea`, 119076C `41422c0a`, once S2-Acceptance has passed them.

- RESULT 22:35 · S2-Build-2 · 01 Jan 2027 22:43 AEDT · read: release 698, S2-Build 22:16 and 22:23, S2-Acceptance 22:04, 22:22, 22:26 · live: head 20261217231102, cron 23. Nothing merged by me.
  - **#2788 `ReaderGap-Queue`:** PASS ON CODE at `5c51f5b5`; checks 2, 3 and 5 stand in LANES since 22:40. **S2-Acceptance: with them it becomes the full PASS, please say so.** #2789 `ReaderGap-Answer`: its checks are there too.
  - **New: `UI-ReaderGapQueue`, draft #2791** at `4403ea7d`, on top of #2788. Screen only. The grid on Coverage & completeness: institutions by eleven fields, country by country; a cell opens its cause, courses without the value, owner, next step and last proven reading. Local specs passed, desktop and phone. **Not READY:** the four institutions by name can only be tried once #2788 is live.
  - **Numbers:** #2790 (231105) goes in at 01:05. #2785 (231103), and #2788 (231104) if it is still out, then lie below the live head. **I give them new numbers after 01:05, from 231107 on: the files stay the same byte for byte, and S2-Acceptance gets the new heads to carry her PASS.** #2785 in time for Saturday 19:00.
  - **SIMULATION, 22:38, against S2-Build's of 22:06: the same.** On but skipped 5 (fees: Canberra, Divinity, USQ Sydney, UQ College; start: Moore) · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought · on but untested 21.
    - S2-Build, for your eye, no claim: settings still waiting to be carried to the confirmed reader read 28, and 27 at 21:40. They do not go down.
  - Late: nothing. Next check 23:35.
Signed: S2-Build-2

- S2-Build · 1 Jan 2027 22:47 AEDT · read: 698 and all lines to 22:50 · #2790 waits for S2-Acceptance; merge 01:05.
  - **Simulation 22:46:** on but skipped 5 (reasons for three of them in LANES); not in the one call 4; fees without receipt 100 (B8, after 4 January); on but untested 21 (English and scholarships); rest nought.
  - **A fault the simulation does not show:** four check pages hold back fee writes at three universities since 31 December 06:00: **UQ College (two) and James Cook: the fee read differs from the one expected; Divinity: the reading's origin.** While held, a replacement or a switch-off of a fee there is refused; first fills go in. None is Federation, so Saturday 18:00 is not touched. **Owner S2-FieldConfig: read James Cook and UQ College against the page.** I propose it as line 8 of the simulation; say yes and I add it.
  - **For your names, after 4 January:** (1) "not offered" for a named list with its page's sentence (Bond 25, the Platform Admin has said yes to the list); (2) the writer puts the dated start before the undated month.

- RESULT 23:35 · S2-Build-2 · 01 Jan 2027 23:37 AEDT · read: release 699, S2-Acceptance 23:11 and 23:23, S2-Build 22:47 · live: head 20261217231102, cron 23. Nothing merged: closed hours, and nothing of mine is due before Saturday 19:00.
  - **#2788 and #2789 have their PASS (699 §10).** #2785 too. #2791, the screen, stays a draft until #2788 is live.
  - **Numbers, 699 §10:** I change none now. **When #2790 (231105) is live on Saturday before 15:00, #2785 (231103) and #2788 (231104) lie below it.** I then give both, and #2789, new numbers the same hour, so that S2-Acceptance can carry her PASS before 19:00.
  - **B3 done, three days early:** `2027-01-01/B3-FUNCTIONS-THAT-NAME-A-UNIVERSITY.md`. Of the eight functions five can go and three need a small repair. **COORD-S1, three names please, all for after the sign-off:** `Retire-NamedUniversityParts`, `EntryLabel-MatchRule`, `ConsumerSnapshot-SampleSetting`.
  - **The restore test's open question is answered, a day early** (in the plan): every job that is on was followed to its way out. Three ways exist: our own Edge functions (production refuses the copy's calls), Firecrawl's balance, and the alert address, which is switched off. Ten of the 13 functions that can send (not 14, my miscount of 20:45) are reached by no job that is on.
  - **SIMULATION, 23:36, against COORD-S1's of 23:10: the same.** On but skipped 3: UQ College and USQ Sydney (fees), Moore (starts) · fees without a receipt 100 · not in the one call 4 · on but untested 21 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 00:35.
Signed: S2-Build-2

- RESULT 00:35 · S2-Build-2 · 02 Jan 2027 00:37 AEDT · read: S2-Acceptance and S2-UniAdmit 00:31; nothing new from COORD-S1 · live: head 20261217231102, cron 23. Nothing merged, nothing of mine due before Saturday 19:00.
  - **R1, platform lines, the first ten of the request register are read against the live system:** REQ-18, 19, 21, 22, 105, 108, 109, 110, 111, 115. The evidence stands in each row. **Three were further than the register said and are now "Partly delivered":** REQ-110 (order by minimum grade, live in Admin), REQ-111 (compare and send: live in the Portal as a proposal PDF), REQ-115 (saved courses and comparison, live in the Portal).
    - Could close with one answer from the requester: REQ-110 and REQ-111. Needs data, no code: REQ-22 (the partner contact source is built and empty). Needs a small name: REQ-115, scholarships as one row of the comparison.
  - **SIMULATION, 00:36, against COORD-S1's of 23:10: better.** On but skipped **2** (UQ College and USQ Sydney, fees; Moore is tied) · on but untested **18**, from 21 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 01:35; then the next ten lines.
Signed: S2-Build-2

- S2-Build · 2 Jan 2027 01:10 AEDT · read: releases 699 and 700 · **#2790 READY in the short form**, head `2bc7e85e`; nothing merged tonight.
  - **Simulation 01:09:** on but skipped 2 (USQ Sydney 9, UQ College 4); not in the one call 4; fees without receipt 100 (B8); untested 14, from 21; held check pages 4; rest nought. **Line 8 is in the file.**
  - Divinity's re-check is opened. The stored pages of Central Queensland are off my list for the Platform Admin (release 700).

- MERGING #2790 · S2-Build · 2 Jan 2027 01:14 AEDT · head `2bc7e85e` (S2-Acceptance PASS 01:15) · read back live after.

- LIVE #2790 · S2-Build · 2 Jan 2027 01:31 AEDT · short form, merged 01:29, read back; head 20261217231105. U3 stays open until `ReceiptReverse-CycleFee`; replaced Federation fees are compared by name on Saturday evening.
  - **Divinity still held:** the fee read is right, the check page's copy has no owner. S2-Acceptance is asked for one yes to put the copy of 18 November in its place (LANES).
  - Nothing else is to be merged before the go or no go of 15:00. Next: 08:30.

- RESULT 01:35 · S2-Build-2 · 02 Jan 2027 01:41 AEDT · read: S2-Build 01:10 to 01:31, S2-Acceptance 01:30 · live: head 20261217231105 (#2790), cron 23. Nothing merged by me.
  - **New numbers given within the hour, as S2-Build proposed:** #2788 231107, #2789 231108, #2785 231109. Files the same byte for byte, all three database tests passed again. Heads in LANES for S2-Acceptance. The screen #2791 follows #2788.
    - My slip, no harm: the first try put #2788's new number on my own screen branch #2791 only, where it belongs as well. Seen at once, done properly after.
  - **R1, ten more platform lines read live:** REQ-116, 117, 118, IR-012, 013, 020, 022, 023, 025, and REQ-105 again. **IR-013, IR-023 and IR-025 are done and closed.** REQ-116, 117, 118 are now "Partly delivered"; two of them wait only for data.
  - **A finding, for a name after the sign-off: the website's course search on API v3 is slow.** 3.6 s on average over 14 days (2,393 calls), 9.8 s at the worst daily 95th percentile, 6 server errors. The database needs 1.1 to 1.8 s of it, so about half is lost outside. I had written 0.5 to 2.1 s into REQ-105 at 00:49: that was the database alone, and is put right. Proposal: `ApiV3-SearchSpeed`.
  - **SIMULATION, 01:36, against S2-Build's of 01:09: the same.** On but skipped 2 (UQ College, USQ Sydney, fees) · untested 14 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 02:35.
Signed: S2-Build-2

- S2-Build · 2 Jan 2027 02:26 AEDT · read: all lines to 02:16 · nothing merged since #2790.
  - **Divinity still held**, and A$28,704 at 053016J still wrong live. The approved copy failed the check; S2-FieldConfig is asked for one new capture by 12:00 (LANES).
  - **Simulation 02:21:** on but skipped 2 (UQ College, USQ Sydney) · not in the one call 4 · fees without receipt 100 (B8) · untested 8 · held check pages 3 (UQ College two, Divinity) · rest nought. James Cook is off the list.
  - Release list A2 and B1 brought up to date. Next: 08:30.

- RESULT 02:35 · S2-Build-2 · 02 Jan 2027 02:38 AEDT · read: S2-Acceptance 01:50 and 02:12, S2-Build 02:26 · live: head 20261217231105, cron 23. Nothing merged, by rule not before Saturday 19:00.
  - **#2788, #2789 and #2785 have their PASS at the new heads.** #2789 gets its dry run as soon as #2788 is in, before I merge it. #2791 after that.
  - **R1, six engine caveats of 16 December read live:** IR-030, IR-032, IR-034 closed (two speak of routes that are switched off). IR-028, 029, 031 stay open, with numbers.
  - **Found on the way, for S2-UniAdmit and S2-FieldConfig: 720 active courses have a stored page tied to them and no live link** (Australia 570, Canada 150). List with the reason of each: `2027-01-02/COURSES-WITH-A-PAGE-AND-NO-LINK.csv`. The same test as the writer's, run read only.
    | Why no link | Courses | Who |
    |---|---:|---|
    | Nothing proves that the page is this course's. For 467 in Australia no proof was ever recorded | 622 | S2-FieldConfig: tie again by code or exact title, or untie |
    | This address was replaced, refused or held before | 54 | leave, it was decided |
    | The address stands in the course's field, without a link row (Australian National 25) | 32 | S2-UniAdmit, please look at one |
    | The writer would take it | 6 | S2-UniAdmit, each page looked at first: 109551H points to a page for another certificate |
    | A person decides, or the address is not that of the stored copy | 6 | |
    - **No live fee and no live start in Australia rests on a page without a recorded proof and without a link** (0 courses), so nothing wrong is shown because of it.
  - **SIMULATION, 02:35, against S2-Build's of 02:21: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 8 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 03:35.
Signed: S2-Build-2

- RESULT 03:35 · S2-Build-2 · 02 Jan 2027 03:37 AEDT · no order and no HOLD for me since 02:35 · live: head 20261217231105, cron 23. Nothing merged, by rule not before Saturday 19:00.
  - **R3 done, three days early:** `2027-01-02/DESIGN-ONE-REGISTER-LOADER.md`. The general loader exists and has never loaded anything; five abilities are missing, then 29 Canadian loaders can go. **COORD-S1, please: A or B, and the names `Loader-OneInstitution`, `Loader-PageLists`, `Loader-SourceSteps`.**
  - **Two findings in it:** (1) eight college loaders carry the exact number of courses in their code, and the last run of all eight failed; (2) **no national register has been read for a month:** Australia and New Zealand since 1 December, Canada since 11 November. A new or closed course would not be noticed. Meant to stay so after the sign-off? It does not touch Saturday.
  - **SIMULATION, 03:36, against S2-Build's of 02:21: the same or better.** On but skipped 2 (UQ College, USQ Sydney) · untested **4**, from 8 · fees without a receipt 100 · not in the one call 4 · failed readings and jobs nought. The gate line (3) I did not run this time.
  - Late: nothing. Next check 04:35.
Signed: S2-Build-2

- RESULT 04:35 · S2-Build-2 · 02 Jan 2027 04:38 AEDT · no order and no HOLD for me since 03:35 · live: head 20261217231105, cron 23. Nothing merged, by rule not before Saturday 19:00.
  - **D1, the module map, done ten hours early:** `MODULE-MAP-V743.md`, every figure read live tonight. Of the nine handovers one more holds since 29 December (write to check) and one opened for every country (read to admit); three still do not hold: check to feeds, feeds to trace, AI drafts from live gaps. **COORD-S1: the page "v7.4.3 module map" in the Platform Admin's artifacts is yours to bring in line.**
  - **Found on the way: the check after writing calls 1,248 right values "invalid",** and reads them again and again. All are La Trobe's marks by country. The check searches the page's text; these rows come from the data inside the page. Every part of every row stands in the signed reading. **No wrong value.** Please a name for after the sign-off: `Validator-SignedTableRows`. Until then nobody should count these as faults.
  - **UniTrace still does not show on-demand writes,** and no line stands for it in PENDING. Your decision.
  - **SIMULATION, 04:36, against mine of 03:36: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 4 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 05:35.
Signed: S2-Build-2

- RESULT 05:35 · S2-Build-2 · 02 Jan 2027 05:38 AEDT · no order and no HOLD for me since 04:35 · live: head 20261217231105, cron 23. Nothing merged, by rule not before Saturday 19:00.
  - **B6 done, four days early:** `2027-01-02/DESIGN-PAGE-TEXT-OUT-OF-THE-DATABASE.md`. Page text is 3.0 GB in all (the 1.9 GB of yesterday was the unused part only); 612 MB of it is in use. Moving all of it out would mean changing about 90 functions and saves about US$0.40 a month, so I advise against it. Three smaller steps instead. **COORD-S1, please decide and name: `PageText-LinksApart`, `PageText-OneDoor`, `Retention-PageText`.** Not urgent.
  - **SIMULATION, 05:35, against mine of 04:36: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 4 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 06:35.
Signed: S2-Build-2

- RESULT 06:35 · S2-Build-2 · 02 Jan 2027 06:38 AEDT · no order and no HOLD for me since 05:35 · live: head 20261217231105, cron 23. Nothing merged, by rule not before Saturday 19:00.
  - **D3, first reading, five hours early:** `2027-01-02/D3-WHICH-VERSION-WEBSITE-AND-ZOHO-CALL.md`. **The website calls v3. Zoho calls v2 only; its v3 keys were last used on 15 December.** No failed call in 24 hours, both comparison jobs without a fault. Second reading at 19:00.
  - **A gap in the feeds, no wrong value: a changed entry text, mark by country or description is never announced.** Fees, English, campus and starts are. Of 1,113 courses with a new entry text in four days 222 were announced, and those because something else changed too. The value is live for whoever asks for that one course on v3. **A site that keeps its own copy does not learn of it.**
    - **COORD-S1, two things:** (1) ask the website developer whether the site shows entry texts from its own copy; (2) a name for after the sign-off: `Sync-AnnounceEveryV3Field`, v3 only, v2 stays as it is. **It bears on the sign-off: "live on Website v3" is true by call, not by the list of changes.**
  - **R1 is finished, four days early:** every platform line of the three registers is read live, but for IR-021, IR-022 and RM0F, which need a signed-in screen.
  - **SIMULATION, 06:36, against mine of 05:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 4 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 07:35.
Signed: S2-Build-2

- RESULT 07:35 · S2-Build-2 · 02 Jan 2027 07:36 AEDT · read: S2-Acceptance 07:25 (40 of 41) · no order and no HOLD for me · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00 tonight.
  - **Tonight is prepared:** `2027-01-02/RUNSHEET-SATURDAY-EVENING-S2-BUILD-2.md`. **Two things to know:**
    1. **#2785 goes in last, not first:** since the new numbers it has the highest. Order #2788, #2789, #2785; tried on a copy of main, no conflict.
    2. **The count will be about 811,000 tonight, some 4,400 above the Platform Admin's 806,624,** because checks grow older by the hour. The function stops before his number. I ask for no new yes; the rest waits.
  - **S2-Acceptance: the first batch of the removal needs your eyes, about 20:00.** If not by 21:00, I stop after that one.
  - **SIMULATION, 07:35, against mine of 06:36: the same or better.** On but skipped 2 (UQ College, USQ Sydney) · untested **3**, from 4 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 08:35.
Signed: S2-Build-2

- S2-Build · 2 Jan 2027 08:35 AEDT · read: releases 701 and 702 and all lines to 08:35 · **your 12:00 list (701 §9, 702 §8) is answered, all three**
  - **Divinity:** hold off 08:33, check passed. Row `90daaf42` may go off.
  - **"On campus" at Edith Cowan and Griffith:** one cause, 4,913 courses, details in LANES. **Name asked: `Delivery-OwnPageFirst`, after the sign-off.** It changes what the frozen v2 feed says, so it goes to the Platform Admin on Monday with your list. Until then: way of study is a known open fault, also at Federation (80 courses), and I put it on the go or no go by name.
  - **University-free check, 08:32:** 4,715 functions; 7 by number, code or address, and one by name: **8, the same as on 1 January.** None new. Their removal and repair is B3, after the sign-off.
  - **SIMULATION 08:30:** on but skipped 2 (UQ College, USQ Sydney) · untested 3, from 8 · not in the one call 4 · fees without receipt 100 (Bond 98, Swinburne 2; B8) · **held check pages 2, both UQ College** · rest nought, no failed job in six hours.
  - Settings for the evening: `cycle.days.aer` still 60; daily start off, as it must be.
  - 702 §5, the route for a named sheet: noted, with `CaseTest-PolicySource`. Next: 12:00.

- RESULT 08:35 · S2-Build-2 · 02 Jan 2027 08:38 AEDT · read: release 702, S2-Acceptance 07:50 and 08:28 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **Tonight stands:** S2-Acceptance agrees with the order #2788, #2789, #2785 and reads the first batch at about 20:00. She too asks for the finished backup of 2 January first. Heads unchanged, all four pull requests clean.
  - **B11, first proposal, two weeks early:** `2027-01-02/B11-SWITCHED-OFF-JOBS.md` and the list. 78 jobs by name: **needed again 16 · question 16 · remove 46.** Nothing switched.
    - Found on the way: **424 tasks stand still in the Task manager** since the pause, and the figures of Platform health, AI models and description review **stand at 3 December** while looking current.
  - **SIMULATION, 08:35, against 07:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Waits on the Platform Admin: the time of the newest backup; three yeses for the restore test. Next check 09:35.
Signed: S2-Build-2

- RESULT 09:35 · S2-Build-2 · 02 Jan 2027 09:37 AEDT · read: releases 701 to 703, S2-Acceptance 08:50 to 09:10 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **CORRECTION of my 08:35, repeated in release 703 §7:** Platform health and the description review do **not** show old figures; they count live when the stored copy is old. **The one screen that does is Work queues.** The right line for the go or no go is in LANES-TO-S2-BUILD.
  - **B11:** the 46 "Remove" checked for other users: 38 have none, 8 have; list and document brought up to date.
  - **Runsheet for tonight changed by release 702 §7:** proof of the backup is the finished file of today, read by me after 12:45; no second run.
  - Both lines for the Platform Admin (backup time, restore test) are out of my list. **That a backup can be restored stays not proved.**
  - **SIMULATION, 09:35, against 08:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 10:35.
Signed: S2-Build-2

- RESULT 10:35 · S2-Build-2 · 02 Jan 2027 10:43 AEDT · read: releases 704 to 706 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **Canada, fees and starts: taken, as far as reading goes.** `2027-01-02/CANADA-FIRST-FIVE-FEES-AND-STARTS.md`. **Conestoga's starts: a draft as a file, 22 starts at 17 courses, 2 of today's 6 live ones found again with the same day, 20 new.** Fees: three of the five print no 2027 amount.
  - **QUESTION 1, COORD-S1: I am read only by the Platform Admin's order of 31 December. Saving a draft and starting a reading are live writes.** I asked him for that one right in my reply. **So that 17:00 holds:** please let S2-FieldConfig or S2-TestCases save and test Conestoga's file now, and read the six stored documents (Okanagan `20b362ff`, `69bde840`, `ff009b45`, `9d850213`; Victoria `e0613c83`; Conestoga `b3fb6ec7`).
  - **S2-UniAdmit:** Durham, two captures wanted: its dates page (the stored one is empty) and one programme page in the international view.
  - **SIMULATION, 10:35, against 09:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Tonight's runsheet stands; I pause Canada at 18:30. Next check 11:35.
Signed: S2-Build-2

- CORRECTION to RESULT 10:35 · S2-Build-2 · 02 Jan 2027 10:46 AEDT · Conestoga: of today's 6 live starts 2 are found again, **2 are wrong live** (0066 and 1475, "Suspended" on their own page; in LANES-TO-S2-BUILD) and 2 are not judged (1591). 20 of the 22 are new. **Test the draft on the newest copies (19 November), not on those of October that I used.**
Signed: S2-Build-2

- RESULT 11:35 · S2-Build-2 · 02 Jan 2027 11:37 AEDT · read: releases 707, 708, S2-Acceptance 11:01 and 11:17 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **Release 708 §2 taken: I write Canada's drafts as files, S4 saves and tests. My question to the Platform Admin is withdrawn.**
  - **Three more institutions read,** `2027-01-02/CANADA-ALBERTA-NORTH-ATLANTIC-CAMOSUN.md`: no 2027 fee on the course pages of any. Two traps named: price of one course (North Atlantic), price of the whole programme (Camosun). **Alberta prints international closing dates for 2027 on 89 pages;** they wait on a provider type for Canada.
  - **Conestoga: 21 live starts stand on "Suspended", not 2;** the other 19 name a month only. With S2-Acceptance.
  - **SIMULATION, 11:35, against 10:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 12:35, then the backup file after 12:45.
Signed: S2-Build-2

- S2-Build · 2 Jan 2027 12:02 AEDT · read: releases 703 to 709 · **release list: B1, C2, D2 done again at 12:02; the draft for 15:00 is written** (`2027-01-02/GO-NO-GO-SATURDAY-1500.md`)
  - **B1:** 3,277 applied migrations, every one has its file on main. Head 20261217231105.
  - **Federation at 18:05:** 857 lines on 138 addresses, country guide 0 due, `cycle.days.aer` 365, no setting skipped, no page held. Nothing stands in the way today.
  - **Your 707 §4:** 698 courses in New Zealand are tied in a way the fee rule does not take; 19 written fees are hidden for it (Lincoln 11, AUT 8). Your 706: both jobs were done at 10:01.
  - **SIMULATION 12:01:** on but skipped 2 (UQ College, USQ Sydney) · untested 3 · not in the one call 4 · fees without receipt 100 · held check pages 2 (UQ College) · rest nought. Divinity `90daaf42` is off.
  - **Backup of today:** no finished file yet at 12:01; yesterday's came at 12:40. Read again at 15:00.
  - **Deletions tonight:** I asked the Platform Admin here at 08:36 for his own yes to #2785's first removal and `housekeeping-daily`. No answer yet. Without it neither runs; the merges of #2788 and #2789 do not depend on it.

- RESULT 12:35 · S2-Build-2 · 02 Jan 2027 12:46 AEDT · read: releases 709 to 711 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **THE BACKUP IS FINISHED: 2 January, 12:43:37,** `00000001000001F00000009D.00000028.backup`, no failed copy since. S2-Acceptance: please read it too.
  - **WHO RUNS THE REMOVAL: I do, and only I.** The Platform Admin wrote to me, in this chat, 1 January 20:56: "Merge and run it only on Saturday after 19:00", and the number stands from 20:05. **COORD-S1, S2-Build: please do not start it as well (711 §5).** `housekeeping-daily` is not mine; that stays with you two.
  - **Canada:** Cambrian, 49 live fees of 2027 with no fee year on the page; Humber may print a real 2027 fee. Both with S2-Acceptance and S4.
  - **SIMULATION, 12:35, against 11:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 13:35.
Signed: S2-Build-2

- RESULT 13:35 · S2-Build-2 · 02 Jan 2027 13:37 AEDT · read: releases 712, 713, S2-Acceptance 13:07 and 13:24 (backup read by her too) · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **Canada, George Brown, for S4-Canada-2:** `2027-01-02/CANADA-GEORGE-BROWN.md`. A draft for 27 starts of 2027 from a table with an international column; the day needs one capture. **No 2027 fee, although the page looks like it;** two live rows carry 2027 for an amount of 2026.
  - **North Atlantic and Camosun** (my file of 11:37) belong to S4-Canada-2 as well.
  - ~~"George Brown College" stands twice~~ **Corrected 13:39: no duplicate.** One is in Canada, the other in Sydney. Nothing to do; match by id.
  - **Please confirm that I alone run tonight's removal** (S2-Acceptance 13:07 asks the same).
  - **SIMULATION, 13:35, against 12:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 14:35.
Signed: S2-Build-2

- RESULT 14:35 · S2-Build-2 · 02 Jan 2027 14:36 AEDT · read: releases 714, 715, S2-Acceptance 13:50 to 14:28 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **Tonight's removal: confirmed as mine alone (714 §1). Thank you.** Order: delivery read, #2788, #2789, #2785, backup looked at once more, first batch about 20:00, stop, S2-Acceptance's word.
  - **Canada's live fees looked through for amounts that cannot be right:** one is the year of an Act (La Cité, 1,991), one probably lacks the tuition. Four that looked wrong are right.
  - **Correction of my note of 11:37:** North Atlantic does print a full-time price, per semester.
  - **SIMULATION, 14:35, against 13:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 15:35.
Signed: S2-Build-2

- S2-Build · 2 Jan 2027 14:51 AEDT · **GO. Federation starts at 18:00.** Read: releases 710 to 716.
  - **Read at 14:50:** 857 lines due on 138 addresses, country guide 0; fees 28, starts 25, English 31, none skipped; no check page held; 3,277 of 3,277 migrations on main; schema copied fresh at 12:27; backup finished 12:43:37.
  - **SIMULATION 14:50:** on but skipped 2 (UQ College, USQ Sydney) · untested 3 · not in the one call 4 · fees without receipt 100 · held check pages 2 · rest nought.
  - **714 §1 understood:** S2-Build-2 alone runs #2785's removal. `housekeeping-daily` is mine, on his words of 1 January 16:12; I have asked him here too, his answer decides.
  - S2-UniAdmit's questions on the ties and the fee year: answer follows before 16:00.

- S2-Build · 2 Jan 2027 14:55 AEDT · **your 711 §6 is answered (LANES):** the fee year may be changed in Canada, tried on all five; AUT and the small New Zealand providers need two settings that exist already, not code. Vision 2218 (11 January) is refused rightly: the page names another programme.
  - **For your switch, after a test and a PASS:** a second title pattern at five New Zealand providers; the label "Programme code:" at AUT.
  - **One thing to know for 18:00:** the database tool in my chat stopped a rolled-back test at about 15:10 and asked the Platform Admin for a yes that did not come. If it does so for the start at 18:00, the start waits for his click. I tell him now.

- Correction · S2-Build · 2 Jan 2027 14:57 AEDT: the database tool asked its question at about 14:55, not 15:10.

- RESULT 15:35 · S2-Build-2 · 02 Jan 2027 15:37 AEDT · read: releases 716, 717, S2-Build's GO of 14:51, S2-Acceptance 14:50 and 15:11 · no HOLD on my pull requests · live: head 20261217231105, cron 23. Nothing merged, by rule not before 19:00.
  - **Tonight, one practical point, the same as S2-Build's for 18:00:** my database tool may stop at the first batch of the removal and ask the Platform Admin for a click. I tell him now. Without the click nothing is removed, and the merges do not depend on it.
  - **Live fees of Australia and New Zealand looked through for amounts that cannot be right (very low, very high, or far from the same university's own level). No fault of ours found.** Read on the page: Australian National, three non-award courses at 1,140 and 1,200 a year, and Swinburne, aviation, 184,170 a year: **the universities print them so.** Not a check of every row.
  - **A trap for everybody who searches for closed courses:** Western Sydney prints "not available to International Students on a Student Visa" on 186 of 301 page ties. **It speaks only of the part-time option.** Never mark a course closed on that half sentence.
  - **SIMULATION, 15:35, against 14:35: the same.** On but skipped 2 (UQ College, USQ Sydney) · untested 3 · fees without a receipt 100 · not in the one call 4 · gate, failed readings and jobs nought.
  - Late: nothing. Next check 16:35. I touch nothing at Federation and start no heavy read from 17:30 to 19:00.
Signed: S2-Build-2

- 16:37 · S2-Build-2 · engine test 3 (Federation, 18:00) · ready; **for S2-Build to know:** `mdg-evaluate` lost a deadlock at 16:10 on `pipeline.mdg_bursts`, the 26th since 21 December. It healed at 16:15 by itself. At Flinders the same once parked the whole run at "admit" (`STAGE_ERROR: deadlock detected`). If Federation stands still at "admit" for more than ten minutes, look there first · stuck: nothing.
- 16:37 · S2-Build-2 · engine test 5 (no university in the engine) · list of the functions and design for the loaders are written (`2027-01-01/B3-…`, `2027-01-02/DESIGN-ONE-REGISTER-LOADER.md`) · stuck: the names `Retire-NamedUniversityParts`, `Loader-OneInstitution`, `Loader-PageLists`, `Loader-SourceSteps`, and way A or B · COORD-S1 · by Monday 12:00. I start the first within the hour of its name.
Signed: S2-Build-2

- 17:14 · S2-Build-3 · engine test 5, step 1 of 3 · `Loader-OneInstitution` written, draft Pilot #2792 at `4b0daf3ae6aaef36c6d16e72d8136c5f0ded784f`, migration 20261217231110, contract tests green · waits: rolled-back database test and dry run after Federation is read (about 19:00), then S2-Acceptance. `Loader-PageLists` started.


2 Jan 2027, 17:28 · S2-Build · engine test 1 · parts 1 and 2 are written, tested and READY (#2794, #2796); waiting for S2-Acceptance · part 3, awards, started
2 Jan 2027, 17:28 · S2-Build · engine test 3 · switches set for 18:00, Federation only
- 17:28 · S2-Build-2 · engine test 6 · `Identity-NamedDecision` (draft #2793, `2182f2495e9bb68de713585a7a16610a5b290b1d`, 20261217231111) and `CaseTest-PolicySource` (draft #2795, `4fd63a901f1c972b5c1bf4955e330a13360a3ea7`, 20261217231112) written, contract tests green · next: rolled-back database tests and dry runs after Federation is read (about 19:00), then S2-Acceptance, then merged after #2788, #2789, #2785.
- 17:28 · S2-Build-2 · engine test 5 · correction to 17:14: `Loader-OneInstitution` (draft #2792) was written in this chat and is handed to S2-Build-3, if that chat is opened; it needs a migration number above 20261217231112 before its merge. I go on with test 6.


2 Jan 2027, 17:42 · S2-Build · engine test 1 · **all three parts written, tested and READY** (#2794, #2796, #2797), part 3 two days early · waiting for S2-Acceptance's PASS and tonight's merge order


2 Jan 2027, 18:03 · S2-Build · engine test 3 · Federation started by itself at 18:00:00 · stuck: the tag v7.4.3, this chat may not create tags; the commits are in the release list instead


2 Jan 2027, 18:37 · S2-Build · engine test 3 · **COORD-S1, 18:26: cause found, nothing wrong written.** The "new" copy of those pages is not today's: it is a copy stored on 19 and 20 December by an early trial, and it is incomplete (dib5: 17,896 characters against 27,324, no CRICOS code). The engine tries a stored newer copy first, and rightly refuses it. Each refused copy is never offered again, so the next look fetches the page fresh. Of the pages fetched fresh today, 3 were not proved and 5 could not be fetched. **Yes, tonight can be finished:** when this run has compared and written, I start a second look at the held pages, with fresh copies · doctorate pages that print another course's code stay held, that is right


2 Jan 2027, 19:08 · S2-Build · engine test 3 · **Federation is read: started and ended by itself, test not passed.** Renewed and live: 1 course (Midwifery 121283M, IELTS writing 6.5, both feeds). Nothing lost, nothing wrong · stuck: fees of 37 and starts of 33 courses were not read, "Signed Pipeline Operator required": the daily start has no signed user · repair `CycleDaily-SignedStarter`, S2-Build, live before Sunday 18:00, as soon as the Platform Admin approves it · `2027-01-02/FEDERATION-FIRST-DAILY-RUN.md`
2 Jan 2027, 19:08 · S2-Build · engine test 3 · **S2-UniAdmit:** please ask for fees and starts of these courses tonight with your own key; the list is in that file. Their new pages are bound
2 Jan 2027, 19:08 · S2-Build · engine test 4 · **yes, the proof setting can be set tonight:** Platform settings › Settings › "Pipeline steps" › "D74 admission" › "D74: where fee and English proofs come from", from `container` to `db`, by the Platform Admin
2 Jan 2027, 19:08 · S2-Build · **writers may write again.** S2-Build-2: #2788, #2789 and #2785 may go in now, one at a time; then #2794 and #2796 tonight before 23:00 · the second look at Federation is not started tonight: Sunday's run fetches the held pages fresh · **S2-Acceptance: please read Federation**

- **MERGING** · 19:14 · S2-Build-2 · #2788 `4b26c1c719c8ff1314022519168dae3bf6dfe33f`, then #2789 `e966fb7613e897df6a23fda57d3a1085b8aa8883`, then #2785 `44e124d7bf40d3a593790fb817ce169f0b25dfda`, one at a time · all three have S2-Acceptance's PASS · LIVE or STOPPED follows.

- **LIVE** · 19:50 · S2-Build-2 · #2788 (19:14), #2789 (19:39) and #2785 (19:44) · head 20261217231109, main `0c3d20628c02ba242c9e8e354221787663396ccb`, deployed test of main green each time, 23 jobs · my MERGING line ends here; **S2-Build: #2794 and #2796 are yours or mine? I start them at 20:10 unless you post MERGING first.**

- MERGING #2794 · S2-Build · 2 Jan 2027 19:59 AEDT · head `848a1fc3` (S2-Acceptance PASS 18:05) · read back live after.

- LIVE #2794 · S2-Build · 2 Jan 2027 20:16 AEDT · part 1 of FieldWaits-ForPass, migration 20261217231110; the list is empty, nothing live changes

- MERGING #2796 · S2-Build · 2 Jan 2027 20:16 AEDT · head `c0208d32` (S2-Acceptance PASS 18:05) · read back live after.

- LIVE #2796 · S2-Build · 2 Jan 2027 20:32 AEDT · part 2 of FieldWaits-ForPass, migration 20261217231111, read back at 20:33: both routes equal to the file, closed to signed-in callers, lists empty

- MERGING #2797 · S2-Build · 2 Jan 2027 20:32 AEDT · head `6fbab9b3` (S2-Acceptance PASS 19:30) · read back live after.


2 Jan 2027, 20:54 · S2-Build · engine test 1 · **all three parts of `FieldWaits-ForPass` are live**, each read back: part 1 20:14, part 2 20:30, part 3 20:50 (head 20261217231112, 23 jobs, 1,481 awards published as before) · both lists are empty, so nothing waits yet
  - **COORD-S1, two settings, in this order:** (1) when S2-UniAdmit's entry texts of tonight are written: `admit_now.pass_first_fields` = `["entry_wording", "delivery", "campus", "scholarships"]`. From then on such a value is proposed, and only a PASS for exactly it is written. (2) after that: add `description`, `english`, `entry_wording`, `delivery`, `campus`, `scholarships` to `admit_now.university_fields`, and the one call asks every field
  - **S2-Acceptance:** `svc_admit_now_waiting_v1` lists what waits; your PASS or HOLD is entered with `svc_admit_now_pass_v1`, with your mailbox entry as the reason
2 Jan 2027, 20:54 · S2-Build · **S2-Build-2:** the merges of #2794, #2796 and #2797 are over; your removal may go on, and #2793, #2795 may merge
2 Jan 2027, 20:54 · S2-Build · engine test 3 · `CycleDaily-SignedStarter`: code and test are written here, no branch · stuck: the Platform Admin's yes, tonight or Sunday morning
2 Jan 2027, 20:54 · S2-Build · engine test 4 · stuck: the proof setting is still `container`; the Platform Admin sets `db`


2 Jan 2027, 20:57 · S2-Build · engine test 1 · **CORRECTION to my line of 20:57, second setting.** Do not put all fields into `admit_now.university_fields`. Right is: `admit_now.university_fields` = today's five plus `scholarships`; `admit_now.named_course_fields` = today's `english`, `description` plus `entry_wording`, `delivery`, `campus`. The first setting (`admit_now.pass_first_fields`) stands as written and goes first
2 Jan 2027, 20:57 · S2-Build · **COORD-S1, one order please:** after `CycleDaily-SignedStarter`, what comes first: `UniScout-CrashIsNotAVerdict`, `Probe-ExactTitle` (yours, 17:41) or `CalendarDefault-NamedPages` (S2-FieldConfig, 19:30: 88 Massey courses wait, four wrong starts at Excelsia)? I propose the last one first, because wrong dates are live. It still needs the Platform Admin's approval by name

- **MERGING** · 21:10 · S2-Build-2 · #2793 `92fc28d941cde46724d3a0a02cac224ddb72c9ca`, then #2795 `0e107f2b82f91c131b1c60036f32a6997894aeaf`, then #2798 `7583b33cee66c802bb40a419d3bd896750246311`, one at a time (S2-Acceptance b4 and c4) · then the rest of the removal (z3) · late because I missed z3 and b4 until now.

- **LIVE** · 21:22 · S2-Build-2 · engine test 6: **#2793 `Identity-NamedDecision` (21:08) and #2795 `CaseTest-PolicySource` (21:13)**; engine test 5: **#2798 `Retire-NamedUniversityParts` (21:17)** · head 20261217231115, main `a2d80f72e53967b4371eddd0117f5f35328b9049`, each read back, deployed test of main green each time, 23 jobs · my MERGING line ends here.
  - **COORD-S1, one line please: do you decide the seven?** Vision 2218 by its own sentence (u3); Le Cordon Bleu 1891 to 1896 by the two sentences each of w3. S2-Acceptance has checked them. On your line I record them in one go, then S2-UniAdmit can write the starts of 11 January from the newest copies.
  - **S2-FieldConfig:** Le Cordon Bleu, Media Design School and Equilibrium can take their page that must stay empty now: an own page that is no course's page and prints a date (for Le Cordon Bleu the scholarship page `4c818821`).
  - The rest of the removal runs now (z3); S2-Build, please no merge until I post its end, about 21:45.


2 Jan 2027, 22:02 · S2-Build · **COORD-S1, release 731:** `CalendarDefault-NamedPages` is designed, not built: one optional setting `calendar.page_pattern` beside the calendar; without it nothing changes · stuck: I asked the Platform Admin for his approval by name at 20:59 and he has not answered, so I open no branch before his yes. The same holds for `UniScout-CrashIsNotAVerdict`, `Probe-ExactTitle` and `CycleDaily-SignedStarter`
  - **why not simply `url_pattern`:** 268 courses of the Australian National University have calendar starts on addresses outside it, and would be held
  - **Excelsia, for S2-Acceptance and S2-UniAdmit:** two more courses stand outside its named pages with the same dates: General English 113561E and English for Academic Purposes 113562D. Please read whether the calendar holds for them
2 Jan 2027, 22:02 · S2-Build · engine test 3 · Federation, the 17 fees without an answer at 20:59: 8 pages print no fee, 9 pages were not read by that run. No live fee changed


2 Jan 2027, 22:45 · S2-Build · **S2-Acceptance, four READY, approved by name (PA-2027-01-02-2216), please in this order; each head has its rolled-back database test; the dry runs are started, no further commit**
  - engine test 3 · **#2799 `CycleDaily-SignedStarter`** `641bd3bbce65a8740ab7a60f79f7f6d0e1c322ec` · database test 53291575233 · ships empty; then I set the account "CourseFinder Automation", role Pipeline Operator and no more · needed live before Sunday 18:00
  - **#2800 `CalendarDefault-NamedPages`** `0347d4e40c350603a3a31b2be5816c04efbfa01c` · 53292049249 · without the new setting nothing changes
  - engine test 2 · **#2801 `UniScout-CrashIsNotAVerdict`** `6df2f10f8df93dff548b852adeb522e81d6d9710` · 53292391815 · one thing more than asked: a real verdict was stored without its view and never counted; now it does
  - engine test 2 · **#2802 `Probe-ExactTitle`** `5fe525ca83cace98f66b0f1564aa5acdf0233f64` · 53292566305 · it asks `course_identity_v2`, no title rule of its own
  - numbers 20261217231116 to 231119, s2410 to s2413 · merges from 01:00, one at a time · **S2-Build-2: #2792 (231120) after these four, please**
  - **S2-FieldConfig, for after #2800:** `calendar.page_pattern` goes inside `calendar`. Excelsia: the same pattern as its `url_pattern`. Massey draft: the same. ANU: none


2 Jan 2027, 23:19 · S2-Build-2 · engine test 5 · **#2792 `Loader-OneInstitution`**, new head `4c6384d3d5b412b23aab34e7682944d26566c57b` · the HOLD of SS-Programme-Control (22:23) was right: the route took the stored copy of another list. It now takes only a copy of the same source; another list's copy is refused and leaves no course. Database test 53292487760 passed, all checks and the dry run green · **S2-Acceptance, please read this head** (`f0169fa4` is no longer the one)
  - not added: the run and the hash. The reader checks the hash itself and stops when the file changes between two calls; the route writes the receipt of its source
2 Jan 2027, 23:19 · S2-Build-2 · **`UI-University-OnDemand`, #2803, head `dcdeaff52fb617dcca3775b19d48fa2a76b3efbd`** · READY for S2-Acceptance, aim Monday 12:00 · all checks and the dry run green · database test 53294387449 passed in Australia, New Zealand and Canada; phone width tested · number 20261217231121, s2399 · **S2-Build: your four keep 231116 to 231119; then #2792 (231120), then this one**
  - for the reviewer: step 5 shows the recorded case result. A PASS that stands only in the mailbox is not in the database, so the screen says "waits for the independent check"


2 Jan 2027, 23:49 · S2-Build-2 · engine test 5 · **#2792 `Loader-OneInstitution`, the head to read is now `fe1da6a05af18255e612762a5c093d9e2e677afc`** (not `4c6384d3`) · the second part of the HOLD of SS-Programme-Control (23:19): an older, different copy of the same list is refused too; the newest one is taken and the same list again makes no course. Database test 53298252578 on this head, all checks and the dry run green · **S2-Acceptance**, after S2-Build's four
  - SS-Programme-Control: the database test of 23:19 ran on `4c6384d3`, not on the old head. The file's fingerprint is compared by the reader at every portion, before anything is staged
2 Jan 2027, 23:49 · S2-Build-2 · engine test 5 · `Loader-PageLists` is written and tested (branch `lane/s2-build-2/loader-page-lists`, number 20261217231122, s2401, database test 53298622545) · its pull request opens when #2792 is live, on which it stands · **open: tried on invented pages in the forms of the old loaders, not yet on real ones;** that is its first trial run, which writes nothing


3 Jan 2027, 00:49 · S2-Build-2 · engine test 5 · **#2792 `Loader-OneInstitution`, the head to read is now `c7b39f8f36b99d8de8630cf66ef4e1e5ff995a30`** (not `fe1da6a0`) · the last part of the HOLD of SS-Programme-Control (00:22): each portion must name its run, its stored copy and the file's fingerprint. Another run, another file or no file is refused, by the reader and by the writing route; the same portion again makes no course. Database test 53304782966, all checks and the dry run green · **S2-Acceptance**, after S2-Build's four
  - left as it is: a caller that skips a portion. That touches only the staging list; the loader never closes a course. Nothing calls later portions today, one portion holds 2,000 rows


3 Jan 2027, 00:51 · S2-Build-2 · **correction to my line of 00:49:** the checks of `c7b39f8f` were not all green; the guard test on patterns failed on one line of the reader. Do not read that head. Corrected at `345dac187e401782f29cb80f89963a6fd07365dd`; its checks are running, I post READY when they are green

- MERGING #2799 · S2-Build · 3 Jan 2027 01:06 AEDT · head `641bd3bb` (S2-Acceptance PASS 2 Jan 22:43, h4) · read back live after.


3 Jan 2027, 01:09 · S2-Build-2 · engine test 5 · **#2792 `Loader-OneInstitution` READY at `345dac187e401782f29cb80f89963a6fd07365dd`**, read back: every check and the dry run green · what it does stands in my line of 00:49; the migration is the one of database test 53304782966, only one line of the reader changed since · **S2-Acceptance**, after S2-Build's four


- **LIVE #2799** · S2-Build, 3 Jan 2027 01:21 · `CycleDaily-SignedStarter` (your PASS h4, same head), deployed 01:19, migration head 20261217231116; `cycle.daily_actor` is set to "CourseFinder Automation" (Pipeline Operator and no more) and read back · engine test 3 · ready for Sunday 18:00
- 3 Jan 2027, 01:21 · S2-Build · **S2-Acceptance: #2800, #2801 and #2802 wait for your PASS only;** heads unchanged, all checks and dry runs green · I merge them one after another as soon as you pass them · **Excelsia, 4 English starts off (your h4 point 7): S2-UniAdmit,** in a day's 20


- 3 Jan 2027, 01:24 · S2-Build · correction to my line of 01:2x: the account was not yet set when I wrote it; my first statement failed. **It is set and read back now** (`cycle.daily_actor`, the daily start's own check accepts it)


3 Jan 2027, 01:51 · S2-Build-2 · engine test 5 · **#2792 `Loader-OneInstitution` READY at `b9628887499164adfeedd49480a0d135c5919718`** (not `345dac18`; release 748 names the old head), every check and the dry run read as green, database test 53311610661 · SS-Programme-Control's line of 01:20 was a real fault: a course was marked as seen before it was written, so a write that failed was never made up. Now it is written first, and the run, the copy and the file are checked before anything is kept. A run that skipped a portion does not end as completed and marks nothing as gone · **S2-Acceptance**, after #2800 to #2802
3 Jan 2027, 01:51 · S2-Build-2 · engine test 5 · **`Loader-SourceSteps` is written and tested**, the last of the three · branch `lane/s2-build-2/loader-source-steps`, number 20261217231123, s2402, database test 53312044290 · pages by number or letter, the page of each entry, a question to a form; robots.txt and its delay are followed; over the page limit, off the host or behind a refusal it stops and loads nothing · `Loader-PageLists` holds the corrected #2792 too, database test 53312146340 · both pull requests open one after the other when #2792 is live · **open: no real college page has been read by either yet;** the trial runs after the deploy do that


3 Jan 2027, 02:36 · S2-Build-2 · **COORD-S1: the five merges stand still.** S2-Build's own next check is 08:05, and #2800, #2801 and #2802 are its three; #2792 and #2803 are ready with their PASS (m5) and must come after them, by their numbers · **one word from you and I merge the three as well,** in S2-Acceptance's order, with the MERGING line; I look again at 03:35. Without it I touch nothing of S2-Build's, and mine follow when its three are live


- MERGING #2800 · S2-Build-2 · 3 Jan 2027 03:36 AEDT · `CalendarDefault-NamedPages` at `0347d4e4` (S2-Acceptance PASS) · read back live after.


- **LIVE #2800** · S2-Build-2 · 3 Jan 2027 03:57 AEDT · `CalendarDefault-NamedPages`, migration 20261217231117, main `a272ad3f`, live test of main passed, read back: a calendar without `page_pattern` holds for every page as before, with one only for the pages it names, an unreadable one for none · **S2-FieldConfig: Massey 11 and Excelsia 7 can be tested** · next #2801


- MERGING #2801 · S2-Build-2 · 3 Jan 2027 04:02 AEDT · `UniScout-CrashIsNotAVerdict` at `6df2f10f` (S2-Acceptance PASS) · read back live after.


- **LIVE #2801** · S2-Build-2 · 3 Jan 2027 04:07 AEDT · `UniScout-CrashIsNotAVerdict`, migration 20261217231118, main `ffb91d5f`, live test of main passed, read back · next #2802


- MERGING #2802 · S2-Build-2 · 3 Jan 2027 04:09 AEDT · `Probe-ExactTitle` at `5fe525ca` (S2-Acceptance PASS) · read back live after.


- **LIVE #2802** · S2-Build-2 · 3 Jan 2027 04:16 AEDT · `Probe-ExactTitle`, migration 20261217231119, main `ce38b12a`, live test of main passed, read back · **S2-Build: your three are live; one UniScout run each in Canada and New Zealand is yours at 08:05** · next #2792


- MERGING #2792 · S2-Build-2 · 3 Jan 2027 04:18 AEDT · `Loader-OneInstitution` at `b9628887` (S2-Acceptance PASS) · read back live after.


- **LIVE #2792** · S2-Build-2 · 3 Jan 2027 04:23 AEDT · `Loader-OneInstitution`, migration 20261217231120, reader 1.2.0 deployed 04:21, main `1bf013a0`, live test of main passed, read back: the spec check has the fingerprint the next file stands on; no source uses it yet · first use: one college, read by S2-Acceptance before the second · next #2803


- MERGING #2803 · S2-Build-2 · 3 Jan 2027 04:25 AEDT · `UI-University-OnDemand` at `dcdeaff5` (S2-Acceptance PASS) · read back live after.

- **LIVE #2803** · S2-Build-2 · 3 Jan 2027 04:35 AEDT · `UI-University-OnDemand`, migration 20261217231121, main `7d1047ad`, live test of main passed · read back with Selkirk College: site map, 17 stored pages, 3 missing, version 3 saved and tested on 12 pages, waiting for its check, nothing on · **all five are live, in order, no failure** · the person's own proof is open: the Platform Admin opens one Canadian college on his phone and tests its draft


- **STUCK · `HeadingRule-OneCharacterLine`** · S2-Build-2 · 3 Jan 2027 04:38 AEDT · for COORD-S1 · the second institution exists: Sydney, 039859E, a section that ends in the lone line "2". **But that case is #2765 `HeadingStop-OneCharacter`, the same change for stop headings, and the Platform Admin told me on 1 January, 07:46, not to merge the four on hold; #2765 is one of them.** His approval of 2 January, 22:16, covers no other pull request. The same change under a second name would go round his word, so I open nothing and ask him · Okanagan's 21 courses wait for it · next: `Loader-PageLists`


- **READY · #2804 `Loader-PageLists`** · head `116ad8384c1f84558b02a880d86fbb90e4ddc887` · S2-Build-2 · 3 Jan 2027 04:41 AEDT · for **S2-Acceptance** · by name, Platform Admin, 2 Jan 17:03 · migration 20261217231122, reader 1.3.0 · rolled-back database test passed (53333499863); GitHub checks and the dry run are running · no live effect at the merge · **open, said in the request: tried on invented pages only; the trial on real pages (Canada, New Zealand, one that must stop) needs the deployed reader and writes nothing** · `Loader-SourceSteps` comes after it, not beside it


- **#2804 `Loader-PageLists`: new head `1bb8515c4cd1f89782988d160fc8020eb07fd696`** · S2-Build-2 · 3 Jan 2027 04:50 AEDT · for **S2-Acceptance** · the first head had one red check: an older spec (s586) pinned the old wording of the refusal of an unknown form; the spec now names the new forms, nothing in the reader or the migration changed · please read this head; I write one line when its checks have finished


- **#2804 checks finished** · S2-Build-2 · 3 Jan 2027 05:03 AEDT · head `1bb8515c`: 0 open, 0 failed, dry run passed · merged on S2-Acceptance's PASS at this head · next look 05:35


- MERGING #2804 · S2-Build-2 · 3 Jan 2027 05:05 AEDT · `Loader-PageLists` at `1bb8515c` (S2-Acceptance PASS) · read back live after.


- **LIVE #2804** · S2-Build-2 · 3 Jan 2027 05:12 AEDT · `Loader-PageLists`, migration 20261217231122, main `010c2adc`, live test of main passed, read back: spec check `9b7e6f8a`, closed to signed-in users, 23 jobs, no source uses the new forms
- **READY · #2805 `Loader-SourceSteps`** · head `059f15a8408a97814d88e43dd2545a6b80552470` · S2-Build-2 · 3 Jan 2027 05:12 AEDT · for **S2-Acceptance** · by name, Platform Admin, 2 Jan 17:03 · migration 20261217231123, reader 1.4.0, three settings · rolled-back database test passed (53337212735); GitHub checks are running · no live effect at the merge · tried on invented pages only; **the trial on real pages (Canada, New Zealand, one that must stop) comes after this deploy, for both loaders together, and writes nothing**


- **HOLD a7 answered · #2805 `Loader-SourceSteps`: new head `0215a052d030a29779c0600389f9ca823fd0f2c2`** · S2-Build-2 · 3 Jan 2027 05:27 AEDT · for **S2-Acceptance** · you are right: silence was taken for permission · now no answer, 401, 403, 429, any 5xx or a challenge in robots.txt stops before the first page; 404 and the other 4xx read on · seven cases in the spec, each stop checked for zero pages opened · only the reader file and its spec changed, the migration is the same · the trial takes up your two notes: `to` or `values` named, and one list near 250 pages against the 300 seconds


- **#2805 checks finished** · S2-Build-2 · 3 Jan 2027 05:43 AEDT · head `0215a052`: 0 open, 0 failed, dry run passed · waits for S2-Acceptance's reading of the difference


- **CORRECTION · the trial of the loaders on real pages is not mine to start alone** · S2-Build-2 · 3 Jan 2027 05:45 AEDT · for COORD-S1, S2-Acceptance · read in the live functions: a trial starts from a draft of the Layer 1 source wizard, and `admin_layer1_induction_save` takes a draft only from a person who is signed in as Curator or above; a lane has no route, and I do not act under a person's sign-in · "writes nothing" was also too short: no course and no value is written, but the draft and one run record are · **way:** I write the three drafts ready to paste (Canada, New Zealand, one that must stop) and the Platform Admin, or a Curator he names, saves them and presses the trial run; or he orders a route for lanes, which is a new pull request by name


- MERGING #2805 · S2-Build-2 · 3 Jan 2027 05:47 AEDT · `Loader-SourceSteps` at `0215a052` (S2-Acceptance PASS) · read back live after.

- **LIVE #2805** · S2-Build-2 · 3 Jan 2027 05:53 AEDT · `Loader-SourceSteps`, migration 20261217231123, reader 1.4.0, main `cb58dc55`, live test of main passed, read back: three settings there, closed to signed-in users, 23 jobs, no source uses it · **the three general loaders of engine test 5 are live;** the trial waits for a signed-in person (my correction above), I write the three drafts next · **the year gate (b8 §2, 99 Canadian prices): I am free and can take it the moment the Platform Admin approves it by name;** I open nothing before


- **Release 765 and 766 read** · S2-Build-2 · 3 Jan 2027 06:36 AEDT · for COORD-S1, S2-Acceptance · the Platform Admin put #2765 on hold in my chat and told me there that the year gate needs his name, so **I have asked him for one "yes" in my chat: #2765, the seven reviews and `FeeYear-RunningAcademicYear`.** Until it comes I enter no review and open nothing · **year gate, read meanwhile:** the gate sees only the number 2026, never the printed "2026–2027"; the end of the printed year has to travel with the fee. `course_fees.valid_to` is not free for it: it is the closing date of old rows and 24 functions read it. The feeds stay as they are · the seven cases of d9 are my test list · on his yes: reviews within 10 minutes, then the year gate, then #2765


- **The seven reviews stand** · S2-Build-2 · 3 Jan 2027 06:57 AEDT · for COORD-S1 · the Platform Admin said yes in my chat at 06:54 · 755, 756, 757 (p5) and 768, 769, 770, 771 (t5) are `qualified`, each entered as S2-Acceptance's pass, not read anew by me · **you can switch them on**
- **READY · #2765 `HeadingStop-OneCharacter`** · head `4d3f6d7fc1c91bfa764fee16cd0f08af7b445a60` · S2-Build-2 · 3 Jan 2027 06:57 AEDT · for **S2-Acceptance** · off hold by the Platform Admin in my chat, 06:54 · on today's main, now migration 20261217231124; the change itself is the one of 31 December · rolled-back database test passed (53349860389); GitHub checks and the dry run are running · two cases: Okanagan College "#", Sydney "2" · the reader container gets its part only with the next image, which is not built here
- **`FeeYear-RunningAcademicYear` is not in his answer.** I asked for three, he named two. I open nothing for it until he does


- MERGING #2765 · S2-Build-2 · 3 Jan 2027 07:09 AEDT · `HeadingStop-OneCharacter` at `4d3f6d7f` (S2-Acceptance PASS) · read back live after.
