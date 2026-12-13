# P0 incident register: scheduler recovery and OD3 delivery (single record)

**Owner of this register:** COORD-S1 (independent monitoring, coordination and acceptance). **Engineering owner:** S1-Build (sole integration owner). **Reports to:** the Platform Admin and SS-Programme-Control.
**Opened:** 13 Dec 2026 11:35 AEDT.
**Assignments:**
- Platform Admin via SS-Programme-Control, 12:21: P0 operational recovery, scheduler monitoring and OD3 delivery across all 53 providers.
- Consolidated direction, 13:48: [handover](https://github.com/msinghbs-ai/coursefinder-admin/blob/e0181a9bac17fb0383ab5e1604e6b99b1f559313/docs/platform/nz-enrichment-brief/2026-12-13-au-od3-coordination-handover.md).

**Status: OPEN.** It does not close on green scheduler ticks alone (see Acceptance).

Last updated: **13 Dec 16:03 AEDT** (read live, read-only; hourly checkpoint).

## Fixed facts

**The pause**
- `university-evidence-steps` was paused by the Platform Admin at **12:12:39** (Settings › Engine control, audit event 226440).
- It stays paused. Its return needs a separate safe-resumption recommendation backed by bounded test results.
- Staged activation authority, caps and safeguards stay as they are. No new cron or monitoring infrastructure.

**Scope:** all 53 catalogue providers (45 universities and 8 university colleges), each by its own provider ID. They are not merged by parent brand.

**OD3 means** an active official course link, an active international 2027 fee with an amount, and an active dated 2027 intake, for courses open to international students. Each field is measured on its own.
- Swinburne 063365E has all three but is flagged closed to international students, so it is excluded.
- Catalogue admission is not consumer publication. Projection, Website v3 and Zoho v3 results are kept separate.

**Acceptance window:** excludes the lane A run that started at 12:12:00, before the pause.

## Engineering scope (consolidated direction, 13:48)

| Scope | Owner | State at 14:07 |
|---|---|---|
| 1. Existing **Pilot #2165**: indexed course lookup (G3 speed-only change to `website_v2_course`) | S1-Build | **Released 14:05:35; Deployed UAT PASSED (14:07 run, `2e0c56e6`).** Live head `20261216231000`; hashes `179346ca` / `c2756290`. S1-Build measured (14:16): `website_v2_course` 1,254 → 67 ms; `zoho_v3_course` 1,169 → 177 ms; one 48-row fees C23 batch 60.7 → 13.8 s. Rehearsal 49058741126: 34 mixed identifiers identical. **Lane A C23 still failed at 14:08** (in `entry_label_levels_v1`, the entry path #2165 does not touch) |
| 2. One consolidated **Engine-C23-Recovery** PR: C2 dispatcher guard, bounded C23, checkpointing, timeout recovery, backlog clearance, regression protection | S1-Build | **MERGED 14:23:19 (Pilot #2239, s1941, migration `20261216232000`).** Live: `d74-c23-receipts` now in lane B, every 2 minutes (odd minutes), calls `security.c23_record_v2()`; runs 20.0 to 20.7 s, all succeeded since 14:23. New settings registered by the migration at 14:23: `d74.c23_budget_seconds` 20, `d74.c23_rows_per_run` 400, `rollup.timeout_margin_seconds` 10. **First C23 receipts 14:24.** **S1-Build 14:34: durability under cancellation and overlap shown live** (a cancelled call rolled back alone; earlier committed checks untouched; the next run resumed with 0 duplicates; a second runner returned busy). D74 build key `3ebbad94` unchanged |
| Named approvals for 1 and 2 in S1-Build's chat | Platform Admin | **Receipt CONFIRMED by S1-Build, 13:50** (mailbox line "NEW APPROVALS RECEIVED IN THIS CHAT": Approval 1, complete #2165 with a fresh slot and unchanged G3 scope; Approval 2, by name, Engine-C23-Recovery with the relay's 14 items) |
| Post-P0: Engine-FirecrawlRequestControl (approved 12:16) | S1-Build | Design posted 12:18; held until after P0 |

## Workstreams

| | Workstream | Owner | Status 14:07 | Next action |
|---|---|---|---|---|
| A | Main scheduler (lane A, cron `rollup-scheduler`) | S1-Build; COORD-S1 monitors | **15 in a row reached for the first time (14:17 to 14:40), then broken at 14:42** by `d74-verified-fees-english` (statement timeout in `d74_fields_tick_v1` → `d74_value_from_copy_v1`; the third non-C23 failure). Since the pause: 90 finished, 15 failed (12 C23, 3 other). **15:00 failed: `data-delivery` again** (`data_delivery_refresh_v1` → `pim_operations_v1` → `pim_consumer_fields_v1` → `pim_norm_v1`, statement timeout; fourth non-C23 failure, second in `data-delivery`). **Streak reached 23 (15:02 to 15:37), then broken at 15:39 by `data-delivery` again** (`pim_excluded_gaps_v1`, statement timeout: its third failure, 14:15, 15:00, 15:39, about every 40 minutes). **Streak 12 at 16:03 (15:41 to 15:58).** Earlier: streak 10 (14:44 to 14:58). Hour 14:00 to 15:00: 36 runs, 3 failed, average 97.7 s, still above 60 s. S1-Build (after 14:50): the s1941 guard defers a target whose estimate does not fit, but cannot stop one that overruns once started; a 60 s average needs that writer bounded (a `d74_` change, approval by name) or the protected tick settings | Engine-C23-Recovery (with C2), in build since 13:50 |
| B | C23 receipt recovery (`d74-c23-receipts`, lane B, every 2 min from 14:23) | S1-Build | **15:32 (`security.c23_progress_v1`): 706 batch receipts committed (435 passed, 271 failed); 48 never checked, 597 rows unchecked: the backlog clears within minutes.** By field: English 90/90, deadline 4/4, intakes 253/269, fees 88/111, official link 0/232. **All failures are check-side; 0 consumer gaps** (COORD-S1 15:18, confirmed by S1-Build 15:21): (1) fee and intake rows replaced since (all inactive now); (2) links: the check looks for refresh scope `official_link` while link writers record `links` (all 1,115 courses in the failing link batches have an acknowledged `links` revision). Both fixes need one new Pilot pull request: **decision 4, Engine-C23-Accuracy**, then the failed receipts are re-judged | Platform Admin (decision 4); S1-Build |
| C | Moved pages (`page_moved`) | S1-Build; Platform Admin step 4 | **513 queued at 15:45 (512 at 14:50; 499 at 11:36).** The class runs with batch size 0 (s1940). Index current (93,359 readings) | Step 4 (0 → 5) after steps 2 and 3 are measured |
| D | Missing calendars | Platform Admin step 2 | 44 queued, no change. Batch size 0 | **Step 2: `brain.calendar_missing.batch_size` 0 → 20** |
| E | Incomplete mappings | Platform Admin step 3 | 64 queued, no change. Batch size 0 | Step 3 (0 → 20) after step 2 is measured |
| F | OD3 delivery, 53 providers | S1-Build (existing service routes); COORD-S1 measures | 4,855 complete. +2 in the hour (UniSC 084896D and CSU 117609F fees, 13:18). No admission since 13:18 (none 14:07 to 14:21: D74 0, bulk 0). **Intakes: no D74 intake write since 07:56** (see escalations) | Stored-evidence candidates first (118, of which 65 intakes), then verification (62), links (5), schedules and calendars, configuration |
| G | Consumer readback and publication | S1-Build | Projection shows all three for 4,820 of 4,855 complete courses. Missing in the projection: tuition 4, link 8, dated intake 31. `publication_status`: 4,853 `unpublished`, 2 `published`. Website and Zoho HTTP responses not verified. C23 (the readback record) has recorded nothing | Engine-C23-Recovery; six tuition exceptions (below) |
| H | Spend since Melbourne midnight | COORD-S1 reports | Firecrawl 7,080 credits. AI ledger US$0.00. Container: not measured (no source found) | No new spend authority |

## Lane A runs since the pause (summary)

| Window | Runs | Failed | Cause |
|---|---:|---:|---|
| 12:14 to 13:40 | 51 | 9 | All `d74-c23-receipts` |
| 13:41 | 1 | 1 | `d74-verified-fees-english` cut off at the 120 s limit (C2 case) |
| 13:43 to 13:50 | 5 | 0 | 92.1 to 103.8 s |
| 13:52 to 14:05 | 9 | 2 | 13:52 and 13:58 C23; 7 succeeded, 85.8 to 108.9 s |
| 14:07 to 14:19 | 7 | 2 | 14:08 C23 (after #2165); **14:15 `data-delivery` (`pim_refresh_v1`)** |
| 14:19 to 14:40 | 14 | 0 | All succeeded (C23 moved to lane B at 14:23); with 14:17, **15 in a row** |
| 14:42 to 14:45 | 3 | 1 | **14:42 `d74-verified-fees-english` cut off at 120 s** (C2 case); 14:44 and 14:45 succeeded |

Oldest deferred work at 14:07: `mapping-requalify-reads` (due 13:07), `course-field-readiness` (13:45), `d74-descriptions` (13:52).
**Stalled proof claims over 20 minutes: 34 at 16:03 (53 at 15:45, 60 at 15:32)**, all claimed 14:56 to 14:58 (attempt 1), just before the 15:00 `data-delivery` failure: English 30 (Deakin 8, VU 6, Adelaide 5, Flinders 4, RMIT 3, ACU 2, Swinburne 1, Sydney 1), fees 17 (CDU 8, Griffith 8, QUT 1), intakes 13 (Murdoch 8, UNE 4, Sydney 1). **Correction:** the 15:18 entry "stalled claims 0" was carried from 15:03, not measured.

## Delivery table, 53 providers, international-eligible courses (12,065)

Baseline is 12:27 (incident baseline; where not measured then, the first measurement is named). Previous is 15:03. Current is **16:03 (hourly)**. Net gain only: the catalogue keeps no per-hour history for these counts.

| Metric | Baseline | Previous (15:03) | Current (16:03) | Net gain in the hour | Remaining | Owner |
|---|---:|---:|---:|---:|---:|---|
| Official course links | 9,094 (13:05) | 9,094 | 9,094 | 0 | 2,971 | S1-Build (OD3-L) |
| 2027 international fees | 6,207 (13:05) | 6,209 | 6,209 | 0 | 5,856 | S1-Build (OD3-F) |
| Dated 2027 intakes | 6,411 (13:05) | 6,411 | 6,411 | 0 | 5,654 | S1-Build (OD3-I) |
| **All three fields complete** | 4,853 | 4,855 | **4,855** | **0** (+2 since baseline; none since 13:18) | 7,210 | S1-Build |
| … universities | 4,824 | 4,826 | 4,826 | 0 | 6,959 | S1-Build |
| … university colleges | 29 | 29 | 29 | 0 | 251 | S1-Build |
| Exactly one field missing | 2,777 | 2,775 | 2,775 | 0 | fee 1,545 · intake 1,225 · link 5 | S1-Build |
| Exactly two fields missing | 1,599 (13:28) | 1,599 | 1,599 | 0 | 1,599 | S1-Build |
| All three fields missing | 2,836 (13:28) | 2,836 | 2,836 | 0 | 2,836 | S1-Build |
| Projection shows all three | 4,820 (13:50) | 4,820 | 4,820 | 0 | 35 of the complete | S1-Build |
| Verified consumer-visible completions (Website v3 / Zoho v3 HTTP) | 0 | 0 | 0 | 0 | not yet tested | S1-Build |
| Held outcomes, incomplete fields (ledger, 2027) | fees 2,028 · intakes 1,857 (13:50) | same | same | 0 | n/a | S1-Build / UniFinder |
| Evidenced absence (absent on page / no page) | fees 567 / 7 · intakes 349 / 39 (13:50) | same | same | 0 | n/a | recorded outcomes |
| **C23 batches** (`security.c23_progress_v1`) | 0 of 745 | 271 checked (252 passed) | **763 checked: 469 passed, 294 failed (all check-side); 0 never checked** | +492 | 0 (cleared) | S1-Build; decision 4 |
| Lane A runs in the hour (15:00 to 16:00) | | 36 runs, 3 failed, longest streak 15, average 97.7 s | **37 runs, 2 failed (15:00, 15:39, both `data-delivery`); longest streak 23 (15:02 to 15:37); now 12 (15:41 to 15:58); average 95.7 s** | 1 fewer failure | | S1-Build; decision 2 |
| Queues page_moved / calendar_missing / mapping_incomplete | 499 / 45 / 64 (11:36) | 512 / 44 / 64 | 513 / 44 / 64 | +1 / 0 / 0 | all | Platform Admin steps; S1-Build |
| Stalled proof claims (over 20 min) | | 0 | 34 (peak 60 at 15:32; claimed 14:56 to 14:58) | +34 | 34 | S1-Build |
| Firecrawl credits (today) | 6,753 | 7,281 | 7,598 | +317 spent | no new authority | COORD-S1 reports |
| AI spend (ledger, today) | US$0.00 | US$0.00 | US$0.00 | 0 | | |
| Container spend | not measured | not measured | not measured | | | |

**The hour in one line:** C23 caught up and lane A held 23 runs in a row, but **no OD3 value was added for the second hour running** (D74 wrote only 7 course URL re-points; the bulk route found everything it offered already filled). Delivery is now the gap: see `2026-12-13/END-TO-END-REVIEW.md` and the five decisions.

**One-field cohort, ranked by readiness** (`2026-12-13/OD3-ONE-FIELD-COHORTS.sql`, last run 13:05; the two 13:18 fees came out of bucket 3):

| Bucket | Fee | Intake | Link | Total |
|---|---:|---:|---:|---:|
| 1 Ready from stored page | 53 | 65 | 0 | 118 |
| 2 Read, needs verification | 22 | 40 | 0 | 62 |
| 3 Fee list or approved 2027 calendar | 252 | 1,033 | 0 | 1,285 |
| 4 Configuration | 740 | 58 | 5 | 803 |
| 5 Acquisition or capture vet | 231 | 27 | 0 | 258 |
| 6 Evidenced absence | 247 | 2 | 0 | 249 |

**Bucket leaders:**
- bucket 1 and 2 fees: Newcastle 17, Sydney 14, UQ 8 + 1, Curtin 6, Adelaide 10 (verify);
- bucket 1 and 2 intakes: JCU 37, Flinders 20, ACU 14 (verify), Sydney 9 (verify);
- bucket 3: CQU fees 71, Melbourne intakes 241;
- bucket 4: UNSW fees 394 (2026 only), Bond 110, Torrens 110;
- bucket 5: ECU 133.

## Six tuition projection exceptions (verified 13:50)

For all six, the catalogue holds a provider fee, but the search projection shows **no provider tuition** (`has_provider_current_tuition` false). Consumers therefore read the main tuition from the regulatory record. The cause is the same in each case: **the fee row's source has no `provider_current_tuition` gate** in `search.enrichment_source_gates`. There are 480 such gates for other sources.

| Course | Catalogue provider fee (2027) | Regulatory total in the projection | Source and gate | All three | Path or hold |
|---|---|---|---|---|---|
| CSU 117609F Bachelor of Engineering (Honours) | A$39,440 annual (13:17) | A$152,000 total (shown as about A$38,000 a year) | 562e80c1: no gates at all | Yes | Hold `PROJECTION_SOURCE_NOT_GATED` until a tuition gate is decided for this source |
| CSU 0101014 Bachelor of Agriculture | A$39,040 annual (10 Dec) | A$111,120 total | 562e80c1: no gates | No | As above |
| CSU 109133D Master of Agriculture | A$38,400 annual (10 Dec) | A$55,560 total | 562e80c1: no gates | No | As above |
| UniSC 084896D Diploma in General Studies | A$21,000 annual (13:17) | A$21,000 total | 76de61b3: no gates | Yes | As above |
| UQ College 110742B Standard Foundation Program | A$36,280 **total** | A$36,280 total | a3d0ae48: gated for English, link and intake only | Yes | As above. A total is never shown as an annual amount |
| UQ College 110743A Accelerated Foundation Program | A$24,940 **total** | A$24,940 total | a3d0ae48: same | Yes | As above |

- The authorised path is a source-gate decision (configuration, no pull request) after a source eligibility check. A missing gate alone does not mean a gate is warranted.
- Fee history (superseded rows) was not re-read here. SS-PC recorded the CSU 117609F history at 13:28.
- **S1-Build trace, 14:18:** 562e80c1 is `provider_fee_schedule` csu_intl_2027_oncampus and 76de61b3 is usc_intl_2027, each the university's own official 2027 list on its own domain, holding exactly these 3 and 1 fees; both fall under D42 (Platform Admin 4 Dec 2026 18:30, source gate by type for the university's own official 2027 fee list), as do the nine existing D42 gate rows. a3d0ae48 is a course-page coverage sweep with TOTAL amounts: not covered by D42, held. S1-Build's insert of the two D42 gate rows was **refused by its session's permission check** and not retried. After the gates, the 4 courses are republished with `security.gdam_publish_v1` and Website v3 / Zoho v3 read back.

## Acceptance (unchanged): the incident stays OPEN until all hold

| Criterion | Status 13:50 |
|---|---|
| 15 consecutive successful scheduler runs | **Met twice: 15 (14:17 to 14:40) and 23 (15:02 to 15:37).** Breaks at 14:42 (writer), 15:00 and 15:39 (`data-delivery`). To count, it must hold with the other criteria |
| Average run time below 60 s | 97.7 s in the hour to 15:00 (ticks fill `rollup.tick_budget_seconds` 100 by design) |
| No statement timeouts in the window | 17 since the pause (12 C23, 2 `d74-verified-fees-english`, 3 `data-delivery`) |
| C23 checks committing | **Backlog cleared: 763 checked at 16:03, 0 never checked.** 469 passed, 294 failed, all check-side (S1-Build 15:46: official link 245 scope only; fees 23 and intakes 18 replaced rows; 0 active rows not showing). Correcting them needs Engine-C23-Accuracy (decision 4) |
| Verification backlog falling | **C23 yes: cleared** (745 → 4 unchecked, now only new batches); moved pages no (513, rising while held at batch size 0) |
| No regression in existing data | No regression seen (no withdrawals recorded) |
| Consumers verified | No |
| Two unattended result-bearing cycles | No |

## Platform Admin decisions: one consolidated list

**Already granted (not asked again):**
- the pause (12:12:39);
- P0 s1940 (11:43, released);
- s1939 release (11:43, released 13:18);
- the UniSC and CSU fee rows (11:43, admitted 13:18);
- Engine-FirecrawlRequestControl (12:16, after P0);
- #2165 and Engine-C23-Recovery (relay pasted into S1-Build's chat 13:47; receipt confirmed 13:50).

**Outstanding:**

| # | Decision | Where |
|---|---|---|
| 1 | **Step 2:** `brain.calendar_missing.batch_size` 0 → 20, with a reason (steps 3 and 4 follow after measured runs) | Settings › Pipeline settings |
| 2 | **Lane A run time and overruns:** (a) tick settings, one-hour trial of `rollup.tick_budget_seconds` 50 and `rollup.tick_finish_by_seconds` 55, reviewed on deferred-target counts and writer admissions; and (b) **`data-delivery` now overruns about every 40 minutes** (14:15, 15:00, 15:39, in its `pim_*` refresh functions), and `d74-verified-fees-english` twice. The s1941 guard cannot stop a target that overruns after starting (S1-Build, measured). Lower tick settings alone will not stop these two; they need bounding (engine change, approval by name) or moving out of lane A (a target setting). Hour 15:00 to 16:00: 37 runs, 2 failed, average 95.7 s | Settings; S1-Build for options |
| 3 | **Tuition source gates (D42):** add `(courses, provider_current_tuition, approved, D42 + schedule key)` rows for **562e80c1-1801-4f7b-9463-ab619055e768** (CSU csu_intl_2027_oncampus) and **76de61b3-59ac-4b8f-9c54-02a21298ec83** (UniSC usc_intl_2027), then republish the 4 courses. **a3d0ae48 (UQ College) stays held**: a course-page sweep with totals, outside D42; a separate source decision only if wanted | Source gates (configuration); S1-Build's write was refused by its permission check, so it needs the Platform Admin's session or the Platform Admin's written approval in that chat |
| 4 | **Engine-C23-Accuracy** (S1-Build's line, verbatim): "Approve by name Engine-C23-Accuracy: C23 records a row no longer active as superseded (with the row that replaced it), and checks link refreshes under scope links." Then build, rehearse rolled back, release, re-judge the failed receipts. COORD-S1 view: needed for C23 to report true pass rates; no data changes | Platform Admin, by name, in S1-Build's chat |
| 5 | **QUT shared CRICOS** (S1-Build's line, verbatim): "QUT prints one CRICOS on both single-degree and double-degree (Bachelor plus Master) pages with different 2027 fees, and no configuration key picks the exact-title page; hold these fees in Layer 4, or approve a generic rule that a CRICOS shared by pages with different values is decided by the exact title." Affects 096577J and 096565B now (active values are the double-degree fees, A$41,400 and A$43,700). COORD-S1 view: the generic exact-title tie-break matches GOLD2's order (CRICOS, then own code, then exact title) and stops the flip-flop everywhere; until decided, the values keep flipping | Platform Admin |

## Other open items carried from the earlier register (not P0)

These were open on the 12 Dec register (now [`2026-12-12/WAVE-REGISTER.md`](2026-12-12/WAVE-REGISTER.md)). They are carried here so there is one list. No decision is asked for them until they are re-measured.

| Item | Since | Next |
|---|---|---|
| **Fee flip-flop, still alternating:** QUT 096577J A$41,600 ↔ A$41,400 and 096565B A$42,800 ↔ A$43,700 (2027 international annual). Rows created 12 Dec 03:31, 12 Dec 16:25/16:49, 13 Dec 07:47, **13 Dec 14:33** (D74 supersede; now 41,400 and 43,700 active). **Cause (S1-Build 15:21, correcting 14:57):** QUT prints the Bachelor's CRICOS on its double-degree (Bachelor plus Master) pages too, with different fees; both pages prove the course by CRICOS and the latest reading wins. 096577J single A$41,600 / double A$41,400 (active); 096565B single A$42,800 / double A$43,700 (active). No mapping key picks the exact-title page. SAE, 9 courses (not re-measured) | 12 Dec | **Blocked: decision 5.** Side finding (S1-Build): the s1940 CRICOS index pattern misses a code printed on the line after "CRICOS code" (QUT's layout); affects only page_moved proofs (batch size 0); for the next approved engine change |
| ANU non-award fees and mis-dated 2026 rows; RMIT "total" wording; UTas 0100808; CDU IELTS gaps; UNSW add_missing_term | 12 to 13 Dec | OD3 queue (S1-Build), configuration only |
| Capture routing for Melbourne, La Trobe and Monash; provider-specific paid pause | 12 to 13 Dec | Engine-FirecrawlRequestControl, after P0 |

## Escalations (recurrent failure, unchanged backlog, unproductive retry)

| Issue | Cause | Owner | Corrective action | Evidence of recovery |
|---|---|---|---|---|
| C23 fails almost every run (9 of 10 failures) | Unbounded batch selection (1,000) and a per-row consumer readback; each run is cut off at 120 s and rolls back | S1-Build | Engine-C23-Recovery | First recorded and passed C23 checks; outstanding batches falling every hour |
| Targets cut off at the tick limit: writer (13:41, 14:42); **`data-delivery` three times (14:15, 15:00, 15:39), now the main recurring lane A failure** | `d74-verified-fees-english` alone averages 59.7 s (max 69 s, S1-Build 14:34) and can still start late in a 100 s tick. #2239 added `rollup.timeout_margin_seconds` 10, yet the 14:42 run was cut off at 120 s | S1-Build (explain whether C2 dispatcher protection in #2239 should have prevented 14:42); Platform Admin (protected tick settings) | S1-Build: one line on C2's behaviour at 14:42. S1-Build says bounding this writer is outside current approvals; the alternative is the tick settings (decision 2b) | No statement timeout in 15 consecutive runs |
| Moved-page queue rising (499 → 508) | New records arrive while the class is held at batch size 0 | Platform Admin (staged steps), S1-Build | Steps 2 to 4 | Queue falling per hour |
| **Intakes: no admission since 07:56** (14:08). The intake writer (`d74-verified-intakes`) succeeds every 2 minutes (25 to 37 s). In the last 6 hours it made no write: 3,712 rows `FIELD_ALREADY_FILLED`, 538 `TARGET_YEAR_UNPROVED`, 453 `OFFICIAL_COURSE_BINDING_MISSING`, 94 `RULE_B_APPROVED_CALENDAR_REQUIRED`. Today: 47 inserts and 18 supersedes, all before 08:00 (31 courses newly dated in the 07:00 hour). | The writer's picks are mostly courses whose intake is already filled, so its time goes on re-confirming rather than filling. The intake-only cohort (1,225) is not reached: 1,033 of it waits on an approved-calendar route, and the calendar class is held at batch size 0 | S1-Build (OD3-I; candidate selection is generic engine, so a finding only, not a new PR without approval); Platform Admin (step 2) | (1) S1-Build processes the 65 stored-evidence intake candidates (JCU 37, Flinders 20 and others) through existing routes now; (2) step 2 `brain.calendar_missing.batch_size` 0 → 20; (3) S1-Build measures why filled courses dominate the intake picks and reports | Dated 2027 intakes above 6,411; ledger `new` intake outcomes each hour |
| **Bulk route re-offers unbound rows** (hour to 14:07: Murdoch 12 held `BULK_NOT_BOUND_OFFICIAL_PAGE`, 12 refused as duplicates, 12 same; **14:20 to 14:36: no Murdoch rows, but UTas 43 held `BULK_NOT_BOUND_OFFICIAL_PAGE`**, plus Sydney 1 same) | The candidates are not bound to Murdoch's official course pages, and they are offered again each pass | S1-Build (bulk route); UniFinder configuration for Murdoch's course binding | Stop re-offering unbound rows until the binding changes; bind Murdoch's courses through the existing re-find route | No Murdoch refusals in the next hour |
| **Proof claims stalled after lane A failures** (15 at 14:36; peak 23 at 14:21) | Claims taken just before a run that is cut off at 120 s | S1-Build (Engine-C23-Recovery: safe recovery of interrupted work) | Interrupted claims released or retried automatically | Stalled claims over 30 minutes at 0 |
| #2165 idle since 9 Dec with automerge on (closed 14:05: released) | Stopped on the then-red main; now stale | S1-Build | Refresh slot, guards and baseline; one release | Live hashes change; comparison repeated |

## Links

- File index (GitHub is the primary record from 14:00): [`README.md`](README.md); standing rules: [`MANDATE.md`](MANDATE.md); mailboxes: [`mailbox/`](mailbox/)
- S1-Build's P0 design, COORD-S1 review: `2026-12-13/P0-DESIGN-REVIEW.md`
- Firecrawl capture audit: `2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md`
- One-field cohort query: `2026-12-13/OD3-ONE-FIELD-COHORTS.sql`

## Log

- 12:12:39 · `university-evidence-steps` paused by the Platform Admin (event 226440).
- 12:14 · Lane A failed in C23 readback (`entry_label_levels_v1`). COORD-S1 at first attributed it to `course-coverage-build`; corrected 12:25 from the full error context.
- 12:21 · Assignment received; register opened with workstreams A to H.
- 12:27 · Cohorts ranked; C23 figures confirmed live (744 batches, 6,947 rows, 0 receipts).
- 12:3x · S1-Build released P0 s1940 (Pilot #2237, admin #1970) under the 11:43 approval after COORD-S1's 12:28 confirmation. C1, C3 to C6 met; C2 not built. Read back live 12:41: head 20261216225000, step md5 f7fe3c3b as rehearsed, class batch sizes 0.
- 12:33 · Lane A failed again in C23.
- 12:41 · Checkpoint: 2 in a row; C23 still 0 receipts.
- 12:44 · S1-Build posted s1940 LIVE (every check passed, including the live dry run).
- 12:47 · Lane A failed a third time in C23.
- 12:49 · CRICOS index caught up (93,359 readings): P0 step 1 complete.
- 12:53 · Checkpoint: 2 in a row; C23 still 0; RMIT stuck claims cleared.
- 12:53, 13:00 · Lane A failed in C23 (fourth and fifth).
- 12:54 · S1-Build: P0 step 1 measured done; step 2 is the Platform Admin's. S1-Build attributed 12:33 and 12:47 to other targets; corrected by COORD-S1 at 13:05 from the stacks (all C23).
- 13:01 · s1939 released (Pilot #2238).
- 13:05 · Hourly table: no net OD3 movement in the hour.
- 13:08 · Lane A failed in C23 (sixth).
- 13:18 · s1939 release complete (two unattended checks passed). OD3-F: UniSC 084896D A$21,000 and CSU 117609F A$39,440 admitted for 2027 through `svc_fee_schedule_apply_verified_v1` (receipts 227417 and 227418, published), under the Platform Admin's 11:43 admission authority; both courses now have all three (+2). Lane A at 5 successes in a row. Bulk route 12 fee receipts, all same.
- 13:19 · Lane A failed in C23 (seventh); streak ended at 6. Finding: with C23 unchanged, the 15-run acceptance cannot be met.
- 13:30 · Checkpoint: 5 in a row again; no data written since 13:18; UNE intakes 2 proof claims stuck since 12:54; gap controller 13:26 succeeded (20 s, v2).
- 13:29, 13:38 · Lane A failed in C23 (eighth and ninth).
- 13:41 · Lane A failed in `d74-verified-fees-english` (first non-C23 failure since the pause; C2 case).
- 13:42 · Checkpoint: page_moved queue grew 502 → 508; no data written since 13:18; UNE claims cleared; no new S1-Build line since 13:18.
- 13:48 · Consolidated direction received (SS-Programme-Control handover e0181a9). Register restructured: engineering scope, delivery table (baseline, previous, current), six exceptions verified, one decision list, escalations.
- 13:50 · C23 reconciled with SS-PC: 745 batches (744 done plus 1 stopped), 6,948 receipts, 0 recorded, 0 passed. #2165 confirmed not in production.
- 13:50 · S1-Build: named approvals for #2165 and Engine-C23-Recovery received in its chat; plan started; measured relief `d74.c23_batches_per_run` 1,000 → 3 put to the Platform Admin. S1-Build's 13:18 database read-back of the two new fees: Website (`website_v2_course`) provider_current 2027 annual 21,000 and 39,440; Zoho (`zoho_edge_course_lookup_v1`) per_year 21,000 and 39,440. The search projection still shows no provider tuition for them (source gates, see the six exceptions).
- 13:51 · Auto-wave 13:37 relayed (on time).
- 13:52 · Lane A failed in C23 (eleventh failure since the pause).
- 14:05:35 · Pilot #2165 merged (`2e0c56e6`) and deployed: live head `20261216231000`; `website_v2_course` hashes now `179346ca` and `c2756290`. Deployed UAT running at 14:07.
- 14:07 · Hourly: no net OD3 change since 13:50; +2 complete since the 12:27 baseline. Lane A failed in C23 at 13:52 and 13:58 (12 failures since the pause: 11 C23, 1 writer). 17 proof claims stalled from 13:33 to 13:36. The bulk route repeated 12 Murdoch fee rows (held, then refused as duplicates). No setting changed.
- 14:08 · Intakes stalled: no D74 intake write since 07:56; the writer re-confirms filled courses (3,712 of about 4,800 picks in 6 h). Dated 2027 intakes 6,411 of 12,065 (53%), unchanged since 13:05. Escalated to S1-Build and the Platform Admin.
- 14:05 · Platform Admin 14:00: GitHub admin repository is the primary file store. Added the folder index (`README.md`), `MANDATE.md` (moved and updated), `mailbox/` (COORD-S1 to S1-Build lines; S1-Build asked to export its own mailbox byte for byte), and the superseded 12 Dec register. The project docs are mirrors from now on.
- 14:21 · Exceptions: #2165 Deployed UAT passed (14:07 run); S1-Build measured `website_v2_course` 1,254 → 67 ms. Lane A still failed in C23 at 14:08 (entry path) and, for the second non-C23 time, in `data-delivery` at 14:15 (`pim_refresh_v1`). Engine-C23-Recovery opened as Pilot #2239 (s1941). Stalled proof claims 17 → 23. Six exceptions traced by S1-Build: CSU and UniSC sources fall under D42; its gate insert was refused; decision 3 narrowed to two D42 gate rows, UQ College held. No data admitted 14:07 to 14:21; no setting changed; queues unchanged (508 / 44 / 64).
- 14:23:19 · Engine-C23-Recovery (Pilot #2239, s1941) merged; C23 moved to lane B every 2 minutes; three settings registered by the migration.
- 14:36 · Exceptions: first C23 receipts at 14:24 (68 by 14:36; 67 passed; the 1 failure is a check fault on since-superseded CSU intake rows). Lane A: 9 successes in a row (14:17 to 14:31), stalled claims 23 → 15. D74 superseded two QUT fees at 14:33, the fourth alternation of the QUT flip-flop (raised to S1-Build). Bulk route: UTas 43 held unbound (Murdoch repeats stopped). No new course complete; no intake write; queues unchanged (508 / 44 / 64).
- 14:34 · S1-Build: #2239 live read-back; durability and overlap shown live; lane A heaviest target `d74-verified-fees-english` averages 59.7 s. OD3 priority 1 recount: most stored candidates already held by D74 with a reason (JCU 37 intakes need the approved 2027 calendar; Newcastle 17 fees year or view unproved); Flinders 20 and RMIT 4 intakes and about 10 Sydney fees not judged yet.
- 14:40 · Lane A reached 15 successful runs in a row for the first time (14:17 to 14:40).
- 14:42 · Lane A failed in `d74-verified-fees-english` (statement timeout; third non-C23 failure since the pause).
- 14:45 · D74 re-pointed 12 ACU course URLs (`catalogue.courses`; official link count unchanged) and superseded one Swinburne fee (108357G, A$42,600 active). No course newly complete.
- 14:50 · C23: 139 batches committed (130 passed), 609 to go, about 4 hours (COORD-S1's 14:36 estimate of 17 hours corrected). Stalled claims 6. Moved-page queue 512.
- ~14:55 · S1-Build: s1941 guard defers late targets but cannot stop an overrun; QUT flip-flop cause found (double-degree pages bound to single courses), fixing by configuration; D42 gate write still blocked; byte-for-byte mailbox export to GitHub not possible from its session (explained in the GitHub file).
- 15:03 · Hourly: no OD3 value added in the hour (4,855 complete, unchanged since 13:18). C23 271 of 749 batches checked (252 passed), about 2 h to clear. Lane A 36 runs, 3 failed, longest streak 15, now 10, average 97.7 s. Stalled claims 0. Moved pages 512. Firecrawl 7,281 today; AI US$0. Decision 2(a) withdrawn.
- 15:00 · Lane A failed in `data-delivery` (`pim_norm_v1`, statement timeout; fourth non-C23 failure). Streak 10 ended.
- 15:18 · C23 515 committed (362 passed, 153 failed), 238 never checked. COORD-S1 classified all 153 failures as check-side: 30 fee and intake batches fail only on rows superseded since (150 rows, all inactive); 123 official-link batches fail only on a missing refresh revision while the consumer read-back passes. Raised to S1-Build. No data admitted; bulk route 89 rows all same; QUT still double-degree values; stalled claims 0; queues unchanged (512 / 44 / 64); no setting changed.
- 14:57, 15:21 · S1-Build began writing its mailbox in GitHub (`mailbox/S1-BUILD-TO-COORD-S1.md`, admin #1991 and #1994; the earlier history stays in the project doc). 15:21: C23 failures all check-side (confirmed); Engine-C23-Accuracy put to the Platform Admin; QUT corrected and blocked (decision 5); OD3 counts 0.
- 15:32 · Lane A 17 successes in a row (15:02 to 15:27). C23 706 committed, 48 never checked. Stalled claims 60 (claimed 14:56 to 14:58); the 15:18 figure 0 was carried, not measured. No data admitted (D74 wrote 7 course URL re-points; bulk route 60 same, 3 held). Queues unchanged (512 / 44 / 64). No setting changed.
- 15:39 · Lane A failed in `data-delivery` (`pim_excluded_gaps_v1`), its third timeout (about every 40 minutes); streak ended at 23 (15:02 to 15:37).
- 15:45 · C23 backlog cleared: 755 committed (469 passed, 286 failed, all check-side), 4 new batches waiting. Stalled claims 53. Moved pages 513. No data admitted (bulk 52 same, 1 held); QUT unchanged; no setting changed; no new S1-Build line since 15:21.
- 15:46 · S1-Build: C23 failures still all check-side (0 consumer gaps); OD3 priority 2 measured (62): RMIT, Adelaide and Sydney intakes correctly held (month or period with no year printed); **ACU 14 intakes are a reader configuration fault** (label and value on separate lines joined into a quote not on the page); Adelaide, ANU, Deakin and Macquarie fees (year conflict, 18) next. OD3 counts 0.
- 16:03 · Hourly: no OD3 value added for the second hour running (4,855 complete). C23 backlog cleared (763 checked; 469 passed; 294 failed, all check-side). Lane A 37 runs, 2 failed (`data-delivery` 15:00, 15:39), longest streak 23, now 12, average 95.7 s. Stalled claims 34. Moved pages 513. Firecrawl 7,598 today; AI US$0. COORD-S1 answered S1-Build: S1-Build drafts the ACU intake pattern fix.
