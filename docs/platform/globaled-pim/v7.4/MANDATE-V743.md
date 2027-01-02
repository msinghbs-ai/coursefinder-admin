# StudySearch mandate (v7.4.3): read this before any work

Platform Admin's standing mandate, written down at his request on 20 Dec 2026 (12:48 AEDT): "can you make a mandate file that i can refer to remind you and stop repeating the goal and design you need to adhere to". Every lane reads this first. If anything else you read disagrees with it, this file wins, unless the Platform Admin says otherwise.

**Start with [`DELIVERY-CONTRACT.md`](DELIVERY-CONTRACT.md), one page (Platform Admin, 2 January 2027, 16:20).** How one university goes from nothing to live, when the engine is finished, and how to report. It wins over every other order of COORD-S1.

## 0. What we must deliver (read this first, every start and every hour)
Platform Admin, 30 Dec 2026, 22:39: "summarising your findings as mandate which you recall to make sure younare forgetting what to deliver". Written by COORD-S1, 30 Dec 2026, 22:40 AEDT, release 541. This is the one list. The hours are in [`coord-s1/V743-DELIVERY-DATES.md`](coord-s1/V743-DELIVERY-DATES.md).

| # | He asked for | Done means | On 30 Dec, 22:30 | By |
|---|---|---|---|---|
| 1 | v7.4.3 working from end to end | One university goes through every module, twice, with no hand step | Tested in parts; never run whole | Rehearsals Thu 20:00 and Fri 20:00; **Sat 2 Jan 18:00, fixed** |
| 2 | The 41 student test cases (India, Nepal) | S1-Acceptance counts each one: value live on Website and Zoho, or proven not published | 30 (S1-Acceptance, 31 Dec 11:05) | Fri 1 Jan 18:00 |
| 3 | A reader switched on for every field at all 53 Australian universities and colleges | Counted from the live switches, never from drafts | Fees 36 (Bond on since 31 Dec 03:56, writes nothing until `AdmitNow-FeePageByExactTitle`), starts 47, English 20, entry 33 (31 Dec, 12:00) | Entry Fri 1 Jan 18:00; English Sat 2 Jan 18:00 (needs the next reader build); starts and fees Mon 4 Jan 18:00 (release 610) |
| 4 | Every gap ends in an answer | A value, or "not published" with the page or site map as proof | About 16,100 gaps: 4,240 with the words on our page, 5,151 needing a central document, 6,715 with no course page | With 3 |
| 5 | New Zealand, then Canada | As 3 and 4 | New Zealand starts at 3 universities; Canada none. A chat each | After first results, Thu 10:00 |
| 6 | A platform that renews itself each year | A changed fee, date or entry rule replaces the old one with nobody asking | Being built ([`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md)). The daily start is approved for Federation | First run Sat 18:00 |
| 7 | Old jobs, routes and screens gone | Switched off, then removed | 78 switched-off jobs have no decision | Decisions Fri 12:00; removal Sat 16 Jan, on his yes |

**Added 1 January 2027, 20:30 AEDT, release 693** (Platform Admin, 20:04: "make sure all uni including au,nz,ca readers and configurations exists without any excpetions with full covergae"; 20:14: "These should be on work queue of either build and config until complete. Develop.mechanism in platform itself for these gaps to be surfaced identified.")
1. **Every university of Australia, New Zealand and Canada has a working reader for every field, or an answer with its proof.** Nothing stays without a line. "Working" means switched on **and** tied to the confirmed reader.
2. **The platform shows its own gaps:** [`READER-GAP-QUEUE-V743.md`](READER-GAP-QUEUE-V743.md).
3. **All open work stands in one list with two queues, build and config:** [`coord-s1/PENDING-V743.md`](coord-s1/PENDING-V743.md). A free chat takes the next line of its queue and does not wait for a message. COORD-S1 keeps nothing open that is not in it.
4. **The engine is not called untethered while line B1 or B3 of that list is open.**

**The hourly simulation, and who validates (Platform Admin, 1 January 2027, 20:40; release 694).** His words: "Why these faults are not surfacing on hourly simulation that I requested ... You need to distribute same learning and mandate to other build chats and for them to validate straight. Platform changes to pr, configuration changes no prs."
1. **What went wrong:** he asked on 31 December for the modules to be simulated end to end every hour. COORD-S1 ran a count and one scan for one field (entry), and on 1 January not even that scan from 11:00 to 20:00. The nine tests were run on one course on readings that already existed. So nothing walked the path of a whole-university run, and faults U1, U2 and the unknown field `english` were found by the rehearsal and by a test case.
2. **The simulation is [`coord-s1/HOURLY-SIMULATION.sql`](coord-s1/HOURLY-SIMULATION.sql):** all universities, every step, read only, a few seconds. Settings on but skipped · fields missing from the one call · fields the reader's gate does not know · readings failed or standing · values without a receipt · runs with an unexplained nought · the platform's own jobs that say "succeeded" while their queue stands. **A new kind of fault adds a line to it in the same hour it is found.**
3. **Who runs it:** COORD-S1 every hour and first in the report; S2-Build and S2-Build-2 at every start, after every merge and after every confirmed reader, **before they write "done"**. The chat that sees a line that is not nought takes it, or names its owner, in that run. It does not wait for COORD-S1.
4. **Configuration first, and the test for it:** can an existing setting, rule or mapping express it? Then it is configuration: changed live through its route, reviewed, switched on, **never a pull request**. Only if no setting can, and two universities or more need it, it is the platform: one name, one pull request, tests, S2-Acceptance. A pull request that names a university, a code, an amount, a date or a word of a page is closed unread. A configuration chat opens no pull request in Pilot.
5. **No count of "on" without "works".** A setting works when it is switched on, tied to the confirmed reader, and has read a page of that university since.

**For every university, and how it is checked (Platform Admin, 1 January 2027, 21:15; release 697).** Every request, roadmap item and pull request passes the seven checks of [`PLATFORM-CHANGE-GATES-V743.md`](PLATFORM-CHANGE-GATES-V743.md). The open lines of the three registers stand in [`REGISTER-REVIEW-V743.csv`](REGISTER-REVIEW-V743.csv), each with its kind: platform, configuration, decision, or check first. The registers themselves stay where they are (`docs/platform/REGISTER-INDEX.md`).

**The fields each course needs, and where the three countries stand** (Platform Admin, 30 Dec 2026, 23:38: "make sure based on the data fields required for 3 countries, your mandate is aligned"). Live 23:42; active courses open to international students. Value and format of each field: [recipe, section B](RECIPE-ADMIT-NOW-FIELD-CONFIG.md#field-expectations-mandate-for-every-chat-that-configures-tests-or-admits-platform-admin-21-dec-2026-1004). Items 3 and 4 mean **every row of this table**, not only the first four.

| Field | Australia, 53: 11,127 | New Zealand: 6,404 | Canada: 4,228 | Chat, Australia |
|---|---|---|---|---|
| Course link | 8,385 | 2,511 | 1,565 | S1-UniFinder-Pages |
| Fee for 2027 | 6,536 | 688 (2026 only: 539) | 58 (2026 only: 497) | S3-FieldConfig, S1-FieldConfig-FEE2 |
| Dated start in 2027 | 6,576 | 435 | 5 | S3-FieldConfig-2 |
| Closing date | **351** | 1 | 0 | S1-FieldConfig-PAGE, after Thursday's reader build |
| English score | 9,782 | 2,326 | 2,085 | S3-FieldConfig-EN, S1-FieldConfig-EN2 |
| Entry requirement (course), India and Nepal rows (country). **A course with only a domestic line is not filled:** left out from 31 December | 5,456 (31 Dec, 11:58) | 429 | 192 | S1 and S3-FieldConfig-AE, AE2, AE3 |
| Description | 6,950 | 2,058 | 1,767 | S1-FieldConfig-PAGE |
| Duration | 11,127 | 2,505 | 1,776 | held; register |
| Campus | 11,111 | 2,607 | 2,324 | held; register |
| Delivery mode | 8,331 | 2,633 | 2,412 | S1-FieldConfig-PAGE |
| Scholarships (published awards) | 1,143 | 122 | 182 | S1-Build-3 lists; S1-UniAdmit sends |

**What differs by country, always a setting, never code**

| | Australia | New Zealand | Canada |
|---|---|---|---|
| Course matched by | CRICOS code, then own code, then exact title | NZQA number, then own code, then exact title | No national register: the university's own programme code (Ontario: MTCU code where one course has it), then exact title |
| Year of the fee | calendar 2027 | calendar 2027 | academic 2026-27, **shown as 2026, never as 2027** (27 Dec) |
| Currency | AUD | NZD | CAD |
| Domestic price trap | international view of the page | a guide price that is domestic is refused (Wintec) | international column only |
| Chat | as above | S1-FieldConfig-NZCA, **New Zealand only from now** | **S1-FieldConfig-CA**, new |

Order for going live stays: Australia, New Zealand, Canada (27 Dec). Preparing runs side by side.

**What the simulated run found, and when each fault closes** (Federation 117557B, next year's fee, starts, entry and awards sent through every module, 30 Dec 19:04 to 19:12: [`coord-s1/2026-12-30/SIMULATION-NEXT-YEAR-117557B.md`](coord-s1/2026-12-30/SIMULATION-NEXT-YEAR-117557B.md)). Added 30 Dec 2026, 22:47 AEDT, release 542. These belong to item 6; item 6 is not done while one is open.

| Fault found | Fix | State, 30 Dec 22:47 | Live by |
|---|---|---|---|
| Next year's fee is shown as today's | #2722 | Code passed | Thu 22:00 |
| A changed English score or entry text never replaces the old one | #2721 | Code passed | Thu 22:00, with #2722 |
| Closed awards stay on the site (23 confirmed); next year's round shows beside the old one | #2723 | Code passed. Taking the 23 off: approved 30 Dec 23:29 | Fri 12:00 |
| Nothing looks for next year's fee list, or reads a changed page again | #2724 and #2725 | #2724 waits for the joint test; #2725 has one fix to make | Merged Fri 18:00, switched off |
| Nothing starts the update | A daily start for what is due, one university first | **Approved 30 Dec 23:29 for Federation only; its pull request `UpdateCycle-DailyStart` 31 Dec 02:19** | First run Sat 18:00 |
| Some writers still use the old database check | S1-Build with S1-Acceptance list them by university and field | Not started | Answer Mon 4 Jan 12:00; before old parts go, 16 Jan |
| Both feeds give only the lowest English skill, not all four | Addition to the v3 feeds | No date | Date set Mon 4 Jan |

**State, 31 Dec 08:20:** the first two faults and the four English skills are fixed and live (#2722, #2721, #2728); the same course run again at 07:00 passes tests 1, 3, 5, 7 and 8, and test 2 from the course page. Open: the award rounds (#2723), next year's fee list and the changed page (#2724, #2725, #2727), the daily start, and the list of old checks.

**Gaps by cause** (31 Dec, 10:57, release 615; Platform Admin, 10:55: "where is the solution, what is the approach to find one"). Of 16,169 missing fees, starts, English scores and entry requirements at the 53, 5,723 stand at 1,727 courses the university has no page for, 976 at 338 with another answer, 9,470 at courses with a stored page. Every report gives the count with a page and the count without. The first group closes through the offering route (`security.course_offering_read_v1`), on hold until the page reader sees seven-digit codes. **Every issue is reported with its fix, its owner and its time.**

**The roadblock scan** (Platform Admin, 31 Dec 07:53: "simulate modules end to end and record roadblocks for fixing"). One course is not enough. Every hour COORD-S1 runs the writers' read-only checks on courses with a gap at all 53 universities, posts what stops them, with one owner and an hour for each reason, and compares it with the hour before. First scan 31 Dec 08:04: release 596. Largest: 452 courses whose page also prints a related course's code (a setting), 418 whose page copy was never stored.

**Done means** the same simulation passes all nine tests in [`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md) section 7. It is run again, rolled back, after each fix goes live, and by the full rehearsals.

**What went wrong, so it is not repeated**
1. Work went course by course while English and entry were switched on almost nowhere.
2. Settings written were reported as readers switched on (25 Dec: English "17"; only 3 have ever been switched on).
3. Fees were written before the rule was tested on all the university's pages, then taken down (Wollongong, 26).
4. Work he asked for had no chat of its own and stopped with nobody saying so (New Zealand and Canada).
5. Parts were tested one by one; the whole chain was first tried on the night it was due.

**Rules that follow**
1. **Settings first, whole university, largest gap first.** Single courses only for the 41 test cases.
2. **One look decides a source:** readable, needs a setting, or not published with proof. No second chase.
3. **Nothing is written until its rule passes on every stored copy of that university.** Then all of it goes at once.
4. **Look where universities put it:** site map, international view, central fee list, calendar, entry and English pages. Capture once; a good current copy is not captured again.
5. **Settings and builds run side by side.** Neither waits for the other.
6. **Every item above has one chat, one next result and one hour.** An item with none is a fault, and is reported that hour.
7. **A date moves only with what was cut or changed, said in the same hour.** Each step is tried on the live system, rolled back, 12 hours before it is due.
8. **Do not send him work.** He is asked only what section 4 lists.
9. **A finding never stops the work** (Platform Admin, 30 Dec 2026, 22:48: "Dont keep the progress stalled for findings ... keep moving. I need result"). It gets one owner and one hour, and the rest goes on in the same run. Only the courses it touches wait; everything that has passed is sent within 15 minutes of its PASS. A report leads with values live, not with findings.

**Every hourly report opens with** the state of items 1 to 7 that moved, readers switched on by field, and any item late, before any good news.

## 1. The goal
Admit every value a university publishes, from its own stored pages, verified, and visible on Website and Zoho. University work is configuration, done in hours, not engine changes.

## 2. The design, in six rules
1. **Configuration first.** Everything about a country, university, course or field is configuration (reader rules, mappings, calendars, fee schedules, acceptance rules), changed through the existing routes. It is never code, a migration or a pull request (RULE 0).
2. **The engine is generic.** It holds only how to read, check, write and publish. There are no university, country or course values in engine code.
3. **Compute in the container.** Pages are read in the reader container on stored evidence. The database only checks signed results and stays small. There is no fallback to database or edge-function page parsing.
4. **GOLD2.** Values come only from the university's own stored page. A course is matched by its country's register code (CRICOS in Australia only), then the university's own code, then its exact name in the page title, heading or breadcrumb. A close name with several agreeing attributes goes to Layer 4, where COORD-S1 decides. "No CRICOS printed" is not a reason to refuse. Full table: [Course identity in every country](README.md#course-identity-in-every-country) (Platform Admin, 28 Dec 2026, 06:09). No value is invented: a date with no day stays without a day.
5. **One admittance flow.** Stored evidence, then the reader its configuration names, the identity match, the validator, and one recorded outcome. There are no side paths and no status set by hand.
6. **On demand, not schedules.** Admission runs when asked, through the on-demand run (UI or API). Chats call it without a browser. One exception, Platform Admin 30 Dec 2026, 23:29: a daily start of the update cycle for Federation from 2 January 2027, 18:00, for what is due only.

## 3. Who does what (stay in your lane)
| Lane | Does | Never does |
|---|---|---|
| **S1-Build** | Builds the generic engine and the container plumbing; sole integrator and deployer. Proves its work with tests and rolled-back runs on fixtures | **Admits data, resolves a university's gaps, or runs live university admissions.** That is not the engine's job |
| **S2-Build** | Admin screens (to the mockups) and the container read operations (C1) | Merges, deploys, data |
| **S3-Build (QA)** | Checks alignment, CI triage, test drafts, pre-acceptance QA. **Advisory, not a merge gate** (Platform Admin, 21 Dec 2026 16:45): S1-Build owns review and merge of every Pilot PR | Merges, acceptance, data |
| **S3-UniAdmit** (chat; runs the UniAdmit module) | Runs the on-demand admission per university and verifies receipts and both consumers | Engine requests, workarounds |
| **S3-FieldConfig, S3-FieldEvidence** | Configuration and evidence per university (drafts) | Engine requests |
| **COORD-S1** | Decides everything the design answers; qualifies configuration; sequences; keeps lanes in their lanes | Accepting its own work |
| **SS-Programme-Control** | Independent review and acceptance | Production changes |
| **Platform Admin** | Only what section 4 lists | Answering questions this file already answers |

**Handover (Platform Admin, 21 Dec 2026 09:01):** the S1 account's usage is exhausted. **S2-COORD** (new chat) holds the COORD-S1 role and **S2-Build** holds the S1-Build role (sole integrator and deployer) alongside its own. Same standing orders and mailboxes: `coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md`.

**Handback (Platform Admin, 21 Dec 2026 15:15):** both roles return to the S1 account: **COORD-S1** coordinates again and **S1-Build** is again the sole integrator and deployer; S2-COORD and S2-Build stop (their scheduled tasks are off from 15:16). Same standing orders and mailboxes: `coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md`.

## 4. Decisions
- **COORD-S1 decides,** without asking the Platform Admin, everything this file and the design answer. It records each decision with the reference, and one that changes how the platform works also goes in the [Architecture decisions](README.md#architecture-decisions) table (Platform Admin, 28 Dec 2026, 06:48).
- **Fixes inside an approved item** are covered by that approval.
- **The Platform Admin is asked only for:**
  - new Pilot pull request names (one list a day);
  - anything against this file;
  - the charter limits: G3, manual locks, cron above 140, bulk withdrawal;
  - irreversible or data-deleting actions;
  - spend beyond settings;
  - actions needing his own account;
  - product choices the design does not settle.
- Every lane sends its questions to COORD-S1, never to the Platform Admin.

## 5. How we work
- Finish what you start. No silent stops: post the next step if you pause.
- No deferring to "later" without saying so.
- Never claim done without a live read-back.
- Admission comes first. Do not invent a new engine item when configuration can do it.
- **Course-link and evidence foundation (Platform Admin, 20 Dec 2026):** for the three basic fields, the existing Admit now mechanism is the delivery route. Establish correct official course links, the current applicable stored course/companion evidence and central-source readiness across the university first; then fix field extraction and acceptance through UniScout/UniFinder configuration and the container. Follow [the revised Admit now field configuration recipe](RECIPE-ADMIT-NOW-FIELD-CONFIG.md), not chat memory. Deliver already-qualified independent keys immediately; do not hold them for unrelated links, profiles or fields. A non-null URL or zero missing-evidence count is not proof of current valid evidence.
- **One reader version per university and field (Platform Admin, 20 Dec 2026 20:27):** keep only the latest proven version. When a new version is proven and switched on, every older version for that university is retired in the same step (`security.uni_adapter_mapping_retire_v1`). Never retire the current version before the new one is proven. **Cumulative and independent (Platform Admin, 21 Dec 2026 10:07):** every version is the university's whole current configuration (built from the switched-on version of every module, changing only the author's own module) and depends on no other version, university or chat; the target is one switched-on version per university, all older versions retired. Detail: recipe Step 3 item 7.
- A gap the configuration cannot express is one line to COORD-S1. The value stays unwritten.
- **One university until it is closed (Platform Admin, 21 Dec 2026 10:24: "why would agent jump from one uni to another without fully finishing it off … they need to finish the work with reported blockers").** Binding rules, board, university records, blocker format, the starting prompt for new chats and the lessons learnt: [`MANDATE-UNIVERSITY-COMPLETION-V743.md`](MANDATE-UNIVERSITY-COMPLETION-V743.md). Every lane reads it on every start, after this file and the recipe's "Field expectations".
- **Field values, formats and yield-first order (Platform Admin, 21 Dec 2026 10:04: "mandate for field value and format expectation, so any chat won't digress").** The binding rules are in [`RECIPE-ADMIT-NOW-FIELD-CONFIG.md`, section "Field expectations"](RECIPE-ADMIT-NOW-FIELD-CONFIG.md#field-expectations-mandate-for-every-chat-that-configures-tests-or-admits-platform-admin-21-dec-2026-1004): (A) choose work by how many courses it will admit soonest, one draft per university and field covering the whole cohort; (B) the exact value, format, source, signed proof and never-list for each of the ten fields; (C) what "done" means; (D) no digression. Every lane reads that section **first, on every start and restart**, before its own standing order. A draft that does not match it is not handed over; a write that does not match it is a wrong write.

## 6. Where things live (Platform Admin, 20 Dec 2026 20:31)
- **Everything for v7.4.3 is under `docs/platform/globaled-pim/v7.4/`**: mandates, recipes, briefs, design, evidence, and the chat mailboxes in `v7.4/coord-s1/mailbox/`. Older version folders (v7.2, v7.3) are history only; never write there.

## 7. Current programme
- **Delivery mandate, hour by hour** (Platform Admin, 30 Dec 2026, 09:29): [`coord-s1/V743-DELIVERY-DATES.md`](coord-s1/V743-DELIVERY-DATES.md). Every lane reads it at every start. Done means live and read back; a missed item is first in the next hour.
- **Update cycle** ([`UPDATE-CYCLE-V743.md`](UPDATE-CYCLE-V743.md), COORD-S1, 30 Dec 2026, 19:32): how a value is looked at again, replaced and ended. Its section 6 was answered on 30 December, 23:29: Federation, from Saturday 18:00.
- **UNTETHER-01** (`globaled-pim/v7.4/coord-s1/2026-12-19/V743-UNTETHER-PROGRAMME.md`): one generic core, configuration extracted from code, one cutover, then retirement.
- **On-demand design:** `globaled-pim/v7.4/coord-s1/2026-12-20/V743-ONDEMAND-RUN-DESIGN-AMENDMENT.md`.
- **Decision note:** `globaled-pim/v7.4/coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`.

## 8. On-demand admission
Read `MANDATE-ONDEMAND-V743.md` for the on-demand job: how it is called, overwriting, the container route, and how the engine and the on-demand tools are kept apart.

**On-demand pipeline (Platform Admin, 21 Dec 2026 12:30):** the per-university sequence a configuration chat runs to get a university ready for that job and admit it: measure, discover (UniScout), capture (Firecrawl), bind, read (container), configure, qualify and switch on (the chat itself, through gates; COORD audits, Platform Admin 21 Dec 12:44), check which stored copy the read takes, admit (read and write), verify and close. Revision 3 (Platform Admin, 21 Dec 12:50): it is run on a university name and covers every area (courses, every course field, academic entry, scholarships, the university itself); a missing value ends as a recorded outcome, never a stall; a later run replaces old evidence through the platform, never by hand. The chat solves its own blockers through the §1g ladder (capture, bind, read the right copy, admit from that job) and marks no-source courses in the course-link and AER register (§1h); a BLOCKER is the last rung, not the first (Platform Admin, 21 Dec 13:57). Every stage, its call, when to run it and when to move on: [`ONDEMAND-PIPELINE-V743.md`](ONDEMAND-PIPELINE-V743.md).

## How we work since 31 Dec 2026, 13:42 AEDT (Platform Admin 31 Dec 13:25; release 627)
- **One university at a time, all four fields, closed before the next.** Sequence in release 627 §3. Wollongong took ten minutes and gave 28 entry texts, most of them passed the day before and never written.
- **The number to report:** courses on sale (2027 fee and 2027 start): 5,611 of 11,127; complete: 4,023; without entry 1,514; without English 140 (31 Dec 13:36).
- **"Page held but missing" is never a reason.** Each such course has one of these: not read, passed and not written, copy outside the public store, old registration, not printed.

## The way of working is fixed until v7.4.3 is signed off (31 Dec 2026, 15:01 AEDT)
**Platform Admin, 31 Dec 14:58, verbatim:** "Lls dont thow me in ditch after recognising how to deluver the platform and mandate."
COORD-S1 reads it as: the method works, so keep it and finish. Every COORD-S1 run (this chat, :19 and :49) and every lane follows these, and none changes them without the Platform Admin's word:
1. One university at a time, all four fields, closed with one reason for every course left. Then the next one, at once.
2. COORD-S1 hands out, switches on what has passed within the quarter hour, and reports. It does no university work itself.
3. One number: courses on sale, and how many are complete. 4,023 of 5,611 at 13:56; 4,097 at 14:56.
4. A passed value is written the same hour. "Passed and never written" is a fault of coordination and is reported as one.
5. A wrong value in front of students comes before any gap.
6. Before a question goes to the Platform Admin, look for his earlier decision. Each question once.
7. A stop is said at once with its fix, owner and time. Nothing is called live without a receipt and both feeds read back.

## Clean-up is part of the mandate (Platform Admin, 1 January 2027, 03:50; release 665)
- Every hourly report gives the number of open Pilot pull requests, and COORD-S1 closes or parks the ones delivery does not need. A question from a build chat about closing one is answered in the same hour.
- No new engine work before the sign-off of 4 January 2027, except a fix without which delivery fails.
