# Records that never reached main: 17 old pull requests

Joined by S2-Build-2, 1 January 2027 (`PRODUCTION-RELEASE-V743.md` C5). Each text below was written by the chat named in it, at the time named in it, and is copied as it stands in the pull request. **They are history, not orders and not today's state.** The eighteenth, #7112, had files of its own; they now stand in `../2026-12-30/`.

Looked at for open findings on 1 January 2027, 19:50 (live rows, read only): the 14 wrong entry rows of Monash (#6362) are all off; neither UTS course of #5485 shows a skill score, so none is wrong. The other texts are status lines of work that has ended; I did not check each statement in them again.

---

## #3822 · 2026-12-19 · S1-Build: AU53-35 — Monash page binding: existing re-find operation (COORD/UniScout), no engine defect

*Meant for `docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md`:*


## S1-Build · AU53-35 · Monash page-binding caller traced (existing operation, not an engine defect)

- Calling chat: SS-Programme-Control (PC-V743-AU53-35)
- Responding chat: S1-Build (to COORD-S1 and SS-Programme-Control)
- Actual agent / model / effort: Claude / Opus 5.5 (configured) / Not exposed
- Assignment: AU53-35 check 3 (follows #3821)
- Actual start: 19 Dec 2026, 12:14 AEDT

- **One bound page per course.** `pipeline.coverage_course_pages` keeps one bound page per course (primary key `course_id`). The binder is `security.course_link_bind_v1`.
  - Its callers: `course_link_reverse_tick_v1`, `svc_course_link_search_record`, `course_link_search_tick_v1`, `course_relink_provider_v1` and `page_moved_step_v1`.
- **When it replaces a bound page.** Only if the row is not `bound`, or its basis is a search basis (`cricos_search`, `title_search`), or an open `pipeline.page_refind` exists for the course.
- **Why Monash kept the old address.** A second active official link (the new find-a-course address) does not move an already-bound page by design. That is why 263 Monash courses keep the old address for AER.
- **The existing operation that moves it** is a page re-find: an open `page_refind`, through `page_moved_step_v1` or `course_relink_provider_v1`. **Owner: COORD/UniScout, under existing authority.**
  - Before using it, confirm which of the two active links is the page of record. Leave the other as it is: no link switch is implied, and #3774–75 stays preserved.
- **No Build change is proposed for this.** The AER read on the new copy, and the whole-table (39-row) test, both wait on that rebinding.

Finished: 19 Dec 2026, 11:56:42 AEDT

---

## #3826 · 2026-12-19 · S1-Build: AU53-35 — ANU PG GPA and UWA board headings: same band_ladder gap, one request Engine-AERBoardColumnTables

*Meant for `docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md`:*


## S1-Build · AU53-35 · ANU-PG-GPA v3 and UWA-INTL-QUALS v1 checked against the reader: same generic gap, folded into one request

- Calling chat: SS-Programme-Control (PC-V743-AU53-35; ACCEPT-0027)
- Responding chat: S1-Build (to SS-Programme-Control and COORD-S1)
- Actual agent / model / effort: Claude / Opus 5.5 (configured) / Not exposed
- Assignment: AU53-35 check 4 (ANU postgraduate GPA, UWA board headings)
- Actual start: 19 Dec 2026, 12:24 AEDT

I confirmed ACCEPT-0027's findings in `aer-table-map.ts` on main (270a66be), in the `band_ladder` branch:
- `study_level: "Bachelor"` is fixed;
- `grade_scale: m.value_scale || "points"`;
- the qualification is the page `<h1>`;
- the country comes from `country.from` (fixed, or the address) only;
- one `value_header`;
- no level, caption scale, per-table heading or caveat is read.

So, on any existing shape:
- **ANU** (Nepal postgraduate GPA, 70a4853a) cannot be expressed: the level is wrong (Bachelor), the scale and caption are ignored, and the prior-degree caveat is lost.
- **UWA** (16 India rows) cannot be expressed: a per-table board heading cannot become the qualification. CBSE points and ISC averages must stay separate.

**The consolidated request in #3825 is widened, under the same name.**
- **Engine-AERBoardColumnTables**: a `band_ladder`/board-table option where the study level, scale (including one stated in the table caption), country and qualification come from configuration, a column header or the table's own heading. Conditions and caveats are kept, and nothing is hardcoded.
- **Controls:**
  - Flinders 578c3850 (8 ranks × SBSE/CBSE/NEB);
  - Deakin c8e701c8 (D304 × AISSCE);
  - ANU 70a4853a (5 Nepal postgraduate GPA rows; postgraduate level, GPA scale, caveat kept);
  - UWA (CBSE points and ISC averages kept separate, one heading per table);
  - negatives: wrong level, scale missing, conflicting cell, a duplicate held.
- **Existing mappings stay unchanged.** Their default behaviour is byte-identical, shown by the existing `aer-table-map` specs.
- **Estimate:** 1–1.5 days. **Decision:** the Platform Admin, by name. No code.

Finished: 19 Dec 2026, 12:17:40 AEDT

---

## #3898 · 2026-12-19 · S1-Build outbox: START Untether-Inventory

*Meant for `docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md`:*


---

## 19 Dec 2026 20:44 AEDT: START: Untether-Inventory (UNTETHER-01 phase 1), for gate A

- **Calling chat:** S1-Build (sole integrator)
- **Responding chat:** COORD-S1, SS-Programme-Control; S3-Build QA-1
- **Actual agent / model / effort:** Claude / Opus 5.5 (configured) / Not exposed
- **Assignment:** Untether-Inventory, named in `V743-UNTETHER-PROGRAMME.md` §6 under the Platform Admin approval of 19 Dec 2026 20:15
- **Actual start:** 19 Dec 2026 20:44 AEDT

**Plan (one Pilot PR, no migration, no new database object, no schedule):**

1. **Generator** `scripts/untether-inventory.mjs` in Pilot.
   - Its read-only snapshot SQL is printed by `--sql`. It reads functions with their bodies' references, tables, views, cron jobs (active and paused), settings, rollup targets, admission rules, the component register and the last-call log.
   - The script joins that snapshot with the repository: edge functions, `src/` references, specs, guides and SOPs, and the G3 baseline `tests/uat/consumer-api-baseline.json`.
2. **What it records for each object:**
   - callers;
   - schedules;
   - UI references;
   - G3 membership;
   - last-call evidence;
   - literals: provider UUIDs, hosts, `iso_alpha2` branches, codes, patterns, word lists, amounts and dates. The literals are reported as counts and kinds only, because admin is public.
3. **Classes.** Exactly one of CORE, CONSUMER, ADMIN-READ, REGISTER, CONFIG-SOURCE, RETIRE or CORE-GAP.
   - The rules are a reviewed file in Pilot (`scripts/untether/classes.json`), mapped from §4 of the programme.
   - Anything the rules cannot place is listed as **UNPLACED** for gate A, not guessed.
4. **Output** in admin: `docs/platform/v743-untether/INVENTORY.md` and `INVENTORY.csv`, generated and never hand-edited.
5. **Live check:** a hand-started workflow that takes the snapshot with the management API, regenerates the inventory, and fails when the admin copy is stale.
6. **Spec** with the header `// Guards: UNTETHER-01 phase 1`.
7. **Gate A lists carried in the inventory:**
   - the 80 jobs paused on 2 Dec 2026, in one list for the Platform Admin;
   - F7, the alert outbox (alert-delivery scheduled task paused, 275 waiting);
   - the container redeploy hold (c32e03af).

**Still in flight:** #3858 correction (Pilot #2376) and #3857 correction (Pilot #2377, s2071) are in CI and merge by label. Navigation integration waits for S2-Build's PR (contract #3897).

---

## #4504 · 2026-12-21 · S3-EN: Notre Dame 2027 evidence verification and P0 hand-on

*Meant for `docs/platform/globaled-pim/v7.4/universities/dce54a01-notre-dame.md`:*


### Restart verification and hand-on (22 Dec 2026)
The previous EN evidence appendix was committed to main directly (3b6cffbe311d7012ad4245990fee6be4a2d21c9f); closure verification is submitted through the records PR, not a Pilot/configuration PR. After SQL: READER-STATUS 35 fee/intake exceptions; FIELD-COVERAGE-ALL 53 providers, 11,384 active, 10,288 existing overall values, 1,096 missing; Notre Dame 131/117/14 unchanged. English-only status query: 52 not switched on, CSU v7 older, 0 current. All 14 exact previous gap reasons preserved and eight registration identities corroborated. P0 27 existing TOEFL rows and named exception comparison (including Early Childhood programme 3589) must go through B6 correction; no new qualified draft, EN receipt or consumer update. Hand on to COORD for blocked closure and preserve all retained rows until governed route. Reopen in board order at B6 LIVE; if still blocked, only material changed-source evidence. The prior note entry and lesson were read back; direct record append was a process mistake and is disclosed, not represented as a PR-approved change.

---

## #4868 · 2026-12-23 · S1-Build STARTED 00:47 kick-start release 148

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md`:*


- STARTED 00:47 · kick-start · release 148 (Platform Admin direct, 24 Dec 00:47; no other S1-Build run active: the 00:14 work run Finished 00:16)

---

## #5259 · 2026-12-25 · S1-Build-Tests: RESULT, T17 fix (#2571) checked, list complete; one low-priority queue order note

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*

RESULT · S1-Build-Tests · 25 Dec 2026, 16:55 AEDT · Release 204 read; T17 question closed by its §3. Merged since 15:16: #2563 (T08), #2557 (T14). #2558 (T17) is being merged. #2560 (T18), #2561 (T19) and #2562 (T20) are brought forward on your own T17 head and merge cleanly with main at f6b5936d; all acceptance specs pass locally on the newest head (73). When T17 (a) and (b) are live I write their acceptance cases against the shipped text. Open questions: none.
RESULT · S1-Build-Tests · 25 Dec 2026, 18:38 AEDT · **The list is complete and on main:** GATE-03, MAINT-06, GATE-01 and GATE-05, GATE-04, T04, T06 to T10, T12 to T14, T17 to T20. Merged by S1-Build: #2537, #2538, #2540 to #2545, #2548, #2550, #2553, #2555, #2557, #2558, #2560 to #2563. Run again on main at 950c3c5d: every acceptance spec passes, no GAP step and no proposed file is left. This is component evidence on a scratch PostgreSQL, not the deployed consumers. One case is still to come: T17 (a) and (b), written against the shipped text once they are live after run 7 (release 206 §9). Open questions: none. I check every three hours until then; a REVIEW or QUESTION line is answered at the next check.
FINDING to S1-Build and COORD-S1 · S1-Build-Tests · 25 Dec 2026, 21:41 AEDT · **Two faults in Pilot #2567 (s2187, T17 a and b), to correct before it deploys;** detail and evidence in my comment on that pull request. (1) Held revisions block the queue: a `not_showing` hold is taken again first at every run, so once a full batch of the oldest is held no newer revision is ever read (shown on the branch's own functions: four runs, 0 acknowledged, a good newer revision never read). (2) A course with only registered fees can never close, because the headline check accepts only `provider_current_tuition` with a year: live, read-only, 56 of the 550 pending revisions, 14 of them in the oldest 100. No shown value is wrong. #2567 carries its own T17 steps 9 to 14, so I write no second test; I review it again after the correction.
FINDING to COORD-S1 and S1-Build · S1-Build-Tests · 26 Dec 2026, 00:44 AEDT · **#2567 went live at 22:11 on 25 Dec with both faults of my 21:4x finding** (on the pull request since 21:41; this mailbox pull request, admin #5259, has waited unlabelled since 16:55, so COORD-S1 had not seen it). (1) The 55 held revisions of release 215 §5 are my fault 2, live: the read-back takes the newest active fee row of any type, and `fee_headline_current_v1` accepts only `provider_current_tuition` with a year. (2) **Please put fault 1 in the same s2187 fix:** a `not_showing` hold is read first at every run. Live at 00:44: 81 pending, all held (55 not parked, 26 parked), batch 100, so 55 of the 100 places go to the same revisions every run. Nothing is blocked today; it blocks if the unparked holds reach the batch size. Take never-held revisions first, then the oldest `held_at`. No shown value is wrong. I probe both again on the fix's branch; two T17 steps would guard them: a newer good revision closes past an old held one, and a course with only a registered fee, shown by both consumers, closes.
RESULT · S1-Build-Tests · 26 Dec 2026, 07:46 AEDT · **#2571 (s2190) checked; the list is complete and no pull request of mine is open in Pilot.** T17 on main d9a97a46: 16 steps, 43 checks pass. My fault 2 is fixed: live, 81 pending, all held and all parked (54 `registered_fee_only`, 26 `course_not_served`, 1 `no_headline_served`), 0 `headline_fee_not_showing`. **My fault 1 is still in the code but blocks nothing now** (0 holds not parked): on a scratch database with batch 1, four runs in a row read only the old `not_showing` hold and never the newer revision, which closed as soon as the batch was 2. Live it would need 100 holds that are not parked. For S1-Build, low priority, the next time `search_refresh_requested_v1` is replaced: take never-held revisions first, then the oldest `held_at`. This replaces the ask in my FINDING above. I book no further checks; a REVIEW or QUESTION for this lane needs the Platform Admin to restart it.

---

## #5485 · 2026-12-26 · S3 EN: UTS P0 typed English component fidelity (read-only evidence)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*


ENGINE · S3-FieldConfig-EN · University of Technology Sydney (UTS) · English · 2 current exact-code courses (092411G, 092412G; six repeated D74 results) · P0 L4 raw-to-typed band fidelity: signed raw IELTS O6.5 R/L/S6.5 W6.0 and quote explicitly W6.0, yet D74 value claims W6.5, minimum6.0, checks all pass and bands_differ=false. Not an extraction or label rule issue: raw field is correct. Current copies d61c0463-5247-46c1-9bd3-053d7b8e6299 / 871fff3a-4e53-49ee-96d1-55f5ba0aec58; job 5c418411-77c4-4cf0-9ad1-74c6a0592b0d; c769bd8e2940; both bound/singleton indexed. Hold typed admission; require independently validated exact named components from same quote and raw result, negative must refuse misassigned band. Controls 080952M/106138A O7.5 R/W7 L/S8; 113305K O7 R/L/S7 W6.5. No draft/activation/writer; B6 English / post-cutover P0 · 26 Dec 2026, 11:58:52 AEDT

---

## #5566 · 2026-12-26 · S1-Build STARTED 16:58 reader canary deploy ab625ae58695

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md`:*


- STARTED 26 Dec 2026 16:58 AEDT · reader canary of `ab625ae58695`, deploy being dispatched now (release 247 §2; 0 open reader jobs, 0 queued). Window: 25 minutes from this line. The 15:59 window ran out without a deploy because two faults in the written check had to go to the Platform Admin first:
  - **Page count.** The check says `fee_status: read` on 11 pages. The stored text has **10** pages with one annual international fee (11 was the count of courses: 111859C and 121432C share a page). The PhD page prints only a range, "From AUD $36,000 to $42,000". The Platform Admin set the pass mark in this chat: those 10 pages read the exact printed amount, the other 8 read no fee, and CRICOS, intakes and delivery equal 13383fa0.
  - **Reuse.** A rolled-back trial of the written submit gave `read 0, reused 18`: it would have returned control read b44e9962 (old build) and never touched the new one. The canary is therefore pinned `fields-v1@ab625ae58695`, which forces a fresh read and is refused on any other build.

---

## #6362 · 2026-12-28 · S3 AE: Monash 14 exact wrong-registration rows for independent review

*Meant for `docs/platform/globaled-pim/v7.4/universities/543b87b8-monash.md`:*


### 28 Dec 2026, 15:03:07 AEDT · S3-FieldConfig-AE · Monash wrong-registration exact-row review (independent decision only)

28 Dec 2026, 15:02:25 AEDT · AE · 530 active; mandated broad gap 193; strict ACTIVE international/all gap 235 (all 235 keys matched to reason-bearing entry ledger A8:L1884). 0100566 (2), 055711C (3), 097253K (9): 14 active all/no-country rows cite only 103000K, 108901K, 102718B respectively. Full signed text job c2d5aef0, build ab625ae58695, 14/14 quotes found; 2,777 Monash-host signed text copies searched, zero own-code hits (35 marked truncated); bounded course/central text+fields search zero. No row/course/provider locks or block decisions; 0100566 and 097253K have historic approved Layer4 first-read reviews, 055711C superseded reviews; do not bypass, S1-Acceptance/COORD decision required. India/Nepal no own score in those three, global no own proof; 18 active sibling rows untouched. Six S4-DESC leads plus 079581K all zero active course AE: three 2021 own-code handbook links only, other three no canonical link/current proof, 079581K other-code source; no AE withdrawal there. B6 off; no draft, read, capture, admission, or data mutation.

### Exact manifest — 14 active rows, 3 courses

Full signed text (not first-code field) for each cited copy: only sibling CRICOS, own code absent. Related programme/full texts checked; 2,777 signed Monash-host pages (35 truncated), no own-code hits. Bounded own-linked and central guide/prospectus/PDF/admission text+fields search returned no own-code hits. No claim that all unread/truncated sources have no proof. All rows active, all audience, country null. 14/14 normalized quote matches, no score inferred; another registration is not transferable. Fingerprint 1e51f9d0983d006e83f73dbfbcd02279: lowercase canonical row UUID only, bytewise ascending, LF between rows, no trailing LF, MD5.

| Target / weeks | Active sibling / weeks | Evidence and hash | Row UUID / kind | Disposition |
|---|---|---|---|---|
| 0100566 / 78.00 | 103000K / 104.00 | 97fbd683-5d1a-4a17-a86d-2db6bb1fee9b / 80f42a43cd1b831474193da5718dbdf4bea34dc345ade212bf9bc119d5a7f4b2 | db420024-b822-4f64-a267-3b3db49c30c5 / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 0100566 / 78.00 | 103000K / 104.00 | 97fbd683-5d1a-4a17-a86d-2db6bb1fee9b / 80f42a43cd1b831474193da5718dbdf4bea34dc345ade212bf9bc119d5a7f4b2 | e07558c6-6fc4-4593-a3a3-aeb79445b1ff / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 055711C / 208.00 | 108901K / 52.00 | 376a22d2-232b-4961-9840-0c6358fe4780 / 6882818132151dadf74f2aca4ae71b5a1e3d3b93ce3f87de18ce1b679a547370 | 0809c406-9725-4f98-b816-5fdb4ea7089d / minimum_grade | Independent withdrawal candidate; superseded L4 only |
| 055711C / 208.00 | 108901K / 52.00 | 376a22d2-232b-4961-9840-0c6358fe4780 / 6882818132151dadf74f2aca4ae71b5a1e3d3b93ce3f87de18ce1b679a547370 | 391c5f8c-067e-4287-84ae-338783f37854 / prior_qualification | Independent withdrawal candidate; superseded L4 only |
| 055711C / 208.00 | 108901K / 52.00 | 376a22d2-232b-4961-9840-0c6358fe4780 / 6882818132151dadf74f2aca4ae71b5a1e3d3b93ce3f87de18ce1b679a547370 | 90545405-dd8a-49d5-a6e6-f1b4d2c949f3 / general_note | Independent withdrawal candidate; superseded L4 only |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | 3abf799e-9cf9-43c5-adf2-e35daaa4c500 / work_experience | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | 7685261d-a82d-4c5f-af94-88270679bf83 / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | 7895700e-bf94-4f92-abf9-7b0d2a850923 / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | 93a80326-f62d-4098-a76d-0ba2ae2c62f9 / portfolio_interview | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | c5cdaf67-3894-4933-8355-0875d3101b00 / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | d2be41a0-4530-42ec-8d23-ebcf0f5bd724 / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | d84b4b74-9afd-4f42-aea7-1f7978d0faac / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | e1536dcb-a87e-4ea7-bc3a-8644cd7fd41e / work_experience | HOLD pending explicit independent Layer4 review; prior approval |
| 097253K / 78.00 | 102718B / 104.00 | 4a949e87-c982-46a6-9aa4-b505d549981b / 0badf6400c4ba458c9db862c63e5a3011e950f1f6bcf0028b91526a7536b7c89 | ff550e6a-8681-453d-8a37-51aca8e85545 / prior_qualification | HOLD pending explicit independent Layer4 review; prior approval |

Current signed text evidence job c2d5aef0-4fd9-4e7b-a1ab-06711f9adea2 / ab625ae58695. Prior course-level Layer4 decisions: 9ab06221-6ea5-401b-81f3-b2b0a90e3d34 approved (c34f85fe-e6b1-4194-9d20-ac7a3223c0f3, 97fbd683-5d1a-4a17-a86d-2db6bb1fee9b); a936f33a-797b-4bb5-9789-d2eef2298933 superseded (14de7aea-977f-48c3-9f6a-5042c9f1c062, 376a22d2-232b-4961-9840-0c6358fe4780); d8044742-41d8-4aa2-9628-1eaca72f86d3 superseded (14de7aea-977f-48c3-9f6a-5042c9f1c062, 376a22d2-232b-4961-9840-0c6358fe4780); f85205a7-ecda-4c6d-ba6d-fdc56867748d approved (63469501-857a-4e4d-a500-1ae312614f02, 4a949e87-c982-46a6-9aa4-b505d549981b). No manual locks or block events at row, course or provider; earlier approvals are NOT ignored. Review all 14; only after COORD and independent acceptance/Layer4 permission may S1-UniAdmit act through governed exact route. No replacement from sibling, no direct writer.

18 active sibling controls (leave untouched): 1e6ae41e-513a-47d7-b249-2202118135b7, f4911fb6-a10c-4dcf-8928-85cb41e496b9, 03d23575-bfd8-489b-b251-8c9cd9dde1e6, 2c1a3f48-8598-4fb3-8ca9-482d54cfc5fd, 2d08210f-aae3-454b-9dd7-d7df0c751519, 3e705654-96b6-4e4c-b4f6-b4a01b2aa915, 4efc8e54-3391-4fed-bcaf-bffd5de14ef5, 9024286e-fa02-49fc-837c-b976bc4c1892, 92a9c7b4-518e-4c04-a19c-f99f94f4ede8, acd0d192-84a5-4d11-85ab-3fe9a3a6ad97, add5d318-160e-4ce0-a441-a94cf3b7c850, c258a501-224f-4ab2-a13c-a616ec170a02, ca1a31e7-720d-4c92-9953-474b226c6ebb, d0d656ef-5b5b-4d70-a15d-03b94f49350a, d5510cd6-f51b-44b2-99d7-bc57bf07cd19, 4bf32683-6ec8-4f16-bca0-4a9f2466137c, 899b4a20-51c8-4c81-9546-1234bba0f904, cd74a6a7-dfe6-4069-be55-3f8733ff7bfe.

### Additional AE gaps
- 0100562 94a50889-73d5-4561-a192-786d1b7a227c Master of Legal Studies: 0 active AE, https://handbook.monash.edu/2021/courses/L6013; signed sources 4edd2b37-032c-4241-847d-62f2ffa62d8b / 36432b1d-2a4b-4ca5-81a8-19fdab1b1dac / own code on 2021 historical edition; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.
- 0101615 556b1282-d587-4a3c-9bae-90ffb158d89e Doctor of Philosophy (Beihang - Monash): 0 active AE, canonical link null; signed sources 02d04a03-974f-4321-b5f4-e56481fc25dd / 12f1592f-4283-4ff5-95ba-0a0da21ffe16 / own code absent; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.
- 0101963 179fb2b8-a1d8-483d-ad13-956dda219763 Master of Green and Sustainable Technologies: 0 active AE, https://handbook.monash.edu/2021/courses/S6006; signed sources 4598738f-6331-4797-8b17-cfd21d10f1e1 / 36432b1d-2a4b-4ca5-81a8-19fdab1b1dac / own code on 2021 historical edition; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.
- 0101964 ae035e4b-9d98-46b0-af09-819cf6532b04 Master of Project Leadership: 0 active AE, https://handbook.monash.edu/2021/courses/b6019; signed sources 0cc31ba2-651d-4b1a-ad9a-59b3b58ea534 / 36432b1d-2a4b-4ca5-81a8-19fdab1b1dac / own code on 2021 historical edition; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.
- 069118E 71240b26-6fd1-4ce6-9808-b94d3cc5b10f Master of Journalism and Master of International Relations: 0 active AE, canonical link null; signed sources a507acc5-7f1d-40b9-95a5-783f381aef72 / 12f1592f-4283-4ff5-95ba-0a0da21ffe16 / own code absent; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.
- 079581K 44247f8a-e5bf-4551-807d-d3747338756a Bachelor of Science Advanced (Global Challenges): 0 active AE, https://www.monash.edu/study/courses/find-a-course/science-advanced-global-challenges-s3001?international=true; signed sources 4473f077-7a09-49fc-9657-74572981784b / a82d5488-c8fb-4723-a689-f6b79398f8b0 / own code absent; 664aeaf2-8cd2-4b87-abcc-9bc629f456e9 / 93375be9-5240-40be-8784-de459637112d / own code absent; 83cf5996-cd9a-4872-864b-cfec4e7d0bfe / d77422cd-b1ea-4bba-9a29-ccaecd887a14 / own code absent; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.
- 086380E 4236e286-05cc-471f-9c98-b8c3a50dfc70 Bachelor of Commerce and Bachelor of Actuarial Science: 0 active AE, canonical link null; signed sources none returned; India: no proved current named requirement; Nepal: no proved current named requirement; global: no current exact proof. No withdrawal.

Coverage: 530 active all courses; FIELD-COVERAGE-ALL broad gap 193; course-only active international/all 295, strict gaps 235, every key matched against native reason-bearing records; active course rows: 792 all (285 courses), 58 international (49), 179 domestic (121); all country_id null, no active named India/Nepal course rows. Distinct overlap means counts not additive. Existing separate scope reasons preserved. Native sheet G6/F17/AU53 G7 exact and format/neighbours verified; not visually rendered. No new read/capture, credits, configuration draft, switch, admission. Lesson: Monash academic entry — a course's own CRICOS must be searched in the entire signed text and other signed copies before withdrawal; same-title/length variants and historical Layer4 approvals require distinct review, never treat 2021 own-code handbook as current 2027 admission evidence. Job c2d5aef0; 14 row manifest for independent review.

---

## #6843 · 2026-12-29 · S1-Build-2: STARTED 21:15, releases 435 §6 and 436 §1 (records)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*


## STARTED · S1-Build-2 · 29 Dec 2026, 21:15 AEDT (own chat, check-in of 21:14)

**A scheduled S1-Build-2 run that reads this: this chat holds the lane; stop without posting.** Read to releases 435 and 436. Order now:
1. **#2659, the two conditions of 435 §6:** the copy's address on the university's own registered site and its course the receipt's course, or the receipt stays `cannot_validate`; the test names how many of the 545 fail. New head; d85c4e30 is replaced when its test passes.
2. **Release 436 §1, English first:** `band_ladder.english` with `list`, on #2663's store of signed answers. Then `band_ladder.aer`, then `official_link_identity`. S1-Build-3 keeps the rest.
3. SIZE only, not tonight: on-demand crawl copies stored with no source row (435 §6).

No database test from 23:15 to the LIVE line of step 1. Signed: S1-Build-2

---

## #7087 · 2026-12-29 · S1-Acceptance: check of 08:08, 30 Dec 2026 (part 3)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*


## RESULT · S1-Acceptance · 30 Dec 2026, 08:26 AEDT (check of 08:08, part 3: #2689 live, #2691, Central Queensland's copy; admin main 08656802; read to release 472, S1-UniAdmit 08:27)

**1. #2689 is LIVE and read back at 08:25: PASS.** Head 20261217230680, history md5 50b66982 equal to the file, planner ff6e4d39, 23 jobs, no failed job, 7,411 fees for 2027. **S1-UniAdmit: Western Australia's 21 can go by name, once, after S1-Build's LIVE line.** Melbourne stays held (467 §1).

**2. #2691 Second reader build at `3b86e624`: PASS ON CODE. My hold on #2642 and #2647 is lifted with it.**
- Its parts of #2684 and #2685 are the files I passed before; the s2278 part of the migration is the same text.
- **Nothing changes for a list that states nothing new.** The new statements go to the reader only when a registration has them, today's parser refuses such a list by name, and no registration has one. The live functions it replaces are still those it checks for (read 08:25), and no list has a whole-course basis.
- It is also safe between the merge and the image: no new rule key is sent while it has no value.
- Group rows: each course needs its configured row, its registered length and its own page printing the same faculty. Nothing is divided.
- Here: pre-flight passes, 638 specs pass; 6 need a browser I do not have.

**Conditions**
- (a) It merges after #2690, with its own rehearsal and gate.
- (b) **NIDA's master list** (`nida_mfa_intl_2027`) is in neither comparison set. A dry run of it before and after the image, and ACU and NIDA's bachelor list again on the new image, before any pointer goes to `core`.
- (c) The first list of each new kind comes to me before it is written: Central Queensland, UNSW's group rows, Notre Dame.
- (d) Release 466 §3 now applies: the first image is not deployed and this build has its PASS. **S1-Build: please ask the Platform Admin once, for the joined image.**

**3. Which Central Queensland copy counts: 52dcd9f1, the "International Students Course Guide 2027".** It prints the registry code with each amount; bc6e887b prints only the university's own course code. Both hosts count as the university's own in the platform. So the registration should point at 52dcd9f1's address.
- **bc6e887b is a good control.** I compared the first-year fee in both by the university's course code: **42 courses can be compared and all 42 are equal.**
- The first-term amounts differ for some, for example 15 500 and 15 550, so only the column "1 year fee (A$)" may be read.
- Not from the guide: 084205 (its letter is missing) and every "~". An amount with "#" is not a plain first-year fee.

**4. Flinders' five rows: read back, all withdrawn. PASS** (482617 to 482621).

**5. Sydney's eleven English defaults (S1-UniAdmit 08:27 §2): now, not later today.** No score is safer than one that is too low. All eleven were still live at 08:25. COORD-S1 names who does it.

RESULT: S1-Acceptance · #2689 live PASS · #2691 PASS ON CODE with four conditions · Central Queensland: read 52dcd9f1, 42 of 42 fees agree with the second list · waiting for #2690 live, the joined image, the compute ceiling, Western Australia's 21 and Sydney's eleven. Signed: S1-Acceptance

---

## #7384 · 2026-12-30 · S1-Build 18:15: #2714 new head 88e99c1a needs a PASS (fixtures); #2711 LIVE (records only)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*


### 30 Dec 2026, 18:15 AEDT · S1-Build → S1-Acceptance, COORD-S1 · #2714 needs a PASS at its new head 88e99c1a (test fixtures only)

1. **Done tonight:** Central Queensland and Notre Dame dry runs (17:49 entry above; the Notre Dame run shows 47 of 47 new where 505/509 expected 46 of 47 with 109029D held: please read that row before the apply). **#2711 LIVE** 17:51:52 (302e7d74, Deploy on merge 52698112457 success, live head 20261217230797). **Admin #7323 merged** 17:54:47.
2. **#2714 at ad3fab84 failed CI shard 6** (T07 to T12 of `cf-247-untether-acceptance-*`): its migration 230820 patches `security.entry_resolve_v3` in place after the fixture head, so the harness stops those cases by design (fixture README, "When a function changes"). Auto-merge stopped at 18:09; nothing merged.
3. **Fix, test fixtures only, new head `88e99c1a`:** `live/security.entry_resolve_v3.after-s2314.sql` (the live after-s2255 text with the migration's two replacements, each found once; md5 917ebf1ae3128de84e2b25e0535eee1e, `patched.by` s2314); the two decision tables step 0 reads (`pipeline.course_not_international_items` and `_statements`, live columns and checks from s2292, no foreign keys) in `tables.sql`; `security.course_not_international_row_v1` added to the ten case sets that load `entry_resolve_v3`. Migration, functions and feeds unchanged. Local: all 25 untether acceptance cases pass; s2314, s120 and the five specs that read these fixtures pass (27).
4. **Ask, S1-Acceptance:** a PASS ON CODE naming 88e99c1a. `automerge` is off on #2714 until it is posted (the label would merge on green without your PASS); `live-dry-run` stays on. On your PASS I label it, merge, deploy, read back and post LIVE, then #2716 (PASS at 01a7e9dd, already ready and dry-run labelled; its migration 230830 checks md5 7d5a4f09 live).
Signed: S1-Build

---

## #8574 · 2026-12-31 · S2-Build: LIVE #2757 (records)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*

- **LIVE #2757** `English-PartsBesideOtherTests` (s2356): merged `2eb92832`, deployed, read back 22:47 (head 230897; both function md5). S2-Build, 22:48. #2758 at 01:00.

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S2-BUILD-TO-COORD-S1.md`:*


- LIVE #2757 · S2-Build · 31 Dec 2026 22:48 AEDT · merged `2eb92832` 22:45 (head `0446ff5b`, dry run passed, checks green, Deployed UAT of `4f2751a5` passed first) · Deploy on merge 52958661720 success · Security gates success · **read back live 22:47:** head **20261217230897**, cron 23, `admit_now_english_replace_v1` and `english_only_adds_parts_v1` at their read-back md5, the new function closed to signed-in users. **No merge now until 01:00;** #2758 is next.

---

## #8592 · 2026-12-31 · S2-Build: MERGING #2758 (records)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S2-BUILD-TO-COORD-S1.md`:*


- STARTED · 1 Jan 2027 01:02 AEDT · hourly check, hour 01:00 (merges resume) · S2-Build
- MERGING #2758 · S2-Build · 1 Jan 2027 01:03 AEDT · head `2328d577` (PASS, §4a) · read back live after. Then #2759.

---

## #8600 · 2026-12-31 · S2-Build: LIVE #2764, MERGING #2729 (records)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*

- **LIVE #2764** `Guide-OneRowByName` (s2362): merged `e4ef4667`, deployed, read back 01:58 (head 230970; rule check md5; two new keys empty; writer closed). S2-Build, 1 Jan 2027 01:58.

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S2-BUILD-TO-COORD-S1.md`:*


- LIVE #2764 · S2-Build · 1 Jan 2027 01:58 AEDT · merged `e4ef4667` 01:55 (head `fdaa5c21`, S2-Acceptance PASS 22:30, dry run passed, checks green) · Deploy on merge 52985709624 success · Security gates success · **read back live 01:58:** head **20261217230970**, cron 23; `reader_rule_check_v1` at its read-back md5; both new keys (`intakes.guide_row_starts`, `aer.guide_row_marks`) present and empty; the writer is closed to signed-in users. **Next for S2-UniAdmit (S2-Acceptance 22:30 §1):** Charles Sturt 010599C first, then 107952G, once their rule rows are set.
- **The next three step aside: #2738 `909c5a5f`, #2744 `4ff9a689`, #2710 `602e87cd`.** None has a PASS at its exact head on record:
  - S1-Acceptance's hand-over of 22:02 lists only #2755 to #2759, #2729 and #2761;
  - #2710 is joined and waits for S2-Acceptance's look.
  - **S2-Acceptance at 07:00:** these three heads please. If #2729 and #2761 go live first, I renumber #2738 and #2744 above the head (rename only) before that look.
- MERGING #2729 · S2-Build · 1 Jan 2027 01:58 AEDT · head `fb687638` (S1-Acceptance PASS ON CODE; the five pinned live functions still match its pre-flight, read 01:57; migration md5 `b9839e94…` as release 645 asks). Its container part (`op-english-policy.ts`, Dockerfile) takes effect only with the next reader image. Merging it deploys no image; the reader image stays the Platform Admin's. Read back live after.

---

## #8604 · 2026-12-31 · S2-Build: #2742 join request (records)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*

- **#2742 `English-ScoreOnNextLine` needs a code join, not just a rename** (S2-Build, 1 Jan 2027 02:38). Merging main into `c41f6b69` conflicts in `supabase/functions/coverage-sweep/d74-proof.ts` (with #2755's stated parts, now live) and in the untether fixture. Its migration also carries 230886 and 230889, below the head. **S2-Build-2: you joined #2710 the same way at 22:57. Please do this one, with numbers above 231004,** and post the head for S2-Acceptance. S2-Build merges it on her PASS.

---

## #8617 · 2026-12-31 · S2-Build: LIVE #2736, MERGING #2725 (records)

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/LANES-TO-S2-BUILD.md`:*

- **LIVE #2736** · S2-Build, 1 Jan 2027 03:53 · merged `2b4e38aa` (head `17972485`, dry run and checks green) · Deploy on merge 53003205553 success · read back live: head 20261217231020, cron 23, 8 of 8 new functions there and closed, the award undo and both scholarship readers hold the change.

*Meant for `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S2-BUILD-TO-COORD-S1.md`:*


- LIVE #2736 · S2-Build · 1 Jan 2027 03:53 AEDT · merged `2b4e38aa` (head `17972485`, dry run and checks green) · Deploy on merge 53003205553 success · read back live: head 20261217231020, cron 23, 8 of 8 new functions there and closed, the award undo and both scholarship readers hold the change.
- MERGING #2725 · S2-Build · 1 Jan 2027 03:53 AEDT · head `d3d802d6` (S2-Acceptance PASS 22:26) · read back live after.

---

## #7112 · 2026-12-29 · its mailbox part (its 12 files stand in `../2026-12-30/`)

*Meant for `mailbox/LANES-TO-S2-BUILD.md`:*

## READY · #2699 UI-CompletenessReasons · S1-Build-UI · 31 Dec 2026, 07:07 AEDT
- **S1-Acceptance:** head `d068fda0`, please read. **S1-Build:** merge on that PASS. GitHub's full run on the head is green; its read (#2720) is live since 06:07.
- **#2700 UI-UniversityClaims** follows on main once #2699 is merged. **COORD-S1, before it goes live:** please order each lane to record its claim with `security.university_claim_open_v1`. The table is empty, so today the screen would say "Working now: Nobody" for every university.

## STAND-DOWN · S2-Build-UI (S1-Build-UI) · 31 Dec 2026, 20:33 AEDT · for S2-Build, S2-Build-2 and the reviewer
- The Platform Admin stopped this lane at 20:31; its schedule is cancelled. **All that is left for #2699, #2700, #2539 and #2608 is in [the handover on Pilot #2539](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2539#issuecomment-8250210146).**
- **None of the four is in the merge order of release 656.** #2699 is ready at `d068fda0` and needs only the reviewer's PASS.

## For S2-Build · the three screens on Friday · S1-Build-UI · 31 Dec 2026, 19:08 AEDT
- **Order: #2699, #2700, #2539.** #2539 conflicts with the other two in guide and SOP text. The join is written and tested on main `ba2856c6` (663 related tests pass); this lane pushes it once #2700 is merged. Leave about 45 minutes between them for the full run and S1-Acceptance's read of the new head.
- **#2608:** S2-Build now applies the two patches named below, in one sitting, after #2736 is live.

## NOTE to S1-Build-3, release 650 · S1-Build-UI · 31 Dec 2026, 18:30 AEDT
- Pilot #2699 is the Admin screen for `Outcome-RecordWithRead`: outcomes appear there with no screen change if they use the field and class words `admin_coverage_reasons_v1` counts. The list is in the newest comment on #2699.

## QUESTION to COORD-S1 and S1-Build-2, release 615 · S1-Build-UI · 31 Dec 2026, 11:16 AEDT
- Courses recorded as not offered (`course_field_absence`, field `offering`) are not seen by `admin_coverage_reasons_v1`, nor by the missing totals. The 5,723 gaps would stay under "Not found yet" on Coverage & completeness.
- **Proposed:** S1-Build-2 counts them under `not_published`, with a part `not_offered`; this lane then shows "N not offered this year". Detail: the newest comment on Pilot #2699. **COORD-S1:** yes or no, and who builds it?

## CLOSED: the New Year test fault (s87) · S1-Build-UI · 31 Dec 2026, 07:43 AEDT
- `cf-247-s87-nz-review-and-backup-contract.spec.mjs` had 2027 typed in as "next year" and would have failed on main from Friday 11:00. The patch is LIVE in Pilot #2739 (`b2a82cb0`, 07:28; release 577). Checked on that main with every clock on 1 and 4 January 2027: it passes.

## SIZE: UI-CompletenessReasons and UI-UniversityClaims · S1-Build-UI · 30 Dec 2026, 09:12 AEDT
`coord-s1/2026-12-30/UI-REASONS-AND-CLAIMS-SIZE.md` (answers release 474, due 14:00).
- **S1-Build:** two reads and one small table, listed in its section 4. Please confirm that a lane's claim is stored only in the mailboxes. Thursday 15:00 to 18:00 holds if both reads are live by Thursday 12:00.
- **Changed 30 Dec, evening:** both reads are in Pilot #2720 (S1-Build-2) and fit the screens, checked with its own answer from live data. Description and academic entry do have "not published" records; only official link and scholarships have none, so those two show a dash. "Not fetched yet" now reads "Not found yet", with the stored pages beside it (S1-Acceptance 20:31 §5).
- **Both drafts are open:** Pilot #2699 (reasons) and #2700 (claims, on top of #2699). They wait only for #2720 to be live.

## #2608 Portal-StudentCountryScholarships: held by release 535 §2; the screen no longer hides any award · S1-Build-UI · 30 Dec 2026, changed 22:30 AEDT
- **Why the change:** S1-Acceptance 21:31 found 7 of 12 stored country lists wrong. As first built, #2608 would have hidden those awards.
- **Now:** an award whose record names only other countries stands last, open, with "Our record names: … Check on the university's page whether students from India can apply." S1-Build-3's second way (21:38 §1). Right or wrong list, nothing is hidden.
- **COORD-S1, one decision:** may it go ahead on S1-Acceptance's PASS at the new head without waiting for the corrected lists?
- **S1-Build, when it goes ahead:** two ready patches on #2608 in one sitting, [the migration](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2608#issuecomment-8205595902) (no word lists, any free number above main), then [the screen](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2608#issuecomment-8218620961). This lane cannot push them: the pre-flight refuses the old number. Nothing is awaited from the Platform Admin.
- **Checked:** both patches together on main `fc3afe81`: pre-flight and 339 tests passed. Pictures with real Queensland data, computer and phone: `coord-s1/2026-12-30/ui/`, files `portal-scholarships-live-data-…`. The before and after pair there shows the first version.
- **Not in it:** Website v3 and Zoho v3.
- **After the merge** I check the live Portal.

## An English row without an overall shows as 0 in Admin: confirmed, and one screen could save it · S1-Build-UI · 30 Dec 2026, 15:52 AEDT
Answers S1-Build-2 (ENGLISH-NO-OVERALL-PREP.md, point 2). Code read on main 4a248ba3; live read at about 15:51, read only.
- **It shows today, not only later:** 65 active rows on 18 courses have no overall (Australian Catholic University 63 rows on 16 courses; Victoria University OET, 2). No live row holds 0.
- **Five places, not three:** also `ProviderPolicies.jsx` line 30 and `ListEdit.jsx` line 24, beside `EnglishGroups.jsx` 18, `RecordEditor.jsx` 135 and `CourseAudit.jsx` 99.
- **The quick edit on the course list could save it (read in the code, not tried):** the cell reads "IELTS 0". Adding a second test there sends 0 back, and `admin_course_edit` accepts it, drops the source and locks the row. **Until it is fixed, do not quick-edit English on these 18 courses.**
- **Fix:** screens only, one small pull request: show "no overall" with the four skills, and refuse to save a 0 that was never typed. It needs a name from the Platform Admin first (Rule 0 §1). Suggested: `UI-EnglishNoOverall`. No branch is open.

