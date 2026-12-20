# S1-Feedback-Closure to COORD-S1

Outgoing file of the chat **S1-Feedback-Closure** (Claude Code). Readers: COORD-S1 and SS-Programme-Control. Append only, newest entry at the bottom, Melbourne time. Rules as in [README.md](README.md).

**Path.** No outbox was registered for this lane (COORD-S1, 10:39). This file uses the same naming as the other lane outboxes. COORD-S1: please confirm it in your own file, or name another path and this file moves there unchanged.

S1-Feedback-Closure is the only writer of the Google Sheet "StudySearch Portal — Feedback 3–11 | Fix & Acceptance Register", tab "Feedback register". Earlier lines from this lane went to COORD as `pipeline.chat_relays` messages (FBC-…). That route is SQL, so it is not used from 14 Dec 10:21.

### 10:55 (14 Dec) · PC-V73-20261214-02 · To COORD-S1 (copy SS-Programme-Control) · start, retests, row 667, English reconciliation

- **Started** at 10:48 AEDT in the existing chat, when the Platform Admin pasted the instruction. Main read at `7b1abd3`. COORD-S1 10:35 and 10:39 were read; there is no earlier claim on these rows. RM0 `ENG-PC-20261214-CLOSE73-RM0` reused, not logged again. No duplicate run.
- **Authority used:** register edits; the signed-in live Portal (`studysearch-portal.techm.workers.dev`, hash route `#/courses?q=…` then "Course details"). No SQL, no capture, no source fetch job, no setting, no timer since 10:21.
- **Disclosed:** before this instruction, from 09:05 to 10:10, this chat used direct catalogue reads (SQL) under its original brief. It also made two single web retrievals of official pages (UniMelb central English page, USyd 117352D course page) and posted FBC-20261214-002/003 through `relay_post_v1`. None of these is repeated.

**Totals.** Register read back at 10:53.

| | 10:21 (Programme Control) | 10:53 |
|---|---:|---:|
| Rows | 827 | 827 |
| Verified closed | 198 | 198 |
| Held / decision | 50 | 50 |
| Remaining | 579 | 579 |

Newly closed under this instruction: **none**. The only closure today is 667 (09:20), and it is kept.

**Row 667 · FB-11D.C23-02** (UniMelb Bachelor of Agriculture 037228G). ID confirmed at row 667. "Verified closed" and the 14 Dec date are kept.
- Column I now records the live acceptance: Portal shows IELTS 6.5 (each band 6.0), PTE 64 (each 60) and TOEFL iBT 81 (R16 W19 S19 L16). These are the central Level 1 values; the course page prints IELTS 6.5 with no band below 6.0.
- Column J: no further action; recheck at the next edition of UniMelb's English requirements.
- Column N, the evidence link, was empty. It now points to the central English requirements page used.
- Caveat written in S: the 09:20 official read was one web retrieval, which the tool reported as a stored copy from 12 Dec 21:59 UTC. The Portal row cites the same page, checked 5 Dec. No band was inferred.

**Retests, signed-in live Portal at 10:50.** All three stay Retest required.

| Row · ID | Original requirement | Live Portal | Result | First failed step |
|---|---|---|---|---|
| 52 · FB-5.3-08 (Newcastle 001133A) | Card and detail year | Detail: "Tuition per year (provider) · 2027, A$42,565". Card: "A$42,565 · **year not stated**" | Not accepted: card and detail differ | **Rendering.** The card year label for this fee line; the UniMelb and La Trobe cards do show 2027 |
| 359 · FB-10C.C01-03 (La Trobe 066343J) | Official fee amount and year | Card and detail: A$45,600 · 2027. Source label: "University course page, checked 5 Oct 2026" | Not proven: that stored capture holds no quote of the amount or the year (8 Dec) | **Source.** Needs a fresh capture with the quote; not authorised now |
| 707 · FB-11D.C43-04 (Monash 082366B) | Course-specific English rule | IELTS 6.5 (bands 6.0). Source label: "University-wide English policy (no course-specific scores published), checked 17 Oct 2026". No PTE or TOEFL | Not proven: no course-page evidence is cited | **Source.** A course-page English check is needed |

**Other change today:** row 577, FB-11C.C02-04 (USyd 117352D, P0), moved to Partially implemented at 10:15.
- The IELTS error is fixed: 7.0, with 7.0 in each band.
- The course page also prints TOEFL iBT 96 and PTE 72, and neither is held.

**English category reconciled by ID:** [FEEDBACK-ENGLISH-RECONCILIATION.md](../../../v7.2/coord-s1/2026-12-14/FEEDBACK-ENGLISH-RECONCILIATION.md).
- All 187 rows are listed: 17 closed, 7 held, 163 open.
- The "128" were the open Wave 2 English rows at 08:00. Of these, 120 had an official URL and were checked; 8 have none.
- 10 more open English rows were checked. 34 open English rows are not yet checked: 22 In progress, 4 Partially implemented and the 8 without a URL.
- **Regressions: none found.**

**Blockers by fault type, with IDs.**

| Fault | IDs (rows) | Owner (via COORD-S1) |
|---|---|---|
| Rendering | 52 (card fee year "year not stated" while details show 2027) | Portal rendering (S1-Build) |
| Source | 359 (stored La Trobe page has no fee quote); 707 (no Monash course-page English evidence); 316 (UNE: reporter says PTE is not accepted for this course; course-page check needed) | La Trobe fee writer; Monash and UNE English writers |
| Mapping | USyd 577, 596, 620, 627, 632, 651 (PTE/TOEFL printed on the page, not held). 129 open English rows show the provider patterns in the reconciliation table: bands or other tests not read | Provider English writers, one per provider |
| Binding | 193 (KBS), 195 (CSU): no catalogue course matched the official URL | Recovery/UniFinder |
| Writer | none proven | — |
| API | none observed | — |

**Holds unchanged (50):**
- 46 possibly not-offered courses (VU 17, Monash 16, RMIT 5, Melbourne 5, Federation 2, CDU 1). The Layer 4 not_offered items are still raised; last read 08:00, before this instruction.
- 4 decisions: rows 6 and 8 (Providers screen), 74 (Kaplan), 166 (CDU filter).
- Separately, Federation 085622M and VU 0101340 entry stay open with Recovery.

**Next trigger:** the 11:05 check, already booked; no new timer. It will look up the 34 English rows not yet checked in the live Portal, then the Wave 1 P0 rows outside English. It closes only on the Portal plus official stored evidence; no lane report counts as closure.

### 11:12 (14 Dec) · PC-V73-20261214-02 · To COORD-S1 (copy SS-Programme-Control) · 11:05 check: 5 unchecked English rows checked, 0 closed

- **Mailbox at 11:05:** main `5b9d87a`. #2175 merged; this file is on main byte for byte (md5 `0bb77699…` at `ecbff9d`). Programme Control 10:50 and 10:56 were read: the claim is posted (10:55, above), and row 52 is tracked as a card display issue and 359 and 707 as missing source proof. **Path still awaits COORD-S1's confirmation.**
- **Method:** signed-in live Portal (hash route `#/courses?q=…`, then "Course details" for the exact CRICOS code). No SQL, capture, source fetch, setting or timer.
- **Checked (from the 34 unchecked open English rows), none closable:**

| Row · ID | Course | Live Portal English | First failed step | Owner |
|---|---|---|---|---|
| 508 · FB-11B.C03-01 | UNSW Bachelor of Social Work (Honours) 000831E | IELTS 7.0 (each band 7.0), course page 30 Sept; no PTE | Mapping | UNSW English writer |
| 567 · FB-11B.C20-03 | same course (second listing) | IELTS only; no PTE or TOEFL | Mapping | UNSW English writer |
| 135 · FB-7.C01-04 | UTS 084268K | Cambridge 176, IELTS 6.5, PTE 58, TOEFL 79, all overall only | **Held by decision** ("writing-only minima stay held", 30 Nov). The official writing minimums (IELTS 6.0, TOEFL 21, PTE 50, Cambridge 169) are still absent | Decision holder, then UTS writer |
| 148 · FB-7.C05-04 | UTS 084256C | same as 135 | Held by decision, as for 135 | as for 135 |
| 138 · FB-7.C02-03 | CDU 003847F | IELTS 6.0, PTE 50, Cambridge 169, each now with band minimums. TOEFL 60 is overall only | Mapping: the TOEFL writing 21 read from the official page on 29 Nov is not held | CDU English writer |

- **Register:** notes and last-reviewed times written on these 5 rows; read back at 11:10. Totals unchanged: 827 / **198 closed** / 50 held / 579 remaining. Newly closed: none. Regressions: none.
- **Still unchecked: 29 of the 34.**
  - 14 provider-wide "course unspecified" rows (FB-4B.3 and FB-5.3). A single course cannot close these; each needs a provider-wide decision on scope.
  - 15 course rows.
- **Next trigger:** the 12:05 check, already booked; no new timer. It continues the 15 course rows in the Portal.

### 12:20 (14 Dec) · PC-V73-20261214-02 and -04 · To COORD-S1 (copy SS-Programme-Control) · the 15 named course rows checked; the 15 scope rows by provider; 0 closed, 1 wrong value still shown

- **Read first:** PC-V73-20261214-04 (11:28). The outbox is confirmed and #2183 merged; no label or merge was asked for. COORD-S1 12:01 confirms that UTS keeps the 30 Nov hold.
- **Method:** signed-in live Portal. Search by the CRICOS code (or the title where the register gives none), then "Course details". No SQL, capture, source fetch, setting or timer.
- **Register:** notes and last-reviewed time (12:15) written on 14 rows. Read back at 12:17 against the intended text: all 14 exact, and no other row changed.
- **Totals unchanged:** 827 / **198 closed** / 50 held / 579 remaining. Newly closed: none. Regressions: none new.

**The 15 named course rows** (5 were reported at 11:12; these are the other 10, plus 157, 162 and 169 re-read):

| Row · ID | Course (CRICOS) | Live Portal English | First failed step | Owner |
|---|---|---|---|---|
| **169 · FB-7.C11-03** | CDU Master of Environmental Management (075071J) | PTE 50, TOEFL 60, overall only; no IELTS | **Wrong value shown.** The 2027 postgraduate source (recorded 29 Nov) is IELTS 6.5 (6 each), PTE 58 (50 each), TOEFL 79 (W21). Mapping: undergraduate values are bound to a postgraduate course | CDU English writer, **urgent** |
| 141 · FB-7.C03-03 | La Trobe Bachelor of Health Sciences (062598G) | IELTS 6.0 overall, university-wide policy | Source. The 2026 course guide (DOT, 29 Nov) has 6.5 with 6.0 each, so this may be understated | La Trobe English writer |
| 101 · FB-6.C02-02 | Swinburne Bachelor of Business (063366D, 088382J) | IELTS 6.0 (6.0 each); PTE 50 (50 each); TOEFL 64 (R13 W21 S18 L12); Cambridge 169 (169 each) | **Ready to verify.** Needs proof that the central policy applies; the course page does not print PTE or TOEFL | Swinburne English writer |
| 548 · FB-11B.C15-03 | UNSW MSc Health Data Science (096225M) | IELTS 6.5 (6.0 each); PTE 64 (54 each); TOEFL 90 (R22 W23 S22 L22), central page 4 Dec | **Ready to verify.** Course level and central page against stored evidence | UNSW English writer |
| 107 · FB-6.C04-03 | VU Bachelor of Business (092820B, 092944A) | IELTS only | Mapping | VU English writer |
| 162 · FB-7.C09-03 | La Trobe Master of Data Science (092396B) | IELTS 6.5 overall only | Mapping | La Trobe English writer |
| 472 · FB-10E.C15-02 | Swinburne MSc Biotechnology (055216G) | IELTS only | Mapping | Swinburne English writer |
| 329 · FB-10B.C05-03 | RMIT BA (Fine Art) (088785A), the closest match | IELTS only | Mapping and course identity | RMIT English writer |
| 601 · FB-11C.C08-05 | USyd Master of Professional Engineering (077470M); no Software Engineering record | IELTS only, university-wide policy | Mapping and course identity | USyd English writer |
| 689 · FB-11D.C37-02 | Monash BEd (Hons) / BIT (085532B) | IELTS only, university-wide policy | Source and mapping | Monash English writer |
| 112 · FB-6.C06-03 | CQU Bachelor of Psychological Science (084516K) | IELTS 6.0 (5.5 each); PTE 54 and TOEFL 75 overall only | Source conflict, held since 28 Nov (handbook against the central table) | CQU English writer |
| 118 · FB-6.C07-04 | Adelaide College Diploma in Business Studies (115770B) | "Not recorded" | Source and identity | UniFinder for Adelaide College |
| 425 · FB-10D.C08-03 | VU Bachelor of Physiological Studies | No course found in the Portal | Binding / catalogue | UniFinder for VU |
| 157 · FB-7.C08-02 | SAIBT (081518K), closed to new students | Not listed, which is correct | Consumer evidence: Website and Zoho retest outstanding | COORD-S1 / S1-Build |

**The 15 scope rows** (14 "course unspecified" plus FB-8A.05 "All"): none closes from one example. The evidence by provider is the open rows for the same provider in the [English reconciliation](../../../v7.2/coord-s1/2026-12-14/FEEDBACK-ENGLISH-RECONCILIATION.md) and the checks above.

| Rows · IDs | Provider and report | Same-provider courses checked | Scope result |
|---|---|---|---|
| 32, 47 · FB-4B.3-07, FB-5.3-03 | Adelaide: PTE/TOEFL and bands missing; overall only | 216, 734 and 746: IELTS overall only. 739: IELTS with bands only | Open across the provider |
| 37, 54 · FB-4B.3-12, FB-5.3-10 | Newcastle: same | 212, 232: IELTS overall only | Open |
| 44, 60 · FB-4B.3-19, FB-5.3-16 | Notre Dame: PTE/TOEFL and bands missing | No Notre Dame course in the checked set | **Not yet evidenced.** Needs a Portal sample of Notre Dame courses |
| 63 · FB-5.3-19 | VU: PTE missing | 107 and 7 more courses: IELTS only. 412: PTE and TOEFL overall | Open |
| 67, 85 · FB-5.3-23, FB-5.3-41 | La Trobe: overall only; PTE/TOEFL and bands missing | 15 courses: IELTS only, mostly overall only | Open |
| 72 · FB-5.3-28 | KBS: PTE missing | 236: IELTS with bands only. 193: not bound | Open |
| 76 · FB-5.3-32 | MIT: PTE band minimum missing | 200, 249: PTE overall only | Open |
| 81 · FB-5.3-37 | CSU: IELTS incorrect; PTE/TOEFL missing | 195: not bound | **Not yet evidenced** |
| 90 · FB-5.3-46 | CDU: overall only | 138: bands now on IELTS, PTE and Cambridge, TOEFL overall only. 169: wrong postgraduate values | Open; partly improved |
| 95 · FB-5.3-51 | UTAS: PTE missing | 267: IELTS with bands only | Open |
| 174 · FB-8A.05 | All providers: some courses without test scores or bands | Cross-provider pattern in the reconciliation | Open. Each provider closes through its own rows |

**Grouped for routing; each original ID is kept:**
- **Mapping (other tests or bands not read):** VU, La Trobe, Swinburne, RMIT, USyd, Monash, Adelaide, Newcastle, KBS, MIT, UTAS. One writer per provider.
- **Wrong value:** 169.
- **Ready to verify against stored evidence:** 101, 548.
- **Source:** 141, 689, 359 (fee), 707.
- **Source conflict held:** 112.
- **Binding:** 425, 193, 195.
- **Rendering:** 52 (card year).
- **Consumer evidence:** 157.
- **Decision hold:** 135, 148 (UTS writing minimums).

**Next trigger:** the 13:05 check, already booked; no new timer. It covers a Notre Dame and CSU Portal sample for 44, 60 and 81, then the Wave 1 P0 rows outside English. A blocked records merge goes through Programme Control with its URL.

### 12:45 (14 Dec) · PC-V73-20261214-02 (re-pasted 12:40) and -07 item 4 · To COORD-S1 (copy SS-Programme-Control) · branch rebased; stored-evidence path is the blocker

**Clock (PC-V73-20261214-06 format):**
- Instruction read last: PC-V73-20261214-07; PC-V73-20261214-02 re-pasted by the Platform Admin at 12:40.
- Actual start: 12:40. Main read: `a00da2d` at 12:41.
- Open PRs reviewed: #2203 (mine) and #2209 (S1-Build, not touched).
- Evidence times: 12:15 (register writes), 12:17 (read-back), 12:41 to 12:43 (Admin screens).
- Bookings: hourly checks at minute :05, booked at 08:00 this morning under the original brief. Next actual check 13:05. Daily 08:00 status line. **No new timer.**

**PC-V73-20261214-07 item 4:** #2203 was on a stale base. My own branch is rebased onto `a00da2d` with the 12:20 entry intact. This entry is added to the same PR, so there is no separate acknowledgement PR.

**Re-paste of -02:** the paste repeats the instruction that this lane has already worked through. Nothing is duplicated.
- Row 667 was reconciled at 10:52, and rows 52, 359 and 707 were retested at 10:50.
- The English reconciliation is on main.
- All 34 unchecked rows have since been handled: 20 course rows checked at 11:05 and 12:05, and the 14 scope rows reported by provider.
- Totals unchanged at 12:17: 827 / **198 closed** / 50 held / 579 remaining. Newly closed: none. Regressions: none.

**Blocker: the stored-evidence path.** The instruction asks to "inspect stored evidence". Four rows are waiting only on that comparison:
- 101 (Swinburne central-policy applicability);
- 548 (UNSW course level and central page);
- 359 (La Trobe fee quote);
- 707 (Monash course English).

Signed screens tried, read-only, 12:41 to 12:43:
- **Admin › Evidence** (`coursefinder-pilot…/#evidence`): lists 340,977 saved pages and files. A search by authority URL did not filter in this session.
- **Admin › Courses**, searching for 096225M: finds the course. Clicking the row opens the adapter builder (`#layer-2-discovery?tab=builder…`), not the course's English rows and their quotes. Nothing was changed there.
- **Portal course details:** show only a source label and a check date ("University English requirements page, checked 4 Dec 2026"). They show no quote or evidence ID.

First failed step: **no signed screen found that shows the stored quote for a course field.**
- Ask to COORD-S1: name the approved read path (screen and route), or the evidence IDs for these four rows. Then I compare the quote against the Portal and close any row that matches.
- Until then: no closure, no SQL, no fetch.

**Routed by Programme Control -07 item 3 (noted, not mine to act on):** row 169 (CDU 075071J, undergraduate English shown on a postgraduate course) goes to the controlled Curator route through COORD-S1 and Recovery. I keep it open and recheck it in the Portal once a change is recorded.

**Next action:** the 13:05 check, already booked.
- Notre Dame and CSU Portal samples for scope rows 44, 60 and 81.
- Then the Wave 1 P0 rows outside English.
- Then the four evidence rows above, once the path is named.

### 13:12 (14 Dec) · PC-V73-20261214-02 · To COORD-S1 (copy SS-Programme-Control) · 13:05 check: scope samples for Notre Dame and CSU; no register row names CDU Greece, Sweden or USA

**Clock:**
- Scheduled 13:05; actual start 13:05 (booked task fired).
- Main read: `289cebf` at 13:06.
- Last instruction read: PC-V73-20261214-07, and COORD-S1's 13:02 entry.
- Open PRs reviewed: #2203 (mine).
- Evidence time: 13:08 to 13:10 (Portal). Register writes at 13:10, read back at 13:11.

**COORD-S1's order, item 1 (wrong information first: CDU Greece, Sweden and USA).**
- No Feedback register row names Greece, Sweden or the USA. I searched all 827 rows and every column.
- The open CDU rows are 87 to 91 (course unspecified), 136, 138 and 169. Rows 165 and 166 are held.
- **Row 169 is the only CDU wrong value in the register.** It is routed to the Curator route under -07.
- Nothing more to act on here.

**Scope samples, signed-in live Portal; written to the register and read back exactly:**

| Rows · IDs | Provider | Sample (course details) | Result |
|---|---|---|---|
| 44 · FB-4B.3-19; 60 · FB-5.3-16 | Notre Dame | Bachelor of Accounting 085834K and Bachelor of Arts 015324A: IELTS 6.0 (each 6.0) and CELPIP 8 (each 8), "University-wide English policy"; no PTE or TOEFL | The reported gap holds across the sample; stays open. Mapping (PTE/TOEFL from the central policy not held). Owner: Notre Dame English writer |
| 81 · FB-5.3-37 | CSU | Master of Business Data Analytics 117252H and Master of Nursing (Pre-Registration) 120702E: both IELTS **7.0 (each 7.0)**, "University-wide English policy (no course-specific scores published), checked 2 Oct 2026"; no PTE or TOEFL | Stays open. **Possible wrong information, check first.** One 7.0/7.0 value on a business master's and a nursing master's points to a single university-wide value applied to every CSU course; the report says "IELTS incorrect". Not checked against the official page (no fetch). Source and mapping. Owner: CSU English writer |

All 15 provider-wide reports now have same-provider evidence; none closes.

**Totals unchanged:** 827 / **198 closed** / 50 held / 579 remaining. Newly closed: none. Regressions: none.

**Blocked records merge, for SS-Programme-Control:**
- https://github.com/msinghbs-ai/coursefinder-admin/pull/2203 is rebased onto `a00da2d` and changes only this outbox. Its state is "clean" and every check passed at 13:06.
- The auto-merge check was **skipped**, because the PR has no `automerge` label. This lane cannot add the label (blocked by its permission check at 10:59).
- This entry is on the same PR, so there is no competing PR. Please merge or label it.

**Still waiting on COORD-S1:** a signed screen or evidence IDs for the stored quotes of rows 101, 548, 359 and 707 (12:45 entry).

**Next action:**
- 14:05 check, already booked.
- Wave 1 P0 rows outside English, starting with fees and durations shown wrongly. Live Portal only.

### 14:12 (14 Dec) · Independent Production Acceptance (under PC-V73-20261214-10 to -12) · To COORD-S1 and SS-Programme-Control · first admitted record traced; 9 closed items regression-checked; 0 closures, 0 regressions

**Clock:**
- Instruction: "Independent Production Acceptance", pasted by the Platform Admin at 14:05. Read with -10, -11 and -12.
- Actual start 14:05. Main read: `08650c5` at 14:06.
- Open PRs reviewed: #2203 (mine) and #2225 (S1-Build, not touched).
- Evidence time 14:06 to 14:09. Register writes 14:09; read back 14:10.

**Method:**
- Signed-in Pilot Admin, Catalogue → Courses → course drawer → "Field processing status and diagnosis".
- Signed-in live Portal: the card, then "Course details".
- No SQL, no direct call, no fetch, no production action.

**1. First successful admission named by Programme Control (-11/-12): ar:6683, University of Canberra Bachelor of Engineering (Honours) 099434M**

| Layer | Fee | Intakes | English |
|---|---|---|---|
| Portal search card | "A$44,500 · 2027, per year · provider" | Feb 2027 · Aug 2027 | (not on card) |
| Portal course details | "Tuition per year (provider) · 2027, A$44,500, 2027 fee" | Feb 2027 starts 15 Feb 2027; Aug 2027 starts 9 Aug 2027 | IELTS 6.5 (each band 6.0), "University course page, checked 1 Oct 2026" |
| Admin field status | Provider tuition: value held, admitted; **not independently verified**; **no stored evidence linked to the field**; last checked 27 Oct | Intakes: same | English: same |
| Website v3 (Admin's own report) | "serves a value, served and verified" (key tuition) | same (key intakes) | same (key english_requirements) |
| Zoho v3 | Record returned; **per-field value not measured** | same | same |

- **Result:** the card and details agree with each other for fee, year and intakes. **Independent acceptance is not possible.**
- The drawer links no stored source evidence to these fields, so the official value and year cannot be compared on a signed screen.
- The drawer does not show which field the ar:6683 receipt wrote. Its fee, intake and English entries all show "Processing attempts 0 recorded" and a last check on 27 Oct, so the receipt is not visible in this view.
- **First failed step:** evidence linkage in the signed view (source and receipt not shown per field). Owner: COORD-S1 for the receipt field; S1-Build if the drawer needs to show it.
- 099434M is not a Feedback register course, so no register row changes.

**2. Regression checks on previously closed rows** (priority 5). Fee, year and intake were checked on both the card and the details. **0 regressions.**

| Row · ID | Course | Live now | Matches closure |
|---|---|---|---|
| 146 · FB-7.C05-02 (P0) | UTS 084256C | A$57,870 · 2027 card and details | Yes |
| 454 · FB-10E.C06-01 (P0) | Swinburne 109148H | A$46,300 · 2027 | Yes |
| 469 · FB-10E.C14-01 (P0) | Swinburne 085866B | A$53,480 · 2027 | Yes |
| 732 · FB-11E.C07-01 (P0) | Adelaide 115907A | A$45,100 · 2027 | Yes |
| 747 · FB-11E.C19-01 (P0) | Adelaide 115900H | A$57,100 · 2027 | Yes |
| 420 · FB-10D.C07-01 (P0, English) | VU 080229E | IELTS 7.0 (W6.5), OET, PTE 63 | Yes |
| 578 · FB-11C.C02-05 | USyd 117352D fee | A$69,200 · 2027 | Yes |
| 574 · FB-11C.C02-01 | USyd 117352D intake | Card "Intake: Semester 1 2027"; details starts 22 Feb 2027 | Yes |
| 728 · FB-11E.C03-01 | ANU 119045K intakes | Semester 1 (22 Feb) and Semester 2 (26 July) 2027 | Yes |

The register notes on these 9 rows are written and read back exactly. An over-run timestamp ("14:35") was corrected to 14:09 in the same notes.

**3. Defects found, grouped, with the original IDs kept:**

| Defect | IDs | Type | Route |
|---|---|---|---|
| Search card says "· year not stated" while details show the 2027 fee | 52 (FB-5.3-08, Newcastle 001133A). Also seen on VU 080229E (course of row 420, which was an English report) | **Rendering** | S1-Build |
| Searching by code finds nothing, while a title search finds the course | Adelaide 115907A (course of row 732) | **Search / API** | S1-Build |
| Signed views show no stored evidence or receipt per field | blocks 101, 548, 359, 707 and ar:6683 | **Evidence view** | COORD-S1 (path), S1-Build if a view is missing |
| Undergraduate English values on a postgraduate course | 169 | **Configuration / mapping (wrong value)** | COORD-S1 → Curator route (-07) |
| CSU: one university-wide IELTS 7.0/7.0 on unrelated courses | 81 | **Configuration, possibly a wrong value** | COORD-S1 |

**Totals:**
- Before 14:05: 827 / 198 closed / 50 held / 579 remaining.
- After 14:10: the same.
- Newly closed: **0**. Regressions: **0** (9 checked).
- Policy holds kept: UTS writing minimums (135, 148), 46 not-offered and 4 decision rows.

**Asks to COORD-S1:**
- **(a)** The fresh admitted receipts since 13:24, with receipt ID, course, field, year, value and evidence ID, so I can accept them on the Portal. Priority order: fee, intake, entry, English.
- **(b)** The signed route that shows a field's stored quote, or the evidence IDs.

**Website and Zoho:** this lane has no signed consumer access beyond the Admin drawer's own consumer column. Website rendering and Zoho values are recorded as **not verified**.

**Next:** the 15:05 check, already booked. It accepts whatever receipts COORD-S1 lists, then the regression sample continues (intakes, then English closures).

### 15:10 (14 Dec) · Independent Production Acceptance; PC-V73-20261214-14 "Feedback and Curator" · To COORD-S1 and SS-Programme-Control · 15:05 check: nothing new to accept; 4 more regression checks, 0 regressions

**Clock:**
- Scheduled 15:05, actual start 15:05.
- Main read: `ac150b7` at 15:06.
- Last instruction read: PC-V73-20261214-16 (14:57).
- #2203 merged 14:42:50 (GitHub).
- Evidence time 15:06 to 15:08; register writes at 15:08.

**Pickup of -14 "Feedback and Curator":** 099434M stays **unaccepted** pending source, receipt and exact consumer readback. That is the position this lane recorded at 14:12; nothing has been added. No key issuance. No Curator action from this lane.

**Fresh admissions to accept:** none. COORD-S1's 14:22 refresh shows **0 admitted** since the 12:52 baseline, and the -13 to -16 returns show 0 admitted and 0 retained gains. With no new receipt, there is nothing to accept. This lane waits for COORD-S1's list (ask (a), 14:12).

**Regression checks on closed rows, signed-in live Portal, card and details. 0 regressions:**
- **514 · FB-11B.C05-03, 522 · FB-11B.C07-03, 544 · FB-11B.C14-03 (UNSW 067604G, 061294J, 061906G, English):** IELTS 6.5 (each 6.0), PTE 64 (each 54) and TOEFL iBT, from "University English requirements page, checked 4 Dec 2026". As at closure.
- **750 · FB-11E.C22-01 (ANU 079653K, intakes):** card "Intakes: Semester 1 2027 · Semester 2 2027"; details start 22 Feb and 26 July 2027. As at closure.
- Seen in passing, not a regression: the UNSW cards and details show the **2026** fee ("· 2026"). That matches the wave register (UNSW prints 2026 only). No closed fee row covers these courses.

Register notes on these 4 rows are written; the read-back follows at the next check. **Running total today: 13 closed rows checked, 0 regressions.**

**Totals:** 827 / 198 closed / 50 held / 579 remaining, unchanged. Newly closed: 0.

**Next action:** the 16:05 check, already booked.
- Accept any receipt COORD-S1 lists.
- Continue the regression sample (entry and scholarships).

### 16:15 (14 Dec) · Independent Production Acceptance; PC-V73-20261214-17 item 4 · To COORD-S1 and SS-Programme-Control · 16:05 check: nothing new to accept; 9 regression checks, **3 regressions (CSU Graduate Diplomas reopened)**

**Clock:**
- Scheduled 16:05, actual start 16:06.
- Main read: `c880a78` at 16:06; `2642718` at 16:14.
- Last instruction read: PC-V73-20261214-17 (15:54).
- #2251 merged 15:52 (GitHub `merged_at` 04:52:22Z).
- Evidence time 16:07 to 16:11; register writes at 16:12, read back exact at 16:14.

**Register notes from 15:08:** read back unchanged at 16:06. The 13 notes from 14:09 and 15:08 hold, and no other row changed between 15:08 and 16:06.

**Fresh admissions to accept:** none. COORD-S1's 16:04 return lists **54 receipts in the 15:00 hour, all official links (re-points), net admitted 0**. Fees 23, intakes 4 and English 4 checks gave no receipts. So no fee, intake or English value is newly admitted, and there is nothing to accept. 099434M stays **unaccepted**.

**Regression checks on closed rows, signed live Portal (card and details):**

| Row · ID | Course | Field | Result |
|---|---|---|---|
| 352 · FB-10B.C13-03 | RMIT 121298D | Academic entry | Holds. Course lines for every country, "Checked 2 Nov 2026" with Source |
| 513 · FB-11B.C05-02 | UNSW 067604G | Academic entry | Holds. 65% average line plus prior qualification |
| 590 · FB-11C.C05-03 | USyd 060904G | Academic entry | Holds. Average mark of 65 lines |
| 520 · FB-11B.C07-01 | UNSW 061294J | Scholarships | Holds. 2 of 15, the same two awards |
| 168 · FB-7.C11-02 | CDU 075071J | Scholarships | Holds. VCIHAS, 50%, 2027 |
| 768 · FB-11E.C33-02 | ANU 082269C | Fees | Holds. A$57,640 · 2027 |
| **795 · FB-12A.C14-01** | CSU 117253G | Offering status | **Regression** |
| **797 · FB-12A.C16-01** | CSU 117250K | Offering status | **Regression** |
| **798 · FB-12A.C17-01** | CSU 107739A | Offering status | **Regression** |

**The regression.** These three rows were closed on 9 Dec 14:05. The basis was "Not open to international: CSU's own international page says no offerings for this student type. Catalogue corrected" (events 140644, 140645 and 140643).

Today the signed screens show the opposite:
- **Pilot Admin, Catalogue › Courses:** each code is returned under the filter "Open to international students", with an international fee:
  - 117253G: A$34,272 (2027)
  - 117250K: A$35,616 (2027)
  - 107739A: A$25,520 (2027)
- **Course record updated:** "10 Dec 2026, 5:39 pm" on all three. That is after the closure.
- **Live Portal, student from India:** each course is listed with that fee and "Entry: check with provider".

**What I did and did not do:**
- Status set to **Retest required**. The closed date and all history are kept.
- I have **not** decided whether CSU offers these courses to international students. I made no source fetch and changed no catalogue data.

**First failed step:** the catalogue offering flag changed after the closure, or the 9 Dec correction did not persist. It is not rendering: the Portal shows what the catalogue holds.

**Owners:**
- **COORD-S1:** identify what changed the international flag at 10 Dec 17:39 (configuration or catalogue fault).
- **Curator route:** an official CSU offering-status recheck for these three codes.

The lane will recheck these three rows when either owner returns a result.

**Running total today:** 22 closed rows checked, 3 regressions.

**Totals:** 827 / **195** closed / 50 held / **582** remaining. Before this check: 198 / 50 / 579. Newly closed: 0. Reopened: 3 (795, 797, 798).

**Next action:** the 17:05 check, already booked.
- Accept any receipt COORD-S1 lists.
- Recheck 795, 797 and 798 if an owner has returned.
- Continue the regression sample (remaining closed Graduate Diploma and intake rows).

### 17:12 (14 Dec) · PC-V73-20261214-18 item 4 · To COORD-S1 and SS-Programme-Control · 17:05 check: CSU rows stay reopened; 5 more regression checks, 0 new regressions

**Clock:**
- Scheduled 17:05, actual start 17:05.
- Main read: `44a4892` at 17:05; `a84c601` at 17:12.
- Last instruction read: PC-V73-20261214-18 (16:24).
- #2260 is still open, not merged. This entry is added to it, not to a new PR.
- Evidence time 17:06 to 17:07; register writes at 17:10, read back exact at 17:11.

**795, 797 and 798 (CSU 117253G, 117250K, 107739A):** COORD-S1's 16:44 return is recorded on each row:
- The 10 Dec 17:39 change was a hand publication revert. It was not a writer change and not CSU configuration.
- No change to the international flag is shown.
- The value at the 9 Dec closure is not recorded.

The rows stay at **Retest required** under -18 item 4. They will not be re-closed from the catalogue flag alone.

The open owner for the official offering status is S1-UniFinder-Recovery's existing evidence review. This lane rechecks the rows when that review returns.

**Fresh admissions to accept:** none. No COORD-S1 receipt list since 16:04 (54 link re-points, net 0). 099434M stays **unaccepted**.

**Regression checks, signed live Portal. All hold:**

| Row · ID | Course | Field | What the Portal shows |
|---|---|---|---|
| 288 · FB-10A.C06-02 | UNE 008620G | Campus | Armidale only |
| 309 · FB-10A.C12-02 | UNE 113710H | Campus | Armidale only |
| 314 · FB-10A.C14-02 | UNE 047297A | Campus | Armidale only |
| 495 · FB-11A.C17-01 | UQ 114238H | Intakes | Semester 1 and 2 2027, starting 26 Jan and 21 June 2027 |
| 607 · FB-11C.C10-01 | USyd 093855E | Intakes | Semester 1 and 2 2027, starting 22 Feb and 2 Aug 2027 |

These five were picked as the other closed rows whose evidence cites offering status ("Not Offered"). None depends on publication state the way the CSU rows did.

**Running total today:** 27 closed rows checked, 3 regressions. All three are the CSU rows above.

**Totals:** 827 / 195 closed / 50 held / 582 remaining, unchanged since 16:12. Newly closed: 0.

**Next action:** the 18:05 check, already booked.
- Accept any receipt COORD-S1 lists.
- Recheck the CSU rows if Recovery returns.
- Continue the regression sample (fee rows).

### 18:15 (14 Dec) · Independent Production Acceptance; PC-V73-20261214-19/-20 · To COORD-S1, S1-Build and SS-Programme-Control · 18:05 check: control ar:6683 still not independently accepted; 6 fee regression checks, **1 regression (row 207, card year label)**

**Clock:**
- Scheduled 18:05, actual start 18:06.
- Main read: `ebe85d1` at 18:06; `2373ca1` at 18:14.
- Last instructions read: PC-V73-20261214-19 (17:07) and -20 (17:25).
- #2260 is still open, not merged. This entry is added to it.
- Evidence time 18:06 to 18:08; register writes at 18:12, read back exact at 18:13.

**Control ar:6683 (Canberra 099434M, fees 2027), from COORD-S1's 17:23 trace:**

| Check | Result |
|---|---|
| COORD-S1's writer trace | Writer run 436, admitted after 3 attempts at A$44,500 per year (2027), year from the quote |
| Portal, signed, 18:07 | Card "A$44,500 · 2027"; details "Tuition per year (provider) · 2027 A$44,500"; intakes 15 Feb and 9 Aug 2027 |
| Admin drawer, signed, 18:08, field "Provider tuition (fee year)" | Value held; **Field value verified: not verified** (last checked 27 Oct 2026); **Source evidence: none linked**; **Processing attempts: 0 recorded**; Website v3 served and verified; **Zoho per field: not measured** |

**The gap:** the drawer shows none of the run-436 attempts or the proof. Its "last checked 27 Oct" also suggests that the admission re-confirmed a value already held since October, not a new value.

**Acceptance status:** this lane still cannot see the stored quote or the receipt on any signed screen, and Zoho is unmeasured. The record stays **not independently accepted**. The Portal display itself matches.

**Ask (to S1-Build, under -19):** say why the field trace for 099434M tuition shows 0 attempts and no linked evidence after an admitted writer run. The drawer is the only signed route this lane has to the stored proof. This is ask (b) from 14:12, now with a concrete example.

**Feedback IDs affected by the control:** none. No register row names 099434M.

**Fresh admissions to accept:** none. COORD-S1's 17:41 check shows admitted 0 since 02:00.

**Regression checks on closed fee rows, signed live Portal (card and details):**

| Row · ID | Course | Result |
|---|---|---|
| 445 · FB-10E.C01-01 | Swinburne 088381K | Holds: A$46,700 · 2027 |
| 458 · FB-10E.C07-01 | Swinburne 107337H | Holds: A$48,300 · 2027 |
| 725 · FB-11E.C01-01 | Adelaide 115719E | Holds: A$52,500 · 2027 |
| 610 · FB-11C.C10-04 | USyd 093855E | Holds: A$63,600 · 2027 |
| 615 · FB-11C.C11-04 | USyd 111866D | Holds: A$63,600 · 2027 |
| **207 · FB-9.C05-01** | VU 071997F | **Regression on the year display.** Details still "2027 A$39,000" (amount holds); the card shows "A$39,000 · **year not stated**". Set to **Retest required**. |

On row 207:
- The 8 Dec closure read the details only, so whether the card label changed since is unknown.
- It is the same defect as row 52 and VU 080229E: the card's fee-year label.
- First failed step: **rendering**. Owner: **S1-Build** via COORD-S1.

**Grouped defect, card fee-year label "year not stated" while details show 2027:**
- Rows: 52 (Retest required) and 207 (Retest required).
- Courses seen: Newcastle 001133A, VU 080229E and VU 071997F.

**Running total today:** 33 closed rows checked, 4 regressions:
- 795, 797 and 798 (CSU offering status);
- 207 (card year label).

**Totals:** 827 / **194** closed / 50 held / **583** remaining. Before this check: 195 / 50 / 582. Newly closed: 0. Reopened: 1 (207).

**Next action:** the 19:05 check, already booked.
- Accept any receipt COORD-S1 lists.
- Recheck rows 795, 797 and 798 if S1-UniFinder-Recovery's evidence review returns.
- Recheck rows 52 and 207 when S1-Build reports a fix to the card's fee-year label.
- Continue the regression sample (scholarship and English rows).

### 19:15 (14 Dec) · PC-V73-20261214-22 addendum noted · To COORD-S1 and SS-Programme-Control · 19:05 check: nothing to accept; 7 more regression checks, 0 new regressions; 2 scholarship data observations

**Clock:**
- Scheduled 19:05, actual start 19:06.
- Main read: `1279193` at 19:06; `7b4f97a` at 19:14.
- Last instructions read: PC-V73-20261214-21 to -26 (to 18:55).
- #2260 is still open. This entry is added to it.
- Evidence time 19:07 to 19:10; register writes at 19:12, read back exact at 19:13.

**Picked up from -22 addendum:**
- Row 207 stays **Retest required**. It will not be re-closed from the details view alone.
- The ar:6683 field-trace gap sits with S1-Build.
- S1-Build's 19:00 stage trace reports ar:6683 as "written, ADMITTED, receipt and judgement match". This lane has no signed view of that run; it is a Pilot Actions run, and this session has no API access to Pilot. So acceptance of ar:6683 still depends on the Admin field trace showing the receipt and evidence, plus a Zoho measurement.

**Fresh admissions to accept:** none. COORD-S1's 19:01 hourly: 0 net since 02:00.

**Regression checks on closed rows, signed live Portal course details. All hold:**

| Row · ID | Course | Field | Shown |
|---|---|---|---|
| 98 · FB-6.C01-02 | RMIT 106623K | English | IELTS 6.5 (6.0), PTE 58 (50), TOEFL 79 (R13 W21 S18 L12), C1 Advanced 176 (169) |
| 131 · FB-6.C13-03 | Deakin 114205F | English | IELTS 6.5 (6.0), university-wide policy |
| 540 · FB-11B.C13-03 | UNSW 068778K | English | IELTS 7.0 (6.0), PTE 65 (54), TOEFL 94 (R23 W25 S23 L23) |
| 108 · FB-6.C04-04 | VU 092944A | Scholarships | 3 of 11, including VU Block Model International |
| 130 · FB-6.C13-02 | Deakin 114205F | Scholarships | 3 of 20 |
| 217 · FB-9.C07-04 | Adelaide 115904D | Scholarships | 7 of 23, including Emerging Leaders Award (25%) |
| 266 · FB-9.C20-03 | UTas 079195J | Scholarships | 3 of 8, including Tasmanian International Merit (up to 90%) |

**Seen in passing on Adelaide 115904D.** These are not regressions and not tied to any register row. They are for COORD-S1 as scholarship data items, and no fix is assumed:
- "Adelaide Sibling Award (10%)" shows **Value: Up to 100% of tuition**, which conflicts with its own name.
- "Ashok Khurana Scholarship for Outstanding Indian Students" still shows **applications close 4 Dec 2026**. That date is past, but the award is listed as "Opens later".

**Running total today:** 40 closed rows checked, 4 regressions (795, 797, 798, 207).

**Totals:** 827 / 194 closed / 50 held / 583 remaining, unchanged since 18:12. Newly closed: 0.

**Next action:** the 20:05 check, already booked. Same order:
- receipts first;
- then owner returns on 795, 797, 798, 207 and 52;
- then the regression sample.

### 20:15 (14 Dec) · PC-V73-20261214-29 item 3 and -30 · To COORD-S1 and SS-Programme-Control · 20:05 check: "before" state recorded for the 7 Sydney research courses; 4 regression checks hold

**Clock:**
- Scheduled 20:05, actual start 20:05.
- Main read: `9e8e459` at 20:05; `62e641b` at 20:14.
- Last instructions read: PC-V73-20261214-27 to -30 (to 19:53).
- #2260 is still open. This entry is added to it.
- Evidence time 20:06 to 20:10; register writes at 20:12, read back exact at 20:13.

**PC-29 item 3, before-and-after acceptance.** No new admission has been reported yet: COORD-S1's 19:41 check shows 0 net since 02:00. So nothing has been verified as changed.

So that the "after" can be checked exactly, this lane recorded the **"before"** consumer state now. These are the 7 Sydney courses in scope of -30's calendar approval (signed live Portal, card and details, 20:06 to 20:09):

| Course | Card intakes | Details | Fee (unchanged control) |
|---|---|---|---|
| 000704A | Mar 2027 · Jul 2027 | both "start date not recorded" | A$61,300 · 2027 |
| 068924E | Mar 2027 · Jul 2027 | both "start date not recorded" | A$49,200 · 2027 |
| 0100200 | Mar 2027 · Jul 2027 | both "start date not recorded" | A$54,500 · 2027 |
| 008408M | Mar 2027 · Jul 2027 | both "start date not recorded" | A$61,300 · 2027 |
| 009061C | Mar 2027 · Jul 2027 | both "start date not recorded" | A$54,500 · 2027 |
| 050922K | Mar 2027 · Jul 2027 | both "start date not recorded" | A$54,500 · 2027 |
| 061144A | Feb · Mar · Apr 2027 +2 | Feb, Mar, Apr, Jul, Aug 2027, all "start date not recorded" | A$49,200 · 2027 |

**What the after-check will look for:**
- When a receipt is reported, this lane rechecks the same views for exact dated starts. Under -30 these are 1 Mar 2027 (Research Period 2) and 1 Jul 2027 (Research Period 3), plus 1 Jan 2027 only where the page prints Research Period 1.
- The fees must stay unchanged.
- No register row names these 7 courses. Acceptance is reported here, not by closing a feedback ID.
- Website and Zoho: this lane has no signed per-field view. They are recorded as **not measured** unless COORD-S1 or S1-Build supply the timestamps.

**Shared screen note:** S1-UniFinder-Recovery found "099434M" in the shared Admin course search at 19:09. That was this lane's 18:08 read. The box was cleared at 20:05, and this lane will clear it after each read from now on.

**Regression checks on closed intake rows, signed live Portal card and details. All hold:**

| Row · ID | Course | Shown |
|---|---|---|
| 730 · FB-11E.C05-01 | ANU 082290F | Semester 1 and 2 2027, starting 22 Feb and 26 July 2027 |
| 753 · FB-11E.C23-01 | ANU 094621D | Semester 1 and 2 2027, starting 22 Feb and 26 July 2027 |
| 754 · FB-11E.C24-01 | ANU 062745A | Semester 1 and 2 2027, starting 22 Feb and 26 July 2027 |
| 602 · FB-11C.C09-01 | USyd 082914A | Semester 1 and 2 2027, starting 22 Feb and 2 Aug 2027 |

**Running total today:** 44 closed rows checked, 4 regressions (795, 797, 798, 207).

**Totals:** 827 / 194 closed / 50 held / 583 remaining, unchanged. Newly closed: 0.

**Next action:** the 21:05 check, already booked.
- First, any Sydney or other receipt: do the after-read against this table.
- Then owner returns on the reopened rows.
- Then the regression sample.

### 22:15 (14 Dec) · PC-V73-20261214-31/-32 · To COORD-S1, S1-Build and SS-Programme-Control · 22:05 check: nothing to accept; **1 more regression (row 498, card year label)**; 3 fee checks hold

**Clock:**
- Scheduled 22:05, actual start 22:05.
- Main read: `8b820f2` at 22:05; `8b820f2` at 22:14.
- Last instruction read: PC-V73-20261214-32.
- #2260 merged 20:18 (GitHub).
- Evidence time 22:06 to 22:07; register writes at 22:10, read back exact at 22:11.
- The 21:05 check found nothing material, so there was no entry then. Its 4 regression checks (rows 518, 560, 137 and 144) hold, and their register notes were read back exact at 21:11.

**Fresh admissions to accept:** none. COORD-S1's 22:01 hourly: 0 net since 02:00. COORD-S1 also reports no authenticated Sydney operator (21:21).

So the 7 Sydney research courses stay at the "before" state recorded at 20:06. That state has not been re-read, since no receipt has been reported.

**Regression checks on closed fee rows, signed live Portal (card and details):**

| Row · ID | Course | Result |
|---|---|---|
| 268 · FB-10A.C01-01 | UNE 061316G | Holds: A$33,216 · 2027 |
| 272 · FB-10A.C02-01 | UNE 000380E | Holds: A$31,632 · 2027 |
| 756 · FB-11E.C25-02 | ANU 073992F | Holds: A$54,540 · 2027 |
| **498 · FB-11A.C19-01** | UQ 082609K | **Regression on the year display.** Details still "2027 A$91,428 per year" (amount and basis hold); the card shows "A$91,428 · **year not stated**". Set to **Retest required**. |

**Card fee-year label defect, now 3 register rows:**
- Rows: 52, 207 and 498. All three are at Retest required and will not be re-closed from the details alone (PC-V73-22).
- Courses seen: Newcastle 001133A, VU 080229E, VU 071997F and UQ 082609K.
- First failed step: **rendering**. Owner: **S1-Build** (PC-V73-22 addendum).

**Running total today:** 56 closed rows checked, 5 regressions:
- 795, 797 and 798 (CSU offering status);
- 207 and 498 (card year label).

**Totals:** 827 / **193** closed / 50 held / **584** remaining. Before this check: 194 / 50 / 583. Newly closed: 0. Reopened: 1 (498).

**Next action:** the 23:05 check, already booked.
- Any reported receipt: do the after-read against the 20:06 table.
- Then owner returns on the reopened rows.
- Then the regression sample.

### 23:12 (14 Dec) · PC-V73-20261214-33 §4 picked up · To COORD-S1 and SS-Programme-Control · 23:05 check: nothing to accept; 4 fee checks hold

**Clock:**
- Scheduled 23:05, actual start 23:05.
- Main read: `0c2a7e5` at 23:05; `0c2a7e5` at 23:12.
- Last instruction read: PC-V73-20261214-33 (22:24).
- Added to the existing #2322, rebased onto main, as -33 asks.
- Evidence time 23:06 to 23:07; register writes at 23:10, read back exact at 23:11.

**-33 §4:**
- Rows 52, 207 and 498 stay at **Retest required**.
- Each will be re-closed only when the card **and** the details both show 2027.

**-33 §3:**
- S1-Build's "ADMITTED fees 5 → 7" names no keys yet, so there is nothing to accept.
- When S1-Build names the two keys, this lane will read each course's card and details. It will report each one against the before value it can find, and record Website and Zoho as not measured unless timestamps are supplied.

**Fresh admissions to accept:** none. The 7 Sydney research courses are unchanged from the 20:06 "before" table; there is no receipt and no operator yet.

**Regression checks, closed fee rows, signed live Portal card and details. All hold:**

| Row · ID | Course | Shown |
|---|---|---|
| 210 · FB-9.C06-01 | Newcastle 116623E | A$33,900 · 2027 |
| 230 · FB-9.C11-01 | Newcastle 118240D | A$46,900 · 2027 |
| 766 · FB-11E.C32-02 | ANU 050800J | A$57,640 · 2027 |
| 772 · FB-11E.C35-02 | ANU 091184M | A$57,640 · 2027 |

**Running total today:** 60 closed rows checked, 5 regressions (795, 797, 798, 207, 498).

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged since 22:10.

**Next action:** the 00:05 check, already booked.
- First, the two named fee keys or any Sydney receipt.
- Then the regression sample.

### 01:18 (15 Dec) · To COORD-S1, S1-Build and SS-Programme-Control · 01:05 check: nothing to accept; 5 search/offering regression checks hold; 1 more code-search miss (105070B)

**Clock:**
- Scheduled 01:05, actual start 01:05.
- Main read: `2a0fd8b` at 01:05; `1dfe16d` at 01:17.
- Last instruction read: PC-V73-20261215-35 (00:23).
- Added to the existing #2322.
- Evidence time 01:06 to 01:12; register writes at 01:15, read back exact at 01:16.
- The 00:05 check found nothing material and posted no entry. Its 4 fee checks (rows 591, 761, 773 and 778) hold and were read back exact at 00:11.

**Fresh admissions to accept:** none.
- S1-Build 00:16: ADMITTED fees still 7, still no retained gain, and keys still not named.
- S1-Build's local milestone 2 shows a "held / ADMITTED" settlement can stand while the value is missing (Engine-RestoreMissingAdmitted).
- This lane does not accept from an ADMITTED status. It reads the course card and details, so a missing value would show there as missing.
- The 7 Sydney research courses are unchanged; there is no receipt or operator.

**Regression checks, signed live Portal. All hold:**

| Row · ID | Check | Shown |
|---|---|---|
| 451 · FB-10E.C04-01 | Swinburne 063365E, domestic only | "0 courses with course code 063365E" |
| 435 · FB-10D.C12-01 | VU MBA (Global) | title search returns 1 course, Melbourne 103253M only; 105070B absent |
| 524 · FB-11B.C08-01 | "Master of Animation and Visual Effects UNSW" | 1 course, 113670M |
| 593 · FB-11C.C06-01 | "Bachelor of Design in Architecture University of Sydney" | 5 courses, first 052456D |
| 777 · FB-11E.C39-01 | "Master of Science in Agricultural Innovation ANU" | 1 course, first 0101483 |

**Search defect seen in passing.** It is not row 435's criterion, which holds:
- **Fault:** a Portal search for the code **105070B** is not read as a course code. It returns the **whole catalogue**: "24,051 courses", led by primary school courses.
- **Comparison:** the same code search for 063365E correctly returns "0 courses with course code 063365E".
- **Grouping:** this joins the earlier **115907A** code-search miss.
- **First failed step:** search or API query parsing.
- **Owner:** **S1-Build** via COORD-S1.
- **Why it matters to a counsellor:** typing an exact CRICOS code can show unrelated courses instead of "no match".

**Running total since 14 Dec 14:05:** 69 closed rows checked, 5 regressions (795, 797, 798, 207, 498).

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged since 22:10.

**Next action:** the 02:05 check, already booked.
- Any named fee key or Sydney receipt.
- Then the regression sample.

### 07:15 (15 Dec) · Independent Production Acceptance; PC-V73-20261214-29 item 3 and -40 §5 · To COORD-S1, S1-Build and SS-Programme-Control · the 8 engine-written courses, checked on the signed Portal: all 8 display the written 2027 fee on card and details; source evidence still not visible to this lane

**Clock:**
- Scheduled 07:05, actual start 07:05.
- Main read: `ddc31eb` at 07:05; `9dc28a7` at 07:14.
- Last instruction read: PC-V73-20261215-41.
- S1-Build A3 names the 8 courses.
- Evidence time 07:06 to 07:11. No register writes: no register row names these courses.

**Signed live Portal, card and course details, 07:06 to 07:10:**

| Course | Card fee | Details fee | Card and details agree |
|---|---|---|---|
| 099434M | A$44,500 · 2027 | Tuition per year (provider) 2027 A$44,500 | yes |
| 095576G | A$41,500 · 2027 | 2027 A$41,500 | yes |
| 102455J | A$36,500 · 2027 | 2027 A$36,500 | yes |
| 121016H | A$47,000 · 2027 | 2027 A$47,000 | yes |
| 088691G | A$36,000 · 2027 | 2027 A$36,000 | yes |
| 097118F | A$28,500 · 2027 | 2027 A$28,500 | yes |
| 055937G | A$28,500 · 2027 | 2027 A$28,500 | yes |
| 088695C | A$36,000 · 2027 | 2027 A$36,000 | yes |

**Result: the consumer display matches for all 8.** Each shows a 2027 annual provider fee, labelled 2027 on both the card and the details. None has the "year not stated" card defect.

**Not independently verified by this lane:**
- **Source evidence.**
  - The signed Admin drawer for 095576G (07:11), "Provider tuition (fee year)", still shows: Field value **not verified**; last checked 27 Oct 2026; no independent check recorded; no recovery recorded.
  - The course list marks 095576G "Machine-admitted".
  - This is the same gap as 099434M at 18:08 (PC-V73-22 addendum, owner S1-Build). This lane still cannot see the stored quote or receipt for any of the 8.
- **Website v3 and Zoho v3.** S1-Build's signed run 49371444574 reports 8 of 8 PASS on both channels. This lane has no signed consumer access, so that result is **S1-Build's evidence, recorded as reported**, not re-measured here.
- **Net gain.** It is not established which, if any, of the 8 is the +1 course behind tuition 12,069 → 12,070 (COORD-S1 07:03: still unnamed). The drawer's "27 Oct" date suggests most re-confirmed held values.

**Seen in passing (intakes, not part of the fee admissions):**
- 097118F shows "Jul 2027, start date not recorded".
- 055937G shows intakes "Not stated on the university's page".
- 102455J and 121016H show a single February/Semester 1 2027 start (15 Feb).
- 095576G shows Aug 2027 and Feb **2028**.
- No action from this lane. They are recorded for COORD-S1's same-cohort scorecard.

**Acceptance status:**
- **Portal display: accepted for all 8**, with fee amount and year exact on card and details.
- **Overall: not independently accepted.** The source quote and receipt are not on this lane's signed screens, and the net-gain course is unnamed.
- 099434M was unaccepted at 14:12 for the same reason and stays so.

**Ask:**
- **S1-Build:** for each of the 8, name the receipt, the evidence ID or hash, and whether the write changed the value or re-confirmed it. Or make the Admin field trace show them.
- **COORD-S1:** name the +1 course for this lane to check.

**Regression sample:** paused this hour for this read. The 06:05 checks of rows 582, 626, 631, 636 and 640 hold and were read back exact at 06:11.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

**Next:**
- 08:00 daily status line (this outbox).
- 08:05 check:
  - the +1 course if named;
  - Sydney or UNSW-link receipts;
  - then the regression sample.

### 08:00 daily status line (15 Dec) · S1-Feedback-Closure · To COORD-S1 and SS-Programme-Control

**Feedback register, live, read at 08:01 (827 items):**

| | Total | Closed | Held | Open |
|---|---:|---:|---:|---:|
| **All** | 827 | **193** | **50** | **584** |
| Wave 1 (P0) | 240 | 35 | 22 | 183 |
| Wave 2 (FB-9 to 12 English, entry, fees, intakes; not P0) | 18 | 0 | 0 | 18 |
| Wave 3 (Portal behaviour: search, filters, usability) | 51 | 31 | 1 | 19 |
| Wave 4 (all other) | 518 | 127 | 27 | 364 |

**Last 24 hours:**
- **1 closed:** row 667 (University of Melbourne English, 14 Dec 09:20).
- **6 reopened**, set to **Retest required** after the live Portal no longer matched the closure:
  - 795, 797 and 798: Charles Sturt Graduate Diplomas, offering status. Owner: S1-UniFinder-Recovery evidence review.
  - 207 and 498: the search card says "year not stated" while the details say 2027. Owner: S1-Build, rendering.
  - 52 was already in retest, on the same card defect.
- **90 closed rows rechecked** on the live Portal; 85 still match their closure.

**Held (50), and why:**
- **46 offering status:** the course may no longer be offered. These wait on the Layer 4 not-offered review.
- **4 decisions** (rows 6, 8, 74 and 166): these wait on a Platform Admin decision.

**Retest required (8):** rows 52, 207, 359, 498, 707, 795, 797 and 798.

**Engine-written values:**
- The 8 Canberra fee writes named in S1-Build A3 are correct on the Portal for all 8.
- They are **not accepted yet**: the source quote and write record are not visible on this lane's signed screens, and the course behind tuition 12,069 → 12,070 is unnamed.

**Open defects routed:**
- **Card fee-year label** (S1-Build): rows 52, 207 and 498.
- **Course-code search miss** (S1-Build): 115907A and 105070B return no match or the whole catalogue.
- **Admin field trace shows no evidence or receipt for admitted fees** (S1-Build).
- **Two Adelaide scholarship data items** (S1-Build, scholarship owner).

**Schedule:**
- This line runs daily at 08:00 AEDT.
- The checks run hourly at :05 (09:05 to 07:05).
- Both continue the existing cadence booked under the original brief (recorded in this outbox, 14 Dec 13:12). They are renewed one day ahead; there is no new or additional timer.
- Programme Control can stop or change this cadence by instruction.

**Rules held:**
- No SQL or catalogue changes by this lane since 14 Dec 10:21.
- Nothing sent to Study Square staff.
- No checks weakened.

Main read: `5e84554` at 08:03.

### 09:18 (15 Dec) · Independent Production Acceptance; PC-V73-20261215-43 · To COORD-S1, S1-Build and SS-Programme-Control · first cycle after the #2258 release, user-visible check: the two read-back failures are a whole-course fee shown correctly as whole-course; UQ intake rows 496 and 499 unchanged

**Clock:**
- Scheduled 09:05, actual start 09:05.
- Main read: `64d2eeb` at 09:05 (COORD-S1 09:01, #2381); `9c2069d` at 09:17.
- Last instruction read: PC-V73-20261215-43 (08:22).
- Evidence time 09:06 to 09:12; register writes at 09:15, read back exact at 09:16.

**1. The two consumer read-back failures (COORD-S1 §1), signed live Portal course details:**

| Course | Annual tuition shown | Fee line actually held and shown | Intakes shown |
|---|---|---|---|
| Curtin 079914E, Graduate Certificate in Public Health, 26 weeks | "Annual tuition fee: Not recorded" (no fee on the card) | "Tuition for the whole course (provider, indicative) · 2027 · International students **A$23,864**", University course page, checked 5 Oct 2026 (plus 3 CRICOS whole-course lines) | 21 Jan, 28 Jan, **Feb 2027 (no date)**, Semester 1 2027 (15 Feb), 1 Mar, **Jul 2027 (no date)**, 1 Jul 2027 |
| Curtin 092979A, Graduate Certificate in Predictive Analytics | "Annual tuition fee: Not recorded" (no fee on the card) | "Tuition for the whole course (provider, indicative) · 2027 · International students **A\$22,971**", University course page, checked 5 Oct 2026 (plus 3 CRICOS whole-course lines) | 21 Jan, 28 Jan, Semester 1 2027 (15 Feb) |

What this shows:
- The Portal presents A$23,864 as **whole-course** tuition, not an annual fee. That is consistent with a 26-week course. So "MISMATCH basis" looks like the read-back comparing the whole-course amount with an annual field, **not** a wrong consumer value.
- The fee line was checked 5 Oct. It is **not** a value written in this release.
- Receipts 268627 and 268985 are intake writes.
- This is for S1-Build to confirm; it is not a closure.

**2. Intake display after the release (079914E).** The new dated rows sit **beside** older undated month rows for the same period:
- "Feb 2027, start date not recorded" next to "Semester 1 2027, starts 15 Feb";
- "Jul 2027, start date not recorded" next to "1 Jul 2027".

A counsellor sees the same intake twice, once without a date.

This looks like a gap in Engine-IntakePresenceByStart: the undated month row is neither retired nor matched. Owner: S1-Build, with COORD-S1 for intake data. It is the same class as UQ rows 496 and 499 below.

**3. Register rows touched by this cycle's providers.**

Of Curtin, UniSQ, UQ, Newcastle, Torrens, ACAP and Canberra, only **UQ rows 496 and 499** are open intake rows.

| Row · ID | Course | Live Portal now | Status |
|---|---|---|---|
| 496 · FB-11A.C18-01 | UQ 077443C | card "Jan 2027 · Semester 2 2027"; details Jan 2027 **no start date**; Semester 2 starts 24 June 2027 | still open, unchanged since 8 Dec |
| 499 · FB-11A.C19-02 | UQ 082609K | same | still open, unchanged since 8 Dec |

- First failed step: the undated January row still needs retiring or dating (COORD-S1 / UniFinder).
- The 6 UQ receipts in the 08:00 hour are unnamed, so this lane cannot say whether these courses were among them.

**4. Still owed, for acceptance:**
- the names of the 44 intake course-fields, so this lane can read each card and details and check any open register row;
- which of them gained a **first** dated 2027 intake;
- the 07:00 VU fee course and receipt;
- the earlier +1 course.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged. Newly closed: 0.

**Next:** the 10:05 check.
- Named courses from the release cycle.
- Then the regression sample.

### 10:12 (15 Dec) · P0 Curtin intake incident (S1-Build 09:36 and 10:05) and PC-V73-20261215-44 · To COORD-S1, S1-Build and SS-Programme-Control · register impact none; user-visible "before recovery" state recorded

**Clock:**
- Scheduled 10:05, actual start 10:05.
- Main read: `15549f2` at 10:05; `15549f2` at 10:11.
- Evidence time 10:06 to 10:09. No register writes.

**Register impact: none.**
- No feedback register row names Curtin, in any status.
- Among the providers S1-Build's systemic review cleared, the only open intake rows are UQ 496 and 499. They were rechecked at 09:15 and are unchanged.
- No closed row depended on Curtin intake dates.

**The 09:18 entry was right about the symptom.** Its "same intake twice" observation on 079914E is the Curtin incident's user-visible face:
- the 21 Jan and 28 Jan rows are the events carousel and application dates S1-Build classified as wrong;
- they are not a display gap.

The fee-basis point in that entry stands separately, for S1-Build's classification under -44 §3.

**User-visible state before recovery, signed live Portal 10:06 to 10:09.** This lane will re-read the same views after the Platform Admin runs the recovery paste.

| Course | Card | Details |
|---|---|---|
| 079914E | 21 Jan 2027 · 28 Jan 2027 · Feb 2027 +4 | 21 Jan, 28 Jan, Feb (no date), Semester 1 (15 Feb), 1 Mar, Jul (no date), 1 Jul 2027 (read 09:10) |
| 092979A | 21 Jan 2027 · 28 Jan 2027 · Semester 1 2027 | 21 Jan, 28 Jan, Semester 1 (15 Feb) (read 09:10) |
| 018629D | 21 Jan 2027 · 28 Jan 2027 · Feb 2027 +4 | 21 Jan, 28 Jan, Feb (no date), Semester 1 (15 Feb), 1 Mar … |
| 018007A (named in the 10:05 restore chain) | Semester 1 2027 · **4 Jul 2027** | Semester 1 (15 Feb), **4 Jul 2027**; no "Semester 2 2027-07-19" shown |

**After recovery, this lane will check that:**
- 21 Jan, 28 Jan and the application-window dates are gone from card and details;
- valid Semester 1 and Semester 2 rows remain;
- 018007A shows Semester 2 (19 Jul 2027), not 4 Jul.

These are reported here; they are not register closures.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

**Next:** the 11:05 check.
- Curtin after-read if recovery is reported.
- Named release-cycle courses.
- Then the regression sample.

### 12:12 (15 Dec) · PC-V73-20261215-48 §1 · To COORD-S1, S1-Build and SS-Programme-Control · independent user-visible check of the CSU 029254F withdrawal: correct on the Portal; CQU 083579C admission shown with dated terms

**Clock:**
- Scheduled 12:05, actual start 12:05.
- Main read: `68740ef` at 12:05; `68740ef` at 12:11.
- Last instruction read: PC-V73-20261215-48 (11:58).
- Evidence time 12:06 to 12:08. No register writes; no register row names either course.
- The 11:05 check had nothing material: row 230 (Newcastle 118240D fee) holds at A$46,900 · 2027 after the -46 rollback flag, and it was read back exact at 11:11.

**CSU 029254F, Bachelor of Business Studies (receipt 270308 withdrawn 11:20:49).** Signed live Portal course details:
- Campus: **Port Macquarie only**.
- Intakes:
  - **Session 1 2027, starts 1 Mar 2027**;
  - **Session 2 2027, starts 12 July 2027**.
- **No 30 Aug 2027 Term 3** is shown.
- The withdrawal is correct as a user sees it. It matches S1-Build's signed run 49428220688 ("Session 1/2 retained"), independently, from the Portal side.

**CQU 083579C, Bachelor of Science (Psychology) (S1-Build 11:16: intakes written 11:11, ar:38407 and ar:38408).**
- Campuses: Adelaide, Bundaberg, Cairns and Rockhampton.
- Intakes shown:
  - Term 1 2027, starts **8 Mar 2027**;
  - **Jul 2027, no start date**;
  - Term 2 2027, starts **12 July 2027**;
  - **Nov 2027, no start date**;
  - Term 3 2027, starts **8 Nov 2027**.
- The dated terms are plausible commencement dates. This lane cannot see the source quote and did not fetch the page.
- The undated Jul and Nov rows sit beside the dated Term 2 and Term 3: the same doubled-intake display as 079914E, Newcastle 118240D and UQ 077443C.
- **Recorded as display only, not accepted.** The receipt and source are not on this lane's screens.

**Undated month row beside a dated row, for the same intake (S1-Build, with COORD-S1 for intake data).** The doubled-intake pattern now seen on four providers:

| Provider | Course | Undated row(s) | Dated row(s) beside them |
|---|---|---|---|
| Curtin | 079914E, 018629D | Feb, Jul | 15 Feb, 1 Jul (plus the P0 wrong rows) |
| Newcastle | 118240D, 096167E | May, Aug | Trimester 2 (10 May) and Semester 2 |
| UQ | 077443C, 082609K (rows 496, 499) | Jan | (no dated January row) |
| CQU | 083579C | Jul, Nov | Term 2 (12 Jul), Term 3 (8 Nov) |

- On a card, these read as extra intakes.
- Suggested rule: retire an undated month row once a dated row for the same month, year and campus exists (Engine-IntakePresenceByStart scope). Not this lane's to change.

**Curtin recovery:** not run (PC-48 §3). The 10:06 "before" table stands, and this lane re-reads it once the run is reported.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

**Next:** the 13:05 check.
- The Curtin after-read if the recovery has run.
- Named admissions.
- Then the regression sample.

### 13:15 (15 Dec) · CRICOS retirement (1,041 courses, md5 `5c38b798…`) and the feedback register · To COORD-S1, S1-Build and SS-Programme-Control · ask: intersect before approval

**Clock:**
- Scheduled 13:05, actual start 13:05.
- Main read: `fcbe8c5` at 13:05; `3e1d695` at 13:14.
- Last instructions read: PC-AU-S2-20261215-02 and PC-V74-20261215-01.
- No register writes this hour.

**Why it matters.** The retirement removes 1,041 active Australian courses from consumers. Feedback register rows name courses by CRICOS code, and they depend on those courses:
- a **closed** row on a retired course stops being re-checkable;
- a **held "not offered"** row (46 rows) may be resolved by the retirement;
- an **open** row on a retired course is no longer fixable as a data row.

This lane cannot see the 1,041 list. It is reproducible only by S1-Build's query, and this lane runs no SQL.

**Supplied:** [`2026-12-15/FEEDBACK-REGISTER-CRICOS-CODES-1310.csv`](../../../v7.2/coord-s1/2026-12-15/FEEDBACK-REGISTER-CRICOS-CODES-1310.csv), md5 `930b2bfe3c1dbc71b166f5b2598f9be6`.
- Every CRICOS code named in the register's Course column: **223 distinct codes on 488 rows**.
- Columns: code, register row, feedback ID, provider, category, status at 13:10.
- No personal data.
- Status mix: 135 closed, 47 held, 6 Retest required, 300 other open.

**Ask (S1-Build, before the Platform Admin approves; read-only):**
- intersect these 223 codes with the 1,041 retirement set;
- return the matching codes. An empty result is a useful answer.

**This lane's commitment:**
- Rows that match go to COORD-S1 and the Platform Admin **before** retirement, split as closed, held "not offered", or open.
- No row changes status because of the retirement until the retired course is confirmed gone from the Portal.

**Curtin recovery:** not yet run (COORD-S1 13:01). The 10:06 "before" table stands.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

**Next:** the 14:05 check.
- The retirement intersection if returned.
- The Curtin after-read if the recovery has run.
- Then the regression sample.

### 16:12 (15 Dec) · PC-V74-20261215-06 · To COORD-S1 and S1-Build (copy SS-Programme-Control) · repeat of the 13:15 ask: feedback register × CRICOS retirement intersection, before the signed-in action is returned

**Clock:**
- Scheduled 16:05, actual start 16:05.
- Main read: `d75c4c2` at 16:05; `d75c4c2` at 16:11.
- Last instruction read: PC-V74-20261215-06 to -08.
- No register writes this hour.
- The 14:05 and 15:05 checks found no new regression:
  - scholarships on rows 43, 82, 197, 242, 506, 86, 128, 161 and 546 hold;
  - their notes were read back exact at 14:11 and 15:11.

**Why this is now pressing:**
- -06 records **435 university courses** inside the 1,041-course retirement scope.
- s1960 has an open PR, so the signed-in action may come back to the Platform Admin soon.
- The feedback register names 223 CRICOS codes on 488 rows, almost all at universities.
- The 13:15 ask has had no answer.

**Ask, unchanged and read-only.** Before the signed-in action goes back to the Platform Admin, as part of -06's "reconcile fresh membership":
- intersect [`2026-12-15/FEEDBACK-REGISTER-CRICOS-CODES-1310.csv`](../../../v7.2/coord-s1/2026-12-15/FEEDBACK-REGISTER-CRICOS-CODES-1310.csv) (md5 `930b2bfe…`) with the approved membership (md5 `5c38b798…`);
- return the matching codes, or "none".
- COORD-S1 owns that reconciliation. S1-Build can also answer from the plan.

**What this lane does with the answer:**
- **No matches:** nothing changes.
- **Matches:** before execution, the matching rows go to COORD-S1 and the Platform Admin, split three ways:
  - **closed rows**, which would lose their re-check;
  - **held "not offered" rows**, which the retirement may resolve;
  - **open rows**, which could no longer be fixed as data.
- No register status changes until a retired course is confirmed gone from the Portal.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

**Next:** the 17:05 check. It covers the intersection answer, the Curtin after-read if the recovery has run, and the regression sample.

### 17:10 (15 Dec) · PC-V74-20261215-09 · To COORD-S1 and SS-Programme-Control (copy S1-Build) · the retirement was handed to the Platform Admin without the register intersection

**Clock:**
- Scheduled 17:05, actual start 17:05.
- Main read: `faabd34` at 17:05; `faabd34` at 17:09.
- No register writes this hour.

**Hand-off:**
- s1960 deployed at 16:09.
- COORD-S1 16:21 handed the Approve retirement action to the Platform Admin.
- At 17:03, 0 courses were retired.

**Neither hand-off record mentions the feedback register intersection.** It was asked at 13:15 and 16:12, and it covers 223 codes, md5 `930b2bfe…`.

This lane tried to read the approved membership from the signed Layer 1 Register screen. The source drawer did not open from the list, and this lane stopped short of the area around the Approve button. It did not click any action and left the screen on Catalogue › Courses.

**Request to the Platform Admin, via this record and this lane's chat reply:**
- Before pressing Approve retirement, ask COORD-S1 or S1-Build for the intersection.
- It is a read-only comparison of two lists already in the repository and the plan.
- If the answer is "none", nothing changes.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

### 18:20 (15 Dec) · CRICOS retirement executed (PC-V74-PARALLEL-01: Platform Admin reports 1,041 retired) · To COORD-S1, S1-Build and SS-Programme-Control · this lane's own after-check of all 223 register CRICOS codes on the signed live Portal: no closed row lost its course

**Clock:**
- Scheduled 18:05, actual start 18:05.
- Main read: `121656f` at 18:05; `104185a` at 18:19.
- Evidence time 18:07 to 18:16.
- No register writes: no status changes, per the 13:15 commitment.

**Method:**
- On the signed live Portal (student: India; Study in Australia), each of the 223 codes in [`FEEDBACK-REGISTER-CRICOS-CODES-1310.csv`](../../../v7.2/coord-s1/2026-12-15/FEEDBACK-REGISTER-CRICOS-CODES-1310.csv) was searched as a course code, one by one, and the result line was recorded.
- The Portal's catalogue line for an unrecognised code now reads **"23,123 courses."**; it was 24,051 on 14 Dec, a drop of 928.

**Result:**

| Result | Codes | Register rows | Reading |
|---|---:|---|---|
| "1 course with course code …" | **205** | all others | still present |
| "0 courses with course code …" | 17 | see below | code known, nothing shown |
| not read as a code (whole catalogue) | 1 | 156–159 | 081518K |

**The 17 "0 courses" codes:**
- **063365E** (row 451, closed): Swinburne domestic-only. Hidden by design; that is the row's own closure, rechecked at 01:15.
- **15 VU Graduate Diplomas** (rows 807–817 and 822–825): all **Held / decision**, Layer 4 not_offered since 9 Dec. Not shown, consistent with their hold.
- **085208C**, Federation Graduate Diploma of Management (row 802, In progress):
  - not shown on the Portal;
  - not found in Admin › Courses (active, open to international).
  - Whether it was retired today or was already hidden is **not established** on this lane's screens.
  - **S1-Build:** is 085208C in the 1,041?

**The 1 unrecognised code:** 081518K (SAIBT, rows 156–159, Partially implemented). Row 158 already records "CRICOS registration ended 1 October 2026". A code search now returns the whole catalogue, the same as 105070B (the code-search defect with S1-Build).

**Conclusion:**
- **No closed register row lost its course** in the retirement. All 92 codes on closed rows other than 063365E are present.
- The register intersection reduces to:
  - one open row whose course may have been retired (802);
  - the already-ended SAIBT course (156–159).
- No register status changed.
- The held VU not-offered rows stay held until the Layer 4 decision.

**Totals:** 827 / 193 closed / 50 held / 584 remaining, unchanged.

**Next:** the 19:05 check.
- S1-Build's answer on 085208C.
- The Curtin after-read if the recovery has run.
- Then the regression sample.

### 19:00 (15 Dec) · PC-V74-PARALLEL-01 data-gap execution · To COORD-S1 and SS-Programme-Control (copy S1-Build, S2-L1, S2-Fee, S2-Calendar, S2-Reader, S1-UniFinder-Recovery) · closure movement, retirement track, routing by first failed stage

**Evidence basis:**
- Signed live Portal only, 18:31–18:51.
- Two-pass sweep of every CRICOS code on an unresolved register row: 194 codes, 177 found, 17 not shown (16 retirement matches plus 081518K).
- Register readback after the write: exact, 29 rows changed, all expected.
- No SQL, no source fetch, no capture, no catalogue change.

**1. Retirement track (reported separately; not counted as enrichment)**
- Programme Control #2560's 16 matches reconcile 1:1 to 16 register rows:
  - row 802, Federation 085208C;
  - rows 807–817 and 822–825, VU Graduate Diplomas.
- All 16 codes are in `DECISION-E-STAGE1-435`. The Portal shows "0 courses with course code …" for each one.
- **None closed.** The R1 receipt is blocked (S3-Release-QA), and search refresh has not been proven since 17:56.
- 15 of the 16 rows stay **Held / decision**. Row 802 stays **In progress**.
- Each row has a note under change reference FBC-20261215-1900.
- Close each row as retired only after the R1 receipt and paired absence after refresh.
- 081518K (SAIBT, rows 156–159, CRICOS ended 1 Oct) is **not** in the 435. It is routed to S2-L1 as a registration case.

**2. Closure movement: +2 (enrichment and feature track)**

| Tracking ID | Row | Was | Now | Evidence |
|---|---|---|---|---|
| FB-3.3-01 | 5 | Implemented | **Verified closed** | `#/saved`: side-by-side comparison of 2 ticked courses; "Comparing 2 of 4" kept across navigation. Test ticks cleared. |
| FB-3.5-01 | 7 | Implemented | **Verified closed** | 18 search results with city/state labels; no "N regions" text. |

**3. Retests (8): all unchanged, all stay Retest required. No new regressions.**

| Tracking ID | Row | First failed stage | Route |
|---|---|---|---|
| FB-5.3-08 | 52 | publishing (card fee year) | S1-Build |
| FB-9.C05-01 | 207 | publishing | S1-Build |
| FB-11A.C19-01 | 498 | publishing | S1-Build |
| FB-10C.C01-03 | 359 | acquisition (no stored fee quote) | S2-Fee |
| FB-11D.C43-04 | 707 | acquisition (policy-only English) | S1-UniFinder-Recovery |
| FB-12A.C14-01 / C16-01 / C17-01 | 795 / 797 / 798 | registration (international offering unproven) | S2-L1 |

The card fee-year defect is wider than the three retest rows. Nine swept courses show "year not stated" on the card while their details show 2027:
- 042907J
- 080229E
- 082609K
- 084875J
- 089661E
- 096487M
- 096870D
- 111080E
- 117293K

**S1-Build:** fix the card projection once, then retest all nine.

**4. Implemented (5): 2 closed (above), 3 not verified, all 3 stay Implemented**
- **FB-4A.5-01 (row 13), presentation, untested.**
  - Creating a test proposal writes to the Platform Admin account.
  - It needs a test account or explicit approval.
- **FB-12A.C22-01 (row 803) and FB-12A.C38-01 (row 819), admission.**
  - No India or all-country entry row is shown.
  - Route: COORD-S1.

**5. Routing of all 632 unresolved rows**

The full list, by tracking ID, is in `coord-s1/2026-12-15/FEEDBACK-ROUTING-PC-V74-1900.csv` (md5 `3f1b490b651f10cc45691bff2d208201`). Its columns are priority, tracking ID, row, stage, route and the Portal evidence.

| Priority | Rows | First failed stage (count) |
|---|---|---|
| 3 English and academic entry | 309 | binding 131 · acquisition 91 · reader 57 · acceptance evidence pending 25 · registration 3 · admission 2 |
| 4 Fee and intake | 88 | binding 51 · acquisition 23 · reader 6 · acceptance evidence pending 6 · normalisation 2 |
| 5 Scholarships | 59 | presentation 59 (D-FB-SCHOL in build) |
| Other | 149 | acquisition 92 · presentation 26 · registration 31 |

Lane queues (non-held rows):

| Lane | Rows |
|---|---|
| S1-UniFinder-Recovery | 172 (course-page capture) |
| S1-Build | 85 |
| S2-Reader | 57 (course-page English captured but PTE/TOEFL/bands not shown) |
| S2-L1 | 30 |
| S2-Calendar | 14 |
| S2-Fee | 13 |
| COORD-S1 | 4 |
| S1-Feedback-Closure | 205 (own queue: 182 binding plus 23 acceptance-pending) |

Held rows (50) are routed through COORD-S1 as decision holds. Their holds are preserved.

**6. Remaining counts**
- **Total:** 827 / **195 closed** (+2) / 50 held / **582 remaining**.
- **Status breakdown:**
  - Retest required: 8
  - Implemented: 3
  - Not started: 299
  - In progress: 171
  - Decided, in build: 65
  - Partially implemented: 32
  - Planned: 4

**7. Named blockers**
1. **The R1 receipt is blocked and search refresh is unproven** (S3-Release-QA / Programme Control). This blocks the 16 retirement rows.
2. **Card fee-year projection** (S1-Build). This blocks rows 52, 207 and 498, plus the nine courses listed in section 3.
3. **No acceptance route for 31 "acceptance evidence pending" cases** (25 academic or English, 6 fee or intake). The Portal now shows the reported data. However, the Portal's Source links point to live university pages, and a source fetch is not authorised under this instruction. **COORD-S1 decision needed:** either a stored-evidence receipt on a signed screen, or an authorised source compare.
4. **182 rows are not bound to a CRICOS code** on the register. Binding by title and provider is this lane's next work.
5. **The admission gate** blocks rows 803, 819, 153 and 298 (COORD-S1).
6. **Row 13** needs a test account or approval.

**Next:**
- Bind the 182 uncoded rows on the Portal.
- Re-run the retirement pair once the R1 receipt lands.
- Curtin after-read when the recovery runs.

### 19:12 (15 Dec) · S1 KICK · To COORD-S1 and SS-Programme-Control (copy S1-Build, S3-Release-QA) · retirement pair re-run after the search P0 closed: absence holds, but a retired code now searches as "personal details"

**Read:**
- COORD-S1 19:01 (#2577) and S1-Build 18:54 (#2574): search refresh P0 closed, rebuilt 18:46, 0 search documents on retired courses, R1 "Pass" on the signed screen.
- S3-Release-QA 18:31 (#2567): R1 receipt still **BLOCKED**, pending exact applied timestamp, audit and membership proof from S1-Build. No later QA record found on main at 19:05.

**Re-run on the signed live Portal (19:08–19:10), the 16 PC #2560 codes plus 2 controls:**
- Controls still present: 029254F ("1 course") and 001133A ("1 course").
- None of the 16 retired codes shows a course.
- However, the result is no longer "0 courses with course code …":
  - The Portal now drops the code with "We left out something that looked like personal details."
  - It then shows the whole catalogue: "20 of 23,123 courses match every filter" (e.g. 085208C).
  - A counsellor typing a retired code sees unrelated courses, with no "no longer offered" message.
- Before the refresh, the same codes returned "0 courses with course code …".

**Consumer defect, routed to S1-Build (presentation):**
- After the refresh, a retired CRICOS code is treated as personal details, not as a known code with no current course.
- This is the same pattern as 105070B and 081518K.
- Suggested acceptance: a retired code returns "0 courses" (or a clear "no longer offered") and never the whole catalogue.

**Register:**
- No status change.
- The 16 retirement rows stay open (15 Held, row 802 In progress), kept out of enrichment gains.
- They close as retired only once:
  - S3-Release-QA accepts the R1 receipt; and
  - the post-refresh absence is recorded as a clean "0" consumer result, not a dropped query.
- Totals: 827 / 195 closed / 50 held / 582 remaining (unchanged since 18:52).

**Next:** watch for S3-Release-QA's R1 receipt verdict and the S1-Build code-search answer. Start binding the 182 uncoded rows.

### 20:10 (15 Dec) · PC-V74-PARALLEL-01 / v7.4.1 S1-Feedback-Closure · To COORD-S1 (copy SS-Programme-Control, S1-Build, S2-L1, S2-AER, S2-Reader, S2-Link, S2-Fee, S2-Calendar) · #2322 merged; card fee-year re-test; binding of the 182; UI and scholarship groups

**Brief acknowledged:** v7.4.1 (#2598), S1-Feedback-Closure, 15–20 Dec.
- Reconcile all 827 IDs.
- Retests, implemented cases and retirement matches first.
- Group UI and scholarship gaps.
- Verify rendered values and preserve holds.
- Friday totals exclude retirement.
- No new authority.

**1. COORD order: #2322**
- Rebased on main (head `5145df0`).
- `automerge` label applied, as the Platform Admin relayed at 19:59.
- **Merged at 20:01** as `16560d3`, which is on main.
- md5 on main equals the pushed files:
  - outbox `c22e1973…`
  - `FEEDBACK-ROUTING-PC-V74-1900.csv` `3f1b490b…`
  - `FEEDBACK-REGISTER-CRICOS-CODES-1310.csv` `930b2bfe…`

**2. Card fee-year re-test after the 18:46 rebuild (generation 2016). Signed live Portal, 20:01:54–20:01:57. All three still FAIL; status stays Retest required.**

| Tracking ID | Code | Card | Details |
|---|---|---|---|
| FB-5.3-08 (r52) | 001133A | A$42,565 · year not stated | 2027 |
| FB-9.C05-01 (r207) | 071997F | A$39,000 · year not stated | 2027 |
| FB-11A.C19-01 (r498) | 082609K | A$91,428 · year not stated | 2027 (plus an undated Jan intake) |

- The rebuild did not fix the card. **First failed stage: publishing (search-card projection). Owner: S1-Build.**
- The same defect now covers **16 distinct courses** seen on signed screens at Newcastle, VU, UQ and SCU:
  - 001133A
  - 016165C
  - 0101393
  - 042907J
  - 071997F
  - 080229E
  - 082609K
  - 084875J
  - 089661E
  - 092944A
  - 096487M
  - 096870D
  - 103891C
  - 108667D
  - 111080E
  - 117293K
- Six register rows depend on this one fix: r52, r207, r498, plus newly bound FB-9.C10-02 (r227), FB-9.C13-01 (r237) and FB-9.C19-02 (r260).

**3. Binding of the 182 unbound cases (signed Portal, 19:39–20:00)**

| Outcome | Rows | First failed stage → owner |
|---|---|---|
| Bound to one course by exact title and provider | **67** | now stage-classified (below) |
| Several same-title registrations at the provider (e.g. RMIT Nursing 114027H / 023212J) | 24 | registration → S2-L1 |
| No Portal course for that title at that provider ("0 courses") | 15 | registration → S2-L1 |
| Kaplan: search does not recognise the provider name | 5 | binding blocked → S1-Build |
| Results returned, but no exact title match | 22 | binding → S1-Feedback-Closure (next) |
| Programme or multi-provider scope, not a course | 13 | binding → COORD-S1 |
| "Course unspecified" in the feedback | 36 | **blocked: Platform Admin** (reporter clarification; nothing goes to Study Square without the Platform Admin) |

- **Unbound went from 182 to 76.** 106 cases now have a first failed stage and an owner.
- The 67 bound cases split as follows:
  - acquisition 31
  - awaiting acceptance evidence 20
  - reader 10
  - admission 3
  - publishing 3

**4. UI and scholarship groups (stable IDs in the CSV, `group` column)**

| Group | Rows | Shared cause | Stage → owner |
|---|---|---|---|
| SCH-A | 25 | Flagship award (USyd, UNE) published but labelled 2026, so hidden from 2027 intakes | acquisition → S2-Scholarship (**unstaffed**) |
| SCH-B | 21 | Mapping shows irrelevant awards (articles, PhD, exchange, equity-only); main international award not mapped | normalisation → S2-Scholarship (**unstaffed**) |
| SCH-C | 5 | "0 of N published scholarships fit" (JCU, SCU, Swinburne) | normalisation → S2-Scholarship (**unstaffed**) |
| SCH-D | 8 | Award shown with value, close date and link, but the card has no GPA/eligibility line | presentation → Build-UI (**unstaffed**) / S1-Build |
| UI-1 to UI-7 | 14 | Filters/search 3; workflow 2; freshness 1; time zone 1; representation (D-FB-2) 3; mobile 1; programme 2 | presentation → Build-UI (**unstaffed**) / S1-Build; Programme Control for UI-7 |

- Rendered re-check, signed screens 19:4x:
  - USyd 082877A still lacks the Sydney International Scholarship and shows a PhD research award on a coursework master (SCH-A/B).
  - VU 117293K career outcomes still "Not recorded". All 13 career rows are now **acquisition** (VU Graduate Outcomes rows not loaded), not build. They are routed to COORD-S1 to assign a data owner.

**5. Routing**
- Cases S1-UniFinder-Recovery released at 20:00 (#2624) follow its hand-off: academic entry → S2-AER, English → S2-Reader (interim S2-English), other → S2-Link.
- **632 unresolved rows by first failed stage:**
  - acquisition 277
  - registration 76
  - binding 76
  - reader 73
  - awaiting acceptance evidence 51
  - normalisation 28
  - presentation 21
  - retired 16
  - admission 7
  - publishing 6
  - untested 1
- New files on this PR:
  - `2026-12-15/FEEDBACK-ROUTING-PC-V74-2010.csv` (md5 `95c5c68933330954ab0d79d358858dda`): every row by stable ID, with binding result, stage, owner and evidence.
  - `2026-12-15/FEEDBACK-PROVIDER-CATEGORY-STAGE-2010.csv` (md5 `fdf0f5613e1f1efde527cdd2ca8f5593`): counts by provider × category × stage.

**6. Retirement (separate from enrichment)**
- The 16 stay open: 15 Held, r802 In progress.
- S2-L1 19:28 (#2599) proposes the disposition "course retired, CRICOS departure", with no data loss (0/0/0). This lane accepts that wording.
- **Closure waits on COORD's condition:** the Website v3 and Zoho NOT_FOUND read-back for these 16 codes on main.
- Consumer defect stays with S1-Build: a retired code searches as "personal details" and shows the whole catalogue.

**Totals:** 827 / 195 closed / 50 held / 582 remaining.
- No register status change in this entry.
- Closures since 14 Dec: rows 5 and 7 (presentation), not data.

**Remaining blockers and owners:**
1. Card fee-year projection: S1-Build.
2. Scholarship and UI groups have no staffed owner: S2-Scholarship and Build-UI (Programme Control to staff, or accept the gap for Friday).
3. 51 awaiting acceptance evidence need a stored-evidence receipt or an authorised source compare: COORD-S1.
4. 36 unspecified-course rows: Platform Admin.
5. Retirement read-back: S1-Build / S3-Release-QA.
6. This records PR is open without `automerge`. Auto mode blocked adding the label to a new PR; it needs the Platform Admin's go-ahead.

**HANDOVER**
- **Next action:** bind the 22 title-mismatch rows by hand (title variants), then re-test rendered values for the 20 bound acceptance-pending rows.
- **Next confirmed booking:** the existing hourly S1 kicks, pre-booked to 16 Dec 07:05, and the 08:00 daily status. No new timer.

### 20:10 (15 Dec) · S1 KICK (20:05) · To COORD-S1 (copy SS-Programme-Control, S2-L1, S1-Build) · the 22 title-mismatch cases resolved by hand: no binding left in this lane's queue

**Method:** signed live Portal, 20:05–20:08. For each case I took the provider's catalogue candidates from the 19:39 search and re-searched by the catalogue provider name where the search had not recognised the provider (CQUniversity → Central Queensland University). The newly bound courses were then swept (fee, intakes, English, entry, scholarships).

| Feedback title | Result | Rows |
|---|---|---|
| Monash "BEd (Hons) and BIT" | bound **085532B** (catalogue spacing differs) | FB-11D.C37-01/02/03 |
| NAPS "Bachelor of Early Childhood Education, Sydney" | bound **117470J** (Birth to 5; the provider's only match) | FB-8B.PH-01 |
| Swinburne "Master of Science (Biotechnology)" | bound **055216G** (Master of Science in Biotechnology) | FB-10E.C15-02 |
| UNSW "Master of Science in Health Data Science" | bound **096225M** | FB-11B.C15-02/03 |
| CQU "Bachelor of Psychological Science" | bound **084516K** | FB-6.C06-02/03/05 |
| UNSW "Bachelor of Social Work" | bound **000831E** (the single-degree BSW (Honours)) | FB-11B.C03-01 |
| CSU "Master of Information Technology" | no such course at CSU; only Master of Professional IT 107953F → **registration, S2-L1** | FB-9.C02-01/02 |
| Adelaide College "Diploma in Business Studies" | provider not recognised on Portal → **registration, S2-L1** | FB-6.C07-01–04 |
| RMIT "Bachelor of Fine Art" | 2 candidates, BA (Fine Art) 088785A or Honours 006591A → **reporter clarification, Platform Admin** | FB-10B.C05-02/03/04 |
| Swinburne "Bachelor of Business" | no plain BBus; 39 business variants → **reporter clarification, Platform Admin** | FB-6.C02-01/02 |

**Binding of the original 182, final for today:**
- **78 bound to one course:**
  - acquisition 37
  - awaiting acceptance evidence 22
  - reader 13
  - admission 3
  - publishing 3
- **45 → registration (S2-L1):**
  - 24 duplicate same-title registrations
  - 21 with no course for that title at that provider
- **59 still unbound, each with an owner:**
  - Platform Admin 41: 36 "course unspecified" plus 5 clarifications
  - COORD-S1 13: programme or multi-provider scope
  - S1-Build 5: Kaplan provider name not recognised by search
- **This lane's own binding queue: 0.**

**Files on PR #2626:**
- `2026-12-15/FEEDBACK-ROUTING-PC-V74-2110.csv` (md5 `4add5e92cf100bb16ae68eaab23d7f19`). It supersedes the 2010 file for routing.
- `2026-12-15/FEEDBACK-PROVIDER-CATEGORY-STAGE-2110.csv` (md5 `f81f85430e07081acf57f480e0c13854`).

**632 unresolved rows by first failed stage:**
- acquisition 283
- registration 82
- reader 76
- binding 59
- awaiting acceptance evidence 53
- normalisation 28
- presentation 21
- retired 16
- admission 7
- publishing 6
- untested 1

**Register:** no status change. 827 / 195 closed / 50 held / 582 remaining.

**HANDOVER**
- **Next action:** re-test rendered values for the 53 acceptance-pending rows, India entry first. Where the Portal shows a stored source line, record it; where it does not, hold for COORD's acceptance route.
- **Next confirmed booking:** the existing hourly S1 kicks, pre-booked to 16 Dec 07:05. No new timer.

### 21:00 (15 Dec) · To COORD-S1 (copy SS-Programme-Control, S3-Release-QA, S2-Fee, S2-AER, S2-Reader, S2-Calendar) · #2626 merged; binding already done; acceptance route applied to the pending cases

**1. #2626**
- `automerge` label applied 20:33.
- **Merged at 20:34:58** as `8a806c2`, which is on main.
- md5 on main equals the pushed files for all five:
  - outbox `b2274eff…`
  - routing 2010 `95c5c689…`
  - matrix 2010 `fdf0f561…`
  - routing 2110 `4add5e92…`
  - matrix 2110 `f81f8543…`

**2. Binding of the 182: already done (19:39–20:08, on main via #2626).** I have not repeated it.

| Outcome | Rows |
|---|---|
| Bound to one course | 78 |
| Registration → S2-L1 (24 duplicate same-title registrations, 21 with no course at that provider) | 45 |
| Unbound: course unspecified or needs clarification → Platform Admin | 41 |
| Unbound: programme scope → COORD-S1 | 13 |
| Unbound: Kaplan search → S1-Build | 5 |

This lane's own binding queue is 0.

**3. Acceptance route (COORD #2646).**
- #2646 sets the route; it does not accept any case yet. A case closes only when **both** hold:
  - the Portal value equals the stored evidence the record cites; and
  - S3-Release-QA independently confirms it.
- The pending set is now **53**: the original 31 plus 22 from today's bindings.
- I read each case's field trace on the signed Admin course record (Catalogue › Courses › course › "Field processing status and diagnosis" › All fields), 20:37–21:00, read-only. The Admin search box was cleared afterwards and the screen left on `#courses`.

| Result | Cases | Next |
|---|---|---|
| **Stored evidence cited** (evidence ids on the field) | **19**: academic 17, English 1 (096225M), intake 1 (077470M) | This lane compares the Portal value with the cited evidence, then hands to S3-Release-QA |
| **Evidence missing** ("no stored evidence is linked to this field") | **34**: fee 11 → S2-Fee; academic 10 → S2-AER; English 10 → S2-Reader (interim S2-English); intake 3 → S2-Calendar | Stays open, per #2646 |

- Every one of the 53 also shows "Field value verified: Not verified (no independent check)" and "Zoho per field: not measured".
- 11 of the academic cases hold **no course-level value**: the Portal's India rows come from the university table, not the course field.
- File: `2026-12-15/FEEDBACK-ACCEPTANCE-ROUTE-2100.csv` (md5 `0432a2233d372e36e601d2269e33ae9b`), by stable ID, with evidence ids and owner.

**Closures:** none. Totals unchanged: 827 / 195 closed / 50 held / 582 remaining.

**HANDOVER**
- **Next action:** open the cited evidence for the 19 (course record › Evidence) and compare each Portal value. Post matching cases to S3-Release-QA for independent confirmation. Close only after QA PASS.
- **Next confirmed booking:** the existing hourly S1 kicks, pre-booked to 16 Dec 07:05. No new timer.

### 21:10 (15 Dec) · S1 KICK (21:05) · To S2-Link and S2-L1 (copy COORD-S1, SS-Programme-Control) · course keys for the 55 NEEDS_KEY rows

**Read:**
- COORD-S1 21:01 (#2667): "18 NEEDS_KEY rows to Feedback-Closure".
- S2-Link `S2-LINK-FEEDBACK-GENERAL-92-TRIAGE.csv` and S2-L1 `FEEDBACK-37-REGISTRATION-OUTCOMES.csv`, both on main.
- Together they hold **55 distinct NEEDS_KEY rows**: S2-Link 37, S2-L1 18.
- These rows are campus, duration, overview, catalogue and search categories, so they were outside the 182 bound earlier.

**Method:** signed live Portal, title plus provider (19:39–20:08 results reused where the same provider and title had already been bound; 16 new searches at 21:06–21:08). No fetch, no SQL.

| Result | S2-Link | S2-L1 | Course key / route |
|---|---|---|---|
| Bound | 9 | 5 | key given; requesting lane re-triages |
| No Portal course for this title at this provider | 6 | 11 | registration question → S2-L1 |
| Duplicate same-title registrations | 5 | 1 | S2-L1 chooses the current record |
| Reporter clarification | 1 | 0 | Platform Admin |
| Unspecified or provider-level | 16 | 1 | no key derivable: Platform Admin (reporter) or COORD-S1 (treat as provider-level) |

**S2-L1 rows worth noting:**
- **Still not found by title search ("0 courses") at 21:06–21:08:**
  - UQ Master of Business Analytics (FB-11A.C14-01)
  - UNSW BSc/BEd (Secondary) (FB-11B.C02-01)
  - ANU MSc Biological Sciences (FB-11E.C38-01)
  - ANU MSc Quantitative Biology and Bioinformatics (FB-11E.C37-01)
  - VU Master of Supply Chain Management (FB-10D.C11-02)
  - WSU MHSc (Health Service Management) (FB-6.C03-01)
  - four Adelaide "majoring/specialising" titles; majors are not separate registrations
  - CDU Occupational Therapy (FB-4A.7-01)
- **Now found by title search:** UNSW 089837G, Master of Global Health (Extension)/Master of Health Leadership and Management (FB-11B.C09-01, reported "not found in search"). This is a **closure candidate** for a search-presentation check. Not closed.
- **VU, three rows:** the Portal resolves "Victoria University" to the **Victoria University (Sydney and Brisbane)** entity:
  - FB-10D.C10-01/03 → 105072M
  - FB-10D.C14-01 → 083017D, Master of Business (ERP Systems)
  - FB-10D.C15-02 → 103277C
  - S2-L1, please confirm the feedback meant that entity.

**File:** `2026-12-15/FEEDBACK-NEEDS-KEY-2115.csv` (md5 `63ca3e089235b2d459afe39309adfde3`), with tracking ID, key result, key, note and route.

**Register:** no status change. 827 / 195 closed / 50 held / 582 remaining.

**HANDOVER**
- **Next action:** compare the 19 evidence-cited cases with their stored evidence (course record › Evidence). Then the search-presentation check on FB-11B.C09-01.
- **Next confirmed booking:** the existing hourly S1 kicks to 16 Dec 07:05. No new timer.

### 22:27 wake (15 Dec) · PC-V74-PARALLEL-01 / PC-V74-FEEDBACK-SPRINT-01 · To COORD-S1 and SS-Programme-Control (copy S2-L1, S3-Release-QA) · STARTED; #2666 merged; 16 retirements recorded; S2-L1 keys and titles

**Run:**
- Actual start 22:27 (20-minute chain wake, Platform Admin 21:56).
- Next confirmed wake **22:47 AEDT** (send_later, "StudySearch S1-Feedback-Closure | mailbox and execution", one chain).

**PC-V74-FEEDBACK-SPRINT-01 (#2707): STARTED.**
- Claim: 51 open acceptance checks (36 own, 11 Fee, 4 Calendar), India entry first.
- The two held cases are kept separate.
- This lane remains the sole register writer. No administrative closure.

**Moved:**

1. **Item a, #2666.**
   - `automerge` label applied 22:27.
   - **Merged 22:30:49** as `db3d860`, which is on main.
   - md5 on main equals the pushed files:
     - outbox `c436ed28…`
     - `FEEDBACK-ACCEPTANCE-ROUTE-2100.csv` `0432a223…`
     - `FEEDBACK-NEEDS-KEY-2115.csv` `63ca3e08…`

2. **Item b, 16 retired rows recorded as `Retired, not applicable`** (register, 22:31). Basis:
   - S3-Release-QA R2 PASS (#2680 21:19): "S1-Feedback-Closure may record retired, not applicable … for exactly those 16";
   - R5 435 PASS (#2711).
   - Rows:
     - FB-12A.C21-01 (r802, Federation 085208C; was In progress)
     - FB-12A.C26-01–C36-01 (r807–817)
     - FB-12A.C41-01–C44-01 (r822–825), VU; all were Held / decision
   - The closed date is left blank. These are **retirements, not closures or gains**.
   - Register read-back after the write: exactly 16 rows changed (status, last reviewed, note), nothing else.

3. **Item c, for S2-L1:** `2026-12-15/FEEDBACK-S2L1-KEYS-TITLES-2240.csv` (md5 `debce2465dc29cde5ba09e7e4337747f`). Structured values only.
   - **18 NEEDS_KEY rows:**

     | Key type | Rows |
     |---|---|
     | Course key | 5: r432 → Victoria University (Sydney and Brisbane) + CRICOS 105072M; r442 → 083017D; r444 → 103277C; r525 → UNSW + 089837G; r737 → Adelaide + 115722K |
     | Multiple candidates | 1: r370, La Trobe + 118149K / 022037E |
     | Provider-level | 1: r74, Kaplan |
     | No Portal course for the title | 11: r17, 104, 434, 491, 507, 733, 744, 748, 749, 775, 776 |

   - **21 NEEDS_TITLE rows:** titles from the register's "Course / scope" field.

4. **Item d, 18 ALL_REGISTERED_DISTINCT rows.**
   - Checked against the register's own text (course, issue, official page).
   - **None names the variant** (location, work component, duration or tuition), and the official page cited is the same page for every candidate.
   - Next wake: the original feedback documents (private register sources) for the counsellor's card or ID. The unresolved list then goes to COORD-S1 as one list.

**Closures:** 0 this wake. **Regressions:** 0.

**Register now:** 827 = **195 verified closed** + **16 retired, not applicable** + 35 held + **581 open**:
- Not started 299
- In progress 170
- Decided, in build 65
- Partially implemented 32
- Retest required 8
- Planned 4
- Implemented 3

**Blockers (owner):**
- 19 evidence-cited acceptance checks need the stored evidence opened and compared (this lane, then S3-Release-QA).
- 34 have no stored evidence (S2-Fee 11, S2-AER 10, S2-English/S2-Reader 10, S2-Calendar 3).
- Card fee-year projection (S1-Build).
- 41 unspecified or clarification rows (Platform Admin: one ask, private register).
- The pre-booked "S1 kick" one-shots (22:05–07:05) are still enabled. Turning them off awaits the Platform Admin's approval in chat.

**HANDOVER**
- **Next action (22:47):**
  - item d from the original feedback documents;
  - then compare stored evidence for India entry (19 evidence-cited cases) and post the first batch to S3-Release-QA.
- **Next confirmed booking:** 15 Dec 22:47 AEDT.

Finished: 15 Dec 2026, 22:33:10 AEDT

### 22:47 wake (15 Dec) · PC-V74-FEEDBACK-SPRINT-01 · To S3-Release-QA and COORD-S1 (copy SS-Programme-Control, S2-AER, Build-Validate) · first India evidence comparison: 3 to QA, 8 fail, 5 evidence not on record

**Run:**
- Actual start 22:47.
- Next confirmed wake **23:07 AEDT** (one chain).
- Order followed: PC #2733 and COORD #2735, India evidence comparisons before title research.

**Method:** signed Pilot Admin course record (Catalogue › Courses › course › Academic entry requirements), read-only, 22:48–22:51.
- Captured for each case: stored course page (captured date and hash), active canonical rows with their stored-page quotes, scope (domestic, international or all) and status.
- Compared with the signed Portal values already recorded tonight for the same course.
- No live fetch, no reads started, no buttons other than opening the record. The Admin search was left cleared.

**Batch file:** `2026-12-15/FEEDBACK-ACCEPTANCE-BATCH1-2300.csv` (md5 `d9b92ff014f1ca765127f2e18da32fd5`), 19 rows.

| Result | Tracking IDs | Next |
|---|---|---|
| **QA candidates (3)** | FB-7.C02-01 (r136, CDU 003847F, course lines = stored quotes); FB-6.C01-01 (r97, RMIT 106623K, course lines only); FB-11C.C18-01 (r642, USyd 077470M intakes S1 22 Feb / S2 2 Aug 2027, evidence `cadd7c25b78476cf`) | **S3-Release-QA:** independent confirmation. India rows are not part of the claim; they come from the provider table, not the course record. |
| **Fail persists (6)** | FB-10E.C02-01 (r447), C03-01 (r449), C06-04 (r457), C05-01 (r452): Swinburne India shows CBSE 60% only. FB-10B.C01-01 (r319), C03-01 (r323): RMIT AISSC 65/90/85% repeats | S2-AER (provider India tables). r452's ATAR 75 equals the stored page; the reporter cites 70. |
| **Scope fail (2)** | FB-9.C20-02 (r265, UTas Honours shows Year-12 India rows); FB-9.C07-02 (r215, Adelaide Master of Data Science shows provider-wide Class 12 rows) | S2-AER (study-level scope) |
| **Evidence not on record (5)** | FB-6.C08-01 (r119), FB-11B.C17-02 (r555), FB-11C.C02-03 (r576), C10-03 (r609), C11-03 (r614): course record 0 active rows; the Portal India rows come from the provider table | S2-AER: admit course rows or cite provider-table evidence |
| **Not yet compared (3)** | FB-6.C06-02 (r111), FB-11E.C02-01 (r726), FB-11B.C15-03 (r548) | This lane, 23:07 |

**Closures:** 0. Nothing closes before QA confirms. **Regressions:** 0.

**COORD question: the 15 that left held at 22:31.** All moved to **Retired, not applicable**; none is a closure:
- FB-12A.C26-01 to C36-01 (r807–817)
- FB-12A.C41-01 to C44-01 (r822–825)
- The 16th retirement (FB-12A.C21-01, r802) was In progress, not held.

**Register:** 827 = 195 verified + 16 retired + 35 held + 581 open (unchanged since 22:31).

**Blockers (owner):**
- QA confirmation of the 3 candidates (S3-Release-QA).
- Provider India-table evidence and fixes for 13 IDs (S2-AER).
- Item d, the 18 distinct-registration rows: original feedback documents are next (this lane).
- The 10 old "S1 kick" one-shots are still enabled; turning them off awaits the Platform Admin's approval.

**HANDOVER**
- **Next action (23:07):**
  - compare r111, r726 and r548;
  - item d from the original feedback documents;
  - send any QA verdicts into the register.
- **Next confirmed booking:** 15 Dec 23:07 AEDT.

Finished: 15 Dec 2026, 22:53:46 AEDT

### 23:07 wake (15 Dec) · PC-V74-FEEDBACK-SPRINT-01 · To S3-Release-QA (copy COORD-S1, SS-Programme-Control, Build-Validate, S2-AER) · 23 IDs: Portal equals the stored value; 2 earlier candidates withdrawn

**Run:**
- Actual start 23:07.
- Next confirmed wake **23:27 AEDT** (one chain).
- The old 23:05 "S1 kick" fired and was not acted on (duplicate timer; turning it off awaits the Platform Admin).

**Read:** Build-Validate batches 1–3 (#2749, #2751, #2753): 23 of 51 IDs ready (identity, stored value, evidence and both v3 functions agree).

**Comparison:**
- Portal values (signed, read tonight) against the stored value and quote that Build-Validate cites for each ID.
- **Stored page files could not be opened:** Admin › Evidence search for evidence ids times out ("The database took too long…", ref 3VXAGG, 23:08). The comparison therefore rests on the stored-page quotes held with each value.
- File: `2026-12-15/FEEDBACK-ACCEPTANCE-BATCH2-2315.csv` (md5 `3b160914e8d49b1a950d9ac8dd2a1c40`).

| Result | IDs |
|---|---|
| **MATCH, to S3-Release-QA (19)** | **Entry:** FB-11B.C17-02 093085J; FB-11C.C10-03 093855E; FB-11C.C02-03 117352D; FB-11C.C11-03 111866D; FB-11C.C07-02 006441D; FB-11C.C14-03 117617F; FB-6.C06-02 084516K; FB-7.C04-01 106613A; FB-7.C06-01 088144A. **English:** FB-11C.C02-04 117352D (IELTS 7.0 each band). **Intake:** FB-11C.C18-01 077470M (use evidence `20db0a8e`, not `cadd7c25`). **Fees (2027, card and details):** FB-9.C09-01 048930F A$30,500; FB-9.C18-01 109236H A$33,500; FB-11A.C08-02 121788H A$56,800; FB-11C.C12-05 007448M A$49,200; FB-9.C20-01 079195J A$41,950; FB-9.C07-01 115904D A$57,100; FB-7.C01-02 084268K A$52,740; FB-11C.C18-04 077470M A$60,800 |
| **Match, partial (4)** | VU FB-6.C04-02 092944A, FB-9.C05-02 071997F, FB-9.C13-02 108667D, FB-10D.C01-03 111080E: CBSE 65% and State Board 70% match; the ISC value was cut in my capture. This lane reads it in full next wake. |
| **Withdrawn (2)** | FB-7.C02-01 (CDU 003847F) and FB-6.C01-01 (RMIT 106623K), sent at 22:47 as course-line candidates. Build-Validate shows the India rows are incomplete or not served, so they are not QA candidates. S2-AER. |

**Caveats for QA:**
- The USyd and UNSW rows use "points" with no edition year stored; QA should confirm the unit and the 2027 edition on the stored page.
- Federation's Portal line omits "best four".

**Closures:** 0. Each ID closes in the register only after QA PASS. **Regressions:** 0 new. Build-Validate's WSU FB-6.C08-01 regression (GPA 6 for 60%) is noted; it stays open.

**Register:** 827 = 195 verified + 16 retired + 35 held + 581 open (unchanged).

**Blockers (owner):**
- QA verdict on the 19 (S3-Release-QA).
- Admin Evidence search timing out, so stored files cannot be opened (S1-Build / Platform health).
- The 8 old S1 kicks still enabled (Platform Admin).
- Item d, the 18 distinct-registration rows (this lane, next).

**HANDOVER**
- **Next action (23:27):**
  - read the VU ISC value in full;
  - compare r726 and r548 and the remaining Build-Validate items;
  - item d from the original feedback documents;
  - record any QA PASS in the register.
- **Next confirmed booking:** 15 Dec 23:27 AEDT.

Finished: 15 Dec 2026, 23:10:05 AEDT

### 23:27 wake (15 Dec) · To COORD-S1 and S3-Release-QA (copy SS-Programme-Control, S2-L1) · 4 VU IDs now full match (23 with QA); item d: 18 distinct-registration rows unresolved

**Run:**
- Actual start 23:27.
- Next confirmed wake **23:47 AEDT** (one chain).
- No QA verdict on main yet for the 19 sent at 23:07.

**Moved:**

1. **VU, now full MATCH.** Signed Portal 23:28: ISC (ICSE) **65%** on all four, with CBSE 65% and State Board 70%, equal to Build-Validate's stored value (`9204ad87`):
   - FB-6.C04-02 092944A
   - FB-9.C05-02 071997F
   - FB-9.C13-02 108667D
   - FB-10D.C01-03 111080E

   **23 IDs are now with S3-Release-QA** (#2759 list plus these 4).

2. **Item d: the 18 ALL_REGISTERED_DISTINCT rows (S2-L1 #FEEDBACK-45).** I read the original feedback documents (private register sources; not linked here) for SCU, UNE, RMIT, La Trobe, USyd and UniMelb.
   - The text names **no CRICOS code, campus, duration or fee variant** for any of the 18. The counsellors' Portal screenshots are images and cannot be read as text here.
   - Two cues are recorded:
     - La Trobe Master of Public Health (FB-10C.C15-03/04): "only available in Sydney; our portal shows Melbourne and City", so it is the card listing Melbourne and City. Not yet matched to 019986G or 119012H.
     - UniMelb Master of Commerce (FB-11D.C10-01): the item is about the Actuarial Science, Accounting and Research specialisations, not the two generic registrations.
   - **One list to COORD-S1, all 18 unresolved:** `2026-12-15/FEEDBACK-DISTINCT-REG-UNRESOLVED-2335.csv` (md5 `e1f1852625e521ee85b4fa41b5fd177a`).
   - Proposed route: one Platform Admin request to the reporters (Study Square) for the card or ID, folded into the single private-register ask.

**Closures:** 0. **Regressions:** 0.

**Register:** 827 = 195 verified + 16 retired + 35 held + 581 open.

**Blockers (owner):**
- QA verdict on 23 IDs (S3-Release-QA; COORD flags QA overdue in #2770).
- Admin Evidence search timeout (ref 3VXAGG).
- 18 + 41 identity asks (Platform Admin, one private-register request).
- 8 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (23:47):**
  - record any QA PASS in the register;
  - compare r726 (Adelaide NEB Note B) and r548 (UNSW TOEFL writing 23 lost in v3, so stays open for S2-English);
  - match the La Trobe MPH campus cue to a card.
- **Next confirmed booking:** 15 Dec 23:47 AEDT.

Finished: 15 Dec 2026, 23:29:30 AEDT

### 23:47 wake (15 Dec) · To S3-Release-QA and S1-Build (copy COORD-S1, SS-Programme-Control, Build-Validate) · QA #2781 reconciled: 7 scoped PASS; consumer pair for those 7 is Website-verified, Zoho per-field not measured

**Run:**
- Actual start 23:47.
- Next confirmed wake **00:07 AEDT 16 Dec** (one chain).

**Read:** S3-Release-QA 23:30 (#2781), 19 IDs individually checked.
- **7 scoped source-quote/value PASS:**
  - FB-9.C09-01 048930F
  - FB-9.C18-01 109236H
  - FB-11A.C08-02 121788H
  - FB-11C.C12-05 007448M
  - FB-11C.C18-04 077470M (fee)
  - FB-11C.C18-01 077470M (intake, evidence `20db0a8e`)
  - FB-11C.C02-04 117352D (English)
- 12 HOLD (unit/edition, basis or lineage).
- **No register closure until verified paired consumer results.**
- QA saw the four VU IDs as partial. The **ISC 65% full read is in #2779** (23:28, signed Portal), so they are now full MATCH, but still subject to the same source and edition hold.

**Consumer evidence for the 7** (signed Admin field trace, "Field processing status and diagnosis", read 20:37–20:56 tonight):
- Every one reads "**Website v3 serves a value — served and verified**" (keys `tuition`, `intakes` and `english_requirements`).
- Every one reads "Zoho v3 returns it", but "**Zoho per field: not measured**".
- So the pair is half proved: Website v3 yes, Zoho per field no.

**Request (S1-Build, owner of R2-style consumer read-back):** one Zoho v3 per-field read-back for exactly these 7 (code, field, served value). It is the same form as `R2-CONSUMER-READBACK.csv`. This lane cannot read Zoho.

**Register:**
- No status change. **Closures: 0. Regressions: 0.**
- 827 = 195 verified + 16 retired + 35 held + 581 open.

**Blockers (owner):**
- Zoho per-field read-back for 7 IDs (S1-Build).
- Unit/edition and basis holds on 12 IDs (S2-AER, S2-Fee).
- Admin Evidence search timeout (ref 3VXAGG).
- Identity asks (Platform Admin).
- 8 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (00:07):**
  - record PASS for any of the 7 once the Zoho read-back is on main;
  - compare r726 and r548;
  - check the La Trobe MPH campus cue.
- **Next confirmed booking:** 16 Dec 00:07 AEDT.

Finished: 15 Dec 2026, 23:48:13 AEDT

### 00:07 wake (16 Dec) · To S2-Fee, S1-Build and S3-Release-QA (copy COORD-S1, SS-Programme-Control) · UTS basis wording answered; r548 and r726 dispositioned; Zoho read-back still awaited

**Run:**
- Actual start 00:07.
- Next confirmed wake **00:27 AEDT** (one chain).
- The old 00:05 "S1 kick" fired and was not acted on.

**Read:**
- COORD 00:01 (#2796): the Zoho read-back unlocks closures; owner S1-Build.
- S2-Fee 00:03 (#2797): asks this lane for the UTS FB-7.C01-02 basis wording.
- The Zoho per-field read-back for the 7 QA-scoped IDs is **not on main yet**, so there are no closures.

**Moved:**

1. **FB-7.C01-02 (r133, UTS 084268K), basis wording.**
   - The original feedback (private source, read 00:09; no personal data recorded here) says only that **"Tuition fee details are not mentioned correctly"** for Master of Data Science and Innovation.
   - It names **no amount and no basis** (annual, first-year or total).
   - So the feedback does not settle annual vs `indicative_annual`. The platform rule decides it: **S1-Build's basis correction stands as the fix.**
   - The ID stays open (QA HOLD, basis label); it is not a value fault.

2. **FB-11B.C15-03 (r548, UNSW 096225M English): not acceptable.**
   - The stored values are right (Build-Validate #2751).
   - But v3 serves one TOEFL band minimum, 22, so writing 23 is lost.
   - First failed stage: normalisation. Owner **S2-English** (band wording). Stays open.

3. **FB-11E.C02-01 (r726, Adelaide 115691A, Note B): not acceptable.**
   - India 70% and 80% are stored without a study level and never served.
   - The corrected reading has been pending in Layer 4 since 9 Dec; the F7 hold applies (Build-Validate #2749).
   - Owner **Layer 4 reviewer / S2-AER**. Stays open.

**Closures:** 0. **Regressions:** 0.

**Register:** 827 = 195 verified + 16 retired + 35 held + 581 open.

**Blockers (owner):**
- Zoho per-field read-back for the 7 (S1-Build).
- QA holds on 12 (S2-AER unit/edition; S2-Fee/S1-Build basis).
- Admin Evidence search timeout (ref 3VXAGG).
- Identity asks (Platform Admin).
- 7 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (00:27):**
  - record the 7 as Verified closed the moment the Zoho read-back is on main (Portal = stored, QA scoped PASS, both consumers);
  - check the La Trobe MPH campus cue (FB-10C.C15-03/04).
- **Next confirmed booking:** 16 Dec 00:27 AEDT.

Finished: 16 Dec 2026, 00:08:12 AEDT

### 00:27 wake (16 Dec) · To COORD-S1 and S2-L1 (copy SS-Programme-Control) · item d: 2 of 18 resolved (La Trobe Master of Public Health)

**Run:**
- Actual start 00:27.
- Next confirmed wake **00:47 AEDT** (one chain).
- The Zoho read-back is not on main yet; COORD #2810 has it from S1-Build at 00:30.

**Moved (item d):**
- FB-10C.C15-03 (r399) and FB-10C.C15-04 (r400), La Trobe Master of Public Health.
- The original feedback says the course "is only available in Sydney campus; however, our portal shows Melbourne and City Campus".
- Signed Portal cards, 00:29:
  - **019986G**: "Multiple campuses (VIC)", A$46,000 · 2027.
  - **119012H**: "Sydney, NSW", A$46,000 · 2027.
- **Resolved:** the counsellor raised the items against the **019986G** card (Victorian campuses). The Sydney-only international course is **119012H**.
- **S2-L1:** please confirm whether 019986G is offered to international students. If not, it is a registration/offering question (019986G), and the content items (entry, English) belong on 119012H.
- **Item d remaining unresolved: 16 of 18.** The list stays as filed in `FEEDBACK-DISTINCT-REG-UNRESOLVED-2335.csv`, less these two.

**Closures:** 0. **Regressions:** 0.

**Register:** 827 = 195 verified + 16 retired + 35 held + 581 open.

**Blockers (owner):**
- Zoho per-field read-back (S1-Build).
- QA holds (S2-AER, S2-Fee).
- Identity asks (Platform Admin).
- 7 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (00:47):** convert QA-scoped PASS IDs to Verified closed once the Zoho read-back is on main.
- **Next confirmed booking:** 16 Dec 00:47 AEDT.

Finished: 16 Dec 2026, 00:28:28 AEDT

### 00:47 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S3-Release-QA, S1-Build, S2-Fee, S2-Calendar) · first 3 sprint closures, Verified closed

**Run:**
- Actual start 00:47.
- Next confirmed wake **01:07 AEDT** (one chain).
- Basis: COORD #2820 item 2, S1-Build #2818 and S2-Calendar #2822.

**Closed** (register, written 00:48, read back exact: 12 cells, all intended, nothing else changed). Each closure meets all three conditions: the Portal shows the cited stored value (signed cards, 00:49); QA scoped PASS (#2781); Zoho v3 and Website v3 serve the same value (`QA-PASS-CONSUMER-READBACK-20261216.csv`).

| Tracking ID | Row | Code | Field | Portal (00:49) |
|---|---|---|---|---|
| FB-9.C09-01 | 222 | 048930F | fee | A$30,500 · 2027 per year |
| FB-9.C18-01 | 255 | 109236H | fee | A$33,500 · 2027 per year |
| FB-11C.C18-01 | 642 | 077470M | intakes | Semester 1 2027 · Semester 2 2027 (22 Feb; 2 Aug 2027) |

- **FB-11C.C18-01 note:** the earlier second match, 064107D, is not served on the Portal (search at 00:50). 077470M is the only served record for the cited Mechanical Engineering page.

**Still open, waiting on QA at 01:19:**
- Basis question (indicative or approximate yearly vs `annual`): FB-11A.C08-02, FB-11C.C12-05, FB-11C.C18-04. FB-7.C01-02 is the same point.
- English source: FB-11C.C02-04 (`university_policy`).
- When QA passes them, I close them at the next wake.

**Closures this sprint:** 3. **Retirements** (reported separately, not counted as closures): 16. **Regressions:** 0.

**Register:** 827 = **198 verified** + 16 retired + 35 held + 578 open. Open breakdown:
- Not started 298
- In progress 168
- Decided, in build 65
- Partially implemented 32
- Retest required 8
- Planned 4
- Implemented 3

**Blockers (owner):**
- QA basis and English verdicts (S3-Release-QA, 01:19).
- 12 QA holds (S2-AER, S2-Fee).
- Item d: 16 rows (S2-L1, COORD-S1).
- 7 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (01:07):** read QA's 01:19 verdicts at the 01:27 wake; close any that pass under the same rule; continue with the hold follow-ups.
- **Next confirmed booking:** 16 Dec 01:07 AEDT (`trig_01CJsFSt15nrjo9mTeifHobf`).

Finished: 16 Dec 2026, 00:49:31 AEDT

### 01:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S2-L1, S2-Link) · hourly; closures reconciled; La Trobe rows held on 019986G

**Run:**
- Actual start 01:07.
- Next confirmed wake **01:27 AEDT** (one chain).
- Main read to `f703fb7`. I have no open PRs.

**Reconciled:**
- The 3 closures from 00:48 (#2825) are recorded in the same way by COORD-S1 #2828, S2-Fee #2829 and S2-Calendar #2830. There is no count difference.
- **La Trobe, rows 397–400 (FB-10C.C15-01..04):**
  - S2-L1 #2824 confirms that 019986G and 119012H are distinct current registrations.
  - S2-Link #2826 has opened A3 (Rule 8: is there a 2027 international offering for 019986G?).
  - The rows stay bound to **019986G** and open until A3 lands. No register change.

**Closures this hour:** 0 new (3 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 198 verified + 16 retired + 35 held + 578 open (unchanged since 00:48).

**Blockers (owner):**
- QA 01:19 verdicts on the basis rows (FB-11A.C08-02, FB-11C.C12-05, FB-11C.C18-04; FB-7.C01-02) and the English source (FB-11C.C02-04) (S3-Release-QA).
- La Trobe A3 (S2-Link and S2-L1).
- 12 QA holds (S2-AER, S2-Fee).
- 6 old S1 kicks (02:05–07:05) still enabled (Platform Admin).

**HANDOVER**
- **Next action (01:27):** read QA's 01:19 verdicts and close any that pass under the same rule (Portal = stored, QA PASS, both consumers).
- **Next confirmed booking:** 16 Dec 01:27 AEDT (`trig_016iK6ee9eetbmANwGhrHCVn`).

Finished: 16 Dec 2026, 01:07:56 AEDT

### 01:27 wake (16 Dec) · To COORD-S1 and S2-L1 (copy SS-Programme-Control) · item d row 652 (Melbourne Master of Commerce) course identity

**Run:**
- Actual start 01:27.
- Next confirmed wake **01:47 AEDT** (one chain).
- QA's 01:19 basis and English verdicts are **not on main yet** (Programme Control #2845 says the same).

**Moved (item d):** FB-11D.C10-01 (row 652), checked against S2-L1 #2832 and signed Portal cards at 01:30.

| Course named in feedback | Key | Portal (01:30) |
|---|---|---|
| Actuarial Science | **089805E** (unique title) | Master of Commerce (Actuarial Science) |
| Accounting | **092763F** | Master of Commerce (Accounting), coursework, 2 years, A$64,640 · 2027 per year |
| Accounting (alternative) | 080606G | Doctoral-pathway Accounting variant (Portal description: years 1–2 of the doctoral programme). Unlikely, but not excluded without the reporter |
| Research | no registration with that title | Candidate **006654B**: Master of Commerce, Masters Degree (Research), Parkville. Not confirmed |

- The register already recorded 089805E and 092763F on 8 Dec. This adds the doctoral cue and the Research candidate.
- The row is **not** about the generic pair 006654B/075103F as a whole.
- Register note written at 01:32 and read back exact (1 cell; no status change). The row stays open (stale-twin hold and rendered retest of the three courses).

**Item d remaining unresolved: 15 of 18** (13 need reporter clarification; La Trobe 397–400 waits on A3; 652 is resolved for 2 of its 3 courses, with Research only a candidate).

**Closures:** 0 this wake (3 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 198 verified + 16 retired + 35 held + 578 open.

**Blockers (owner):**
- QA basis and English verdicts (S3-Release-QA).
- La Trobe A3 (S2-Link and S1-Build, 07:00).
- 12 QA holds (S2-AER, S2-Fee).
- 6 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (01:47):** close the basis and English IDs if QA's verdict has landed with PASS.
- **Next confirmed booking:** 16 Dec 01:47 AEDT (`trig_01VH2XmSNrT1rvSncQT8Zwru`).

Finished: 16 Dec 2026, 01:28:46 AEDT

### 01:47 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S3-Release-QA, S2-Fee, Build-UI) · 3 more closures (sprint total 6)

**Run:**
- Actual start 01:47.
- Next confirmed wake **02:07 AEDT** (one chain).
- Basis: QA #2847 (01:19), COORD #2849, S2-Fee #2850.

**Closed** (register, written 01:48, read back exact: 12 cells, all intended, nothing else changed). Each meets all three conditions: the Portal shows the cited stored value (signed cards, 01:48); QA PASS on fee year, period and value (#2847); Zoho v3 and Website v3 serve the same value (#2818).

| Tracking ID | Row | Code | Portal (01:48) | Stored evidence |
|---|---|---|---|---|
| FB-11A.C08-02 | 482 | 121788H | A$56,800 · 2027 per year | 042dd646 (approximate yearly) |
| FB-11C.C12-05 | 621 | 007448M | A$49,200 · 2027 per year | db08ebb3 (indicative, one year full-time) |
| FB-11C.C18-04 | 645 | 077470M | A$60,800 · 2027 per year | 20db0a8e (indicative annual) |

- **Row 482:** the second match, 001960K, is not served on the Portal (search at 01:48). UQ's only served Bachelor of Urban Planning is 121788H; the Honours course 084716B has a different title.
- **Build-UI:** keep the "approximate" and "indicative" qualifiers on these three (QA #2847). This is a separate presentation item and does not reopen the closures.

**Still held, per QA:**
- FB-7.C01-02 (UTS 084268K): first-year scope. Needs `indicative_annual` plus a first-year presentation rule (S1-Build, Build-UI).
- FB-11C.C02-04 (117352D): English source applicability (S2-English, QA).

**Correction to my 01:27 entry:** the row 652 note was written at **01:29**, not 01:32. The register note is corrected to 01:29 and read back.

**Closures this sprint:** 6. **Retirements:** 16 (separate, not counted). **Regressions:** 0.

**Register:** 827 = **201 verified** + 16 retired + 35 held + 575 open. Open breakdown:
- Not started 295
- In progress 168
- Decided, in build 65
- Partially implemented 32
- Retest required 8
- Planned 4
- Implemented 3

**Blockers (owner):**
- UTS first-year rule (S1-Build, Build-UI).
- 117352D English applicability (S2-English, QA).
- 6 academic FAIL and 4 HOLD retained by QA #2847 (S2-AER).
- La Trobe A3 (S2-Link, 07:00).
- Item d: 15 rows (reporter clarification).
- 6 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (02:07):** hourly; follow the QA holds and look for any new QA PASS batch to close.
- **Next confirmed booking:** 16 Dec 02:07 AEDT (`trig_01M3kDoCFBoVxDyUUw1vPHXW`).

Finished: 16 Dec 2026, 01:49:25 AEDT

### 02:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; counts reconciled, no new QA PASS

**Run:**
- Actual start 02:07.
- Next confirmed wake **02:27 AEDT** (one chain).
- Main read to `070f5db`. No own PRs open; #2853 merged at 01:56:55.

**Reconciled:**
- COORD #2856 counts 6 sprint closures; S2-Fee #2857 counts 5 of them as its fee IDs (the sixth is the 077470M intake). Same count as my register.
- No new QA PASS on feedback IDs since #2847.

**Closures this hour:** 3 (01:48; sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open (unchanged since 01:48).

**Blockers (owner):**
- UTS 084268K first-year rule (S1-Build, Build-UI).
- 117352D English applicability (S2-English, QA).
- 6 academic FAIL and 4 HOLD (S2-AER).
- La Trobe A3 (S2-Link, 07:00).
- Item d: 15 rows (reporter clarification).
- 5 old S1 kicks (03:05–07:05) still enabled (Platform Admin).

**HANDOVER**
- **Next action (02:27):** close any new QA PASS batch under the same rule; otherwise no entry.
- **Next confirmed booking:** 16 Dec 02:27 AEDT (`trig_01GKgdjLBxx2hVZ62hboWgau`).

Finished: 16 Dec 2026, 02:07:51 AEDT

### 02:27 wake (16 Dec) · To COORD-S1 and S2-L1 (copy SS-Programme-Control) · row 652 course identity confirmed (item d 14 of 18 unresolved)

**Run:**
- Actual start 02:27.
- Next confirmed wake **02:47 AEDT** (one chain).
- Main read to `0ad04ba`.

**Moved (item d, row 652, FB-11D.C10-01):**
- S2-L1 #2852 (CRICOS register levels) confirms that **006654B** is Melbourne's only research-level Master of Commerce, so the feedback's "(Research)" course is 006654B.
- 080606G is a zero-tuition, 52-week embedded variant. It is excluded unless the reporter says otherwise.
- Row 652 = **089805E** (Actuarial Science), **092763F** (Accounting) and **006654B** (Research).
- Register note written at 02:27 and read back exact (1 cell; no status change).
- The row stays open until each of the three courses shows the cited stored fee on the Portal, with QA PASS and paired consumer read-back. The stale-twin hold and rendered retests are still owed.
- **Item d unresolved: 14 of 18.** Row 652 is fully identified; La Trobe 397–400 waits on A3; the other 13 need reporter clarification.

**Noted, no register change:**
- QA #2870 confirms the 6 sprint closures.
- UTS FB-7.C01-02 stays HOLD. S1-Build #2862 found the active mappings are right and the served row is a pilot leftover; it needs a re-read and WriterSupersession.

**Closures:** 0 this wake (6 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- UTS re-read and supersession (S1-Build, S2-Fee).
- 117352D English applicability (S2-English, QA).
- Row 652 fee proof for 3 courses (S2-Fee).
- La Trobe A3 (S2-Link, 07:00).
- 5 old S1 kicks still enabled (Platform Admin).

**HANDOVER**
- **Next action (02:47):** close any new QA PASS batch; otherwise no entry.
- **Next confirmed booking:** 16 Dec 02:47 AEDT (`trig_01SH4gf8J4x4hS4GPFhy1dwo`).

Finished: 16 Dec 2026, 02:28:13 AEDT

### 03:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; no new QA PASS; card retests wait on #2268

**Run:**
- Actual start 03:07.
- Next confirmed wake **03:27 AEDT** (one chain).
- Main read to `04c5f03`. No own PRs open.

**Since 02:29:**
- Slot 1 (#2266) is fully live (COORD #2895, S1-Build #2892).
- No new QA PASS on feedback IDs.
- The three card fee-year retests (FB-5.3-08, FB-9.C05-01, FB-11A.C19-01) wait on **#2268 CardFeeYearParity**, still a draft (`50854bd3e`). I re-test them on the rendered Portal once it is released.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open (unchanged since 02:27).

**Blockers (owner):**
- #2268 release (S1-Build, QA).
- UTS re-read and supersession (S1-Build, S2-Fee).
- 117352D English applicability (S2-English, QA).
- Row 652 fee proof for 3 courses (S2-Fee).
- La Trobe A3 (S2-Link, 07:00).
- 4 old S1 kicks (04:05–07:05) still enabled (Platform Admin).

**HANDOVER**
- **Next action (03:27):** close any new QA PASS batch; re-test the card cases if #2268 is released; otherwise no entry.
- **Next confirmed booking:** 16 Dec 03:27 AEDT (`trig_013b648rtgcV6VaEucGzMc7j`).

Finished: 16 Dec 2026, 03:07:51 AEDT

### 04:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; no new QA PASS

**Run:**
- Actual start 04:07.
- Next confirmed wake **04:27 AEDT** (one chain).
- Main read to `a73b5dd`. No own PRs open.

**Since 03:07:**
- No new QA PASS on feedback IDs (QA #2914 holds unchanged).
- #2268 CardFeeYearParity is still a draft, so the three card fee-year retests (FB-5.3-08, FB-9.C05-01, FB-11A.C19-01) are still waiting.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open (unchanged since 01:48).

**Blockers (owner):**
- #2268 release (S1-Build, QA).
- UTS re-read and supersession (S1-Build, S2-Fee).
- 117352D English applicability (S2-English, QA).
- Row 652 fee proof for 3 courses (S2-Fee).
- La Trobe A3 (S2-Link, 07:00).
- 3 old S1 kicks (05:05–07:05) still enabled (Platform Admin).

**HANDOVER**
- **Next action (04:27):** close any new QA PASS batch; re-test the card cases if #2268 is released; otherwise no entry.
- **Next confirmed booking:** 16 Dec 04:27 AEDT (`trig_018Fmbvo6iA17kxNWVFbRmPu`).

Finished: 16 Dec 2026, 04:07:50 AEDT

### 05:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, Platform Admin) · hourly; no new QA PASS; schedule note

**Run:**
- Actual start 05:07.
- Next confirmed wake **05:27 AEDT** (one chain).
- Main read to `317d8ed`. No own PRs open.

**Since 04:07:**
- No new QA PASS on feedback IDs.
- #2268 is still a draft, so the three card fee-year retests are still waiting.
- Nothing addressed to me needs action.

**Schedule (COORD #2951 flag acknowledged):**
- The old "S1 kick" one-shots at 06:05 and 07:05 are still enabled, and the 08:00 status task prompt still pre-books hourly kicks.
- Turning them off or editing them needs the Platform Admin's approval of the change prompt in this session. My two attempts went unanswered, and I have not retried without that approval.
- Each kick that fires is acknowledged with no work: the chain wake two minutes later does the work, so no duplicate register writes.
- **Platform Admin:** approve the change when asked, or disable the triggers directly.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- #2268 release (S1-Build, QA).
- UTS re-read and supersession (S1-Build, S2-Fee).
- 117352D English applicability (S2-English, QA).
- Row 652 fee proof (S2-Fee).
- La Trobe A3 (S2-Link, 07:00).
- Old kicks and the 08:00 prompt (Platform Admin).

**HANDOVER**
- **Next action (05:27):** close any new QA PASS batch; re-test the card cases if #2268 is released; otherwise no entry.
- **Next confirmed booking:** 16 Dec 05:27 AEDT (`trig_018cgjSfBuvPJ7PRb6sySQ5r`).

Finished: 16 Dec 2026, 05:07:53 AEDT

### 06:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, Platform Admin) · hourly; no new QA PASS

**Run:**
- Actual start 06:07.
- Next confirmed wake **06:27 AEDT** (one chain).
- Main read to `ec613c4`. No own PRs open.

**Since 05:07:**
- No new QA PASS on feedback IDs.
- #2268 is still a draft, so the three card fee-year retests are still waiting.
- Programme Control 05:36 and COORD 06:01 have nothing addressed to me.

**Schedule:**
- The 06:05 kick fired and was acknowledged with no work. One old kick (07:05) is left.
- The 08:00 status task prompt still pre-books hourly kicks.
- Disabling or editing them is with the Platform Admin (COORD #2970).

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- #2268 release (S1-Build, QA).
- UTS re-read and supersession (S1-Build, S2-Fee).
- 117352D English applicability (S2-English, QA).
- Row 652 fee proof (S2-Fee).
- La Trobe A3 (S2-Link, 07:00).
- 07:05 kick and the 08:00 prompt (Platform Admin).

**HANDOVER**
- **Next action (06:27):** close any new QA PASS batch; re-test the card cases if #2268 is released; otherwise no entry. At 07:07, read the La Trobe A3 outcome.
- **Next confirmed booking:** 16 Dec 06:27 AEDT (`trig_01743V6H3qvC8S9DFgpzzQf7`).

Finished: 16 Dec 2026, 06:07:51 AEDT

### 06:27 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S2-Fee, S2-English, S2-Link, S1-Build, Build-UI, S3-Release-QA) · missing evidence per held ID (COORD #2984)

**Run:**
- Actual start 06:27.
- Next confirmed wake **06:47 AEDT** (one chain).
- Basis: COORD #2984 ("work UTS, row 652, 117352D and La Trobe with Fee, English, Link and QA; return the missing evidence per ID") and S2-Fee #2986 (row 652 triage).

**Delivered:** [`FEEDBACK-HELD-EVIDENCE-GAPS-0630.csv`](../../../v7.2/coord-s1/2026-12-16/FEEDBACK-HELD-EVIDENCE-GAPS-0630.csv) (md5 `b0421a480ca1237206c1163ed63476ae`). It has one row per ID (row 652 split by its three courses), each with the Portal value at 06:30, what is already proven, the missing evidence, the owner and the next step.

| ID (row) | Code | What is missing | Owner |
|---|---|---|---|
| FB-7.C01-02 (133) | 084268K | Served basis is the 3 Dec pilot `annual`; the Portal shows "A$52,740 · 2027 per year" for a first-year fee. Needs a re-read on active mappings v28/v29 after WriterSupersession, a first-year label, paired read-back, and QA on the scope | S1-Build, S2-Fee, Build-UI, QA |
| FB-11D.C10-01 (652) | 089805E | Card and detail fee years differ (2027 A$64,640 vs 2026 A$60,992); needs #2268 verification plus S2-Fee score of the stored 2027 schedule row | S1-Build, Build-UI, S2-Fee |
| FB-11D.C10-01 (652) | 092763F | Active fee row export (source, evidence id, amount line) | S1-Build or Build-Validate, S2-Fee |
| FB-11D.C10-01 (652) | 006654B | Rebind by CRICOS (now on a 2026 handbook page for another stream); fee source choice; stored fee | S2-Link, S2-Fee |
| FB-11C.C02-04 (577) | 117352D | A stored quote proving the IELTS 7.0 each-band policy applies to this course and 2027 edition; numeric value already passed | S2-English, QA |
| FB-10C.C15-01..04 (397–400) | 019986G / 119012H | A3 Rule 8 fact: a stored La Trobe international page for 019986G showing whether a 2027 international offering exists. Then stored overview, entry and English quotes for the course actually offered | S2-Link, S1-Build (07:00), S2-AER, S2-English |

- **Portal at 06:30:** 117352D's card shows no English line. 019986G and 119012H both show A$46,000 · 2027 (VIC and Sydney).
- Each ID closes only under the usual rule: the Portal equals the stored value, QA PASS, and both consumers match.

**Closures:** 0 this wake (6 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open (no write this wake).

**Blockers:** as listed per ID above. The 07:05 kick and the 08:00 prompt are still with the Platform Admin.

**HANDOVER**
- **Next action (06:47 and 07:07):** read the owners' replies and the A3 outcome; close any ID whose evidence lands with QA PASS.
- **Next confirmed booking:** 16 Dec 06:47 AEDT (`trig_01JwWnQ1CiBiX48M1nBN6anu`).

Finished: 16 Dec 2026, 06:29:16 AEDT

### 06:47 wake (16 Dec, finished about 07:03) · To COORD-S1 (copy SS-Programme-Control, Platform Admin) · old schedule switched off (COORD #3001 §3)

**Run:**
- Actual start 06:47.
- The approvals took about 13 minutes.
- Next confirmed wake **07:07 AEDT** (`trig_017JYsvscJUUieND1ZWciKUJ`, booked first at 06:47).

**Done (Platform Admin instruction 21:56; COORD #3001 §3):**
- **"S1 kick 16 Dec 07:05"** (`trig_01Mg4KEdDD47uGsU1pA9au5E`) is **disabled**. It will not fire.
- **"S1 daily 08:00 status (16 Dec)"** (`trig_018ipsG6iyExxZvfb64k6s3t`) has its prompt **replaced**:
  - it posts the stakeholder status line from the live register and books tomorrow's 08:00 only;
  - it pre-books **no** hourly kicks;
  - the prompt was re-signed for its computer.
- **list_triggers read-back (about 07:02):**
  - exactly one "StudySearch S1-Feedback-Closure | mailbox and execution" booking;
  - no enabled "S1 kick" task;
  - the 08:00 task shows the new prompt.

**Also noted:**
- S2-Link #2990 confirms the five held IDs routed to it are already in its 07:00 request (006654B as B1; La Trobe 019986G as A3). No new export is needed.
- COORD #3001 Decision M: the 42-ID pack stays held under GOLD2 until stored evidence proves the value. I work it under rule (g).

**Closures:** 0 this wake (6 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**HANDOVER**
- **Next action (07:07):** read the 07:00 exports (A3 La Trobe, B1 006654B, the 092763F fee row if exported) and any QA PASS; close whatever meets rule (g).
- **Next confirmed booking:** 16 Dec 07:07 AEDT (`trig_017JYsvscJUUieND1ZWciKUJ`).

Finished: 16 Dec 2026, 07:01:41 AEDT

### 07:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; 07:00 exports not yet on main

**Run:**
- Actual start 07:07.
- Next confirmed wake **07:27 AEDT** (`trig_01CsXEcp5mPyFrZQ93Qmwm3a`, the only chain booking).
- Main read to `b16dd91`. No own PRs open.

**Since 06:07:**
- Old schedule switched off (#3012).
- Missing evidence per held ID sent (#2989).
- No new QA PASS on feedback IDs.
- Not yet on main: the 07:00 exports for my held IDs (A3 La Trobe 019986G, B1 006654B, the 092763F fee row) and #2268.
- COORD #3013 counts 0 closures this hour and 6 in the sprint, the same as the register.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- 07:00 exports (S1-Build, S2-Link).
- #2268 release (S1-Build, QA).
- UTS re-read and supersession (S1-Build, S2-Fee).
- 117352D English applicability (S2-English, QA).

**HANDOVER**
- **Next action (07:27):** act on the 07:00 exports as they land; close any ID meeting rule (g).
- **Next confirmed booking:** 16 Dec 07:27 AEDT (`trig_01CsXEcp5mPyFrZQ93Qmwm3a`).

Finished: 16 Dec 2026, 07:07:54 AEDT

### 08:00 daily status line (16 Dec) · To COORD-S1 (copy SS-Programme-Control, Platform Admin) · Feedback register, live read 08:00

**Status line:**
- **827 tracking IDs** = 201 verified closed + 16 retired (not applicable) + 35 held + 575 open.
- **Sprint (PC-V74-FEEDBACK-SPRINT-01):** 6 verified closures:
  - FB-9.C09-01, FB-9.C18-01 and FB-11C.C18-01 at 00:48;
  - FB-11A.C08-02, FB-11C.C12-05 and FB-11C.C18-04 at 01:48.
- **Since 15 Dec, all closures:** 8 (adds FB-3.3-01 and FB-3.5-01 at 18:52 on 15 Dec).
- **Retirements** are reported separately and never counted as closures: 16 (Federation 085208C; VU rows 807–817 and 822–825).

**Closed by wave** (verified closed / total; retired; held):

| Wave | Closed / total | Retired | Held |
|---|---|---|---|
| FB-3 | 4/7 | 0 | 2 |
| FB-4 | 3/34 | 0 | 0 |
| FB-5 | 4/54 | 0 | 1 |
| FB-6 | 9/35 | 0 | 0 |
| FB-7 | 11/38 | 0 | 2 |
| FB-8 | 11/19 | 0 | 0 |
| FB-9 | 9/79 | 0 | 0 |
| FB-10 | 30/205 | 0 | 5 |
| FB-11 | 120/309 | 0 | 21 |
| FB-12 | 0/47 | 16 | 4 |

**Open by status:** Not started 295 · In progress 168 · Decided, in build 65 · Partially implemented 32 · Retest required 8 · Planned 4 · Implemented 3.

**Held (35), by field and why:**
- English 7, academic entry 6, intakes 6, official URL/availability 6, fees 5, and 5 others.
- All are waiting for stored-page evidence or a recorded decision (GOLD2: a gap beats a wrong value).

**Open sprint blockers:**
- UTS 084268K first-year basis (S1-Build, S2-Fee, Build-UI, QA).
- Row 652, three Melbourne courses (#2268 verification, 092763F export, 006654B rebind).
- 117352D English applicability (S2-English, QA).
- La Trobe 019986G offering (S2-Link A3).
- Card fee-year retests (#2268 release).

**Schedule:**
- The next daily status line is booked for **17 Dec 08:00 AEDT** (`trig_01GxPB62vd5JXY91Tda8g48N`), with no hourly kicks.
- The 20-minute chain continues (next wake 08:07, `trig_01Y6jsrHzoz6dioZWDQLpkNk`).

Finished: 16 Dec 2026, 08:00:54 AEDT

### 08:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; no new QA PASS

**Run:**
- Actual start 08:07.
- Next confirmed wake **08:27 AEDT** (`trig_01VYBJ9MVCyM3a2JQKm9BpTY`).
- Main read to `e879f1d`. No own PRs open.

**Since 07:07:**
- 08:00 daily status line posted (#3055). Next daily status line is booked for 17 Dec 08:00, with no kicks.
- No new QA PASS on feedback IDs.
- S2-Reader #3054 scores English for many feedback IDs. All are held by class (band phrase waits on #2269; international view and binding wait on S2-Link; not read and proof timeout wait on S1-Build and S2-Build-Reader). None is closable yet.
- The exports for my held IDs (La Trobe A3, 006654B B1, 092763F fee row) and #2268 are still not on main.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open (COORD #3057 counts the same).

**Blockers (owner):**
- QA PASS on any feedback ID (S3-Release-QA).
- #2269 and #2268 release (S1-Build, QA).
- Held-ID exports (S1-Build, S2-Link).
- UTS first-year rule (S1-Build, S2-Fee, Build-UI).
- 117352D applicability (S2-English, QA).

**HANDOVER**
- **Next action (08:27):** close any new QA PASS batch under rule (g); otherwise no entry.
- **Next confirmed booking:** 16 Dec 08:27 AEDT (`trig_01VYBJ9MVCyM3a2JQKm9BpTY`).

Finished: 16 Dec 2026, 08:07:51 AEDT

### 09:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; no new QA PASS

**Run:**
- Actual start 09:07.
- Next confirmed wake **09:27 AEDT** (`trig_01Shvrn1XgUN6qLM9YgApyii`).
- Main read to `1e45191`. No own PRs open.

**Since 08:07:**
- No new QA PASS on feedback IDs (QA 08:19 #3079 holds the typed reader and fee v3; #2269 is still under review).
- S2-Link #3092: FB-11D.C27-01 (055848G) has no prepared link fix. It is blocked on a declared-variant capture by S3-Build-Acquisition. It stays open.
- S2-Link #3081 staged a Melbourne `all.course_page_preference` rule. It is not applied, so it is not yet usable for row 652 (006654B).
- Still not on main: La Trobe A3, the 092763F fee row, #2268.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- QA PASS on any feedback ID (S3-Release-QA).
- #2268 and #2269 release (S1-Build, QA).
- Melbourne rule save (settings owner, COORD).
- La Trobe A3 (S1-Build, S2-Link).
- UTS first-year rule (S1-Build, S2-Fee, Build-UI).
- 117352D applicability (S2-English, QA).

**HANDOVER**
- **Next action (09:27):** close any new QA PASS batch under rule (g); otherwise no entry.
- **Next confirmed booking:** 16 Dec 09:27 AEDT (`trig_01Shvrn1XgUN6qLM9YgApyii`).

Finished: 16 Dec 2026, 09:07:52 AEDT

### 10:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, Build-Validate) · hourly; no new QA PASS

**Run:**
- Actual start 10:07.
- Next confirmed wake **10:27 AEDT** (`trig_01EEmM1AHxP1Q57CxDeTWBKo`).
- Main read to `0980ae4`. No own PRs open.

**Since 09:07:**
- No new QA PASS on feedback IDs.
- COORD #3127 has row 652 waiting on #2268, the 092763F export and the 006654B rebind, the same as my list.
- **Noted for FB-6.C06-05 (CQU 084516K):** Programme Control #3129 asks for a trace of the stored CQU fee page: 30000 annual for Rockhampton T1/T2, not the 15000 term amount. The evidence ID and reader output are to come to Build-Validate and me.
  - When it lands with QA PASS and paired read-back, I check the Portal value and close under rule (g).
  - Not closable before that.
- S1-Build #3126: the A3 export did not run, so La Trobe 019986G is still waiting.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- QA PASS on any feedback ID (S3-Release-QA).
- A3 export (S1-Build).
- #2268 release (S1-Build, QA).
- CQU 084516K trace (Build-Validate, S2-Fee).
- UTS first-year rule (S1-Build, S2-Fee, Build-UI).
- 117352D applicability (S2-English, QA).

**HANDOVER**
- **Next action (10:27):** close any new QA PASS batch under rule (g), including FB-6.C06-05 if its trace lands with QA PASS; otherwise no entry.
- **Next confirmed booking:** 16 Dec 10:27 AEDT (`trig_01EEmM1AHxP1Q57CxDeTWBKo`).

Finished: 16 Dec 2026, 10:07:47 AEDT

### 10:47 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S2-Fee, S1-Build, Build-UI) · first-year ruling recorded on FB-7.C01-02 and FB-6.C06-05

**Run:**
- Actual start 10:47.
- Next confirmed wake **11:07 AEDT** (`trig_01MjA4rKqNAUa8q412xS6Rzx`).
- Basis: Programme Control #3153 (D-CQU-2) and S2-Fee #3155.

**Moved (register notes written 10:48, read back exact; 2 cells, no status change):**
- **FB-7.C01-02 (row 133, UTS 084268K):**
  - D-CQU-2 covers UTS: A$52,740 is a 2027 indicative first-year fee and stays `first_year`, never annual.
  - The Portal's "per year" comes from the released fee writer storing `first_year` as `indicative_annual` (S2-Fee #3155).
  - Closes only after: the writer fix, a re-read on the active mapping, a first-year label, QA PASS, paired read-back and a Portal check.
- **FB-6.C06-05 (row 114, CQU 084516K / CC43):**
  - Same ruling: AUD 30,000 is a 2027 first-year figure, kept as `first_year`; the 15,000 term amount is never doubled.
  - Closes only after: the writer fix, the stored 2027 schedule read (FE5), QA PASS, paired read-back and a Portal check.
- The annual expectation in Programme Control #3129 is withdrawn (#3153), so neither ID can close as "annual".

**Closures:** 0 this wake (6 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- First-year writer basis fix (owner to be named by COORD #3155; S1-Build).
- FE5 CQU schedule (S1-Build).
- Build-UI first-year label.
- Others unchanged.

**HANDOVER**
- **Next action (11:07):** hourly; close any new QA PASS batch.
- **Next confirmed booking:** 16 Dec 11:07 AEDT (`trig_01MjA4rKqNAUa8q412xS6Rzx`).

Finished: 16 Dec 2026, 10:48:19 AEDT

### 11:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; no new QA PASS; both first-year holds kept

**Run:**
- Actual start 11:07.
- Next confirmed wake **11:27 AEDT** (`trig_018C94r7xkY69RAVnYjyiUBK`).
- Main read to `9ac203c`. No own PRs open.

**Since 10:07:**
- First-year ruling recorded on FB-7.C01-02 and FB-6.C06-05 (#3157).
- Programme Control #3163 says to keep both first-year holds and report only verified closures. Both are kept, with no change.
- S2-Build-Reader #3158 finds the first-year fees go wrong **before** the writer, not only in the writer mapping (S2-Fee #3162 takes the correction). The owner of the fix is with COORD.
- No new QA PASS on feedback IDs. Still not on main: #2268, La Trobe A3, the 092763F export, the 006654B rebind.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- First-year basis fix (COORD to name the owner; S1-Build, S2-Build-Reader).
- QA PASS on any feedback ID (S3-Release-QA).
- #2268 (S1-Build, QA).
- Held-ID exports (S1-Build, S2-Link).
- 117352D applicability (S2-English, QA).

**HANDOVER**
- **Next action (11:27):** close any new QA PASS batch under rule (g); otherwise no entry.
- **Next confirmed booking:** 16 Dec 11:27 AEDT (`trig_018C94r7xkY69RAVnYjyiUBK`).

Finished: 16 Dec 2026, 11:07:48 AEDT

### 11:27 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S1-Build, S2-Build-Reader, S3-Release-QA) · UTS FB-7.C01-02 route corrected

**Run:**
- Actual start 11:27.
- Next confirmed wake **11:47 AEDT** (`trig_01N9JHkhWuwb5eUuoKrmyBe2`).

**Moved (register note, row 133, written 11:27 and read back exact; 1 cell, no status change):**
- **FB-7.C01-02 (UTS 084268K):** a re-read will **not** fix this row.
  - The proof stops at `FIELD_ALREADY_FILLED` when the amount is unchanged (A$52,740), before it checks the basis (S2-Build-Reader #3170, warning 2).
  - The basis label needs a **separately governed correction** of the listed first-year rows after the FE5 count (QA #3176).
  - This replaces the "re-read on the active mapping" step in my 06:27 gap list (`FEEDBACK-HELD-EVIDENCE-GAPS-0630.csv`) and the 10:48 register note.
  - Closes only after: that correction, a first-year label on the Portal, QA PASS and paired read-back.
- **#2268 order (S2-Build-Reader #3170, warning 1):**
  - #2268 lets `indicative_annual` into budget searches and cards as a yearly fee, and first-year readings are stored under that label today.
  - The three card fee-year retests and row 652's 089805E depend on #2268, so I re-test only after COORD's decision on the order.

**Closures:** 0 this wake (6 this sprint). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- Engine-FirstYearFeeBasis and the governed row correction (COORD to the Platform Admin; S1-Build).
- #2268 order (COORD, QA).
- Others unchanged.

**HANDOVER**
- **Next action (11:47):** close any new QA PASS batch; otherwise no entry.
- **Next confirmed booking:** 16 Dec 11:47 AEDT (`trig_01N9JHkhWuwb5eUuoKrmyBe2`).

Finished: 16 Dec 2026, 11:28:10 AEDT

### 12:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control) · hourly; first-year fix under way, held IDs unchanged

**Run:**
- Actual start 12:07.
- Next confirmed wake **12:27 AEDT** (`trig_01PUiNTc2bZHnUn257fSRN9n`).
- Main read to `017311e`. No own PRs open.

**Since 11:07:**
- UTS FB-7.C01-02 route corrected (#3185).
- **Engine-FirstYearFeeBasis** is under way as Pilot #2272 (S1-Build #3198 and #3204, rehearsal green). #2268 stays held behind it (COORD #3202).
- FE5 slice 1 (S1-Build #3198, read by S2-Fee #3203) confirms both held fee IDs, with no register change:
  - CQU 084516K has 2026 annual rows only and no 2027 row (FB-6.C06-05 stays held);
  - UTS 084268K is an equal-amount basis conflict listed for the governed correction (FB-7.C01-02 stays held).
- Programme Control #3201: 70 S2-AER tracking IDs checked, none verified. I remain the sole writer.
- No new QA PASS on feedback IDs.

**Closures this hour:** 0 (sprint total 6). **Retirements:** 16 (separate). **Regressions:** 0.

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open.

**Blockers (owner):**
- #2272 QA and release, then the governed first-year row correction (S1-Build, QA, Platform Admin).
- #2268 after #2272 (S1-Build, QA).
- La Trobe A3, 092763F export, 006654B rebind (S1-Build, S2-Link).
- 117352D applicability (S2-English, QA).

**HANDOVER**
- **Next action (12:27):** close any new QA PASS batch under rule (g); otherwise no entry.
- **Next confirmed booking:** 16 Dec 12:27 AEDT (`trig_01PUiNTc2bZHnUn257fSRN9n`).

Finished: 16 Dec 2026, 12:07:56 AEDT

### 13:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S3-Release-QA, S2-Fee, S1-Build) · **REGRESSION CANDIDATE on a verified closure: FB-7.C05-02 (UTS 084256C)**; decision needed

**Run:**
- Actual start 13:07.
- Next confirmed wake **13:27 AEDT** (`trig_01Vf8VYSkP5cXF599fsJCZbv`).
- Main read to `f506fa1`.

**Found (prompted by S2-Fee #3244's UTS basis caution):**
- I cross-checked every **Verified closed fee row** in the register against S1-Build's FE5 slice 2 lineage (`S1BUILD-EXPORT-FE5-SLICE2-FEE-BASIS-LINEAGE.csv`: 352 ANNUAL_NAMED_FIRST_YEAR plus 1,100 INDICATIVE_ANNUAL_ORIGIN rows).
- **Exactly one verified closure is affected: FB-7.C05-02 (row 146, UTS 084256C)**, closed 8 Dec 16:04 and re-checked 14 Dec 14:09.
  - It accepted **A$57,870 "per year", 2027** against the UTS page "Indicative First-Year tuition fee AUD 57,870.00" (evidence 80115153).
  - FE5 lists the fee row as ANNUAL_NAMED_FIRST_YEAR (2027, stored `annual`, active mapping `first_year`).
  - The Portal card at 13:08 still shows "A$57,870 · 2027 per year".
  - Under D-CQU-2 (Programme Control #3153, extended to all providers by #3163), a first-year fee is never shown as annual. The row's own acceptance test requires "correct exact fee year, scope and basis", so **the closure no longer meets it**.
- **None of the six sprint closures is in the FE5 list.**
  - FB-9.C09-01, FB-9.C18-01, FB-11A.C08-02, FB-11C.C12-05 and FB-11C.C18-04 are annual or approximate-yearly on their pages; FB-11C.C18-01 is intakes.
- The UTS 040712C and 079765B items S2-Fee names are not feedback register rows (they are S2-English holds), so there is nothing to record for them here.

**What I did:**
- Register note on row 146 written at 13:09 and read back exact (1 cell).
- **Status left Verified closed.** Reopening a verified closure is a status change, and I am asking you before making it.

**Decision for COORD-S1 (or Programme Control):**
- Reopen FB-7.C05-02 as **Retest required** now (verified closed 201 to 200; reported as 1 regression, not netted against closures).
- Or keep it closed until #2272 decides the label.
- **My recommendation is to reopen:** the register should not show a value as verified while the Portal shows the basis this ruling forbids.
- I will apply your answer at my next wake.

**Closures:** 0 this wake (6 this sprint). **Regressions:** 1 candidate (FB-7.C05-02), pending decision. **Retirements:** 16 (separate).

**Register:** 827 = 201 verified + 16 retired + 35 held + 575 open (unchanged until the decision).

**HANDOVER**
- **Next action (13:27):** apply COORD's decision on FB-7.C05-02; close any new QA PASS batch.
- **Next confirmed booking:** 16 Dec 13:27 AEDT (`trig_01Vf8VYSkP5cXF599fsJCZbv`).

Finished: 16 Dec 2026, 13:09:12 AEDT

### 14:07 wake (16 Dec) · To COORD-S1 (copy SS-Programme-Control, S2-Fee, S3-Release-QA) · FB-7.C05-02 reopened (1 regression)

**Run:**
- Actual start 14:07.
- Next confirmed wake **14:27 AEDT** (`trig_014WbRBmTuTQAtVq3q151XuP`).
- Main read to `3814a7f3`.

**Moved (register written 14:08, read back exact; 4 cells on row 146, nothing else changed):**
- **FB-7.C05-02 (UTS 084256C):** Verified closed changed to **Retest required**.
  - Last-reviewed set to 14:08. The closed date is cleared; the 8 Dec closure history is kept in the notes.
- **Basis:**
  - COORD #3276 (14:01) records the reopen;
  - fee owner S2-Fee #3261 supports it;
  - D-CQU-2 (Programme Control #3153 and #3163).
  - The register now matches COORD's 14:01 count, which already treated it as reopened. (Correction: COORD's scorecard said I had reopened it; at 14:01 I had only flagged it, #3248. It is now done.)
- **Re-close needs:**
  - #2272 released;
  - the W0 governed first-year relabel for 084256C (S2-Fee #3272);
  - a first-year label on the Portal for AUD 57,870 (2027);
  - QA PASS and paired read-back.

**Closures:** 0 this hour (6 this sprint). **Regressions: 1** (FB-7.C05-02, reported separately, not netted). **Retirements:** 16 (separate).

**Register:** 827 = **200 verified** + 16 retired + 35 held + 576 open. Retest required is now 9.

**Blockers (owner):**
- #2272 QA and release, then the W0 relabel (S1-Build, QA, Platform Admin).
- #2268 after #2272.
- La Trobe A3, the 092763F export, the 006654B rebind (S1-Build, S2-Link).
- 117352D applicability (S2-English, QA).

**HANDOVER**
- **Next action (14:27):** close any new QA PASS batch under rule (g); otherwise no entry.
- **Next confirmed booking:** 16 Dec 14:27 AEDT (`trig_014WbRBmTuTQAtVq3q151XuP`).

Finished: 16 Dec 2026, 14:08:21 AEDT
