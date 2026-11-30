# Supabase resource optimisation: measured assessment and change-driven plan

**Owner:** S1-Build (integration and release). **Requested by:** Platform Admin, 30 Nov 2026 09:16 AEDT, under globalED PIM v7.0.
**Status:** Release 1 (s1395) in release; Phases 2 to 4 planned below. **Compute size:** unchanged. No legitimate processing reduced.

## Executive summary

The database is busy because many background steps re-check everything on every run, even when nothing has changed. They do not process more data than they need to. About 4.3 CPU cores' worth of scheduled database time runs every 24 hours. Most of it goes to repeated scans that find no new work (5 to 6 % of runs do) or to rewriting rows that did not change.

The fix is change-driven processing:

- A step that found no work waits until one of its inputs changes. A recheck time is the safety net.
- A writer only writes rows whose content moves.

The first release (s1395) applies this to the three worst offenders that need no consumer-facing trade-off. Every later phase reuses the same gate and the same no-op write rule, not a new scheduler, queue or engine.

## Observed position

The Platform Admin reported: CPU 88 %, disk 82 %, RAM 60 %, database 8.96 GB.

**Measured (pg_stat_statements since 10 Aug 2026)**

| Measure | Value |
|---|---|
| Database execution time | 189,644 minutes |
| Shared blocks read | 31.4 TB |
| Blocks dirtied | 932.6 GB |
| Temporary files written | 3.16 TB |
| WAL | 705.8 GB |

**Measured (cron, 24 h to 30 Nov 09:20 AEDT):** about 6,190 minutes of scheduled job time, roughly 4.3 cores busy on average.

### Where the time goes (24 h, cron.job_run_details)

| Job | Schedule | Runs | DB minutes | Share | What it achieves |
|---|---|---|---|---|---|
| rollup-scheduler | each minute | 1,439 | 898 | 14.5 % | Screen and count snapshots. Data Delivery 347 min (each minute, 14.7 s), course field readiness 154 min, course coverage build 98 min |
| website-sync-check | each minute | 1,440 | 559 | 9.0 % | Rebuilds about 870,000 website item payloads a day to find 103 changed courses |
| coverage-ai-match-prepare | every 2 min | 719 | 473 | 7.6 % | 275 rows prepared; 42 of 719 runs found anything |
| fee-reader | each minute (works every 2) | 1,440 | 468 | 7.6 % | 10 pages queued, 1 fee page added |
| scholarship-ai-extract | each minute | 1,440 | 276 | 4.5 % | Lease settle and fire |
| zoho-sync-check | each minute | 1,440 | 264 | 4.3 % | Full Zoho pass about every 32 min; 454 items changed |
| admission-rule-runner a/b/c | each minute | 4,320 | 409 | 6.6 % | Rule admissions |
| coverage-lane-dispatch a/b/c | each minute | 4,320 | 283 | 4.6 % | Lane dispatch |

### Write amplification and temporary disk

| Object | Finding |
|---|---|
| `search.course_documents` | 9.3 M updates on 34,370 rows since July. In 24 h, 14,964 rows were rewritten for 40 real changes. The cause is the scholarship course attribute sync (every 15 min and a daily full pass) calling the scoped search writer, which rewrote every row it was given. Each rewrite recomputes the tsvector, rewrites TOAST and indexes, and enqueues portal search and embedding work. 5 of 96 sync runs failed (one deadlock with another search writer, plus time-outs inserting embedding jobs). |
| `pipeline.course_attribute_coverage` | 537 M inserts and 41 M deletes on 530 k rows. The coverage build deletes and re-inserts about 800 courses every 2 minutes, so every course is rewritten about 16 times a day, changed or not (about 4.2 M row writes a day). |
| `pipeline.course_coverage_totals` | 94 M inserts and 94 M deletes on 56 k rows (full rebuilds). |
| `pipeline.firecrawl_target_cache` | 83 M updates on 1,164 rows: every row is upserted each minute (mark and sweep on `refreshed_at`), 40 GB WAL. |
| Temporary disk | `platform_health_check_v1` 502 GB, `coverage_admission_gated_v1` 756 GB, `admission_rule_tick_v1` 185 GB, `rollup_tick_v1` 166 GB (cumulative since August). |

## Release 1 — s1395 (in release)

Migration `20261202000000_cf247_s1395_change_driven_gates.sql`.

**Changes**

1. **No-op search document writes stopped.** `search.refresh_course_enrichment_core_scoped_v1` writes a row only when one of these is true:
   - its enrichment hash changes;
   - its projection changes;
   - its base search text changes;
   - the same transaction has already written it.

   This is the unscoped writer's existing rule. Unchanged rows are not rewritten, so the trigger, TOAST, index and embedding work no longer follows a no-op. Nothing a reader sees changes.
2. **Shared change gate.** The gate is `pipeline.job_change_gates`, with `security.change_gate_skip_v1` and `security.change_gate_record_v1`. It is one small table and one rule, reused by every later phase.
   - A run that finds no work stores a fingerprint of its inputs.
   - Later runs skip while the fingerprint is unchanged and the recheck time has not passed.
   - A run that finds work keeps the full cadence.
3. **Gated steps.**
   - `coverage_ai_match_prepare_v1`: recheck 30 min (`ai_match.prepare_recheck_minutes`).
   - Part (b) of the fee reader's course page scan: recheck 30 min (`fees.course_pages_recheck_minutes`).

   Part (a) of the fee scan (requests from the course page) is never held. A master switch, `change_gate.on`, turns gating off.

**Rehearsed result (rolled-back live run)**

| Step | Before | After |
|---|---|---|
| AI match preparation | 24.7 s per run (0 prepared) | 0.34 s per skipped run |
| Fee course page scan | 9.46 s | 0.03 s per skipped run |
| Scoped search writer, 500 scholarship courses | 500 rows written | 0 written, 0 changed |

**Expected effect**

- AI match preparation: about 440 of 473 daily minutes saved.
- Fee reader: about 120 of 468 daily minutes saved.
- Search writer: about 14,900 no-op rewrites a day removed, along with their portal and embedding enqueue.

These are expected figures, not yet measured. They are measured after deployment: see Verification.

**Preserved**

- Every admission, security, hold and refresh control.
- The G3 consumer API (75 functions / 48 relations), the locks (7,588) and the active cron count. No new job or queue.

## Phases 2 to 4 (planned, in this order)

| Phase | Target | Change-driven approach (reuses) | Expected saving | Decision needed |
|---|---|---|---|---|
| 2a (s1399 in release) | `firecrawl_targets_refresh_v1` (83 M no-op updates, 40 GB WAL) | Diff upsert: write a row only when a field moves. Freshness moves to a single checked-at value that the three readers (`svc_fc_targets`, `admin_firecrawl_read`, `firecrawl_panel_refresh_v1`) read instead of the per-row `refreshed_at` | About 1,160 row writes a minute | None (readers checked first) |
| 2b | `course_coverage_build_v1` (`course_attribute_coverage` delete and re-insert) | Diff write: delete rows that went, insert new ones, update only changed values. Provider rotation keyed on a per-provider built-at, not on row timestamps | About 4 M row writes a day, plus WAL and autovacuum | None |
| 2c | rollup `data-delivery` (each minute) and `course-field-readiness` (every 4 min, 227 deferrals) | The same change gate on each measure's input tables (table counters), with the existing `data_delivery.refresh_minutes` as the recheck | 200 to 350 min a day | None |
| 2d | `scholarship-ai-extract`, `coverage-lane-dispatch` a/b/c, `admission-rule-runner` a/b/c | The change gate where the input is a queue (no queued work and no new rows means skip); rules unchanged | To be measured per job | None |
| 3 | `website-sync-check`, `zoho-sync-check` | These sweeps are the change detector for consumers, and only 25 of 103 website changes followed a search document change, so they cannot simply follow `course_documents`. Planned: a priority path for items whose inputs moved (search document, provider, logo, ranking, campus, Layer 4 block), plus the verification sweep at a slower pace | About 50 % of 823 min a day, with faster delivery for most changes | **Yes:** the slower verification pass lengthens the worst-case pickup for rare indirect changes (website about 63 min to about 126 min; Zoho about 32 min to about 64 min). Platform Admin to approve before release |
| 4 | Temporary disk: `platform_health_check_v1`, `coverage_admission_gated_v1`, `admission_rule_tick_v1` | Plan review (EXPLAIN ANALYSE) and targeted indexes or set-based rewrites; no setting increase (`work_mem`) without measurement | Temporary disk and I/O | None |
| — | External compute | Not justified yet. The waste is repeated work, not work that needs more power. Moving it would move the waste. Reconsider only for a measured CPU-bound, non-transactional step after Phases 2 to 4 (candidate: website and Zoho item building in the existing coverage-sweep worker) | — | — |

## Measures (before and after, per release)

For each gated or diffed step:

- DB minutes and runs per 24 h (`cron.job_run_details`);
- mean and total time, blocks read, temporary and WAL bytes (`pg_stat_statements` delta);
- rows written (`pg_stat_user_tables` delta);
- gate runs and skips (`pipeline.job_change_gates`);
- the step's real output: rows prepared, pages queued, documents changed.

Across the platform, in every release report:

- canonical delivery: fields admitted and published per 24 h;
- consumer latency: website and Zoho `seq_at` minus source change, and course document `updated_at` to website pickup.

A release that lowers real output is rolled back with `change_gate.on` = 0, or by reverting the diff.

## Verification (after the s1395 deploy)

- **24 h after deploy:**
  - coverage-ai-match-prepare and fee-reader minutes against the baseline above;
  - `job_change_gates` skips;
  - `course_documents` rows written per 24 h, against 14,964;
  - scholarship-course-attribute failures, against 5 of 96.
- **Unchanged outputs:** rows prepared, fee pages queued, course documents changed, and website and Zoho changes all hold at their baselines.

## Phase 2c: Firecrawl panel figures (s1408, 30 Nov 2026)

**Measured after s1399:**
- The target refresh writes 0 rows when nothing changes.
- `pipeline.firecrawl_target_cache` still took 1,086 updates every 5 minutes, about 313,000 a day, all from `security.firecrawl_panel_refresh_v1`.

**s1408:** the figures are written only when they change. The time each run checks them stays in `firecrawl_panel_figures.refreshed_at`, and "Figures as at" reads the later of the two times.

**Rehearsal:** 0 rows written per unchanged run.

**After deploy:** the 24-hour `n_tup_upd` on this table should fall to the provider figures that actually change.
