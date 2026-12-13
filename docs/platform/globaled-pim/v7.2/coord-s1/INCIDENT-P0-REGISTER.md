# P0 incident register: scheduler recovery and OD3 delivery (single record)

**Owner of this register:** COORD-S1. **Engineering owner:** S1-Build (sole integration owner). **Reports to:** the Platform Admin.
**Opened:** 13 Dec 2026 11:35 AEDT. **Assignment:** Platform Admin via SS-Programme-Control, 12:21 ("P0 — operational recovery, scheduler monitoring and OD3 delivery across all 53 providers").
**Status: OPEN.** It does not close on successful ticks alone (see Acceptance).

Last updated: **13 Dec 13:42 AEDT** (read live, read-only).

## Fixed facts

**The pause**
- `university-evidence-steps` was paused by the Platform Admin at **12:12:39** (Settings › Engine control, audit event 226440).
- The main scheduler is still active. The target's priority stays 5, and no other setting changed.
- It is **not** to be resumed without the Platform Admin's approval. Its return needs a separate safe-resumption recommendation backed by bounded test results.

**Scope:** all 53 catalogue providers (45 universities and 8 university colleges), each by its own provider ID. They are not merged by parent brand.

**OD3 means** an active official course link, an active international 2027 fee with an amount, and an active dated 2027 intake. International eligibility is checked separately.
- Swinburne 063365E has all three but is flagged closed to international students. It is excluded until authoritative evidence and the admission process establish otherwise.

**Excluded from post-pause acceptance:** the lane A run that started at 12:12:00, before the pause.

## Workstreams

| | Workstream | Owner | Status 13:42 | Next action |
|---|---|---|---|---|
| A | Main scheduler stability (lane A, cron `rollup-scheduler`) | S1-Build (engine); COORD-S1 monitors | **Not stable.** Since the pause: 51 completed runs, 9 failed (12:14, 12:33, 12:47, 12:53, 13:00, 13:08, 13:19, 13:29, 13:38), **all nine in `d74-c23-receipts`**. Longest streak 6; 1 in a row at 13:40. **C23 is due every 10 minutes and fails almost every time it gets to run, so 15 in a row cannot happen until C23 is bounded or its batch setting is lowered.** Ticks run about 100 s by design (`rollup.tick_budget_seconds` 100, `rollup.tick_finish_by_seconds` 110). **Watch:** s1940 added four lane A targets. `page-cricos-index` used 20 s a run while filling (12:40 to 12:46) and 0 s since it caught up (12:49); no failure came from the new targets | S1-Build: dispatcher guard (C2, not built: needs approval by name) and timeout-aware estimation. Platform Admin: acceptance decision (below) |
| B | C23 receipt recovery (target `d74-c23-receipts`, every 10 min) | S1-Build | **0 receipts ever recorded** (13:42: still 0; failed again 13:08, 13:19, 13:29 and 13:38). 745 eligible batches outstanding, 6,947 row receipts. Failed at 12:14, 12:33, 12:47, 12:53 and 13:00. The deepest function varies (`entry_label_levels_v1`, `entry_level_map_v1`, `website_v2_course`) because each run is cut off wherever its readback has reached; the target is the same every time. **It is now the only cause of lane A failures.** `d74.c23_batches_per_run` = 1,000, so one run tries every batch. Each row reads back through `intake_readback_v1` → `website_v3_course` → `entry_resolve_v1` → `entry_label_levels_v1`. The run is cancelled at 120 s and rolls back, so nothing ever commits. Cause of the 12:14 failure | S1-Build: bounded processing (small batches per run, commit per batch, time budget). Optional now, as configuration: the Platform Admin lowers `d74.c23_batches_per_run` in Settings |
| C | Moved-page recovery (`page_moved`) | S1-Build | **508 queued (+6 since 13:30: new records arriving while the class is held at batch size 0).** No progress since 10 Dec 21:26; never produced a candidate (0 of 294). **Fix live 12:3x (s1940, Pilot #2237, head 20261216225000):** own target `brain-page-moved`, `brain.page_moved.batch_size` = 0; proof v2 reads a stored CRICOS index (`pipeline.page_cricos_index`): **93,359 rows at 12:53, caught up** (index runs 0 s since 12:49), so step 1 is done. `brain-roadblocks` (12:39, 2.0 s, succeeded) does not call the moved-page path (`brain_tick_v1` has no reference); `page-moved-daily` does not call the proof either (S1-Build C3) | Step 1 done 12:49. Step 4: Platform Admin raises `brain.page_moved.batch_size` 0 → 5 after S1-Build posts measured runs |
| D | Missing-calendar recovery (`calendar_missing`) | S1-Build | 44 queued, 1 solved (unchanged). Own target `brain-calendar-missing` live, batch size 0 (rehearsal: 20 records in 0.43 s) | Step 2: Platform Admin raises `brain.calendar_missing.batch_size` 0 → 20 after S1-Build's step 1 line (index caught up 12:49; S1-Build to post its measured line) |
| E | Incomplete-mapping recovery (`mapping_incomplete`) | S1-Build | 64 queued (unchanged). Own target `brain-mapping-incomplete` live, batch size 0 (rehearsal: 20 in 0.22 s) | Step 3: Platform Admin raises `brain.mapping_incomplete.batch_size` 0 → 20 after step 2 is measured |
| F | OD3 canonical delivery, 53 providers | S1-Build (admission through existing routes); COORD-S1 measures | Eligible all three: **4,855** (+2 at 13:18: UniSC 084896D and CSU 117609F fees admitted, both courses now complete). One field missing: **2,775** (fee 1,545, intake 1,225, link 5) | S1-Build starts OD3 after s1939 (complete 13:18); work the cohorts in rank order (below) |
| G | Consumer readback and publication | S1-Build | Not verified. C23 is the readback record and has recorded nothing | Follows B |
| H | Acquisition and processing spend (since Melbourne midnight) | COORD-S1 reports | Firecrawl 6,997 credits (264 in the hour 12:00 to 13:00). AI ledger $0.00 recorded today. Container spend: no source found yet, not measured | No new spend authority. Avoid blind captures and unchanged retries |

## Lane A runs since the pause

Exception figures: 15-minute and 60-minute failures, average and p95 time, the failing target and function, and the oldest deferred work are added at each checkpoint.

| Start | Result | Time | Failing target → function |
|---|---|---:|---|
| 12:14 | failed | 120.0 s | `d74-c23-receipts` → `d74_c23_record_v1` → `d74_batch_c23_v1` → `intake_readback_v1` → `website_v3_course` → `entry_resolve_v1` → `entry_label_levels_v1` |
| 12:16 | succeeded | 101.3 s | |
| 12:17 | succeeded | 102.4 s | |
| 12:19 to 12:31 | 8 succeeded | 100.2 to 112.8 s | |
| 12:33 | failed | 120.0 s | `d74-c23-receipts` → `d74_c23_record_v1` (C23 again) |
| 12:35 to 12:46 | 6 succeeded | 99.0 to 109.2 s | |
| 12:47 | failed | 120.0 s | `d74-c23-receipts` → `d74_c23_record_v1` → … → `entry_level_map_v1` (C23) |
| 12:49, 12:51 | succeeded | 110.5 s, 104.4 s | |
| 12:53 | failed | 120.0 s | `d74-c23-receipts` (readback reached `website_v2_course`) |
| 12:55 to 12:58 | 3 succeeded | 76.6 to 101.8 s | |
| 13:00 | failed | 120.0 s | `d74-c23-receipts` (readback reached `website_v2_course`) |
| 13:02 to 13:06 | 4 succeeded | 83.0 to 111.2 s | |
| 13:08 | failed | 120.0 s | `d74-c23-receipts` (C23, sixth) |
| 13:10 to 13:17 | 6 succeeded | 64.8 to 100.3 s | |
| 13:19 | failed | 120.0 s | `d74-c23-receipts` (C23, seventh) |
| 13:21 to 13:28 | 5 succeeded | 101.2 to 113.1 s | |
| 13:29 | failed | 120.0 s | C23 (eighth) |
| 13:31 to 13:36 | 4 succeeded | 87.3 to 102.2 s | |
| 13:38 | failed | 120.0 s | C23 (ninth) |
| 13:40 | succeeded | 98.7 s | |

Deferred in the last 15 minutes (oldest due first): `layer2-onboarding-snapshot` (due 11:53), `mapping-requalify-reads` (12:07), `stats-15m` (12:16), `mapping-carry-forward` (12:17), `d74-descriptions` and `d74-course-monitor-recheck` (12:22), `layer1-next-due-roll` and `native-l3-entry-pdf` (12:23).

Before the pause, 11:55 to 12:10: four failures in `page_moved_proof_v1`.

## OD3 one-field cohorts (international-eligible, 53 providers), ranked

Query: `2026-12-13/OD3-ONE-FIELD-COHORTS.sql`. Each course is counted once, in its highest-ranked bucket.

| Bucket (Platform Admin's ranking) | Fee missing | Intake missing | Link missing | Total |
|---|---:|---:|---:|---:|
| 1 Stored evidence ready: the latest reading of the stored page has the 2027 value | 53 | 65 | 0 | **118** |
| 2 Extracted, needs verification: held on a value check (year unproved or in conflict, level band, validator, AUD quote) | 22 | 40 | 0 | **62** |
| 3 Official fee schedule or approved 2027 calendar available (intakes include `RULE_B_APPROVED_CALENDAR_REQUIRED`) | 254 | 1,033 | 0 | **1,287** |
| 4 Configuration: the reader found nothing, no buildable view, or the view fails on the host | 740 | 58 | 5 | **803** |
| 5 Acquisition: no stored page, or the capture failed its vet | 231 | 27 | 0 | **258** |
| 6 Evidenced absence (absent on page / no page) | 247 | 2 | 0 | **249** |
| **Total** | **1,547** | **1,225** | **5** | **2,777** |

**Notes:**
- University colleges: 143 fee-missing courses. Bucket 4: 39 (Moore 5, ACAP 21, NIDA 9 and others). Bucket 6: 104 (Alphacrucis 67, Excelsia 37).
- Bucket 3 for intakes means a 2027 calendar is approved for the university. Rule B still needs the course page to print the month or session; it is not a guaranteed fill.
- **Bucket 1 and 2 leaders:**
  - fees: Newcastle 17, Sydney 14, UQ 8 + 1, Curtin 6, Adelaide 10 (verify), ANU 1 + 6, SCU 4;
  - intakes: JCU 37, Flinders 20, ACU 14 (verify), Sydney 9 (verify), RMIT 4 + 8.
- **Bucket 3 leaders:**
  - fees: CQU 71, Sydney 38, Swinburne 33, VU 21, Federation 16, WSU 15, Flinders 12;
  - intakes: Melbourne 241, Flinders 135, UWA 129, RMIT 110, UTS 52, La Trobe 50, Griffith 50.
- **Bucket 4 leaders:** UNSW fees 394 (2026 only; see the Firecrawl audit), Bond 110 (fee panel needs JavaScript to load), Torrens 110, Canberra 37, UTS 25, Murdoch 21.
- **Bucket 5 leaders:** ECU 133 (no stored page), Macquarie 17 (capture vet).

## Acceptance (Platform Admin, 12:21): the incident stays OPEN until all hold

| Criterion | Status 12:27 |
|---|---|
| 15 consecutive successful scheduler runs | 1 (13:40); blocked by C23 (see A) |
| Average run time below 60 s | 105.2 s, by settings. **Decision needed** (below) |
| No statement timeouts in the acceptance window | 9 since the pause (all C23) |
| C23 receipts committing | 0 |
| Outstanding verification backlog falling | Not yet measured against a baseline. Baseline is this register's bucket 2 (62) and stuck proof claims (17) |
| No regression in existing data | Not yet checked; checked hourly |
| Consumer readback verified | No |
| Two unattended result-bearing cycles | No |

## Hourly delivery table, 12:00 to 13:00 (read 13:05)

Previous = the 12:27 baseline. Gross additions and withdrawals are not split: the catalogue keeps no per-hour history for these counts, so only the net is shown.

| Metric | Previous | Current | Delta | Remaining | Owner |
|---|---:|---:|---:|---:|---|
| Eligible OD3 completions, AU (open to international) | 4,873 | 4,873 | 0 | 20,758 of 25,631 | S1-Build / lanes |
| Eligible OD3 completions, 53 providers | 4,853 | 4,853 | 0 | 7,212 of 12,065 | S1-Build (OD3) |
| Universities (45) | 4,824 | 4,824 | 0 | 6,961 of 11,785 | S1-Build (OD3) |
| University colleges (8) | 29 | 29 | 0 | 251 of 280 | S1-Build (OD3) |
| Official links (53, eligible courses) | n/a | 9,094 | n/a | 2,971 | S1-Build (OD3-L) |
| International 2027 fees (53, eligible) | n/a | 6,207 | n/a | 5,858 | S1-Build (OD3-F) |
| Dated 2027 intakes (53, eligible) | n/a | 6,411 | n/a | 5,654 | S1-Build (OD3-I) |
| Courses missing one field (53) | 2,777 | 2,777 | 0 | fee 1,547, intake 1,225, link 5 | S1-Build (OD3) |
| C23 receipts committed | 0 | 0 | 0 | 745 batches | S1-Build |
| C23 outstanding batches | 744 | 745 | +1 | 745 | S1-Build |
| Moved pages (queued) | 502 | 502 | 0 | 502 | S1-Build / Platform Admin step 4 |
| Missing calendars (queued) | 44 | 44 | 0 | 44 | Platform Admin step 2 |
| Incomplete mappings (queued) | 64 | 64 | 0 | 64 | Platform Admin step 3 |
| Lane A failures since the pause | 1 | 5 | +4 | all C23 | S1-Build (C23) / Platform Admin (decision 2) |
| Lane A average run time | ~102 s | 105.2 s | +3 s | target < 60 s | Platform Admin (decision 1) |
| Firecrawl spend (credits, since Melbourne midnight) | 6,753 | 6,910 | +157 | no new authority | COORD-S1 reports |
| AI spend (ledger, today) | $0.00 | $0.00 | 0 | | |

One-field cohort buckets (13:05, unchanged from 12:27): ready from stored page 118; needs verification 62; fee list or calendar 1,287; configuration 803; acquisition 258; evidenced absence 249.

## Decisions for the Platform Admin

| # | Decision | Since |
|---|---|---|
| 1 | **"Average below 60 s" against the 10 Dec settings.** Lane A ticks are built to run up to 100 to 110 s (`rollup.tick_budget_seconds` 100, `rollup.tick_finish_by_seconds` 110, both at their maximum). Either keep them and measure "no target over 60 s and no failed tick", or lower both, which defers more admission work each minute | 12:28 |
| 2 | **C23 immediate relief (configuration):** lower `d74.c23_batches_per_run` from 1,000 so a run finishes inside its time, while S1-Build builds bounded processing. A Settings change in your session, with a reason | 12:27 |
| 3 | **Dispatcher guard (C2) approval by name in S1-Build's chat.** The rest of P0 (s1940) is released under your 11:43 approval; C2 was not built | 12:28 |

## Other exceptions at 12:27

- **Stuck proof claims (over 30 min):** none at 13:42 (UNE cleared).
- **s1939 released** (Pilot #2238, merged 13:01:50 under the Platform Admin's 11:43 approval; head 20261216230000; `gap_controller_tick_v2` and `pipeline.gap_read_receipts` live). Both unattended gap controller runs passed (13:06, 12 s; 13:16, 5 s; 0 errors): **release complete 13:18**.
- **Data, hour 12:00 to 13:00:** D74 writes 1 (English supersede); bulk admission receipts 0; reader-container fees 0. No new course reached all three.
- **Auto-wave:** 12:37 run relayed at 12:46 (on time).
- **Approved by the Platform Admin at 12:16, after P0:** Engine-FirecrawlRequestControl (S1-Build design in its mailbox 12:18). It asks COORD-S1's hourly task to label its captures `auto_wave` once released.

## Links

- S1-Build's P0 design, COORD-S1 review: `2026-12-13/P0-DESIGN-REVIEW.md`
- Firecrawl capture audit: `2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md`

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
- 13:42 · Checkpoint: page_moved queue grew 502 → 508; no data written since 13:18; UNE claims cleared; no new S1-Build line since 13:18.
