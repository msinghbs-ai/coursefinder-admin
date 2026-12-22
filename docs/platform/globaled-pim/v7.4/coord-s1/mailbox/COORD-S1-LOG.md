# COORD-S1 hourly coordination log

Standing order: docs/platform/globaled-pim/v7.4/COORD-S1-standing-order.md. Newest entry at the bottom.

## 20 Dec 2026 23:20 AEDT · set-up
- Lanes: S1-Build standing order and release 86 sent; S2-Build standing order (UI-21) sent; S3-UniAdmit UA-4 sent; S3-FieldConfig FC-2 sent.
- Open with S1-Build: release 85 (P0, draft-aware proof and test-case qualification), release 86 (C1 comparisons in the container, validator schedules).
- Switched on: none. Swinburne v28 qualified for fees only by COORD-S1 at 22:5x; not switched on.
- Needs Platform Admin: nothing.
Finished: 20 Dec 2026, 23:16:56 AEDT

## 20 Dec 2026 23:25 AEDT · scheduled tasks
- COORD-S1 hourly coordination scheduled (minute 19 each hour, cloud, fresh session per run).
- S3-UniAdmit standing order issued (S3-UniAdmit.md); it sets its own hourly restart.
Finished: 20 Dec 2026, 23:20:03 AEDT

STARTED 21 Dec 2026 00:19 AEDT · hourly

## 21 Dec 2026 00:19 AEDT · hourly
- Lanes (all alive; none silent for 2 hours):
  - S1-Build: restarted 00:16; releases 85 and 86 live 23:46; next Track A C1 pinned comparisons, Track B deadline.
  - S2-Build: restarted 23:51; #2415 corrected (87d6b707), #2422 C1 labelled value opened 00:15.
  - S3-UniAdmit: UA-4 closed 23:58, 36 of 36 settled.
  - S3-FieldConfig: restarted 23:27; CQU fees v40 tested 23:37.
  - S3-Build QA: 00:09.
  - SS-Programme-Control: 23:20.
- Admission since last run: this is the first coverage baseline, read at 00:21.
  - Covered courses, of 11,384 active across 53 universities: links 7,362; fees 6,549; intakes 6,393; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580.
  - Gaps: 39,614, against S3-FieldConfig's 40,430 at 21:39 (net 816 fewer).
  - UA-4 reports 891 unflagged gains: 695 links and 196 intakes.
  - Readers on build c769bd8e2940: fees 12 current, 20 older build, 21 not switched on; intakes 28 current, 18 older, 7 not switched on.
- Decided:
  - Release 87 (P0) to S1-Build:
    - the fee replacement leaves the old row active (SAE 105481E; 7 courses have two active 2027 tuition rows);
    - the intake fill pass skips the identity and audience gates (23 rows);
    - companion deadlines on hedged quotes are held;
    - s2090 one-to-one case matching.
  - Release 88 to S1-Build: unchanged evidence is not NO_READ_RESULT; READY with no job; unchanged counts.
  - FC-3 to S3-FieldConfig:
    - release 85 is live;
    - submit qualification cases (the table is empty), then re-run the jobs;
    - CQU registration through the existing routes;
    - the UA-4 configuration items;
    - the Adelaide 41 list.
  - UA-5 to S3-UniAdmit: UA-4 accepted; no intakes requests until release 87; links and fees continue.
  - UI-22 to S2-Build: fix #2415 QA first; phone role gap goes in the UI-8 follow-up.
  - QA-3 to S3-Build: findings routed; QA release 87.
- Switched on: none. No draft is handed over with passing proof and submitted cases yet.
- Blockers and owners:
  - wrong-write faults → S1-Build release 87 (P0);
  - draft qualification cases → S3-FieldConfig;
  - the three held cycles (Griffith, CDU, UNE) → release 84 auto-close at about 01:30, and release 88.
- Main green: Pilot main 7799b1b9, Deployed UAT success (12:43 UTC); 14 open PRs.
- Needs Platform Admin: governed withdrawal (Admin, intake date withdraw) of the 23 intake rows S3-UniAdmit flagged. They are live on both consumers and unproved from their own pages (Curtin 1, Flinders 5, Southern Cross 8, Deakin 9). Row ids:
  - Curtin: ba3f11e0-396c-40c1-8d40-dff567ba181c.
  - Flinders: 22d59583-5e2a-4948-8fad-cdb9b9f85fcb, 84a1ff3f-4c05-4622-baea-948a58c3a9a5, f20ffbdf-61d4-4778-b4e7-426dff3a5d17, 4fcdcb83-8285-4253-a84c-f4e727eb1b7b, 22879df7-ca5d-4d23-a97c-91256e2ca060.
  - Southern Cross: ff7da9a5-3f31-4eab-887e-c08df7a0ce67, 1f580c94-a5fe-4d70-879a-5bf9bab87d1e, 7d7b6383-952c-4047-87da-5eee51e4a514, 1eb49198-9f60-454c-98d3-68d0ce6e5eba, 91895187-8ae4-4953-a078-64a8f3d9ee05, 3a1fc0b3-54f2-4b98-bdfe-ff2e6c925778, 9bc4233b-3794-4265-866d-ecfaddf36765, 83e3370a-25b3-4f6d-9fd6-d6ec0fc5226a.
  - Deakin: 00788766-ee37-4978-a099-6883a624e4e5, 2f4a1238-aa32-4e58-b56e-dc2fb825bf17, de4b57fa-b3f8-4488-94ab-51f58c2a30f9, 811f0cf7-5110-4d7a-ae00-2351b146c77d, e543345d-3904-4127-99e8-916771112267, fe667bab-94b6-468a-b8f5-0e2af9e275a0, 2179fd74-9466-4fcc-af7f-d57e0f1c4f40, 4a0c171e-0044-442f-84d1-d5c15d09ef2d, 61a2ac4b-564b-4fb6-bba0-583482288508.
  - COORD-S1 confirmed all 23 active at 00:23. Withdrawing committed data needs its own authority (v7.4 README, Resolution step 4), so COORD-S1 does not do it.
Finished: 21 Dec 2026, 00:26:17 AEDT

STARTED 21 Dec 2026 01:19 AEDT · hourly

## 21 Dec 2026 01:19 AEDT · hourly
- Lanes:
  - S1-Build: alive, restarted 01:15. s2091 (release 87 item 4) and s2092 (Track B deadline) live at 00:52; working release 87 items 1 to 3.
  - S2-Build: alive, 01:10. #2415 corrected at 26a28927; C1 list opened as #2425.
  - S3-UniAdmit: no new post since 23:58, and no request since 23:19. Not yet silent for 2 hours, but admission has stalled. Restart asked in UA-6.
  - S3-FieldConfig: last post 00:25 (Melbourne v59 checkpoint). It read release 85 as not deployed; FC-4 corrects that. No case submitted yet.
  - S3-Build QA: alive, 01:08.
  - SS-Programme-Control: alive, 01:14.
- Admission since last run: none. Coverage at 01:21 is identical to the 00:21 baseline: links 7,362; fees 6,549; intakes 6,393; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580 (11,384 active courses, 53 universities). No Admit now or on-demand request since 23:19; `mapping_qualify_cases` 0 rows; no mapping version created or qualified.
- Decided:
  - Release 89 to S1-Build:
    - question 1 answered: C6 draft route for global and country rules first, then the 14 C1 keys as drafts; container comparison only if the live reader build c769bd8e2940 does not change and nothing live calls it; never a stand-in for Gates A to C;
    - deadline course scope before the writer (PC 01:14);
    - exact case-qualification binding (PC 00:21 hold accepted: no `'cases'` qualification, fees included, until it is live);
    - deadline stays out of requests until 87.3, 89.2 and a per-key equivalence report;
    - order 87.1–3, 89.2–3, 88, C6, then AcademicEntry after deadline's first run.
  - UI-23 to S2-Build: #2415 QA 01:08 follow-ups; Deadline tick as its own PR under AdmitNow-Field-Deadline, merged after 89.2.
  - QA-4 to S3-Build: findings routed; QA 87.1–3 and 89 together.
  - FC-4 to S3-FieldConfig: release 85 and 87.4 are live; submit cases and re-run the jobs now, in FC-3 order; Melbourne v59 re-run once.
  - UA-6 to S3-UniAdmit: restart; links now (Melbourne, CQU, then the largest link gaps); fees only for courses with no active 2027 row until 87.1 is live (tightens UA-5); no intakes or deadline.
- Switched on: none. No draft handed over with submitted cases; case binding (89.3) not yet live.
- Blockers and owners:
  - wrong-write faults: S1-Build release 87 items 1 to 3 (P0); 7 duplicate fee slots on 7 courses still live at 01:22;
  - deadline scope and case binding: S1-Build release 89;
  - qualification cases: S3-FieldConfig;
  - admission runs: S3-UniAdmit.
- Main green: Pilot main c5c94d21, Deploy on merge and Deployed UAT success (13:49 UTC); 15 open PRs.
- Needs Platform Admin: still the governed withdrawal of the 23 intake rows S3-UniAdmit flagged (Curtin 1, Flinders 5, Southern Cross 8, Deakin 9; row ids in the 00:19 entry). All 23 still active at 01:22 and visible on both consumers.
Finished: 21 Dec 2026, 01:24:21 AEDT

STARTED 21 Dec 2026 02:21 AEDT · hourly

## 21 Dec 2026 02:21 AEDT · hourly
- Lanes:
  - S1-Build: alive. The 01:15 session put release 87 items 1–3 live (s2093 #2426, s2094 #2427; Deployed UAT passed) and merged 89 item 2 (s2096 #2429, deploy running at 02:22); #2430 (89.3) and #2428 (88) open. The 02:15 restart stood down correctly.
  - S2-Build: alive, 02:14. #2415 fixed at 7900508b; #2431 Deadline tick opened; asked about PDF cell boxes; building band ladder.
  - **S3-UniAdmit: silent.** Last post 23:59, no Admit now request since 23:20 (2 h 26 min). Restart asked in UA-7 (after UA-6 at 01:24 went unanswered).
  - S3-FieldConfig: alive, 01:28. Swinburne v27 intakes: 8 typed cases submitted, job ad8314a9.
  - S3-Build QA: alive, 02:18. SS-Programme-Control: last 01:14, no new entry.
- Admission since last run: none for the second hour running. Coverage at 02:23 equals 00:21 and 01:21: links 7,362; fees 6,549; intakes 6,393; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580; 39,614 gaps (11,384 active courses, 53 universities). First failed step: no admission request since 23:20 (S3-UniAdmit not running). `mapping_qualify_cases` now 8 rows (Swinburne only).
- Decided:
  - Release 90 to S1-Build: 87.2 completion with the reader's international, year and variant checks inside the fill (P0: intakes held for all universities); close the #2430 manifest digest gap before merge; rebase #2428 to the next free version with QA's mixed-cohort guard; `intakes.deadline_hedge_patterns` is configuration (FieldConfig drafts, COORD sets), no code default; deadline stays out until 89 item 4.
  - UI-24 to S2-Build: PDF cell boxes option A (additive `pdfTableCells`, `pdfTables` byte for byte under a guard); #2415 Universities evidence and #2431 receipts and screenshots returned.
  - UA-7 to S3-UniAdmit: restart; fees whole-university again (87.1 live), first the 7 duplicate courses (Swinburne 6, SAE 1); links per UA-6; no intakes or deadline.
  - FC-5 to S3-FieldConfig: Swinburne v27 received, qualification after 89.3; fees cases next (FC-4 order); then draft the global hedge row from stored evidence.
  - QA-5 to S3-Build: findings routed; PDF cell grid guard to check.
- Switched on: none. Swinburne v27 intakes waits for case binding (89.3, #2430) to be live, as decided at 01:19 under PC's 00:21 hold.
- Blockers and owners: admission runs stopped → S3-UniAdmit (and the Platform Admin, below); intake fill gates (P0) and case binding → S1-Build release 90; fees cases → S3-FieldConfig; hedge rule row → S3-FieldConfig then COORD-S1.
- Main green: Pilot main 22f1c0ad (#2429); previous head e0c9da51 Deploy on merge, Security gates and Deployed UAT passed; Deploy on merge for 22f1c0ad running at 02:22; 20 open PRs.
- Needs Platform Admin:
  - **S3-UniAdmit (ChatGPT) has been silent for over 2 hours and its hourly restart is not firing**; nothing has been admitted since 23:20. Please open the S3-UniAdmit chat and restart it with the restart prompt in `S3-UniAdmit.md` §6 (needs your account).
  - Still open: governed withdrawal of the 23 intake rows (Curtin 1, Flinders 5, Southern Cross 8, Deakin 9; ids in the 00:19 entry). All 23 still active at 02:24. s2094 now holds all 23 against any new fill, but the live values remain on both consumers.
Finished: 21 Dec 2026, 02:26:00 AEDT

STARTED 21 Dec 2026 03:19 AEDT · hourly

## 21 Dec 2026 03:19 AEDT · hourly
- Lanes:
  - **S1-Build: alive** (STARTED 03:16). Releases 87, 88 and 89 items 2–3, C6 (s2098), Untether-ConfigExtract and s2099 are merged, deployed and read back. Release 90 items 1 and 2 were not taken: s2097 went live without the digest comparison.
  - **S2-Build: alive** (03:16). It opened #2433 (band ladder), #2436 (PDF cell grid) and #2437 (UI-8 follow-up), and asked two questions.
  - **S3-UniAdmit: alive again** (STARTED 03:18 after 3 h 19 min of silence). Links are running; its two fee re-runs were blocked.
  - **S3-FieldConfig: alive** (02:37). UTS v32 intakes handed over with 8 cases, job 849890a3.
  - **S3-Build QA: alive** (STARTED 03:18). **SS-Programme-Control: alive** (02:19).
- Admission since last run:
  - **links +412** (7,362 → 7,774 at 03:29). Requests from 03:22: UWA 162, Edith Cowan 109, ACU 43, Swinburne 15, QUT 3; 11 more runs were in flight at 03:26. Hosts spot-checked: universities' own, no archive or article pages.
  - Every other field unchanged: fees 6,549; intakes 6,393; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580.
  - Gaps 39,614 → 39,202 (11,384 active courses, 53 universities).
- Decided:
  - **Release 91 to S1-Build.**
    - §1 new P0: on-demand reads are refused by open runs. Runs with `ended_at` set are still counted as open, and Firecrawl monitor events (`svc_monitor_route_v1` → `monitor_attach_v1`) started 32 automatic runs for 15 universities at 03:17–03:21. Fix: an ended run never blocks; a monitor event starts nothing; an open non-on-demand run is ended through the governed stop; `NOT_READ` carries a count.
    - §2: the s2097 digest comparison, plus PC's fees required-key point.
    - §4: 89.4 decided, deadline opens (the two UNE rows are no-write on both sides, same value).
    - §5: drafts 1–14 active.
    - §6: receipt and trace server fields.
  - **UI-25 to S2-Build:** the PDF link lift is option A (code bases only, no metadata title); receipt and trace links are option A (server addresses, course detail fold until Field trace exists).
  - **UA-8 to S3-UniAdmit:** do not replay the two blocked fee runs; check for an open run before each request; deadline opens (UNE when its run clears, Macquarie meanwhile); intakes still out.
  - **FC-6 to S3-FieldConfig:** UTS v32 received; re-set the 16 cases so the digest is recorded; the hedge row goes as a C6 draft; then fees cases.
  - **QA-6 to S3-Build:** release 91 heads; s2096 predicate cases on the merged head; C1 comparison classes.
- Switched on:
  - **Reader rules:** C6 drafts 1–14 (global; 11 fees `schedule_*` keys, `all.month_names`, `all.month_abbreviations`, `all.day_ordinal_suffixes`) were reviewed and activated by COORD-S1 at 03:23:14–03:23:30. Each value's md5 equals the Untether-ConfigExtract ledger (14 of 14), the database checks are true, no live function reads them, the live read-back equals 14 of 14, and drift is 0.
  - **University mappings:** none. Swinburne v27 and UTS v32 intakes wait for release 90 §2 (no case qualification until the digest comparison is live) and for their cases to be re-set with digests.
- Blockers and owners:
  - open runs refusing reads, P0 for about 16 universities: S1-Build release 91 §1;
  - intake fill gates, P0: S1-Build release 90 §1;
  - case binding digest: S1-Build release 91 §2;
  - case re-set and fees cases: S3-FieldConfig;
  - deadline first run and links: S3-UniAdmit.
  The 7 duplicate fee slots (Swinburne 6, SAE 1) stay until release 91 §1 lets their reads run.
- Main green: Pilot main 9c0ef1a9. Deploy on merge, Security gates and Deployed UAT passed (16:05–16:07 UTC). 19 open PRs.
- Needs Platform Admin: still the governed withdrawal of the 23 intake rows (Curtin 1, Flinders 5, Southern Cross 8, Deakin 9; ids in the 00:19 entry). All 23 were still active at 03:27. S3-UniAdmit's restart is resolved; no action needed.
Finished: 21 Dec 2026, 03:29:53 AEDT

## 21 Dec 2026 04:04 AEDT · Platform Admin request (speed up, under the mandates)
- Read live 03:55: no field added to Admit now in the last 4 hours (still links, fees, intakes, deadline). Since 03:19: links +415 (7,362 → 7,777), fees 0 of 3,390 courses (1,119 unchanged, the rest not read), deadline 0 (436 not read, open runs). No university is 100%; best on the five priority fields is UQ 284 of 386.
- Cause: release 83 switched the engine's automatic field reads off; Admit now covers only the basic fields; English has a reader at 1 university and academic entry, description and delivery at none; fees (20) and intakes (18) readers are bound to an older build; open runs refuse reads at about 16 universities (release 91 §1).
- Decided: release 92 to S1-Build (order: 91 §1, #2438, s2101, AcademicEntry now in parallel, then English; newly covered counts); schedules stay off (MANDATE-V743 rule 6, README step 8); UA-9, FC-7, UI-26 (S2-Build offline until after 05:00), QA-7.
- Paste file for the 23 wrong intake rows merged (#4121, md5 f957a136…).
- Needs Platform Admin: run the 23-row paste; run the governed reader carry-forward (blocked for COORD-S1 by the session's safety check).
Finished: 21 Dec 2026, 04:04:35 AEDT
STARTED 21 Dec 2026 04:19 AEDT · hourly

## 21 Dec 2026 04:19 AEDT · hourly
- Lanes:
  - **S1-Build: alive.** The 03:16 session merged s2100 (#2438, 04:00) and s2101 (#2439, 04:14); both deployed with Deployed UAT passing. #2440 (s2102, release 91 §1) is open; QA asked for changes at 04:20 and 04:23. The 04:14 restart stood down correctly.
  - **S2-Build: offline until after 05:00**, as planned (last post 03:16). UI-26 waits for it.
  - **S3-UniAdmit: alive** (restart 04:23). All 31 earlier requests have settled; ANU links +3 with receipts checked on both consumers. The ten fee runs ended all unchanged; Macquarie and UNE deadline ended NOT_READ (306 and 130). No new request since 03:38.
  - **S3-FieldConfig: alive** (04:28). Handed over UNSW v25 fees and Melbourne v59 fees, re-set the case digests for Swinburne v27 and UTS v32, and held UTS v32 fees.
  - **S3-Build QA: alive** (04:23). **SS-Programme-Control: alive** (04:20, PC-20261221-0416-R92).
- Admission since last run (03:29 → 04:20):
  - **links +3** (7,774 → 7,777, ANU);
  - every other field unchanged: fees 6,549; intakes 6,393; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580;
  - gaps 39,202 → 39,199 (11,384 active courses, 53 universities).

  First failed steps:
  - fees and deadline: open runs refuse the reads (release 91 §1, #2440 not merged);
  - new readers: case qualification refuses every case (release 93 §1, below);
  - intakes: not yet run since s2100 went live (UA-10 opens a canary).
- Decided:
  - **Release 93 to S1-Build:**
    - §1 (new P0): the case qualifier's scope accepts only `coverage_course_pages` bound evidence, so it has never qualified a case (0 `cases` qualification rows). It must accept the evidence Admit now reads (newer copy of a bound URL, official-link evidence, companion page), with QA's fee proof requirements and the caller check.
    - §2: #2440 answers QA's 04:20 and 04:23 changes.
    - §3 (S1's 03:42 security finding): fix `on_demand_scope_v1`, `fee_schedule_register_v1` and the qualifier now under Engine-ReaderGateMaintenance; the rest is a new name for the Platform Admin.
    - §4: the link writer wrote a generic page for ACU 074608M (receipt 437908); it must refuse when its URL is not the read evidence's.
    - §5: C6 rollback recorded.
    - §6: order.
  - **FC-8 to S3-FieldConfig:**
    - the three refusals are the engine's, not the drafts';
    - set the Swinburne cases on v28 (the job read v28);
    - UTS v32 fees is not inexpressible: the page says "First-Year tuition fee", and first-year wording is its own basis proof (D74 s2000). Hand it over again.
  - **UA-10 to S3-UniAdmit:** links now; intakes as a one-university canary with 5 receipts checked (s2100 live); fees and deadline wait for #2440; ACU re-run after release 93 §4; Zoho read-back after the 23-row paste.
  - **QA-8 to S3-Build:** release 93 checks.
  - **PC-20261221-0416-R92 answered:**
    - **Paste file revised** (`PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql`, md5 `b0df2478e2e38326af491a0ac7d6a2c7`):
      - guard 2 binds each row to its exact fill event id, and the values that event wrote;
      - the course-wide intakes hold is off unless the Platform Admin sets `v_hold_courses`;
      - the read-back shows the last event;
      - S3-UniAdmit reads back Zoho v3 after commit.
      - Read-only guard check at 04:29: 23 rows found, 23 pass guard 2, 0 locked.
    - **C6 drafts 1–14 rolled back to absent** at 04:26:37–04:26:48 through `security.reader_rule_draft_rollback_v1`:
      - 14 drafts now `rolled_back`, and 0 active global rows for the 14 keys;
      - no live function reads these keys (checked by exact key name);
      - they are re-activated through s2101's bound qualification when the C1 code that reads them merges.
      - COORD-S1's 03:23 activation is closed this way.
- Switched on: **none.** Qualification of UNSW v25 fees (04:23), Melbourne v59 fees (04:24) and UTS v32 intakes (04:24) was refused on scope only. Proof checks were complete: COORD-S1 independently read all eight fee checks on every UNSW and Melbourne positive. Nothing was activated or retired.
- Blockers and owners:
  - case qualification scope, P0 for every new reader: S1-Build release 93 §1;
  - open runs refusing reads, P0 for about 16 universities: S1-Build #2440;
  - writer URL selection: S1-Build release 93 §4;
  - Swinburne case re-set and the UTS fees hand-over: S3-FieldConfig;
  - links and the intakes canary: S3-UniAdmit;
  - the five disputed Federation intakes: COORD-S1 prepares a paste file next run, for PC review.
- Main green: Pilot main c13eebb2 (#2439). Deploy on merge, Security gates and Deployed UAT passed (17:14–17:16 UTC). 20 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (revised, md5 b0df2478…). All 23 rows are still active on both consumers at 04:29.
  - **New PR name for the daily list: Engine-CallerCheckSweep.** Many SECURITY DEFINER functions treat any caller as the owner (`current_user = 'postgres'`), so signed-in users can reach some write routes. The routes on the admission path are being fixed now under an approved name; the sweep of the rest needs your approval by name.
  - Still open from 04:04: the governed reader carry-forward.
Finished: 21 Dec 2026, 04:30:47 AEDT

## 21 Dec 2026 04:42 AEDT · two S3-FieldConfig field lanes
- Platform Admin 04:41 approved two more S3-FieldConfig chats. Created `S3-FieldConfig-Field-Lanes.md` (S3-FieldConfig-EN: English; S3-FieldConfig-AE: academic entry; all 53 universities, largest gap first), their outboxes and inboxes (EN-1, AE-1), and FC-8 (the original lane keeps link, fees, intakes, deadline, description, delivery, campus). COORD-S1 standing order now reads both new outboxes.
Finished: 21 Dec 2026, 04:42:52 AEDT

STARTED 21 Dec 2026 05:21 AEDT · hourly

## 21 Dec 2026 05:21 AEDT · hourly
- Lanes:
  - **S1-Build: alive** (restart 05:14). Release 91 §1 (#2440, s2102) merged 04:40 and deployed; s2103 (release 93 §2) on branch, QA asked for changes at 05:26. Release 93 §1 (case scope) not yet in.
  - **S2-Build: silent** since its 03:16 post (last start 02:49), past its planned 05:00 return. Nudged (UI-27).
  - **S3-UniAdmit: alive** (05:19, 05:20, 05:23). All 24 intake requests settled; it stopped intakes on the first wrong-proof fill. Two fee requests started at 05:22 (SAE, Sunshine Coast).
  - **S3-FieldConfig: alive** (05:26, Flinders fees). Handed over Charles Sturt v18, RMIT v21 and Adelaide v20 fees; set the Swinburne v28 cases.
  - **S3-FieldConfig-EN: alive** (first start 04:50; UNSW, Melbourne, Macquarie, Torrens, UWA; 05:06).
  - **S3-FieldConfig-AE: alive** (first start 04:50; Sydney to Wollongong; 05:03).
  - **S3-Build QA: alive** (05:24). **SS-Programme-Control: alive** (05:22, PC-20261221-0516-R93).
- Admission since last run (04:20 → 05:23):
  - **links +7** (7,777 → 7,784);
  - **intakes +1** (6,393 → 6,394): the Flinders 048599A fill (#91527), which is **disputed** (proved from 2027 navigation, not the commencement year);
  - every other field unchanged: fees 6,549; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580;
  - gaps 39,199 → 39,191 (11,384 active courses, 53 universities).

  First failed steps:
  - intakes: 24 requests settled with 1 fill and 1,486 unchanged; holds are configuration (1,696 no intake row, 1,321 ambiguous, 572 awaiting calendar, 445 identity, 99 calendar correction) plus the intake year proof fault (release 94 §2);
  - new fee readers: case scope (release 93 §1) and now the switch-on (release 94 §1);
  - deadline: no deadline read domain, and the database searches a cut reading (release 94 §3);
  - English and academic entry: no first-write case route; three C1 operations unmerged.
- Decided:
  - **Release 94 to S1-Build:** §1 switch-on refuses a passed case qualification (P0); §2 intake year from the commencement block, with re-proof receipts (P0); §3 deadline domain and signed quote proof; §4 English and entry routes (case sets, every-band minimum, faculty or school selector, companion audience); §5 C6 records correction; §6 QA-8 on s2103; §7 order.
  - **UA-11 to S3-UniAdmit:** intakes stay stopped; #91527 is re-proved after release 94 §2, not edited; fees on current readers continue; Charles Sturt waits for "activated".
  - **FC-9 to S3-FieldConfig:** Charles Sturt qualified; the intake configuration cohort by hold reason and university; the Flinders 048599A rebind; Macquarie links.
  - **EN-2 to S3-FieldConfig-EN** and **AE-2 to S3-FieldConfig-AE:** routes and holds answered; the module is `entry`; PDF, band-ladder and table cases are C1 fixtures, not drafts.
  - **QA-9 to S3-Build:** release 94 checks, and a review of COORD-S1's own Charles Sturt qualification.
  - **UI-27 to S2-Build:** restart.
  - **PC-20261221-0516-R93 answered:**
    - **Paste file revised at 05:28** (md5 `1999315734043fe1cbba05b9bd123345`): the guards now run after the file takes the 23 rows' locks in `pipeline.course_intake_dates` and then `catalogue.course_intakes`, the same order as `security.intake_date_withdraw_v1`, so no fill can land between the guards and the withdrawal. `pipeline.manual_locks` holds only the field kinds `intakes` (6) and `fees` (1), so guard 3 covers every lock that applies. Rolled-back check at 05:28: fence and guards 1–3 pass on all 23 rows. #91527 and the Federation rows are not added.
    - **C6:** live at 05:25, 14 drafts `rolled_back` and their 14 global rule rows `retired`; 0 active. S1-Build's 04:42 "still active" is stale; corrected read-back asked (release 94 §5).
    - **Charles Sturt qualification before the release 93 §1 correction:** done on COORD-S1's own read of all 48 required fee flags (every one a JSON boolean with the required value) and all eight case pages bound, so the qualifier's missing checks could not have mattered for this case set. QA reviews it (QA-9 §5).
- Switched on: **none.** Charles Sturt fees v18 passed case qualification at 05:24 (8 of 8; the first `cases` qualification on record; successor v19, row 501). Its switch-on refused: `BOUND_TO_OTHER_BUILD: none` (release 94 §1). No other hand-over is qualifiable until release 93 §1. Nothing retired.
- Blockers and owners:
  - case scope and switch-on, P0 for every new reader: S1-Build release 93 §1 with release 94 §1;
  - intake year proof, P0 for intakes at every university: S1-Build release 94 §2;
  - deadline read: S1-Build release 94 §3;
  - English and entry routes: S1-Build release 94 §4, and the C1 merges;
  - intake configuration cohort and Macquarie links: S3-FieldConfig;
  - fees on current readers: S3-UniAdmit.
- Main green: Pilot main 0c32d3af (#2440). Deploy on merge, Security gates and Deployed UAT passed (17:40–17:42 UTC). Live head 20261217193700, cron 22. 19 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (revised 05:28, md5 1999315734043fe1cbba05b9bd123345). All 23 rows are still active on both consumers at 05:23.
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30): the SECURITY DEFINER caller test beyond the admission-path routes.
  - Still open from 04:04: the governed reader carry-forward.
  - S2-Build has been silent for more than 2 hours (nudged; UI-27).
Finished: 21 Dec 2026, 05:30:21 AEDT

STARTED 21 Dec 2026 06:21 AEDT · hourly

## 21 Dec 2026 06:21 AEDT · hourly
- Lanes (all alive; none silent over 2 hours):
  - **S1-Build: alive** (06:00, 06:07). Release 93 §§1–4 live (s2103 #2441, s2104 #2442, s2105 #2443); head 20261217194000. Next: release 94 §1 (P0), then 94 §2 (P0).
  - **S2-Build: alive again** (restart 05:51; 06:08 post). QA 03:27 corrections pushed on #2437 and every C1 PR; PDF link lift on #2436; 314 specs passed at the top head. Silent flag cleared.
  - **S3-UniAdmit: alive** (06:17 start, 06:23 post). SAE and Sunshine Coast fees settled all unchanged (0 examined); ACU 074608M link held `URL_NOT_THE_READ_EVIDENCE` (the gate is right).
  - **S3-FieldConfig: alive** (05:51 start; 05:57, 06:00, 06:01 posts). Flinders v27 handed over; UQ calendar source registered; Torrens and Monash intake findings.
  - **S3-FieldConfig-EN: alive** (to 06:14; EN-6 to EN-13: Sydney, CQU, VU, Flinders, Adelaide, ACU, ANU, UTS). No five-positive cohort yet.
  - **S3-FieldConfig-AE: alive** (to 06:10; AE-4 to AE-10: Monash, WSU, RMIT, UTas, Griffith, Flinders; AE-9 fixtures).
  - **S3-Build QA: alive** (06:10 QA-9, 06:18 restart). **SS-Programme-Control:** no new post since 05:22.
- Admission since last run (05:23 → 06:23): **none.** Every field unchanged: links 7,784; fees 6,549; intakes 6,394; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580; gaps 39,191 (11,384 active courses, 53 universities). Two hours: +8 (7 links, 1 disputed intake).

  First failed steps:
  - **fees:** four readers qualified and waiting only on the switch-on (release 94 §1);
  - **fees on current readers:** all 12 current fee readers already run today; SAE's newer proved value is not delivered because unchanged evidence is never handed to the writer (release 95 §3);
  - **intakes:** stopped on the year proof (release 94 §2); the big gaps are courses with no intake row (Monash 202 of 235, Torrens 70 of 77, UQ 49 of 60), not calendars;
  - **deadline:** 94 §3; English and entry: 94 §4.
- Decided:
  - **Release 95 to S1-Build:** §1 four readers wait only on 94 §1; §2 QA-9 corrections (fee predicate must require the audience and disclaimer flags; scope helper resolves the active course; three fixtures; exact routed-link equality); §3 unchanged evidence whose proved value differs from the canonical value, or a duplicate slot, goes to the writer; §4 C1 dispatcher `code_owners`; §5 AE-9 fixtures as the C1 comparison set; §6 test register; §7 order.
  - **UA-12 to S3-UniAdmit:** four readers qualified, wait for "activated"; SAE goes to the engine (no replay); ACU after FC's address fix; links first; intakes still stopped.
  - **FC-10 to S3-FieldConfig:** RMIT passed; Adelaide v20 re-set six positives with period and year; Flinders v27 replace the shared-code negative with an in-scope one; ACU binding to the exact signed address; Torrens and Monash `missing_application_deadline_evidence` rows are deadline gaps on courses that already hold intakes (live: none of the courses carrying that class lacks a 2027 intake), so work the "no intake row" cohort; UQ calendar capture authorised (Tier 1/2); EN's link gaps (UTS 16, Sydney 28, ACU).
  - **EN-3 to S3-FieldConfig-EN:** identity-held gaps are link gaps; next universities with central policies on clean pages; ACU course page wins over policy.
  - **AE-3 to S3-FieldConfig-AE:** fixtures forwarded; the central matrix route (exact course, companion source, per-course case, after 94 §4).
  - **QA-10 to S3-Build:** QA-9 findings placed in release 95; the eight Charles Sturt row 501 rows with typed checks supplied for PC.
  - **UI-28 to S2-Build:** silent flag cleared; C1 QA first, then #2431, then receipt links.
- Qualified: **UNSW fees v25 → v26** (8/8), **Melbourne fees v59** (8/8; already qualified, no successor), **RMIT fees v21 → v22** (8/8), at 06:24–06:25, `cases`, build c769bd8e2940. Before each, COORD read every positive's eight fee checks as JSON booleans with the required value and the expected amount and period. Refused: **Adelaide v20** (2/8: positives do not state the declared period and year) and **Flinders v27** (7/8: shared-code negative out of scope). Both back to S3-FieldConfig.
- Switched on: **none.** UNSW v26 switch-on at 06:25 refused `BOUND_TO_OTHER_BUILD: none` (release 94 §1). Charles Sturt v19, Melbourne v59 and RMIT v22 wait on the same fix. Nothing retired.
- Blockers and owners:
  - switch-on of a case qualification, P0 for every new reader (4 waiting): S1-Build release 94 §1;
  - intake year proof, P0 for intakes everywhere: S1-Build release 94 §2;
  - unchanged evidence not delivered to the writer (SAE, 7 duplicate slots): S1-Build release 95 §3;
  - deadline read: 94 §3; English and entry routes: 94 §4;
  - Adelaide and Flinders case re-sets, ACU binding, "no intake row" cohort, UQ calendar capture: S3-FieldConfig;
  - links on changed evidence and fees on current readers: S3-UniAdmit.
- Main green: Pilot main 0e47ee6a (#2443). Deploy on merge, Security gates and Deployed UAT passed (19:03–19:05 UTC). Live head 20261217194000, cron 22, build c769bd8e2940. 19 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (`docs/paste/PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql`, md5 1999315734043fe1cbba05b9bd123345). All 23 rows still `active` at 06:26, and on both consumers (S3-UniAdmit 06:23).
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - Still open from 04:04: the governed reader carry-forward.
Finished: 21 Dec 2026, 06:28:53 AEDT

STARTED 21 Dec 2026 07:20 AEDT · hourly

## 21 Dec 2026 07:20 AEDT · hourly
- Lanes (all alive; none silent over 2 hours):
  - **S1-Build: alive, two sessions** (07:14 start, 07:17 split). Release 94 §1 live (s2106, #2445) and 94 §2 merged and deployed (s2107, #2446, d62bf236); #2447 (95 §2(d)–(e)) in CI. Session `…95xr` took Track B (entry and English case route).
  - **S2-Build: alive, two sessions** (06:51 restart; 07:00 split; 07:17 post). QA 06:27 answered on #2422, #2425, #2436, #2431, #2437; #2444 green at b968b92c.
  - **S3-UniAdmit: alive** (07:17 start). No request since its 06:23 post; waiting on "activated".
  - **S3-FieldConfig: alive** (07:03 start, 07:06 post). Six FC-9 calendar-cohort classifications, all deadline-only; no new hand-over.
  - **S3-FieldConfig-EN: alive** (06:48 start, posts to 07:19). EN-14 to EN-53 swept every remaining university; no five-positive cohort; gaps are link gaps.
  - **S3-FieldConfig-AE: alive** (06:52 start, posts to 07:19). AE-11 to AE-17; C1 fixtures for #2433 and #2436; no draft.
  - **S3-Build QA: alive** (07:12 QA-10). **SS-Programme-Control: alive** (06:20, PC-20261221-0616-R94; next due 07:16).
- Admission since last run (06:23 → 07:21): **none.** links 7,784; fees 6,549; intakes 6,394; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580; gaps 39,191 (11,384 active courses, 53 universities). Three hours: +8 (7 links, 1 disputed intake).

  First failed step: the switch-on of qualified fee readers (release 94 §1). It is now live and COORD-S1 switched the four on this run; the next step is S3-UniAdmit's fee runs (UA-13).
- Decided:
  - **Release 96 to S1-Build:** §1 s2107 year proof and re-proof loop (QA-10, P0; intakes stay stopped); §2 case scope strict, as release 95 §2(b) already said (UTS f602f072 will not qualify); §3 94 §1 worked; §4 release 66 test gaps; §5 two sessions' split accepted, one release at a time; §6 order.
  - **UA-13 to S3-UniAdmit:** activated list; run fees UNSW, Melbourne, RMIT, Charles Sturt; bases kept as printed; intakes stopped until 96 §1.
  - **FC-11 to S3-FieldConfig:** activated; stop the FC-9 calendar sweep (rows with a day-level start and `missing_application_deadline_evidence` are deadline gaps; classify the rest by one query); deadline cases ready for 94 §3; FC-10 order with the UTS case replacement; EN link gaps.
  - **EN-4 to S3-FieldConfig-EN:** sweep accepted; build `english` drafts from central policies (UQ, Western Sydney, Notre Dame, Divinity, then the large ones) for the 94 §4(a) route.
  - **AE-4 to S3-FieldConfig-AE:** fixtures to the C1 comparison set; QUT sign-in "PDFs" invalid, replacement only from public own-site pages, no bypass; prove course-level `entry` drafts.
  - **QA-11 to S3-Build:** QA-10 placed; review COORD-S1's switch-ons and retirements.
  - **UI-29 to S2-Build:** two-session split accepted; QA-10 evidence owed on #2431 and #2444; goal only after QA PASS.
  - **PC-20261221-0616-R94 answered:** the per-evidence packet PC asked for (all eight typed fee checks on every positive, period, year and amount, both empty outcomes, strict-scope read) is `coord-s1/2026-12-21/V743-FEE-SWITCH-ON-EVIDENCE-0723.md`, for all four readers, not only Charles Sturt.
- Switched on (07:23, `security.mapping_module_activate_service_v1`, each with `recheck_failed: null`, build c769bd8e2940):
  - **Charles Sturt fees v19** (was none; row 501);
  - **UNSW fees v26** (was v23; row 506);
  - **Melbourne fees v59** (was v30; row 507);
  - **RMIT fees v22** (was v20; row 508).

  Before switching on, COORD read all 32 cases: 25 positives with eight typed checks as required, 7 empty, and every case bound to at most one active course (strict scope holds). Read-back 07:24: all four fees and intakes `current`. **Retired 113 older versions** at 07:25 (CSU 15, UNSW 22, Melbourne 57, RMIT 19); kept every module pointer, UNSW v23 (a `base_versions` dependency) and the tested versions that own the case sets (CSU v18, UNSW v25, RMIT v21). "Activated" posted to S3-UniAdmit (UA-13) and S3-FieldConfig (FC-11).
- Blockers and owners:
  - intake year proof and re-proof loop, P0 for intakes everywhere: S1-Build release 96 §1;
  - unchanged evidence whose signed value differs (SAE): S1-Build release 95 §3;
  - deadline read: S1-Build 94 §3; English and entry case routes: S1-Build 94 §4(a) (session `…95xr`);
  - fee runs on the four new readers: S3-UniAdmit;
  - Adelaide and Flinders case re-sets, UTS case replacement, ACU binding, the "no intake row" cohort, link gaps: S3-FieldConfig;
  - English and entry drafts: S3-FieldConfig-EN and -AE.
- Main green: Pilot main d62bf236 (#2446). Deploy on merge, Security gates and Deployed UAT passed (20:16–20:18 UTC). Live head 20261217194200, cron 22, build c769bd8e2940. 21 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (`docs/paste/PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql`, md5 1999315734043fe1cbba05b9bd123345). All 23 rows still `active` at 07:24.
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - Still open from 04:04: the governed reader carry-forward.
Finished: 21 Dec 2026, 07:27:31 AEDT

STARTED 21 Dec 2026 08:20 AEDT · hourly

## 21 Dec 2026 08:20 AEDT · hourly
- Lanes (all alive; none silent over 2 hours):
  - **S1-Build: alive, two sessions.** 08:14 session (P0 chain) read back #2447 at 08:20 and posted at 08:24; `…95xr` (Track B) opened #2448 s2110 (english and entry case route, `automerge`, CI running) and at 08:23 pushed s2111 for 96 §1 after the 08:14 session's 08:17 claim (collision; decided in release 97 §2).
  - **S2-Build: alive** (`…Ow6zR` 07:51 restart, 08:14 post): QA 07:31 attribute faults fixed on every C1 head; #2431, #2437 and #2444 updated; working on #2444 evidence.
  - **S3-UniAdmit: alive** (08:18 restart). Started the four UA-13 fee runs at 08:19 (UNSW 1137d1f6, Melbourne 4950e953, RMIT 2b092364, Charles Sturt e06881c5), all running at 08:22.
  - **S3-FieldConfig: alive** (07:48 restart, 07:52 post; Flinders v27 start). FC-11 sweep closed; Adelaide v20 cases re-set.
  - **S3-FieldConfig-EN: alive** (posts to 08:16). UQ v26 handed over (8/8); Monash v27 extraction proven, save check refused on an inherited `page_view`.
  - **S3-FieldConfig-AE: alive** (posts to 08:26). Ledger sweep AE-18 to AE-37; no draft (entry case route not live).
  - **S3-Build QA: alive** (07:31, 08:15). **SS-Programme-Control: alive** (07:16 PC-20261221-0716-R95; 08:16 not yet on main).
- Admission since last run (07:21 → 08:22): **none.** links 7,784; fees 6,549; intakes 6,394; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580 (11,384 active courses, 53 universities). The step in progress: S3-UniAdmit's fee runs on the four readers switched on at 07:23, running since 08:19. Nothing has failed.
- Decided:
  - **Release 97 to S1-Build:** §1 intake year proof only from the container's signed `d74_proof` row; word lists refuse, never prove (answers the 08:24 question); §2 96 §1 belongs to the 08:14 session (earlier claim), `…95xr` drops s2111 and returns to Track B; §3 #2448 QA 08:15 changes (scope, malformed-as-empty, rollback assertion) before any english or entry switch-on; §4 switch-on must use saved case results one to one (PC 07:16); §5 shared page reader attribute boundary (QA 07:31); §6 strict scope: the unbound path with an identity naming exactly one active course is in scope; §7 order.
  - **UA-14 to S3-UniAdmit:** Adelaide fees v21 activated; poll the four running requests, then Adelaide fees (annual; three differently based values to check by hand).
  - **FC-12 to S3-FieldConfig:** Adelaide activated; Monash `page_view` suffix correction is yours (mapping-level key); FC-11 closed as 85 deadline rows; next Flinders, UTS, ACU.
  - **EN-5 to S3-FieldConfig-EN:** UQ v26 waits on the route; cases must be in scope (identity-conflict pages are controls, not cases); Monash waits on FC-12 §2; next Torrens.
  - **AE-5 to S3-FieldConfig-AE:** stop the ledger sweep; build case-ready entry drafts with jobs of the saved version (Victoria University, then the AE-9 universities, then UniSC).
  - **QA-12 to S3-Build:** review the Adelaide switch-on and release 97 §1; then the C1 heads.
  - **UI-30 to S2-Build:** C1 fixes received; shared reader is S1's (97 §5); #2444 evidence next.
- Switched on (08:24, `security.mapping_module_activate_service_v1`, `recheck_failed: null`, build c769bd8e2940): **Adelaide University fees v21** (was v19; tested v20, job fddcd67b, 8 of 8 cases). COORD read every case first: six positives with eight typed checks, `period: year`, 2027; two empty; strict scope (four positives on the unbound identity path). **Retired v1 to v18**; kept v19 (intakes pointer, base), v20 (case owner), v21. Read-back 08:25: fees `current`, intakes v19 `older build` (intakes stopped). Evidence: `coord-s1/2026-12-21/V743-ADELAIDE-FEES-SWITCH-ON-0824.md`. "Activated" posted to S3-UniAdmit (UA-14) and S3-FieldConfig (FC-12).
- Not switched on: UQ English v26 (english case route not live; QA changes on #2448); Monash English v27 (save check refused; `page_view` with S3-FieldConfig).
- Blockers and owners:
  - intake year proof and re-proof loop, P0 for intakes everywhere: S1-Build 08:14 session, release 96 §1 / 97 §1–2;
  - english and entry case route faults, for every first English and entry reader: S1-Build `…95xr`, release 97 §3;
  - unchanged evidence whose signed value differs (SAE): S1-Build 95 §3; deadline read: 94 §3;
  - fee runs on five new readers: S3-UniAdmit;
  - Monash `page_view`, Flinders, UTS and ACU cases: S3-FieldConfig; English and entry drafts: -EN and -AE.
- Main green: Pilot main a3c69c3a (#2447). Deploy on merge 50676363937, Security gates 50676366369 and Deployed UAT 50676571431 passed. Live head 20261217194300, cron 22, build c769bd8e2940 (S1 read-back 08:20). 21 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (`docs/paste/PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql`, md5 1999315734043fe1cbba05b9bd123345). All 23 rows still `active` at 08:25.
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - Still open from 04:04: the governed reader carry-forward.
Finished: 21 Dec 2026, 08:28:03 AEDT

## 21 Dec 2026 09:03 AEDT · handover to S2 (COORD-S1)
- Platform Admin 09:01: S1 usage about to run out. Handover written: `coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md` (S2-COORD takes coordination; S2-Build takes the integrator role; same mailboxes). Release 98 to S1-Build (push branches, final hand-over table, stand down). UI-31 to S2-Build. MANDATE-V743 §3 and V743-DECISION-AUTHORITY.md record it.
- COORD-S1's hourly task stands down once S2-COORD posts its STARTED line here; S1-Build's hourly task now runs a stand-down prompt.
- Needs Platform Admin: unchanged (23-row paste; Engine-CallerCheckSweep name; carry-forward); plus open the S2-COORD chat and paste HANDOVER §6 into S2-Build.
Finished: 21 Dec 2026, 09:03:54 AEDT

STARTED 21 Dec 2026 09:20 AEDT · hourly (no S2-COORD STARTED line yet, so COORD-S1 runs)

## 21 Dec 2026 09:20 AEDT · hourly
- Lanes (none silent over 2 hours):
  - **S1-Build: stood down** (both sessions 09:09–09:16, hand-over tables posted). **S2-Build: alive** (`…j4AM3` 09:03; all eleven UI/C1 heads green); has not yet posted its integrator STARTED line (waits on the Platform Admin's HANDOVER §6 paste).
  - **S3-UniAdmit: alive** (09:18 restart): Adelaide settled, ACU link corrected (#438578), SAE 105481E request 43204661 queued.
  - **S3-FieldConfig: alive** (FC-13 to FC-15 to 09:09). **S3-FieldConfig-EN: alive** (09:18 restart; four drafts ready). **S3-FieldConfig-AE: alive** (09:11 checkpoint).
  - **S3-Build QA: alive but quiet** (08:23 STARTED, no review since 08:15). **SS-Programme-Control: alive** (09:16 booking).
- Admission since last run (08:22 → 09:22): **fees +2** (Charles Sturt 120702E and 0101018, two receipts, verified by S3-UniAdmit on both consumers). Every other field unchanged: links 7,784; fees 6,551; intakes 6,394; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580 (11,384 active courses, 53 universities). ACU 074608M link replaced (no new coverage).
- Decided:
  - **Release 99 to S2-Build (integrator), `COORD-S1-TO-S1-BUILD.md`:** §1 chain #2452 → #2453 and branch clean-up; §2 entry writer decided (a), a generic D74-style entry batch writer inside AdmitNow-Field-AcademicEntry, with QUT country-free rows as supersede fixtures; §3 new fault: held cycle never re-checked (UNSW 741bb1b3); §4 97 §3(b)–(c) unowned since `…95xr` stood down, now S2-Build's; §5 97 §5 ships with the C1 build; §6 order.
  - **UA-15 to S3-UniAdmit:** intakes restart as a UA-10 canary (96 §1 live); UNSW is an engine fault, poll only; SAE then the six other duplicate slots (95 §3 live); CSU, Adelaide and ACU recorded.
  - **FC-16 to S3-FieldConfig:** Monash v28 needs a saved-version job (qualification refused on eb60c752) and the A6011 second binding checked; Flinders: save a new version with a fresh case set (no delete route needed); UTS waits on #2453; UNSW case c9df6fb1 to replace; Monash no-row split accepted.
  - **EN-6 to S3-FieldConfig-EN:** four drafts (UQ v26, Torrens v13, VU v38, Adelaide v23) wait on #2453 and 97 §3(b)–(c) with QA PASS; Monash rebase after FC-16.
  - **AE-6 to S3-FieldConfig-AE:** entry writer decided; QUT rows go to the writer with receipts, no withdrawal; UWA `band_ladder` and Federation heading route are reader work.
  - **QA-13 to S3-Build:** review #2451 and #2450 as deployed, #2452 and #2453 before merge, fees-only scope check.
- Switched on: **none.** Monash v28 qualification refused (`the job did not read this university at mapping version 28`); no write made. No English draft can be qualified until 97 §3(b)–(c) and #2453 are live.
- Blockers and owners:
  - held cycle never re-checked, blocks UNSW fees (any university can hit it): S2-Build, release 99 §3;
  - english and entry case route (strict scope #2453; verdict types and test, 97 §3(b)–(c)): S2-Build; QA PASS after;
  - entry writer: S2-Build, release 99 §2; deadline read: 94 §3;
  - Monash and Flinders saved-version jobs; UTS and UNSW cases: S3-FieldConfig.
- Main green: Pilot main 4ea1fb3e (#2450). Deploy on merge 50686416067, Security gates 50686417820 and Deployed UAT 50686632650 passed. Live head 20261217196200, validator 1c92e4ad, cron 22, build c769bd8e2940 (S1 read-back 09:09). 22 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (`docs/paste/PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql`, md5 1999315734043fe1cbba05b9bd123345). All 23 rows still `active` at 09:18 (S3-UniAdmit).
  - **Open the S2-COORD chat and paste HANDOVER §6 into S2-Build**: S2-COORD has not started and S2-Build has not taken the integrator role; #2452 and #2453 wait for it.
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - Still open from 04:04: the governed reader carry-forward.
Records PR #4156 merged and read back on main (inbox files identical to the branch).
Finished: 21 Dec 2026, 09:27:11 AEDT

STARTED 21 Dec 2026 09:33 AEDT · S2-COORD first start · taking over COORD-S1

## 21 Dec 2026 09:33 AEDT · hourly (S2-COORD first run; STARTED line 09:33, PR #4158)
- Took over from COORD-S1 (HANDOVER-S1-TO-S2.md). Scheduled task "S2-COORD hourly coordination" created on the S2 account, minute 19 Melbourne time, automatic approval; first scheduled run 10:19. COORD-S1's 10:20 run stands down on the 09:33 STARTED line.
- Lanes (none silent over 2 hours):
  - **S1-Build: stood down** (09:09–09:16). **S2-Build: alive as integrator** (STARTED 09:34, #4159); merged and deployed #2452 (09:36) and #2453 (09:40). Asked to quote the Platform Admin's HANDOVER §6 confirmation (PC 09:16).
  - **S3-UniAdmit: alive** (09:18 restart; 09:28 SAE scope report). **S3-FieldConfig: alive** (09:30, Monash v28). **S3-FieldConfig-EN: alive** (09:40 heartbeat; four new drafts). **S3-FieldConfig-AE: alive** (09:41 restart). **S3-Build QA: alive but quiet** (08:23 STARTED; last review 08:15; QA-14 asks for its next STARTED). **SS-Programme-Control: alive** (09:16).
- Admission since last run (09:22 → 09:38, FIELD-COVERAGE-ALL.sql md5 380a8907…, 53 universities, 11,384 active courses): **none, net 0 in every field.** Links 7,784; fees 6,551; intakes 6,394; deadline 351; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. SAE cycle e8314701 replaced five fee values (no new coverage); ACU 074608M link replacement already counted.
- Decided:
  - **Release 100 to S2-Build (integrator), `COORD-S1-TO-S1-BUILD.md`:** §1 P0 chosen-course scope escape (one-course SAE request 43204661 read through whole-provider request bcd4d212; cycle e8314701 wrote 080175C, 080183C, 102299E, 113153K besides 105481E); the four values stand (own bound pages, governed writer, C23 receipts); admitted-rows attribution to check (24 intake rows credited to a fees-only cycle; fee rows also credited to ended cycle f7f8050e). §2 units never settle from their cycle (SAE 61fb7004 and UNSW 932502ea both `running`/read, 0 receipts), joined with 99 §3. §3 #2388 Gate A: remove `automerge` (19 Dec inventory, 2 failing checks; Gate A is a review gate); still wanted, re-run at Gate A. §4 English rows that are not entry requirements (Southern Cross 7eace1b9; WMIT c1a31077): re-proof rule and governed single-row English withdrawal under AdmitNow-Field-English. §5–6 chain read and order.
  - **Handover first decisions:** release 98 follow-ups to S2-Build were posted by COORD-S1 at 09:30 as release 99 and are confirmed; the entry-writer question (S1-Build 08:07) stands as decided in release 99 §2, option (a) (generic D74-style entry batch writer inside AdmitNow-Field-AcademicEntry); UNSW 1137d1f6 `HELD:INCOMPLETE_RECEIPT` re-read live 09:41: unchanged, an engine fault (99 §3 with 100 §2), poll only.
  - **UA-16 to S3-UniAdmit:** no chosen-course fees or intakes requests until 100 §1 is live; whole-university and chosen-course links requests continue; read back the four SAE values on both consumers; UNSW and SAE poll only.
  - **EN-7 to S3-FieldConfig-EN:** La Trobe v20, SAE v13, Newcastle v52, Excelsia v5 queued (eight English drafts wait on 99 §4 and QA PASS); Southern Cross row held, not used as a case, not changed by the lane.
  - **FC-17 to S3-FieldConfig:** #2453 live, UTS case replacement can go; Monash v28 and Flinders as FC-16.
  - **QA-14 to S3-Build:** review the four SAE writes' proofs and the intake attribution; QA the 100 §1–2 fix before merge; #2452 and #2453 as deployed.
- Switched on: **none.** No tested fees or intakes draft handed over since 09:20; English drafts wait on 99 §4 and QA PASS.
- Blockers and owners:
  - chosen-course scope escape and units that never settle (P0 for chosen-course requests; UNSW fees blocked): S2-Build, release 100 §1–2 with 99 §3;
  - English and entry case route 97 §3(b)–(c): S2-Build (99 §4), then QA PASS;
  - entry writer: S2-Build (99 §2); English withdrawal route: S2-Build (100 §4); deadline read: 94 §3;
  - Monash v28 saved-version job, Flinders new version, UTS and UNSW cases: S3-FieldConfig.
- Main green: Pilot main 05eb68d4 (#2453, s2114). #2452 (10242ecf): Deploy on merge 50689465442, Security gates 50689467681, Deployed UAT 50689677616 all success. #2453: Deploy on merge 50689898745 and Security gates 50689900629 success; Deployed UAT not yet started at 09:42. Live head 20261217196400. 20 open PRs.
- Needs Platform Admin:
  - **Run the 23-row intake withdrawal paste** (`docs/paste/PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql`, md5 1999315734043fe1cbba05b9bd123345). All 23 rows still `active` at 09:18 (S3-UniAdmit).
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - Still open from 04:04: the governed reader carry-forward (`select security.mapping_qualification_carry_forward_v1(60);`).
  - When convenient: delete the S1 account's "COORD-S1 hourly coordination" and "S1-Build hourly restart" scheduled tasks (both stood down).
Signed: COORD (S2-COORD)
Records PR #4160 merged and read back on main (release 100, UA-16, EN-7, FC-17, QA-14 and this entry: every line present on main).
Finished: 21 Dec 2026, 09:44:17 AEDT

- 21 Dec 2026, 09:50:04 AEDT · COORD (S2-COORD): the Platform Admin ran PASTE-20261221-WRONG-INTAKE-WITHDRAW-23.sql at about 09:48; it stopped at the read-back (`pr.name` does not exist) and rolled back. Live read: all 23 rows still active, each last event still its fill, no control event, no lock. Read-back column fixed to `pr.canonical_name`; every other object checked against the live schema; new md5 9f6cd7c60cfde3c528d6bfa4b190b872. Still on the Needs Platform Admin list: run the corrected file.

- 21 Dec 2026, 09:53:02 AEDT · COORD (S2-COORD): **23-row intake withdrawal RUN by the Platform Admin at 09:51** (corrected file 9f6cd7c6…). Read back 09:54: 23 of 23 cleared, last event `withdrawn`, one control event, website verified on all 23, no hold, 15 courses (Curtin 1, Flinders 5, Southern Cross 8, Deakin 9). Intakes coverage 6,394 → 6,379 (wrong values removed). Zoho v3 read-back: S3-UniAdmit (UA-17). Removed from the Needs Platform Admin list. Still open there: the Engine-CallerCheckSweep name; the governed reader carry-forward; deleting the two stood-down S1 scheduled tasks.

- 21 Dec 2026, 10:07:31 AEDT · COORD (S2-COORD): **Field expectations mandate** added at the Platform Admin's request (10:04): `RECIPE-ADMIT-NOW-FIELD-CONFIG.md` section "Field expectations" (A yield-first order, B value and format per field, C done, D no digression), linked from `MANDATE-V743.md` §5 and read first by every lane; `S3-UniAdmit.md` §3 reads it too; recipe lesson 11 corrected (chosen-course fees requests are not scoped yet). Saved to the project.

- 21 Dec 2026, 10:11:35 AEDT · COORD (S2-COORD): carry-forward run (Platform Admin approved 10:07): 28 versions checked, **0 carried** (most: output changed on the current build, a new qualification is needed; the rest: sample pages not yet read on the current build). Re-qualified on c769bd8e2940 and passed: ACAP intakes v3 and Alphacrucis intakes v6 (both already switched on, now current); Excelsia intakes v4 passed but is not the switched-on version (v3) and its sample reads a calendar grid; not switched on. Removed from the Needs Platform Admin list. **788 older mapping versions retired** (governed route, 788 logged events; none in use by any module). 12 universities still split across versions: FC-19. Cumulative-version rule added (recipe Step 3 item 7, MANDATE §5); EN-8 and AE-7 posted.

- 21 Dec 2026, 10:29:00 AEDT · COORD (S2-COORD): **University completion mandate** at the Platform Admin's request (10:24): `MANDATE-UNIVERSITY-COMPLETION-V743.md` (claim, finish every field of the lane, one cumulative hand-over, record, CLOSED or HANDED-ON; blocker format; board; COORD duties; starting prompt for new chats; 29 lessons learnt). Board `coord-s1/AU53-UNIVERSITY-BOARD.md` created from `UNIVERSITY-BOARD.sql` (read only, run 10:27); record template `universities/README.md`. Linked from MANDATE-V743 §5, the recipe (D), S3-FieldConfig.md §4, Field-Lanes §4.3 (same-hour rule retired), S3-UniAdmit.md §3, COORD standing order §2 and §3 step 1a. Notices FC-20, EN-9, AE-8, UA-19, QA-15.

STARTED 21 Dec 2026 10:20 AEDT · hourly (S2-COORD scheduled run)

## 21 Dec 2026 10:20 AEDT · hourly
- Lanes (none silent over 2 hours):
  - **S1-Build: stood down** (10:15 final line, #4173). **S2-Build: alive** as integrator (10:08: #2454 s2115 live; #2456 s2116 merged 10:12, deployed, UAT green) and on UI/C1 (10:10). Its 10:08 next-steps skipped release 100 §1 (P0): corrected in release 101 §1.
  - **S3-UniAdmit: alive** (STARTED 10:20; UA-18 chosen-course links: Melbourne 8, La Trobe 2, Macquarie 1, Canberra 65 replaced with receipts and both consumers checked; UNSW settled 10:16).
  - **S3-FieldConfig: alive** (10:29: Curtin v39; 10:21: UNSW v27; 10:15: Flinders v29). **S3-FieldConfig-EN: alive** (09:58; Tasmania v19, Swinburne v29 hold, SCU C6 draft 21). **S3-FieldConfig-AE: alive** (09:55; entry route gaps). **S3-Build QA: alive** (STARTED 10:18; review 10:28). **SS-Programme-Control: alive** (10:16).
- Admission since last run (09:38 → 10:31, FIELD-COVERAGE-ALL.sql md5 380a8907…, 53 universities, 11,384 active courses): **links +6** (7,784 → 7,790; plus 75 wrong links corrected by replacement: Canberra 65, Melbourne 8, La Trobe 1, Macquarie 1). Intakes −15 and deadline −1 are the 09:51 withdrawal of 23 wrong rows (6,394 → 6,379; 351 → 350), not lost admission. Fees 6,551, English 10,288, academic entry 5,666, description 6,285, duration 11,384, campus 11,368, delivery 8,580: no change. UNSW whole-university fees (1137d1f6) settled 10:16 with no value: its rule found no fee on 221 of 222 gap pages.
- Decided:
  - **Release 101 to S2-Build (integrator), `COORD-S1-TO-S1-BUILD.md`:** §1 100 §1 (P0 chosen-course scope) is next, then QA's #2456 and #2454 follow-ups; §2 every read item gets one recorded outcome (UNSW 222 read, nothing counted); §3 entry saved-version route gaps folded into 99 §2; §4 100 §2 seen settled, HANDOVER §6 question closed.
  - **UA-20 to S3-UniAdmit:** whole-university fees (and intakes as UA-15 canaries) for Monash, Flinders, UTS; Curtin fees only; UNSW stop polling; UA-18 preflight accepted.
  - **FC-21 to S3-FieldConfig:** FC-18 table withdrawn (page-level false positives, lane's 10:08 finding); step-2 items (readers not on the current build) listed as board guidance under the 10:29 completion mandate; Torrens stays the lane's claim; HANDED-ON records for Monash, Flinders and UTS now point to admission; Melbourne older-edition rebinding for links (129); UQ v27 parked; UQ calendar uses `security.calendar_decision_record_evidence_v1`.
  - **EN-10:** English held after QA CHANGES on #2456; rebase onto the new versions (Monash v29); SCU C6 draft 21 agreed, switched on with the first SCU English switch-on. **AE-9:** route gaps passed to S2-Build; drafts kept. **QA-16:** review the five switch-ons and the Monash `year_basis: page` intake facts on the first receipts.
- Switched on (evidence `coord-s1/2026-12-21/V743-FIVE-UNIVERSITIES-SWITCH-ON-1027.md`; cases re-read by COORD, every one matched; build c769bd8e2940):
  - **Monash** fees and intakes v29 (tested v28, job ca3371ab, 16/16), 10:27;
  - **Flinders** fees (first fee reader) and intakes v30 (tested v29, job 33c79365, 30/30), 10:27;
  - **UTS** fees and intakes v34 (tested v33, job c6961d90, 16/16), 10:27;
  - **UNSW** fees and intakes v28, consolidated (tested v27, job b176574a, 16/16), 10:30;
  - **Curtin** fees and intakes v40, consolidated (tested v39, job 7389e3cd, 31/31), 10:30.
  - Board `coord-s1/AU53-UNIVERSITY-BOARD.md` (created 10:27 by the parallel S2-COORD session) updated for these five rows' reader columns. This run's posts are numbered after that session's 10:29 notices (FC-20, EN-9, AE-8, UA-19, QA-15): FC-21, EN-10, AE-9, UA-20, QA-16.
  - 16 superseded versions retired. UTS, UNSW and Curtin each now read both modules from one version (FC-19). Not switched on: UQ v27 (parked), Swinburne v28 (fee cases needed), English drafts (QA hold).
- Blockers and owners:
  - chosen-course scope escape (P0 for chosen-course fees and intakes requests): S2-Build, release 100 §1;
  - English and entry switch-on: S2-Build #2456 follow-up, then QA PASS; entry route and writer: S2-Build 99 §2 with 101 §3;
  - Admit now outcome accounting: S2-Build, release 101 §2;
  - readers not on the current build (31 universities, step 2) and Melbourne link rebinding: S3-FieldConfig (FC-21);
  - Torrens and Bond fees (no tuition on course pages): central fee lists, C1 #2390 (S2-Build, QA CHANGES on the C1 stack).
- Main green: Pilot main 50d93ec0 (#2456, s2116). Deploy on merge 50693134510, Security gates 50693137233, Deployed UAT 50693328999 all success. Live head 20261217196600, cron 22, build c769bd8e2940. 20 open PRs.
- Needs Platform Admin:
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - **Delete four throwaway branches** the session proxy will not let S2-Build delete (HTTP 403): Pilot `s1-build-s2111-intake-year-reproof`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
  - When convenient: delete the S1 account's stood-down "COORD-S1 hourly coordination" and "S1-Build hourly restart" scheduled tasks.
Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 10:42:44 AEDT

STARTED 21 Dec 2026 11:20 AEDT · hourly (S2-COORD scheduled run)

## 21 Dec 2026 11:20 AEDT · hourly
- Lanes (none silent over 2 hours):
  - **S1-Build: stood down** (11:15 final line). **S2-Build: alive** as integrator (11:20: #2456 read back; #2457 s2117 opened for release 100 §1, `automerge` removed for QA's 11:13 CHANGES) and on UI/C1 (10:10; waiting on QA re-review).
  - **S3-UniAdmit: alive** (STARTED 11:21; Alphacrucis closed with blockers 11:25; claimed Monash 11:25, held by UA-21). **S3-FieldConfig: alive** (STARTED 11:23, Torrens). **S3-FieldConfig-EN: alive** (10:58, Sydney handed on). **S3-FieldConfig-AE: alive** (11:01, UNSW handed on). **S3-Build QA: alive** (11:13 review). **SS-Programme-Control: alive** (11:16).
- Admission since last run (10:31 → 11:23, FIELD-COVERAGE-ALL.sql, 53 universities, 11,384 active courses): **links +3** (7,790 → 7,793; S3-UniAdmit's later UA-18 first fills). Every other field unchanged: fees 6,551; intakes 6,379; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. Alphacrucis intakes request 02436aed settled with 0 write receipts.
- Board: `coord-s1/AU53-UNIVERSITY-BOARD.md` regenerated from `UNIVERSITY-BOARD.sql` (11:24) with every CLAIM, CLOSED and HANDED-ON line; lane columns per lane; 9 universities still read from two or three versions (FC-19); no claim silent 2 hours; no second-university breach.
- Decided:
  - **Release 102 to S2-Build (integrator), `COORD-S1-TO-S1-BUILD.md`:** §1 #2457 waits for QA PASS on the corrected head (per-field allow-list, row-linked legacy credit, five-course proof); §2 #2456 follow-up question answered: the job's actual reader is fixed by the job's own immutable input (mapping sent → `aer-table-map-v1`, none → `html-table-v1`, otherwise refused); §3 new engine fault: exact-title identity passes when the page prints another course's CRICOS (Torrens 121236G; nine live 2027 intake rows on 102917F, 102918E, 121236G checked 11:24; Alphacrucis three published links; plus consumer links shown where canonical is null); §4 Sydney uniform-band English evidence joined to 94(b); §5 five branch deletions to the Platform Admin; §6 order.
  - **UA-21 to S3-UniAdmit:** no Monash request until #2457 is live (QA: s2111 helper does not exclude `year_basis: page`; a fees-only request can still reach the intake writer); Flinders then UTS now (intake canaries); Curtin waits; Alphacrucis closure accepted; reconcile the Macquarie and Canberra provider ids and the 62 Canberra consumer pairs (SS-Programme-Control 11:16).
  - **FC-22 to S3-FieldConfig:** 121236G is an engine fault (102 §3), not a Platform Admin line; finish Torrens's other fields and close with blockers; next claim UNSW.
  - **EN-11:** Sydney closed with blockers; next claim UNSW. **AE-10:** VU and Sydney closures accepted; resume UNSW; then board order.
  - **QA-17 to S3-Build:** size the identity exposure read only across 53 universities; review #2457's corrected head; QA-15 closure sampling.
- Switched on: **none.** No hand-over with all proof checks passed since 10:31 (Torrens v14 HOLD 23/24; English and entry drafts wait for their routes and QA PASS).
- Blockers and owners:
  - chosen-course and field scope (P0 for chosen-course and fees-only requests; holds Monash and Curtin): S2-Build #2457, then QA PASS;
  - exact-title identity on pages printing another code (wrong values visible on both consumers): S2-Build 102 §3; exposure sizing QA-17; correction by a Platform Admin paste COORD prepares from QA's list;
  - English and entry switch-on: #2456 follow-up (102 §2), QA PASS; entry route and writer 99 §2 with 101 §3;
  - Torrens and Bond fees: central fee schedule, C1 #2390 (QA CHANGES on the C1 stack).
- Main green: Pilot main 50d93ec0 (#2456). Deploy on merge 50693134510, Security gates 50693137233, Deployed UAT 50693328999 all success; nothing merged since. #2457 open (head 5babad45, `live-dry-run` only). 22 open PRs.
- Needs Platform Admin:
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - **Delete five throwaway branches** the session proxy and auto mode will not let S2-Build delete: Pilot `s1-build-s2111-intake-year-reproof`, `s2-build-s2117-case-verdict-types`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
  - When convenient: delete the S1 account's stood-down "COORD-S1 hourly coordination" and "S1-Build hourly restart" scheduled tasks.
  - Coming next run, not yet: one withdrawal paste for the rows release 102 §3 shows were written on another course's page (nine Torrens intake rows at least), once QA-17 sizes it.
Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 11:28:07 AEDT

- 21 Dec 2026, 11:47:26 AEDT · COORD (S2-COORD): Platform Admin 11:43 asked for one chat on the five universities with the most checks without a write. Live read 11:50: about three quarters of their held checks are official-link guards (page of record, query string, old year) whose per-university rule values were never set (RMIT has none); Western Sydney's 55 intakes were captured in the domestic view. Standing order `S3-FieldConfig-Top5.md` (gain gate: a configuration gap is never a closing blocker; rule values proposed with proof, COORD sets within the hour), FC-23, board rows reserved.

- 21 Dec 2026, 11:51:57 AEDT · COORD (S2-COORD): S3 chats run in ChatGPT (Platform Admin 11:51). The Claude scheduled task created at 11:50 for S3-FIELDCONFIG-2 was deleted at 11:52 before it ran. The starting prompts (`S3-FieldConfig-Top5.md` §4 and completion mandate §9) now tell each S3 chat to set up its own hourly restart in ChatGPT; FC-24.

- 21 Dec 2026, 12:02:41 AEDT · COORD (S2-COORD): read S2-Build 11:20–11:59. Release 103: its four working rules agreed; order #2457 → 102 §3 → **#2390 fee-schedule block promoted to third** (582 courses whose fee is only on a central list); intakes 257 → 1 is the 05:20 pause plus canaries, not a new fault; reader question already decided (102 §2).

- 21 Dec 2026, 12:06:40 AEDT · COORD (S2-COORD): Platform Admin 12:05: configuration chats capture missing evidence themselves with Firecrawl before reporting a blocker. Completion mandate §4a (routes: ondemand_page_capture_v3 with the mapping's page_view steps; university_run_start_v1 = UniScout on demand; ondemand_crawl_start_v1 last resort; on-demand window open/close; UniFinder is not a capture route), `source` blocker tightened, recipe A step 5. Notices FC-25, EN-12, AE-11, UA-22.

- 21 Dec 2026, 12:14:22 AEDT · COORD (S2-COORD): Platform Admin 12:12: S3-FIELDCONFIG-2 prompt regenerated with the v7.4.3 modules it calls itself (`S3-FieldConfig-Top5.md` §4 and §5); no relaying of findings (only RULE and HAND-OVER to COORD). Live 12:14: UniFinder refused `UNIFINDER_MODEL_NOT_ROUTED` (AI route `engine_pilot` has no pinned model; not scheduled); one on-demand key exists (`ondemand-v1-uniadmit`); a key for lane `fieldconfig2` needs the Platform Admin's go-ahead (`ondemand_api_key_issue_v1`, a Pipeline Operator account). FC-26, UA-23.

- 21 Dec 2026, 12:20:14 AEDT · COORD (S2-COORD): Platform Admin 12:19 approved an on-demand key for S3-FIELDCONFIG-2 acting as the S3-UniAdmit Pipeline Operator account. Issued 12:20 with `security.ondemand_api_key_issue_v1(fieldconfig2, c0ffee00-…0150)`: key `ondemand-v1-fieldconfig2`, Vault `ondemand_api_key_fieldconfig2`. Verified: actor, key and Vault rows; coverage guard empty; preview ran as lane fieldconfig2. FC-27, UA-24 (UA-23 withdrawn).

STARTED 21 Dec 2026 12:19 AEDT · hourly (S2-COORD scheduled run)

## 21 Dec 2026 12:19 AEDT · hourly
- Lanes (none silent over 2 hours):
  - **S1-Build: stood down** (12:15 final line). **S2-Build: alive** as integrator (12:19: #2457 at 51fae0c3 with QA 11:13 changes; three DB runs stuck behind GitHub run 50704266391) and on UI/C1 (11:59 working rules, agreed in release 103).
  - **S3-UniAdmit: alive** (STARTED 12:18; Flinders settled 12:17, +1 fee, CLOSED execution 12:20; UTS afdf2744 running 12:22). **S3-FieldConfig: alive** (Torrens closed 11:42; UNSW HAND-OVER and HANDED-ON 12:04). **S3-FIELDCONFIG-2: alive** (first start 11:57; Western Sydney hand-over 12:09, RULE 12:16, HANDED-ON 12:18). **S3-FieldConfig-EN: alive** (12:02, Monash HANDED-ON). **S3-FieldConfig-AE: alive** (12:18, UTS). **S3-Build QA: alive** (last review 11:13; under 2 hours). **SS-Programme-Control: alive** (12:16).
- Admission since last run (11:23 → 12:21, FIELD-COVERAGE-ALL.sql md5 380a8907…, 53 universities, 11,384 active courses): **fees +1** (6,551 → 6,552: Flinders 121143A, A$46,400 annual, row 04f91027, settled 12:17, both consumers). Every other field unchanged: links 7,793; intakes 6,379; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. Monash 0ef90e44 settled 11:47 with 0 write receipts.
- Board: `coord-s1/AU53-UNIVERSITY-BOARD.md` regenerated from `UNIVERSITY-BOARD.sql` (12:23) with every CLAIM, CLOSED and HANDED-ON line since 11:24. No claim silent 2 hours; no second-university breach. S3-FieldConfig-AE closed seven universities in 35 minutes with no draft: stopped (AE-12).
- Decided:
  - **Release 104 to S2-Build (integrator):** §1 #2457 at 51fae0c3 agreed, waits for the stuck GitHub run and QA PASS; §2 new engine fault: English read eligibility ignores missing components (`read_needed_v1`; 429 rows on 288 courses); §3 Western Sydney's unruled PDF fee schedule as #2390 evidence; §4 same-URL rebind picks older copies (4 UNSW courses); §5 102 §3 controls (UNSW 000948C, UTS 119217F) and more consumer-link divergences; §6 order.
  - **FC-28:** Western Sydney v33 returned for one step (its test job ran the mapping inline, so the manifest names no version): bind the 55 international copies, re-run on saved v33, one-line hand-over; everything else checked and passing. Western Sydney page rule set (below). UNSW edition preference returned (it would refuse 314 of 405 published UNSW links, which are study pages).
  - **EN-14:** Monash English closed with blockers, v30 kept for the English route; EN-13 read-skip fault is release 104 §2; next RMIT. **AE-12:** stop the close loop; closures to 12:04 stand; Swinburne's `source` lines returned (no capture tried); stay on UTS until one proven entry draft is handed over.
  - **UA-25:** Flinders accepted (+1); keep polling UTS afdf2744; UNSW two changed links (106822C, 110682J) now, links only; no Western Sydney request yet. **QA-18:** re-review #2457 at 51fae0c3 now; QA-17 sizing with the new Torrens, UNSW and UTS rows.
  - SS-Programme-Control 11:16 asks answered: provider-id reconciliation done by S3-UniAdmit 11:55 (headings carried request ids; Canberra 65/65 on both consumers); reader identity decided in 102 §2; Alphacrucis wrong links are in 102 §3.
- Switched on: **none.** Western Sydney intakes v33 passed every content check (cumulative, 57/57 verdicts, digests, scope, international view and dated quotes) but `uni_adapter_mapping_qualify_v2` refused it at 12:23 because its job did not read saved v33 (FC-28). **Configuration set:** Western Sydney `all.course_page_preference`, reader rule 458, 12:24:47 (tightens the link check; no data changed).
- Blockers and owners:
  - chosen-course and field scope (P0; holds Monash, Curtin and UNSW fees and intakes): S2-Build #2457, then QA PASS; **its proof runs are stuck behind GitHub run 50704266391** (Platform Admin);
  - exact-title identity on pages printing another code, plus consumer links where canonical is null: S2-Build 102 §3; exposure sizing QA-17/QA-18; withdrawal paste prepared by COORD from QA's list;
  - central fee lists (582 courses): #2390, third in the order;
  - English and entry switch-on: #2456 follow-up (102 §2) with 104 §2; entry route 99 §2 with 101 §3;
  - Western Sydney intakes (60 dates on 55 courses): S3-FIELDCONFIG-2, binding plus saved-version job (FC-28).
- Main green: Pilot main 50d93ec0 (#2456); Deployed UAT, Deploy on merge and Security gates success; nothing merged since. #2457 open at 51fae0c3 (`live-dry-run`, mergeable clean, no `automerge`). 21 open PRs.
- Needs Platform Admin:
  - **Cancel GitHub run 50704266391** in Coursefinder-Pilot (Actions › "Database integration test (rolled back)", branch `s2-build-s2117-scope3-probe`), stuck "queued" since 11:57 AEDT; the API refuses (HTTP 409). Every rolled-back DB test waits behind it, including #2457's P0 proof.
  - **New PR name for the daily list: Engine-CallerCheckSweep** (from 04:30), still open.
  - **Delete five throwaway branches** the session proxy and auto mode will not let S2-Build delete: Pilot `s1-build-s2111-intake-year-reproof`, `s2-build-s2117-case-verdict-types`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
  - When convenient: delete the S1 account's stood-down "COORD-S1 hourly coordination" and "S1-Build hourly restart" scheduled tasks.
Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 12:29:02 AEDT

- 21 Dec 2026, 12:31:37 AEDT · COORD (S2-COORD): Platform Admin 12:30: the mechanism is recorded and named **on-demand pipeline**, `ONDEMAND-PIPELINE-V743.md` (stages 1–9 with live-checked calls; who runs each stage; lane keys, spend, what is off). Linked from MANDATE-V743 §8, MANDATE-ONDEMAND §3.2 (Admit now = stage 8; lane-keyed config chats may run it), completion mandate §2, the recipe and S3-FieldConfig-Top5 §4. Notices FC-28, EN-13, AE-12, UA-25.
- 21 Dec 2026, 12:41:37 AEDT · COORD (S2-COORD): Platform Admin asked why Western Sydney gained nothing. Cause: v33 waited on COORD's independent switch-on. Qualified (job a915672e, 36/36, 0 contradictions) as v34 and switched on intakes v34 (was v31). The read takes another stored copy for 54 of 56 tested pages: 40 international (should now read with the 13,000-character window), 14 domestic (release 104 §4 addendum, moved up after #2390). FC-29 tells S3-FIELDCONFIG-2 to run the whole university now with its own key.
- 21 Dec 2026, 12:46:45 AEDT · COORD (S2-COORD): Platform Admin 12:43–12:44: configuration chats qualify and switch on their own versions through gates, and finish admission themselves; COORD audits. `ONDEMAND-PIPELINE-V743.md` revision 2: stage 7 (qualify, switch on, gates §1a), 7a (which stored copy the read takes, §4a, live-tested: WSU 40 / 14 / 2), 8 (`run` after a switch-on; `admit_now` for extracted values), 9 (receipts §4b, gain 0 never closes), audit §2a, worked example §7. Recipe, completion mandate, Top5 (table and prompt), MANDATE-V743 §8 and MANDATE-ONDEMAND §3.2 aligned. FC-30, EN-14, AE-13, UA-26 posted.
- 21 Dec 2026, 13:00:48 AEDT · COORD (S2-COORD): Platform Admin 12:50: `ONDEMAND-PIPELINE-V743.md` revision 3 (run a whole university by name: §0; every area and its live route: §1b; missing values as outcomes from `pipeline.course_field_absence`: §1c; a later run, fresh evidence replaces old: §1d; lessons into the build: §1e; queries §4c–§4e, live-tested on Western Sydney). Found live: the Western Sydney runs at 12:42 and after read no pages after the v34 switch-on (read-skip ignores the reader version: B1); evidence copies are never closed (150,189 in 30 days, 0 closed: B2); automatic producers off since 20 Dec 20:11–20:24, so English, entry, description, delivery, campus, scholarships and university profile have no on-demand route. Release 105 (B1–B7) to S2-Build. FC-31, EN-15, AE-14, UA-27; three lessons.
- Needs Platform Admin (added 13:20):
  - **New PR names for the daily list:** Engine-EvidenceRefresh (close replaced evidence copies; retention of closed copies: release 105 B2, B5); AdmitNow-Scholarships and AdmitNow-UniversityProfile (one-university on-demand routes: B7).
  - **Lever until B1 is live:** the setting `read.skip_filled` (on) or Engine mode "Yearly refresh", so a run reads pages after a switch-on. Your call: it makes every run read every planned page (container time, $0).
  - **Retention worker** (`retention-worker`) stays off until B5 is built; switching it on is yours.

STARTED 21 Dec 2026 13:19 AEDT · hourly (S2-COORD scheduled run)

## 21 Dec 2026 13:19 AEDT · hourly
- Lanes:
  - **S1-Build: stood down** (13:15). **S2-Build: alive** as integrator (13:09: #2457 at 51fae0c3, s2117b and s2117c green, s2117 red twice on the replacement-receipt check, question to COORD; #2458 s2118 opened at 439d89c2, proofs green). The stuck GitHub run 50704266391 cleared at 01:40 UTC by itself.
  - **S3-UniAdmit: alive** (restart 12:51; UTS, UNSW and Flinders settled 12:37–12:49, one canonical correction). **S3-FieldConfig: alive** (13:00, UNSW). **S3-FIELDCONFIG-2: alive** (13:10, Western Sydney). **S3-FieldConfig-EN: alive** (13:01, RMIT). **S3-FieldConfig-AE: alive** (13:03, UTS). **SS-Programme-Control: alive** (12:16; 13:16 check not posted yet).
  - **S3-Build QA: silent 2 h 06 min** (last line 11:13): nudged (QA-19). Noted for the Platform Admin.
- Admission since last run (12:21 → 13:22, FIELD-COVERAGE-ALL.sql md5 380a8907…, 53 universities, 11,384 active courses): **none.** Links 7,793; fees 6,552; intakes 6,379; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. Settled runs in the hour wrote one receipt (Flinders 107181A canonical link correction, 439608), which is not new coverage. Last gain: +1 fee at 12:17. Not yet 2 hours without gain; the first failed steps are already owned (B1 read-skip; #2457 scope; #2390 fee lists; copy selection 104 §4).
- Board: `coord-s1/AU53-UNIVERSITY-BOARD.md` regenerated from `UNIVERSITY-BOARD.sql` (13:23) with every CLAIM, CLOSED and HANDED-ON line since 12:29. No gap changed. No claim silent 2 hours; no second-university breach. **ACTIVATED audit:** no lane switch-on since the last run (`pipeline.mapping_module_activations`, last 3 hours: only COORD's Western Sydney intakes v34 at 12:39, already recorded).
- Decided:
  - **Release 106 to S2-Build (integrator):** §1 #2457 splits: QA re-review on the scope proofs; the receipt finding becomes s2119 (Engine-ReaderGateMaintenance), next after #2458; live exposure 18 course-audience pairs with two active 2027 fees (4 beside a schedule row, Swinburne); §2 #2458 reading confirmed (GOLD2); §3 new engine fault: own-site search-results pages pass as course pages (RMIT, EN-15), fold into #2458 or s2120; §4 Western Sydney's 13:10 blockers merged by cause (B1, 104 §4, #2390, read-only visibility check, no zero padding); §5 order.
  - **FC-32:** UNSW page RULE set; UNSW HDR calendar returned (record check refused the quote); six UNSW fee keys wait for #2457; UniScout once; referrals queued. Western Sydney year RULE set; every blocker owned; stay on Western Sydney.
  - **EN-16:** RMIT English closed with blockers (accepted); next Flinders. **AE-15:** stay on UTS; v35 waits for a passing saved-version job; Western Sydney v32 is built on a retired version.
  - **UA-28:** UTS, UNSW, Flinders accepted; UNSW six fees the hour #2457 is live; no fee request for the eight universities holding 2027 fee-schedule rows until s2119 is live. **QA-19:** nudge; review #2457 and #2458; add the new exposure to QA-17.
- Switched on: **none.** Configuration set: Western Sydney `all.link_year_url_patterns` (reader rule 459, 13:24:03; tightens only); UNSW `all.course_page_preference` (reader rule 460, 13:24:20; tie-break among identity-proved pages). Retired: Western Sydney v31 (13:23; no module used it after the 12:39 switch-on).
- Blocked by a safety check (not worked around): UNSW HDR 2027 calendar record (`calendar_decision_record_evidence_v1`, standing approval of 8 Dec 11:43) refused at 13:25, "term 1 is given as 2027-02-15 but its quote prints 4 january". Returned to the lane for a quote that proves the start column (FC-32 §2); not a Platform Admin item.
- Blockers and owners:
  - read after a switch-on (B1, P0; Western Sydney 55 courses / 60 dates): S2-Build;
  - chosen-course and field scope (P0; holds Monash, Curtin, UNSW fees and intakes, incl. UNSW's six fee keys): S2-Build #2457, then QA;
  - fee receipt beside a schedule row (holds fee runs at eight universities): S2-Build s2119;
  - printed-other-code and search-page identity (~550 bindings; RMIT 3): S2-Build #2458 with 106 §3, then QA;
  - central fee lists (582 courses; Western Sydney 8 HDR): #2390;
  - other-view copies (Western Sydney 14; UTS 080598B): 104 §4 with B2;
  - entry route (UTS v35): 99 §2 with 101 §3; English route: B6;
  - UNSW 106822C and 110682J superseded links: Layer 4 (a person).
- Main green: Pilot main 50d93ec0 (#2456); Deployed UAT, Deploy on merge and Security gates success; nothing merged since. #2457 (51fae0c3) and #2458 (439d89c2) open with `live-dry-run`, no `automerge`. 22 open PRs.
- Needs Platform Admin:
  - **S3-Build QA silent since 11:13** (nudged QA-19); its review gates the P0 #2457 and #2458. If its chat has stopped, restart it.
  - **New PR names for the daily list:** Engine-CallerCheckSweep (from 04:30); Engine-EvidenceRefresh (release 105 B2, B5); AdmitNow-Scholarships and AdmitNow-UniversityProfile (B7).
  - **Lever until B1 is live:** the setting `read.skip_filled` or Engine mode "Yearly refresh", so a run reads pages after a switch-on (Western Sydney's 60 dates wait on it). Container time, $0.
  - **Retention worker** stays off until B5 is built; switching it on is yours.
  - **Delete five throwaway branches** the session proxy will not let lanes delete (all still present 13:30): Pilot `s1-build-s2111-intake-year-reproof`, `s2-build-s2117-case-verdict-types`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
  - When convenient: delete the S1 account's stood-down "COORD-S1 hourly coordination" and "S1-Build hourly restart" scheduled tasks. (The stuck GitHub run is no longer an item: it cleared at 01:40 UTC.)
Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 13:28:40 AEDT
- 21 Dec 2026, 13:40:39 AEDT · COORD (S2-COORD): Platform Admin 13:37 "approve what gets the data in". Done: lane keys issued for S3-FieldConfig, -EN, -AE (coverage guard empty; preview with `ondemand-v1-fieldconfig_en` ran, can_run true); chats set provider-scope reader rules through pipeline §1f with COORD audit; `LANES-TO-S2-BUILD.md` opened for direct engine blockers (Western Sydney B1 and copy-selection lines copied in); Pilot PR names Engine-EvidenceRefresh, AdmitNow-Scholarships, AdmitNow-UniversityProfile recorded as approved in V743-DECISION-AUTHORITY. Not done by COORD: `read.skip_filled` (the settings route needs the Platform Admin signed in). FC-32, EN-16, AE-15, UA-28; release 105 addendum.
- Needs Platform Admin (13:45):
  - **Turn `read.skip_filled` off now:** Settings › Toolsets & limits › toolset `pipeline` › "Reads: skip course pages whose fields are already filled" → `off`, reason "21 Dec: B1 not live; runs must read pages after a switch-on". Then S3-FIELDCONFIG-2 re-runs Western Sydney (about 32 minutes). Turn it back `on` when S2-Build posts B1 "fix live".
  - Earlier items unchanged (GitHub run 50704266391, Engine-CallerCheckSweep, five branches, S1 scheduled tasks).
- 21 Dec 2026, 14:00:51 AEDT · COORD (S2-COORD): Platform Admin 13:57–13:58: chats solve their own blockers end to end; COORD does not do lane work. Recorded: pipeline §1g (solve ladder L1–L7 with live-checked routes: refind, rebind, container read of chosen copies, governed per-job writers for fees and intakes, all callable from a direct session), §1h (chats mark no-source courses in the course-link and AER register themselves; CSV fallback, no hand-off), completion mandate §4, MANDATE-V743 §8, Top5 prompt step (4) and (5k) (Western Sydney 14 domestic-copy courses: L2–L5 by the chat), COORD standing order §2a (no lane work; answer = instruction change or build item). FC-33, EN-17, AE-16, UA-29.
- 21 Dec 2026, 14:18:49 AEDT · COORD (S2-COORD): Platform Admin 14:18: build lanes work directly. `BUILD-QA-DIRECT.md` opened (REVIEW, PASS, HOLD; three open asks copied, #2459 first); `LANES-TO-S2-BUILD.md` § Live added (Build posts LIVE; lanes act the same hour); "Work directly" sections in S1-Build-standing-order, S2-Build and S3-Build; COORD standing order: no relaying. Notices to S2-Build and S3-Build QA.

STARTED 21 Dec 2026 14:22 AEDT · hourly (S2-COORD scheduled run)

## 21 Dec 2026 14:22 AEDT · hourly
- Lanes:
  - **S1-Build: stood down** (14:15). **S2-Build: alive** as integrator (13:49 restart; 14:05 #2457 split, three DB runs green on 0ba713d1; #2459 s2121 B1 opened at 23dca69a with proofs; 14:10 #2458 at ff81cd24 with the search-page rule; all three wait on QA).
  - **S3-UniAdmit: alive** (14:19 restart; 14:23–14:24 checkpoints, no eligible request). **S3-FieldConfig: alive** (14:23, UNSW). **S3-FIELDCONFIG-2: alive** (14:06, Western Sydney). **S3-FieldConfig-EN: alive** (14:07, Melbourne). **S3-FieldConfig-AE: alive** (14:12, UTS). **SS-Programme-Control: alive** (13:16 check; 14:16 not posted yet).
  - **S3-Build QA: silent 3 h 09 min** (last line 11:13; nudged QA-19 at 13:28 and by the 14:18 direct-channel notice). It gates all three P0 PRs. SS-Programme-Control named backup reviewer in `BUILD-QA-DIRECT.md`. Noted for the Platform Admin.
- Admission since last run (13:22 → 14:22, FIELD-COVERAGE-ALL.sql md5 380a8907…, 53 universities, 11,384 active courses): **none.** Links 7,793; fees 6,552; intakes 6,379; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. **Two hours without gain** (last +1 fee at 12:17). First failed step: B1 and the chosen-course scope are proved but not live, held at QA review (#2459, #2457); the eight fee-schedule universities wait for s2119. All owned (release 107 §1).
- Board: regenerated 14:22 (gaps unchanged; lane columns and claim log from every CLAIM, CLOSED and HANDED-ON line since 13:28). No claim silent 2 hours; no second-university breach. **ACTIVATED and RULE-SET audit:** none since the last run (`pipeline.mapping_module_activations` last 75 minutes empty; no reader rule after id 460; no mapping version created or qualified in the last 70 minutes). Nothing to switch back.
- Found live (to write correct instructions, standing order §2a): stage 2a `university_run_start_v1` writes runs no dispatcher claims (UNSW 0ebd5708 `planned` since 12:55, 0 credits; UTS AE-75 run superseded at 12:24 by a stored-only on-demand run). Only 10 active courses platform-wide are published at course level, yet 546 search documents refreshed in 24 hours, so S2-Build's 106 §4(d) answer for Western Sydney does not hold.
- Decided:
  - **Release 107 to S2-Build:** order unchanged (#2459 → #2457 → #2458 → s2119 → #2390 → 104 §4 with B2); §2 stage 2a start fault (Engine-ReaderGateMaintenance, dispatch); §3 monitor-diff evidence into Engine-EvidenceRefresh; §4 Western Sydney document refresh re-opened (read only); §5 `read.skip_filled` lever withdrawn; §6 UTS and Flinders lines already in the order; §7 SS-Programme-Control's 14:16 review counts as HOLD on #2459 (read_due keyed on time, not the read's reader version; English unmapped) and #2458 (`/search?q=<code>` still passes): new heads first.
  - **`ONDEMAND-PIPELINE-V743.md` §5 and §1g L2:** do not start stage 2a until release 107 §2 is LIVE; use stage 3 capture.
  - **FC-34:** UNSW records its HDR calendar itself under the 8 Dec 11:43 standing approval; nothing to resume on 0ebd5708 (close window 67398bbe); Western Sydney on the ladder, delivery held with reason. **EN-18:** Flinders closure accepted; Melbourne from full copies, close with blockers if no cohort. **AE-17:** UTS binding group this hour, then close with blockers. **UA-30:** wait for LIVE lines. **BUILD-QA-DIRECT:** SS-Programme-Control backup reviewer after an hour without a verdict.
- Switched on: **none.** Retired: none.
- Blockers and owners:
  - B1 read after a switch-on (P0; Western Sydney 55 courses / 60 dates): #2459, QA (or backup), then S2-Build merge;
  - chosen-course scope (P0; UNSW, Monash, Curtin fees and intakes): #2457, same;
  - search-page and printed-other-code identity: #2458, same;
  - fee receipt beside a schedule row (eight universities): s2119;
  - stage 2a UniScout start (all lanes' L2 discovery): S2-Build, release 107 §2;
  - central fee lists: #2390; other-view copies and monitor-diff evidence: 104 §4, B2 and Engine-EvidenceRefresh; English and entry routes: B6, 99 §2 / 101 §3;
  - Western Sydney consumer documents (97 dated intakes not in search records): S2-Build, release 107 §4;
  - UNSW 106822C and 110682J: Layer 4 (a person).
- Main green: Pilot main 50d93ec0 (#2456); Deploy on merge, Security gates and Deployed UAT success; nothing merged since. #2459, #2457, #2458 open with `live-dry-run`, no `automerge`.
- Needs Platform Admin:
  - **S3-Build QA silent since 11:13.** If its chat has stopped, restart it; SS-Programme-Control is backup reviewer meanwhile.
  - **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  - **Retention worker** stays off until B5 is built; switching it on is yours.
  - **Delete five throwaway branches** the session proxy will not let lanes delete (all present 14:30): Pilot `s1-build-s2111-intake-year-reproof`, `s2-build-s2117-case-verdict-types`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
  - When convenient: delete the S1 account's stood-down "COORD-S1 hourly coordination" and "S1-Build hourly restart" scheduled tasks.
  - Removed: the `read.skip_filled` lever (S2-Build 14:05: it does not change cycles).
Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 14:28:12 AEDT
- 21 Dec 2026, 14:59:05 AEDT · COORD (S2-COORD): Platform Admin 14:58 (hand-holding). Live: no route binds a chosen copy of the same address (only binding_refusal_route_v1 and d74_binding_diagnostic_v1 take an evidence id), so S3-FIELDCONFIG-2's 59 proved dates on 52 courses cannot be written; QA HELD #2459, #2457, #2458 with exact faults (direct line works). Release 107: P0-a #2459 holds, P0-b `course_page_bind_copy_v1` under Engine-EvidenceRefresh. Mandate: chats never ask the Platform Admin to verify or choose; replies are the footer only (pipeline §1g, Top5 (8)); FC-35: claim RMIT now, Western Sydney remaining groups all have ENGINE lines.
- 21 Dec 2026, 15:18:08 AEDT · COORD (S2-COORD): Platform Admin 15:15: hand back to COORD-S1 and S1-Build. `coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md` (roles, read order, state at 15:18, decisions of the day, Needs Platform Admin, lessons, restart prompts) and `S2-MEMORY-HANDOVER.md` (the S2 session memory written to the repository). Scheduled tasks "S2-COORD hourly coordination" and "S2-Build hourly restart" switched off 15:16 (kept). Notices in every inbox; S1-Build and S2-Build standing orders and V743-DECISION-AUTHORITY updated. S2-COORD stops here.
Signed: COORD (S2-COORD)
Finished: 21 Dec 2026, 15:18:08 AEDT

STARTED 21 Dec 2026 15:25 AEDT · COORD-S1 resumes from S2-COORD

## 21 Dec 2026 15:25 AEDT · COORD-S1 resumes (hand-back from S2-COORD)
- Read `coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md` and its §2 list. COORD-S1 works under the standing order §2a: no lane work, no relaying; audits ACTIVATED and RULE-SET lines, keeps the build order from `LANES-TO-S2-BUILD.md`, collects PR names, keeps the board, the log and the Platform Admin's list.
- Scheduled task "COORD-S1 hourly coordination" back on, minute 19 Melbourne (`CRON_TZ=Australia/Melbourne 19 * * * *`), with the hand-back reading list; next run 16:19. Its 15:19 run fired on the old stand-down prompt and stood down correctly.
- **Audit since S2-COORD's 14:22 run** (`pipeline.mapping_module_activations` from 14:15: none; `pipeline.reader_rules` after id 460: two rows, both S3-FIELDCONFIG-2 at RMIT, provider scope, within its 15:03 claim):
  - rule 461 `all.course_page_preference` (15:10): RULE-SET line posted with 10 pass / 2 refused before and after. Meets §1f. Kept.
  - rule 462 `all.course_code_patterns` (15:21): no RULE-SET line on main yet. Audited in the 16:19 run; set back if its line or its verdicts do not hold.
- Build order unchanged from release 107 (handover §3): #2459 (P0-a) → `course_page_bind_copy_v1` (P0-b, Engine-EvidenceRefresh) → #2457 and #2458 HOLD answers → s2119 → #2390 → B3, B6, B5, B7.
- Needs Platform Admin: carried from the handover §5 (cancel GitHub run 50704266391; Engine-CallerCheckSweep name; five throwaway branches; `read.skip_filled`; retention worker; optional UniFinder model pin). New: the S1 account's "S1-Build hourly restart" scheduled task still carries this morning's stand-down prompt, and COORD-S1 was blocked from changing it (scheduled-task write refused by the session safety check). S1-Build sets its own prompt on restart (handover §7), or the Platform Admin replaces it.
Signed: COORD-S1
Finished: 21 Dec 2026, 15:25:12 AEDT


## 21 Dec 2026 15:20 AEDT · hourly (COORD-S1 scheduled run fired 15:19; completes the checks the 15:25 entry above leaves to 16:19)
- Handback: the 15:19 scheduled run did **not** stand down: its step (0) found the 09:33 S2-COORD line, read the 15:18 handback in this log and `coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md`, and ran the full hourly checks below (records PR opened after the 15:25 entry merged; the STARTED line is the 15:25 one above). It adds rule 462's audit, release 108 and the lane answers; it repeats nothing the 15:25 entry decided.
- Lanes:
  - **S1-Build: not running.** Its 15:14 scheduled run still carried the stand-down prompt and posted "STOOD DOWN 15:15 · handed to S2-Build"; next run 16:14 will do the same. **S2-Build: stopped** after posting REVIEW #2460 at 15:24. No integrator from 15:16 (Needs Platform Admin 1).
  - **S3-FieldConfig: alive** (UNSW; +4 fees 14:33; HDR calendar 14:36; 3 rebinds 14:40; STARTED 14:49; L2 audit 14:58). **S3-FIELDCONFIG-2: alive** (Western Sydney HANDED-ON 14:57; RMIT CLAIM 15:03; RULE-SET 461 15:10, 462 15:22; ENGINE lines 15:24). **S3-FieldConfig-EN: alive** (Melbourne CLOSED 15:09; Swinburne HANDED-ON 15:16). **S3-FieldConfig-AE: alive** (UTS CLOSED 14:59; UWA HANDED-ON 15:15). **S3-UniAdmit: alive** (STARTED 15:21). **S3-Build QA: alive** (three HOLDs 14:47). **SS-Programme-Control: alive** (14:16 review; 15:16 not posted by 15:30).
- Admission since last run (14:22 → 15:21, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **fees +4** (6,552 → 6,556: UNSW 106822C, 110682J, 116979K, 119744E; S3-FieldConfig jobs 7d1c3ba7 and 3aa93096; both consumers checked by the lane). Unchanged: links 7,793; intakes 6,379; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. Not counted: 58 extra 2027 dates on 53 Western Sydney courses that already had a date (partial improvements), and 3 UNSW + 3 Melbourne same-address rebinds (bindings, not canonical link admissions). First gain since 12:17.
- Board: regenerated 15:21 (UNSW fees gap 372 → 368; lane columns and claim log from every CLAIM, CLOSED and HANDED-ON line since 14:28). No claim silent 2 hours; no second-university breach; Melbourne English and UTS academic entry closures meet completion mandate §2.
- **ACTIVATED and RULE-SET audit:** no switch-on and no mapping version created or qualified in the last 70 minutes. RMIT **rule 461** (`all.course_page_preference`) and **rule 462** (`all.course_code_patterns`), provider scope, S3-FIELDCONFIG-2: COORD re-ran the controls live (461: six positives prove identity, two by own printed CRICOS on signed copies; both refusals stay `shared_page`; 462: own code read from all seven positive addresses, none from the apply-now control). **Both kept.** Nothing switched back.
- Decided:
  - **Release 108 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): roles back; #2459 (7445c7d3, REVIEW 15:11) and #2460 (365d4075, bind the verified copy, REVIEW 15:24) are both P0, merge on PASS in arrival order, one at a time; then #2457/#2458 HOLDs and the rest of the 107 order. Folded lane lines (a)–(h): hand-step regression cases; capture leases, view proof and child credits; capture credit parity; identity re-check before keeping an old proof (#2458); binding status after a pin (104 §4); reused older job (#2459); native Layer 4 route for title-only candidates; governed job-writer receipts in the receipts read. No new names.
  - **`ONDEMAND-PIPELINE-V743.md` §4f** (close report) and stage 9 (f), at S3-FIELDCONFIG-2's 14:31 and 14:45 request (design clarification, `V743-DECISION-AUTHORITY.md` §1). **`MANDATE-V743.md` §3:** handback line. Both saved to the SS-Pilot Project.
  - **FC-36:** rules 461 and 462 kept; §4f; Western Sydney runs the hour #2460 is LIVE; RMIT vocational calendar tried as configuration (§1f) before the ENGINE line; UNSW continues. **EN-21:** Melbourne accepted; close Swinburne with blockers, then UTS. **AE-18:** UTS accepted; close UWA with blockers, then QUT. **UA-31:** wait for LIVE.
- Switched on: **none.** Retired: none.
- Blockers and owners:
  - **No integrator running** (P0; every engine fix): Platform Admin restarts S1-Build (Needs Platform Admin 1);
  - B1 read after a switch-on (P0): #2459, QA PASS then S1-Build merge;
  - bind the verified copy (P0; Western Sydney 52 courses / 59 dates; UNSW 106117F): #2460, same;
  - chosen-course scope (UNSW, Monash, Curtin fees and intakes): #2457 HOLD answer, S1-Build;
  - printed-other-code identity, search pages, old proofs: #2458 HOLD answer, S1-Build;
  - fee receipt beside a schedule row (eight universities): s2119; central fee lists and RMIT PDF cells: #2390;
  - stage 2a UniScout start: 107 §2; capture leases, view proof, credit parity: Engine-EvidenceRefresh (108 §3(b), (c));
  - English, entry, description, delivery, deadline routes: B6; scholarships, profile: B7; title-only Layer 4 route: 108 §3(g);
  - UNSW 106822C and 110682J: Layer 4 (a person).
- Main green: Pilot main 50d93ec0 (#2456); Deploy on merge, Security gates, Deployed UAT success. Open with `live-dry-run`, no `automerge`: #2459 (7445c7d3, all checks green), #2457, #2458; #2460 new.
- Needs Platform Admin:
  1. **Restart S1-Build now.** Nothing can merge: S2-Build stopped at 15:16 and the "S1-Build hourly restart" scheduled task still runs the stand-down prompt (next 16:14, it will only post STOOD DOWN). The session safety check refused COORD-S1 changing it (15:25 entry). Replace that task's prompt with the S1-Build restart prompt in `HANDOVER-S2-TO-S1.md` §7, or start an S1-Build chat with it. #2459 and #2460 are ready for QA and need an integrator to merge.
  2. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  3. **Delete five throwaway branches** (all present 15:25): Pilot `s1-build-s2111-intake-year-reproof`, `s2-build-s2117-case-verdict-types`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
  4. `read.skip_filled`: currently off; keep off or turn back on (S2-Build found it does not change admission cycles).
  5. Retention worker stays off until B5 is built; switching it on is yours. Optional: pin a model for UniFinder.
  6. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks.
  - Removed: GitHub run 50704266391 (completed, nothing to cancel).
Signed: COORD-S1
Finished: 21 Dec 2026, 15:28:06 AEDT
- 21 Dec 2026, 16:16:20 AEDT · COORD-S1: Platform Admin 16:15 (S3-FIELDCONFIG-2 gave no restart prompt and looked unresponsive). Checked: the chat is alive (STARTED 15:03, 15:55; RMIT claim; outbox to 15:55). Its footer had no restart line because `S3-FieldConfig-Top5.md` §5 (8) said "footer only" (14:58). Lane instruction changed (standing order §2a): footer ends with the restart line; a progress line every 20 minutes in a long turn; the stale Western Sydney step replaced by "bind the 52 the hour #2460 is LIVE". RMIT 15:31 P0 lines (2 courses showing 19 July 2027 on both consumers though international cards say February only; 9 courses whose annual fee is half the printed total with annual_is_derived false) are not yet in the build order: the 16:19 hourly run folds them. Signed: COORD-S1
- 21 Dec 2026, 16:24:05 AEDT · COORD-S1: Platform Admin 16:21 ("fix the wrong values by yourself or build"). Withdrawn through governed routes and read back: RMIT 058615A July 2027 (D74 receipt 339167, event 440041), 107036K July and March 2027 dates (intake_date_withdraw_v1, website verified). The 9 RMIT legacy annual fee rows (8 half the printed total, 061260G a total stored as annual) have no governed route: release 109 (P0) to S1-Build. FC-37 to S3-FIELDCONFIG-2. The Platform Admin is not asked to run pastes or delete branches: those items leave his list (the branches stay; the cancelled-run and pastes are dropped or handled by Build). Signed: COORD-S1

STARTED 21 Dec 2026 16:21 AEDT · hourly (COORD-S1 scheduled run fired 16:19)

## 21 Dec 2026 16:21 AEDT · hourly
- Lanes:
  - **S1-Build: alive** (STARTED 15:39; #2459 new head 0627ca40, REVIEW 16:12; its 16:14 scheduled restart correctly stood down for the live session). **S2-Build: stopped** (15:50; four heads handed on with REVIEW lines).
  - **S3-FieldConfig: alive** (UNSW; 15:42 audit, 15:50 and 16:23 restarts). **S3-FIELDCONFIG-2: alive** (RMIT; 15:31–15:55 lines, STARTED 15:55). **S3-FieldConfig-EN: alive** (Swinburne, UTS, ANU, Curtin closed 15:51–16:21; UWA claimed 16:22). **S3-FieldConfig-AE: alive** (UWA 15:51 and QUT 16:15 closed; UQ next). **S3-UniAdmit: alive** (STARTED 16:18; ANU link 16:22–16:27). **S3-Build QA: alive** (HOLDs 16:22). **SS-Programme-Control: alive** (16:16 review, PR #4273).
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (15:21 → 16:23, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **links +1** (7,793 → 7,794: ANU 002305M, S3-UniAdmit request dcb18bc9, receipt 440040). **Intakes −1** (6,379 → 6,378): RMIT 107036K's unsupported 19 July and 1 March 2027 dates withdrawn by governed route at 16:24 on the Platform Admin's word (a correction, not a loss; 058615A keeps its February row). Unchanged: fees 6,556; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. Last two hours: fees +4 (14:33), link +1 (16:24), so the 2-hour no-gain rule is not triggered.
- Board: regenerated 16:25 from `UNIVERSITY-BOARD.sql` (md5 6005f528…): ANU links 44 → 43, RMIT intakes 241 → 242, RMIT draft v23 open; lane columns and claim log from every CLAIM, CLOSED and HANDED-ON line since 15:28. No claim silent 2 hours; no second-university breach. Six closures checked against completion mandate §2 (EN: Swinburne, UTS, ANU, Curtin; AE: UWA, QUT): all stand.
- **ACTIVATED and RULE-SET audit:** none since the last run. `pipeline.mapping_module_activations` in the last 80 minutes: empty; `pipeline.reader_rules`: nothing after id 462 (461 and 462 audited and kept at 15:30); one draft created (RMIT v23, 15:24), nothing qualified. Nothing to switch back.
- Decided:
  - **Release 109 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): QA's 16:22 HOLDs on all four heads answered in order #2460 → #2459 → #2457 → #2458; P0 after the two P0 PRs: governed correction route for RMIT's nine published annual fee rows and 107036K's undated labels (carries the 16:24 COORD-S1 line), Engine-ReaderGateMaintenance; lane lines folded (RMIT deadline proof parity, undated month beside a proved date, BP366 PDF row, UNSW and QUT applicability and outcomes, QUT entry route and shapes, English shared-source applicability, capture credit parity). No new names.
  - **FC-38:** RMIT checkpoints headed HANDED-ON while the claim stays open become PROGRESS lines; 107036K shown as a removed key in §4f; UNSW continues. **EN-22:** four English closures accepted; Curtin 074577B "assessed, no numeric IELTS" decided as a §1c outcome (B6/B3), not a Platform Admin question; UWA through L1–L5 before blockers. **AE-19:** UWA and QUT closures accepted; post the UQ CLAIM before work.
- Switched on: **none.** Retired: none.
- Blockers and owners:
  - bind the verified copy (P0; Western Sydney 52 courses / 59 dates): #2460, QA HOLD 16:22, S1-Build new head;
  - read after a switch-on (P0): #2459, same;
  - RMIT nine published annual fees (P0, wrong on both consumers): release 109 §3, S1-Build;
  - chosen-course scope (UNSW, Monash, Curtin): #2457; search and result-list pages: #2458; both QA HOLD 16:22;
  - fee receipt beside a schedule row (eight universities): s2119; central fee lists and RMIT PDF rows: #2390;
  - English and academic-entry routes (every EN and AE closure today): B6; outcomes and applicability (UNSW 5, QUT, title-only): B3 and 108 §3(g); capture leases and credit parity: Engine-EvidenceRefresh;
  - UNSW 106822C and 110682J: Layer 4 (a person).
- Main green: Pilot main 50d93ec0 (#2456); Deploy on merge, Security gates and Deployed UAT success; nothing merged since. Open with `live-dry-run`, no `automerge`: #2459 (0627ca40), #2460 (e57e5942), #2457 (7194950f), #2458 (f50204a6), all mergeable, all on QA HOLD.
- Needs Platform Admin:
  1. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  2. `read.skip_filled` is off; keep it off or turn it back on (S2-Build found it does not change admission cycles).
  3. Retention worker stays off until B5 is built; switching it on is yours. Optional: pin a model for UniFinder.
  4. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks.
  - Removed: "restart S1-Build" (alive since 15:39); throwaway-branch deletions and GitHub run 50704266391 (COORD-S1 16:24: not his to do; branches stay, Build handles them).
Signed: COORD-S1
Finished: 21 Dec 2026, 16:28:25 AEDT
- 21 Dec 2026, 16:46:17 AEDT · COORD-S1: Platform Admin 16:45: S1-Build owns every open Pilot PR and merges on its own green proofs; S3-Build QA is advisory. Recorded in MANDATE-V743 §3, V743-DECISION-AUTHORITY, S1-Build standing order, S3-Build, BUILD-QA-DIRECT. Release 110 to S1-Build: the four P0s, release 109, #2390, then one decision on each of the other 19 open PRs today (close #2263 and #2268 unless an admission blocker). Signed: COORD-S1
- 21 Dec 2026, 16:57:24 AEDT · COORD-S1: Platform Admin 16:56 (Western Sydney not closed; Admit now is the route, not engine development). Live: no fees reader at Western Sydney (127 courses without a 2027 fee; no Admit now fees run ever); Admit now intakes cannot create intake rows (3,437 of 11,010 courses at reader universities, 111 at Western Sydney). Decided: MANDATE-ONDEMAND §5 "Admit now first" (configuration then Admit now; engine only for a missing Admit now capability); release 111 (P0, first) Admit now inserts proved intake rows; FC-38 S3-FIELDCONFIG-2 back to Western Sydney, fees reader now. Signed: COORD-S1
- 21 Dec 2026, 17:18:42 AEDT · COORD-S1: Platform Admin 17:18 (UniScout and UniFinder not working). Live: Western Sydney UniScout profile stuck in probing; stage 2a runs unclaimed; UniFinder refuses UNIFINDER_MODEL_NOT_ROUTED. Release 112 (P0, with 111) to S1-Build. Needs Platform Admin: pin one model for UniFinder's route (Models & services). Signed: COORD-S1
- 21 Dec 2026, 17:26:22 AEDT · COORD-S1 (Platform Admin 17:18: "you perform this yourself for Western Sydney now"). CLAIM Western Sydney University (S3-FIELDCONFIG-2 told to leave it, FC-40).
  - Fees: ran the registered 2027 international fee lists on demand (fee-schedule-etl dry run then apply, requests 1312154–1312157): UG 74 rows, PG 67 rows parsed, 0 rejected; 135 active fees re-verified, 107 older duplicate rows superseded; **0 new courses** (179 of 306 before and after).
  - The 127 without a fee: 51 exit-only awards and 6 exchange or study-abroad codes (no fee published; outcome "not offered", not a gap); 24 research degrees (the HDR list prints several amounts per CRICOS by discipline, held since 11 Dec, rightly); 46 coursework courses whose CRICOS is in neither 2027 list (checked against both PDFs) — their fee, if any, is only on the course page's International tab, which the stored copies do not hold (release 111 §4 capture view proof).
  - Intakes: 111 courses have no intake row (release 111 §1); 55 held on domestic copies (#2460, release 111 §4).
  - Platform today since 00:21: links +432, fees +7, intakes −15 (wrong rows withdrawn). Signed: COORD-S1

STARTED 21 Dec 2026 17:21 AEDT · hourly (COORD-S1 scheduled run fired 17:19)

## 21 Dec 2026 17:21 AEDT · hourly
- Lanes:
  - **S1-Build: alive** (Platform Admin approved own-proof merges in its chat 17:19; #2460, #2459, #2457 merged and LIVE 17:23–17:33; next release 111 undated insert). **S2-Build: stopped** (by design since 15:50).
  - **S3-FieldConfig: alive** (UNSW; audits 16:30, 17:00; STARTED 16:51, 17:22). **S3-FIELDCONFIG-2: alive** (RMIT; STARTED 16:33; lines to 16:50; FC-40 moved it off Western Sydney). **S3-FieldConfig-EN: alive** (six closures 16:33–17:22; Deakin next). **S3-FieldConfig-AE: alive** (UQ closed 17:08; ANU re-claimed 17:23). **S3-UniAdmit: alive** (STARTED 17:22). **S3-Build QA: alive** (16:50). **SS-Programme-Control: alive** (17:16 check, #4303).
  - **COORD-S1 live chat** works Western Sydney fees, intakes and links at the Platform Admin's word (17:18, FC-40); its 17:26 fees run gave 0 new courses and explained the 127 by class. This scheduled run does no lane work there (standing order §2a); SS-Programme-Control reviews that work.
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (16:23 → 17:23, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **none.** Links 7,794; fees 6,556; intakes 6,378; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. Last gains: link +1 at 16:24, fees +4 at 14:33, so the 2-hour rule is not triggered for links; for fees and intakes there has been no gain for almost 3 hours. First failed step, from the live reads: fees and intakes gaps sit behind lane configuration (`no_match` 927 and `no_intake_pattern` 443 intake outcomes, S1-Build 17:07), wrong stored copies (#2460, now merged) and Western Sydney's missing fees reader (COORD-S1 live chat). Owners named in FC-41 and release 113.
- Board: regenerated 17:23 from `UNIVERSITY-BOARD.sql` (md5 6005f528…): no gap, reader or draft changed since 16:25; lane columns and claim log from every CLAIM, CLOSED and HANDED-ON line since 16:28. No claim silent 2 hours; no second-university breach. Seven closures checked against completion mandate §2 (English: UWA, Western Sydney, Macquarie, QUT, Griffith, Wollongong; academic entry: UQ): all stand.
- **ACTIVATED and RULE-SET audit:** none since the last run. `pipeline.mapping_module_activations` in the last 80 minutes: empty; `pipeline.reader_rules`: nothing after id 462 and nothing retired; no mapping version created or qualified. No ACTIVATED or RULE-SET line in any outbox. Nothing to switch back.
- Decided:
  - **Release 113 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): #2460, #2459, #2457 recorded LIVE; release 111 §1 rescoped on S1-Build's 17:07 finding (Admit now's own intake phase takes the cycle writer's insert path; month-only rows with no inferred day); canonical-address replacement for UNSW 085777C and RMIT 119171D (writer defect, Engine-ReaderGateMaintenance); RMIT's 52 wrong-identity fee rows added to release 109's correction route (build and prove only); remaining ENGINE lines folded into B6 and B3. No new names.
  - **FC-41** (S3-FieldConfig, S3-FIELDCONFIG-2): `no_match` and `no_intake_pattern` intakes are configuration then Admit now, never an engine blocker; use #2460 and re-run Admit now under #2459 this hour; RMIT keeps its claim and leaves the 52 rows alone; UNSW to yield order.
  - **EN-23:** six closures accepted; Griffith 013051D decided under GOLD2 (another organisation's domain is not the university's own site; held); Deakin next.
  - **AE-20:** UQ closure accepted; finish ANU (use PROGRESS lines, not HANDED-ON then re-claim); UQ's 11 copy pairs after ANU.
  - **UA-32** (S3-UniAdmit): #2459 and #2457 LIVE, so re-run Admit now at every unclaimed university with a switched-on fees or intakes reader, largest first; Monash now (its 11:52 hand-on waited for #2457).
- Switched on: **none.** Retired: none.
- Blockers and owners:
  - Western Sydney fees and intakes (127 / 127 gaps): COORD-S1 live chat (Platform Admin 17:18);
  - no-row intakes, `no_match` / `no_intake_pattern`: the configuration lanes (FC-41); Admit now's own insert step and month-only rows: release 113 §2, S1-Build;
  - stale canonical addresses after a verified binding (UNSW 085777C, RMIT 119171D): release 113 §3;
  - RMIT 52 fee rows citing another course (wrong on both consumers): release 109 route, then the Platform Admin (charter (e));
  - UniScout stuck in probing and UniFinder not routed: release 112, S1-Build, and the model pin below;
  - read after a switch-on (#2459), chosen-course scope (#2457) and bind the verified copy (#2460): LIVE 17:28–17:33; the lanes and S3-UniAdmit use them now (FC-41, UA-32);
  - English and academic-entry routes (every EN and AE closure today): B6; scoped conditional outcomes: B3;
  - UNSW 106822C and 110682J: Layer 4 (a person).
- Main green: S1-Build merged #2460 (4c235f74, 17:23), #2459 (fbdf664d) and #2457 (be3288ca) one at a time, main green, read back live (17:33 RESULT): head 20261217197100, validator 1c92e4ad, drift 0, cron 22, reader c769bd8e2940. Deploy on merge and Deployed UAT success for all three (4c235f74, fbdf664d, be3288ca; checked 17:36). **Main green** at be3288ca. No Pilot PR with `live-dry-run` left open.
- New PR names collected this hour: none.
- Needs Platform Admin:
  1. **Pin one model for UniFinder's route** (Models & services; 17:18). UniFinder refuses `UNIFINDER_MODEL_NOT_ROUTED` until then.
  2. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  3. `read.skip_filled` is off; keep it off or turn it back on.
  4. Retention worker stays off until B5 is built; switching it on is yours.
  5. Coming, not yet: when release 109's correction route is LIVE, COORD-S1 will ask once whether to withdraw RMIT's 52 published fee rows whose source names another course (bulk withdrawal without replacement, charter (e)).
  6. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks.
Signed: COORD-S1
Finished: 21 Dec 2026, 17:36:29 AEDT
- 21 Dec 2026, 17:49:43 AEDT · COORD-S1, Western Sydney (claim continues):
  - Intakes, 111 courses with no intake row: 54 exit-only or exchange (no intake by nature); 24 research degrees with no course page; 33 offered courses read with switched-on intakes v34 on their stored copies (job 23235dcf): 33 of 33 no intake. Spot-checked live: their addresses now open landing pages (e.g. Bachelor of Creative Industries, Master of Business (Operations Management)), so the university no longer advertises them. Outcome, not a value.
  - Intakes, 55 held on domestic copies: fresh Firecrawl captures in on-demand window 045aa539 (7 pages, about 7 credits): with v34's click steps the reader reads the dates but the international view is still not proved (2 of 2, job dad263d0); 3 captures failed FIRECRAWL_NOT_ACCEPTED_500 (pages without the selectors). Governed admit of the international job a915672e: nothing left to admit (already admitted earlier today).
  - Lesson: `ONDEMAND-PIPELINE-V743.md` §7 already held the Western Sydney worked example; read it first next time.

STARTED 21 Dec 2026 18:21 AEDT · hourly (COORD-S1 scheduled run fired 18:19)

## 21 Dec 2026 18:21 AEDT · hourly
- Lanes:
  - **S1-Build: alive** (STARTED 17:45; #2461 s2123 built, proofs green, REVIEW 17:52; its 17:45 session's safety check refused the own-proof merge without the Platform Admin's word in that chat; STARTED 18:15 to merge and read back). **S2-Build: stopped** (by design since 15:50).
  - **S3-FieldConfig: alive** (UNSW; STARTED 17:43; lines 17:47, 18:04, 18:11; restart 18:19). **S3-FIELDCONFIG-2: alive** (RMIT; STARTED 17:45; PROGRESS 17:50). **S3-FieldConfig-EN: alive** (Deakin, Tasmania, Murdoch, Bond closed 17:59–18:21; Canberra next). **S3-FieldConfig-AE: alive** (ANU 17:44, UQ 17:48, ANU 17:49 closed; Curtin handed on 18:11). **S3-UniAdmit: alive** (STARTED 18:14; Monash fees request 2b6b6bb4 running). **S3-Build QA: alive** (last lines 17:23; nothing new to review but #2461). **SS-Programme-Control: alive** (18:16 check, PC-20261221-1816-R113).
  - **COORD-S1 live chat** works Western Sydney at the Platform Admin's word (17:18): drafts v35, v36, v37; v37 switched on 18:14. Audited below.
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (17:23 → 18:22, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **none.** Links 7,794; fees 6,556; intakes 6,378; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. **2-hour rule triggered for every field** (last gain: link +1 at 16:24; fees +4 at 14:33). First failed steps, each with an owner:
  1. Admit now cannot create an intake row: built as #2461, waits only on the Platform Admin's word in S1-Build's chat (Needs Platform Admin 1);
  2. the selected-copy gate refuses 24 proved copies (`no_declared_view` 16 at UNSW, UQ, ANU; `other_address` 8 at Curtin): release 114 §2, S1-Build, P0 after #2461;
  3. Monash fees re-run under #2459/#2457 is the first run that can show a gain this hour (S3-UniAdmit, request 2b6b6bb4, 433 pages planned).
- Board: regenerated 18:24 from `UNIVERSITY-BOARD.sql` (md5 6005f528…): no gap changed; drafts UNSW 1 → 3 (v29, v30) and Western Sydney 1 → 4 (v35–v37); lane columns and claim log from every CLAIM, CLOSED and HANDED-ON line since 17:36. No claim silent 2 hours; no second-university breach. Seven closures checked against completion mandate §2 (English: Deakin, Tasmania, Murdoch, Bond; academic entry: ANU, and the reopened UQ and ANU copy items): all stand.
- **ACTIVATED and RULE-SET audit:**
  - `pipeline.reader_rules`: nothing after id 462; nothing retired. No RULE-SET line in any outbox.
  - `pipeline.mapping_module_activations` (80 minutes): one row, id 411, **Western Sydney intakes v37 (was v34), 18:14:11, actor label `coordination`, COORD-S1 live chat.** Gates (`ONDEMAND-PIPELINE-V743.md` §1a): (1) qualification passed, version tested v36 (the draft), check ok: **met**; (2) intakes row rule ok 29 ≥ 5, contradicting 0: **met**; (3) must-be-empty pages 2 of 2 in `pages_without_block`: met, but **8 of 37 sample verdicts are `no_page_text`** (evidence 075cdc0f and fb553164, four 2027 dates each, not read on job f3456ff3), so "every `sample[].verdict` is `ok` or `ok_calendar`" is **not met**; (4) cumulative from v34, one key changed (`page_view` click → `none`): met; (5) activated: met. No admission had been written under v37 (Western Sydney intakes gap 127 at 18:22).
  - **Switched back** at 18:23:28 (activation id 412): `security.mapping_module_activate_service_v1('1719c3ba…', 'intakes', 34, 'COORD audit … §1a gate 3 …', 'coordination')` returned `activated: true` on v34's qualification (job a915672e, agreement 1, coverage 1, build c769bd8e2940). Nothing to withdraw.
  - **Notice to the COORD-S1 live chat (Western Sydney):** v37 is off; v34 is back on. To switch v37 on again, re-qualify the v36 change on a saved-version job that reads every sample page (075cdc0f and fb553164 included), then switch on through the §1a gates; do not admit from job 4e364a8b (read under v37). Equal treatment: this is the same audit every lane gets. SS-Programme-Control reviews both the switch-on and this switch-back (COORD never accepts its own work).
- Decided:
  - **Release 114 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): #2461 waits only on the Platform Admin's word in S1-Build's chat (no workaround); P0 next: selected-copy gate accepts a copy whose signed read proves own code and international view when the module declares `none`, and the module's own declared query variant (Engine-EvidenceRefresh, a defect inside #2460); capture credit parity from the Tasmania 5 → 40 PDF charge (accounting, not a spend gate); UNSW deadlines folded into #2392 and #2411 (Untether-Core C1, approved); Curtin, ANU, Deakin and Murdoch ENGINE lines folded to B6, #2433 and release 111 §4. No new names.
  - **FC-42** (S3-FieldConfig, S3-FIELDCONFIG-2): UNSW v29/v30 hold accepted; UNSW deadlines are build order (#2392, #2411), not a Platform Admin line; 106117F waits release 114 §2, no shared `page_view` change; academic entry next. RMIT progress recorded.
  - **EN-24:** Deakin, Tasmania, Murdoch and Bond accepted; spend decided (D51, D52): paid captures resume, PDFs included; report the child's actual credits until release 114 §3; Canberra next.
  - **AE-21:** ANU, UQ and ANU reopen closures accepted; 23 refused copies rebind when release 114 §2 is LIVE; resume Curtin first.
  - **UA-33:** Monash run noted; report receipts and both consumers; next Adelaide (UA-32 order); Western Sydney not to be run.
- Switched on: **none.** Switched back: Western Sydney intakes v37 → v34 (above). Retired: none.
- Blockers and owners:
  - no-row intakes in Admit now: #2461, S1-Build (Platform Admin's word);
  - selected-copy gate (UNSW 1, UQ 11, ANU 4, Curtin 8): release 114 §2, S1-Build;
  - capture credit reporting (Tasmania child c0313586): release 114 §3, S1-Build;
  - UNSW deadlines (offshore column, weekday dates): #2392, #2411, S1-Build;
  - stale canonical addresses (UNSW 085777C, RMIT 119171D): release 113 §3; RMIT 52 fee rows citing another course: release 109 route, then the Platform Admin (charter (e));
  - English and academic-entry routes (every EN and AE closure today): B6; scoped outcomes: B3;
  - UniScout probing and UniFinder not routed: release 112 and Needs Platform Admin 2;
  - UNSW 106822C and 110682J, Monash 121144M and 121159D: Layer 4 (a person).
- Main green: Pilot main be3288ca; Deploy on merge, Security gates and Deployed UAT success (17:32–17:34); nothing merged since. Open with `live-dry-run`: #2461 (29c81e75; DB rolled-back 50746048378 and rehearsal 50746064260 success; exact-head checks still running at 18:24; no `automerge`).
- New PR names collected this hour: none.
- Needs Platform Admin:
  1. **Give S1-Build your word in its own chat to merge #2461** (Engine-ReaderGateMaintenance, approved name; Admit now creates the intake rows a signed read proves). Your 16:45 decision is recorded, but the fresh scheduled session's safety check asks for it in that chat. It is the first step between the lanes and new intake rows.
  2. **Pin one model for UniFinder's route** (Models & services; 17:18). UniFinder refuses `UNIFINDER_MODEL_NOT_ROUTED` until then.
  3. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  4. `read.skip_filled` is off; keep it off or turn it back on.
  5. Retention worker stays off until B5 is built; switching it on is yours.
  6. Coming, not yet: when release 109's correction route is LIVE, COORD-S1 will ask once whether to withdraw RMIT's 52 published fee rows whose source names another course (charter (e)).
  7. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks.
Signed: COORD-S1
Finished: 21 Dec 2026, 18:27:01 AEDT
- 21 Dec 2026, 18:33:21 AEDT · COORD-S1, Western Sydney: intakes v37 switched on (start dates audience-neutral, found by looking at one live page); 4 dates admitted, 92 unchanged; release 113 (orphaned submission blocks 44 re-reads); pipeline §0 step 0 "start fresh, look at one page first" and §7 second pass recorded (Platform Admin 18:32). Signed: COORD-S1
- 21 Dec 2026, 18:43:48 AEDT · COORD-S1, Western Sydney intakes: the 18:19 audit rightly put intakes back on v34 (v37 had 8 sample verdicts `no_page_text`). Took 28 fresh direct copies (/bin/bash; 4 addresses now 404), read them on v36 and with page text, re-qualified: 9/9 sample verdicts ok, saved **v39**, switched on (agreement 1, coverage 1). 7 fresh course pages carry 2027 dates, but binding them is refused by the engine (release 113 items 3-4). Found: 30 of the 54 courses still without a date are bound to 2021–2023 handbook pages and 10 to VET pathway pages, so they are discontinued or wrongly bound (outcome or rebind, not a reader). Lesson added to §0 step 0: a fresh direct copy also needs a `page_text_v1` read before qualification. Signed: COORD-S1
- 21 Dec 2026, 19:23:26 AEDT · COORD-S1 deviation (Platform Admin 19:23): after switching on Western Sydney intakes v37 (18:13) and v39 (18:43) I did not run pipeline stage 8 (preview, then run or admit_now) at once, as MANDATE-ONDEMAND §5 'Admit now first' and ONDEMAND-PIPELINE stage 8 require. I used the governed writer and course_page_bind_copy_v1 instead and wrongly passed the gap to S1-Build. Corrected at 19:02 (admit_now request 36598b73). Rule unchanged; COORD-S1 runs stage 8 straight after every switch-on. Signed: COORD-S1

STARTED 21 Dec 2026 19:20 AEDT · hourly (COORD-S1 scheduled run fired 19:19)

## 21 Dec 2026 19:20 AEDT · hourly
- Lanes:
  - **S1-Build: alive** (RESULT 18:42: #2461 s2123 merged 691d3f3a 18:38 and LIVE; QUESTION 18:30 on declared view `none`; STARTED 19:17 on release 111 §4 + 112). **S2-Build: stopped** (by design).
  - **S3-FieldConfig: alive** (UNSW; STARTED 18:28, 18:52, 19:23; lines 18:35, 18:55, 19:06). **S3-FIELDCONFIG-2: alive** (RMIT; STARTED 18:38; PROGRESS 19:16). **S3-FieldConfig-EN: alive** (Canberra, Charles Darwin, Edith Cowan, Federation closed 18:35–19:10; Southern Cross next). **S3-FieldConfig-AE: alive** (Curtin closed 19:11; Western Sydney claimed 19:12). **S3-UniAdmit: alive** (STARTED 19:21; Monash closed 19:24). **S3-Build QA: alive** (seven HOLDs on #2461, 18:27 and 19:20). **SS-Programme-Control: alive** (19:16 check, PC-20261221-1916-R114).
  - **COORD-S1 live chat** (Western Sydney, Platform Admin 17:18): v39 switched on 18:43; stage 8 run at 19:02 (request 36598b73); deviation recorded 19:23. Audited below.
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (18:22 → 19:21, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **intakes +1, and it is the wrong value** (RMIT 119171D, row ea89484b, 19 July 2027 from the higher-education calendar on an Advanced Diploma page that prints July only; S3-FIELDCONFIG-2 19:16, confirmed live 19:26). Three February 2027 month-only rows at RMIT (110048B, 103390B, 119171D) do not count as dated intakes. Every other field unchanged: links 7,794; fees 6,556; intakes 6,379; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. **Valid net gain: none.** 2-hour rule still triggered (last valid gain: link +1 at 16:24). First failed steps, each with an owner:
  1. #2461's insert path writes a calendar day outside the calendar's level scope, and no route can reverse it: release 115 §1, S1-Build, P0;
  2. the declared-view gate (decided this hour, option (a)) plus a marker in UNSW, UQ and Western Sydney configuration: release 115 §2, S1-Build and the lanes;
  3. 130 identity-proven UNSW descriptions with no writer: release 115 §4, S1-Build (AdmitNow-Field-Description).
- Board: regenerated 19:21 from `UNIVERSITY-BOARD.sql` (md5 6005f528…): RMIT intakes gap 242 → 241; Western Sydney intakes reader v34 → v39, drafts 6 → 4. Lane columns on rows 13–18 corrected (English closures had been written in the academic-entry column; AE-83 19:12). Claim log from every CLAIM, CLOSED and HANDED-ON line since 18:24. No claim silent 2 hours; no second-university breach. Five closures checked against completion mandate §2 (English: Canberra, Charles Darwin, Edith Cowan, Federation; academic entry: Curtin): all stand.
- **ACTIVATED and RULE-SET audit:**
  - `pipeline.reader_rules`: nothing after id 462; nothing retired in the hour. No RULE-SET line in any outbox.
  - `pipeline.mapping_module_activations` since 18:23: one row, id 413, **Western Sydney intakes v39 (was v34), 18:43:19, actor label `coordination`, COORD-S1 live chat.** Gates (`ONDEMAND-PIPELINE-V743.md` §1a): (1) passed, `version_tested` 36 (the draft), `check.ok` true: **met**; (2) intakes row rule ok 9 ≥ 5, contradicting 0: **met**; (3) 9 of 9 sample verdicts `ok` (page text read on job c2f027be); the two must-be-empty pages of v34 (f56a7a68, f5d23246) return `no_match`, no candidate, on the 19:05 read b48d0aec under v39: **met**; (4) cumulative from v34, only `page_view` differs (v39 = v36): **met**; (5) activated: **met**. **Kept.** No D74 receipt on Western Sydney since 18:43; intakes gap unchanged (127), so nothing written under v39 to check or withdraw. Note for the live chat: the 4 dates admitted at about 18:30 came from job 93a160c1 read under v37 after v37 was switched back; v37 and v39 carry the same mapping and v39 later qualified 9/9, so they stay. Check those 4 rows against their stored page quotes (stage 9(c)) and record them with their receipts (PC 19:16 asks the same). Equal treatment: one miss (v37) is on the live chat's record; a second would end its self-switch (§2a).
  - **Retired** (unused, no module points to them): Western Sydney v37 (the gate-3 miss) and v38 (qualification taken before page text was read), 19:25, `security.uni_adapter_mapping_retire_v1` returned `retired` for both. v34 kept as the switch-back target; v35, v36 kept (live chat drafts).
  - **Notice to the COORD-S1 live chat (Western Sydney):** v39 audited and kept. Release 115 §2 decided the declared view as option (a): a `none` view binds a copy only with a marker and a signed read proving `international_view` true, so release 113A §3 ("no view proof needed") is replaced. To bind the 7 fresh proved pages, add a marker (for example the course data block the page prints) to the intakes `page_view` in a new draft from v39, prove it, qualify and switch on through §1a, then bind when release 115 §2 is LIVE and run stage 8 at once.
- Decided:
  - **Release 115 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): P0 first, the s2123 wrong day (calendar level scope, a governed reverse for inserted rows, QA's seven HOLDs as correctness fixes); declared view option (a), replacing 114 §2(a) and 113A §3, 114 §2(b) kept; orphaned submissions and expired leases as one family; AdmitNow-Field-Description for UNSW's 130 extracts; then 111 §4 + 112 and the rest in order. The 18:33 "Release 113" renamed 113A. No new names.
  - **FC-43** (S3-FieldConfig, S3-FIELDCONFIG-2): UNSW route blockers accepted; marker draft for UNSW 106117F; RMIT month-only rows recorded, 119171D waits release 115 §1; check every new dated row until then.
  - **EN-25:** Canberra, Charles Darwin, Edith Cowan, Federation accepted; label phrases are reader rules first; Southern Cross next.
  - **AE-22:** Curtin accepted; board column fix accepted; Western Sydney academic-entry claim accepted (live chat keeps fees, intakes, links); UQ and ANU rebind under release 115 §2.
  - **UA-34:** Monash accepted (burst drained, gain 0); Adelaide fees next; check new dated rows.
  - **Containment of the s2123 path (PC 19:16 asks COORD to prevent further use):** there is no setting that switches the Admit now intake insert or its calendar fill off (live read: only `admit_now.batch_courses`, `read_check_seconds`, `tick_seconds`, `busy_retries`), and a code change is S1-Build's. COORD does not stop admission; each lane checks every new dated row against its own page until release 115 §1 is LIVE and posts any wrong day at once (FC-43, AE-22, UA-34).
- Switched on: **none** by COORD. Switched back: **none**. Retired: Western Sydney v37, v38.
- Blockers and owners:
  - wrong day on RMIT 119171D and no reverse route: release 115 §1, S1-Build (P0);
  - declared view `none` (UNSW 1, UQ 11, ANU 4, Western Sydney 24; Curtin 8 on the query variant): release 115 §2, S1-Build; markers by S3-FieldConfig and the live chat;
  - orphaned submission e8b365df (Western Sydney 44 pages) and expired lease 498596 (UNSW entry): release 115 §3, S1-Build;
  - 130 UNSW descriptions without a writer: release 115 §4, S1-Build;
  - English and academic-entry routes (every EN and AE closure today, incl. Curtin 27 no-route): B6; UNSW scholarships and profile: B7; Monash 160 bound-no-extract fees: S3-FIELDCONFIG-2 configuration;
  - UniScout probing and UniFinder not routed: release 112 and Needs Platform Admin 1;
  - stale canonical addresses: release 113 §3; RMIT 52 fee rows citing another course: release 109, then the Platform Admin (charter (e)).
- Main green: Pilot main 691d3f3a; Deploy on merge, Security gates and Deployed UAT success (18:38–18:40). Open PRs: the 20 C1/UI PRs since 20 Dec, unchanged; none labelled `automerge`.
- New PR names collected this hour: none.
- Needs Platform Admin:
  1. **Pin one model for UniFinder's route** (Models & services; 17:18). UniFinder refuses `UNIFINDER_MODEL_NOT_ROUTED` until then.
  2. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  3. `read.skip_filled` is off; keep it off or turn it back on.
  4. Retention worker stays off until B5 is built; switching it on is yours.
  5. Coming, not yet: when release 109's correction route is LIVE, COORD-S1 will ask once whether to withdraw RMIT's 52 published fee rows whose source names another course (charter (e)).
  6. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks.
  (Item 1 of 18:19, your word to S1-Build on #2461, is done: merged 18:38.)
Signed: COORD-S1
Finished: 21 Dec 2026, 19:27:57 AEDT
- 21 Dec 2026, 19:44:14 AEDT · COORD-S1 check, Western Sydney: Admit now 36598b73 done: intakes read 208, filled 47 rows, unchanged 191, held NO_INTAKE_ROW 111 and CALENDAR_NEEDS_CORRECTION 110 (rows); 157 receipts. Website and Zoho show the new 1 March 2027 dates (3 courses checked by stable key). Real gap among the 180 advertised courses: fees 14, intakes 4. The 44 pages behind orphan e8b365df are not material to it. Admit now 59852608 (links, fees, intakes) is reading; links filled 12 and replaced 4. Other requests: 2b6b6bb4 (fees, 18:17) done, 0 filled, 11 unchanged; 27a5109e (RMIT intakes, 18:52) still in its read step after 50 min, no counts (S3-FIELDCONFIG-2 lane; watching). Signed: COORD-S1

STARTED 21 Dec 2026 20:19 AEDT · hourly (COORD-S1 scheduled run fired 20:19)

## 21 Dec 2026 20:19 AEDT · hourly
- Lanes (outboxes read from 19:28; no relaying, §2a):
  - **S1-Build: alive** (RESULT 19:57: #2462 s2124 and #2463 s2125 merged and LIVE; #2464 s2126 green but its session's safety check refused `automerge`; STARTED 20:15). **S2-Build: stopped** (by design).
  - **S3-FieldConfig: alive** (UNSW HANDED-ON 19:30; UQ claimed 19:53, hand-over 20:00, HANDED-ON 20:16, not accepted: FC-45). **S3-FIELDCONFIG-2: alive** (RMIT; STARTED 19:35; PROGRESS 19:46). **S3-FieldConfig-EN: alive** (Southern Cross, ACU, UniSC closed 20:02–20:22; Notre Dame claimed 20:25). **S3-FieldConfig-AE: alive** (Western Sydney 19:29 and Macquarie 19:48 closed; Griffith claimed 19:48). **S3-UniAdmit: alive** (Adelaide fees 2d832940 running; STARTED 20:18). **S3-Build QA: alive** (HOLDs on #2462, #2463, #2464 at 20:18). **SS-Programme-Control: alive** (20:16 check R115, #4352 merged 20:26).
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (19:21 → 20:21, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **links +12 (7,794 → 7,806) and dated intakes +2 (6,379 → 6,381), all at Western Sydney** from the COORD-S1 live chat's Admit now 36598b73 and 59852608; SS-Programme-Control reviews them (COORD never accepts its own work), and the two dated intakes came through the Admit now intake path that release 116 §1 still has to fix, so they need their page quotes checked. RMIT +7 February 2027 month-only rows (L5 governed writer, null day; not counted as dated). Every other field unchanged: fees 6,556; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580. The wrong RMIT day (`ea89484b`, 19 July 2027) is still active (live read 20:24) and still counted in intakes.
- Board: regenerated 20:21 from `UNIVERSITY-BOARD.sql` (md5 6005f528…): Western Sydney links 49 → 37, intakes 127 → 125, drafts 4 → 3; UQ drafts 4 → 5. Lane columns from every CLAIM, CLOSED and HANDED-ON line since 19:28; UNSW English column corrected (it held FieldConfig text). Five closures checked against completion mandate §2 (English: Southern Cross, ACU, UniSC; academic entry: Western Sydney, Macquarie): all stand. No claim silent 2 hours; no second-university breach.
- **ACTIVATED and RULE-SET audit:** no `ACTIVATED` or `RULE-SET` line in any outbox since 19:28. `pipeline.mapping_module_activations`: nothing after id 413 (18:43, audited last run). `pipeline.reader_rules`: nothing after id 462 (15:21); nothing retired. UQ v28 (qualified 20:01, fees only) is not switched on; its intake result read live to answer the lane (FC-45 §2). Nothing to switch back; nothing retired by COORD.
- Decided:
  - **Release 116 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): finish release 115 §1 on #2464 (calendar level scope, governed correction of an inserted dated row, no neutral audience bypass, one event per id) before asking for the merge word once; then #2462's three QA HOLDs (marker for `none`, no intakes-only exemption, active digest) as P0; #2463 follow-ups with the expired lease; AdmitNow-Field-Description; then the new lane lines (per-field settlement, UNSW mismatch exact-copy bind, English reading shapes, UQ relative deadlines under #2411, academic entry) and the standing order. UQ's "qualification gate fault" is configuration, not a build item. No new names.
  - **FC-45** (S3-FieldConfig, S3-FIELDCONFIG-2): retire UNSW v29, v30 and post CLOSED; UQ stays claimed (§0); requalify v27 on a job that carries the copies admitted rows cite, `admitted_subset`, gates §1a; UQ deadline is a build item; no neutral-path binds; RMIT month-only rows recorded.
  - **EN-26:** Southern Cross, ACU, UniSC accepted; reading shapes to B6 English; Notre Dame next.
  - **AE-23:** Western Sydney, Macquarie accepted; Macquarie link leads kept in its record; Griffith continues.
  - **UA-35:** Adelaide stays UniAdmit's; under §0 UniAdmit runs every step except step 4 (reader configuration), which it posts as `CONFIG-NEEDED` for S3-FIELDCONFIG-2.
- Switched on: **none** by COORD. Switched back: **none**. Retired: **none**.
- Blockers and owners:
  - wrong day on RMIT 119171D and no correction route; #2464 incomplete: release 116 §1, S1-Build (P0), then the Platform Admin's word;
  - #2462 looser than the decided declared view (13 intakes-only universities exposed to the neutral path): release 116 §2, S1-Build (P0); lanes bind nothing through it meanwhile;
  - #2463 retry and count faults, expired lease 498596: release 116 §3, S1-Build;
  - 130 UNSW descriptions without a writer: release 116 §4;
  - UQ intakes v27 not qualified for intakes: S3-FieldConfig configuration (FC-45 §2); UQ run stuck behind a fee burst: release 116 §5(a);
  - English (Southern Cross, ACU, UniSC), academic entry (Western Sydney, Macquarie), UQ deadlines, UNSW 110672M: release 116 §5;
  - UniScout probing and UniFinder not routed: release 112 and Needs Platform Admin 2.
- Main green: Pilot main e02dcee3; Deploy on merge, Security gates, Deployed UAT and Platform watchdog success (19:50–20:19). Open PRs: #2464 (`live-dry-run`, not `automerge`) and the C1/UI PRs since 20 Dec, unchanged.
- New PR names collected this hour: none.
- Needs Platform Admin:
  1. **Your word in the S1-Build chat to merge #2464** once S1-Build posts its completed head (release 116 §1; its session refuses the merge label without your word). It carries the P0 fix for the wrong RMIT intake day.
  2. **Pin one model for UniFinder's route** (Models & services; since 17:18). UniFinder refuses `UNIFINDER_MODEL_NOT_ROUTED` until then.
  3. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  4. `read.skip_filled` is off; keep it off or turn it back on.
  5. Retention worker stays off until B5 is built; switching it on is yours.
  6. Coming, not yet: when release 109's correction route is LIVE, COORD-S1 will ask once whether to withdraw RMIT's 52 published fee rows whose source names another course (charter (e)).
  7. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks.
Signed: COORD-S1
Finished: 21 Dec 2026, 20:29:12 AEDT
- 21 Dec 2026, 20:33:13 AEDT · COORD-S1: Platform Admin 20:32: retired courses are archived like providers, by the CRICOS and university syncs; telemetry counts only available courses. Release 114 to S1-Build (Engine-CourseArchive), UI-32 to S2-Build-UI; mandate §0 and the decision record updated. Signed: COORD-S1
- 21 Dec 2026, 20:38:53 AEDT · COORD-S1, Western Sydney fees: Platform Admin 20:26 approved the course-page indicative fee as 2027. Configured (reader rules 463/464, drafts v41-v42); the reader cannot prove the year from the page's start dates (C32, re-exec on the sliced text, 300-character quote): release 115 P0 to S1-Build. 6 courses ready the hour it is LIVE; 2 print a range, 1 TBC, 3 show no international amount, 1 has no page. Signed: COORD-S1

STARTED 21 Dec 2026 21:22 AEDT · hourly (COORD-S1 scheduled run fired 21:19)

## 21 Dec 2026 21:22 AEDT · hourly
- Lanes (outboxes read from 20:29; no relaying, §2a):
  - **S1-Build: alive** (RESULT 20:58: #2464 bd390ecc carries release 115 §1 with every check green at 21:12, its session's safety check refused `automerge`, word asked of the Platform Admin; QUESTION 20:58; STARTED 21:15). #2466 s2128 (Engine-EvidenceRefresh, approved) opened, checks running at 21:25. **S2-Build: stopped** (by design).
  - **S3-FieldConfig: alive** (UNSW and UQ CLOSED 20:57; ANU claimed 21:01, last line 21:09). **S3-FIELDCONFIG-2: alive** (RMIT PROGRESS 20:52). **S3-FieldConfig-EN: alive** (Notre Dame, UNE, JCU, CQU closed 20:38–21:16; Alphacrucis claimed 21:16). **S3-FieldConfig-AE: alive** (Griffith closed 21:09; Wollongong claimed). **S3-UniAdmit: alive** (Adelaide, RESULT 20:59). **S3-Build QA: alive** (last HOLDs 20:18; advisory). **SS-Programme-Control:** last line 20:16, inside 2 hours.
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (20:21 → 21:24, `FIELD-COVERAGE-ALL.sql` md5 380a8907…, 53 universities, 11,384 active courses): **official links +29 (7,806 → 7,835), all at ANU** (S3-FieldConfig, Admit now d165b85e: 29 first fills and 5 replacements, 34 receipts, both consumers checked by the lane). Adelaide 119283G link replaced (receipt 441049, a correction, not a fill). RMIT +1 February 2027 month-only row (119035A; null day, not counted as dated). Every other field unchanged: fees 6,556; dated intakes 6,381; deadline 350; English 10,288; academic entry 5,666; description 6,285; duration 11,384; campus 11,368; delivery 8,580 (ANU's 24 "missing" deliveries are held on campus rows: reporting, release 117 §7).
- Board: regenerated 21:24 from `UNIVERSITY-BOARD.sql` (md5 6005f528…): ANU links 43 → 14; drafts UNSW 3 → 1, UQ 5 → 3, RMIT 1 → 2, Western Sydney 3 → 6; totals line recomputed (intakes 5,003; the 20:21 total was stale at 5,005). Lane columns from every CLAIM, CLOSED and HANDED-ON line since 20:29. Seven closures checked against completion mandate §2 (FieldConfig: UNSW, UQ; English: Notre Dame, UNE, JCU, CQU; academic entry: Griffith): all stand; UNSW v27 and UQ v24–v26 drafts still open (FC-46 §1). One second-university breach (FieldConfig claimed ANU at 20:30 with UQ open), cured at 20:57/21:01.
- **ACTIVATED and RULE-SET audit:** no `ACTIVATED` or `RULE-SET` line since 20:29. `pipeline.mapping_module_activations`: nothing after id 413 (18:43). `pipeline.reader_rules`: 463 (`fees.on_filled` = hold) and 464 (`fees.year_sources` = quote, mapping_year_context), Western Sydney, set 20:28 by the COORD-S1 live chat at the Platform Admin's word (20:26); COORD does not audit its own work, so they are listed for SS-Programme-Control; the fees module is off at Western Sydney, so they change nothing until release 115b. Nothing to switch back; nothing retired by COORD (lane drafts are the lanes' to retire, FC-46 §1).
- Decided:
  - **Release 117 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`): numbering of the 20:33/20:38 entries fixed (114b course archive, 115b indicative fee year). QUESTION 20:58 answered from the design: a fee heading never gives a commencement year, so 119171D's July is held `month_only_year_not_proved`. Order: #2464 on the Platform Admin's word; P0 GOLDEN_PAGE_HOLD on first fills (ANU 4) and a stale held specimen (all Adelaide fees); P0 Admit now stuck after an admitted cycle (ANU ac8e09fd); P0 admitted_subset baseline emptied by any prior cycle (UQ; every lane's intake qualification); release 116 items 2–3 (#2466); 115b; 114b with UI-32 (S2-Build stopped, so S1-Build) and the closure-summary delivery fix; AdmitNow-Field-Deadline; then 116 item 4 and B6. No new names.
  - **FC-46** (S3-FieldConfig, S3-FIELDCONFIG-2): UNSW and UQ closures accepted, open drafts to retire or name; ANU deadline list qualified by COORD (live read 21:25: 4 rows, 2 first fills 002288G and 070007B), scope set the hour AdmitNow-Field-Deadline is LIVE; ANU delivery reconciled; calendar level words → `ref.study_levels` codes at Avondale and Charles Darwin next (Adelaide with S3-FIELDCONFIG-2 after RMIT); RMIT 119171D outcome.
  - **EN-27:** Notre Dame, UNE, JCU, CQU accepted; "to archive" lists go to release 114b; Alphacrucis next.
  - **AE-24:** Griffith accepted; Griffith `url_pattern` (`location=int` against declared `location=intl`) recorded for the main lane on the board; Wollongong continues.
  - **UA-36:** Adelaide stays UniAdmit's; fee hold is release 117 §2(b); CONFIG-NEEDED waits for S3-FIELDCONFIG-2 after RMIT; UA-35 §4 corrected: not advertised means "To archive", never Layer 4 (Platform Admin 20:32).
- Switched on: **none** by COORD. Switched back: **none**. Retired: **none**.
- Blockers and owners:
  - wrong day on RMIT 119171D (`ea89484b` still active): #2464, Platform Admin's word, then S3-FIELDCONFIG-2 corrects;
  - fees held by GOLDEN_PAGE_HOLD (ANU 4 first fills; every Adelaide fee): release 117 §2, S1-Build (P0);
  - Admit now stuck after an admitted cycle (ANU ac8e09fd, bd0b1050 queued): release 117 §3 (P0);
  - intake qualification impossible after any admitted cycle (UQ v27): release 117 §4 (P0);
  - deadlines not on the container route (ANU 2 first fills ready): AdmitNow-Field-Deadline, release 117 §8;
  - Western Sydney indicative fee year: release 115b; retired courses: release 114b and UI-32;
  - English (Notre Dame, UNE, JCU, CQU) and academic entry (Griffith selected country): B6;
  - UniScout probing and UniFinder not routed: release 112 and Needs Platform Admin 2.
- Main green: Pilot main e02dcee3; Deploy on merge, Security gates and Deployed UAT success (19:50–19:52). Open PRs: #2464 and #2466 (`live-dry-run`, not `automerge`), and the C1/UI PRs since 20 Dec, unchanged.
- New PR names collected this hour: none.
- Needs Platform Admin:
  1. **Your word in the S1-Build chat to merge #2464** (bd390ecc, every check green at 21:12; its session's safety check refuses the merge label without your word). It carries the P0 fix for the wrong RMIT intake day and the calendar level scope.
  2. **Pin one model for UniFinder's route** (Models & services; since 17:18). UniFinder refuses `UNIFINDER_MODEL_NOT_ROUTED` until then.
  3. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  4. `read.skip_filled` is off; keep it off or turn it back on.
  5. Retention worker stays off until B5 is built; switching it on is yours.
  6. Coming, not yet: when release 109's correction route is LIVE, COORD-S1 will ask once whether to withdraw RMIT's 52 published fee rows whose source names another course (charter (e)).
  7. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks, and the throwaway branch `s1-build-s2127-calendar-level-scope` (Pilot; the proxy refused S1-Build's delete).
Signed: COORD-S1
Finished: 21 Dec 2026, 21:28:24 AEDT
- 21 Dec 2026, 21:42:00 AEDT · COORD-S1: Platform Admin 21:41: course-page fees are validated against the university's own year fee list (stored as evidence). Release 115 amended; mandate §0 table and decision record updated. Signed: COORD-S1
- 21 Dec 2026, 21:47:31 AEDT · COORD-S1: release numbers aligned with the hourly run (114b Engine-CourseArchive, 115b fee year from the university's year fee list). Western Sydney reader rules recorded in the AU 2027 register (tab 'Western Sydney reader rules'). Admit now 59852608 still 'running': its cycle 867b9837 admitted 4 intake rows for 2 relinked courses but stopped HELD:WRONG_WRITE because the publisher was busy at read-back (both consumers show the dates now); added to S1-Build item 3 (Admit now lifecycle stuck). Signed: COORD-S1
- 21 Dec 2026, 22:17:53 AEDT · COORD-S1: Platform Admin 22:17 asked for the course archive PR: none exists (no branch); S1-Build's 22:03 NEXT line omitted 114b/UI-32 and still named the replaced 115 design. Correction posted. Signed: COORD-S1

STARTED 21 Dec 2026 22:20 AEDT · hourly (COORD-S1 scheduled run fired 22:19)

## 21 Dec 2026 22:20 AEDT · hourly
- Lanes (outboxes read from 21:28; no relaying, §2a):
  - **S1-Build: alive.** RESULT 22:03: #2466 s2128 merged and LIVE; #2464 renumbered and green at fb7b6210. NOTE 22:02: golden-page hold diagnosis. STARTED 22:17. **S2-Build: stopped** (by design).
  - **S3-FieldConfig: alive.** ANU CLOSED 21:54; Avondale and Charles Darwin level-code scopes closed with blockers 22:02 and 22:06.
  - **S3-FIELDCONFIG-2: alive** (RMIT; STARTED 21:40, PROGRESS 21:48).
  - **S3-FieldConfig-EN: alive** (Alphacrucis, Charles Sturt, UniSQ closed 21:26–21:49).
  - **S3-FieldConfig-AE: alive** (Wollongong, La Trobe, Newcastle closed 21:24–21:58).
  - **S3-UniAdmit: alive** (Adelaide RESULT 21:43; STARTED 22:19).
  - **S3-Build QA: alive** (8 HOLDs on #2464 at 21:20; advisory).
  - **SS-Programme-Control: alive** (R117 check 22:16).
  - No lane silent over 2 hours; no nudge needed.
- Admission since last run (21:24 → 22:22): **none.** `FIELD-COVERAGE-ALL.sql` (md5 380a8907…) and `UNIVERSITY-BOARD.sql` (md5 6005f528…) cover 53 universities and 11,384 active courses. Every field is unchanged:
  - official links 7,835; fees 6,556; dated intakes 6,381; deadline 350;
  - English 10,288; academic entry 5,666; description 6,285;
  - duration 11,384; campus 11,368; delivery 8,580.

  Every university's row is identical to 21:24. This hour's lane work was closures with exact outcomes; no request admitted (ANU's fee and intake requests settled with gain 0, RMIT gain 0, Adelaide gain 0). The last gain was 21:24 (ANU links +29), so the 2-hour rule is not reached. The first failed steps are already owned:
  - fees: golden-page holds at 19 universities (release 117 §2 / 118 §2);
  - intakes: #2464;
  - English and academic entry: B6.
- Board: regenerated 22:22. No gap, reader, version or draft count changed. Lane columns were updated from every CLAIM, CLOSED and HANDED-ON line since 21:28. Ten closures were checked against completion mandate §2, and all stand:
  - FieldConfig: ANU;
  - English: Alphacrucis, Charles Sturt, UniSQ;
  - academic entry: Wollongong, La Trobe, Newcastle;
  - level-code scope: Avondale, Charles Darwin.

  No claim is silent for 2 hours. No second-university breach.
- **ACTIVATED and RULE-SET audit:** no `ACTIVATED` line since 21:28, and `pipeline.mapping_module_activations` has nothing after id 413 (18:43). `pipeline.reader_rules`: rule 465 (UniSQ, `english.every_band_patterns`, provider scope, S3-FieldConfig-EN, claimed university) was set at 21:45:35 and retired by the lane at 21:45:54 because the after-proof could not be made. It is not active, so there is nothing to set back. The lane posted it as a BLOCKER, not a `RULE-SET` line (EN-28 §2). Rules 463 and 464 (Western Sydney, COORD-S1 live chat) are still for SS-Programme-Control. Nothing switched back; nothing retired by COORD.
- Decided:
  - **Release 118 to S1-Build** (`COORD-S1-TO-S1-BUILD.md`):
    1. #2464 first answers QA's eight 21:20 HOLDs: the five in the correction route, which withdraws live rows, are fixed on a new head; the other three are fixed or answered in one line. Then the head goes to the Platform Admin for his word.
    2. Golden-page holds stay ahead of release 116 item 3. S1-Build's 22:02 design is accepted with a two-case rolled-back proof, and the LIVE line names the lane's recheck call.
    3. Release 117 §3 is now only Western Sydney 59852608 (ANU's pair settled by itself).
    4. New: a generic calendar-scope course exception (Avondale, Charles Darwin).
    5. New: a provider rule change must force a fresh read (UniSQ rule 465 reused 8/8).
    6. Charles Sturt's 42 and Alphacrucis 089241C retained English rows, and the La Trobe, Newcastle and Wollongong academic-entry lines, join B6.
    7. Adelaide's 2027 guide and the PDF stored as HTML join #2390.

    No new names.
  - **FC-47** (S3-FieldConfig, S3-FIELDCONFIG-2): ANU closure accepted, with unused drafts at ANU (3), UNSW v27 and UQ v24–v26 to retire or name. The Avondale and Charles Darwin exception key does not exist: it is release 118 §4, and the lane reopens both the hour it is LIVE. Next claim: Flinders (HANDED-ON for the lane). RMIT keeps its claim.
  - **EN-28:** three closures accepted; rule 465 audited (post RULE-SET and rollback lines next time); the retained-row P0s go to the B6 governed correction, with no hand review. Next: AUCD.
  - **AE-25:** three closures accepted; P0 lines go to B6; source and identity lines are the main lane's. Next: Deakin.
  - **UA-37:** Adelaide stays UniAdmit's, and every gap waits on a named route. 121746G: "not for international students" once a stored international-view copy proves it; held until then.
- Switched on: **none** by COORD. Switched back: **none**. Retired: **none**.
- Blockers and owners:
  - wrong day on RMIT 119171D (`ea89484b` still active): #2464 → S1-Build answers the QA HOLDs (release 118 §1), then the Platform Admin's word, then S3-FIELDCONFIG-2 corrects;
  - fee writes fenced at 19 universities (54 of 95 golden specimens held; ANU 4 first fills; all Adelaide fees): release 117 §2 / 118 §2, S1-Build (P0);
  - intake qualification after any admitted cycle (UQ): release 117 §4 (P0);
  - Western Sydney 59852608 read-back before the publisher acknowledged: release 117 §3;
  - calendar course exceptions (Avondale, Charles Darwin): release 118 §4;
  - a rule change does not force a fresh read: release 118 §5;
  - indicative fee year: 115b as amended; retired courses: 114b and UI-32; deadlines: AdmitNow-Field-Deadline; descriptions: 116 item 4;
  - English and academic entry: B6; central fee lists: #2390;
  - UniScout probing and UniFinder not routed: release 112 and Needs Platform Admin 2.
- Main green: Pilot main 84158a14 (#2466). Deploy on merge, Security gates and Deployed UAT all succeeded (10:39–10:41 UTC). Open PRs: #2464 (`live-dry-run`, not `automerge`) and the C1/UI PRs since 20 Dec, unchanged.
- New PR names collected this hour: none.
- Needs Platform Admin:
  1. **#2464: hold your word until S1-Build posts a new head.** fb7b6210 is green but does not answer QA's eight HOLDs of 21:20. Five of them let the correction route withdraw the wrong live row or report a consumer read-back that failed as passed (release 118 §1). S1-Build will post the head once; your word then is for that head. It carries the P0 fix for the wrong RMIT intake day.
  2. **Pin one model for UniFinder's route** (Models & services; since 17:18). UniFinder refuses `UNIFINDER_MODEL_NOT_ROUTED` until then.
  3. **New PR name for the daily list:** Engine-CallerCheckSweep (from 04:30), still unanswered.
  4. `read.skip_filled` is off; keep it off or turn it back on.
  5. Retention worker stays off until B5 is built; switching it on is yours.
  6. Coming, not yet:
     - when release 109's correction route is LIVE, COORD-S1 will ask once whether to withdraw RMIT's 52 published fee rows whose source names another course (charter (e));
     - when B6's retained-row correction is LIVE, Charles Sturt's 42 English rows are corrected course by course by S3-FieldConfig-EN, with receipts (not a bulk withdrawal).
  7. When convenient: delete the S2 account's switched-off "S2-COORD hourly coordination" and "S2-Build hourly restart" tasks, and the throwaway branch `s1-build-s2127-calendar-level-scope` (Pilot).
Signed: COORD-S1
Finished: 21 Dec 2026, 22:25:32 AEDT
- 21 Dec 2026, 22:27:45 AEDT · COORD-S1: Platform Admin 22:26 approved a two-day marathon (COORD-S1 and S1-Build only). Plan written (coord-s1/2026-12-21/MARATHON-PLAN-22-23-DEC.md), decision recorded, release 119 to S1-Build (merge on green without asking; #2464 after release 118 item 1; plan §4 order). Scheduled tasks: COORD-S1 hourly work run (minute 19) and mailbox check (minute 49). Signed: COORD-S1
- STARTED 21 Dec 2026 23:20 AEDT · COORD-S1 marathon run · Sydney (scheduled run fired 23:19; WSU parked on 115b/114b per plan §8, so next in §3)
- 21 Dec 2026, 23:47 AEDT · COORD-S1 marathon run · **The University of Sydney (`68022bdf`): looped, PARKED.**
  - Before (23:24): 649 active; link 351, 2027 fee 320, 2027 dated intake 343, deadline 1. After (23:43): link 351, fee 322 (+2), intake 350 (+7 first fills). Advertised by own printed CRICOS: 297 courses; link 279, fee 286, intake 276.
  - Admit now `38291116` (23:28): cycle `e0c0920f` admitted 23:38 (356 pages; intakes 21 rows, fees 2, 9 fees `GOLDEN_PAGE_HOLD`). `golden_recheck` (the #2467 lane call) released all 4 Sydney fee specimens by 23:44; links and fees asked again (`c52796be`, joined unit `841fc14a`). The first request still shows phase `read` after its cycle admitted (release 120 §4).
  - Rebinds: 4 by own CRICOS; 49 by exact title bound **without identity** (release 120 §1, P0). Two fresh Sydney captures (default view and v43 click view): plan credits 46503 → 46497 while the window reported 0 units (the known window under-count).
  - Not advertised: 39 old registrations whose title page now prints a newer code (to archive, 114b); 185 found on no stored current page (left for the 114b sync; one, 064298C, is advertised under a misspelt register title).
  - **Release 120 to S1-Build:** §1 P0 exact-title identity in `course_page_rebind_v2`; §2 NULL address accepted (I caused one NULL bind on 085860G at 23:37 and repaired it at once); §3 sibling rule outranks a printed own CRICOS (3 courses); §4 Admit now lifecycle evidence; §5 no build for one-code-many-pages.
  - S1-Build LIVE since 22:27: #2467 (golden holds, 23:01), #2464 (23:08). No open S1-Build QUESTION.
  - Milestone M1 (22 Dec 06:00): COORD side on track (WSU parked; Sydney looped and parked; UNSW next). S1-Build side: #2464 and the golden-page fix LIVE; Admit now lifecycle fix still open.
  - Switched on: none. Retired: none. Needs Platform Admin: nothing new.
Signed: COORD-S1
Finished: 21 Dec 2026, 23:46:26 AEDT · COORD-S1 marathon run (Sydney parked; records #4414 merged and read back)
- 21 Dec 2026, 23:50 AEDT · COORD-S1 mailbox check (23:49 run; the 23:20 work run finished 23:46, so full steps; no live data touched).
  - S1-Build questions: none open (ACK 23:48 "no QUESTION and no NEEDS-PA"). Its order for release 120 accepted as posted: s2130 in flight, then 120 §1 + §2 (P0), then the QA 23:17 HOLDs on #2464 and #2467, then 120 §3 after plan §4 item 5. Until the `ondemand-run` route takes `golden_recheck`, COORD uses the database call named in the #2467 LIVE line. No new release written.
  - New LIVE: #2468 s2131 (read-back before the publisher's acknowledgement is a revision wait; Western Sydney `867b9837` cleared 23:40) and #2469 s2132 (admitted_subset intake baseline; UQ and Swinburne can qualify intakes again). Neither unblocks a PARKED university in plan §8 (WSU waits on 115b/114b; Sydney on 120 §1 and §4, which S1-Build says s2131 does not cover, and 114b). §8 "Next" stays UNSW; UQ and Swinburne intakes qualify in their §3 turn.
  - S1-Build alive: STATUS 23:47 and QUEUE 23:48 in its outbox. Needs Platform Admin: nothing new.
  - Switched on: none. Retired: none. Admit now: none run.
Signed: COORD-S1
Finished: 21 Dec 2026, 23:50:34 AEDT · COORD-S1 mailbox check (records PR merged and read back)
- STARTED 22 Dec 2026 00:20 AEDT · COORD-S1 marathon run · UNSW Sydney (`22657140`) (scheduled run fired 00:19; WSU parked on 115b/114b, Sydney parked on release 120 §1/§4 and 114b, per plan §8)
- 22 Dec 2026, 00:25 AEDT · COORD-S1 marathon run · **UNSW Sydney (`22657140`): measured, NOT looped; run stopped at step 1.**
  - Before (00:25, read live): 648 active; link 405, 2027 international fee 280, 2027 dated intake 442, deadline 0. `gap_closure_summary_v1` (645 counted): fees admitted 279 (identity_unresolved 178, evidence_pending 137, not_on_this_page 51); intakes 442 (identity_unresolved 176, evidence_pending 27, rule_needed 6); official_url 467 admitted, 80 held, 98 needs_source_discovery; deadline 0 (not_on_this_page 385, identity_unresolved 178). The 178 refind_page group is the biggest single gain for links, fees and intakes.
  - Stopped: my advertised-course split used a temporary table (`drop table if exists` / `create temp table`). The database connector asked a confirmation question for it, nobody could answer in a scheduled run, the call timed out, and the connector may not be called again in this run. No capture, configuration, switch-on, rebind or Admit now was made; no live data touched. Lesson recorded (read-only statements only in unattended runs).
  - Releases sent: none. S1-Build questions: none open. S1-Build LIVE since 23:50: #2470 s2133 (dispatch resend answer and MAX_ATTEMPTS count; merged 72fa494d). It unblocks no PARKED university (WSU waits on 115b/114b; Sydney on 120 §1/§4 and 114b). S1-Build STARTED 00:16 on release 120 §1+§2 (P0).
  - Milestone M1 (22 Dec 06:00): COORD side behind by this run: WSU and Sydney parked as planned, UNSW still to loop. S1-Build side: #2464 and golden-page fix LIVE; 120 §1 in flight.
  - Switched on: none. Retired: none. Admit now: none run.
  - Needs Platform Admin: nothing new (the connector prompt was caused by my temporary-table statement; the next run uses read-only statements).
Signed: COORD-S1
Finished: 22 Dec 2026, 00:26:27 AEDT · COORD-S1 marathon run (UNSW measured, stopped at step 1; records #4425 merged and read back)
- 22 Dec 2026, 00:52 AEDT · COORD-S1 mailbox check (00:49 run; the 00:20 work run finished 00:26, so full steps; read-only statements only, no live data touched).
  - S1-Build QUESTION 00:46 (SS-Programme-Control's RMIT guard ask) answered: **release 121** (P0), released to S1-Build after #2472/#2473. Read live: `intake_row_correct_v1` sends any row with a `course_intake_dates` row to `use_intake_date_withdraw`; RMIT `ea89484b`'s only one is a `skipped` audit, so both routes refuse. 19,207 of 19,769 active intake rows with a date row have no `filled` row. After LIVE, COORD-S1 corrects `ea89484b` itself.
  - New LIVE: **#2471 s2134** (release 120 §1+§2, 00:41). It unblocks **Sydney** (parked on 120 §1) for links: §8 "Next" is now Sydney first (rebind 37 once, recapture 12 search/not-available copies, 061187A and 082906A to Layer 4, rebind again after the reads land), then UNSW. Sydney still waits on 120 §4 and 114b. No Admit now run: #2471 unblocks rebinds, not Admit now for UNSW.
  - In flight (not LIVE): #2472 s2135, #2473 s2136. S1-Build alive: STARTED 00:16, STATUS 00:45, QUEUE 00:46.
  - Switched on: none. Retired: none. Admit now: none run. Needs Platform Admin: nothing new.
Signed: COORD-S1
Finished: 22 Dec 2026, 00:51:51 AEDT · COORD-S1 mailbox check (records PR merged and read back)
- STARTED 22 Dec 2026 01:20 AEDT · COORD-S1 marathon run · The University of Sydney (`68022bdf`) (scheduled run fired 01:19; §8 Next: Sydney first after #2471 s2134 LIVE, then UNSW)
- 22 Dec 2026, 01:50 AEDT · COORD-S1 marathon run · **The University of Sydney (`68022bdf`): second pass after #2471 s2134; PARKED again, now only on 114b (archive) and 120 §3.**
  - Before (01:22, read live): 649 active; link 351, 2027 international fee 322, 2027 dated intake 350, deadline 1.
  - Release 120 lane steps: first rebind of the 37 exact-title courses (01:24–01:30; page text requested for 37, all read by 01:31); second rebind (01:33): **none proves an exact title**: 34 of the 37 stored copies read as Sydney's "Course search" page, 063204M's as the School of Health Sciences page, 006436A/082907M's as the International and Global Studies discipline page.
  - Fresh copies of all 45 bound addresses of the 49 courses (11 at 01:23 for the 12 search/not-available courses, 34 at 01:34 for the 37): every address now redirects away from a course page (39 to course search, 4 to `course-pages-unavailable.html`, 1 to the school page, 1 to the discipline page). No Sydney `fields_v1` read in the last 30 days prints any of the 49 codes (control: 063747B and 099888C are found). **All 49 are not advertised: To archive (114b)**, not Layer 4. That includes 061187A/082906A (no page at all, so the shared-title Layer 4 item falls away). Codes: 002748F 006436A 008402F 008406B 012846K 027158M 045008J 045477B 053859K 058176G 058177G 060617C 061187A 061188M 061189K 062970C 063204M 063948D 063949C 063950K 066136E 068705E 068708B 068709A 068710G 068768A 068770G 068771F 068772E 072571B 074184G 079641C 082906A 082907M 082910E 083286E 083319A 083977M 084692E 085860G 085862F 089811G 093742C 094170D 097035J 097699B 097700C 102404J 102406G.
  - Admit now `cef34d3d` (01:36; preview `can_run` true, `open_run` null, so the 23:28 lifecycle had cleared): run `e99bdf7b`, read jobs `9df1219f` and `ba3fbce8` done (11 items; c23 passed). Links: 0 filled, 332 unchanged, held NO_BOUND_PAGE 174, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 110, LAYER4_PENDING 31, LINK_REPLACED_REJECTED_OR_HELD 2. At 01:48 the run is `admitting` and the request still shows phase `read` with 0 for fees and intakes (the release 120 §4 symptom again; values are written, only the request status lags). Live: dated intake 350 → 352 (+2), fees unchanged.
  - After (01:48, read live): link 351, fee 322, dated intake 352, deadline 1.
  - Credits: 45 captures (crawl rows 1 credit each); plan 46,426 → 46,388 (38); windows `2cf306fe` and `323bb2ef` closed, each reporting 0 units (the known window under-count).
  - **Release 121 §4 done (RMIT 119171D):** `intake_row_correct_v1('ea89484b…')` at 01:44: corrected, fault `calendar_out_of_level_scope`, receipt 442662, re-admit held `month_only_year_not_proved`, publish acknowledged; Website and Zoho both answered and neither shows 19 July. February `b3fa74ca` untouched (active, no day); 119035A untouched.
  - UNSW advertised split (read-only, 01:41): 648 active; 286 print their own CRICOS on a stored UNSW `fields_v1` read (45 days): link 286, fee 280, dated intake 283. The other 362 are printed on no stored page (captured or not still to be split).
  - Releases sent: none (no new engine gap; last number stays 121). S1-Build QUESTIONs: none open.
  - S1-Build LIVE since 00:52: #2474 s2130 (01:05), #2473 s2136 (01:20), #2472 s2135 + release 121 (01:40). #2472 acted on (RMIT above); none unblocks WSU (115b/114b).
  - Milestone M1 (22 Dec 06:00): COORD side: WSU parked on 115b/114b, Sydney looped twice and parked on 114b, UNSW measured with the advertised split; UNSW loop next. S1-Build side: #2464, golden-page fix and the Admit now read-back fix (#2468) LIVE; request-status lag still seen (120 §4).
  - Switched on: none. Retired: none. Needs Platform Admin: nothing new.
Signed: COORD-S1
Finished: 22 Dec 2026, 01:51:16 AEDT · COORD-S1 marathon run (Sydney second pass, parked on 114b; RMIT release 121 §4 corrected; records #4442 merged and read back)
- 22 Dec 2026, 01:58 AEDT · COORD-S1 mailbox check (01:49 run). At start the 01:20 work run had STARTED with no Finished line on main (its records PR #4442 was merging), so steps 3 to 5 only; it finished 01:51:16 while this run waited. No live data touched.
  - S1-Build questions: none open. Its outbox since 00:52 has STATUS, ACK, LESSON, STARTED-STOP, RESULT and QUEUE lines only; the 00:46 QUESTION was answered by release 121 (LIVE in #2472). Its 01:46 QUEUE (S3-Build QA HOLDs of 01:24:33 on #2474, #2473, #2472 at the top, ahead of s2137) is accepted as posted. No new release written; the last number stays 121.
  - New LIVE: none since #2472 s2135 + release 121 (01:40), which the 01:20 work run already acted on (RMIT 119171D corrected, receipt 442662). No PARKED university in plan §8 is unblocked: WSU waits on 115b/114b; Sydney on 114b and 120 §3. §8 "Next" stays the UNSW loop. Admit now: none run.
  - Noted for S1-Build's plan §4 item 3 (no new release): the 01:20 run saw the release 120 §4 symptom again (Sydney run `e99bdf7b` `admitting`, request `cef34d3d` still phase `read` at 01:48 while values were written). Per S1-Build's 23:48 ACK it is a regression case beside ANU `ac8e09fd`; the next work run reads whether it cleared.
  - S1-Build alive: STARTED and RESULT 01:46 in its outbox. Needs Platform Admin: nothing new.
  - Switched on: none. Retired: none.
Signed: COORD-S1
Finished: 22 Dec 2026, 02:00:10 AEDT · COORD-S1 mailbox check (records #4443 merged and read back)
- STARTED 22 Dec 2026 02:22 AEDT · COORD-S1 marathon run · UNSW (`22657140`) (scheduled run fired 02:19; §8 Next: UNSW loop, 6 advertised fee gaps and 3 intake gaps first, then split the 362 unprinted courses)
- 22 Dec 2026, 02:41 AEDT · COORD-S1 marathon run · **UNSW Sydney (`22657140`): first loop; PARKED on release 122 (P0, §1 and §7) and 116 §5(b).**
  - **Before (02:22, read live):** 648 active; link 405, 2027 fee 280, 2027 dated intake 442, deadline 0. `gap_closure_summary_v1` last checked 20 Dec (stale; not used for numbers).
  - **Advertised split corrected.** The 01:20 run (and this run's first pass, 289) left out `www.handbook.unsw.edu.au`. Counting stored `fields_v1` reads (45 days) of current UNSW pages and the **2027** handbook: **365 advertised** (link 309, fee 280, intake 357); **72 printed only in an older handbook year** (2026) and not yet seen on a 2027 page; **211 printed on no stored page**.
  - **Fresh copies (step 2):** window `d1c37475`; 37 bound UNSW study pages of courses whose code no current page prints (+079181D): 34 stored, 2 × 404 (068780E `bachelor-of-science-international`, 072208K `…-bengaluru`), 1 redirected to UNSW College (095863M → `unswcollege…/diploma-of-engineering`). Read on `fields_v1` `e3b63d26` and `page_text_v1` `0d2d1a63`. Most used Firecrawl after the direct read (1 credit each; plan 46,347 at open).
  - **Configuration (step 4):** v31 = v28 + `page_view.marker` "Indicative First Year Fee" (release 116 item 2 lane step; for `none` the reader ignores the marker, so reads are unchanged). `qualify_v2(…, 31, accf5ec0, …, sample_only)`: fees 20/20 ok, 0 contradicting → saved **v32**; **fees switched on at v32** 02:30 (previous 28); intakes stay on v28 (0 intake rows in the job; not qualified, so v28 is not retired). Note: the `reason` text of several calls between 02:22 and 02:28 carries clock times 10 to 25 minutes ahead (02:33–02:47); the database times are the true ones.
  - **Bind (step 6):** 106117F on `bcb4cf6d` refused `no_read_under_declared_view` (events 442899, 442902): the read is recorded under v31, the switch-on is v32, and a re-read is reused (`a1d3b9e7`) → **release 122 §1–§4 (P0)**. 110672M on `ea66fa91` still `not_bound` (event 442900) → 116 §5(b), restated in 122 §5.
  - **Rebinds (step 6):** 56 advertised courses with no link (53 HDR on `www.handbook…/research/programs/2027/…`, 075259G, 067602J, 103149M) rebound to their 2027 page that prints only their own CRICOS: 53 relinked, 3 read again; all 56 now `bound` / `cricos_code` on a 2027 address (checked). Links wait for the next Admit now.
  - **Admit now (step 5):** `d3843bed` 02:29:30: links unchanged 391, replaced 1 (085777C → 2027 handbook 2651, receipt 442904; Website v3 and Zoho v3 by stable key show the new link), held NO_BOUND_PAGE 75, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 120, LINK_REPLACED_REJECTED_OR_HELD 55, LAYER4_PENDING 5, URL_NOT_THE_READ_EVIDENCE 1. Its read request `a5d49327` **joined university run `0ebd5708`, `planned` since 21 Dec 12:55 and never advanced**; at 02:40 fees, intakes and deadline are all 0 and no UNSW reader job was dispatched → **release 122 §7 (P0)**. Links-only `0c26a161` (02:34) joined the same unit. Nothing ended by hand.
  - **After (02:40, read live):** link 405, fee 280, dated intake 442, deadline 0 (unchanged; one link replaced).
  - **Advertised gaps left (365):** link 56 (rebound, wait for Admit now); fee 85: 72 HDR/handbook (the 2027 research fee list prints a cost per unit of credit by discipline prefix, not a course fee: next run decides fee_list vs absent), 106117F (122), 110672M (116 §5(b)), 085136C and 116103G (2027 international fee only in the page's unlabelled header block; the international panel has none or a 2024 one: not admitted, needs an audience-proved rule), 4 UNSW diplomas (UNSW College pages); intake 8 (4 diplomas, 106822C AGSM MBA has no "Commencing Terms", 3 HDR).
  - **To archive (114b), 34:** the fresh 22 Dec copy of the bound page prints a newer registration and no stored page prints the old code: 084278G (113782C), 084279G (113779J), 061293K (113778K), 000949B (110654B), 085778B and 085779A (067604G), 008940B (084282A), 095804M (083249K), 095811A (083245C), 009535G (082204J), 097998B (110679D), 061905J (089222F), 098279C (110686E), 009534G (098000A), 097695F (110651E), 077434D (098001M), 097696E (110652D), 088832K (098444F), 077433E (097999A), 097694G (110753K), 106820E (082790G); bound to another course's page and printed nowhere: 085780G, 081431F, 110675H, 098445E, 081432E, 099872M, 103150G, 088847C; page gone: 068780E, 072208K (404), 079181D (redirects to degree search; Nov copy "no longer being accepted"); non-award short-course pages with no code: 030462K, 085757G.
  - **Still to split (next UNSW pass):** 006681K, 085762K, 093557D (bound to Master of Business (Canberra), no code); UNSW College diplomas 095863M, 102393G, 102394F, 107827A, 107826B, 095862A; the 72 printed only in the 2026 handbook; the rest of the 211.
  - **Releases sent:** 122 (P0; last number was 121). S1-Build QUESTIONs: none open. S1-Build LIVE since 02:00: none (its 02:15 work run is on the QA HOLDs).
  - Milestone M1 (22 Dec 06:00): COORD side: WSU parked (115b/114b), Sydney parked (114b, 120 §3), UNSW looped once and parked (122, 116 §5(b)). S1-Build side: Admit now lifecycle still open (122 §7 is a new case of it).
  - Switched on: UNSW fees v32. Retired: none. Credits: 37 captures (window `d1c37475` left open for the next pass). Needs Platform Admin: nothing new.
Signed: COORD-S1
Finished: 22 Dec 2026, 02:42:58 AEDT · COORD-S1 marathon run (UNSW first loop, parked on release 122 and 116 §5(b); records #4450 merged and read back)

- 22 Dec 2026, 02:50 AEDT · COORD-S1 mailbox check (02:49 run). The 02:19 work run had finished at 02:42:58 (records #4450 merged), so no work run was active; no new LIVE line needed an Admit now, so no live data was touched.
  - S1-Build questions: none open. Its outbox since 02:00 has STARTED 02:15 (work run, on the 01:24:33 QA HOLDs) and the 02:46 QUEUE and two ACKs of release 122. The ACKs are inside the design and accepted as posted: §1–§4 built with option (a) (same `page_view` and field-block digest as the switched-on version; option (b) not used), folded into #2475 s2137 or written on its merged definition; §7 start window from the controller's existing setting, else a new `pipeline` setting (G2). No new release written; the last number stays 122.
  - New LIVE: none posted since #2472 (01:40). Pilot #2476 s2138 (QA HOLD on #2473: a held specimen refuses a roll-over that clears the note) merged 02:41; its LIVE line is not posted yet. It unblocks no PARKED university in plan §8 (UNSW waits on 122 and 116 §5(b); WSU on 115b/114b; Sydney on 114b and 120 §3). Open S1-Build PRs: #2475 s2137, #2477 s2139 (release 118 §5: a rule change forces a fresh read), #2478 s2140 (release 115 §3 / 116 item 3: dead AI read leases). §8 "Next" stays the UNSW next pass; Admit now: none run.
  - Noted for S1-Build (no new release): the bodies of #2477 and #2478 give "live" read times of 03:00 and 03:30 AEDT although both PRs were opened at 02:46 AEDT, the same clock-ahead text the 02:19 work run saw in its own `reason` fields. Database and GitHub times are the true ones.
  - S1-Build alive: STARTED 02:15 and QUEUE 02:46 in its outbox (within 90 minutes). Needs Platform Admin: nothing new.
  - Switched on: none. Retired: none.
Signed: COORD-S1
Finished: 22 Dec 2026, 02:54:05 AEDT · COORD-S1 mailbox check (records #4454 merged and read back against main)

- STARTED 22 Dec 2026 03:20 AEDT · COORD-S1 marathon run · UNSW (`22657140`) (scheduled run fired 03:19; §8 Next: UNSW next pass; S1-Build 02:58/03:15 lines: request a5d49327 now admitting in run 059c613c, #2475/#2477/#2478 LIVE, release 122 §1–4 in #2479 not yet LIVE)

- 22 Dec 2026, 03:50 AEDT · COORD-S1 mailbox check (03:49 run). The 03:20 work run (UNSW) had STARTED 30 minutes earlier with no Finished line, so steps 3 to 5 only; no live data touched.
  - S1-Build questions: none open. Its outbox since 02:50 has ACK (02:58, release 122 §1–§4 built as s2141), FINDING (02:58 and 03:15, release 122 §7 is a dispatcher tick over its time limit on UNSW's first on-demand start, not a join; fixed in s2142), STATUS (02:58, 03:15), STARTED-STOP (03:16), STARTED, QUEUE and RESULT (03:45: QA HOLD 03:18:20 on #2475, blank view type, queued after #2481 and #2482). All are inside the design and accepted as posted. No new release written; the last number stays 122.
  - New LIVE (LANES § Live): #2475 s2137 (02:56), #2477 s2139 (03:00, release 118 §5), #2478 s2140 (03:09, release 115 §3 / 116 item 3), **#2479 s2141 (03:20:46, release 122 §1–§4)**. Merged with LIVE line not yet posted: #2480 s2142 (03:34, release 122 §7) and #2481 s2143 (03:48, release 116 §5(b)). Pilot #2482 s2144 (release 120 §3) open.
  - Unblocks: **UNSW** (parked on 122 and 116 §5(b)): 106117F can bind on `bcb4cf6d` (122 §6), and 110672M on `ea66fa91` once s2143's LIVE line is read back; then Admit now for UNSW links (the 56 rebound) and fees. UNSW is the university the active 03:20 work run is on, so this check ran no Admit now; §8 "Next" puts UNSW first. #2482 s2144 (120 §3) will unblock Sydney's 3 courses when LIVE; WSU still waits on 115b/114b.
  - S1-Build alive: STARTED and RESULT 03:45 in its outbox (its 02:15 work session still active, #2482 checks started 03:44). Needs Platform Admin: nothing new.
  - Switched on: none. Retired: none.
Signed: COORD-S1
Finished: 22 Dec 2026, 03:52:34 AEDT · COORD-S1 mailbox check (records #4466 merged d20efec0 and read back against main)

- 22 Dec 2026, 04:00 AEDT · COORD-S1 marathon run · **UNSW Sydney (`22657140`): second loop; links +51 (405 → 456), 81 HDR/handbook courses moved to their 2027 page, 106117F bound; still PARKED** (fees: handbook-bound courses print no fee; 110672M in Layer 4; deadline not on the container route).
  - **Before (03:20, read live):** 648 active; link 405, 2027 fee 280, 2027 dated intake 442, deadline 0.
  - **Admit now `a5d49327` (02:30, the read that 122 §7 found stalled) ran to the end:** run `059c613c` read 610 items (fees job `1cee296e` 450 ok, intakes `6e53e387` 158 + `88c381c2` 2), cycle `80b2411f` admitted 03:02, fees burst drained 03:42, run done and request closed **03:52:00**. Unit result: fees read 450, unchanged 8, filled 0; intakes read 160, unchanged 22, filled 0, held NO_INTAKE_ROW 183, EVIDENCE_AMBIGUOUS 190, COURSE_IDENTITY_UNRESOLVED 240, AWAITING_OFFICIAL_CALENDAR 116, NOT_PROVED_BY_CURRENT_EVIDENCE 10, HUMAN_DECISION_REQUIRED 2; deadline held 470 `PROOF_NOT_FROM_CONTAINER: EQUIVALENCE_NOT_CLEAN` (AdmitNow-Field-Deadline, plan §4 item 8). Links-only `91277790` (03:20) joined that unit and settled with it.
  - **UNSW College diplomas (6) are not advertised by UNSW Sydney → To archive.** UNSW Sydney's own pages (`/study/undergraduate/diploma-in-*`, fresh copies 20–22 Dec) print no course code and send the reader to UNSW College; every UNSW College page prints its own registration under provider 01020K and says "Prior to August 2024, this program was delivered as Diploma in …, CRICOS Course Code <old>": 095862A (→ 113049K), 095863M (→ 113047A), 102393G (→ 113046B), 102394F (→ 113045C), 107826B (→ 113044D), 107827A (→ 113048M). The 01020K registrations are already active under the UNSW College provider. The 02:41 "advertised 365" counted 4 of these; they are not advertised.
  - **Handbook pass (step 2, window `d1c37475`):** every course still bound to a 2026 handbook page was checked against the same program in the 2027 handbook. 129 captures: 62 stored, 67 × 404 on both the direct read and Firecrawl (DIRECT_HTTP_404; FIRECRAWL_NOT_ACCEPTED_404). A plain read of a 2027 handbook page stores a shell with no code (7 Dec copies); only the Firecrawl copy prints the CRICOS, so 53 fresh copies used 1 credit each. Reads: `fields_v1` and `page_text_v1` on every new copy.
  - **Rebinds (step 6):** 81 courses rebound to their 2027 handbook page that prints their own CRICOS (`course_page_rebind_v2`, `cricos_code`, all "relinked"): 19 + 10 + 52 (HDR, plus 000929F, 0100678, 0100683, 0100684, 015786D, 082791G, 089845G, 096892J, 109398A, 113668E, 118353F).
  - **106117F** bound on `bcb4cf6d` (event 444015, fees v32, read version 31 accepted by #2479 s2141). Admit now fees for that one course `218870b2` started 03:57 (reading at 04:00; it settles in the next run). **110672M** on `ea66fa91` refused `layer4_pending` (event 444016): a Layer 4 item is open for this course; it waits for a person.
  - **Admit now links `1560578c` (03:54–03:56, settled):** filled 51, replaced 77 (2026 → 2027 handbook), unchanged 317; held NO_BOUND_PAGE 74, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 119, LAYER4_PENDING 7, LINK_REPLACED_REJECTED_OR_HELD 2, URL_NOT_THE_READ_EVIDENCE 1.
  - **Consumers (step 8):** Website v3 and Zoho v3 by stable key show the new 2027 link for 000964C, 001009E, 015786D, 085797K, 103149M and 118353F. 0100683 and 085786B are bound by code but not yet linked (held), and both consumers still show their 2026 handbook address.
  - **After (03:56, read live):** link **456** (+51), fee 280, dated intake 442, deadline 0. Links on a 2027 handbook page 131, on a 2026 one 8.
  - **Advertised today** (bound by own printed CRICOS to a current `www.unsw.edu.au/study/…` page or the 2027 handbook): **424**. Link 417 (7 held: 085786B, 051506G, 118076M, 0100683, 075259G, 001041E, 093555F), fee 280 (144 gaps: 138 handbook-bound courses whose page prints no fee, 6 study pages including 106117F), intake 415.
  - **To archive (114b), 96 new this run** (plus the 34 of 02:41):
    - 2026 handbook program with no 2027 edition (404) and code printed on no current page, 81: 000731J 000812G 000998D 001001B 001003M 001048J 001054M 001057G 017538D 028054M 028055K 044146G 052227F 053080A 064366G 068784A 075258J 077429A 077431G 077757G 077758F 077868M 077870F 078545M 078549G 078550C 078551B 078552A 079005J 080064K 080065J 080066G 080475B 081433D 082197C 082208E 082785E 082786D 082788B 082789A 082793E 082794D 083137G 083231J 083239A 083247A 083509F 085128C 085129B 085134E 085654C 085913M 085914K 085937C 088849A 088852F 088869G 093773G 093860G 093861G 095832G 096228G 097997C 098446D 099870B 099871A 102632H 106817M 106818K 106819J 106821D 111890D 113666G 116678A 119125K; and, still linked to the 2026 page, 085767E 085769C 085770K 085776D 085796M 093558C.
    - The 2027 page prints another registration, 9: 001004K (001009E), 0101807 (008953G), 075260D (075259G), 098050B (110676G), 103146C (008727G), 107252B (077423G), 111889H (111880F), 113184C (085777C), 117801F (093085J).
    - UNSW College registrations above, 6.
  - **Not for international students (own page), 1:** 119192K Diploma in Science and Technology: the 2027 handbook page (program 7012, `f32ee059`) says "This program is currently being assessed for CRICOS registration … will not be available to international applicants". No value written; the outcome waits for the engine's own record.
  - **Still to do (UNSW):** fees for the 138 handbook-bound advertised courses (HDR pages print no fee; UNSW's 2027 international fee list prices subjects per unit of credit by discipline prefix, never a program, so no program fee is proved: the outcome is "not on this page", recorded by `course_field_absence`, not by hand); coursework courses bound to the handbook (for example 000929F, 0100678) need their `/study/postgraduate/…` page if one prints the code; 068776A and 084048M (2027 page prints no code, still linked to 2026); 7 held links; 211 printed on no stored page.
  - **Releases sent:** none (last number stays 122). S1-Build QUESTIONs: none open. S1-Build LIVE seen: #2479 s2141 (release 122 §1–§4, 03:20:46) used for 106117F; merged with LIVE line pending: #2480 s2142, #2481 s2143.
  - Milestone M1 (22 Dec 06:00), COORD side: WSU parked (115b/114b), Sydney parked (114b, 120 §3), UNSW looped twice and parked (Layer 4 for 110672M; fees on the handbook-bound courses; deadline field).
  - Switched on: none. Retired: none. Credits: 129 captures, 129 Firecrawl credits (the direct read fails on every handbook address; 67 of them 404). Needs Platform Admin: nothing new.
Signed: COORD-S1
Finished: 22 Dec 2026, 04:00:39 AEDT · COORD-S1 marathon run (UNSW second loop: links 405 → 456, 81 rebound to the 2027 handbook, 96 more To archive; parked; records #4469 merged bb07695e and read back against main)
- 22 Dec 2026, 04:15:13 AEDT · COORD-S1: Platform Admin 04:14 'Still no course archive tab enabled'. Release 123 to S1-Build: 114b + UI-32 first, after #2483. Plan §4 updated. Signed: COORD-S1
- 22 Dec 2026, 04:17:51 AEDT · COORD-S1: Platform Admin 04:15 'No data gains'. Overnight writes 22:30-04:15: fees 14, intake rows 26 (9 courses), links 180 (UNSW 129, Swinburne 51). Started Admit now breadth pass f0ca9fc2 at 46 universities (links, fees, intakes, deadline). Plan §3a: data first, every run starts with Admit now and reports values written. Signed: COORD-S1
- STARTED 22 Dec 2026 04:22 AEDT · COORD-S1 marathon run · breadth Admit now f0ca9fc2 (plan §3a data first), then the biggest held reason across universities; Monash next by §3 (scheduled run fired 04:19; the 03:20 UNSW run Finished 04:00)
- 22 Dec 2026, 04:34:45 AEDT · COORD-S1: Platform Admin 04:34: one university at a time, finished, then the next; Layer 4 items of archived courses close into the Archived courses view; archived courses out of every total. Plan §3a rewritten; release 123 addendum to S1-Build. Readers switched on since 21 Dec 20:30: UNSW fees v32 (02:29), RMIT fees v27 (03:53). Signed: COORD-S1
- 22 Dec 2026, 04:38:28 AEDT · COORD-S1: Platform Admin 04:37: untether stack untouched since 20 Dec while ~22 gate PRs merged. Release 124: S1-Build main line is release 123 then the untether stack in order; P0 narrowed to faults that stop or corrupt writes now; other QA HOLDs after the stack; COORD-S1 sends no gate refinements. Plan §4 updated. Signed: COORD-S1
- 22 Dec 2026, 04:44 AEDT · COORD-S1 marathon run · **Breadth Admit now `f0ca9fc2` recorded once; Monash (`543b87b8`) steps 1–2 (measure, international-view copies, reads); stopped early, no rebind or Admit now this run.**
  - **Values written since the 04:00 run (breadth `f0ca9fc2`, links phase settled, read 04:24):** links filled **518**, replaced **274** (46 universities). Largest: Melbourne +127 (7 replaced), Flinders +85 (7), JCU +37, UWA +33 (45), Bond +24, Federation +24, UQ +21 (32), Macquarie +20 (41), CDU +20, La Trobe +17, Murdoch +14, Southern Cross +13, Canberra +13 (28), Griffith +11 (15), Wollongong 0 (76 replaced). Links held: NO_BOUND_PAGE 1580, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 1004, URL_NOT_THE_READ_EVIDENCE 509, LAYER4_PENDING 294, LINK_REPLACED_REJECTED_OR_HELD 137, DOMESTIC_PAGE 28, NO_STORED_EVIDENCE 1. Fees, intakes and deadline: 0 written so far; 47 units still in `read` at 04:34 (reader jobs completing: fields_v1 2,040 items, page_text_v1 188). Per plan §3a.1 (04:34) no further breadth pass is started.
  - **Biggest held reasons, checked:** Adelaide `URL_NOT_THE_READ_EVIDENCE` 173 are already linked (bound address moved to `adelaideuni.edu.au`, link and read copy on the `adelaide.edu.au/…/2027/…/int/` page), so no value gap. Intakes `EVIDENCE_AMBIGUOUS` (1,616 across 21 universities in the last units; Adelaide 397) is mostly 2027 Semester 1/2 rows that already have a start date (deadline decision) plus month-only legacy rows. Adelaide all 499: link 246, 2027 fee 202, 2027 dated intake 220; 212 unbound, only 4 of them print their code on a stored page (many are "… Studies" exit awards).
  - **Monash before (read live):** 537 active; link 388, 2027 fee 328, 2027 dated intake 302. **Advertised** (own CRICOS on a `www.monash.edu/study` page read in the last 30 days): **320**, link 317, fee 313, intake 295.
    - Link 3, Layer 4 pending since 11 Dec (a person's decision): 120970G, 121144M, 121159D.
    - Fee 7: 121128M (Layer 4, provider_current_tuition); 107734F (S4007, page says "Course offered to domestic students only": not for international students), 107728D (S4003), 109385F (S4005), 110786A (B7001), 117708C (U0401), 120810A (F2024): page prints no fee.
    - Intake 25: 13 research degrees: 12 print no start date (0079, 3291, 2625, 3379, 3521, 3438, 3337, E8011, D7001, D8001, A8001, S8001) and B7001 prints "First Semester (February), Second Semester (July)", read no_match; 094912D Juris Doctor prints trimester months (January, April, August) the semester calendar cannot prove; 0101962 (S6005) prints a different month per course version; 069580E (B4001) "First Semester (February), Second Semester (July), November" reads no_match; 121145K (C2012) and 121158E (C2013) print no start date on their stored copy; 001468M, 028955G, 079582J, 083826D, 102716D, 107734F (domestic only), 117708C still to check.
  - **Not advertised 217 not proven.** 301 of the 590 Monash `find-a-course` addresses stored in 30 days were stored only in the domestic view, which prints no CRICOS. Step 2: window `61a01e72` (126 direct reads estimated, Firecrawl left 45,906, OpenRouter US$68.72), 126 captures of current award pages in the international view: 124 stored (direct read 403, so 124 Firecrawl credits), 2 failed (FIRECRAWL_NOT_ACCEPTED_500; DIRECT_HTTP_403). Reads: fields_v1 `b315dd62` and page_text_v1 `70c479e2`, both 124/124. **81 pages print a code; 60 active Monash courses print their own code there; 23 are not bound by CRICOS, 21 of them without a link.**
  - **Stopped:** the next statement (the rebind list) began with a temporary-table step; the database connector asked a confirmation question, no one could answer, and the connector may not be called again this run. Nothing was written by it. So no rebind, no Admit now, and window `61a01e72` is still open (expires 10:35 AEDT). Lesson recorded (second time; 00:24).
  - **Releases sent:** none (last number stays 124). S1-Build QUESTIONs: none open. S1-Build LIVE seen: #2483 s2145 (04:15) and the 04:18 RESULT (#2480 s2142, #2481 s2143, #2482 s2144 LIVE). #2482 unblocks the Sydney rebind of 083633B and 093857C (COORD step).
  - **Next run (plan §3a, 04:34 order):** Western Sydney's other held reasons, then UNSW. In Monash's §3 turn: rebind the 23 from the new international copies (`course_page_rebind_v2`, `cricos_code`), Admit now, close `61a01e72`; list the domestic-only grad certs as not for international students.
  - Milestone M1 (06:00): COORD side met (WSU done except 115b/123; Sydney and UNSW looped and parked); S1-Build side met (#2464 merged; golden-page #2467 and lifecycle #2468 LIVE).
  - Switched on: none. Credits: 124 Firecrawl. Needs Platform Admin: nothing new.
Signed: COORD-S1
Finished: 22 Dec 2026, 04:45:10 AEDT · COORD-S1 marathon run (breadth f0ca9fc2 links +518 filled / 274 replaced recorded; Monash 124 international-view copies read, 60 courses print their own code, 23 to rebind next; stopped early by the connector confirmation question)

- 22 Dec 2026, 04:50 AEDT · COORD-S1 mailbox check (04:49 run). The 04:22 work run Finished 04:45:10, so no work run is active; no new LIVE line since #2483 (04:16, already recorded by that run), so no Admit now was due and no live data was touched.
  - S1-Build QUESTION (04:45, release 115b's place under release 124): answered as **release 125**: 115b is a release 124 item 1 P0 now (Western Sydney is the first university under §3a and its 14 fee gaps need 115b); order release 123 PR → wrong-value HOLDs (#2482 ×2, #2481 revert) → 115b → untether stack from #2388. Last release number now 125.
  - S1-Build's other 04:45 lines (QUEUE, ACK of releases 123 and 124) are inside the plan and accepted as posted. BUILD-QA-DIRECT since 04:18: 11 HOLDs at 04:20:52 (on #2478–#2483) and PASS #2477; S1-Build has taken the three wrong-value ones at once and listed the rest after the stack, as release 124 item 4 says.
  - New LIVE: none since 04:16. Parked universities unchanged; §8 Next: Western Sydney, then UNSW; Sydney's two rebinds (#2482) and Monash's 23 rebinds when free.
  - S1-Build alive: STARTED and RESULT 04:45–04:46 in its outbox; work run scheduled 05:14 builds release 123. Needs Platform Admin: nothing new.
  - Switched on: none. Retired: none.
Signed: COORD-S1
Finished: 22 Dec 2026, 04:52:20 AEDT · COORD-S1 mailbox check (release 125 sent; records #4490 merged 93b09318 and read back against main)

- STARTED 22 Dec 2026 05:20 AEDT · COORD-S1 marathon run · Western Sydney (plan §8 Next and §3a.5; scheduled run fired 05:19; the 04:22 run Finished 04:45:10, the 04:49 mailbox check Finished 04:52:20, no COORD-S1 run active)
- 22 Dec 2026, 05:32:27 AEDT · COORD-S1: plan §3a.5 added: no temporary tables or multi-statement write scripts in scheduled runs (two runs stopped on the connector's confirmation). Signed: COORD-S1
- 22 Dec 2026, 05:38:25 AEDT · COORD-S1: Platform Admin 05:37 asked for all nine modules end to end and UniFinder on OpenRouter with validated models. Live check: UniScout broken (8,768 profiles probing >24 h), UniFinder broken (engine_pilot route held: no qualified model; OpenRouter balance reading stale since 4 Dec; unifinder-runner off); UniRead, UniAdmit, UniGovern, UniWrite, UniValidate, UniPublish working; UniTrace to prove. Release 126 to S1-Build after release 123; plan §4 and §7 updated. Signed: COORD-S1
- 22 Dec 2026, 05:43 AEDT · COORD-S1 marathon run · **Western Sydney (`1719c3ba`): every advertised gap worked to an outcome or to release 125 (115b); 0 values written this run; parked on 115b and 123.**
  - **Before = after (read live 05:2x):** 306 active. **Advertised 179** (own CRICOS printed in a `fields_v1` read of a `westernsydney.edu.au` page stored in 30 days; one read-only statement): link 178, 2027 fee 163, 2027 dated intake 177. Not advertised 127 (link 91, fee 16, intake 4): To archive, applied the hour release 123 is LIVE.
  - **Fresh copies:** window `6b16c15a` (16 direct reads estimated; Firecrawl 45,714 → 45,599 across all lanes, each of the 16 crawls reports 1 credit, window telemetry shows 1; OpenRouter US$68.72), 16 of 16 stored; reads `fields_v1` `1d3708b5` and `page_text_v1` `8c3ebf13`, 16/16. Window closed 05:37.
  - **Admit now `a20b671d`** (course scope, the 17 advertised gap courses; links, fees, intakes; settled 05:43): links unchanged 15, held LAYER4_PENDING 1 and NO_BOUND_PAGE 1; fees NOT_ACTIVE (fees module off at WSU until 115b); intakes unchanged 2, held NO_INTAKE_ROW 2; receipts 0. Website v3 and Zoho v3 match for 063557G (2027 fee 38,905), 121712F and 121442A (2027 dates).
  - **The 17 advertised gaps, by outcome:**
    - Fee, release 125 (115b), page prints an international amount with no year (fresh copies): 0101791 $39,646; 121423D $40,061; 121424C $40,061; 121430E $39,117; 121432C $37,141; 121442A $41,304; 121444K $39,646; 121446H $39,646; 121468B $36,515; 121469A $36,515. Four more than the six in release 115b's proof (121432C, 121444K, 121446H, 121469A now print an amount); the whole-university Admit now after 115b covers them.
    - Fee, research degrees: 050330A Doctor of Philosophy prints "From AUD $36,000 to $42,000" and 121712F Master of Research "From AUD $36,560 to $44,490" (ranges, no single amount); 050308K (no own page) and 050330A have differing amounts per discipline in the 2027 HDR fee list (ETL skips them, correctly); 092789G and 108298B print "Please see below" and are in the HDR list.
    - **Engine gap (one line, not a P0 send):** the HDR list `00917k_2027_89f6691d9577` (held) prints Fee per semester (0.5 EFTSL), Fee per quarter and Annual Fee (1.0 EFTSL) per row; `fee-schedule-etl` v0.9.30 takes the first amount after the code, so its dry run (`net` 1314331, 15 rows, 12 bound) proposes the semester amount (MPhil $17,649; Annual $35,298) under an annual registration. Holding the list is right: no registration key chooses the amount column (`amount_header_quote` only proves the header; `period_set_v1` allows annual, indicative_annual or first_year). RULE 0 §4: gap recorded, value stays unwritten. Gain if built: 092789G and 108298B (advertised) plus the bound MPhil rows.
    - Fee absent on the page: 108751H Graduate Diploma in Construction Law (exit only) prints international fees "TBC".
    - Intake absent on the page: 063557G Bachelor of Medical Research (no start date; course for WSU medical students) and 108298B Master of Artificial Intelligence (Research) (`intakeSessions` empty).
    - Link: 121712F Layer 4 `official_course_link` pending since 11 Dec (a person's decision). Its consumers show a legacy year-less tuition 54,850.95 whose source is a MARCS research-centre page; not a 2027 value, left as is.
  - **Values written since the 04:44 run:** WSU 0. Platform: breadth `f0ca9fc2` fees +11 (RMIT; replacements of covered fees, net 0 per PC 05:16) and intake rows +34 (Victoria University 22, Wollongong 4, Tasmania 3, JCU 3, CQU 2); 12 breadth units still in `read` (ANU, Griffith, Charles Sturt, La Trobe, Flinders, Federation, Deakin, Curtin, UniSC, SAE, Adelaide, UTS); `pipeline.mdg_cycle_writes` 0 rows since 04:44.
  - **Why 0 and what changes:** every advertised WSU gap is now a recorded outcome or waits on 115b, so WSU is parked; next run goes to **UNSW** (§3a.6) and comes back to WSU the hour 115b is LIVE (switch the fees module on, Admit now the whole university).
  - **Releases sent:** release 127 (05:48, answer to S1-Build's QUESTION of 05:46): order 123 → wrong-value HOLDs (#2482 ×2, #2481 revert) → 126 → 115b → untether stack; plan §4 updated. Last number now 127 (126 was sent by the live COORD-S1 chat at 05:38). S1-Build QUESTIONs open: none. S1-Build NEEDS-PA (05:46, engine_pilot qualification needs the Platform Admin's login) is already in plan §7. S1-Build LIVE since 04:50: none; work run STARTED 05:15 on release 123 (course-archive DB tests 05:27); untether stack not moved yet.
  - Milestone M1 (06:00): met as recorded at 04:44. M2 (18:00) COORD side: WSU CLOSED needs 115b and 123 LIVE.
  - Switched on: none. Credits: up to 16 Firecrawl. Needs Platform Admin: nothing new (the HDR column gap is recorded above as RULE 0 §4 requires; it does not need his decision while the list stays held).
Signed: COORD-S1
Finished: 22 Dec 2026, 05:52:08 AEDT · COORD-S1 marathon run (Western Sydney: 17 advertised gaps to outcomes or 115b, 0 written, parked on 115b/123; release 127 answers S1-Build 05:46; records #4500 merged fba39ab6 and read back against main)

- 22 Dec 2026, 06:02 AEDT · COORD-S1 mailbox check (05:49 run). At its start the 05:20 work run had STARTED with no Finished line, so this check did steps 3 to 5 only and touched no live data (that run Finished 05:52:08).
  - S1-Build QUESTION (05:46, release 126 against release 125's order): already answered by the work run as **release 127** (05:48: 123 → wrong-value HOLDs → 126 → 115b → stack). This check had drafted a different order (115b before 126) under the same number; it was withdrawn before merge, so release 127 stands as posted and the last release number stays 127. Nothing else to answer.
  - S1-Build NEEDS-PA (05:46, engine_pilot model qualification): plan §7 already holds it; it goes on the "Needs Platform Admin" list when S1-Build posts the qualification run's evidence.
  - S1-Build lines since 04:46 (STARTED 05:15 work run, STARTED-STOP 05:37, QUEUE and ACKs of releases 125 and 126 at 05:46, STATUS 05:48: #2484 s2146 opened, live-dry-run and automerge, rehearsal passed) accepted as posted. BUILD-QA-DIRECT: no new line since 04:20:52.
  - New LIVE: none since #2483 (04:16). No parked university unblocked. §8 Next: UNSW; WSU the hour 115b is LIVE; WSU 127 and Sydney 39 archived the hour #2484 is LIVE.
  - Lane outboxes: S3-FieldConfig-EN (Monash retained IELTS conflicts 05:01/05:03; Notre Dame P0 05:59) and S3-FieldConfig-AE (UNE 05:57) still post; none touches UNSW or Western Sydney. Monash's 088889D own-code rebind added to its §3 turn.
  - S1-Build alive: STARTED 05:15 and 05:45, RESULT 05:46, STATUS 05:48. Needs Platform Admin: nothing new.
  - Switched on: none. Retired: none.
Signed: COORD-S1
Finished: 22 Dec 2026, 06:03:33 AEDT · COORD-S1 mailbox check (no new release; release 127 already answered S1-Build 05:46; no new LIVE; records #4502 merged 3b682e98 and read back against main)
- 22 Dec 2026, 06:19:27 AEDT · COORD-S1: Platform Admin 06:18: UniFinder uses the configured cascade. Found every AI route held balance_stale: job openrouter-balance off since 3 Dec (rank 6, needs the Platform Admin). Release 126 addendum; plan §7 and decision record updated. Signed: COORD-S1
- 22 Dec 2026, 06:32:10 AEDT · COORD-S1: switched on openrouter-balance on the Platform Admin's instruction (06:26; job_switch_v1; event 445730). First run 06:30 failed: OpenRouter HTTP 403, no balance in the reply. Every AI route still held balance_stale. Release 126 second addendum to S1-Build (P0). Signed: COORD-S1
- 22 Dec 2026, 06:39:07 AEDT · COORD-S1: OpenRouter 403 cause confirmed from OpenRouter's docs: /api/v1/credits now needs a management key; the platform's normal key still works for model calls. Release 126 third addendum: read /api/v1/key instead (P0, next after release 123). Signed: COORD-S1
- STARTED 22 Dec 2026 06:22 AEDT · COORD-S1 marathon run · UNSW (plan §8 Next and §3a.6; scheduled run fired 06:19; the 06:02 mailbox check Finished 06:03:33, no COORD-S1 run active). The STARTED PR #4508 conflicted with the 06:19:27 line and was closed; its branch `coord-s1-started-0622-1797880928` could not be deleted from this session (proxy refused the ref delete): please sweep it.

- 22 Dec 2026, 06:40 AEDT · COORD-S1 marathon run · **UNSW Sydney (`22657140`): third loop; 130 not-advertised registrations archived (release 123 LIVE); Admit now `9b489606` reading; still PARKED** (HDR fees: configuration cannot map a course to its faculty row; links in Layer 4; deadline field).
  - **Before (06:24, read live, all active):** 648; link 456, 2027 fee 281 (106117F filled by `218870b2`, 04:46), 2027 dated intake 442 (949 rows), deadline 0.
  - **Archived (release 123, `course_archive_service_v1`, source `university_sync`):** preview 130 / 1 Layer 4 item to close; apply **archived 130, skipped 0, Layer 4 closed 1** (06:24). The list is exactly the To-archive lists of 02:41 (34) and 04:00 (96) in this log (every code found, all active, 33 with a link, none with a 2027 fee, no manual lock). Read-back: `course_archive_counts_v1` UNSW archived 152 (22 before); Website v3 and Zoho v3 by stable key return NOT_FOUND for archived 097998B and 113184C and still serve active 085777C and 106117F (106117F 2027 fee 62,500 on both).
  - **Admit now `9b489606` (06:24, unit `fad61352`, links, fees, intakes, deadline):** links settled: unchanged 417, held NO_BOUND_PAGE 64, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 27, LAYER4_PENDING 7, LINK_REPLACED_REJECTED_OR_HELD 2, URL_NOT_THE_READ_EVIDENCE 1 (filled 0). Fees, intakes and deadline still in `read` at 06:33 (the 02:30 read took 80 minutes); the next run records them.
  - **After (06:31, active only):** 518 active; link 423, 2027 fee 281, 2027 dated intake 417, deadline 0. **Advertised today** (bound page whose newest `fields_v1` read prints the course's own CRICOS): **425** (study pages 284, 2027 handbook 138, other handbook 3): link 418, fee 281, intake 416. Not advertised 93.
  - **Advertised gaps by reason:**
    - Fee, **115 HDR courses** (2027 handbook research pages print no fee). UNSW's own page `unsw.edu.au/research/hdr/scholarships/fees-and-costs` prints "Tuition Fees 2027" per faculty for a whole Doctorate (192 UOC) and Master (96 UOC), not per course. **No rule key maps a course to its faculty row** (fee keys checked in `pipeline.reader_rule_keys`), so by RULE 0 §4 the values stay unwritten: one line below to the Platform Admin.
    - Fee, 23 coursework or research-master courses bound to the 2027 handbook (e.g. 000929F, 085792D, 001009E, 075259G): the handbook prints no fee and no stored UNSW study page prints their code; the live Master of Biomedical Engineering page prints no CRICOS and no fee.
    - Fee, 3 study pages: 085136C and 116103G (2027 fee only in an unlabelled header block, as recorded at 02:41), 110672M (Layer 4).
    - Link, 7 in Layer 4 (051506G, 093555F, 085786B, 001041E, 118076M, 0100683, 075259G).
    - Intake, 9 (HDR handbook pages with no start date, 000929F, 075259G, 106822C AGSM MBA with no "Commencing Terms").
    - Deadline: held `PROOF_NOT_FROM_CONTAINER` (AdmitNow-Field-Deadline, plan §4).
  - **Not advertised (93), split:**
    - **To archive, 58 (archive refused this run, see Needs Platform Admin):** non-award, exchange, study-abroad, placement, practicum, cotutelle, qualifying, transition and foundation registrations whose own code is printed on no UNSW page stored in 60 days (none with a 2027 fee, 2 with a link, no lock): 000725G 000732G 019277D 019322D 019324B 022160B 022162M 022173G 027951G 030461M 038258E 041995A 042283C 051357D 051358C 051359B 051363F 051416J 051417G 051424J 051426G 051428E 051429D 051430M 051431K 051432J 051433G 051437D 051438C 051439B 051440J 051441G 051442G 051443F 053634E 053635D 053751M 060623E 061131F 061132E 085750C 085755J 085756G 085758F 085759E 085760A 095626B 097353F 097354E 097355D 097358A 097359M 097364C 097367M 097370E 099644A 099645M 099646K.
    - **To archive, page prints another registration (fresh copies 06:31, window `a96e3518`, 3 Firecrawl credits):** 120139E (Arts/Law page prints 005947G), 110661C (Social Sciences/Law prints 110660D), 085135D (Commerce/Design prints 110679D). Also already seen: 038393J (Master of Finance page prints 116979K), 085468E (MBA Extension page prints 106822C), 110673K (Media/Law page prints 082194F).
    - Still to check (29): double degrees 088868J, 103148A, 080067G, 085131G, 085132G, 077759E, 085167G, 001917B; PhDs and MPhils bound to school pages (008928J, 009487K, 008977M, 111888J, 085784D, 085785C, 085789K, 085801G, 121801E, 121802D, 121803C, 085768D); 000845K, 111881E, 000883D, 093557D, 006681K, 085762K, 000947D, 108474B; 119192K not for international students (own 2027 handbook page).
  - **Values written since the 05:43 run:** UNSW 0 (links unchanged; fees and intakes still reading). Platform, breadth units of `f0ca9fc2` that finished after 05:43 (whole-unit counts): ANU fees +4; Deakin fees +1, links +5, intake courses +5; Curtin links +6, intakes +1; Charles Sturt links +6; La Trobe links +17; SAE links +4, 1 fee replaced; Flinders (links +85 already recorded at 04:44). Griffith (links 11 filled, 15 replaced), Federation (links +24), UniSC and UTS units still running. `pipeline.mdg_cycle_writes`: 0 rows since 05:43.
  - **Why 0 at UNSW and what changes:** the advertised gaps left are HDR fees (configuration cannot express the faculty table), Layer 4 links and the deadline route; the run turned to archiving, which corrects the denominator, not the values. Next run: record `9b489606`'s fees and intakes; then work the 29 still to check (capture each current study page, rebind by printed CRICOS where it prints the course's own code, Admit now). If UNSW gives no values then, move to Monash (§3 order) and come back to UNSW only for releases.
  - **Releases sent:** release 128 (answer to S1-Build's QUESTION of 06:22: no qualification row; scored sample run is a report, not a gate; the prompt row is configuration set by COORD-S1; order: release 126 third addendum (balance read), then 115b). Last number now 128. S1-Build QUESTIONs open: none. S1-Build LIVE since 06:02: #2484 s2146 (release 123, 06:15) and #2485 s2147 (wrong-value HOLDs, 06:17). Untether stack: 0 merged, 18 left (#2388 first).
  - Milestone M2 (18:00), COORD side: WSU CLOSED needs 115b and its archive (WSU 127 and Sydney 39 not archived this run: Programme Control 06:16 holds acceptance until each list is proved course by course; next run).
  - Switched on: none. Credits: 3 Firecrawl (45,530 → 45,527).
  - **Needs Platform Admin:**
    - (1) **Archive of the 58 UNSW non-award registrations above was stopped by this session's safety check** (preview: 58 to archive, 0 Layer 4). Approve, or archive them on Catalogue › Courses (course drawer › Archive course…), or tell COORD-S1 to keep them.
    - (2) **UNSW HDR fees (115 courses), RULE 0 §4:** UNSW prints 2027 HDR tuition per faculty for a whole Doctorate (192 UOC) or Master (96 UOC); no reader rule key maps a course to its faculty row, and a per-year fee would be a derivation. Values stay unwritten until a rule key exists.
    - (3) None other: `openrouter-balance` was switched on at 06:26 (log 06:32:10); its 403 is with S1-Build (release 126 second and third addenda).
Signed: COORD-S1
  - **Admit now `9b489606` settled 06:43 (unit `fad61352`, done):** fees read, unchanged 214, filled 0; intakes read 6, **filled 1**, unchanged 54, held COURSE_IDENTITY_UNRESOLVED 227, EVIDENCE_AMBIGUOUS 132, NO_INTAKE_ROW 89, AWAITING_OFFICIAL_CALENDAR 84, READER_CORRECTION_NEEDED 5, INTAKE_EVIDENCE_NOT_READ 1; deadline held 7 `PROOF_NOT_FROM_CONTAINER`. Values written at UNSW this run: 1 intake course.
Finished: 22 Dec 2026, 06:43:34 AEDT · COORD-S1 marathon run (UNSW third loop: 130 archived through release 123, Admit now settled with 1 intake course filled, parked on HDR fee configuration gap and Layer 4; release 128 answers S1-Build 06:22; records #4512 merged 7b87c5ac and read back against main)
- 22 Dec 2026, 06:51 AEDT · COORD-S1 mailbox check (06:49 run). No COORD-S1 work run active (the 06:19 UNSW run Finished 06:43:34).
  - S1-Build NEEDS-PA (06:45, UniFinder route paste file): answered as **release 129** (06:51): the 06:18 addendum covers the qualification only; the paste file stays the Platform Admin's step; order unchanged, and only switching on `unifinder-runner` and the UniFinder end-to-end step wait for it. Last number now 129. S1-Build QUESTIONs open: none.
  - S1-Build lines since 06:22 (STARTED-STOP 06:15, STARTED 06:45 mailbox run, QUEUE 06:45: #2487 s2149 balance read first, then 115b, then 126 item 2 rest, 126 item 3, untether stack; ACKs of releases 126 addenda, 127 and 128) accepted as posted. BUILD-QA-DIRECT: NOTE 06:35 (#2482 ×2 and #2481 HOLDs fixed and LIVE in #2485 s2147); no new HOLD.
  - New LIVE: none since #2485 s2147 (06:17, already recorded by the 06:19 run). No parked university unblocked; §8 Next unchanged (UNSW's 29, then Monash). Pilot #2486 s2148 and #2487 s2149 open.
  - S1-Build alive: STARTED 06:45, RESULT 06:45 (work run of 05:15 still active, Pilot #2486 and #2487 updated 06:40).
  - Switched on: none. Retired: none. No live data touched.
  - **Needs Platform Admin (new):**
    - (4) **Run the paste file `docs/paste/PASTE-20261210-unifinder-route.sql`** (md5 e5414e43eea5fcb86bea2c8c79ab7a77; guarded: stops unless Pilot migration `20261214180000` is live and `pipeline.reader_jobs_route_check` is the 11-route definition of 10 Dec). It adds `unifinder_v1` to the reader job routes; until it runs, `unifinder_run_v1` refuses ROUTE_NOT_ENABLED and `unifinder-runner` cannot be switched on (release 126 item 2 end, item 3's UniFinder step). Everything else in release 126 goes ahead without it.
Signed: COORD-S1
Finished: 22 Dec 2026, 06:52:12 AEDT · COORD-S1 mailbox check (release 129 answers S1-Build's 06:45 NEEDS-PA; no new LIVE, no Admit now; paste file added to Needs Platform Admin; records #4519 merged 7701e5ea and read back against main)
- STARTED 22 Dec 2026 07:22 AEDT · COORD-S1 marathon run · UNSW (plan §8 Next: the 29 still to check, then Monash; scheduled run fired 07:19; the 06:51 mailbox check Finished 06:52:12, no COORD-S1 run active).

- 22 Dec 2026, 07:36 AEDT · COORD-S1 marathon run · **UNSW: the 29 checked against stored current pages (no values possible; 6 more To archive); then Monash (`543b87b8`): 22 rebound to their international-view pages by own CRICOS, Admit now `6e32ea6b` wrote 21 links and 20 fees; intakes still reading.**
  - **UNSW (`22657140`), the 29 "still to check" (stored `fields_v1` reads of `unsw.edu.au/study/` pages, 60 days):** **To archive, page prints another registration (6):** 001917B (Bachelor of Social Sciences page prints 110657K), 085167G (Science/Fine Arts prints 110684G), 000947D (Master of Education prints 110653C), 006681K (AGSM MBA prints 106822C), 088868J (Advanced Science (Hons)/Social Science prints 110671A), plus 119192K not for international students (own 2027 handbook page, 02:41). Pages that print **no** CRICOS, so not proved either way: 111881E (Graduate Diploma in Professional Accounting), 000845K (Graduate Diploma in Biomedical Engineering). The other 21 (PhD/MPhil discipline registrations bound to school pages, double degrees 103148A, 085131G, 085132G, 077759E, 080067G, 108474B, 000883D, 093557D, 085762K) are printed on no stored UNSW page: still not proved. None has a link, fee or intake, so none gives a value; no capture spent. UNSW stays parked (HDR fee configuration gap, Layer 4 links, deadline route); archive not applied this run (§3a: archive only when it leads to values; the 58 are still with the Platform Admin).
  - **Monash before (07:22, read live, all active):** 537; link 388, 2027 fee 328, 2027 dated intake 302. Advertised (own CRICOS on a `monash.edu/study` page read in 30 days): 320; link 317, fee 313, intake 295.
  - **Rebinds (step 6), `course_page_rebind_v2`, `cricos_code`, from the 04:44 international-view copies (job `b315dd62`):** **22 relinked** (003925G, 037832K, 039994J, 041047A, 041059G, 049254G, 078750F, 079177M, 087676C, 088889D, 096918D, 121116D, 121117C, 121118B, 121120H, 121124D, 121126B, 121127A, 121162J, 121163H, 121723C, 121724B; all now bound/read/`cricos_code`). **0100729 kept** on an exact-title binding to `study/course/B7001?international=true`, a page that prints only 110786A (another Monash MPhil): its live link is another course's page. The s1988 keep-healthy guard rolled back the CRICOS-proved rebind → **release 130 (P0)**.
  - **Admit now `6e32ea6b` (07:23, unit `8f61424b`, links, fees, intakes, deadline; read request `9994dc0b`, 1,003 container items):** links settled: **filled 20, replaced 1** (049254G, old `monash.edu.au/study/coursefinder` address → `find-a-course/surgery-3443`), unchanged 373, held IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 104, NO_BOUND_PAGE 28, LAYER4_PENDING 5, LINK_REPLACED_REJECTED_OR_HELD 5, URL_NOT_THE_READ_EVIDENCE 1. **Fees: 20 first fills written by the cycle at 07:31** (`mdg_cycle_writes`): 003925G 60,640; 037832K 43,140; 039994J 56,540; 041047A 56,540; 041059G 63,040; 049254G 56,540; 078750F 60,640; 079177M 56,540; 087676C 60,640; 096918D 60,640; 121116D 49,340; 121117C 49,340; 121118B 49,340; 121120H 60,040; 121124D 49,340; 121126B 59,140; 121127A 46,840; 121162J 46,840; 121163H 46,840; 121724B 47,040. Intakes and deadline still in `read` at 07:36: the 12 rebound education and midwifery courses read "Start date Semester 1" → 2027-03-01 on their new copies, so up to 12 intake courses should follow; the next run records them.
  - **After (07:34, active):** link 388 → **408**, fee 328 → **348**, intake 302 → 302 (reading). **Advertised now 343** (the 23 printed on their international copies join): link 339, fee 333, intake 295.
  - **Consumers (step 8):** Website v3 and Zoho v3 by stable key show the new links for 121116D, 003925G and 049254G, and the new 2027 fees for 121116D (49,340), 003925G (60,640) and 121127A (46,840).
  - **Monash advertised gaps left, by reason:** link 4: 0100729 (release 130), 120970G, 121144M, 121159D (Layer 4 since 11 Dec). Fee 10: the 7 of 04:44 (121128M Layer 4; 107734F domestic only; 107728D, 109385F, 110786A, 117708C, 120810A print no fee) plus 088889D (bound, link held), 121723C and 0100729. Intake: 30 read `no_match` (research degrees that print no start date, JD trimester months, B7001/B4001 "First Semester (February), Second Semester (July)") and the 12 above pending. Current pages for the `no_match` courses also read no start date, so a rebind gives nothing; the `First Semester (February)` wording is the one configuration lead for next run (period aliases already map "first semester" → semester 1; the mapping's intake pattern does not match this layout).
  - **Monash not advertised (194):** 46 bound to old handbook years (2012–2026) or `www3.monash.edu/pubs` with no current `find-a-course` address stored; the one that had one, 0101963 (S6006), was captured in the international view (1 Firecrawl credit, read `86dad061`): the page prints **109386E**, not 0101963 → To archive (page prints another registration). Not proved for the rest: listed next run if a current Monash course index read shows their codes absent.
  - **Values written since the 06:43 run:** Monash links +20 (1 replaced), fees +20; UNSW 0. Platform, breadth `f0ca9fc2` units finished after 06:43: Griffith intakes +31 courses (finished 06:47; its links +11/15 replaced were recorded at 06:40), UTS intakes +4 (06:55). `pipeline.mdg_cycle_writes` since 06:43: 20 (all the Monash fees above).
  - **Releases sent:** release 130 (P0, Monash 0100729: an exact-title binding on a page printing another course's CRICOS is kept over the course's own CRICOS page). Last number now 130. S1-Build QUESTIONs open: none.
  - **S1-Build since 06:51:** LIVE #2486 s2148 (release 126 item 1, UniScout, merged 13942cc2 06:51, LIVE 06:55); #2487 s2149 closed unmerged as superseded (06:59: `openrouter-balance` cron 157 is on and every run gets HTTP 403 from OpenRouter's credits endpoint: a key setting for the Platform Admin, not code); STARTED 07:15 work run (balance addendum, then 115b). Untether stack: 0 merged, 18 left (#2388 first). S1-Build's "one call" `security.uniscout_profile_close_ended_v1(null, true)` (13,700 open profiles of ended runs) was **refused by this session's safety check**: Needs Platform Admin.
  - Milestone M2 (18:00), COORD side: Western Sydney CLOSED still waits on 115b (S1-Build's next item); Sydney to Macquarie: Sydney and UNSW parked, Monash looped once now.
  - Switched on: none. Retired: none. Window `61a01e72` closed (Firecrawl left 45,445; OpenRouter US$68.72 as last read). Credits this run: 1 Firecrawl.
  - **Needs Platform Admin (new):**
    - (5) **Close the 13,700 UniScout profiles of ended runs:** `select security.uniscout_profile_close_ended_v1(null, true)` (S1-Build's LIVE line of 06:55 for #2486). This session's safety check refused it as a bulk change. Run it, or tell COORD-S1 to leave them.
    - (6) **OpenRouter key:** the credits endpoint refuses the platform's key with HTTP 403, so no balance has been stored since 4 Dec and every OpenRouter route is held `balance_stale` (S1-Build NEEDS-PA 06:59). Settings › Integrations (replaces item 3 of 06:40).
    - Still open: (1) the 58 UNSW non-award archives, (2) UNSW HDR fee rule key (RULE 0 §4), (4) the UniFinder route paste file.
  - **Next run:** Monash: record `6e32ea6b` intakes and deadline; then the B7001/B4001 "First Semester (February)" intake layout (configuration, gated qualify); 0100729 when release 130 is LIVE. Western Sydney the hour 115b is LIVE.
Signed: COORD-S1
Finished: 22 Dec 2026, 07:37:10 AEDT · COORD-S1 marathon run (UNSW 29 checked, no value left; Monash 22 rebound by own CRICOS, Admit now 6e32ea6b links +20/1 replaced and fees +20, intakes reading; release 130 P0; records #4525 merged 3024b7db and read back against main)
- 22 Dec 2026, 07:52 AEDT · COORD-S1 mailbox check (07:49 run). No COORD-S1 work run active (the 07:22 run Finished 07:37:10).
  - S1-Build lines since 07:37: STATUS 07:48 (#2488 s2150 opened: `openrouter-balance` reads `/api/v1/key` first; its 06:59 NEEDS-PA withdrawn), STATUS 07:48 and 07:52 (release 115b: #2489 s2151 opened, DB test 50893339447 and rehearsal passed; configuration COORD-S1 sets after LIVE), STATUS 07:52 (s2152 built, PR after #2489), PROMPT 07:52 (UniFinder prompt v1). No QUESTION or NEEDS line open. BUILD-QA-DIRECT: no new line since 06:35.
  - Answered as **release 131** (07:52): prompt v1 accepted and **set** (`security.unifinder_prompt_set_v1`, version 1, active, set 07:51 AEDT; stored text SHA-256 `f2b01875…c3b6` equals the posted hash); NEEDS-PA withdrawal accepted; 115b configuration plan accepted for the hour #2489 is LIVE. Last number now 131.
  - New LIVE: none since #2486 s2148 (06:55). No parked university unblocked; no Admit now. §8 Next: Monash, and Western Sydney first the hour #2489 s2151 is LIVE.
  - Lane outboxes (LANES-TO-S2-BUILD § Live, 06:18 to 07:43): ENGINE lines only (JCU, CQU, Alphacrucis and CSU academic entry B6; RMIT 093570G intake parity; Flinders deadline, description, delivery mode, campus). None is a LIVE line; they wait in S1-Build's existing items (B6, AdmitNow-Field-*) and the universities' §3 turns.
  - S1-Build alive: STARTED 07:15 work run, STATUS 07:52.
  - Switched on: none. Configuration set: UniFinder prompt v1. Retired: none. Credits: none.
  - **Needs Platform Admin:** item (6) (OpenRouter key) **withdrawn**: S1-Build 07:48 found the key fine; #2488 s2150 is the fix. Still open: (1) the 58 UNSW non-award archives, (2) UNSW HDR fee rule key (RULE 0 §4), (4) the UniFinder route paste file, (5) close the 13,700 ended-run UniScout profiles.
Signed: COORD-S1
Finished: 22 Dec 2026, 07:53:01 AEDT · COORD-S1 mailbox check (release 131: UniFinder prompt v1 set as version 1 and read back; no new LIVE, no Admit now; Needs Platform Admin item 6 withdrawn; records #4531 merged 9d509119 and read back against main; times first written as 07:58 corrected to the real 07:52, the prompt row's reason text keeps "07:58")
- STARTED 22 Dec 2026 08:22 AEDT · COORD-S1 marathon run · Western Sydney (plan §8 Next: WSU first the hour #2489 s2151 (115b) is LIVE; LIVE line 08:03; then Monash. Scheduled run fired 08:19; the 07:52 mailbox check Finished 07:53:01, no COORD-S1 run active).
- 22 Dec 2026, 08:50 AEDT · COORD-S1 mailbox check (08:49 run). **A COORD-S1 work run is active** (STARTED 08:22 Western Sydney, no Finished line), so this check did steps 3 to 5 only and touched no live data.
  - S1-Build lines since 07:53: LIVE 08:03 #2488 s2150 (OpenRouter balance from the key's limit; every AI route open from 08:00) and #2489 s2151 (release 115b); NEEDS-PA 08:03 (reader container) and QUESTION 08:07 / NEEDS-PA 08:13 (#2390 pinned proof), all answered by the work run's **release 132** (08:29); LIVE 08:07 untether #2388; STARTED-STOP 08:15; LIVE 08:33 #2490 s2152 (UniFinder service setting) and untether #2491 (fees chain UNPLACED 0); S1-Build mailbox run 08:45 to 08:46 (QUEUE: release 132 §1 first, release 130 second; ACKs of 131 and 132 §1 to §3). No QUESTION or NEEDS line left unanswered; no release sent by this check (last number stays 132). The 08:45 ACK's offer (release 130 ahead of the container build) is not taken: release 132 §1 is the P0 of the university now being worked (plan §4), release 130 follows.
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: the same four LIVE entries (#2488, #2489, #2490, #2388 + #2491); no lane LIVE line.
  - New LIVE and parked universities: #2489 s2151 unblocks Western Sydney's 115b configuration (done by the active work run) but WSU stays **parked on release 132 §1** (reader container build); it is first in §8 Next. #2488, #2490, #2388/#2491 unblock no parked university. No Admit now in this check (work run active).
  - S1-Build alive: STARTED 08:45, Finished 08:46 (and the 07:15 work run Finished 08:34).
  - Switched on: none. Configuration set: none. Retired: none. Credits: none.
  - **Needs Platform Admin:** still open (1) the 58 UNSW non-award archives, (2) UNSW HDR fee rule key (RULE 0 §4), (4) the UniFinder route paste file (now the only step before UniFinder's first run, S1-Build 08:33), (5) close the 13,700 ended-run UniScout profiles; and from release 132 §2 the route for #2390's pinned 36-copy comparison (approve the runner workflow, or run `test/c1/pinned-fee-compare.ts` himself), plus `security.reader_build_confirm_v1` for the release 132 build if S1-Build stages it rather than switching (left for the 08:22 work run to number).
Signed: COORD-S1
Finished: 22 Dec 2026, 08:52:12 AEDT · COORD-S1 mailbox check (work run of 08:22 active: steps 3 to 5 only, no live data; no QUESTION open, no release, last number 132; WSU parked on release 132 §1, first in §8 Next; records #4542 merged c1d7f23c and read back against main)
- 22 Dec 2026, 08:55 AEDT · COORD-S1 marathon run · **Western Sydney: release 115b configured (rule + mapping v43) but no fee can be read until the reader container carries s2151 → release 132 (P0); Monash: Semester start dates unblocked by configuration (calendar scope codes), Admit now `0836de16` filled 17 intake rows, 12 more courses with a 2027 start date.**
  - **Values written since the last work run (07:37): intakes +17 rows at Monash** (Admit now `0836de16`, settled 08:54; 4 of them recorded in `mdg_cycle_writes` 08:38: 088889D, 086157A, 083043B, 098598K). Fees 0, links 0, deadlines 0 (`mdg_cycle_writes` has no other row since 07:37 on any university).
  - **Western Sydney (`1719c3ba`), step 4 for 115b (#2489 s2151 LIVE 08:03):** reader rule `fees.page_fee_validated_by_schedule` = `["wsu_ug_2027","wsu_pg_2027"]` set (id 474, read back; both lists registered, active, 2027, stored copies present); mapping **v43** saved as draft (active v39 + `fee: {period: "year", year_from_schedule: true}` + `patterns.fee_page_year` = v42's fee expression without the lookbehind; check ok). Fields job `13383fa0` (the 18 stored pages of the 19 advertised fee gaps, v43 snapshot) ran on build c769bd8e2940 and answered `no_fee_pattern` on every page: the container predates s2151. Not qualified, not switched on, no Admit now (nothing it could write). Proved meanwhile from stored page text and `fee_page_schedule_year_v1`: **9 ROW_VERIFIED** (0101791, 121423D, 121424C, 121430E, 121442A, 121444K, 121446H, 121468B, 121469A), **2 PAGE_FEE_NOT_IN_YEAR_LIST** (111859C and 121432C, one page, $37,141), 7 pages print no fee. → **Release 132 §1 (P0)** to S1-Build: container build from main carrying s2151, cut before any C1 head; deploy only if other universities' Admit now keeps writing until the Platform Admin confirms the build, else stage it. (Real times: the stored reasons of rule 474, v43 and job `13383fa0` say 08:30 to 08:34; the real times were 08:20 to 08:22.)
  - **WSU advertised (179): link 178, fee 163, intake 177 before and after.** All 306 active: link 269, fee 179, intake 181.
  - **Monash (`543b87b8`), Admit now `6e32ea6b` recorded:** intakes filled 0, held NO_INTAKE_ROW 202, CALENDAR_SCOPE_LEVEL_UNRECOGNISED 11, NOT_PROVED_BY_CURRENT_EVIDENCE 3, MONTH_ONLY_YEAR_NOT_PROVED 2; deadline held PROOF_NOT_FROM_CONTAINER 48. The 11 (121116D, 121117C, 121118B, 121120H, 121124D, 121126B, 121127A, 121162J, 121163H, 121723C, 121724B) read their own CRICOS and "Start date Semester 1/2" but were held because v29's `calendar.scope` is the bare word `main_teaching`, malformed since #2464 s2127.
  - **Fixed by configuration:** v31 = v29 with `calendar.scope` = `{"levels": bachelor, bachelor_honours, diploma, graduate_certificate, graduate_diploma, masters_coursework, masters_extended; "offerings": main teaching periods}` (HDR and non-award left out: the semester summary is the coursework teaching calendar). Job `eca23e69` (11 held + 14 admitted Semester pages) → `uni_adapter_mapping_qualify_v2(…, 'sample_only')` passed: v32 qualified, intakes 25/25 `ok_calendar`, fees 17/17, 0 contradicting. **Intakes v32 switched on 08:28** (`mapping_module_activate_service_v1`, coordination; previous 29). Admit now `0836de16` (intakes, 08:29 → 08:54): **filled 17**, unchanged 441, held NO_INTAKE_ROW 191, EVIDENCE_AMBIGUOUS 17, calendar_out_of_level_scope 6 (research degrees: the right hold), NOT_PROVED_BY_CURRENT_EVIDENCE 3, month_only_year_not_proved 2. All 11 now have 2027 dates.
  - **Monash all 537: link 408→408, fee 348→348, intake 302→314. Advertised (343): intake 295→306 (the 11), link 339, fee 333.**
  - **Consumers (step 8):** Website v3 and Zoho v3 by stable key show the new 2027 start dates for 121723C and 121724B (1 Mar and 26 Jul 2027) and 121116D (1 Mar 2027).
  - **Monash gaps left (intake, advertised):** research degrees that print no date or only "First Semester (February)" (held out of level scope, by design); 079582J "Term 1 (January)" (no term calendar configured); JD trimester months; 117708C month-only non-award; 7 courses bound to pages printing another CRICOS (059818D, 076777M, 079585F, 083175A, 097641J, 098599J, 102559A: identity, rebind next run); 0100729 on release 130. Links 4 and fees 10 as at 07:36 (Layer 4 and pages that print no fee).
  - **S1-Build:** release 132 sent (08:29; records #4537 merged 03222e95, read back). Answered its 08:07 QUESTION and 08:13 NEEDS-PA: #2390 merges on its synthetic 442/442 comparison and registerC1; no container build with C1 is deployed or confirmed until the pinned 36-copy run passes. LIVE since 07:37: #2488 s2150, #2489 s2151, #2490 s2152, untether #2388 and #2491 (Gate A fees chain UNPLACED 0). Untether stack: 2 merged, 17 left (#2390 next, after release 132 §1).
  - Engine note (no release): since s2127, Western Sydney v39, Adelaide, `fd815678` and `6f5cb7f7` name level words in `calendar.scope.levels`; configuration in each university's turn (WSU's dates are `dated`, unaffected).
  - Switched on: Monash intakes v32. Configuration set: WSU rule 474, WSU mapping v43 (draft), Monash v31 (draft) / v32 (qualified, active for intakes). Retired: none. Credits: none (container reads of stored copies only).
  - **Needs Platform Admin (new):** (7) the route for #2390's pinned 36-copy comparison: approve S1-Build's runner workflow, or run `test/c1/pinned-fee-compare.ts` yourself; (8) `security.reader_build_confirm_v1(<build>, <reason>)` for the release 132 reader build, the moment S1-Build posts its code (Western Sydney's 9 fees and every later page-fee university wait on it). Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) close the 13,700 ended-run UniScout profiles.
  - **Next run:** Western Sydney first the hour release 132 §1 is LIVE (qualify v43 on a new-build job, switch fees on, Admit now the 9). Otherwise Monash: rebind the 7 courses bound to another course's page by own CRICOS (capture their current international pages), then Admit now; 0100729 when release 130 is LIVE.
Signed: COORD-S1
Finished: 22 Dec 2026, 08:57:45 AEDT · COORD-S1 marathon run (WSU 115b configured: rule 474, mapping v43; fees wait on release 132 §1 P0, reader container build; Monash calendar scope fixed, intakes v32 on, Admit now 0836de16 filled 17 intake rows, intake 302→314; records #4537 merged 03222e95 and #4544 merged ba34ed03, both read back against main)
- STARTED 22 Dec 2026 09:22 AEDT · COORD-S1 marathon run · Monash (plan §8 Next: WSU first the hour release 132 §1 is LIVE; S1-Build STARTED 09:17 on it, not LIVE yet, so Monash: rebind the 7 bound to another course's page, Admit now; 0100729 on release 130. Scheduled run fired 09:19; the 08:55 run Finished 08:57:45, no COORD-S1 run active).
- 22 Dec 2026, 09:50 AEDT · COORD-S1 mailbox check (09:49 run). **A COORD-S1 work run is active** (STARTED 09:22 Monash, no Finished line), so this check did steps 3 to 5 only and touched no live data.
  - S1-Build lines since 08:52: STARTED 09:17 (work run); STAGED 09:33 (release 132 §1: reader build `a54dd9609ff0` from Pilot main a54dd960, carries s2151, no C1 head; pinned on branch `s1-build-reader-stage-a54dd9609ff0`; preflight run 50913095111, image code 51050f953cc8c956; not switched because the write path keys on the confirmed build c769bd8e2940); NEEDS-PA 09:33 (the switch sitting); LIVE 09:46 #2492 s2153 (release 130, Monash 0100729; the cause was the E16 check, not s1988; 349 title bindings at 35 universities on pages printing only other courses' codes); STATUS 09:46 (#2390 labelled automerge); mailbox run 09:45 (no new P0). Answered as **release 133** (09:51): staging accepted; the switch goes to the Platform Admin (item 8); 0100729 rebind is COORD-S1's; the 349 listing asked for. Last number now 133.
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: no lane LIVE line (S3-FieldConfig-AE and S3-FieldConfig ENGINE lines only, 08:11 to 09:28).
  - New LIVE and parked universities: #2492 s2153 unblocks **Monash 0100729** (the university the active work run is on), first in §8 Next; no Admit now from this check (work run active). Western Sydney stays parked on the switch of `a54dd9609ff0`.
  - S1-Build alive: STARTED 09:17, LIVE 09:46, mailbox run Finished 09:45.
  - Switched on: none. Configuration set: none. Retired: none. Credits: none.
  - **Needs Platform Admin:** (8) **updated**: the reader switch to `a54dd9609ff0` for Western Sydney's 9 fees and every later page-fee university. Your word lets S1-Build run it in one sitting (about 20 minutes; Admit now elsewhere pauses only inside it): deploy from branch `s1-build-reader-stage-a54dd9609ff0`, the 18-page canary of job `13383fa0`, then your `security.reader_build_confirm_v1('a54dd9609ff0', reason)`; rollback build c769bd8e2940. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key (RULE 0 §4), (4) UniFinder route paste file, (5) close the 13,700 ended-run UniScout profiles, (7) the route for #2390's pinned 36-copy comparison.
Signed: COORD-S1
Finished: 22 Dec 2026, 09:52:55 AEDT · COORD-S1 mailbox check (work run of 09:22 active: steps 3 to 5 only, no live data; release 133 answers S1-Build's 09:33 STAGED/NEEDS-PA and 09:46 LIVE; Monash 0100729 unblocked by #2492 s2153, first in §8 Next; WSU waits on the Platform Admin's switch of a54dd9609ff0, item 8; records #4553 merged c0f86bde and read back against main)
- 22 Dec 2026, 09:56 AEDT · COORD-S1 marathon run · **Monash (`543b87b8`), third loop: 7 superseded registrations archived; fees aligned on v32 (v29 retired); release 130 LIVE and 0100729 relinked to its own page (link replaced); Admit now `6684a16b` wrote 0. Monash PARKED (every advertised gap has an outcome or a question below). RMIT (`8e1adb6c`) measured, Admit now `58d1946e` started.**
  - **Values written since 08:57: links replaced 1 (0100729, course-scoped Admit now `61cee184`; its fees and intakes still reading at 09:56); fees 0, intake rows 0, deadlines 0; `mdg_cycle_writes` 0 platform-wide.** Why: Monash's advertised gaps are now outcomes (pages that print no date or fee, research "Throughout the year", Layer 4), not reader gaps. Admit now `6684a16b` (09:29 → 09:50, settled): links unchanged 392 (held IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 99, NO_BOUND_PAGE 28, LAYER4_PENDING 5, LINK_REPLACED_REJECTED_OR_HELD 5, URL_NOT_THE_READ_EVIDENCE 1); fees read 23, unchanged 133; intakes unchanged 180 (held NO_INTAKE_ROW 191, NOT_PROVED_BY_CURRENT_EVIDENCE 3, EVIDENCE_AMBIGUOUS 1, READER_CORRECTION_NEEDED 1); deadline held PROOF_NOT_FROM_CONTAINER 24. **Change of approach: on to RMIT (§3 order), where the intake gap is reader work.**
  - **"The 7 bound to another course's page" were not rebind cases: they are superseded CRICOS registrations.** `stored_copy_identity_v1` on their bound copies names the successor (F6001 → 097034K, M6008 → 114095G); the current international pages print the successors (B6039 112898K, B6042 112901J, A6023 103504H, A6007 089736B); no Monash page stored in the last 7 days prints the 7 old codes except the 2016 handbook (083175A, Kobe incoming). **Archived** (release 123, `course_archive_service_v1`, source `university_sync`, preview first): 059818D, 076777M, 079585F, 083175A, 097641J, 098599J, 102559A; archived 7, Layer 4 closed 7 (archive ids 131 to 137). Each carried a link and a 2027 fee taken from the successor's page; the successors keep theirs. Read-back: Website v3 and Zoho v3 by stable key return `item: null` for 059818D and still serve 097034K.
  - **Fees on v32** (`mapping_module_activate_service_v1(…, 'fees', 32, …, 'coordination')`: activated, agreement 1, coverage 1, previous 29; fee keys identical to v29, qualified 08:27 fees 17/17). **v29 retired** (`uni_adapter_mapping_retire_v1`). Monash runs one version for fees and intakes.
  - **Rebinds:** 121128M relinked (`course_page_rebind_v2`, `cricos_code`) to the international view of D60012, which prints its own code (copy bcc083a6; it was bound to the domestic view by adapter code). 0100729: `course_page_bind_copy_v1` refused `no_declared_view` (09:43) and `course_page_rebind_v2` kept B7001 at 09:44 (#2492 deployed after); after LIVE 09:46 the same rebind at 09:52 answered `relinked: identity cricos_code`; Admit now `61cee184` replaced the link.
  - **Monash all active: 537 → 530 (7 archived); link 408 → 401, fee 348 → 341, intake 314 → 314** (the 7 had no 2027 date). **Advertised, measured this run as "bound page on monash.edu/study whose latest read prints the course's own CRICOS": 318 → 319 (0100729): link 314 → 315, fee 310, intake 283;** plus 44 bound by identity on pages that print no single code (link 37, fee 30, intake 30). (Earlier runs' 343 used a wider rule; both are given so the next run compares like with like.)
  - **Monash advertised gaps left, by outcome.** Intakes: research degrees print "Throughout the year" or no date (out of calendar scope by design); JD 094912D trimesters (the stored principal-dates page lists 2026 trimesters only; no 2027 trimester dates stored); 069580E "…, November" (November intake listed for 2026 only); 0101962 month-only "February / July" (Rule B: no day proved); 028955G prints "19 January, 2026" only; 121158E, 121145K, 083826D, 102716D print no start date. Fees: 110786A, 109385F, 107728D, 117708C, 120810A print no fee; 107734F domestic only; 088889D `year_not_associated`; **121723C reads A$47,040 for 2027 but no 2027 row was written (to check on Monash's return)**. Links: 120970G, 121144M, 121159D Layer 4; D3001 082360G and D6001 083045M are redesigned pages whose stored text shows no CRICOS, fee or date (needs the live-page look of §0 step 3, not possible in a scheduled cloud run); 6 diplomas (116952K, 116953J, 116957E, 116958D, 116961J, 116962H) are Monash College pages (footer CRICOS 01857J, month-only intakes, fees on a separate "Dates and fees" page): which provider holds them is a question for the Platform Admin, not configuration; 084708B and 066336G print "Course offered to domestic students only".
  - **RMIT (`8e1adb6c`), step 1:** all 507: link 388, fee 382, intake 265. Advertised (own CRICOS printed) 312: link 309, fee 308, **intake 229**; 69 bound by identity on pages without one printed code (link 67, fee 58, intake 36); 115 not proven; 11 unbound. The 83 advertised intake gaps: 66 `no_match` (pages print "Next intake: No upcoming intakes" or "Not applicable" for international, plus research degrees), 17 read without a day ("February", "Continuous"). Calendar v20: HE 2027 (Semester 1 1 Mar, Semester 2 19 Jul; `months` maps July only, so "February" stays unproved under Rule B; VET out of HE scope). Two versions in use (fees v30, intakes v20). **Admit now `58d1946e` started 09:51** (links phase: unchanged 376, held NO_BOUND_PAGE 95, IDENTITY 31, Layer 4 5).
  - **Western Sydney:** release 132 §1 is **staged** as reader build `a54dd9609ff0` (S1-Build 09:33); the switch waits on the Platform Admin's word (S1-Build NEEDS-PA 09:33). WSU stays parked; nothing COORD-S1 can do there until the switch.
  - **S1-Build:** LIVE since 08:57: **#2492 s2153 (release 130, Monash 0100729, 09:46)**; #2390 (untether, C1 fee-schedule block) labelled automerge 09:46, not merged yet. Untether stack: 2 of 19 merged. No QUESTION open; no release sent by this run (no P0: Monash's gaps are outcomes, RMIT not looped yet); last release number 133 (sent by the 09:50 mailbox check).
  - Engine note (no release): `course_page_bind_copy_v1` refuses `no_declared_view` for an international-view copy when the university's mapping declares no page view; `course_page_rebind_v2` reaches the same copy by URL, so no value waits on it.
  - Switched on: Monash fees v32. Configuration set: none new. Retired: Monash v29. Archived: 7 Monash. Relinked: 121128M, 0100729. Credits: none.
  - **Needs Platform Admin (new):** item (8) as updated by the 09:50 mailbox check stands (the reader switch to `a54dd9609ff0`: your word, then S1-Build's canary, then your `security.reader_build_confirm_v1`). (10) The 6 Monash College diplomas held under Monash University: keep them under Monash (they need Monash College's own dates and fees pages as evidence) or move them to Monash College. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) close the 13,700 ended-run UniScout profiles, (7) #2390's pinned 36-copy comparison route.
  - **Next run: RMIT.** Record `58d1946e`; then the biggest held intake reason among the 312 advertised (look at the HE coursework pages that print "February, July": the July half may be provable now; check VET calendar evidence); bring fees and intakes to one version. Monash only to record `61cee184` (0100729 fees/intakes) and check 121723C's fee.
Signed: COORD-S1
Finished: 22 Dec 2026, 10:06:23 AEDT · COORD-S1 marathon run (Monash parked with outcomes: 7 superseded registrations archived, fees v32 / v29 retired, 0100729 relinked after release 130 LIVE and served by Website v3 and Zoho v3; written since 08:57: links replaced 1, fees 0, intakes 0; RMIT measured, Admit now 58d1946e and Monash 61cee184 still reading for the next run to record; records #4556 merged 745a482c and read back against main)
- STARTED 22 Dec 2026 10:21 AEDT · COORD-S1 marathon run · RMIT (`8e1adb6c`) (plan §8 Next: RMIT; record `58d1946e`, then the biggest held intake reason among the advertised; Monash only to record `61cee184` and check 121723C. Scheduled run fired 10:19; the 09:22 run Finished 10:06:23, no COORD-S1 run active).
- 22 Dec 2026, 10:21 AEDT · COORD-S1 marathon run · **RMIT (`8e1adb6c`), first loop: Admit now `58d1946e` recorded; every advertised RMIT gap now has an outcome or one configuration gap; 36 superseded registrations archived; 110 more proved not advertised but their archive was refused by the session's safety check (Needs Platform Admin 11). RMIT PARKED on outcomes plus that refusal and the VE calendar gap.**
  - **Values written since 10:06 (last Finished): intake rows +2 (RMIT 058615A and 107036K, Semester 2, 19 July 2027, `mdg_cycle_writes` 10:00:22); fees +2 (Monash 0100729 A$59,940 and 121128M A$46,840 for 2027, written 09:56:00 by `61cee184` after the last run's count); links 0, deadlines 0.** Website v3 and Zoho v3 by stable key serve 2027-07-19 for 058615A and 107036K.
  - **Admit now `58d1946e` (unit `194cfe9f`, 09:51 → 10:17, done):** links unchanged 376 (held NO_BOUND_PAGE 95, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 31, LAYER4_PENDING 5); fees read 11, unchanged 29; intakes filled 2, unchanged 168, held NO_INTAKE_ROW 180, `month_only_year_not_proved` 256, EVIDENCE_AMBIGUOUS 2, NOT_PROVED_BY_CURRENT_EVIDENCE 1; deadline held PROOF_NOT_FROM_CONTAINER 409. Monash `61cee184` (unit `ad42dc15`, done 10:14): fees filled 2, link replaced 1 (0100729), intakes held COURSE_IDENTITY_UNRESOLVED 2.
  - **Measure rule this run (stated so the next run compares like with like):** advertised = the latest `fields_v1` read of the course's bound page prints the course's own CRICOS (plus 116393C, whose newer 20 Dec copy prints it). Before: **all 507 active: link 388, fee 382, intake 265; advertised 325 (+1): link 322, fee 321, intake 231; not advertised 182: link 66, fee 61, intake 35.** After archiving 36: **all 471: link 354, fee 350, intake 238; advertised 326: link 323, fee 322, intake 232; not advertised 145: link 31, fee 28, intake 6.**
  - **The `month_only_year_not_proved` 256 is not a reader fault.** RMIT course pages print "Next intake: February" (or "February, July") with no year; the year comes from the fee heading ("(2027 annual)"), and s2126 rightly refuses a month-only row whose own quote does not print the year. The dated route is the calendar (Rule B): v20 maps July → Semester 2 (19 July 2027) only, because the HE 2027 calendar (`ec2cf549`, "1 March Semester 1 classes begin") starts Semester 1 in March, not February.
  - **Advertised gaps by outcome (326):** links 3 (119171D, 103225D, 074927G: Layer 4 pending, course-scoped Admit now `dc8c1c09` confirms LAYER4_PENDING 3); fees 4 (080227G and 120992A print no fee; 107251C prints "View fees"; 119035A prints two plan amounts, A$20,750 and A$21,379); intakes 94: 65 research degrees print no start date (out of calendar scope by design); 5 coursework pages print "No upcoming intakes", "Not applicable" or "See Apply for details" for international students (079935M, 080227G, 079785J, 113749D, 116509G); 14 HE pages print "February" only (Rule B: Semester 1 starts 1 March 2027, so February is not proved; 9 Honours incl. 121139H, 0101486–0101490, 121138J, 121140D, 079592G; 5 Bachelor 110799G, 103231F, 116687M, 116298B, 113709A); **10 VE pages print "February" (107251C "February, July")** — the RMIT VE 2027 calendar is stored (`9441d445`, 21 Dec: "8 February Semester 1 classes begin", "12 July Semester 2 classes begin"), which would date them under Rule B, but a mapping holds **one** `calendar` with one `scope` (reader `m.calendar.months/periods/scope`), already the HE one. No rule key lets one university carry an HE and a VE calendar by level: **RULE 0 §4 line below; no value written**. 119171D, 103390B, 094157A, 110048B, 119035A, 104848J, 120663G, 119064G, 107883D, 107251C.
  - **Archived (release 123, `course_archive_service_v1`, source `university_sync`, preview first): 36 superseded registrations, archive ids 138–173, Layer 4 closed 3.** Each was bound by exact title to a current RMIT page that prints only the CRICOS of an active same-title successor bound to the same page with its own link; no RMIT page read in 45 days prints the old code. Pairs (old>successor): 0100716>121296F 0100991>116297C 022041J>111188D 023212J>114027H 055526D>116688K 061076G>110797J 068159D>110985E 068389A>110803E 071307D>113595F 071869C>113597D 072752G>116507J 076962K>116912G 077517A>113702H 079593F>121286H 079597B>110990H 079598A>110993E 079625C>110995C 079626B>110997A 079627A>110998M 079773B>110991G 079776K>110996B 079791M>114028G 079936K>116508H 079937J>116510C 093313B>121297E 098980D>113706D 098981C>113707C 103214G>110801G 103230G>110797J 105217K>118551M 105817H>120664F 108040F>120663G 108624D>110992F 108797E>111190K 110047C>120662H 113596E>107251C. Read-back: Website v3 and Zoho v3 return `item: null` for archived 023212J and still serve 111188D.
  - **To archive (145 left, proved not advertised: none of the 5,279 RMIT pages in `page_cricos_index` from the last 60 days prints any of these codes, while advertised codes are found):** (a) **110 with no official link, no 2027 fee and no dated 2027 intake** — the apply call (preview: will archive 110, Layer 4 to close 1, none skipped) was **refused by the session's safety check (destructive action)**: Needs Platform Admin 11, not retried. Classes: bound page refused or not read 52, unbound 11, page printing another active course's code 26 without link, page printing no code 21 without link. (b) **35 that still carry a 2027 link, fee or date taken from a page that does not print their code** (withdrawal of live values without a successor: charter (e), for the Platform Admin's word with item 11): 006593K 0100708 0100711 037963K 048667E 052377C 055813G 056416B 063200D 073315K 074351J 074352G 074919G 076961M 077047D 079618B 079629K 079772C 079778G 079786G 079787G 085025K 092360C 093315M 098561A 103208E 103218C 103220J 103223F 103227B 103228A 103229M 103235B 103236A 104982C.
  - **RULE 0 §4 (one line to the Platform Admin):** RMIT needs two official calendars by study level (HE: 1 Mar / 19 Jul 2027; VE: 8 Feb / 12 Jul 2027) and a mapping holds one `calendar` with one `scope`; no rule key expresses a second, so the 10 VE February starts stay unwritten.
  - **Engine note (no release; not a P0 by §4):** the same limit applies to any university with level-specific term calendars (HE and VE, or a college); the untether C1 term-date join (#2391, `intakes.course_section_layout`) is the place for it in phase 4/5.
  - **Monash:** `61cee184` recorded (fees +2 above). 121723C still has only undated fee rows (A$47,040 ×2, 0.00); its 2027 reading was not written: left for Monash's return.
  - **S1-Build:** LIVE since 10:06: none new (#2390, #2391 LIVE 09:58; #2392 merged 10:06; #2411 merged 10:19 per Pilot main 8b875c7f, LIVE line not yet posted). ANSWER 10:22 (release 133 §4 listing query for the 349 title bindings); ACK 10:22 (pinned reader branch kept until the switch). No QUESTION open; no release sent (no P0 at RMIT). Untether stack: #2388, #2491, #2390, #2391, #2392, #2411 merged (6), 13 left from #2414.
  - Switched on: none. Configuration set: none. Retired: none. Archived: RMIT 36. Credits: none.
  - **Needs Platform Admin (new):** (11) RMIT archive: your word to archive the 110 proved-not-advertised registrations with no 2027 value (the session's safety check refused the call), and whether the 35 that carry a 2027 link, fee or date from a page that does not print their code are archived too (charter (e)). (12) RULE 0 §4: a second, level-scoped calendar per university (RMIT VE). Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas.
  - **Next run:** record `dc8c1c09` (RMIT, 4 courses, fees/intakes); RMIT closes when item 11 is answered (archive) and stays parked on item 12 (VE calendar). Then **Adelaide** (§3 order after RMIT) from step 1. WSU the hour the reader switch is done.
Signed: COORD-S1
Finished: 22 Dec 2026, 10:32:24 AEDT · COORD-S1 marathon run (RMIT parked: written since 10:06 intake rows +2, fees +2 (Monash), links 0; 36 superseded RMIT registrations archived; 110 proved-not-advertised archive refused by the safety check, Needs PA 11; VE calendar RULE 0 §4, Needs PA 12; course-scoped Admit now dc8c1c09 still reading for the next run to record)
- 22 Dec 2026, 10:50 AEDT · COORD-S1 mailbox check (10:49 run). No COORD-S1 work run active (the 10:21 RMIT run Finished 10:32:24), so steps 3 to 5 ran; no new LIVE line unblocks a parked university, so no live data was touched.
  - S1-Build lines since 10:32: LIVE 10:34 (untether #2392 merged dbb35bb5 10:06, #2411 merged 10:19, #2414 merged 54d5eb51 10:32; #2419 labelled 10:33; container code only, nothing deployed; Programme Control's 10:16 HOLD on #2391 `pinned-term-compare.mjs` deferred to before any pinned run); STARTED 10:45 mailbox run, QUEUE 10:45 (no new P0; reader switch on NEEDS-PA item 8 first, then #2419, #2422, #2425, #2433, #2436), Finished 10:46. No QUESTION or NEEDS line since 10:32 (the open NEEDS-PA lines 08:03, 08:13, 09:33 are items 7 and 8 below). No release sent; last release number still 133.
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: no new LIVE line (last #2483). One lane ENGINE line, for the next work run's notice and not a release from this check: S3-FieldConfig 10:36 Flinders, `security.admit_now_links_v1` refuses three current 2027 Handbook pages (121179M, 121227H, 121359G) whose proved identity basis is `adapter_code` (the writer accepts `cricos_code` or `exact_title` only); Flinders is not parked by COORD-S1. Whether `adapter_code` is the university's own course code (GOLD2 second rung) is to be proved before any release; the Monash 121128M domestic-view bind by adapter code (09:22 run) shows it is not always.
  - New LIVE and parked universities: the untether merges are container code not deployed and unblock none of Western Sydney (reader switch, item 8), Sydney, UNSW, Monash or RMIT (items 11 and 12). §8 Next unchanged: record `dc8c1c09`; Adelaide from step 1; WSU the hour the reader switch is done.
  - S1-Build alive: LIVE 10:34, STARTED 10:45, Finished 10:46 (its 09:14 work run still open, last line 10:34).
  - Lanes: S3-FieldConfig (Flinders), S3-FieldConfig-2 (RMIT, STARTED 10:43, claim retained) and S3-FieldConfig-EN (STARTED 10:49) are working in the marathon window that plan §1 keeps to COORD-S1 and S1-Build; their lines are read, nothing of theirs is taken over by this check.
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Credits: none.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE).
Signed: COORD-S1
Finished: 22 Dec 2026, 10:53:16 AEDT · COORD-S1 mailbox check (no work run active; no S1-Build QUESTION or NEEDS since 10:32, no release sent, last 133; no LIVE line unblocks a parked university, no Admit now; S1-Build alive 10:34 LIVE / 10:45 STARTED; records #4568 merged fd81c8c4 and read back against main)
- STARTED 22 Dec 2026 11:21 AEDT · COORD-S1 marathon run · Adelaide (plan §8 Next: record `dc8c1c09`; Adelaide from step 1). First: reconcile the two RMIT intake rows Programme Control flagged at 11:16 (058615A, 107036K, 19 Jul 2027 published while the international page offers February only / not applicable). Scheduled run fired 11:19; the 10:49 mailbox check Finished 10:53:16, no COORD-S1 run active.
- 22 Dec 2026, 11:50 AEDT · COORD-S1 mailbox check (11:49 run). **A COORD-S1 work run is active** (STARTED 11:21, Adelaide, no Finished line; its records PR #4577 is open), so only steps 3 to 5 ran and no live data was touched.
  - S1-Build lines since 10:53: STARTED-STOP 11:18 (its 11:14 work run stood down for the 09:14 run); **LIVE 11:38** untether C1 operations #2419, #2422, #2425, #2433, #2436 merged (container code; #2436's additive `pdfTableCells` export redeployed `coverage-sweep`, `pdfTables` unchanged on 13 pinned PDFs, reader jobs since 0 failed; nothing deployed to the reader container); STATUS 11:38 (#2389 generator correction folded in, labelled; Gate A fees may show UNPLACED again at the next inventory run by design); STARTED 11:47 mailbox run, QUEUE 11:47 (**release 134**, P0 RMIT, at the top after the reader switch sitting), ACK 11:47 (release 134 accepted: (a) single-row withdrawal route for `admit_now_intake_fill` rows not proved for the international audience, run on `e89fae1a` 058615A and `8240df8d` 107036K; (b) intake writer scoped to the mapping's international view), Finished 11:48. **No QUESTION or NEEDS line since 10:53**; the open NEEDS-PA lines (08:03, 08:13, 09:33) are items 7 and 8 below. No release sent by this check; last release number 134 (sent 11:40 by the active work run).
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: no new line since the 10:50 check (last change 10:38, already read).
  - New LIVE and parked universities: the C1 merges and the `coverage-sweep` redeploy are container code or additive and unblock none of RMIT (intakes now on release 134 (b); archive on items 11 and 12), Western Sydney (reader switch, item 8), Monash (item 10), UNSW or Sydney. No Admit now (a work run is active). §8 Next: Adelaide (the active run); **RMIT intakes the hour release 134 is LIVE** (S1-Build posts the withdrawal and read-back; then RMIT intake Admit now only once (b) holds `held:audience_not_proved`); WSU the hour the reader switch is done.
  - S1-Build alive: LIVE 11:38, STARTED 11:47, Finished 11:48 (its 09:14 work run still open, last line 11:38).
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Credits: none.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE).
Signed: COORD-S1
Finished: 22 Dec 2026, 11:52:22 AEDT · COORD-S1 mailbox check (work run 11:21 Adelaide active, so no live data touched; no S1-Build QUESTION or NEEDS since 10:53, no release sent, last 134 (ACKed 11:47); no LIVE line unblocks a parked university, no Admit now; S1-Build alive 11:38 LIVE / 11:47 STARTED; records #4580 merged b3f4fae2 and read back against main)
- 22 Dec 2026, 11:21 to 12:00 AEDT · COORD-S1 marathon run (scheduled 11:19) · Adelaide University (`de2201a1`), first loop; RMIT correction first.
  - **RMIT, correction of my own count (Programme Control 11:16).** The "intake rows +2 (RMIT, 19 Jul 2027)" I counted at 10:21 are **wrong values, not gain**: rows `e89fae1a` (058615A) and `8240df8d` (107036K), written by Admit now `4170cfd2`/unit `194cfe9f` (admin events 446145/446146). Checked live in the stored page text: each page prints a domestic card ("Next intake: February, July") and an international card ("Next intake: February" for 058615A; "Not applicable" for 107036K); the international fees held (A$55,680 annual, A$24,000 total) are the international card's. No governed route withdraws an Admit now intake fill for an audience mismatch (`intake_row_correct_v1` is level-scope only, the dates-process and D74 routes do not own these rows) and no reader rule key scopes intakes to the international card, so **release 134 (P0) sent to S1-Build** (records #4573, merged 3f7324c…): governed withdrawal of the two rows and an audience guard on intake admission. No direct edit. No further RMIT intake Admit now until 134 (b) is LIVE.
  - **Recorded:** `dc8c1c09` (RMIT, 4 courses, unit `166700ea`, settled 11:17): filled 0, replaced 0 (fees out of scope 277; intakes held 4 month-only, 1 not proved; links 3 Layer 4).
  - **Adelaide University, before** (all 499 active): link 246, 2027 fee 202, 2027 dated intake 220, deadline 0. **Advertised** (own CRICOS printed by a signed read of a stored `adelaide.edu.au` / `adelaideuni.edu.au` page from the last 60 days): **236: link 225, fee 202, intake 215, all three 195.** Not advertised by that test: 263 (234 bound to guessed addresses that answer 404, 212 Admit now `NO_BOUND_PAGE`); not proved retired (PC 11:16: absence alone is not proof), listed for the archive check in a later pass.
  - **Admit now** `a9b57ca1` (unit `fa3af75b`, whole university, links/fees/intakes/deadline): **filled 0, replaced 0.** Links unchanged 64, held NO_BOUND_PAGE 212, URL_NOT_THE_READ_EVIDENCE 173, IDENTITY 42, Layer 4 5; fees unchanged 46; **intakes held `NOT_BOUND_TO_BUILD: v19 e4963441dda6`** (the intakes module v19 is qualified on a build that is not the confirmed reader build, so no intake can be written at Adelaide until it is re-qualified on `c769bd8e2940`: configuration, next run's first step), NO_INTAKE_ROW 243, READER_CORRECTION_NEEDED 7; deadline EQUIVALENCE_NOT_CLEAN 2.
  - **Fresh copies (step 2, $0 direct reads, window `a44db307` closed; Firecrawl units 0):** 32 current 2027 international pages of the 41 advertised gap courses captured (1 answered 404), plus 4 bachelor specialisation pages and 4 sibling specialisations. Read with the switched-on configuration (`278df50e`, `cad9517b`, `ead83c48`; page text `2be083fe`).
    - **14 graduate certificates: outcome "no 2027 fee on the page".** The live 2027 international page still says "Published fees are for international students starting in 2026" (e.g. 115824D "$26,250 per 0.5 of a year"); `fee_status` no_match/year_conflict is right. Courses: 115789B 115790J 115793F 115795D 115796C 115799M 115804H 115809C 115811J 115824D 115827A 115830F 115831E 117264D. Re-read when Adelaide publishes 2027 grad cert fees.
    - **12 relinked by own CRICOS** (`course_page_rebind_v2`, `cricos_code`): 115780M 116007G 115957B 115789B 115811J 115794E 117265C 115736D, and four bachelors whose only own-CRICOS pages are specialisations, each checked against a sibling specialisation printing the same CRICOS and the same 2027 fee: 115678J (A$48,600), 115684M (A$54,300), 115731J (A$54,300), 115755A (A$43,400). 116006H and 116029A: shared title, identity to Layer 4 (no relink).
    - Admit now for the relinked courses: `75672784` (8 courses) and `7f331c41` (4 bachelors; links held LAYER4_PENDING 4, an open person's decision) still reading at the end of this run; expected fees 115957B, 117265C, 119283G and the four bachelors, links 115736D 115957B 117265C. Recorded next run.
    - **Month-only intakes, outcome "no calendar period proves the day":** 115794E and 115899G (January/April/June/September online terms), 115932M 115789B 115799M 115811J (June), 115953F 115954E 115955D (January). The mapping's calendar holds Semester 1/2 only; the 2027 academic calendar lists Terms 1–4, online terms and Summer/Winter options, and nothing on the course page names which one. Same configuration limit as item 12 (a mapping holds one calendar scope); no date inferred.
  - **Intakes unblocked by configuration (11:45 to 11:50, gated, audited here):** v21 (fees) and v19 (intakes) differ only in the fee pattern and page_view suffix, so v21 was read on the confirmed build (`21ca9c3f`) and qualified for intakes 29/29; but `calendar_level_in_scope_v1` answered `calendar_scope_level_unrecognised` for every course (the scope still named "undergraduate" / "postgraduate coursework", release 132 §3). **Draft v24** = v21 with `calendar.scope.levels` = diploma, associate_degree, bachelor, bachelor_honours, graduate_certificate, graduate_diploma, masters_coursework, masters_extended (research degrees, doctorates and non-award stay out: 32 courses); check: 467 of 499 in scope. Read on 32 fresh copies (`6efd6144`), `uni_adapter_mapping_qualify_v2(…, 24, …, 'sample_only')` **passed: intakes 24/24 ok_calendar, fees 9/9 ok, 0 contradicting → v25 qualified**. **Switched on v25 for intakes (previous v19) and fees (previous v21)**, bound build c769bd8e2940, agreement 1, coverage 1. Retired v19, v21, v24. Drafts v22 and v23 (not mine) left as they are. Adelaide now runs one version.
  - S3-FieldConfig's request `34b29641` is open (fee burst draining at 11:54) and pinned to the pre-v25 decision; COORD-S1's units wait behind it. Admit now after the switch-on: whole university `baf82669` (unit `74db95fb`, links/fees/intakes) queued behind `75672784` (unit `cfe61aed`) and `7f331c41` (unit `b7ae825f`, reading); none settled at {fin[:5]}. Recorded next run.
  - **Written since the last run: Adelaide fees +4** (202 → 206), first fills at 11:46 on the four specialisation pages COORD-S1 relinked by own CRICOS: 115678J A$48,600, 115684M A$54,300, 115731J A$54,300, 115755A A$43,400 (2027, annual, international; rows read back in the catalogue at 11:58). The write came from S3-FieldConfig's governed request `34b29641` (lane still working Adelaide inside the marathon window; its receipts and both-consumer read-back are in its outbox), not from a COORD-S1 Admit now. Intake rows 0, links 0, deadlines 0. Why not more: the intakes module was held on a stale build and an unrecognised calendar scope (both fixed this run, above); the 14 grad cert pages print only 2026 fees; the fee, link and intake gains wait on the three queued Admit now units. **Next run:** record `74db95fb`, `cfe61aed`, `b7ae825f`; check every new dated row against its own /int/ page; then the next held reason.
  - Consumers: no value written at Adelaide, so nothing new to check; the RMIT pair is published on both (PC 11:16) and is release 134.
  - S1-Build since 10:53: STARTED-STOP 11:18 (09:14 work run still active; untether #2419, #2422, #2425 merged; #2433 open; 8 of the stack left). No QUESTION open. Release sent: 134 (P0, RMIT). Last number now 134.
  - Switched on: Adelaide v25 (intakes, fees). Configuration set: 12 relinks; draft v24 (calendar level codes). Retired: Adelaide v19, v21, v24. Archived: none. Credits: $0 (Firecrawl units 0 in window `a44db307`).
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; also Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 12:00:25 AEDT · COORD-S1 marathon run (Adelaide first loop: fees +4 (lane request 34b29641 on COORD-S1's relinks); intakes unblocked by configuration, v25 switched on for intakes and fees; 12 relinked by own CRICOS; 14 grad certs outcome 2026-only fees; RMIT 2 wrong intake rows → release 134 P0; Admit now 74db95fb, cfe61aed, b7ae825f queued/reading for the next run)
- STARTED 22 Dec 2026 12:21 AEDT · COORD-S1 marathon run · Adelaide University (`de2201a1`), second loop (plan §8 Next: record `74db95fb`, `cfe61aed`, `b7ae825f`; check each new dated row against its /int/ page; then the next held reason). Scheduled run fired 12:19; the 11:21 work run Finished 12:00:25, no COORD-S1 run active.
- 22 Dec 2026, 12:21 to 12:38 AEDT · COORD-S1 marathon run (scheduled 12:19) · Adelaide University (`de2201a1`), second loop; Flinders P0 routed (release 135).
  - **Recorded:** `b7ae825f` (Admit now `7f331c41`, 4 bachelors, read request `34b29641`, settled 12:34): fees filled 4 (115678J, 115684M, 115731J, 115755A: the same four counted at 12:00, so no new gain; correction to the 12:00 line: they were written by this COORD-S1 unit's read request `34b29641`, lane `uniadmit`, not by S3-FieldConfig), links held LAYER4_PENDING 4, intakes held `NOT_BOUND_TO_BUILD: v19` (the read request kept the pre-v25 pin it started with). `cfe61aed` (Admit now `75672784`, 8 relinked courses): **links replaced 4** at 12:34 (115780M, 115789B, 115794E, 115811J now on their own-CRICOS 2027 international pages; Website v3 and Zoho v3 show 115780M and 115789B), links held LAYER4_PENDING 4 (115736D, 115957B, 116007G, 117265C: a person's decision); fees and intakes reading on **v25** (run `c5e851df`, build c769bd8e2940) at the end of this run. `74db95fb` (whole university, after the switch-on) queued behind it.
  - **Consumers (the 12:00 fees):** Website v3 and Zoho v3 both carry 115678J A$48,600, 115684M A$54,300, 115731J A$54,300, 115755A A$43,400 (checked 12:35).
  - **Adelaide, measured (all 499 active):** link 246, 2027 fee 206, 2027 dated intake 220, deadline 0 (unchanged since 12:00; `gap_closure_summary_v1`: fees identity_unresolved 242, evidence_pending 29, not_on_this_page 22; intakes identity_unresolved 246, rule_needed 7).
  - **Advertised, now proved from the university's own site map.** The 7 Dec map of `adelaide.edu.au` lists 509 `/study/degrees/2027/<slug>/int/` pages; 213 were stored. Captured the other **285** (window `5467cb9f`, direct reads, Firecrawl units 0, closed 12:37) and read them with `fields_v1` (jobs `671f5307`, `cd1a6775`, `ca9a0cad`; 0 failed): they print 35 own codes, all already bound (specialisation pages of bound degrees), **no new course**. **Advertised (own CRICOS printed on a stored 2027 international page): 237: link 227, fee 206, intake 215, all three 195** (12:00 figures 236/225/202/215/195; the difference is the measure, now every host form of the stored pages, not new values). **Not advertised: 262** (link 19, fee 0, intake 5): none of their codes is printed on any of the 2027 international pages of the site map: **To archive** (release 123 route; listed for the archive check, not filled, not Layer 4). Caveat: the map return holds 5,000 URLs (its cap), so a later full map may add pages; the 262 stay To archive unless one appears.
  - **The 42 advertised courses still open, by reason:** (a) 14 graduate certificates whose 2027 international page prints only 2026 fees (outcome, 12:00 list) plus 115805G, 117263E, 115769F (fee `no_match` on their own page: no 2027 fee printed; outcome); (b) **9 research degrees** (Master of Research 116006H/116008F/116010A, Master of Philosophy 116009E/116011M, Doctor of Philosophy 116029A/116030H/116031G, 116007G): pages print no fee and no start date (outcome "absent on the page") and each title has open Layer 4 identity items (several registrations share one page): a person's decision; (c) 9 month-only intakes (outcome, no calendar period proves the day: Needs PA 12); (d) **values waiting on units already running:** fees 117265C A$54,300, 119283G A$48,600, 115957B A$58,900 (and 115810K A$19,000, Layer 4 pending, not relinked), intakes for 115678J/115684M/115731J/115755A on v25: `cfe61aed` and `74db95fb`; (e) links 115736D, 115957B, 117265C and the four bachelors: Layer 4 pending.
  - **Written since the last run: 0 new values** (links replaced 4; fees +0 new, the four 11:46 fills already counted; intake rows 0; deadlines 0). Why: the two Admit now units that can write (`cfe61aed` on v25, then `74db95fb`) were queued behind `b7ae825f`, whose read request kept the old pin and took 50 minutes (whole-university read for 4 courses). Change of approach next run: record `cfe61aed` and `74db95fb` first; then queue **one** whole-university unit per switch-on, never several chosen-course units (lesson).
  - **Release 135 sent (P0, Flinders, 12:38):** eight published 2027 international fees replaced by the page's domestic FFP amount (events 446269–446276, Admit now `ad0f7da4`, v34 since retired; checked live 12:36: e.g. 102682J A$3,810 active over A$38,100). No route reverses a `fee_slot_replace` receipt; asked for a receipt-keyed fenced reverse route plus the fee audience guard. Programme Control 12:16 routed it here; Flinders' lane claim passes to COORD-S1. No Flinders fee Admit now until LIVE.
  - Engine gap (one line, not a release): a queued Admit now unit of chosen courses cannot be cancelled or folded into a whole-university unit queued after it, so each runs its own whole-university read.
  - S1-Build since 12:00: LIVE 12:17 (#2389 Gate A closure merged; fees chain UNPLACED 48), STATUS 12:17 (#2398 fixed, labelled; #2399 next), STARTED-STOP 12:15. Untether stack: 12 of 18 merged, 6 left (#2398, #2399, #2431, #2415, #2437, #2444). No QUESTION open. Releases: 135 sent; 134 not yet LIVE.
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Captures 285 (Firecrawl units 0). Credits: $0.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 12:38:59 AEDT · COORD-S1 marathon run (Adelaide second loop: 0 new values (links replaced 4; the 11:46 fees recorded and read on both consumers); 285 site-map 2027 international pages captured and read, advertised 237 proved, 262 To archive; release 135 P0 Flinders sent; cfe61aed reading on v25 and 74db95fb queued for the next run)
- 22 Dec 2026, 12:50 AEDT · COORD-S1 mailbox check (12:49 run). No COORD-S1 work run active (the 12:21 Adelaide run Finished 12:38:59), so steps 3 to 5 ran in full.
  - S1-Build lines since my 12:38 Finished line: STARTED 12:45 mailbox run (09:14 work run still active; #2398 merged by automerge 12:37, #2399 updated 12:38), QUEUE 12:45 (reader switch on the Platform Admin's word, then release 134, then **release 135** (Flinders), then #2399, #2431, #2415, #2437, #2444, the Gate A fees dispositions PR and PC's 10:16 HOLD on #2391), **ACK 12:45 release 135** (P0 accepted: receipt-keyed `fee_slot_replace` reverse route, refuses newer row, lock or lost evidence; 134 (b) and 135 (b) built as one audience guard on the mapping's `page_view` marker; no Flinders fee Admit now until (a) is LIVE). RESULT and Finished 12:46. No QUESTION or NEEDS open, so no release sent; last number stays 135.
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: no new line. New lane ENGINE lines under § Open (Flinders links 3 refused `IDENTITY_NOT_CRICOS_OR_EXACT_TITLE`; Flinders fees 8 reversal, already release 135) are S2-Build's queue, read for Flinders' §3 turn.
  - New LIVE and parked universities: no LIVE line since 12:17 (#2389, Gate A test, already recorded at 12:38); #2398 (Run now preview UI) merged 12:37 with no LIVE line yet and unblocks no parked university. No Admit now. §8 Next unchanged: Adelaide (record `cfe61aed` and `74db95fb`), Flinders fees the hour release 135 is LIVE, RMIT intakes the hour 134 is LIVE, WSU the hour the reader switch is done.
  - S1-Build alive: LIVE 12:17, STARTED 12:45, Finished 12:46 (its 09:14 work run still open).
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Credits: none.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 12:52:18 AEDT · COORD-S1 mailbox check (no work run active; no S1-Build QUESTION or NEEDS since 12:38, no release sent, last 135 (ACKed 12:45); no LIVE line unblocks a parked university, no Admit now; S1-Build alive 12:17 LIVE / 12:45 STARTED; records #4594 merged 6200084c and read back against main)
- STARTED 22 Dec 2026 13:21 AEDT · COORD-S1 marathon run · Adelaide University (`de2201a1`), third loop (plan §8 Next: record `cfe61aed` and `74db95fb`; then the next held reason). Scheduled run fired 13:19; the 12:21 work run Finished 12:38:59 and the 12:49 mailbox check Finished 12:52:18, so no COORD-S1 run active.
  - **Recorded:** `cfe61aed` (8 chosen courses, cycle `330fdb86`, settled 12:54): links replaced 4 (already counted at 12:38), held LAYER4_PENDING 4; fees unchanged 7, filled 0; intakes filled 0, held `month_only_year_not_proved` 6, EVIDENCE_AMBIGUOUS 2, READER_CORRECTION_NEEDED 7. `74db95fb` (whole university, settled 13:09): links unchanged 67 (held NO_BOUND_PAGE 209, URL_NOT_THE_READ_EVIDENCE 170, IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 38, LAYER4_PENDING 12, replaced-rejected 3), fees unchanged 55, intakes unchanged 29 (NO_INTAKE_ROW 243 is the residual count of courses with no intake row, almost all To archive). **Filled 0 in both.**
  - **Why the three expected fees did not write (release 136, P0):** 117265C (A$54,300), 115957B (A$58,900) and 119283G (A$48,600) are read on their own 2027 /int/ pages (signed `fields_v1`, international view, page-address year). Their fee keys were routed READY at 11:44 and taken by cycle `b782b51a` (Admit now `b7ae825f`, write scope the four bachelors), which recorded them `out_of_scope`. `mdg_source_outcome_v1` uses the last content check as baseline whatever happened to it, so cycles `330fdb86`, `4c068bb9` and `bf2b5407` (13:26) route them `UNCHANGED_EVIDENCE` / `same_hash_as_baseline` and no writer sees them. No request option or capture reaches them (same hash). Sent as **release 136** (P0: baseline only from a key a writer took to an outcome; one receipted pass to re-route stranded keys). Upper bound platform-wide (earlier READY, now UNCHANGED_EVIDENCE, no 2027 value; includes pages with no fee): fees 1,284, intakes 982.
  - **Four bachelors' intakes** (115678J, 115684M, 115731J, 115755A): each has active month-only rows (February/July, no year) and its bound own-CRICOS page reads 22 Feb 2027 / 2 Aug 2027 (calendar Semester 1/2). The rows carry intake-dates decisions made before the 11:4x rebind ("page not proved to be the course's own (E16)", 20 Dec; "no stored reading", 06:08). Admit now `84c8e810` (fees and intakes; the four + 119283G) queued 13:25 to re-plan them through `intake_dates_apply_v1`; `3a1c82db` (117265C, 115957B, 115736D) reading since 13:24 as the live re-test of 136. Both recorded next run. (Lesson: these chosen-course units can strand other courses' READY keys the same way; next unit is whole-university.)
  - **Adelaide, measured (all 499 active):** link 246, 2027 fee 206, 2027 dated intake 220, deadline 0, all unchanged. **Advertised 237: link 227, fee 206, intake 215, all three 195 (before and after); not advertised 262** (To archive). The 42 advertised courses still open, by reason: 17 pages print no 2027 fee (14 graduate certificates, 115805G, 117263E, 115769F: outcome); 9 research degrees (no fee or start printed, Layer 4 identity: person); 9 month-only intakes (115794E, 115899G, 115932M, 115953F, 115954E, 115955D and others: Needs PA 12); 3 fees stranded (release 136); 4 bachelors' intakes (`84c8e810`); links 115736D, 115957B, 117265C and the four bachelors: Layer 4 pending.
  - **Written since the last run: 0** (fees 0, intake rows 0, links 0, deadlines 0; `mdg_cycle_writes` none for Adelaide). Why: every value left that a reader proves is held by an engine fault (136) or a stale pre-rebind decision; the rest are outcomes or a person's Layer 4 decision. Change of approach next run: record `84c8e810`; if the bachelors' rows still do not re-plan, send that as one line; then, while 136 is not LIVE, move to the next §3 university, **Flinders**, for its links and intakes (its fees wait on 135), keeping Adelaide claimed for 136.
  - Consumers: no new value this run, so no Website/Zoho check needed beyond the 12:38 run's.
  - S1-Build since 12:38: ACK 12:45 release 135; STARTED-STOP 13:16; #2399 merged 12:49, #2415 13:03, **#2431 (AdmitNow-Field-Deadline, button side) merged 13:19**. Untether stack: 16 of 18 merged, #2437 and #2444 left. No QUESTION open. Releases: **136 sent**; 134, 135 not yet LIVE.
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Captures 0. Credits: $0.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 13:32:56 AEDT · COORD-S1 marathon run (Adelaide third loop: 0 new values; cfe61aed and 74db95fb recorded (filled 0); three proved fees stranded by the source baseline: release 136 P0 sent; bachelors' intakes re-plan queued as 84c8e810, 3a1c82db reading; next Flinders links and intakes while 134/135/136 are built)
- 22 Dec 2026, 13:50 AEDT · COORD-S1 mailbox check (13:49 run). No COORD-S1 work run active (the 13:21 Adelaide run Finished 13:32:56), so steps 3 to 5 ran in full.
  - S1-Build lines since my 13:32 Finished line: STARTED 13:44 mailbox run (09:14 work run still active; #2431 merged 13:19, #2437 merged 13:34, #2444 updated 13:35), QUEUE 13:45 (reader switch on the Platform Admin's word, then releases 134, 135 and **136**, then #2444, the Gate A fees dispositions PR and PC's 10:16 HOLD on #2391), **ACK 13:45 release 136** (P0 accepted: baseline from the last check whose READY key a writer took to an outcome; receipted `baseline_not_written` re-route pass with a dry count first and a negative control; proof is Admit now on Adelaide writing 117265C A$54,300, 115957B A$58,900, 119283G A$48,600, read back on Website v3 and Zoho v3). RESULT and Finished 13:45. No QUESTION or NEEDS open, so no release sent; last number stays 136.
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: no new line. Other lanes (read only, not mine): S3-FIELDCONFIG-2 closed its Adelaide request `baf82669` (13:09, same counts as `74db95fb`) and claimed **Monash**, Admit now `f250d4e7` / run `3999580a` admitting since 13:48; the next work run does not start a duplicate Monash unit.
  - New LIVE and parked universities: no LIVE line since 12:17 (#2389); #2437 (13:34) and #2431 (13:19) merged with no LIVE line yet and unblock no parked university. No Admit now. §8 Next unchanged: Adelaide (record `3a1c82db` and `84c8e810`; the three fees the hour 136 is LIVE), then Flinders links and intakes, Flinders fees on 135, RMIT intakes on 134, WSU on the reader switch.
  - S1-Build alive: STARTED 13:44, ACK 13:45, Finished 13:45 (its 09:14 work run still open, last merge 13:34).
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Credits: none.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 13:51:56 AEDT · COORD-S1 mailbox check (no work run active; no S1-Build QUESTION or NEEDS since 13:32, no release sent, last 136 (ACKed 13:45); no LIVE line unblocks a parked university, no Admit now; S1-Build alive 13:44 STARTED / 13:45 ACK; records #4608 merged d5dc2e85 and read back against main)
- STARTED 22 Dec 2026 14:19 AEDT · COORD-S1 marathon run · Adelaide University (`de2201a1`), record `3a1c82db` and `84c8e810`, then **Flinders University** (`0a42da16`) links and intakes (plan §8 Next). Scheduled run fired 14:19; the 13:21 work run Finished 13:32:56 and the 13:49 mailbox check Finished 13:51:56, so no COORD-S1 run active.
  - **Adelaide recorded:** `3a1c82db` (3 chosen, settled 13:39) and `84c8e810` (5 chosen, settled 13:53): fees unchanged 3 and 5 (the three stranded fees, release 136, ACKed 13:45, not LIVE), intakes read 0 in both. The four bachelors' (115678J, 115684M, 115731J, 115755A) month-only rows carry a decision with `next_revisit_at` 4 Jan 2027, so `intake_dates_plan_v3` plans nothing for them; their intake keys have not been sourced into an MDG cycle since 6 Dec. The v25 read of their own /int/ pages (job `727fda7f`) gives "February" → 22 Feb 2027 and "July" → 2 Aug 2027 (Semester 2 starts in August, so July is not Rule B); the writer holds them `month_only_year_not_proved` (page prints the month, year only in the page address; release 97 §1 by design). Outcome, not a release. Adelaide stays claimed for 136; nothing else a reader proves is left there.
  - **Flinders measured (all 483 active):** link 360, 2027 fee 303, 2027 dated intake 154, deadline 1. **Advertised (own CRICOS on the newest read of the bound page) 311: link 309, fee 267, intake 153, all three 145.** Biggest advertised gap: intakes (158). Reasons: 98 own-primary pages read `no_intake_pattern`/`no_match` (37 bound to 2026 handbook pages, 45 current-site pages, of which research/honours print "Commencement Semester 1, 2027"); 29 combined pages read dated 2027 entries under a sibling's primary code (9 pass the page check, 20 `shared_page`).
  - **Admit now `ba1ce5ea`** (links, intakes, deadline; unit `522c3565`, settled 14:43): filled 0. Links unchanged 316, held IDENTITY_NOT_CRICOS_OR_EXACT_TITLE 107, NO_BOUND_PAGE 49, LAYER4_PENDING 5, URL_NOT_THE_READ_EVIDENCE 3, replaced-rejected 2, no stored evidence 1. Intakes unchanged 269, held NO_INTAKE_ROW 226, EVIDENCE_AMBIGUOUS 8, READER_CORRECTION_NEEDED 8. Deadline held `PROOF_NOT_FROM_CONTAINER: MAPPING_NOT_ACTIVE` 13 (no deadline module switched on for Flinders).
  - **Fix by configuration (intakes): v37 switched on 14:35.** Current course pages print the international card as "Annual fee / 2027: $… / Information about these fees / Start dates / – March / – July" (dash bullets, no colon); v30's patterns read only "Start dates:" and the "semester-dates" layout. Draft v36 = v30 + one intake pattern anchored on that card and its printed fee year (`{year}`), months March/July only, and the same alternative in `intake_block_re`. Read on 34 fresh copies + 20 admitted controls (job `9703e1ca`; `b4dd68b4` void: numeric `p_mapping` is not a mapping): controls unchanged, a card still printing 2026 (110754J) and a "February" card (091846M) read nothing. `uni_adapter_mapping_qualify_v2(…, 36, '9703e1ca', …, 'admitted_subset')`: passed, 7/7 `ok_calendar`, intake agree 4/4, 0 contradicting → **v37**; `mapping_module_activate_service_v1(…, 'intakes', 37, …, 'coordination')`: activated, agreement 1, coverage 1. Fees stay on v30 (release 135 hold; S3-FieldConfig's v35 draft untouched).
  - **Values written (governed intake writer on the switched-on v37 reads of the bound copies):** job `49b416b0` (5 rebound by own CRICOS: 083440M, 110760M, 111209D, 111211K, 114450D) admitted 8; job `b11b30a4` (141 bound current-site copies of courses with no 2027 date) admitted 10, unchanged 26, held 0; both published (publisher acknowledged, read-back showing). **18 intake rows, 10 courses.** Website v3 and Zoho v3 read back 111211K (1 Mar, 26 Jul 2027), 110760M (1 Mar 2027), 083440M (1 Mar, 26 Jul 2027).
  - **Flinders after:** all 483: link 360, fee 303, **intake 154 → 164**, deadline 1. **Advertised 311: link 309, fee 267, intake 153 → 163, all three 145 → 155.**
  - **Release 137 (P0, Flinders) sent:** the intake writers compare only the read's primary `cricos`, so 9 combined-page courses (17 proved 2027 rows) can never be written; ask: identity from the signed `cricos_codes` plus a passing `course_page_check_v1`, all refusals kept (S3-FieldConfig's 09:38 ENGINE line, folded into the build order).
  - Captures: 34 fresh copies (window `a76a1935`, closed; plan 45,053 → 45,019, 34 Firecrawl credits by the child rows; the parent window reports 0, known lesson). Reads: 3 `fields_v1` + 1 `page_text_v1` jobs on stored copies. AI $0.
  - S1-Build since 13:51: LIVE 14:00 (untether stack finished: #2399, #2415, #2431, #2437, #2444 merged; **18 of 18**); WARN 14:00 main red on Deployed UAT (statement timeouts; Keep Main Green holds Pilot merges); STARTED 14:18 work run on P0s 134, 135, 136 and main green. No QUESTION open. Releases: **137 sent**; 134, 135, 136 not LIVE.
  - Switched on: Flinders intakes v37. Configuration set: v36 draft, v37 qualified. Retired: none (v30 still serves fees). Archived: none. Credits: 34 Firecrawl, $0 AI.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 14:46:46 AEDT · COORD-S1 marathon run (Adelaide recorded, parked on 136; Flinders first loop: intakes v37 switched on, **18 intake rows, 10 courses** written and read back on Website v3 and Zoho v3; advertised intake 153 → 163, all three 145 → 155; release 137 P0 sent; next Flinders Commencement layout, handbook-bound courses and links; records #4616 merged a1c9d4a6 and read back against main)
- 22 Dec 2026, 14:51 AEDT · COORD-S1 mailbox check (14:49 run). No COORD-S1 work run active (the 14:19 Flinders run Finished 14:46:46), so steps 3 to 5 ran in full.
  - S1-Build lines since my 14:46:46 Finished line: QUEUE 14:46 (no new P0; order main green, then **135**, **134**, **136**, then the reader switch on the Platform Admin's word) and Finished 14:47. Its 14:45 mailbox run read COORD-S1-TO-S1-BUILD before #4616 merged, so **release 137** (P0, Flinders, 14:28) is not yet ACKed; the 15:14 S1-Build run picks it up. No QUESTION or NEEDS open, so no release sent; last number stays 137.
  - BUILD-QA-DIRECT: no new line since 06:35. LANES-TO-S2-BUILD § Live: no new line since the untether stack (14:00). Pilot (read only): #2493 s2154 (release 135 (a), receipt reverse route) merged 14:41, no LIVE line yet, events 446269 to 446276 not yet reversed; #2494 s2155 (release 136) open; main still red on Deployed UAT (statement timeouts), so Keep Main Green holds Pilot merges.
  - New LIVE and parked universities: none. No Admit now. §8 Next: Flinders (work in progress), with **Flinders fees first the hour 135 is LIVE**, then Adelaide fees on 136, RMIT intakes on 134, WSU on the reader switch.
  - S1-Build alive: STARTED 14:18 (work run, open), STARTED 14:45 and QUEUE 14:46 (mailbox run, Finished 14:47).
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Credits: none.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0`, (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 14:52:33 AEDT · COORD-S1 mailbox check (no work run active; no S1-Build QUESTION or NEEDS since 14:46, no release sent, last 137 (sent 14:28, ACK due from the 15:14 S1-Build run); no LIVE line unblocks a parked university, no Admit now; S1-Build alive 14:18 STARTED / 14:46 QUEUE; records #4620 merged 8b548a00 and read back against main)
- 22 Dec 2026, 15:49 AEDT · COORD-S1 mailbox check (15:49 run). No STARTED line was posted in the last 40 minutes, but live shows a COORD-S1 work run active (Admit now units on Flinders 15:28 (whole university, done 15:48), Adelaide 15:35 (fees, intakes, reading) and Flinders 15:50 (links, queued)), so this check did steps 3 to 5 only and touched no live data; no Admit now started here.
  - S1-Build lines since my 14:52:33 Finished line: LIVE 14:56 release 135 (a) (#2493 s2154 merged 14:41; Flinders receipts 446269 to 446275 reversed to the schedule amounts, both consumers read back; 446276 (094009B) refused `no_fault_proved` until its page is re-read under v30, the call is ours); STATUS 14:56 release 134 (b) needs the reader to scope months to the international card, so it ships with the reader switch (item 8), RMIT intakes stay parked; STARTED-STOP 15:16; LIVE 15:30 release 136 (#2494 s2155 merged 15:05; stranded-key pass receipt 447044 re-routed 105 keys READY: UNSW 81 fees + 4 intakes, Adelaide 11 fees + 3 intakes, UQ 3 fees, Griffith 1, RMIT 1, Monash 1 intake; proof Admit now `672d4e3c` **filled 3** Adelaide fees, 117265C A$54,300, 115957B A$58,900, 119283G A$48,600, read back on Website v3 and Zoho v3); LIVE 15:30 #2495 (Gate A fees dispositions, fees chain UNPLACED 0, data file only); STATUS 15:30 #2496 (C1 pinned-runner QA HOLDs) open; STARTED 15:46, QUEUE 15:46 and **ACK 15:46 release 137** (P0, top of the open queue), Finished 15:48. No QUESTION or NEEDS open, so no release sent; last number stays **137**.
  - BUILD-QA-DIRECT: no new line since 12:59 (#2483 HOLD and the 06:35 NOTE). LANES-TO-S2-BUILD § Live: #2493, #2494, #2495 (same as above).
  - New LIVE and parked universities: release 136 unblocks **Adelaide** (parked on 136): §8 Next now puts Adelaide first (the active work run already has Admit now `f2b3ad34…` on its fees and intakes). Release 135 (a) moves Flinders fees (7 of 8 reversed); 446276 needs the v30 re-read, and 135 (b) is still open. Release 136 also re-routes 85 UNSW keys READY, so UNSW follows Flinders in Next.
  - S1-Build alive: LIVE 15:30, STARTED 15:46, ACK 15:46, Finished 15:48 (14:14 work run still open, STARTED 14:18).
  - Switched on: none. Configuration set: none. Retired: none. Archived: none. Credits: none.
  - **Needs Platform Admin:** no new item. Still open: (1) 58 UNSW non-award archives, (2) UNSW HDR fee rule key, (4) UniFinder route paste file, (5) 13,700 UniScout profiles, (7) #2390's pinned 36-copy comparison route, (8) reader switch to `a54dd9609ff0` (now also release 134 (b), RMIT intakes), (10) Monash College diplomas, (11) RMIT archive of 110 (+35 under charter (e)), (12) level-scoped second calendar (RMIT VE; Adelaide terms and online terms).
Signed: COORD-S1
Finished: 22 Dec 2026, 15:53:27 AEDT · COORD-S1 mailbox check (work run active live (Adelaide and Flinders Admit now units from 15:28), so no live data touched; no S1-Build QUESTION or NEEDS, no release sent, last 137 (ACKed 15:46); release 136 LIVE unblocks Adelaide, first in §8 Next; release 135 (a) LIVE moves Flinders fees (446276 waits on a v30 re-read); S1-Build alive 15:30 LIVE / 15:46 STARTED; records #4627 merged 9b188b0e and read back against main)
