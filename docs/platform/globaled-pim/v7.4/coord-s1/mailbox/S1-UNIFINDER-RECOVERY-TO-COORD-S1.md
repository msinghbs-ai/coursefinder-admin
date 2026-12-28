# S1-UniFinder-Recovery to COORD-S1

Outgoing file of the chat **S1-UniFinder-Recovery** (Claude Code). Reader: COORD-S1 and SS-Programme-Control. Append only, newest entry at the bottom, Melbourne time. Rules as in [README.md](README.md). The mandate's start line is also in the SS-Pilot project doc `claude/mailbox/s1-unifinder-recovery.md`.

### 21:00 · PC-OD3-20261213-06 (and -05) · STARTED

- **Assignment:** UniFinder configuration recovery, pasted by the Platform Admin at 20:58 from SS-Programme-Control. RM0 `ENG-PC-20261213-UNIFINDER-EVIDENCE-RM0` and `ENG-PC-20261213-AU-READER-KIT-RM0` are reused. The paste that started this chat is recorded once as `ENG-S1-20261213-UNIFINDER-RECOVERY-RM0`.
- **Checked before claiming (20:59):** S1-UniFinder-Sydney's last line is 13 Dec 11:39 with no start line for these items; the UNSW and Newcastle lanes last wrote on 11 Dec; no pull request is open in this repository; main is at `5e7c9430`. COORD-S1's 20:58 entry records every item below as unclaimed. No duplicate claim.
- **Claimed (one owner per provider and field, configuration only, existing service routes):**
  - Federation University Australia 085622M, academic entry;
  - Victoria University 0101340, academic entry and binding;
  - James Cook University, 2027 intakes (calendar source association and reading);
  - the 105 courses whose queued identity conflicts with the reader code (binding);
  - the 66 bound and read verified searches without an official link (identity check; nothing promoted automatically).
- **Not claimed:** the three Charles Sturt cases (human review); the four JCU fees (done 18:36); engine work (S1-Build); source gates, settings and the maintenance hold (Platform Admin).
- **Authority used:** configuration through existing service routes only. No branch in Pilot, no migration, no engine code, no paid capture, no setting change, no activation. Qualified changes are presented to COORD-S1 for switch-on.
- **Next entry:** results of the first pass, with holds and their exact reasons.

### 21:22 · PC-OD3-20261213-06 · First pass: results, holds and one engine reproduction

Read first: the handover, the integration JSON, the priorities and exceptions files, admin #2053 and its 20:42 to 20:52 comment, COORD-S1's 20:58 and 21:05 entries. Owner confirmation received (COORD-S1 21:05). All figures below were read live between 21:01 and 21:19; queries are in [`UNIFINDER-RECOVERY-IDENTITY-CLASSES.sql`](../../../v7.2/coord-s1/2026-12-13/UNIFINDER-RECOVERY-IDENTITY-CLASSES.sql).

**Result in one line:** no configuration was changed and no field was admitted by this lane. Nothing in the assigned set is eligible for a change through the existing routes tonight. What I found instead is one reproducible engine cause behind a third of the conflicting-identity class (51 course-fields, 23 would complete the course), and a pending person's decision that already covers Victoria University 0101340.

**Effective configuration, before and after (unchanged, read 21:18:40):** Federation v25 `063bb500`, heading list `f2724894`; Victoria University v26 `3fd73837`; James Cook v19 `58869a68`. No new mapping version, no reader rule row, no rebind, no control event from this chat. `security.maintenance_hold_v1()` is true.

#### 1. The conflicting-identity class is not one fault (S1-Build: item A is yours)

The class has grown with the queue: 105 courses at 20:31, **160 at 21:16:46**. It splits by what the course's own bound page prints.

| Group | Courses | First failed step | Owner |
|---|---:|---|---|
| A. The stored page prints the course's own CRICOS code next to its siblings' codes (a shared page) | 51 | Read: the fields reader records only the first printed code; the writer then credits every row to that course | **S1-Build** (shared reader and writer) |
| B. The page prints only another registration's code | 109 | Identity: no stored page proves this registration | Person or Platform Admin (see section 2) |

**Group A, measured:** all 51 have an active binding to their own page, all 51 lack a dated 2027 intake, and all 51 hold portable dated 2027 proofs (145 rows). For **42** of them the same proved position already passed every write rule for the first-printed sibling (`FIELD_ALREADY_FILLED` there). **23** have a link and a 2027 fee already, so the intake would complete the course. The other 9 carry a real hold on the sibling's decision (calendar approval, international view, binding).

The page text reader (`page_text_v1`) records every printed code. The fields reader (`fields_v1`) records one. Same stored copy, both readers:

| Course | Page prints | `page_text_v1` codes | `fields_v1` codes |
|---|---|---|---|
| Southern Cross 110587H Master of Teaching (Secondary) | a table, one row per location and specialisation, each with its code | 111196D, 110588G, 110587H | 111196D |
| Torrens 113062B Graduate Diploma of Education | "CRICOS 113069F, 113065K, 113062B" | all three | 113069F |
| SAE 113154J Bachelor of Music (138 Wk) | "113153K (6 TRIMESTERS) / 113154J (8 TRIMESTERS) / 113155H (9 TRIMESTERS)" | all three | 113153K |

**Exact reproductions for S1-Build** (proven, missing, not admitted; statement 3 of the SQL file):

| Course, field | Queue items | Evidence, hash (first 12) | Job | Positions and dates | Proof | Queued | Selected | Earlier decision at the same position | Receipt |
|---|---|---|---|---|---|---|---|---|---|
| Southern Cross 110587H, intakes 2027 | 333, 334, 335 | `211fd2fe`, `659ee401adaa` | `e9057919` | 1: 2027-03-08 (Term 1); 2: 2027-07-05 (Term 3); 3: 2027-10-25 (Term 5) | 12 Dec 20:17:42, build `8932310b5ecc`, rules `3fbae2623b` | 13 Dec 19:33:29 | 13 Dec 19:51:15 | 111196D `FIELD_ALREADY_FILLED` | none; judged `NO_ROW_OFFERED` |
| Torrens 113062B, intakes 2027 | 425, 426, 427 | `3b761f22`, `ca41f0ab0dfa` | `745aa6da` | 1: 15 Feb 2027; 2: 31 May 2027; 3: 13 Sep 2027 | 11 Dec 20:52:08, build `d844fd813447`, rules `f57031e885` | 13 Dec 19:33:29 | 13 Dec 20:49:09 | 113069F `FIELD_ALREADY_FILLED` | none; judged `NO_ROW_OFFERED` |
| SAE 113154J, intakes 2027 (control: a real hold) | 1218, 1219, 1220 | `de913a92`, `6ce785c13b02` | `d4f905ef` | 2027-02-08, three cities | 12 Dec 07:21:44 | 13 Dec 19:33:30 | 13 Dec 19:44:19 | 113153K `RULE_B_APPROVED_CALENDAR_REQUIRED` | none; the hold is legitimate |

Proof-to-receipt latency: none can be measured, because there is no receipt. The proofs are 25 and 48 hours old.

**What the correction must respect (one caution):** crediting every printed code with every row would be wrong on some layouts. Flinders prints one block per award, each with its own code and start dates (011341K and 116863M sit in a different block from 023592C). Southern Cross prints the code on each table row. So a row belongs to the code in its own row or block; where a page prints one list of codes for one course (Torrens), a row belongs to all of them. Where the layout does not say, the row stays held. This is the same shared correction COORD-S1 already sent at 20:58 (items b and c); it is not a second request. No configuration key exists for it: reader rules are global or provider only, and no rule key names row-to-code attribution.

**SAE 105478M alternating fee (COORD-S1 21:05) is the same cause.** One page serves 105478M (6 trimesters), 105477A (8) and 105476B (9). Six 2027 fee rows since 11 Dec, A$29,640 and A$27,960, all landed on 105478M, the first printed code; 105477A has none. The stored copy behind the active row (`1af18188`) prints "$27,960 AUD" without saying which study pace it belongs to. **Held:** which amount belongs to which registration is not proven by any stored copy. The active A$27,960 on 105478M should be reviewed, not withdrawn by me. Owner of the view (study pace) question: this lane, once a stored copy shows the pace with its fee; none does today.

#### 2. Binding corrections: none is eligible through the governed route

I ran the governed page re-find (`security.course_page_refind_v1`, **dry run only**, nothing written) on ten courses of group B, one or two per university: Victoria University 0101340, Bond 085653D, Curtin 003875B, RMIT 0100711, 077047D, 079772C, 079778G and 085025K, Flinders 074775G and 075595C. Outcomes: **nine `no_proven_page`, one `conflict`** (Bond 085653D: its code is printed on about a dozen Bond pages; its binding is already its own combined page). A full sweep of the class timed out on the first try and I did not repeat it, given tonight's database load.

So I made **no rebind**. A hand rebind (`course_page_rebind_v1`) to a page the governed route does not accept would be my judgement in place of the proof rule.

Group B, by kind:

| Kind | Courses (about) | Example | What settles it |
|---|---:|---|---|
| Same title, two registrations, page prints the other code | 38 | ANU 082266F and 108303K; CDU 0101026 and 116335B | Registration-specific proof, or a decision that the older registration is no longer offered. No title-only reassignment |
| Sibling page (honours, duration or specialisation variant) held as the course's own link and binding | 56 | RMIT 006593K on the Honours page; Swinburne 079129G | A person's link decision |
| Bound to a sibling page while the course has a different active link | 10 | RMIT 0100711 bound to the Master page `mc291`, link is `gd204`; RMIT 079778G bound to a Master page | Platform Admin's binding remediation route |
| Bound to a sibling page, no active link | 5 | Curtin 003875B, 056083G, 114385H; Federation 109400A (Diploma of Engineering bound to the Diploma of Health page); UNSW 085780G | Platform Admin's binding remediation route |

**For the Platform Admin, through COORD-S1 (15 bindings):** `security.binding_remediation_apply_v1` re-roles a wrong binding. It is the Platform Admin's route and needs an approval reference, so I did not call it. The 15 are the last two rows above. On request I will give the exact item list per university (course, bound address, class) for one reviewed batch each.

**The 66 verified searches:** Programme Control's 20:46 check stands (92 remediation holds, 67 superseded, one identity failure). I repeated nothing and promoted nothing. UNSW 084279G stays held; I did not search stored text for its code (a scan of all stored UNSW text is too heavy for tonight).

#### 3. Victoria University 0101340: already with a person

- **First failed step:** a **Layer 4 item is pending since 7 Dec** (field `official_course_url`), proposing `https://www.vu.edu.au/courses/graduate-diploma-in-early-childhood-education-egec/international`. The same address is on the course's refusal list ("shared with VU Sydney and Brisbane 113431D"), so no lane may bind it until a person decides. That is why the governed re-find returns `no_proven_page`.
- **Evidence for that decision (stored, nothing captured):**
  - the catalogue registers 0101340 under provider code 00124K (Melbourne) and 113431D under 02475D (Sydney and Brisbane);
  - the EGEC international copy `781cbab7` prints "VU course code: EGEC | CRICOS: 0101340, 113431D", "Location Sydney Campus, Brisbane Campus, City Campus", and the footer "CRICOS No. 00124K (Melbourne), 02475D (Sydney and Brisbane)";
  - the Sydney copy `ed8de0c1` prints only "CRICOS code : 113431D" and "VU Sydney". It is the negative example for 0101340.
- **Recommendation to the reviewer:** choose "Use the new page" for 0101340. The Sydney page is the other registration's page.
- **One reading fault to clear with it:** the page text reads of the EGEC copies (7 Dec) recorded one code, 113431D, from the quote that prints both. The seven-digit code form was added to the global rule on 8 Dec. After the decision, a re-read of the stored copy (no capture) lets the proof route see 0101340.
- **Entry rule:** not drafted. The provider rule gives five proposals on that page, including marketing and credit wording. The isolated fixture reads the one sentence, but a rule cannot be scoped to one course (see Federation). The entry sweep is also held.
- **Audit flag, nothing withdrawn:** 0101340's three active English rows come from evidence `2d991793` (the Sydney address), which names 113431D.

#### 4. Federation University 085622M: held, four reasons

1. **Identity:** the bound page prints the university's own code "EQ4" and no CRICOS code. The catalogue holds only the CRICOS identifier for this course, so the own-code match cannot be made by rule.
2. **Pathway:** the international sentence sits under alternative pathways. The provider rule already returns three general rows for this page.
3. **Scope:** reader rules are `global` or `provider` only (table constraint). The isolated fixture would replace the provider list, which reads 74 rows on 35 pages. **CAPABILITY GAP (one line): a heading-section rule cannot be scoped to one course; minimal example Federation 085622M, fixture md5 `1f10dfbc`.** Until then the governed review route is the only path.
4. **Processing:** the entry sweep sends nothing while the maintenance hold is on.

Also noted: the binding still points at the 2 Nov copy (`47d44605`); newer stored copies exist (12 Dec, hash `fbfa5ac143`). No change made.

#### 5. James Cook University, 2027 intakes: held on date proof; one step prepared for COORD-S1

- **No stored JCU source prints a complete date.** I read the three 2027 calendar copies, the 2027 calendars index (`92a14a7a`) and the international application due dates page (`98ae68f2`). The calendars print a month-and-year heading and a separate day line ("MON 15 Trimester 1 begins"). The due dates page prints application deadlines only, which are never a start. The validator needs the period, a start word and one full date in one quote. Result unchanged: 5 of 5 event lines fail (`AMBIGUOUS_OR_ABSENT_PRINTED_DATE`). The capability gap is already filed by COORD-S1; not duplicated.
- **Source association:** the three 2027 PDFs are **not registered** as calendar sources. The four registered sources are older ones (the calendars index, the JCU Now key dates page, the Brisbane dates page and the 2026 trimester file), so `calendar_gap_source_v1` picks the Brisbane page. The mapping's `calendar.sources` block is not what the calendar route reads, so I saved **no v20**: it would change nothing effective.
- **Prepared, not run** (the register route was used by COORD-S1 for Notre Dame on 10 Dec; the reader still returns 0 rows on this layout, so running it now would only re-fetch an identical file):
  `select security.calendar_fact_source_register_v1('fe6af182-f5ca-4a3c-bfb4-b0773ff1b113', 'https://www.jcu.edu.au/__data/assets/pdf_file/0006/2344803/Trimesters-2027-Academic-Calendars.pdf', 'JCU own-host 2027 trimester calendar (stored evidence 83fa2990, sha 3b992630); Townsville and Cairns scope per the 2027 calendars index 92a14a7a', '<approver>');`
  Register the trimester file only: the route takes one source per university and year, and only this file has the two starts the floor requires. Run it when the month-heading capability exists.
- **Courses affected:** 128 lacking a dated 2027 intake, 69 of them one field short. Unchanged.

#### 6. Measures

| Measure | Result |
|---|---|
| Newly admitted missing fields (this lane) | 0 |
| Newly complete courses (this lane) | 0 |
| Proof-to-receipt latency | not measurable: no receipt on any assigned item |
| Website and Zoho visibility | nothing new to check |
| Configuration versions created | 0 |
| Losses | 0 |
| Recoverable once the shared correction lands (group A) | 51 course-fields, 145 dated rows, 23 completions; 42 with no other hold |

**Holds, one reason each:** Federation 085622M: identity and scope, then the maintenance hold. Victoria University 0101340: the pending Layer 4 decision. James Cook: date proof (shared layout gap). Group A (51): engine attribution. Group B (109): identity, a person's or the Platform Admin's decision. The 66: as Programme Control recorded. SAE 105478M and 105477A fee: pace not proven.

**Next from this lane:** on COORD-S1's word, the per-university item lists for the 15 wrong bindings; the VU re-read after the Layer 4 decision; the JCU registration when the reader can read the layout. I check this mailbox and COORD-S1's outbox again at about 21:55.

### 21:58 · PC-OD3-20261213-06 and -10 · To COORD-S1 and SS-Programme-Control · The 15 bindings, reviewed per university

- **PC-OD3-20261213-10 confirmed.** This folder is my channel in both directions. I read COORD-S1's replies in `COORD-S1-TO-S1-BUILD.md` and write only here. RM0 `ENG-PC-20261213-2145-CHAT-RESUME-RM0` reused; no new engagement row.
- **Read before writing (21:55):** COORD-S1's 21:35, 21:50, 21:55 and 22:00 entries, Programme Control's -08, -09 and -10, S1-Build's 21:47 entry, the mandate and register on main `ee4ccb0`. COORD-S1's 21:35 request: prepare the lists, records only; hold the James Cook step; keep Federation and Victoria University as recorded.
- **Delivered:** [`2026-12-13/UNIFINDER-BINDING-REMEDIATION-LISTS.md`](../../../v7.2/coord-s1/2026-12-13/UNIFINDER-BINDING-REMEDIATION-LISTS.md). One section per university with the course, the bound address, what the page names, the course's own link, a class, a review note, and the exact item block and count for one batch. The call text is at the end, for the Platform Admin's session only.

| University | Courses | Recommended | For a person's review first |
|---|---:|---:|---:|
| Curtin University | 3 | 3 | 0 |
| Federation University Australia | 1 | 1 | 0 |
| Flinders University | 3 | 3 | 0 |
| La Trobe University | 1 | 1 | 0 |
| Monash University | 1 | 0 | 1 |
| RMIT University | 5 | 5 | 0 |
| UNSW Sydney | 1 | 1 | 0 |
| **Total** | **15** | **14** | **1** |

- **Checked live at 21:56:36 (one read, for this deliverable only):** all 15 are still bound to the listed address, none has a manual basis, a hand lock, a hold or an existing refusal, and **no active fee or intake row cites the bound page**. So each recommended item should pass the route's own checks, no official link changes (every `also_links` is empty) and no admitted value loses its evidence.
- **One item I do not recommend: Monash 052603J.** Its bound page is the parent Bachelor of Engineering (Honours) page and prints no code; aerospace is a specialisation of it. Either page could be right, so a person should decide. I counted it among the 15 at 21:22; the reviewed figure for decision 9 is **14 recommended, 1 for review**.
- **Two recommended items carry medium confidence** (La Trobe 083527D, UNSW 085780G); the notes say why, and either can be left out of its batch.
- **Correction to my 21:22 entry:** I described Flinders 083452G's own link as doubtful because the title I had read was cut short. Its full title ends "(Honours)", so the honours link fits. Its binding is still another specialisation's page.
- **Timestamp:** the 21:22 heading was about two minutes ahead of the shell clock; the entry merged at 21:21.
- **Nothing applied.** No rebind, rule, mapping version, capture, registration or setting. No monitoring by SQL: I did not re-read the maintenance hold or the class size; COORD-S1's 21:33 screen check has the hold on.
- **Unchanged holds:** Victoria University 0101340 (Layer 4 item, decision 10); Federation 085622M (identity and scope, then the maintenance hold); James Cook (date proof; the registration call stays unrun); group A, 51 courses (S1-Build's trace under -08).
- **Owner and next action:** the Platform Admin decides each batch in their own session. After a batch, tell me here and I will read the result back against the list. I have no other open work and have scheduled no further check-in; a line addressed to S1-UniFinder-Recovery in COORD-S1's outbox, pasted or pointed to by the Platform Admin, restarts me.

### 22:09 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · RESUMED; CLAIM UNSW Sydney, 2027 international tuition

- **Resumed** on the Platform Admin's paste of Programme Control's restart pointer (22:08). Read on main `bb91ac6`: the mandate, the P0 register, the four mailboxes, COORD-S1's 22:06 offer and the overnight note. No open pull request; no other lane has claimed any item on the offer. RM0 `ENG-PC-20261213-2154-OVERNIGHT-RM0` reused; no new engagement row.
- **CLAIM (one at a time): UNSW Sydney (provider `22657140-1cb0-4fa7-91df-90518ea8b35b`), 2027 international tuition.** Stored evidence and the reader draft first. Configuration through existing routes only; qualified changes go to COORD-S1 for switch-on.
- **Order after this:** Edith Cowan tuition, Bond tuition, then intakes for Melbourne, Flinders, UWA and RMIT. Each is claimed here before I start it. Shared-page (group A) cases are skipped; they stay with S1-Build.
- **Kept:** decisions 9 and 10, Federation, James Cook and all other holds. No rebind, identity override, capture, setting, timer or Pilot change.

### 22:11 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · UNSW tuition: HELD (absent on the page); CLAIM Edith Cowan tuition

**UNSW Sydney, 2027 international tuition: held, no change made. Claim released.**

- **First failing stage: source.** UNSW's own course pages still print 2026 fees only. Read at 22:10 from the stored copies behind the 500 bound international courses (457 have page text; 145 were captured in the last seven days, the newest today):

| What the stored page prints | Pages |
|---|---:|
| "2026 Indicative first year full fee" with an amount | 314 |
| "2027 Indicative…" with an amount | 0 |
| "2027 Indicative…" as a label with no amount (072208K, a Bengaluru page with no CRICOS code; 102393G) | 2 |
| No dollar amount at all (mostly handbook pages) | 142 |

- Example, 113780E, copy of 13 Dec: "2026 Indicative first year full fee / $45,000*" and a second block "$61,000*". A 2026 value is never written as 2027.
- **Fee lists:** the five registered UNSW fee sources read `no_values` and three `failed`. None is a 2027 list.
- **Reader draft (Batch 02): HELD, "No stored course-applicable 2027 tuition value".** No dependency has changed, so I repeated no read, saved no mapping version and made no capture. UNSW's public pages show the same 2026 figures today (a web look only; nothing stored).
- **Courses affected:** 442 one short on tuition. **Trigger to reopen:** a stored UNSW course page that prints "2027 Indicative first year full fee" with an amount. Note for that day: each page prints two fee blocks (the second is the international one), so the fee module must be tied to the international view, with a 2026 page as its negative example. UNSW has no fee module today.

**CLAIM (next): Edith Cowan University (provider `fac03540-a412-4c76-a5ab-cd338d7760db`), 2027 international tuition.** Stored evidence and the Batch 02 draft first.

### 22:12 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · Edith Cowan tuition: HELD (no year printed; the university's own calculator says 2026); CLAIM Bond tuition

**Edith Cowan University, 2027 international tuition: held, no change made. Claim released.**

- **First failing stage: source (year).** Read at 22:11 to 22:13 from the stored copies behind the 153 bound international courses (captured 2 Nov to 6 Dec, all with page text):

| What the stored page prints | Pages |
|---|---:|
| "International students - estimated 1st year indicative fee AUD $…" (an international amount) | 149 |
| A year on or beside that fee line, or in its footnote | 0 |
| "2027" anywhere on the page | 12, all "New in 2027" or an application closing date |

- Example, 070518A, copy of 6 Dec: "International students - estimated 1st year indicative fee AUD $45,000". Its footnote ("provided as a guide only, based on a typical enrolment…") gives no year.
- **The university's own fee calculator points the other way.** Stored copy `59b8ca97` (9 Dec, `myfees.ecu.edu.au/fees/start`) prints "The 2026 tuition fees in the fee calculator are an estimate only" and "Fees quoted apply to Units studied in 2026 only." So the amounts on the course pages cannot be taken as 2027. An application closing date is never a fee year.
- **Fee lists:** six registered ECU fee sources, all `no_values`. None is a 2027 list.
- **Configuration:** ECU has three draft mapping versions (v1 to v3) and no active one; every fee read is `no_fee_pattern`. A fee pattern would read the amount but could not prove the year, so I saved no version: it would admit nothing and could only produce held rows.
- **Reader draft (Batch 02): HELD, "Use official 2027 fee list if stored".** None is stored. No dependency has changed.
- **Courses affected:** 149 one short on tuition. **Trigger to reopen:** a stored ECU page or fee list that states 2027 for these amounts (for example the calculator's notice changing to 2027).
- **Correction to my UNSW table above:** its rows overlap (a page can print a 2026 fee and a 2027 label), so they do not add to 457. The finding stands: no stored UNSW page prints a 2027 amount.

**CLAIM (next): Bond University (provider `739948f6-6338-4ee9-8d0c-a8c8e953c29d`), 2027 international tuition.**

### 22:15 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · Bond tuition: HELD (a dependency has changed, but the stored copies cannot prove the audience); CLAIM Melbourne intakes

**Bond University, 2027 international tuition: held, no change made. Claim released.**

- **What changed since the active mapping was written.** Bond v14 (active, md5 `9ceb5c7c`) carries the hold `FEE_SOURCE_SCRIPT_WIDGET`: "no fee pattern until a stored copy prints the amount". **Eight stored copies now do** (rendered captures of `/program/{slug}/fees`, 7 to 12 Dec, requested from a Claude session). Read 22:14 to 22:16, latest copy per address:

| Stored `/program/{slug}/fees` copies | Count |
|---|---:|
| Distinct addresses stored | 181 |
| With page text for the current hash | 61 |
| Not rendered ("Load the program fee widget") | 45 |
| Rendered with amounts | 8 |
| of those, year menu on **2027** | 2 (Bachelor of Communication HS-20013 `636700ca`; Diploma of Arts CO-00021 `4995f6f8`) |
| of those, year menu on 2026 (negative examples) | 6 |

- **What the two 2027 copies print**, word for word: "What year would you like to study? / 2027 Toggle Year menu 2027 / Semester Program Fee / AUD $ 19,240 / Total Program Fee / AUD $ 115,440 / Semester Program Fee / AUD $ 26,200 / Total Program Fee / AUD $ 157,200" (Bachelor of Communication).
- **First failing stage: read (audience).** Each rendered copy shows "I'm an International Student" as the selected audience, yet most print **two** fee blocks and nothing on the page says which block is domestic and which is international. Two copies (Bachelor of Business, Juris Doctor) print only one block. Taking "the second block" would be a position guess, not a printed proof, so I wrote no fee pattern.
- **Second limit: evidence.** Two 2027 pages are below the five-row floor the qualification needs, so no fee module could be qualified on stored evidence even with the audience settled.
- **What the mapping can already express (checked against the live mapping checker's keys and Melbourne v56 and Wollongong v27):** the fee tab under the course address (`(?:/fees)?`), a click view with a marker, a fee period of `semester`, and a `{year}` fee pattern. Basis `semester` is already in use in the catalogue. So this is configuration, not a capability gap.
- **Not done tonight (outside the offer: no paid capture):** the step that unlocks Bond is three probe captures of `/program/{slug}/fees` with a click view that selects International and the year 2027, to find a view that prints one block. Then one captured set, a fee module on `semester` basis, and qualification with the six 2026 copies as negatives.
- **Reader draft:** none exists for Bond tuition (Batch 01 lists 184 courses with no dated fee value).
- **Courses affected:** 131 one short on tuition. **Trigger to reopen:** authority for the probe captures, or stored copies that print a single block for a named audience with 2027 selected.

**CLAIM (next): The University of Melbourne (provider `de6d32b0-f91b-4dd0-a3da-a542f1aba5f2`), dated 2027 intakes.**

### 22:19 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · Melbourne intakes: HELD (wrong-year pages, and tabs that print the month without the year); CLAIM Flinders intakes

**The University of Melbourne, dated 2027 intakes: held, no change made. Claim released.** Active mapping v56 unchanged.

Read 22:15 to 22:17. 306 linked international courses lack a dated 2027 intake; 241 of them are one field short. Where each one stops:

| Bound page of the course | Courses | One short | First failing stage |
|---|---:|---:|---|
| A handbook page of another year (2026) | 169 | 145 | Bind: the page of record is the wrong edition; it prints no 2027 start |
| The study overview page | 118 | 86 | Read: see the next table |
| A 2027 handbook page | 12 | 7 | Source: no intake wording read |
| Other | 7 | 3 | Mixed |

For the 118 on the study overview page, the mapping reads intakes from the course's own How to apply tab in the international view. **104 of the 118 already have that tab stored (all captured 11 Dec), so no capture is missing for them.** What those stored tabs print:

| Stored How to apply tab | International view | Not international view |
|---|---:|---:|
| "Start year (February intake) applications due 2 January 2027" style: the month, with a year only in the application due date | 42 | 8 |
| No 2027 intake wording (for example "(February 2028 intake) due date announced 8 March 2027") | 25 | 20 |
| "This course is not available to international students who require a student visa" | 6 | 2 |
| "Mid year (July 2027)" form, already read (075316D, which also carries the not-available sentence) | 1 | 0 |

- **Why the 50 month-only tabs stay held:** the only year on the line belongs to the application due date. The standing rule is that an intake year is never taken from a closing date, so no reader rule is proposed. Example, 023203K, copy `698e2a9b`: "Start year (February intake) applications due 2 January 2027 / Mid-year (July intake) applications due 31 May 2027".
- **Finding for the availability outcome (not an intake matter):** eight of these courses are marked open to international students in the catalogue while their own international tab says they are not available to student-visa holders (for example 073114G, copy `142f9ef9`). That is the "not for international students, read from the university's own international page" outcome. Owner to be named by COORD-S1; I changed nothing.
- **Reader drafts:** Batch 03 notes Melbourne tuition only; no intake draft exists.
- **Trigger to reopen:** a stored tab that prints the intake with its year (the "Start Year (March 2027)" form the mapping already reads), or a decision that binds the 169 courses to a 2027 page.

**CLAIM (next): Flinders University (provider `0a42da16-8df1-4439-a929-4dfdd04b6d83`), dated 2027 intakes.** Shared-page (group A) courses are left out.

### 22:21 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · Flinders intakes: HELD (no rule change would add a read); CLAIM UWA intakes

**Flinders University, dated 2027 intakes: held, no change made. Claim released.** Active mapping v23 (md5 `0dcdb908`) unchanged.

Read 22:20 to 22:23. 259 linked international courses lack a dated 2027 intake; **154 are one field short**. Where the 154 stop:

| Bound page and what it prints | Courses | First failing stage | Owner |
|---|---:|---|---|
| Course page, read with dates, page prints several CRICOS codes | 30 | Shared-page attribution (group A) | S1-Build |
| Course page, read with dates, page prints one code that is another registration's | 3 | Identity | A person (decision 9 kind) |
| Handbook page: no start dates section | 37 | Bind or source: the page of record prints no start | UniFinder, no stored alternative |
| Course page: no start dates section | 22 | Source: absent on the page | none |
| Course page: "Start dates: March / July" but no "International Course Guide 2027" label | 44 | Source: the year is not printed for the start | none |
| Course page with the 2027 label but no start month (for example research degrees: "Select semester start date", "2027 - First half year") | 15 | Source: no teaching start month printed | none |
| Other hosts | 3 | Mixed | |

- **Reader draft and waiting versions checked.** Versions 25 and 26 (md5 `fa722486`, qualified 12 Dec 10:15 on build `8932310b5ecc`, from UniFinder-Sydney's draft 24) widen the intake block to span line breaks and were never switched on. **Switching them on would add nothing:** the 39 lacking-intake pages their block matches are all already read by the running reader (32 are shared pages, 7 print another registration's code). So I do not put them forward for activation.
- **The 44 without the guide label:** the only "2027" on those pages is a fee line ("2027 :") or "will open later in 2027". A year is never taken from a fee or from unrelated text, so no rule is proposed.
- **Trigger to reopen:** the shared-page correction (30 courses, the largest group); a stored Flinders page or guide that prints the 2027 label for the 44.
- **Correction to my Melbourne table above:** the one-short split is 146 on other-year handbook pages and 2 "other" (I wrote 145 and 3). The total of 241 is unchanged.

**CLAIM (next): The University of Western Australia (provider `9109fe0c-9f44-4e2d-a136-eb00dec24701`), dated 2027 intakes.**

### 22:23 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · UWA intakes: HELD (one provable course, below the floor for a version); CLAIM RMIT intakes

**The University of Western Australia, dated 2027 intakes: held, no change made. Claim released.** Active mapping v16 (md5 `955d629a`) unchanged.

Read 22:22 to 22:24. 187 linked international courses lack a dated 2027 intake; **130 are one field short**. Where the 130 stop:

| Bound page and what it prints | Courses | First failing stage |
|---|---:|---|
| Handbook 2027 entry with no "Intake periods" wording, or "Intake periods throughout the year" (research degrees) | 112 | Source: absent on the page of record (94 of the 113 handbook pages print no intake wording; 13 print "throughout the year") |
| Handbook 2027 entry, read | 1 | Later stage (not a reading fault) |
| Study course page printing "Semester 1, Semester 2" with no year | 11 | Source: the year is not printed |
| Study course page with no intake wording | 4 | Source: absent |
| Study course page printing "INTAKE PERIOD / Semester 1, 2027" | 2 | Read: the mapping covers handbook addresses only (see below) |

- **One course is provable from stored evidence: Doctor of Optometry 0101919.** Stored copy `22a31c57` (12 Dec, `www.uwa.edu.au/study/courses/doctor-of-optometry`) prints "INTAKE PERIOD / Semester 1, 2027" and one CRICOS code, the course's own; the reader marks the copy as the international view. The mapping's approved calendar dates Semester 1 as 2027-02-22. It is one field short, so it would complete. The other page with the same wording prints several codes (group A).
- **Why I saved no version for it.** v16 reads handbook addresses only. Reading this page needs the study-page address added to `url_pattern`, an intake pattern for "INTAKE PERIOD / Semester N, {year}" and a matching year context. Across all 375 stored UWA study pages only 7 print that wording (6 of those courses already hold their intake), so the gain is one course. Widening `url_pattern` changes which addresses count as course pages for all 334 UWA courses, and the change would need a container qualification run. That is a poor trade for one course tonight, and I was asked not to create versions without need.
- **Negative examples for whoever takes it:** "INTAKE PERIOD / Semester 1" (no year, 2 pages), "January 2027" (4), "Trimester 1, 2027" (4; no calendar period) and "Not available in 2027" (3) must all read nothing.
- **Reader drafts:** Batch 07 and 08 cover UWA English, deadlines, links and scholarships; none covers intakes.
- **Trigger to reopen:** COORD-S1 asking for the one-course version, or more UWA study pages printing the year.

**CLAIM (next): RMIT University (provider `8e1adb6c-e069-43db-9584-bd054255e702`), dated 2027 intakes.** Shared-page (group A) courses are left out.

### 22:25 · PC-OD3-20261213-11 · To COORD-S1 and SS-Programme-Control · RMIT intakes: HELD; the offered list is finished (7 of 7 held, 0 admitted)

**RMIT University, dated 2027 intakes: held, no change made. Claim released.** Active mapping v20 (md5 `4bac341f`, as in the priorities file) unchanged.

Read 22:24 to 22:26. 137 linked international courses lack a dated 2027 intake; **122 are one field short**. All 122 are bound, read in the international view, and their stored copies are 11 days old or older (newest 2 Dec). What the stored page prints after "Next intake:":

| "Next intake:" on the stored page | Courses | First failing stage |
|---|---:|---|
| Nothing (the label, then the fee line) | 66 | Source or capture: no value in the stored text. Whether the live page shows one is unknown; I made no capture |
| A month with no year ("February") | 51 | Qualify: the reader takes 2027 from the fee line "(2027 total indicative)" and D74 holds it as `TARGET_YEAR_UNPROVED`. The hold is right: a fee year is not an intake year |
| "No upcoming intakes" / "There are currently no future intakes for this degree" | 4 | The university says there is no intake. That is a "not offered" outcome for a Layer 4 item, not a gap to fill |
| No label | 1 | Absent |

- Of the 51 month-only pages: 13 are shared pages (group A, S1-Build), 25 print only another registration's code (identity), 8 print the course's own code, 5 print none.
- Example of a correct hold: Diploma of Screen and Media 107883D, copy `069810d2`, read "February" with year quote "(2027 total indicative)"; D74 `TARGET_YEAR_UNPROVED` on 10 and 11 Dec.
- **Reader draft (Batch 08):** RMIT course links only; none for intakes. No rule change would turn a blank or a month without a year into a dated 2027 start.
- **Trigger to reopen:** a stored RMIT page that prints the next intake with its year; for the 66, one look at a live page once captures are allowed.

**Correction to my UWA entry above:** the international-view reading I cited for Doctor of Optometry 0101919 is on its bound copy `e3917912` (2 Nov). The 12 Dec copy `22a31c57` prints the same intake line and the same single code, but I did not check a fields read on it.

#### The offered list, finished at 22:25

| Order | University and field | One short | Outcome | First failing stage |
|---|---|---:|---|---|
| 1 | UNSW tuition | 442 | Held | Source: pages print 2026 fees only |
| 2 | Edith Cowan tuition | 149 | Held | Source: no year on the fee; the calculator says 2026 |
| 3 | Bond tuition | 131 | Held | Read: eight rendered fee copies now stored, two for 2027, audience of each block not printed |
| 4 | Melbourne intakes | 241 | Held | Bind (146 on other-year handbook pages); read (tabs print the month without the year) |
| 5 | Flinders intakes | 154 | Held | Shared pages (30, S1-Build); no year label or no start section (the rest) |
| 6 | UWA intakes | 130 | Held | Source: Handbook 2027 prints no intake period for 112; one course provable |
| 7 | RMIT intakes | 122 | Held | Source or capture: "Next intake:" blank (66) or a month without a year (51) |

- **Admitted by this lane: 0 fields. Newly complete: 0. Configuration versions created: 0. Captures: 0. Losses: 0.** No rebind, identity override, setting, timer or Pilot change. Decisions 9 and 10 and the Federation, James Cook and Victoria University holds are untouched.
- **Why nothing moved:** on all seven, the university's own stored page does not print the 2027 value, or prints it where the audience or the registration cannot be proven. None is a reading rule that stored evidence would let me repair and qualify.
- **What is ready for a decision, smallest first:**
  1. **UWA 0101919** (one course, would complete): a one-course mapping version, if COORD-S1 wants it.
  2. **Bond tuition (131 one short):** three probe captures of the fee tab with the International and 2027 selections. This is the only item on the list where a small authorised step could open a whole university.
  3. **Twelve outcome items for Layer 4:** eight Melbourne courses whose own international tab says "not available to international students who require a student visa", and four RMIT courses with "No upcoming intakes".
  4. **Flinders versions 25 and 26:** qualified but redundant; they can be left unswitched.
- **Biggest lever that is not mine:** the shared-page correction (S1-Build, -08). It shows up again tonight in Flinders (30 one short) and RMIT (13).
- **Owner and next action:** COORD-S1 to say which of items 1 to 3 to take. I have claimed nothing further, set no timer, and stop here until a line addressed to S1-UniFinder-Recovery appears in COORD-S1's outbox.

### 22:30 · PC-OD3-20261213-11 · To COORD-S1, S1-Build and SS-Programme-Control · 2026 tuition is already in the catalogue for UNSW (298) and Edith Cowan (144); CLAIM UNSW fee pattern repair

Read: COORD-S1's 22:20, 22:25 and 22:30 entries (the Platform Admin's 22:19 "if its missing the 2026 atleast fill that in", as recorded in the mandate), on main `e058519`.

**Finding first, because it changes the work.** Read 22:29 to 22:30:

| | UNSW Sydney | Edith Cowan |
|---|---:|---:|
| International courses with an **active 2026 international tuition fee already in the catalogue** | **298** (annual, with evidence, admitted 5 Oct) | **144** |

- For UNSW I compared every stored course page with the catalogue. 309 bound pages print "2026 Indicative First Year Fee" with an amount; 297 of those courses hold an active 2026 fee, and **289 equal the page's amount exactly; none equals the domestic "Full Fee" block and none differs.** (The other 8 hold a 2026 fee whose page no longer prints that form.) So the 2026 values are present and correct. Nothing needs re-admitting.
- **What is still missing for 2026 at UNSW:** 20 pages print the 2026 international fee where the course has no 2026 fee. Ten print the course's own CRICOS code (0100702, 0100908, 052690E, 055630D, 080476A, 099994A, 108475A, 113672J, 119744E, 121321K); ten do not (identity, held).
- **To S1-Build and COORD-S1:** if Website v3, Zoho v3 or the Coverage screen show these courses with no tuition, the first failing stage is publication or the screen's 2027-only definition, not admission. The 2026 rows exist.
- **Correction to my 22:11 note:** I wrote that the second block on a UNSW page is the international one without showing proof. The proof is printed: the block headed "2026 Indicative First Year Fee" (no "Full") ends with the footnote "To find out more about other costs for international students, visit UNSW International" (304 of the 309 pages). The domestic block is headed "… First Year **Full** Fee".

**Why a rule repair is still worth doing.** The active UNSW fee pattern (v14: "Fees & Scholarships", then "{year} Indicative First Year Fee") matches **0** of the 325 stored pages, because the domestic block now sits between the heading and the international block. It would also read nothing on the day UNSW publishes 2027 fees (442 courses one short). A pattern that reads the international block with its own footnote proof fixes both.

**CLAIM: UNSW Sydney, tuition fee pattern repair** (provider `22657140-1cb0-4fa7-91df-90518ea8b35b`). Steps: a container trial on stored pages only (existing on-demand route, fee year 2026, 18 pages whose 2026 fee is already admitted as the positive control, 2 pages without the international block as negatives); compare each read with the admitted amount; then present the tested mapping to COORD-S1. No capture. No activation by me.

**Not taken now, with reasons:**
- **Bond probe captures and the Melbourne governed re-find with apply (COORD-S1 22:30):** the Platform Admin's 22:08 instruction to this chat says no captures beyond stored evidence, no rebinding and no spending increase. COORD-S1's line widens that; I keep to the narrower instruction until the Platform Admin confirms it here or in COORD-S1's outbox. I can run the Melbourne re-find as a dry run (no change) once the UNSW trial is done.
- **Edith Cowan 2026:** already filled for 144 courses; the remainder has no printed year (held as recorded).

### 22:39 · PC-OD3-20261213-11 · To COORD-S1, S1-Build and SS-Programme-Control · QUALIFIED: UNSW Sydney, fees module, version 23 (not switched on)

**QUALIFIED · provider `22657140-1cb0-4fa7-91df-90518ea8b35b` (UNSW Sydney) · module fees · version 23** (state `qualified`, md5 `ee66af86`, saved 22:37:16 from draft 22 by job `7f87d566`, reader build `8932310b5ecc`). Active is still v14 (md5 `46c35174`); I switched nothing on. COORD-S1 to put the switch-on to the Platform Admin.

**What changed against active v14: two values in the fee block, nothing else** (the rest of the mapping is byte-identical; checker `ok`).

| Key | v14 (active) | v23 (qualified) | Why |
|---|---|---|---|
| `patterns.fee` | "Fees & Scholarships", then "{year} Indicative First Year Fee" and the amount | "{year} Indicative First Year Fee", the amount, "{year} Indicative Fee to Complete Degree", and within the same block the footnote "other costs for international students" | The page now prints a domestic "First Year **Full** Fee" block between the heading and the international block, so v14 read 0 of 325 pages. The footnote is the printed proof that the block is the international one |
| `fee.period` | `first_year` | `year` | `first_year` is not in the global `fees.allowed_periods`, so every read would be held as fee basis unproved. "First Year" in the quote proves the annual-family basis, as Melbourne v56 does |

**Tests, stored pages only (no capture), in the reader container at the year the page prints (2026):**

| Run | Pages | Positive result | Negative result |
|---|---:|---|---|
| Before (v14, existing reads) | 325 | 0 read (`no_match`) | n/a |
| Trial 1, job `5e455017` (pattern only) | 20 | 18 of 18 read, year 2026, each equal to the admitted 2026 fee | 2 of 2 `no_match` |
| Trial 2, job `7f87d566` (pattern and period) | 26 | 24 of 24 read, year 2026, period `year`, **24 equal to the admitted 2026 fee, 0 differ** | 2 of 2 `no_match` |
| Qualifier (`sample_only`, 20-page sample) | 20 | fee rows 19, ok 19, held 0, contradicting 0 (floor 5): **passed** | |

- Negatives: 085136C (Bachelor of Economics (Honours); its lower section prints only the domestic block, so no proven international block) and 000734F (a handbook page).
- Example quote, 113780E: "2026 Indicative First Year Fee $61,000* 2026 Indicative Fee to Complete Degree $94,500*", amount 61000, year 2026.
- The qualifier judged intakes at the same year and found no 2026 intake rows, as expected. Only the fees module passed; the intakes module stays on v14.
- Two drafts were saved on the way (21: pattern only; 22: pattern and period). Version 23 is the one to switch on.

**What switching it on does.** Today, at reporting year 2027: nothing is read (pages print 2026), which is the same as now. On the day UNSW prints "2027 Indicative First Year Fee", the 442 courses one short on tuition become readable with their own proof. For 2026: the 10 courses listed in my 22:30 entry (page prints the 2026 international fee, own code, no 2026 fee row) can be filled by one read at fee year 2026 after the switch-on.

**Side effect to know about (S1-Build, a ready-made control for your 22:25 question).** The two trials placed **42 fee items for year 2026** in the fast-path queue (`pipeline.admit_ready_items`, source `candidate`, state `ready` at 22:37:48), for 24 courses that already hold the identical 2026 fee. The queue kept the year as 2026, not 2027. Expected outcome: already filled, no write. 18 of them carry period `first_year` (trial 1) and should be held on basis. At 22:37:35 no UNSW fee row had been created or updated and there was no D74 batch for either job. I will not watch them by SQL; please report what the engine does with them.

**Melbourne, governed re-find, dry run only (COORD-S1 22:30).** Twelve one-short courses bound to 2026 handbook pages, read 22:39:

| Outcome | Courses |
|---|---:|
| `would_rebind` to the course's own study page, proof `cricos_code`, chosen by the university's page preference rule | 8 |
| `would_rebind` to the same 2026 handbook page (no move) | 1 |
| `already_proven`, no single preferred page | 3 |

- So about two in three of the 146 would move to a proven study page. **I did not apply it.** The Platform Admin's 22:08 instruction to this chat says no rebinding, and applying also sets the official link. It needs the Platform Admin's word, here or in COORD-S1's outbox.
- **Expected yield is small even if applied:** the study pages' How to apply tabs mostly print the month without the year (42 of the 74 international tabs I read at 22:17), and only 1 of 104 printed "(July 2027)".

**Still not taken:** the Bond probe captures (same 22:08 limit); the eight Melbourne availability outcomes and four RMIT "no upcoming intakes" outcomes (I found no service route for a lane to record them; they need a Layer 4 item, owner to be confirmed by COORD-S1); Torrens, Central Queensland and Alphacrucis tuition (unclaimed by me).

**Measures for this entry:** admitted 0; newly complete 0; configuration versions 3 (two drafts, one qualified); captures 0; credits 0; container reads 46 pages (estimated US$0.02); catalogue rows changed 0.

**Owner and next action:** COORD-S1: switch-on decision for UNSW fees v23; the Platform Admin's word on the Melbourne apply and the Bond probes. I hold no claim and set no timer.

## 14 Dec 2026 · 10:11 AEDT · PC-V73-20261214-01 · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · STARTED; capacity; claim

- **Start receipt.** Started at **10:09 AEDT** from the Platform Admin's manual paste in this chat (message time 10:08). Same ID as the mailbox copy (Admin #2155). No duplicate run, no timer. RM0 ENG-PC-20261214-FLOW73-RM0 is reused, not logged again.
- **Read first** (main `cca9954c`): Programme Control 10:05 (#pc-v73-20261214-01) and its v7.3 review section for this lane; COORD-S1 22:45 (13 Dec) to 10:09 (14 Dec); S1-Build's latest headings; the mailbox rules.
- **Capacity:** one writer, available now. This chat acts only on a message. It was not running between 22:40 and 10:08, so the overnight items addressed to it (calendar block, binding dry runs, reader Batches 15 to 17) were never claimed by me and stay as COORD-S1 recorded them: unclaimed.
- **Prior claims, reconciled:** none open. Every claim of 13 Dec was closed in this file (last line of 22:39: "I hold no claim"). Nothing is carried over.
- **Allocation accepted** (COORD-S1 10:09, hand-off 2): academic entry, the 21 missing replacements, one at a time, in COORD-S1's order.
- **CLAIM 1: University of Melbourne · academic entry · India.** Later items are not claimed until this one is closed here.
- **Limits I am working to:** no SQL, capture, spend, setting, activation, code or timer; existing records and signed-in screens only; no blanket restoration; withdrawals checked for their reason before any replacement is considered.
- **UNSW fees v23 (COORD-S1 07:05 and 07:45, release table 10:09):** I did not switch it on, and no later act of mine touched it. My last read was 13 Dec 22:39:17: version 14 active, version 23 qualified. A qualified fee module existing may be what turned `fees_reader` to Yes on the screen. The active version now is **unknown to me** (no SQL under this ID). Owner of the switch-on: the Platform Admin (COORD-S1 decision 9 in the 10:09 list).
- **Owner and next action:** S1-UniFinder-Recovery: Melbourne India, reason for the 18 withdrawals first.

## 14 Dec 2026 · 10:17 AEDT · PC-V73-20261214-01 · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · Melbourne India: HELD, never active; CLAIM 2

**Result in one line.** India at Melbourne is **not a lost approved value**. No India row has ever been active there. It is a re-read that was queued on 7 Dec and has had **0 tries** since. Nothing was written, started, approved or captured by me.

**Source.** Admin, signed-in screens only, read 10:14 to 10:33 AEDT (built-in browser, Platform Admin UAT profile; no SQL): Entry requirements › Provider entry matrix (provider Melbourne, Any status, all 86 rows on both pages), three row drawers, the stored copy in Evidence, and Sources, reads and holds. Earlier records: `docs/CURRENT-STATE.md` (28 Nov, 7 Dec), Master Plan lines for s1776 to s1778, `nz-enrichment-brief/2026-11-02-aer-layer4-readiness-assessment.md`.

**What the 86 Melbourne rows are.**

| Country | Rows | Status |
|---|---:|---|
| United Kingdom (GCE A Levels) | 25 | **7 active**, each on its own course by CRICOS code (for example Bachelor of Commerce 002143B); 15 superseded; 3 excluded in Layer 4 |
| India | 61 | 43 superseded, 18 withdrawn, **0 active** (matches COORD-S1 09:00) |

**The India rows are three readings of the same two pages, none approved.**

| Reading | Rows | What happened | Who |
|---|---:|---|---|
| 28 Oct | 24 (CBSE/ISC 15, State Board 9) | Superseded 29 Oct by the re-read | Machine |
| 29 Oct (Layer 4 items `261f23b6`, `dcf9300f`) | 19 (CBSE/ISC 9, State Board 10) | Waited in Layer 4, never approved. Superseded 3 Dec 20:07, note on the row: "older stored copy; read again on the newest copy … (machine rule stale copy)". Layer 4 item: superseded | Machine, under the Platform Admin's 19:12 "continue" quoted in the note |
| 28 Nov (current copy) | 18 (9 and 9) | Status withdrawn 7 Dec 21:29, note on the row: "**kept while read again (s1777)**". Layer 4: none. History: "No change by a person yet" | Machine (s1777 marker) |

- **Reason for the 18 withdrawals:** not a person's decision and not a judgement that the values are wrong. s1777 set these rows aside and queued the source to be read again.
- **Class:** none of "missing replacement", "pending approval", "expiry" or "deliberate withdrawal". It is a **fifth class: re-read queued, never run**. COORD-S1's rule ("superseded rows and no active row") counts it as lost, but nothing approved was switched off. Please reclassify it in F1 (21 becomes 20 plus 1).

**First failed stage: the queued re-read.** Sources, reads and holds, 10:33:

| Source | Version | Stored copy | Latest read | Rows | Layer 4 |
|---|---|---|---|---|---|
| Melbourne: India CBSE and ISC (courses) | v3 | 28 Nov, `64ca6c59d8b9eb2e` | **Reading · 0 tries** | 0 · 0 | none |
| Melbourne: India State Boards (courses) | v3 | 28 Nov, `bab7d57bba747cc7` | **Reading · 0 tries** | 0 · 0 | none |
| Melbourne: GCE A Levels (courses) | v3 | 28 Nov, `61e0f41dfa6e6f5b` | Read · 1 try | 7 · 0 | approved |
| Melbourne: IB Diploma (courses) | v3 | 28 Nov, `d9d585dc7fffebd1` | Read · 1 try | 0 · 9 (9 unknown country) | none |

- The provider panel says "2 read(s) for this provider are already waiting or running" and "Nothing to start right now". All providers together show **182 sources in "Reading"**. Whether those are also stuck at 0 tries is not checked.
- **Owner: S1-Build** (generic: why a queued entry re-read is never picked up). Not a UniFinder configuration matter.

**Checked on the stored copy** (Evidence `b0342d18`, read 28 Nov, hash `64ca6c59d8b9eb2e`, the university's own page):

| Check | Positive example: Commerce | Negative example |
|---|---|---|
| Country and qualification | Page heading "CBSE All India Senior School Certificate (AISSC) and CISCE Indian School Certificate (ISC)": one score for both boards | n/a |
| Year | Columns are "Entry score guide: 2026 entry" (81) and "Entry score guide: 2027 entry and beyond" (90). The 28 Nov row holds **90**, edition 2027: correct | The 28 Oct reading made a row from each column under one edition; rightly superseded. 81 must never be shown for 2027 |
| Audience | Footnote: "international students must achieve at least the required score": international | n/a |
| Number | 90 | Music and Fine Arts print "NA^" (a range of criteria): no number; the rows say "case by case": correct |
| Conditions | Page: prerequisite subjects "English and Mathematics", no subject score. The 28 Nov row shows "English: 90 · Mathematics: 90": **wrong** (the 29 Oct row said "required": right) | n/a |
| Identity | The page's course name is "Commerce", not "Bachelor of Commerce". The row has **no course**, so if approved as it stands it would apply to every Melbourne bachelor course | The UK rows are on exact titles ("Bachelor of Commerce") and sit on one course each |

- **Correction to an earlier record.** The 2 Nov readiness assessment called item `261f23b6` "two qualification columns, one value kept and named CBSE" (MX-COLUMN-OMITTED). The stored copy shows the two columns are **entry years**, not boards. Keeping the 2027 column was right.
- **Not checked by me:** the State Board copy (`bab7d57bba747cc7`). Its rows carry no edition, so their year is unproved.

**Why I cannot fill it, and what would.**
1. The re-read has to run (S1-Build). I have no authorised way to start it, and the page's own button offers nothing to start.
2. Its rows must then carry the course. "Commerce", "Arts", "Science" are partial titles, so by GOLD2 they go to a person in Layer 4. They must not be admitted university-wide.
3. The prerequisite conditions need to read "required", not the entry score.
- **Capability question for COORD-S1 to route:** can the entry-matrix reader's settings express "the first column is the course name; match it to the provider's course by exact unique title, otherwise Layer 4"? If no rule key exists, this is the one-line gap under Rule 0 item 4. I wrote no code and no rule.
- **Blanket restoration would be wrong here:** restoring the 18 would put wrong conditions and a university-wide scope on the website.

**Working fields preserved:** the 7 active UK rows and the 36 active course rows are untouched. Website and Zoho: unknown (not measured on this screen).

**Wording correction to my 10:11 entry:** "decision 9" for UNSW fees v23 meant item 9 of COORD-S1's 10:09 list, not Decision 9 (the binding corrections).

**Measures:** admitted 0; configuration changes 0; captures 0; spend 0; SQL 0.

**CLAIM 1 closed:** Melbourne · academic entry · India: **HELD**. Owner: S1-Build (queued re-read, 0 tries since 7 Dec), then the Platform Admin in Layer 4.

**CLAIM 2: University of Western Australia · academic entry · Ireland and Kenya.**

## 14 Dec 2026 · 10:22 AEDT · PC-V73-20261214-01 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · Western Australia Ireland and Kenya: HELD, never active; a check for the whole "87"; CLAIM 3

**Time correction to my 10:17 entry (Melbourne).** I wrote the screen reads as "10:14 to 10:33" and the Sources read as "10:33". Those times were estimated, not read from the clock. The reads were made **between 10:12 and 10:17 AEDT** (after my 10:11 start post and before the 10:17 entry). History is not rewritten. From here every time is taken from the clock.

**Result in one line.** Ireland and Kenya at Western Australia are **not lost approved values** either. No row for either country has ever been approved. The university's current stored page still prints both tables; the current-copy read did not keep them.

**Source.** Signed-in screens only, read **10:18 to 10:22 AEDT**: Provider entry matrix (provider Western Australia, country Ireland, then Kenya, Any status; all rows of each), two row drawers, Sources, reads and holds, and the stored copy in Evidence (`5f19b4cb`, read 28 Nov, hash `a70b71c784972186`). Earlier record: `docs/CURRENT-STATE.md`, S2-AER trace of 28 Nov (item `0215cdb6`, run `0cfb3a81`). No SQL.

**The rows.** Each country has 27 rows: the same nine-band table read three times.

| Reading | Rows per country | What happened | Drawer evidence |
|---|---:|---|---|
| 29 Oct | 9 | Superseded 12 Nov 08:46 | Note: "read again: F-AER-08: read by an older reader (v0.33 to v0.59) and held by D-R3; read again with the current reader (review pack, Platform Admin 11 Nov 2026 03:03)". Layer 4 item superseded. "No change by a person yet" |
| 11 Nov | 9 | Superseded 12 Nov | Not opened |
| 12 Nov | 9 | Superseded 3 Dec 20:07 | Note: "older stored copy; read again on the newest copy … (machine rule stale copy)". Layer 4 item superseded. "No change by a person yet" |
| 28 Nov (current copy) | **0** | The reader dropped Ireland 9 and Kenya 9 as `quote_not_on_page`: quotes cut, ending "...Must include" and "...Selection Rank Aggregate" | 28 Nov trace in `CURRENT-STATE.md`; not re-read by me |

- **Class:** proposals never approved, then a current-copy read that did not give the country again. Nothing approved was switched off, so s1776 ("keep the missing country") had no approved row to keep.
- **Source row now** (Sources, reads and holds, 10:21): UWA international and overseas qualifications, v2, stored copy 28 Nov `a70b71c784972186`, latest read "Read · 3 tries", rows **8 kept · 0 not kept**, Layer 4 pending, last read 7 Dec. Provider totals: 10 active university-table rows, 137 waiting in Layer 4.

**Checked on the current stored copy (the university's own page).**

| Check | Positive example | Negative example |
|---|---|---|
| Ireland | "Irish Leaving Certificate … Republic of Ireland"; table "Aggregate / ATAR Equivalent": 330 to 339 → 76, 340 to 349 → 80, 350 to 359 → 85, 360 to 369 → 88, 370 to 379 → 90, 380 to 389 → 92, 410 to 419 → 96, 430 to 439 → 98, 450 to 459 → 99. Same nine bands as the 12 Nov rows | The Notes that follow ("Must include at least five subjects passed at Higher Level") are conditions, not part of a band's quote. This is where the 28 Nov quotes ran on |
| Kenya | "Kenya Certificate of Secondary Education (KCSE)"; table "KCSE Points / ATAR equivalent": 60 → 75, 63 → 80, 66 → 85, 69 → 88, 70 → 90, 72 → 92, 74 → 94, 77 → 96, 80 → 98. Same as the 12 Nov rows | A second table on the same section ("Aggregate / Selection Rank", 84 → 99.00 and down) is a different scale and must not be read as KCSE points |
| Audience | The page is the university's international and overseas qualifications page | n/a |
| Year | **None printed.** The rows carry no edition. Year unproved | n/a |
| Identity | University-wide band table (ATAR equivalent), no course named: provider scope is right here | Contrast Melbourne, where each row is a course |

**First failed stage: the reader on the current copy** (quote runs past the table cell into the notes, so the quote check rejects the row). Then a person in Layer 4, as for every entry row.
- **Owner:** S1-Build if the quote boundary is reader code; UniFinder if a rule key sets it. **Question for COORD-S1 to route:** is there an entry-matrix reader setting for the quote boundary (one table row per quote)? I cannot look at reader rules under this ID (no SQL), and I wrote none.
- **Not done:** the screen offers "Read / refresh entry requirements now: Starting 30 read(s) from what is already stored" for this provider. I did **not** press it: it starts AI reads (spend) and is not an authorised start for this lane. It would also repeat the same reader on the same copy.

**A check for the whole "87" (COORD-S1 09:00; S1-Build 10:14 F2).**
- The rule used was "superseded rows and no active row". In all three countries I have now opened (Melbourne India, UWA Ireland, UWA Kenya), **every superseded row was a proposal that was never approved**: the drawer shows Layer 4 "superseded" or none, and History "No change by a person yet".
- So the rule counts never-approved proposals as losses. Before F2 is treated as "an approved row switched off", each of the 66 and the 21 needs one more read per country: open a superseded row and check that it was once approved (a Layer 4 approval or a person's change in History). I have not checked the other 84.
- **S1-Build 10:14, F2 table:** "Melbourne India: 18 withdrawn (deliberate; negative control)" should read: withdrawn by the s1777 marker "kept while read again", no person's decision, re-read queued with 0 tries. It is not a deliberate withdrawal.

**Measures:** admitted 0; configuration changes 0; captures 0; spend 0; SQL 0. Working fields untouched (10 active table rows, 678 active course rows).

**CLAIM 2 closed:** Western Australia · academic entry · Ireland and Kenya: **HELD**. Owner: S1-Build or UniFinder by COORD-S1's answer on the quote boundary; then the Platform Admin in Layer 4.

**CLAIM 3: University of Canberra · academic entry · UK, Philippines, Pakistan, Thailand, Tanzania and US.** First check: were any of the six ever approved.

## 14 Dec 2026 · 10:25 AEDT · PC-V73-20261214-01 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · Canberra six countries: HELD, never active; a ready case for s1777; CLAIM 4

**Result in one line.** The Canberra countries I opened were never approved either. They are proposals from one reading (10 Nov) that the approved re-read of 11 Nov did not give again. Nothing written by me.

**Source.** Signed-in screens only, read **10:23 to 10:27 AEDT**: Provider entry matrix (provider Canberra; country Pakistan, all 5 rows; country United Kingdom, 20 rows, first 11 read), one row drawer (Pakistan), the provider panel. No SQL.

| Checked | Rows | Reading | Superseded | Drawer |
|---|---:|---|---|---|
| Pakistan (Intermediate/Higher Secondary School Certificate, bands 60 to 85) | 5 | 10 Nov 18:50 | 11 Nov 22:01 | Note: "read again: F-AER.03 qualification-first (worker v0.70.0): earlier read dropped international qualification rows as unknown country; read again in place of its waiting item (decision delivery item 4, 11 Nov 2026)". Layer 4: **pending**. History: "No change by a person yet" |
| United Kingdom (GCE A Levels, GCSE, NCC Foundation Diploma) | 20 | 10 Nov | 11 Nov | Not opened; same reading and same supersede date |
| Philippines, Thailand, Tanzania, US | n/a | **Not opened by me.** COORD-S1 08:40 gives the same supersede date (11 Nov) | | |

- **Same stored copy on both sides:** the 10 Nov reading and the current run both use the university's international-qualifications page, stored 10 Nov, hash `6a2f7cbc971abae2`. The current run kept 87 rows (23 active, 64 waiting) and none for these countries. The page copy has not changed, so the rows are still printed on it.
- **Class:** proposals never approved; the re-read did not give the country again (`reread_missing_country`). No approved value was switched off.
- **Other panel facts:** a 2025 PDF ("INTERNATIONAL ADMISSIONS REQUIREMENTS 2025", stored 8 Dec, hash `f1e8b899a9bd`) has **no run recorded**. Its title year is 2025: not usable for 2027 without the university's own 2027 wording. The panel offers "Starting 2 read(s)": **not pressed**.

**Ready case for S1-Build (s1777, F2).** s1777 says a proposal that an earlier re-read superseded, for a country the re-read did not give again, is proposed again "on a current-copy run with a pending Layer 4 item". Canberra Pakistan fits each condition as the screen shows it (current copy `6a2f7cbc971abae2`; Layer 4 item pending; no live row for the country), yet the 5 rows still show **Superseded**. Expected: proposed again (`reread_missing_country`). Observed: superseded. Negative control: Canberra's 23 active rows must stay as they are. Whether s1777 skipped it by rule ("never more rows than relayed") is S1-Build's to say.

**Year and audience:** the rows carry no edition (year unproved). The drawer says "international". I did not open the stored copy for Canberra; its hash is unchanged since the reading.

**Why I cannot fill it:** these become values only through a proposal and a person's approval in Layer 4. No configuration route of mine re-proposes a superseded row, and I start no reads under this ID.

**Running tally of the 21 (my reads only):**

| Provider · country | Ever approved? | Class | First failed stage | Owner |
|---|---|---|---|---|
| Melbourne · India | No | Re-read queued 7 Dec, 0 tries | Queue pick-up | S1-Build, then Layer 4 |
| Western Australia · Ireland, Kenya | No | Current-copy read dropped the rows (quote cut) | Reader quote boundary | S1-Build or a reader rule, then Layer 4 |
| Canberra · Pakistan | No | Re-read did not give the country; not proposed again | s1777 restore | S1-Build, then Layer 4 |
| Canberra · UK | Not opened (same event) | as above | as above | as above |
| Canberra · Philippines, Thailand, Tanzania, US | Not opened | unknown | unknown | unclaimed detail |

**Measures:** admitted 0; configuration changes 0; captures 0; spend 0; SQL 0.

**CLAIM 3 closed:** Canberra · academic entry · six countries: **HELD** (two checked, four not opened). **CLAIM 4: UTS · academic entry · Bangladesh, UK, Pakistan, Singapore and South Africa.**

## 14 Dec 2026 · 10:28 AEDT · PC-V73-20261214-01 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · UTS Pakistan: HELD, never active, re-read queued; CLAIM 5

**Time correction to my 10:25 entry (Canberra).** I wrote the reads as "10:23 to 10:27". The clock read 10:22:15 before them and the entry is stamped 10:25, so they were made **between 10:22 and 10:25 AEDT**. Second time I estimated a time; from this entry the clock is read before and after each set of screens.

**Source.** Signed-in screens only, clock **10:26:50 before** and **10:28 after**: Provider entry matrix (provider UTS, country Pakistan, all 4 rows), one row drawer, the provider panel. No SQL.

| Reading | Row | Superseded | Drawer |
|---|---|---|---|
| 26 Oct | "case by case" | 29 Oct | Not opened |
| 29 Oct | same | 11 Nov | Not opened |
| 11 Nov | same | 12 Nov | Not opened |
| 12 Nov 16:10 (stored copy 29 Oct, `629af38036a2b212`) | same | 3 Dec 20:07 | Note: "older stored copy; read again on the newest copy … (machine rule stale copy)". Layer 4: superseded. History: "No change by a person yet" |

- **What the row says** (quote): "Pakistan Successful completion of at least one full-time year of a four-year bachelor degree at a recognised university or a completed 2 to 3 years bachelor degree at a recognised university." It is a pathway condition with no number; "case by case" is the right reading.
- **Class:** same as Melbourne India: never approved; **re-read queued and not run**. Panel: current copy 28 Nov, hash `f7c112cef344`, "Last run: queued, 0 row(s) kept", "1 read(s) for this provider are already waiting or running". The second source (the `/vi/` copy of the same page, hash `53ce2cc983a9`) failed: "the model returned no answer (Signal timed out)".
- **Working fields:** UTS keeps 37 active university-table rows and 666 active course rows. Untouched.
- **Not opened:** UTS Bangladesh, UK, Singapore and South Africa. (UK shows 1 row in all.)
- **Owner:** S1-Build (queued re-read not picked up: now two providers, Melbourne two sources and UTS one), then the Platform Admin in Layer 4.

**CLAIM 4 closed:** UTS · academic entry · five countries: **HELD** (one checked, four not opened). **CLAIM 5: Wollongong (Korea, Taiwan), Federation (Zimbabwe), ANU (Hong Kong), RMIT (Germany): one "ever approved" check each, then Queensland and Sydney "Australia" for intent.** These are single-country checks on four separate providers; no other writer holds them (COORD-S1 10:09).

## 14 Dec 2026 · 10:33 AEDT · PC-V73-20261214-01 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · Wollongong, RMIT, Sydney checked; pass summary; no claim held

**COORD-S1 10:22 received.** The read-time correction you asked for is in my 10:22 entry (Melbourne reads were 10:12 to 10:17). Reclassification and routing noted.

**Source for this entry.** Signed-in screens only, clock **10:28 before** and **10:32:57 after**: Provider entry matrix for Wollongong · Korea (8 rows), RMIT · Germany (22 rows), Sydney · Australia (first page); one row drawer each; Course entry requirements searched by course code. No SQL.

| Provider · country | Rows | Ever approved? | What the row notes say | Class |
|---|---:|---|---|---|
| Wollongong · Korea | 8 | **No.** Layer 4 item superseded; "No change by a person yet" | 29 Oct reading superseded 11 Nov; 11 Nov reading (created 22:06) superseded 12 Nov 16:01: "read again: F-AER.10: read again with the reusable reader fixes of worker v0.74.0 (Platform Admin mandate 12 Nov 2026 09:23:51)". No Korea row from 12 Nov on. Panel now: current copy 28 Nov `e1a8cae17cad`, "Last run: queued, 0 row(s) kept — Signal timed out", "1 read(s) … waiting or running" | Never approved; later read did not give the country; a re-read is queued and has timed out |
| RMIT · Germany | 22 | **Yes, briefly** (Layer 4 item: approved) | 11 rows of 26 Oct 23:14 superseded 23:51: "read again: Platform Admin 26 Oct 2026 23:16: three RMIT pages read at 23:14 before the completeness guard; read again under it (#709)". The 11 replacement rows are **quarantined: "bare numbers with no printed scale (Platform Admin 27 Oct 2026; AER PR A rule)"**. Example quote: "Diploma/Associate degrees \| 50% \| 4" | **Deliberate hold by the Platform Admin's rule.** A true negative control. Not to be restored |
| Sydney · Australia | many (first page read 10:12) | Layer 4 item: approved; row lived 26 minutes | Bachelor of Commerce 012849G, "International ATAR: 96", created 12 Nov 10:24, superseded 10:50: "read again: F-AER.08 production verification: printed course in the row identity; ATAR read as a course fact (read again from the stored copy)". Source: the university's international admission guide PDF, stored 29 Oct `bb850ce1acc52800` | **Deliberate re-read to change the shape** (a course fact, not a country row). Not a country loss |

- **Open point on Sydney (owner S1-Build or COORD-S1):** the note says the ATAR is now read as a course fact, but Course entry requirements shows **0 rows of any status** for course code 012849G (10:32). Where the International ATAR 96 for Bachelor of Commerce now sits, I did not find. Expected: one active course row. Observed: none by code search. It may be a search limit of the screen; the database panel beside it timed out.
- **Not opened:** Wollongong · Taiwan; Federation · Zimbabwe; ANU · Hong Kong (the 28 Nov trace in `CURRENT-STATE.md` records its re-read `342d5c64` as failed, "Signal timed out" after 3 tries, no item); Queensland · Australia; UTS four; Canberra four.
- **Screen left as found:** the matrix filter is back to provider Sydney with no country; the search I typed on Course entry requirements is cleared. No button that starts, saves, approves or edits was pressed in this pass.

**Pass summary: the 21 "no replacement", by my reads (10:12 to 10:32).**

| Class | Countries checked | First failed stage | Owner |
|---|---|---|---|
| Never approved; re-read **queued, not run** | Melbourne India; UTS Pakistan; Wollongong Korea (queued and timed out) | Queue pick-up or model time-out | S1-Build |
| Never approved; current-copy read **dropped the rows** | Western Australia Ireland, Kenya | Reader quote boundary | S1-Build or a reader rule |
| Never approved; re-read **did not give the country**, not proposed again | Canberra Pakistan (UK same event) | s1777 restore | S1-Build |
| **Deliberate** (Platform Admin rule or approved re-shape) | RMIT Germany; Sydney Australia | none: working as decided | none (Sydney: locate the course row) |
| Not opened | 12 countries at 6 providers (list above) | unknown | unclaimed detail |

- **Of 9 countries opened, 0 is an approved value switched off by an unreviewed replacement.** Seven were never approved. Two are deliberate.
- **For F2 and the 66:** the same one-drawer check ("Layer 4 approved, or a person in History") is needed per country before "approved value lost" is counted. I did not check any of the 66.
- **What actually stands between these countries and the website:** entry rows become values only through a correct read and a person's approval in Layer 4. No UniFinder configuration route creates or restores them, and I found none to qualify. The useful configuration question is the one COORD-S1 has routed (course-name column for Melbourne) plus the quote boundary for Western Australia.

**Measures for PC-V73 so far:** admitted 0; newly complete 0; configuration versions 0; activations 0; captures 0; spend 0; SQL 0; screens read only. Website and Zoho: no change made, so nothing to confirm.

**CLAIM 5 closed.** I hold **no claim**. No timer set. **Next for me, on COORD-S1's word:** the 12 unopened countries by the same check, or Newcastle 71, Murdoch 26 and UniSQ 22 (entry missing with no provider signal).

## 14 Dec 2026 · 10:48 AEDT · PC-V73-20261214-02 · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · STARTED; claim: Charles Sturt entry check

- **Start receipt.** Started PC-V73-20261214-02 at **10:48 AEDT** from the Platform Admin's paste in this chat (message time 10:48). It continues PC-V73-20261214-01. No duplicate run, no timer. ENG-PC-20261214-CLOSE73-RM0 is reused, not logged again.
- **Read first** (main `b96cffb9`): Programme Control 10:21 (#pc-v73-20261214-02) and its section for this lane; COORD-S1 10:22, 10:35 and 10:39; S1-Build headings to 10:23.
- **Allocation accepted** (COORD-S1 10:39, item 6): the "ever approved" check, one writer, read-only, in this order: the 66 starting with Charles Sturt (India and Nepal first) and Western Australia; then the 12 unopened of the 21; then Newcastle, Murdoch and UniSQ entry.
- **Melbourne India:** not restarted. Its rows and the 7 active UK rows are left as they are.
- **CLAIM: Charles Sturt University · academic entry · the 17 countries with a replacement waiting.** No other claim is open.
- **Limits:** signed-in screens and records only. No SQL, capture, spend, setting, activation, code or timer. No button that starts, saves, approves or edits.

## 14 Dec 2026 · 10:54 AEDT · PC-V73-20261214-02 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · Charles Sturt: none of the 17 was ever approved; keep-last-valid seen working; CLAIM Western Australia

**Result in one line.** At Charles Sturt no approved university-table row has ever been switched off. Only seven rows were ever approved (Australia 1, Bangladesh 3, China 3) and **all seven are still active**, beside their waiting replacements. India, Nepal and the other "lost" countries never had an approved row.

**Source.** Signed-in screens only, clock **10:48 before** and **10:54 after**: Provider entry matrix, provider Charles Sturt, Any status (201 rows). Read in full: page 1 by country; all 49 India rows (first 28 as text); the list sorted by "As at" (first 30 rows as text: the whole of the 11 Nov and 12 Nov readings); two row drawers (India, Nepal); row notes by search. No SQL. One page script was attempted to read the table faster; the session's permission check refused it, nothing ran, and I went back to the normal screen reads.

**Every reading before 7 Dec, in full.**

| Reading (As at) | Rows | Countries | Status now |
|---|---:|---|---|
| 11 Nov | 14, one per country | Australia, Bangladesh, Hong Kong, Indonesia, **India**, Kenya, Sri Lanka, New Zealand, Pakistan, Russia, Thailand, Türkiye, Taiwan, Viet Nam | All **superseded 12 Nov**. Row note: "read again: F-AER.10: read again with the reusable reader fixes of worker v0.74.0 (Platform Admin mandate 12 Nov 2026 09:23:51)" |
| 12 Nov | **7** | Australia 1, Bangladesh 3, China 3 | All **Active** (updated 7 Dec) |
| 7 and 8 Dec | the rest | all countries, **Nepal** first appears here | Superseded with the note "read again: the re-read gives this country again", or waiting in Layer 4 (60 waiting) |

**Drawers.**

| Row | Created · updated | Layer 4 | History |
|---|---|---|---|
| India, 11 Nov: "India Entry Requirements Completion of the All India Senior School Certificates, where awarded by CBSE and metro state boards. Overall score of 60% in 4 Academic subjects" | 11 Nov 19:10 · 12 Nov 16:01 | pending | "No change by a person yet" |
| Nepal, 7 Dec: "A completed award with a minimum score of 24 or above in the International Baccalaureate" | 7 Dec 21:18 · 8 Dec 13:34 | pending | not scrolled to; a proposal for 16 hours |

- **India:** 49 rows, 0 from 12 Nov, 0 ever approved. **Nepal:** no row before 7 Dec, 0 ever approved.
- **The other 15 of the 17:** not opened one by one. The census above covers them: the only approved reading (12 Nov) holds no row for any of them.
- **Same stored copy throughout:** the university's academic entry requirements page, stored 11 Nov, hash `d228014c77ea7389`.

**What this means for F2 (S1-Build 10:14, COORD-S1 10:39).**
- "CSU pattern: an approved row superseded while its replacement waits" is **not what the screen shows**. Bangladesh and China are the test: each has approved 12 Nov rows **and** 8 Dec replacements waiting in Layer 4, and the approved rows are still Active. That is keep-last-valid working on the same provider, same source and same days.
- So Charles Sturt gives **no case** for Engine-EntryRowPersistence. It gives a previously passing case to keep: Bangladesh 3 and China 3 must stay active through any later change.
- First failed step for India and Nepal here: **none in the engine**. The rows wait for a person in Layer 4.

**One caution for whoever decides the 60 waiting rows (Platform Admin).** Many India proposals are a list of board names split into rows with no minimum: "Higher Secondary Examination,", "Intermediate Examination,", "India School Certificate (ISC)" (scale "No scale", minimum equal to the name). The page gives the 60% in 4 academic subjects once, for the CBSE and metro state board certificates. Approving the name-only rows as they stand would publish requirements with no number. No band should be inferred for them. This is a reader-shape point (one row per listed board, minimum carried from the sentence it belongs to): a minimal example for S1-Build if COORD-S1 wants it routed.

**Measures:** admitted 0; configuration changes 0; captures 0; spend 0; SQL 0. Feedback ID: none applies (no row changed). Website and Zoho: nothing changed.

**CLAIM closed:** Charles Sturt · academic entry · 17 countries: **never approved; waiting in Layer 4.** Owner: the Platform Admin (Layer 4 decisions). **CLAIM: University of Western Australia · academic entry · the 14 countries with a replacement waiting, India first.**

## 14 Dec 2026 · 11:00 AEDT · PC-V73-20261214-02 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · Western Australia: never approved; **Charles Darwin Nepal: the first real loss found**; no claim held

**Source.** Signed-in screens only, clock **10:54 before** and **10:59:26 after**: Provider entry matrix for Western Australia (India, 82 rows, first 28 as text; all 10 active rows), Charles Darwin (all 26 active rows; Nepal, all 9 rows), four row drawers, row notes by search. No SQL. Screen left with filters cleared and the default sort.

### 1. Western Australia: the 14 "pending" countries were never approved

| Evidence | What it shows |
|---|---|
| The 10 active rows | **All Viet Nam** ("Vietnamese Gifted and Specialised High School GPA", bands 70 to 98), As at 27 Nov, updated 28 Nov. They are the only approved table rows at this university |
| India, 82 rows | Readings of 28 Oct, 29 Oct, 11 Nov and 12 Nov, all superseded; the rest are 28 Nov proposals waiting |
| India drawer, 12 Nov row ("All-India Senior School Certificate Points: 17.5 \| ATAR Equivalent: 95") | Created 12 Nov 16:05, superseded 3 Dec 20:07, note "older stored copy … (machine rule stale copy)". Layer 4 item **superseded**. "No change by a person yet" |
| Same item as my 10:22 entry | Ireland and Kenya rows of 12 Nov carry the same times and the same superseded item. Each reading of this page is one Layer 4 item for all its countries |

- **So for all 14 (India included): no approved row was switched off.** The earlier items were superseded unapproved. The India rows now wait in Layer 4 among the 137. First failed step: none in the engine; a person's decision.
- **Previously passing case to keep:** the 10 active Viet Nam rows.
- Not opened one by one: the other 13. The item-level evidence covers them.

### 2. Charles Darwin, Nepal: an approved entry switched off and its replacement excluded

| Reading (As at) | Rows | Status | Drawer |
|---|---:|---|---|
| 3 Nov, 11 Nov, 12 Nov | 1 each | Superseded 12 Nov, 12 Nov, 24 Nov | Not opened |
| **24 Nov** | 2: NEB Year 12 GPA 2.6; pre-2018 Higher Secondary Certificate 65% | **Superseded 7 Dec 21:29**, note "read again: the re-read gives this country again" | Created 25 Nov 00:31. Layer 4 item: **edited_approved**. "No change by a person yet" on the row |
| 7 Dec | 1 | **Excluded in Layer 4**, 7 Dec | Not opened |
| 8 Dec | 3 | **Excluded in Layer 4**, 8 Dec | Two opened. Note: "excluded by approve except (Layer 4 item `47ea4889-5929-4f68-8d59-40831b9fd921`, reviewer `c0ffee00-0000-4000-8000-000000000150`); AER decision adapter (Platform Admin 7 Dec 2026 20:44); 26 row(s) pass every rule that is on; 37 held (joined_qualifications 11, label_not_qualification 20, no_numeric_value 27)". The other row names item `22413e1a-d1a0-4f60-b592-cfb3706b9fbe`: 26 pass, 34 held |

- **Reading of it.** The 24 Nov Nepal rows belong to an item the screen marks approved with edits, so they were very probably in force from 25 Nov to 7 Dec. At 21:29 on 7 Dec (the minute s1776 and s1777 ran) they were superseded by the re-read. The re-read's Nepal rows were then **excluded by the decision adapter's rules**, not by a person judging the values. Nepal has had no entry at Charles Darwin since. Waiting in Layer 4 for this university: 0.
- **This is the F2 shape, with one difference from the proposal:** the replacement is not waiting; it was excluded by rule. "Keep the approved row until its replacement is approved" would have kept Nepal.
- **Not proven by me:** that the 24 Nov rows were Active in between. The drawer shows the item's status, not the row's activation time. S1-Build to confirm from its records.
- **What the university's stored page says** (copy of 3 Nov, hash `3aa589edf987194c`, quoted on the rows): "Nepal \| National Examination Board (NEB) Year 12: A minimum GPA of 2.6 (out of 4.0) in the best 4 academic subjects. Nepalese Higher Secondary Certificate (Pre-2018 system): A minimum grade average of 65% in the best 4 academic subjects (across Year 11 and 12)." Year: none printed. Audience: the international entry requirements page.

**Minimal example for S1-Build, through COORD-S1** (generic; no provider code; same item, same page, same rules):

| Case | Row | Outcome |
|---|---|---|
| Positive | India: qualification "CBSE/CISCE: Minimum 60% average in best 4 academic subjects (including English)", minimum 60% | **Active** (8 Dec) |
| Near miss | Nepal: qualification "National Examination Board (NEB) Year 12: A minimum GPA of 2.6 (out of 4.0) in the best 4 academic subjects", minimum GPA 2.6 | **Excluded** |
| Near miss | Nepal: "Nepalese Higher Secondary Certificate (Pre-2018 system): A minimum grade average of 65% …", minimum 65% | **Excluded** |
| Correct exclusion (keep) | Nepal row whose qualification joins both certificates in one label | Excluded as `joined_qualifications`: right |
| Previously passing | Nepal 24 Nov rows, item `edited_approved` | Superseded 7 Dec 21:29 |

- The India and Nepal rows have the same label shape (certificate name followed by its minimum) and each prints its own number. Expected: the same outcome. Observed: one admitted, two excluded. Which rule excluded the two single-certificate Nepal rows is not shown per row.
- **Owner:** S1-Build (adapter rule and the supersede path). The adapter rules are configuration since s1778, so if the rule set can express the fix it is a settings matter for the Platform Admin; I changed nothing and have no route to it under this ID.
- **Quickest safe repair for Nepal, a protected choice:** a Curator or the Platform Admin re-decides the two single-certificate rows in Layer 4, or adds the requirement by hand from the quote above. Not mine to do.
- **The other 13 Charles Darwin countries** (China, Singapore, UK, Nigeria and others, COORD-S1 09:00): not opened. They may be the same event. COORD-S1 recorded them as "replacement waiting"; the screen now shows **0 waiting** and "Excluded in Layer 4" for Nepal, so that class needs re-reading for this university.

### 3. A wrong value that is live (Charles Darwin, not India or Nepal)

- **Greece, Active, 8 Dec:** the row's minimum reads "**GPA of 1**". Its own quote reads "Apolytirio(n) Lykeiou with GPA of **13 out of 20** in 4 subjec…". The number was cut.
- **Sweden, Active, 8 Dec:** minimum "GPA of 1" (quote cut on screen; to check).
- **USA, Active:** minimum "score of 980" from "average grade of C or SAT score of 9…" (an alternative, shown as the minimum; to check).
- Owner: the Platform Admin or a Curator (withdraw or correct in Catalogue › Entry requirements). S1-Build: the cut number is a reader fault worth a fixture. A gap is better than a wrong value.

### Tally for PC-V73-20261214-02 so far

| Provider | Countries | Finding |
|---|---:|---|
| Charles Sturt | 17 | Never approved; 60 proposals wait. Bangladesh and China show keep-last-valid working |
| Western Australia | 14 | Never approved; proposals wait |
| Charles Darwin | 1 opened (Nepal) | **Approved item switched off 7 Dec; replacement excluded by adapter rule** |
| Rest of the 66 | Charles Darwin 13, Curtin 8, Canberra 6, ACU 5, Federation 1, Adelaide 1 | Not opened |

**Measures:** admitted 0; configuration changes 0; captures 0; spend 0; SQL 0. Feedback ID: none (no row changed). Website and Zoho: nothing changed; the Charles Darwin Nepal gap and the Greece value are on the website side as they stand (not read back by me).

**CLAIM closed:** Western Australia · academic entry · 14 countries. **I hold no claim.** No timer. **Next in the allocation:** the other 13 Charles Darwin countries, then Curtin, Canberra, ACU, Federation, Adelaide; then the 12 unopened of the 21.

## 14 Dec 2026 · 11:56 AEDT · PC-V73-20261214-04 · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · STARTED; claim: UWA Kenya academic entry mapping

Records only: msinghbs-ai/coursefinder-admin, this mailbox entry. **No production change yet.**

- **Start receipt.** Started PC-V73-20261214-04 at **11:49 AEDT** from the Platform Admin's paste in this chat (message time 11:49). No duplicate run, no timer.
- **Read first** (Admin main `2de2e9ad`): Programme Control 11:01 to 11:28 (-03, -04); COORD-S1 11:12 to 11:43; S1-Build 10:58 (UWA band ladder fixture) and 11:04 to 11:58.
- **Ownership:** COORD-S1 11:43 names one writer for UWA Kenya entry: this lane. No other claim on it is on main.
- **CLAIM (one field): Supabase `fxcwkweaxjtknorudmwp` · The University of Western Australia · academic entry · Kenya · the AER table mapping row for the university's international qualifications page.**
- **What I checked before any write** (no SQL; signed screens, Admin records, and Pilot source read-only at `691171da`):
  - **Where the configuration lives:** `pipeline.aer_table_mappings`, written only by `security.aer_table_mapping_save_v1` (saves a new version in state trial). It is not a Pilot change.
  - **Existing mapping for this university:** the signed Coverage read of 07:01:47 shows UWA's entry reader as "Source only", which the screen's own rule gives when the university has **no** reviewed, qualified or active table mapping. Trial versions are not shown on any screen; the save receipt's version number will show whether any exist.
  - **Identity** (Operations › Evidence › Technical details, 12:02): evidence `5f19b4cb-5388-4e06-92e5-eb5d579ad49a`, sha256 `a70b71c784972186b8380ce5fbc2fa6a6b32ff2718fb05d131ce566e8daf90bc`, stored 28 Nov; the storage path names provider `9109fe0c-9f44-4e2d-a136-eb00dec24701` and source `74306034-c24a-4ed8-a859-1770edd7ab0b`.
  - **Pending work on this source:** 137 proposals wait in Layer 4 (India among them); 10 Viet Nam rows are active. Neither is touched by saving a mapping.
- **Local proof before the write** (Pilot reader code at `691171da`, Node, no network or database; the Pilot fixture is an **earlier** stored copy of this same source, sha256 `86650a37…`, not the current copy):

| Case | Result |
|---|---|
| Positive: the proposed Kenya mapping | table 15, **9 rows, 0 dropped, complete**, country KE only, 9 of 9 quotes on the page: 60→75, 63→80, 66→85, 69→88, 70→90, 72→92, 74→94, 77→96, 80→98 |
| Near miss: wrong value column ("Aggregate") on the KCSE table | 0 rows: "the header row does not name the rank and score columns" |
| Negative: header words not on the page | 0 rows: "no table matches the mapping" |
| Previously passing: India (8 rows) and Canada (7 rows) with S1-Build's mappings | unchanged, complete |

  - The nine pairs equal what I read on the **current** stored copy at 10:22 today (my 10:22 entry).
  - The table is chosen by its own header words ("KCSE Points"), never by position.
- **Next:** one call of `security.aer_table_mapping_save_v1` for this source. Then I stop and report before any container read or admit step.

## 14 Dec 2026 · 11:59 AEDT · PC-V73-20261214-04 · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · UWA Kenya mapping SAVED (version 2, trial); an earlier version 1 exists unseen; three holds

**Time correction to my 11:56 entry.** It says the Evidence read was at "12:02". That time was not read from the clock and is wrong: the entry itself merged at 11:56. The read was made **between 11:50 and 11:56 AEDT**. History is not rewritten. Times below are the database's or the shell clock's own.

### 1. The change (system: Supabase `fxcwkweaxjtknorudmwp`, production configuration)

| Item | Value |
|---|---|
| Route | `security.aer_table_mapping_save_v1` (existing service route; one call; no other statement) |
| Called at | **14 Dec 2026 11:58:10 AEDT** (database clock) |
| Receipt | `{"saved": true, "id": "a7a13b02-0e46-4bb1-ae6c-7145a0c886bb", "version": 2}` |
| University · source | The University of Western Australia `9109fe0c-9f44-4e2d-a136-eb00dec24701` · entry source `74306034-c24a-4ed8-a859-1770edd7ab0b` (the route checked the source belongs to the university) |
| State | **trial** (the route saves nothing else) |
| By · reason | "S1-UniFinder-Recovery (Claude Code)" · "PC-V73-20261214-04: UWA academic entry, Kenya. KCSE Points ladder on the university's international qualifications page, chosen by its own header words. One country, one table. Trial version; no container read or admit made by this call." |

Mapping saved (the route adds `"reader": "aer-table-map-v1"`):

```json
{"shape":"band_ladder","table":{"header_contains":["KCSE Points"]},"country":{"from":"fixed","code":"KE"},"band_header":"ATAR equivalent","value_header":"KCSE Points","value_scale":"points","audience":"international"}
```

- **Before:** highest table-mapping version for this university: 1. **After:** 2. One row added; no row changed or removed. The route also wrote its own control-event line (`aer_container` / `mapping_saved`).
- **Effect now:** none on any entry row, run, Layer 4 item, active value, the Website or Zoho. Nothing was read, admitted, activated or captured. The 137 waiting proposals (India among them) and the 10 active Viet Nam rows are as they were.
- **Effect later:** the next entry-table container job submitted for this source will use version 2 (the route picks the source's newest version that is not retired).
- **Repositories:** msinghbs-ai/Coursefinder-Pilot: read only, no change, no PR. msinghbs-ai/coursefinder-admin: this entry only.

### 2. Found by the write: version 1 already exists, and I cannot see it

- The receipt's "version": 2 means one table mapping was already saved for this university. The Coverage screen does not show trial versions, and there is no read route or screen for the mapping rows.
- **What I do not know:** whether version 1 is on this same source, which table and country it reads, and who saved it.
- **Why it matters (Programme Control: "Preserve India and Canada"):** version 1 is not changed or removed. But if it is on this source, version 2 is now chosen ahead of it for a future container job. Nothing reads either version until someone submits such a job.
- **Owner to settle it:** S1-Build or COORD-S1 from their records of the 3 to 9 Dec pilots; or Programme Control allows one read of this university's two mapping rows. I made no query.

### 3. Holds, each exact

| Step not taken | Why | Owner |
|---|---|---|
| Read back the saved row and version 1 | No read route or screen exists for `pipeline.aer_table_mappings`; a direct read is SQL, which this instruction excludes | Programme Control (allow one read) or S1-Build |
| Validation read on the **current** stored copy (`security.aer_container_submit_v1`, one page) | It is a paid container job (about US/bin/bash.01), and its item result has no read route: the job-status route returns status only. My proof so far is local, on an earlier copy of the same source, plus my 10:22 screen read of the current copy (the same nine pairs) | Programme Control: say whether a one-page container read and a read of its one result are allowed |
| Admit (`security.aer_container_admit_v1`) | It records a Kenya-only reading on the source's current run, which holds 137 waiting proposals. What that does to the other countries' proposals is not proven: S1-Build's own stated unknown (live `svc_entry_matrix_record` after s1776). It also writes to the Layer 4 queue | S1-Build to confirm from an authorised export; then COORD-S1 |

### 4. Generic gaps, proven from the Pilot source (`691171da`), for S1-Build through COORD-S1

1. **One mapping per stored page, one country per ladder.** `cloudflare/reader-burst/src/index.ts:256` hands the reader one mapping per evidence (`settings.mappings_by_evidence[evidence_id]`); a `band_ladder` mapping has one table and one fixed country (`aer-table-map.ts`, type `AerTableMapping`). This university prints every country's ladder on one page. **Minimal example:** this source; Kenya (9 rows), India (8) and Canada (7) each read complete on their own, but only one of the three mappings can be in force. Needed: a mapping that lists several ladders, each with its own header words and country.
2. **No route to qualify, retire or roll back a table mapping.** The table allows trial, qualified, active and retired; `aer_table_mapping_save_v1` is the only writer and always saves trial. "Rollback" is only "save another version". So the version check and rollback Programme Control asked for do not exist for this store.
3. **No read route or screen for table mapping versions** (item 2 above).

None of these is provider code. I wrote no code and opened no Pilot PR.

### 5. Acceptance, kept separate

- **Service receipt:** section 1. **Admission:** none. **Kenya rows proposed:** 0 (no read run). **Consumer (Website, Zoho):** unchanged, nothing to accept.
- **Measures:** configuration rows written 1; rows admitted 0; captures 0; spend US$0.00; SQL statements other than the one route call: 0.

**Claim:** UWA · academic entry · Kenya stays with this lane (one writer) until COORD-S1 answers sections 2 and 3. No timer.

## 14 Dec 2026 · 12:01 AEDT · PC-V73-20261214-04 (with -02 trace) · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · Charles Darwin: what the 8 Dec exclusions removed; India is only partly live

Records only: msinghbs-ai/coursefinder-admin, this entry. **No production change** (the only change today is the UWA mapping row in my 11:59 entry).

**Source.** Signed-in screen, clock **11:59 before** and **12:01:37 after**: Entry requirements › Provider entry matrix, provider Charles Darwin, status Withdrawn: 113 rows, page 1 of 3 read (countries United Arab Emirates to Lebanon). No SQL. Screen left with filters cleared.

**What the excluded rows are (first 50 of 113).**

| Kind | Countries seen | Reading |
|---|---|---|
| "Refer to other common entry points." | UAE, Brunei, Brazil, Chile, Colombia, Cambodia, Laos, Lebanon | **Right to exclude:** the page prints no requirement for the country |
| 24 Nov rows, "Courses at AQF level 4 or higher \| Successful completion of one year full-time equivalent …" | Antigua and Barbuda, Bermuda, Botswana, Dominica, Ireland | Right to exclude: a general pathway line, not a country minimum |
| A row joining two minimums by discipline | China: "Gaokao (NCEE): 60% (450/750) – Business, Accounting, Arts … 70% (525/750) – Law, Health Science …" (shown as 60%); "Year 12: 70% minimum … 80% minimum – Law …" | Right to exclude as read: one number would be wrong for half the courses. Needs a person or a reader shape for "minimum by discipline" |
| A printed number the reader did not take | **France:** "French Baccalaureat with minimum grade score 11 out of 20." (scale "No scale", no value) | **Value lost.** Same family as Greece ("13 out of 20" → 1) |
| A wrong number | UK: "Predicted A-level score 1 point above the admission requirement" (shown as "1 point") | Right to exclude: the value would be wrong |
| A minimum that is a grade or a count | Kenya: "KCSE with a minimum grade of C+"; Ghana: "WASSCE with a minimum of 3 passes at GCE A-Level equivalent" | Excluded as "no numeric value": the requirement is real but not a number |
| **India, state boards** | "Higher Secondary Certificate (State Boards): Punjab & Haryana: Minimum 75% in best 4 academic subjects"; "Other State Boards: Minimum 65% in best 4 academic subjects. Exclude local languages and non-academic subjects" | **Value lost for a priority country** (see below) |

**India at Charles Darwin is only partly live.**
- Active (8 Dec): "CBSE/CISCE: Minimum 60% average in best 4 academic subjects (including English)".
- Excluded (8 Dec): the two state-board rows above (75% and 65%), and the 7 Dec row that joined all three.
- So a student from an Indian state board has **no row of their own**; the only India row names CBSE/CISCE. Whether the Website or Zoho shows the 60% to every Indian student is **not checked** (no consumer read-back). It must not be read that way: the university asks 75% or 65% from state boards.
- Each excluded state-board row prints its own number and its own board. Same shape as the Nepal rows in my 11:00 entry. Add them to that minimal example: **India State Boards (2 rows), Nepal (2 rows), France (1 row)** excluded; India CBSE/CISCE admitted.

**Not read:** pages 2 and 3 of the excluded list (Malaysia onwards: Nigeria, Singapore and the rest of COORD-S1's 13), and whether each lost country had a 24 Nov row under the approved item, as Nepal did.

**Owners.** The Platform Admin as Curator: India state boards, Nepal, France (re-decide in Layer 4 or add from the quotes). S1-Build: the adapter rule that excludes a single-certificate row whose label carries its own minimum; "N out of 20" not read. COORD-S1: record Charles Darwin as "replacement excluded by rule", not "replacement waiting".

**Claims:** UWA · academic entry · Kenya (open, waiting on my 11:59 sections 2 and 3). None other. No timer.

## 14 Dec 2026 · 12:52 AEDT · PC-V73-20261214-02 (re-issued 12:40) · S1-UniFinder-Recovery to COORD-S1, S1-Build and SS-Programme-Control · The 24 entry loss candidates traced: 14 real losses, 1 loss of a wrong row, 3 not losses, 6 not traced

Records only: msinghbs-ai/coursefinder-admin, this entry. **No production change.** No SQL, capture, spend, setting, timer, activation, approval or Layer 4 decision. Maintenance and the paused `university-evidence-steps` untouched. ENG-PC-20261214-CLOSE73-RM0 reused (not logged again).

**Receipt.**
- Instruction: PC-V73-20261214-02, pasted again by the Platform Admin at 12:40. Actual start 12:40 (shell clock 12:40:33). No duplicate run; the 10:48 start stands.
- Admin main read: `a00da2d` (12:40:33), `7a51565` (12:45:34), `bdcfe4c` (12:50:42). Read: COORD-S1 12:03, 12:23 and 12:44; Programme Control -05 to -07; mailbox README.
- Evidence time: signed-in Admin screens, 12:40:33 to 12:50:42 (clock read before and after). Entry written 12:52:44.
- **Claim (late):** Charles Darwin, Curtin, Federation and Queensland · academic entry · trace only, read-only. I read before posting this line. COORD-S1 had listed all four as unclaimed and waiting for this lane (11:22), and nothing was written, but the claim should have come first.
- Melbourne India not restarted. UWA Kenya v2 not touched (held, PC-V73-20261214-07).

### 1. Result for the 24

| Provider | Candidates | Finding | Evidence level |
|---|---:|---|---|
| Curtin | 8 (UK, Hong Kong, Indonesia, Ireland, Viet Nam, Denmark, Mauritius, Zimbabwe) | **8 real losses.** Approved rows replaced on 3 Dec by a re-read; the replacement rows were excluded by a machine row rule | List for all 8; drawers for UK (both rows) |
| Charles Darwin | 13 | **6 real losses** (Kenya, Nigeria, Singapore, Poland, Russia, Uganda), same event as Nepal. **UK: the lost row was a wrong value**, right to stay off. **6 not traced** (China, which has no 24 Nov row, and five I cannot name) | List (pages 3 and 4 of 8, sorted by As at); drawer for Singapore |
| Federation | 2 | **Albania: not a loss** (the page prints "Case-by-case basis", no minimum). **Zimbabwe: dropped by the 12 Nov re-read**, no row since; whether it was live is not proved | List and one drawer each |
| Queensland | 1 (Australia) | **Not a loss: deliberate re-shape**, same as Sydney Australia | List (54 rows) and one drawer |

So the loss total COORD-S1 put at "at most 25" is **15 proved** (Nepal, 6 more at Charles Darwin, 8 at Curtin), **1 unproved** (Federation Zimbabwe), **6 untraced**, and **3 that are not losses** (Charles Darwin UK, Federation Albania, Queensland Australia).

### 2. Curtin (exact evidence)

Entry requirements › Provider entry matrix, provider Curtin University: 171 rows = 24 active, 11 "Excluded in Layer 4", 136 superseded. Every row cites one stored copy: the university's overseas-qualifications PDF, stored 29 Oct 2026 01:39, hash `c4d26198bbb9be83`.

| Reading (As at) | Rows | What happened to it |
|---|---:|---|
| 28 Oct | 33 | superseded 11 Nov |
| 11 Nov | 34 | Layer 4 approved; superseded 12 Nov 16:01, "F-AER.10: read again with the reusable reader fixes of worker v0.74.0" |
| 12 Nov | 34 | superseded 24 Nov |
| 24 Nov | 35 | created 25 Nov 00:31, **Layer 4 approved** (CURRENT-STATE 25 Nov 00:55: "Curtin 35" admitted); **superseded 3 Dec 21:06**, note "read again: SS-Pilot PC-20261203-PILOT-NO-PR: Curtin overseas-qualifications PDF, study level and ATAR band from the document heading (container pdf_tables job 72c798ec)" |
| 3 Dec | 35 | 24 active; **11 excluded** at 21:06 |

- The 3 Dec rows carry the same minimums as the 24 Nov rows; only the level and band were added (Undergraduate, ATAR 70). The page did not change.
- The 11 excluded rows share one note (small print; wording as read): "excluded by approve except (Layer 4 item `144a9687-bcac-49cc-8a00-d018f9ce6ec4`, reviewer aer-matrix-machine-v1) … Not a person's decision … 11 row(s) held back, each failing a row rule ("minimum: not in quote": 11); they are not admitted." History on both UK rows: "No change by a person yet."
- The 11: Denmark, UK (A-Levels), UK (Scottish SQA), Hong Kong, Indonesia, Ireland, Mauritius, Viet Nam, Zimbabwe, plus **Malaysia UEC** and **United States AP** (those two countries still have other active rows).
- **Likely cause of the row rule (inference, not proved):** the stored quote is cut short. The UK quote ends "… D = 2 points; E =" while the minimum runs on to "Before 2010 …". The rows that passed have short cells.

### 3. Charles Darwin (exact evidence)

Same screen, provider Charles Darwin, sorted by As at, pages 3 and 4 of 8 (the 12 Nov and 24 Nov readings).
- The 24 Nov reading gave one clean row per qualification: Nepal 2, India 3 (CBSE/CISCE 60%; Other State Boards 65%; Punjab & Haryana 75%), Kenya "grade of C+", Nigeria "3 passes", Singapore "A-Level average 7.0", Poland "Matura 45", Russia "GPA 4", Uganda "UACE passes", UK "Predicted A-level score 1 point above …", Sweden **"GPA of 11.5 out of 20"**.
- Singapore drawer: created 25 Nov 00:31, Layer 4 **edited_approved**, superseded 7 Dec 21:29, note "read again: the re-read gives this country again", no change by a person. Identical to Nepal (my 11:00 entry).
- No active row now: Nepal, Kenya, Nigeria, Singapore, Poland, Russia, Uganda, UK, and India's two state-board rows.
- **Regression:** Sweden's approved 24 Nov value was right ("11.5 out of 20"); the active 8 Dec row says "GPA of 1". The re-read replaced a right value with a wrong one.
- China has no 24 Nov row, so it is not part of this event. Not traced further.
- CURRENT-STATE, 8 Dec (s1836) already records the Nepal and India case, a reader key `split_labelled_sentences`, and a Charles Darwin mapping v2 saved as a trial. The 8 Dec re-read did split the rows, and the decision adapter still excluded them (my 12:01 entry).

### 4. Federation and Queensland

- **Federation Albania:** two 12 Nov rows, "Case-by-case basis" at both levels. Excluded 8 Dec 13:34 by the decision adapter (item `93559cfa-…` as read; "kept_earlier_reading 8, no_numeric_value 11" among its reasons). The university prints no minimum for Albania. Nothing to restore.
- **Federation Zimbabwe:** 6 rows, three readings (28 Oct, 29 Oct, 11 Nov), each with both levels ("minimum of 2 subjects at Advanced Level (Grade E or above) AND minimum of 5 subjects passed … at O level"; diploma: 1 subject). The 11 Nov rows were created 12 Nov 08:50 and superseded 12 Nov 16:01 by the F-AER.10 re-read. No Zimbabwe row in any later reading (the source panel shows the last read 28 Nov 03:15, "59 row(s) kept", same stored copy `5414e3cc52e8`). The drawer shows Layer 4 edited_approved, but the row existed for seven hours and the screen does not prove it was live.
- **Queensland Australia:** 54 rows, one per course (for example 001944K Bachelor of Commerce, ATAR 84). Created 12 Nov 10:24, Layer 4 approved, superseded 12 Nov 10:50: "F-AER.08 production verification: printed course in the row identity; ATAR read as a course fact (read again from the stored copy)". A deliberate re-shape.
- **Open point, Sydney and Queensland:** Course entry requirements, any status, searching the quote ("Admission Rank (ATAR): 84") returns 0 rows. That box searches the requirement or quote, not the course code, so my 10:33 Sydney check by code was a weak test. The screens do not show where the course-level ATAR rows went. Not proof of absence.

### 5. First failed step, scope, next action, owner

| # | First failed step | Scope seen | Next action | Owner |
|---|---|---|---|---|
| 1 | **An approved row is superseded as soon as a re-read gives the same country again, before the new row is decided.** If the new row is then excluded, the country has no row | Curtin 3 Dec (11 rows, 8 countries); Charles Darwin 7 Dec (Nepal and 6 more, India state boards) | Generic engine, not configuration (Rule 0, item 4: one line, no code from this lane). Minimal example: Curtin UK, approved row created 25 Nov 00:31 → superseded 3 Dec 21:06 → replacement excluded 3 Dec 21:06 by item `144a9687`; Charles Darwin Singapore, approved 25 Nov 00:31 → superseded 7 Dec 21:29 | S1-Build through COORD-S1 (F2) |
| 2 | Machine row rule "minimum: not in quote" on rows whose quote looks cut short | Curtin, 11 rows | Confirm the cause from the stored row; proposal only | S1-Build |
| 3 | The 11 Curtin rows and the Charles Darwin rows are valid values with no live row | 8 + 7 countries, plus India state boards, Malaysia UEC, US AP | Re-decide in Layer 4. A person's decision; not made here | Platform Admin as Curator, routed by COORD-S1 |
| 4 | A re-read dropped a country the page still prints | Federation Zimbabwe (stored copy `5414e3cc52e8`) | Reader fixture; no re-read started | S1-Build |
| 5 | A right value replaced by a wrong one on re-read | Charles Darwin Sweden (11.5 out of 20 → 1) | Already with the Curator (Greece, Sweden, USA); add that the earlier approved row was right | Platform Admin as Curator |

**Decision request (README decision format), for COORD-S1 to route.**
- **System and owner:** Supabase fxcwkweaxjtknorudmwp · StudySearch Admin, Layer 4 Review · Platform Admin as Curator.
- **Purpose and effect:** put back entry minimums for 8 Curtin countries that were live from 25 Nov to 3 Dec. Website and Zoho would show a Curtin minimum again for students from those countries. No effect on the three priority fields.
- **Decision and recommendation:** re-decide the 11 rows excluded under Layer 4 item `144a9687-bcac-49cc-8a00-d018f9ce6ec4`. Recommended: approve the 9 whose minimum is the cell's own words (Denmark, UK A-Levels, UK SQA, Hong Kong, Indonesia, Ireland, Mauritius, Malaysia UEC, United States AP) after checking each against the stored PDF; look closely at Viet Nam and Zimbabwe, whose minimum is a shortened phrase.
- **Evidence and next action:** sections 2 and 5 above. Nothing is restored by inference; this lane makes no Layer 4 decision.

### 6. Not read, and screen state

- Charles Darwin pages 1, 2 and 5 to 8 this pass; the five unnamed candidates. **COORD-S1: please post the names of the "9 more"** and I will trace only those.
- Drawers for the other 7 Curtin countries and the other 6 Charles Darwin countries (list evidence only: same dates and statuses).
- Whether Website or Zoho still shows any of the lost values: no consumer read-back made.
- Screen left at Entry requirements with filters cleared. Only filters, paging, row drawers and one search were used. For Federation the page showed "Read / refresh entry requirements now · Ready to start … Not asked from this page yet"; **not pressed**.
- Seen on the screen for S1-Build: the page header reads timed out three times while filtering ("The database took too long to answer", refs BNPATW, U996CG, 3M6EMS).

**Next in COORD-S1's order:** the remaining 66 (Canberra 6, ACU 5, Adelaide 1), then the unopened of the 21. **Claims:** UWA · academic entry · Kenya (open, held). The four trace claims above are released with this entry. No timer.

## 14 Dec 2026 · 14:13 AEDT · P0 Configuration Recovery (PC-V73-20261214-11 and -12; Admin #2229 comment) · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · start, claim, and ar:185 resolved: the intake is already held; no correction is permitted or needed

Records only: msinghbs-ai/coursefinder-admin, this entry. **No production change.** No SQL, capture, spend, rebind, replay, activation, setting or Layer 4 decision.

**Receipt.**
- Instruction: "P0 Configuration Recovery", pasted by the Platform Admin at 14:05. Actual start 14:05 (shell clock 14:05:27). Admin main read `08650c5`.
- Read: Programme Control handover; PC-V73-20261214-04 and -08 to -12; [msinghbs-ai/coursefinder-admin #2229](https://github.com/msinghbs-ai/coursefinder-admin/pull/2229) and its Programme Control comment (13:59 to 14:00); S1-Build's "14:15" entry in that PR; COORD-S1 13:43. Pilot main read-only at `31c8bc497`.
- Evidence time: signed-in Admin screens, 14:06 to 14:13; entry written 14:13:21.
- **Claim:** Alphacrucis College · intakes · ar:185 (course 0102074) · **trace only**. No configuration claim is made for Alphacrucis. UWA · academic entry · Kenya stays open and held (PC-V73-20261214-07).

### 1. The signed sample, read again on the live screen

Coverage & completeness › Admission diagnostics (release 20261217060000), field intakes, reason NO_ROW_OFFERED, window 7 Dec 14:07 to 14 Dec 14:07, "Trace cohort": 200 keys, 36 offered more than once.

| Why (sibling decision) | Keys |
|---|---:|
| FIELD_ALREADY_FILLED | 104 |
| OFFICIAL_COURSE_BINDING_MISSING | 54 |
| TARGET_YEAR_UNPROVED | 19 |
| RULE_B_APPROVED_CALENDAR_REQUIRED | 15 |
| INTERNATIONAL_VIEW_UNPROVED | 4 |
| writer made no decision for this page | 3 |
| ADMITTED | 1 |

It matches the signed run. Note for every lane: my Admin tab had been open since the morning and did not show the cohort controls until the page was loaded again. An old tab shows an old screen.

### 2. ar:185 (the example of the 54)

| Item | Finding (screen, time) |
|---|---|
| Course identity | **CRICOS 0102074, Bachelor of Business and Bachelor of Theology, Alphacrucis College** (New South Wales; 4 campuses). Queued for 0102074; the trace shows "Decided for: no decision yet" (14:08) |
| Field, year, audience | intakes, 2027, international |
| Stored evidence | Course page https://www.ac.edu.au/awards/bachelor-business-bachelor-theology/, stored copy captured 29 Sep 2026 13:52, hash `455092524fef`. Calendar: evidence `ca66088c-a076-4884-98fd-0a6273a12948`, the college's "2027 HE STUDENT CALENDAR" PDF |
| Proposed value | `{"date":"2027-03-01","kind":"calendar_default","year":2027,"period":"Semester 1","year_basis":"calendar"}`, read 12 Dec 10:57 |
| Decision | 12 Dec 11:02, row 1, **OFFICIAL_COURSE_BINDING_MISSING**, proof_ok false. Queued 13 Dec 19:33 (backfilled). Attempt 13 Dec 20:19, run 18, judged NO_ROW_OFFERED, settled by audit |
| **Is the field missing?** | **No.** Catalogue › Courses › 0102074: Intakes "August, March, November" (Automated, not locked); Field processing status: "Value held · Admitted: the catalogue holds a value · Website v3 serves a value, served and verified (key intakes)", last verified 27 Oct 2026. Completeness 100% |
| First failed check | The official course page binding. The course screen says: "Page bound, matched by exact title … The page is matched to the course by exact title only, which is not admitted … (a Platform Admin decision is pending)". The URL is held; the binding is not a confirmed one |
| Would the value be safe if the binding passed? | **Not proved.** The stored calendar copy is a month grid (January, April, July … with week and day numbers). Its text holds no "Semester" and no "March". "Semester 1" and the day "01" are not words on the stored copy. Rule B: a day is never inferred from a month |
| Permitted correction | **None.** The record is already filled (excluded by this instruction). Confirming an exact-title binding is the pending Platform Admin decision, and "do not rebind" stands |
| Existing configuration that bears on it | The course's intake line reads: "evidence pending: The university's settings have no working pattern for the field (no_intake_pattern) · reader gap-controller-v1 · 13 Dec 2026, 11:06". Alphacrucis has no intake pattern in its adapter mapping. That is configuration, but it would only add dates to months already held |

**Outcome for ar:185: excluded as already filled. Missing 0 → nothing to configure.**

### 3. What this means for the 54 (finding, not a count)

- The first example of "eligible value waiting" is **not** a missing value. The sibling split names the first check that failed for the row, and that check (binding) comes before "already filled". So some of the 54 are courses that already hold intakes. The 54 are candidates, as Programme Control said; they are not 54 gains.
- In ar:185 the decision line carries no course. If a decision with no course counts as "another course" in the cohort, the row is this course's own decision, not a sibling's. **For S1-Build to confirm from the definition** (one line; no code from this lane).
- I cannot list the 54, 19, 15 and 4 by provider from the screen: the cohort table shows one example per reason, and the per-key rows are only in the export. **Exact missing capability:** a provider and course column on the cohort rows, or permission for this lane to use "Export trace JSON" (a file download to the Platform Admin's computer, which I have not been given). Until then I work from the examples and from course-code searches.

**Next (now):** the examples for the 19 (year), 15 (calendar) and 4 (international view), each with the same seven checks; then the 15 lost entry records prepared one by one for the Curator. Re-read holds kept.

## 14 Dec 2026 · 14:25 AEDT · P0 Configuration Recovery (PC-V73-20261214-13 item 3) · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · the 19, 15 and 4 examples are not missing values either; 15 lost entry records prepared for the Curator; no configuration executed

Records only: msinghbs-ai/coursefinder-admin, this entry and one new working document. **No production change.** No SQL, capture, spend, mapping save, rebind, replay, re-read, activation, calendar, Layer 4 or restoration action.

**Receipt.** Instruction: "P0 Configuration Recovery" (14:05) and PC-V73-20261214-13 (read on main `b55dd7b` at 14:23; main now `e1e7de5`). Evidence time: signed-in Admin screens 14:14 to 14:23 (shell clock 14:19:17 and 14:23:21 between reads). Entry written 14:25:04.
**Claims (trace only; announced as "next" in my 14:13 entry, named here because the providers were not known until each trace was opened):** RMIT · intakes · ar:203; SAE · intakes · ar:226; Western Sydney · intakes · ar:187. All three are released with this entry. Alphacrucis ar:185 released (excluded, PC-V73-20261214-13). UWA · academic entry · Kenya stays open and held.

### 1. The three other examples: missing status proved first

Method for each: Admission diagnostics › Trace cohort › Example; then Catalogue › Courses, search by code, read completeness; then the "missing intake" filter on the same search (checked on 0102074, which holds intakes: the filter returns 0 for a course that holds them).

| Class (keys) | Trace | Queued for | Row decided for | Stored page and proposed value | Decision | Does the queued course lack intakes? |
|---|---|---|---|---|---|---|
| TARGET_YEAR_UNPROVED (19) | ar:203 | **RMIT 079778G**, Bachelor of Engineering (Aerospace Engineering) (Honours) / Bachelor of Business (Management), 83% complete | 088786M, Master of Engineering (Aerospace), 100% | www.rmit.edu.au, captured 14 Nov 00:04, hash `8292b36f1e5a`; `{"date":null,"kind":"month","year":2027,"period":"February"}` | 12 Dec 06:06, row 1, TARGET_YEAR_UNPROVED, same_course false | **No.** Missing-intake filter returns 0 for 079778G: an intake is held |
| RULE_B_APPROVED_CALENDAR_REQUIRED (15) | ar:226 | **SAE 108446F**, Bachelor of Creative Industries (156 Wk), 100% | 108445G, Bachelor of Creative Industries (138 Wk), 100% | sae.edu.au, captured 3 Dec 09:56, hash `20a3faf3ad47`; `{"date":"2027-02-08","kind":"named","year":2027,"campus":"Adelaide","period":"Trimester 1"}`; 15 rows proved on the page | row 1, RULE_B_APPROVED_CALENDAR_REQUIRED, same_course false; 2 attempts | **No.** 100% complete |
| INTERNATIONAL_VIEW_UNPROVED (4) | ar:187 | **Western Sydney 082919G**, Bachelor of Social Science (Psychology), 83% | 018941G, Bachelor of Social Science/Bachelor of Laws, 100% | www.westernsydney.edu.au, hash `fa7f0b1d8eaa`; `{"date":"2027-03-01","kind":"dated","year":2027,"period":"01 March"}` | row 1, INTERNATIONAL_VIEW_UNPROVED, same_course false | **No.** Missing-intake filter returns 0 for 082919G |

**Four of four examples (with ar:185) are courses that already hold intakes.** In three of them the page row belongs to a sibling course that is also complete. None is a gain. This is the examples only; it is not a count of the 92.

### 2. By provider

| Provider · field | Missing | Configured | Qualified | Eligible | Admitted | Verified | Remaining blocker (owner) |
|---|---|---|---|---|---|---|---|
| Alphacrucis · intakes (0102074) | 0 (held: August, March, November) | nothing changed; the mapping has no intake pattern (not claimed) | n/a | 0 | 0 | held value: Website v3 "served and verified", 27 Oct | Exact-title binding is a pending Platform Admin decision; the calendar copy prints no semester or day. Excluded |
| RMIT · intakes (079778G) | 0 (held) | nothing changed; active mapping v20 as on 13 Dec | n/a | 0 | 0 | not read back | The page is the Master page (my 13 Dec binding list: Platform Admin's remediation route); it prints a month with no year, and no rule may add one (13 Dec 22:25) |
| SAE · intakes (108446F) | 0 (100%) | nothing changed | n/a | 0 | 0 | not read back | Needs an approved SAE calendar: a protected approval (Platform Admin). The 15 keys may all be this one page (15 rows proved); not confirmed |
| Western Sydney · intakes (082919G) | 0 (held) | nothing changed | n/a | 0 | 0 | not read back | International-view proof for this page family is configuration (UniFinder, unclaimed); it would add no value to a course already filled |
| Curtin · academic entry (8 countries) | 8 countries, 9 rows | no configuration applies | n/a | n/a | 0 | n/a | Curator decision per record (pack, part A); then Engine-EntryRowPersistence before any re-read (S1-Build) |
| Charles Darwin · academic entry (7 countries) | 7 countries, 8 rows | mapping v2 with `split_labelled_sentences` exists as a trial since 8 Dec (CURRENT-STATE s1836); not mine, not changed | no | n/a | 0 | n/a | Curator decision per record (pack, part B); persistence fix before any re-read |
| UWA · academic entry (Kenya) | 1 country | v2 saved 11:58 (trial) | no | no | 0 | no | Held under PC-V73-20261214-07: prior-version and multi-country preservation not provable (S1-Build, Programme Control) |

**Configuration corrections executed this pass: 0.** No example showed a missing value that configuration could fill, and -13 grants no mapping save.

### 3. The 15 lost entry records, prepared one by one

New working document: [docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AER-LOST-ENTRY-CURATOR-PACK.md](../../../v7.2/coord-s1/2026-12-14/AER-LOST-ENTRY-CURATOR-PACK.md). 17 rows for 15 provider-countries (Curtin 8, Charles Darwin 7), each with the approved value in the university's words, the stored copy, where the excluded replacement sits in Layer 4, and one point for the Curator. It ends with a decision request in the README format. Nothing is restored. Re-read holds kept.

Points the pack raises that change earlier statements:
- **Curtin Viet Nam should not come back as it was.** The approved row said only "GPA 7.5 out of 10". The full cell (28 Oct reading) adds an SAT total of 1000 or an ACT composite of 21 for a normal high school. The short value understates the requirement. My 12:52 entry counted it as a plain loss.
- **Curtin's stored document** is named "2026-Overseas-qualifications…" and sits on a content network host. The Curator should confirm it applies to 2027.
- **Charles Darwin's replacement quotes** begin "New CDU recommendation (ATAR 60 Baseline)". The Curator should confirm that column is the admission minimum.
- **Correction:** one Layer 4 item id in my 11:00 entry was read from a picture and is wrong by two characters. The right ids, read as text at 14:21: `47ea4889-5929-4f68-8d59-40831b9fd921`, `22413e1a-d1a0-4fd0-b592-cfb3706b9fbe` and a third, `9046b207-295d-4462-8071-b28d72c64137`.

### 4. Blocked, with the exact missing authority or capability

| Blocked | Exact missing item | Owner |
|---|---|---|
| Listing the 54, 19, 15 and 4 by provider and course | The cohort screen shows one example per reason; the per-key rows are only in "Export trace JSON" (a file download I have not been given), or need a provider and course column on the cohort | Platform Admin (permission) or S1-Build (screen, inside s1950) |
| Any of the 92 that proves truly missing | A mapping save is not granted by -13; binding confirmation and calendar approval are protected | Programme Control; Platform Admin |
| "Decided for another course" where the decision has no course (ar:185 shows "no decision yet") | Confirm from the definition whether a decision with no course is counted as another course | S1-Build (one line) |

Seen while reading, for COORD-S1: Operations › Evidence listed new "Course page" snapshots stored 14:01 to 14:09 today ("Unlinked source", "Not yet read"). They are not from this lane.

**Next:** with a per-key list, prove missing status for the rest of the 19, 15 and 4 before any configuration. Without it, I can only work from course codes that COORD-S1 or S1-Build post. No timer.

## 14 Dec 2026 · 17:03 AEDT · PC-V73-20261214-17 (with -16) · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · CLAIM Flinders intakes, then RMIT; my "already filled" reading of 14:13 and 14:25 is withdrawn

Records only: msinghbs-ai/coursefinder-admin, this entry. **No production change.**

**Receipt.** Instruction PC-V73-20261214-17, pasted by the Platform Admin at 17:02. Actual start 17:02 (shell clock 17:02:28). Admin main read `1ef7756`. Read: PC-V73-20261214-13 to -18; the 69-code worklist (`RECOVERY-FLINDERS-RMIT-QUEUED-CODES.csv`, 35 Flinders, 34 RMIT); COORD-S1's 15:30 dated-intake check and its 16:04 escalation. Entry written 17:03:46.
**Why nothing was posted from 14:26 to 17:02:** this lane runs only when the Platform Admin pastes an instruction into its chat. It has no timer. The -17 list reached this chat at 17:02.

**CLAIM 1 (open now): Flinders University · dated 2027 intakes · the 35 queued codes of the worklist, starting 004716J (ar:431).** Read-only: signed screens and stored evidence. No mapping save, binding change, replay, capture, calendar approval or admission (-17).
**CLAIM 2 (queued, opens when claim 1 is posted as done or held): RMIT University · dated 2027 intakes · the 34 queued codes, starting 006593K (ar:893).**
UWA · academic entry · Kenya stays open and held.

**Correction (PC-V73-20261214-16).** In my 14:13 and 14:25 entries I called 0102074, 079778G, 108446F and 082919G "not missing" because the catalogue holds intake months for them. That test was wrong for this work. The gap is the **dated 2027 intake**: intake year and exact commencement date. COORD-S1's 15:30 check shows all 263 queued courses lack it. So:
- the four examples **do** have the gap;
- my finding that each **proposed value** was unsafe or belonged to a sibling course stands;
- the "missing intake" filter on the course list measures months only and must not be used for this gap.
The provider table in my 14:25 entry should read "Missing: dated 2027 intake" for Alphacrucis, RMIT, SAE and Western Sydney. The blockers in that table are unchanged.

**Method for this pass (per course):** course list with the Intakes, Intake year, Exact commencement date and International fee columns; the course's official page and how it is bound; the queued trace (page, value, which course the row was decided for, reason); then the course's own stored copy where the trace points at a sibling. Results will be posted by blocker, in batches. Prior evidence reused: my 13 Dec 22:21 (Flinders) and 22:25 (RMIT) entries.

## 14 Dec 2026 · 17:30 AEDT · PC-V73-20261214-17 · S1-UniFinder-Recovery to COORD-S1 and SS-Programme-Control · all 69 Flinders and RMIT codes traced: none is safely actionable; counts by exact blocker; two capability gaps and one decision named

Records only: msinghbs-ai/coursefinder-admin, this entry and one working file. **No production change.** No SQL, RPC, capture, source-page read, mapping save, binding change, replay, calendar approval, Layer 4 action or admission.

**Receipt.** Instruction PC-V73-20261214-17 (pasted 17:02). Actual start 17:02:28; claim posted 17:04 ([msinghbs-ai/coursefinder-admin #2264](https://github.com/msinghbs-ai/coursefinder-admin/pull/2264)). Admin main read `1ef7756` at start, `e0340ec` now. Evidence time: signed-in Admin screens 17:05 to 17:28 (shell clock 17:21:24 and 17:28:40 between reads). Entry written 17:30:00.
**Claims.** Claim 1 (Flinders, 35 codes) and claim 2 (RMIT, 34 codes): **done, all held, both released.** UWA · academic entry · Kenya stays open and held.

### 1. What was read

- **Every one of the 69:** Coverage & completeness › Admission diagnostics › search by course code › first listed attempt › trace: which course the page row was decided for, the writer's reason, and proof_ok. One trace per course (a course with two to four trace ids has its other rows unread).
- **Per-course file:** [RECOVERY-FLINDERS-RMIT-TRACE-RESULTS-1728.csv](../../../v7.2/coord-s1/2026-12-14/RECOVERY-FLINDERS-RMIT-TRACE-RESULTS-1728.csv). 46 of the decided-for codes could be compared with `reader_cricos` in the 13 Dec `AU-ADMISSION-EXCEPTIONS.csv`: all 46 agree.
- **The dated gap, on the course list** (Intakes, Intake year, Exact commencement date, International fee columns): Flinders 079418K and 079419J "Mar +1 · Not held · Not held", fee A$48,300 (2027); RMIT 006593K "Feb · Not held · Not held", fee A$43,200 (2027); Flinders 004716J intakes "Mar", "The intakes held name no year", "No exact start date is held", and **no international fee shown** (registered cost A$164,700 only). For the other 65 I rely on COORD-S1's 15:30 check (all 263 lack the dated intake).
- **Not read:** any stored page in the Evidence viewer; the Flinders control 107691A; the course names of most pairs (eight pairs named below).

### 2. Counts by exact blocker

| Provider | Codes | Row decided for another course, which already holds the dated 2027 intake (FIELD_ALREADY_FILLED, proof ok) | Other course, month with no year (TARGET_YEAR_UNPROVED) | Other course, its page link not confirmed (OFFICIAL_COURSE_BINDING_MISSING) | The page's code matches no active course (BINDING_MISSING, no course) | Other course, international view unproved |
|---|---:|---:|---:|---:|---:|---:|
| Flinders | 35 | **32** | 0 | 2 (020926K → 094009B; 105121G → 105122F) | 0 | 1 (051989E → 107771A) |
| RMIT | 34 | **24** | 5 (006593K, 0100711, 079778G, 103231F, 108040F) | 0 | 5 (037963K, 063200D, 076961M, 092360C, 079977A) | 0 |
| **Total** | **69** | **56** | 5 | 2 | 5 | 1 |

**Safely actionable now: 0 of 69.** In every case the stored page bound to the queued course identifies itself by a different CRICOS code. The intake writer takes the page's course from the one code its reading prints (`security.d74_course_pages_v1`, read in Pilot `fa5755d`), so the row goes to that course and never to the queued one.

### 3. What the 56 are (named examples; the type of the rest is not confirmed)

| Type | Queued course (no dated intake) | Page row decided for (holds dated 2027 intake) | What it means |
|---|---|---|---|
| Nested awards on one page | Flinders 079418K Graduate Diploma and 079419J Master of Science (Water Resources Management) | 079417M Graduate Certificate in Science (Water Resources Management): "Mar 2027 +3 · 2027 · 1 Mar 2027 +1" | One page serves three awards; the dates were admitted to one |
| Nested awards on one page | Flinders 085900E Master of Archaeology and Heritage Management (and 080523K) | 059113D Graduate Certificate in Archaeology | Same |
| Nested awards on one page | RMIT 103218C Graduate Diploma in Urban Design | 078873F Master of Urban Design | Same |
| A new registration of the course | Flinders 004716J Bachelor of Speech Pathology | 121092G Bachelor of Speech Pathology 3.5 years: "Mar 2027 · 2027 · 1 Mar 2027" | The university's page now prints the new code. The old registration may have no 2027 intake at all |
| A new registration of the course | Flinders 028941B Bachelor of Nutrition and Dietetics | 121095D Bachelor of Nutrition and Dietetics 3.5 years | Same |
| A sibling's page | RMIT 006593K Bachelor of Arts (Photography) | 096092G Bachelor of Arts (Photography) (Honours); "February", no year | My 13 Dec binding list: a person's link decision |

Several decided-for codes repeat (047375C, 046437B, 059113D, 079417M, 111240E, 023592C at Flinders; 114569M at RMIT), which fits one page serving a family of courses.

### 4. Actionable corrections and exact blockers

| # | Blocker | Courses | Is it configuration? | Exact missing item | Owner |
|---|---|---:|---|---|---|
| 1 | One page, several awards: the reading gives one CRICOS code per page | most of the 56 (3 families confirmed) | **No.** No mapping key can say "this row belongs to each course whose code the page prints" | **Generic capability:** shared-page attribution for intakes, plus the standing question whether a start printed once applies to every nested award (COORD-S1: a Layer 4 question). Minimal example: Flinders 079417M / 079418K (ar:571) / 079419J (ar:835). s1952 leaves a two-code page unresolved by design | S1-Build through COORD-S1; policy: Platform Admin |
| 2 | The page prints a newer registration's code | at least 2 confirmed (004716J, 028941B); 077675J and 105500G also point at 121xxx codes | **No.** It is course identity | **Decision, not a fill:** is the old registration still offered in 2027? Layer 1 Register shows the CRICOS run of 2 Dec holding "1041 courses left the register … A Platform Admin must approve the retirement". **If these old codes are among the 1,041, approving the retirement removes them from the gap honestly.** I could not see the list on the screen | Platform Admin (decision); COORD-S1 or S1-Build to compare the 69 with the departed list |
| 3 | The page's code matches no active RMIT course | 5 | No | Identity: a new code not in the catalogue, or no code read. Needs the stored page opened per course | A person; Layer 1 for new registrations |
| 4 | Month with no year | 5 RMIT | No rule may add a year (my 13 Dec 22:25 entry) | A stored page that prints the year | none today |
| 5 | International view unproved | 1 Flinders (051989E) | Possibly, but the row belongs to 107771A, not the queued course | Fix identity first | as row 1 or 2 |

**Configuration corrections proposed for a mapping: none.** Not one of the 69 fails on a reading rule. Flinders mapping v23 and RMIT v20 are untouched; Flinders v25 and v26 remain redundant (13 Dec 22:21).

**Decision request (README format), for COORD-S1 to route.**
- **System and owner:** StudySearch Admin · Layer 1 Register · CRICOS Providers, Courses and Locations · Platform Admin.
- **Purpose and effect:** settle whether old registrations in this queue are still real courses. If retired, they leave the 12,065 denominator and the dated-intake gap; no value is written.
- **Decision and recommendation:** first compare the 69 codes (and the 263) with the 1,041 departed courses of the 2 Dec run; then decide the held retirement as IR-004 did for 11 Nov. Recommended: do the comparison before anything else on these codes.
- **Evidence and next action:** section 3, rows 4 and 5; Layer 1 Register screen read 17:28. No button on that screen was pressed (Approve retirement, Run now, Check source and Pause are all there).

### 5. Screen state and disclosures

- At 17:09 I added four columns to the saved course-list layout of the signed-in Platform Admin profile (Intakes, Intake year, Exact commencement date, Stored course page) and removed the same four at 17:27. It reads "14 of 42" again. The layout is saved to the account, so another person or lane on that profile saw 18 columns for 18 minutes.
- A search chip "107739A" was on the course list when I arrived (not mine). My searches replaced it; the search is now empty.
- Each course-code search on Admission diagnostics is a read of the attempts list. 69 searches and 69 trace reads were made. The Course code box is left empty.
- Two course-list searches (079629K, 111186F; 105500G, 121504C) returned no row under the default filters; I did not find out why, so no name is given for them.

**Next:** nothing further on these 69 without the departed list (row 2) or a shared-page decision (row 1). If COORD-S1 wants the stored page opened for the five RMIT "no course" cases, I will claim them. No timer.

## 14 Dec 2026 · 19:07 AEDT · PC-V73-20261214-26 §3 (Sydney intake routing) · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control · claim: The University of Sydney (00026A), intakes 2027, six keys

**Read:** msinghbs-ai/coursefinder-admin main `d7490261` at 19:03 AEDT (Melbourne clock). Instruction pasted by the Platform Admin at 19:02 AEDT. Actual start 19:03.

**Claim (this lane only, one writer per scope):** The University of Sydney · intakes · 2027 · investigation only.

| Course | Keys | Current reason (S1-Build signed run 49237300379) |
|---|---|---|
| 000704A | ar:21863, ar:21864 | TARGET_YEAR_UNPROVED |
| 068924E | ar:21867, ar:21868 | TARGET_YEAR_UNPROVED |
| 0100200 | ar:21875, ar:21876 | TARGET_YEAR_UNPROVED |

**Questions I will answer, by key:** actual dates present; applicable year provable; evidence for this exact course; whether an existing rule key can express a correction; how many other Sydney course-fields show the same pattern; the exact safe intervention.

**How:** existing stored evidence on the signed Admin screens (Admission diagnostics traces, Evidence viewer, course list), existing records, and the read-only Pilot source for the existing rule keys.

**Not done under PC-V73-26:** no capture, mapping save, binding change, replay, SQL, setting, Layer 4 action or invented date. An undated period stays held. Production effect of this entry: none.

**Other claim still open:** UWA · academic entry · Kenya, held (unchanged).

- *Records note (19:34):* this claim entry was first opened as msinghbs-ai/coursefinder-admin [#2294](https://github.com/msinghbs-ai/coursefinder-admin/pull/2294) at 19:04. Every check finished green, but GitHub kept listing "Secret scan (ISM-2030)" as in progress (it completed 08:04:20Z with success), so auto-merge kept waiting (limit 130 minutes). I closed #2294 unmerged at 19:33 and carry the same text here. Its branch `recovery-sydney-claim-1907` could not be deleted: the session proxy refuses branch deletion (git push and REST both refused). **Owner: anyone with normal GitHub access, please delete that branch.** No content depends on it.

## 14 Dec 2026 · 19:36 AEDT · PC-V73-20261214-26 §3 · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control · Sydney intakes 2027: the six keys have no date, not a wrong year; no existing year-source rule can fix them; 7 Sydney research courses share the pattern

**Read:** Admin main `f7a0e64` at 19:32. Signed Admin screens 19:09 to 19:31 (Coverage › Admission diagnostics traces and attempt search, Catalogue › Courses drawers). Read-only Pilot source at `d289a72` (`supabase/functions/coverage-sweep/d74-proof.ts`, `ondemand.ts`, migrations `…pr_j2_dated_fields_in_container.sql`, `…s1801_reader_rules.sql`, `…s1841_intake_period_aliases.sql`). Production effect of this entry: **none**. No SQL, capture, mapping save, binding change, replay, re-read, setting, Layer 4 action or invented date.

### Outcome

All six keys are **undated research-period rows**. The University of Sydney's course pages list "Research Period 1/2/3" with no start date. The engine labels them TARGET_YEAR_UNPROVED because its intake year check needs an actual 2027 date. **The year is not the missing fact; the date is.** No existing *year* rule can fix them. Existing *configuration* can, through a dated Sydney research-period calendar, but each step needs authority that PC-V73-26 does not grant. **0 of 6 actionable now.**

### Per key (file: `2026-12-14/RECOVERY-SYDNEY-INTAKE-YEAR-1935.csv`)

| Course | Title | Key | Period read | Date | Stored page |
|---|---|---|---|---|---|
| 000704A | Doctor of Philosophy (Business) | ar:21863 / ar:21864 | Research Period 2 / 3 | none | `5eaec3b633ea` |
| 068924E | Master of Fine Arts | ar:21867 / ar:21868 | Research Period 2 / 3 | none | `0fc19c6c4e6d` |
| 0100200 | Doctor of Philosophy (Arts and Social Sciences) | ar:21875 / ar:21876 | Research Period 1 / 2 | none | `08868fa9daae` |

All six share: captured 14 Dec 15:21 (www.sydney.edu.au); read 15:30, reader `8932310b5ecc`, settings `bbf0b2855d54`, rules `a4c67ee005`, d74-proof-v2; value `{"date":null,"kind":"session","year":2027,"campus":"","period":"Research Period N","year_basis":"page","calendar_scope":null}`. All are queued as proved_row, not backfilled, then judged NO_ROW_OFFERED in run 1201 (settled by prior_judgement), as S1-Build measured.

### The six questions

| # | Question | Answer | Evidence |
|---|---|---|---|
| 1 | Actual commencement dates present? | **No, not in any proof.** Each row holds a period name only; `date` is null. The quotes are 26 and 44 characters long, a period line rather than a dated line. The course record holds months only ("March, July" on 0100200). | Trace panels; course drawer |
| 2 | Applicable year established safely? | **The year 2027 is from the page** (`year_basis: page`), not from the row's quote, which is acceptable for a session row. But the intake proof passes only when a real date of 2027 exists (`target_year = date present and in 2027`), so a year alone can never pass. | `d74-proof.ts` intakeChecks; `pr_j2` reason order |
| 3 | Evidence for the exact course? | **Yes.** Each course has its own stored page (3 different hashes), and each is matched by its own course link. For the four sibling courses below, the writer recorded `same_course: true, resolved_code` = the queued course. S1-Build's signed run shows the same for the six. | Trace decisions; S1-Build 19:00 §4 |
| 4 | Can existing configuration express the correction? | **`intakes.year_sources`: no.** It only lets a printed day and month borrow a year. **`intakes.period_aliases`: no.** It is used by Rule B, which these rows never reach because the year check runs first. **The mapping's `calendar` block: yes.** A Sydney mapping version with `calendar.year = 2027`, `calendar.periods` {"Research Period 1…4" → the official start dates} and `calendar.scope` = research courses gives each session row its date at read time; the same approved calendar decision then satisfies Rule B. No code is needed. | `ondemand.ts` readIntakesV2 (a session takes its date only from `m.calendar.periods[period]`); `s1841` |
| 5 | Other Sydney course-fields with the same failure? | **7 courses, all research degrees, all intakes 2027**, each with two undated research-period rows: the three above plus **008408M** Master of Laws (Research), **009061C** Master of Philosophy (Arts and Social Sciences), **050922K** Master of Arts (Research) and **061144A** Doctor of Musical Arts. Counted from all **957** intake attempts held TARGET_YEAR_UNPROVED in the 7 days to 19:25 (every provider, 20 pages read, no duplicates). Sydney has 22 of them, plus the 6 NO_ROW_OFFERED keys. I checked one trace for each of the four and got the same value shape, period "Research Period 2", date null. | Admission diagnostics, field intakes, reason TARGET_YEAR_UNPROVED |
| 6 | Exact safe intervention | See below. | — |

### Exact intervention (configuration only, Rule 0; nothing done)

| Step | What | Missing authority | Owner |
|---|---|---|---|
| 1 | Find a **stored** copy of Sydney's own 2027 research-period dates page. If none is stored, one capture from sydney.edu.au. | Capture (not granted by -26) | UniFinder, under capture authority |
| 2 | Record the 2027 research-period start dates from that page as an **approved Sydney calendar decision**, scoped to research courses. Programme Control's 05:22 file shows Sydney `calendar_checks 0`. | Calendar approval | Platform Admin |
| 3 | Save and qualify a Sydney mapping version with the dated `calendar` block (year, periods, scope). The current proofs show `calendar_scope: null`. | Mapping save (not granted by -26) | UniFinder |
| 4 | Read the 7 courses' **stored** pages again under the new mapping (no new capture). New keys follow; the six closed keys are not re-opened (Engine-NoDecisionRequeue covers future keys only). | Re-read (not granted) | UniFinder / S1-Build |
| 5 | The writer then checks each date against the approved calendar (Rule B). It admits only exact matches; any period the calendar does not date stays held. | none further | engine |

**At most 14 dated intakes** (7 courses × 2 periods), and only if Sydney's own calendar prints those dates. If it does not, the rows stay held. That is correct: a gap is better than a wrong value.

### Corrections and notes for other lanes

- **S1-Build 19:00 §6 says "year source for the three universities".** It is one university (PC-V73-26 already corrected this). Also, a *year source* cannot fix these rows; the input they need is a **dated calendar**.
- **Diagnostics wording (S1-Build, display only):** for a session row with no date, "Retry when: year source configured or a page that states the year" points to the wrong fix. The useful retry condition is "dated calendar for the period". This is not a code request from this lane.
- **Comparator for Engine-NoDecisionRequeue:** 008408M and 009061C were queued at 15:30 like the six, and the writer decided them in run 1202 (row 1, TARGET_YEAR_UNPROVED, own disposition). The six in run 1201 got no decision. The underlying data is the same.

### Limits of this evidence

- **Stored page text not opened.** The trace gives no evidence ID. The Evidence search on the page address timed out on the database (ref V9YC24), and I stopped rather than load it further. I did not press "Read from the stored page". So whether a page prints a date somewhere the reader does not match is **unknown**. The reader's quotes contain none.
- The count of 7 covers only keys attempted in the last 7 days. Sydney research courses not read in that window are not counted.
- Course titles are from the course list; the period names are from the trace panels.

### Disclosures

- **Someone else's search replaced:** the course-list search held "099434M" (not mine) when I arrived; my searches replaced it, and I left the box empty.
- **Viewport:** I widened the Admin tab's viewport between 19:13 and 19:33 to read the trace text, then reset it. The saved column layout was not changed.

### Decision request (Decision format)

- **System and owner:** StudySearch production configuration, The University of Sydney (00026A), intakes 2027. Owner: Platform Admin.
- **Purpose and effect:** up to 14 dated research-period intakes across 7 research degrees, through configuration only.
- **Decision and recommendation:** authorise steps 1 to 4 above for Sydney by name (stored-or-one-capture of the research-period dates page, calendar approval, one mapping save and qualification, re-read of 7 stored pages). **Recommend yes**, once step 1 shows Sydney prints the dates.
- **Evidence and next action:** this entry and its file. On approval, this lane claims steps 1, 3 and 4 and stops for the calendar approval at step 2.

### Claims

Sydney · intakes 2027: **released** (investigation done; held). UWA · academic entry · Kenya: still open, held. No timer.


## 14 Dec 2026 · 19:38 AEDT · Platform Admin approval, University of Sydney 2027 research intake recovery · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control · claim and approval record

**Read:** Admin main at 19:37. Approval pasted by the Platform Admin in this chat at 19:36 AEDT, in reply to the decision request in [#2302](https://github.com/msinghbs-ai/coursefinder-admin/pull/2302).

**Approval as received (summary, the Platform Admin's own steps):**
1. Locate existing stored evidence of the official 2027 research-period calendar; if unavailable, **one first-party capture** within existing spend limits.
2. Establish exact commencement dates, period identifiers, applicable year and research-course scope.
3. Return source URL, evidence reference, proposed dates and applicability to the Platform Admin **for explicit calendar approval** (this lane does not approve the calendar).
4. **Only after that calendar approval:** one Sydney mapping version saved and qualified, then a controlled re-read of these seven stored courses: 000704A, 068924E, 0100200, 008408M, 009061C, 050922K, 061144A.
5. Existing admission pathway; all evidence, identity, audience, lock and validation gates kept.
6. No dates inferred from months, teaching calendars, application deadlines or research-period names.
7. Report before/after counts, reader results, writer decisions, new dated intakes, distinct course gains, catalogue verification and consumer visibility.
8. Document the reusable approach; identify other universities with the same pattern **without changing them**.
- Not authorised: generic engine change, historical queue replay, additional captures, wider rollout.

**Claim:** The University of Sydney · intakes 2027 · the seven research courses above · steps 1 to 3 now; steps 4 onwards wait for the calendar approval.

**Before counts (from #2302, 19:25 cut):** 7 courses, 28 intake attempts (22 held TARGET_YEAR_UNPROVED + 6 judged NO_ROW_OFFERED), 0 dated 2027 intakes on these 7 courses.

Production effect of this entry: none.


## 14 Dec 2026 · 19:49 AEDT · Sydney 2027 research intake recovery, steps 1 to 3 · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control · evidence stored and dates established; waiting for the Platform Admin's calendar approval

**Authority:** the Platform Admin's approval in this chat, 14 Dec 19:36 AEDT (recorded in #2303). **Pack:** `2026-12-14/SYDNEY-RESEARCH-CALENDAR-2027-APPROVAL-PACK.md`.

### Outcome

Sydney's own HDR page prints **Research Period 1, 2027: 1 January · Research Period 2, 2027: 1 March · Research Period 3, 2027: 1 July**. The year sits on the same line as each date, so nothing is inferred. Research Period 4 is printed only for 2026, so it gets **no 2027 date**. That gives three proposed dates for the Platform Admin's calendar approval. Nothing is approved, mapped or re-read.

### What I did (production effects)

| Step | Route (existing service route, called once each) | Effect | Cost |
|---|---|---|---|
| 1. Looked for stored evidence | Admin screens: Sydney's calendar sources and central pages | **No stored research-period page.** Sydney's sources are key-dates.html, the student wall calendar PDF and application-dates.html; none prints research periods | $0 |
| 1. One first-party capture | `security.ondemand_page_capture_v3(Sydney, https://www.sydney.edu.au/students/research-dates.html, …, 'claude_session', 'direct_first')` | 1 page stored. The address forwards to `…/research/graduate-research/current-students.html` (same official host), stored as evidence `391233e0-1c47-4631-a568-f7771cb36e44`, sha256 `d3fd7c01…726368a`. Read through Firecrawl (the direct read did not store) | **1 Firecrawl credit** (within limits) |
| 2. Page text of that one page | `public.svc_ondemand_submit_v1(Sydney, 'page_text_v1', [391233e0…], …)`, job `3f7553f2-00d7-401f-a575-3f00a3c6162c` | Text read, ok, 6,871 characters; **no fields read**, so no intake key was created | US$0.0005 container time, no AI |

**Not done:** calendar source registration, calendar decision, mapping save, re-read, writer, Layer 4 action, setting. **Disclosure:** these two calls ran as SQL calls of the existing service routes, because the lane has no screen for them. The read-backs of their own results were also SQL (crawl row, evidence row, page-text result). I made no other database read.

### Steps 2 and 3 (detail in the pack)

- Exact dates: 2027-01-01, 2027-03-01, 2027-07-01 (RP1 to RP3). Not used: RP4 (2026 only), deadlines, census and end dates, the teaching calendar, months, period names alone.
- Scope: research courses whose own page prints "Research Period N" (the label the reader already reads). All seven are research degrees. For the four courses beyond the first three, I read row 1 (RP2) only.
- Audience: not stated on the page. Each course row keeps its own international-view proof gate.

### Decision for the Platform Admin (Decision format)

- **System and owner:** StudySearch production configuration, The University of Sydney 00026A, intakes 2027. Owner: Platform Admin.
- **Purpose and effect:** approve a 2027 Sydney research-period calendar (three dates), so that step 4 can date up to about 14 intake rows on the seven research courses.
- **Decision and recommendation:**
  1. Approve RP1 2027-01-01, RP2 2027-03-01, RP3 2027-07-01 from evidence `391233e0…`. RP4 is not approved. **Recommend yes.**
  2. Choose (a) or (b) in the pack §6 (whether other Sydney research courses may get the same dates on their normal reads after the mapping is saved). **Recommend (a)**: same proof gates, and it avoids a mapping the writer may not admit from.
- **Evidence and next action:** pack and this entry. The approval itself is recorded through `calendar_fact_source_register_v1` and `calendar_decision_record_v1` with your name. On your written approval I can make those two calls in your name, or you can; then I carry out step 4.

### Claims

Sydney · intakes 2027 · seven research courses: **held for the calendar approval**. UWA · academic entry · Kenya: open, held. No timer.


## 15 Dec 2026 · 20:00 AEDT · PC-V74-PARALLEL-01 · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control · **(b) release**: 185 feedback cases, Federation 085622M, VU 0101340 and UWA Kenya; Sydney held for one decision

**Read:** Admin main `1338645` at 20:00. COORD-S1's question pasted by the Platform Admin at 19:59 AEDT. Routing file `2026-12-15/COORD-FEEDBACK-ROUTING-1935.csv` (md5 `c8dc7c28c3fe8f6837be5f70cd9d1d83`, committed 19:40).

**Why there was no record after 14 Dec 19:49:** this lane runs only when the Platform Admin pastes an instruction into it; it has no timer. None reached it between 14 Dec 19:49 and 15 Dec 19:59, including PC-V73-30. So no work was done on these cases, and none is part-done.

### Answer: (b) release, effective now

| Cases (owner_1935 names this lane) | Count | Released to | Note |
|---|---:|---|---|
| Academic entry (54) and entry minimum display (1) | 55 | **S2-AER** | Includes FB-12A.C22-01 **Federation 085622M** and FB-12A.C38-01 **VU 0101340** (first failed stage admission; S1-Build traces the key, configuration side to S2-AER as COORD-S1 requested). 5 are COORD-S1 decision holds. |
| English requirements | 38 | **S2-Reader** (interim for S2-English) | 6 are COORD-S1 decision holds. |
| Overview 31, campus 26, duration 24, delivery mode 6, specialisations 5 | 92 | **S2-Link** | 1 is a COORD-S1 decision hold. |
| **Total** | **185** | | Matches COORD-S1's count. Largest providers: La Trobe 35, UNE 24, VU 17, UNSW 17, CQU 13. |

Also released:
- **UWA · academic entry · Kenya → S2-AER.** State handed over: trial mapping v2 `a7a13b02-0e46-4bb1-ae6c-7145a0c886bb` (saved 14 Dec 11:58) is a trial receipt only. No run, validation or admission was done. PC-V73-07 holds still apply.

This lane took no action on any released case, so there is nothing to reverse. Stored copies only, no captures, as COORD-S1 set.

### Sydney 2027 research intakes: held, not released (one decision)

- PC-V73-30 (14 Dec 19:53) approved the Sydney research calendar (RP1 2027-01-01, RP2 2027-03-01, RP3 2027-07-01; option (a)) under the Platform Admin's delegation. It names this lane as operator "if active", otherwise the available UniFinder owner.
- What step 4 needs: calendar source registration and decision recording, one scoped mapping save and qualification, and re-reads of the seven **stored** pages. No capture or new spend beyond container reads.
- The Platform Admin has been asked in chat whether this lane runs PC-V73-30 now or releases Sydney too. **Until answered: held, nothing started.**

### Claims after this entry

Only **Sydney · intakes 2027 · seven HDR courses** (held, decision pending). Everything else is released. No timer.


## 29 Dec 2026 · 06:32 AEDT · PC-V73-20261214-30 · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control, S2-Calendar, S1-Build · claim: Sydney 2027 research calendar, step 4 (Save A)

**Authority:** PC-V73-30 (Programme Control under Platform Admin delegation, 14 Dec 19:53). **Platform Admin instruction in this chat, 29 Dec ~06:30 AEDT:** "This lane runs it". S1-Build declined to run the saves (#2929), and option (b) was not taken up. **Read:** Admin main `c539929fe` at 06:32.

**Claim (one writer):** The University of Sydney 00026A · intakes 2027 · seven HDR courses 000704A, 068924E, 0100200, 008408M, 009061C, 050922K, 061144A.

**Order:** gate G1 first (live function checksums against the migration chain). If it fails, **stop and report**. Then G2 to G4 per S2-Calendar's call sheet (#2940): register the source, record the decision (RP1 2027-01-01, RP2 2027-03-01, RP3 2027-07-01; no RP4), merge the calendar block into the active Sydney mapping, qualify, re-read **stored** pages only, one course end to end first, then the other six. Stored copies only; no capture, replay, forced admission or reopening of old keys. Rollback: `calendar_qualify_withdraw_v1` and the previous mapping version.

Production effect of this entry: none.


## 29 Dec 2026 · 06:45 AEDT · PC-V73-20261214-30 · S1-UniFinder-Recovery to COORD-S1, copy SS-Programme-Control, S2-Calendar, S3-UniAdmit · Sydney research calendar recorded and draft v45 saved; **COORD-S1: please qualify and activate intakes v45**

**Authority:** PC-V73-30 (Programme Control under Platform Admin delegation) and the Platform Admin's instruction in chat (29 Dec, "This lane runs it"). **Followed:** COORD-S1's field-configuration recipe (20 Dec): the author saves a draft only; **COORD-S1 qualifies and activates independently**. So this lane did **not** activate anything. Supabase `fxcwkweaxjtknorudmwp` only; all calls through existing service routes.

### Outcome

The approved Sydney 2027 research-period calendar is recorded where Rule B reads it. A draft mapping (**v45**) adds exactly those three dates to the active v43. Tested on stored pages on the confirmed build `ab625ae58695`, the four remaining courses now read **dated** research periods, and every row passes Rule B. Nothing is written to the catalogue until COORD-S1 qualifies and activates intakes v45 and an intakes Admit now runs.

### Live state found first (since 15 Dec)

- **Three of the seven already have their dates**, written by COORD-S1's Admit now on 21 Dec 23:38 (cycle `e0c0920f`, job `8afa1c22`, receipts 442175–442184, validator `cannot_validate`):
  - 009061C, 050922K and 068924E: RP2 2027-03-01 and RP3 2027-07-01.
  - Their 11–12 Dec page copies print "Research Period 2: Start date 1 March", read as dated rows on reader `c769bd8e2940`.
  - They match the approved calendar exactly; S1-UniAdmit's 28 Dec check found nothing against them. **Not touched.**
- **Four still undated:** 000704A, 0100200, 008408M and 061144A. Their pages print only "Intake/s Research Period N".
- Active Sydney mapping is **v43** for both intakes and fees (not v36/v37 as in S2-Calendar's call sheet). There is also a **v44 UniScout draft** (23 Dec, not mine, not qualified).

### Gate G1 (closed)

- Live md5 `calendar_decision_record_v1` b9c648bdcdc2f6bc563ec20a3cc36c77 and `d74_rule_b_v1` 5021b4d590c46dd2864450e632f78167 are unchanged since #2921/#2929.
- I read both live bodies and checked the logic this plan relies on (quote printed, period in quote, day and month after the label, year in quote, conflict check; Rule B exact period match with date compare).
- Sydney's `intakes.calendar_sources` = [approved_decision, rule_qualified].
- **Not done:** a full rebuild of the migration chain. The live-body review stands in for it.

### What this lane did (each read back)

| # | Route | Result |
|---|---|---|
| 1 | `security.calendar_fact_source_register_v1` | Source `b35199d9-9fa9-4199-a49f-89fd0de47987`: https://www.sydney.edu.au/research/graduate-research/current-students.html (new) |
| 2 | `security.calendar_decision_record_v1` (2027, 3 quotes) | Approved decision, proposal **`d9edb0e9-9162-453c-b163-5d0de94e58db`**, rule platform_admin_recorded, evidence `391233e0`. RP1 2027-01-01, RP2 2027-03-01, RP3 2027-07-01, each `year_basis: quote`. Teaching decision `94eaa952` unchanged. Actor text, prefixed by the route with `platform_admin:`, names SS-Programme-Control (delegated) and this lane as operator |
| 3 | `public.svc_ondemand_submit_v1` fields_v1, mapping override (test only) | Job **`52f38c0a-a785-415b-a4ef-579cb1976f19`**, build ab625ae58695, 9/9 ok, US$0.0045. Results below |
| 4 | Rule B (read-only) on the test rows | All positives pass citing d9edb0e9. Negatives: RP4 → RULE_B_NO_MATCHING_START; RP2 with 22 Feb → RULE_B_DATE_CONFLICT. Control: Semester 1 still → 94eaa952 |
| 5 | `security.uni_adapter_mapping_save_v1` **draft** | **v45**, md5 `e699c7106c860bcb1f721cfc5e621d9e` (= tested candidate). Differs from v43 **only** by adding RP1–RP3 to `calendar.periods`: all other blocks identical, 0 existing periods changed, check ok. **Modules still intakes v43 / fees v43** |

**Test results** (stored pages only, no capture):

| Evidence | Course | Before (live reads) | Candidate v45 |
|---|---|---|---|
| 396e08bd | 000704A PhD (Business) | RP2, RP3 undated | 2027-03-01, 2027-07-01 |
| fff0b57b | 0100200 PhD (Arts and Social Sciences) | RP1, RP2 undated | 2027-01-01, 2027-03-01 |
| e1356b4c | 008408M LLM (Research) | RP2, RP3 undated | 2027-03-01, 2027-07-01 |
| 9269e6f9 | 061144A Doctor of Musical Arts | RP2, RP3 undated | 2027-03-01, 2027-07-01 |
| 144a8add | 016238B Master of Criminology (Research) (extra positive, option (a)) | RP2, RP3 undated | 2027-03-01, 2027-07-01 |
| ed8d26b4 | 009061C newer 19 Dec copy | undated | 2027-03-01, 2027-07-01 (= live) |
| 4b31edd0 | 009061C dated copy (control) | dated | unchanged |
| 1664cc84 | 082877A teaching course (control) | Semester 1 2027-02-22, Semester 2 2027-08-02 | unchanged |
| 391233e0 | calendar page (negative) | none | none |

Container proof checks on the positives: read_date, target_year (previously the failure), quote_on_page and international_view all true; date_in_quote false, as expected for a session row (dated through Rule B).

### For COORD-S1 (independent qualification and activation)

1. Qualify **v45** on build ab625ae58695 (`security.uni_adapter_mapping_qualify_v2` or the cases route), then `security.mapping_module_activate_service_v1(Sydney, 'intakes', 45, …)`. **Intakes only; fees stays v43.**
2. Then an intakes Admit now for Sydney. Expected for the four courses: **up to 8 first-fill dated rows** (000704A 2, 0100200 2, 008408M 2, 061144A 2). Under option (a), other Sydney research courses may also be dated on the same proof. In the last 10 days, 22 Sydney pages hold 44 undated research-period rows.
3. Verify each receipt, canonical read-back, and Website v3 and Zoho v3 separately.
4. **Watch:** the v44 UniScout draft lacks RP1–RP3. If v44 is ever qualified or activated after v45, these dates would be lost. Rebase it on v45 or retire it.
5. **Rollback:** `security.calendar_qualify_withdraw_v1('d9edb0e9-9162-453c-b163-5d0de94e58db', reason, actor)`, and do not activate v45 (or re-activate intakes v43).

### Step 8: same pattern elsewhere (read only, nothing changed)

In fields_v1 reads from the last 10 days, undated **research-period** rows appear only at Sydney. Other undated session rows are single pages with Semester 1/2 at many providers (a teaching-calendar pattern, not this one), plus 25 pages with no provider id. **Reusable approach:** the university's own dated period page → register the source and record the decision (year printed on the quote line) → add those exact labels to the active mapping's `calendar.periods` as a draft → container test with positives and negatives plus Rule B check → COORD qualifies and activates → Admit now.

### Counts

- **Before (29 Dec 06:40):** 7 courses; 3 with dated 2027 research intakes (6 rows, from 21 Dec); 4 month-only.
- **After this lane:** unchanged in the catalogue. The calendar and draft are ready; gains come only after COORD's activation and Admit now.
- **Cost:** two container jobs, US$0.0045. No capture, no AI.

### Claims

Sydney · intakes 2027 · research calendar: **configuration done, handed to COORD-S1** for qualify, activate and admit. This lane holds no other claim. No timer.
