# P0 scheduler recovery: COORD-S1 review of S1-Build's design

COORD-S1 · 13 Dec 2026 12:28 AEDT · read-only on `fxcwkweaxjtknorudmwp`.

**Design reviewed:** S1-Build's P0 measurement and design, relayed by the Platform Admin at 12:17.
**Platform Admin's instruction (11:35):** pause only `university-evidence-steps` and keep everything else running. Do not reduce `brain.batch_size`. Remediate permanently against six points. Acceptance: 15 consecutive successful lane A runs, under 60 s, the backlogs falling, no regression.

## Verdict

**The design covers all six points, subject to the conditions in C1 to C6.**

One gap is outside the design: **lane A will not get under 60 s from this fix alone.** That is a decision for the Platform Admin (see "Acceptance decision" below).

| PA point | S1-Build design | Covered |
|---|---|---|
| 1 Isolate page_moved | One scheduler task per class; `university-evidence-steps` stays paused and is marked for retirement | Yes |
| 2 Own batch limits and time budgets | Per-class batch size and time budget as settings | Yes (C4) |
| 3 Optimise `page_moved_proof_v1` with stored evidence | Stored index of course codes printed per stored page; read only the pages that name the course; one call per step, not two | Yes (C4) |
| 4 One expensive record cannot roll back unrelated work | The run stops taking records when its budget is spent; slow records are put back | **Partly: needs C1 and C2** |
| 5 Preserve pending records | Records and attempt counts untouched | Yes |
| 6 Progressive re-enable | Batch sizes start at 0; index first, then calendars, mappings, moved pages, each after measured runs | Yes (C5) |

## Live facts since the pause (read 12:20)

**The pause**
- `university-evidence-steps` was paused at 12:12:39 by the Platform Admin's account.
- It has not run since.

**Lane A failures (120 s statement timeout)**

| Tick | Failed in | Note |
|---|---|---|
| 11:55, 12:01, 12:08, 12:10 | `page_moved_proof_v1` | All before the pause |
| **12:14** | **Target `d74-c23-receipts`: `d74_c23_record_v1` → `d74_batch_c23_v1` → `intake_readback_v1` → `website_v3_course` → `entry_resolve_v1` → `entry_label_levels_v1`** | **After the pause.** C23 tries up to `d74.c23_batches_per_run` = 1,000 batches in one run (744 outstanding, 0 receipts ever recorded). **Corrected 12:25:** first written as `course-coverage-build`, which in fact succeeded in 5.3 s; the Platform Admin's 12:21 report was right |

The 12:16 tick succeeded in 101 s.

**Lane A is about 100 s per tick by design**
- `rollup.tick_budget_seconds` is 100: no target starts after 100 s.
- `rollup.tick_finish_by_seconds` is 110: a target starts only if the tick so far plus that target's longest recent run fits.
- Both are at their range maximum, set by the Platform Admin on 10 Dec 19:20 ("all admission limits to their range maximum").
- Heaviest lane A targets in the last 30 minutes:

| Target | Average | Max |
|---|---:|---:|
| `d74-verified-fees-english` | 65 s | 83 s |
| `data-delivery` | 49 s | |
| `workflow-dispatch` | 26 s | 68 s |
| `d74-proof-chunks` | 22 s | |
| `course-field-readiness` | 20 s | |

## Conditions for the release

**C1. Per-record isolation (point 4).**
- Each record runs in its own subtransaction (an exception block), with a local time cap below the tick's remaining finish time.
- A record that hits the cap is rolled back on its own and put back to wait. The run keeps and commits the other records.
- A budget that only stops taking new records does not protect against one record that runs past 120 s by itself.

**C2. Dispatcher guard (point 4, at the tick level).**
- Today a target cancelled by the statement timeout cancels the whole lane A tick (12:14: `d74-c23-receipts`).
- C23 also needs bounded processing of its own: a few batches per run, committed per batch, inside a time budget.
- Generic fix:
  - the dispatcher sets each target's local statement timeout to the finish-by time minus the time already used;
  - it catches the cancel, records that target as timed out, and carries on with the tick.
- This is generic engine (dispatch) work, but it goes beyond the six points as written. **The Platform Admin's approval by name needs to include it.**

**C3. `page-moved-daily` (daily at 20:33, `security.page_moved_sweep_v1`).** Check whether it calls `page_moved_proof_v1`. If it does, put it under the new page_moved task's budget, or keep it paused with that task.

**C4. Governance in the same release.**
- G1: catalogue rows for each new target and for the index build.
- G2: settings with label, range, unit and `used_by` for each batch size, each time budget and the index batch.
- Housekeeping: `Replaces:` and `Retires:` lines, and `university-evidence-steps` marked retiring in `pipeline.component_register` with `replaced_by`.
- A `comment on table` for the index.
- The index is built from stored evidence only: $0, no Firecrawl, and no catalogue values in code.
- A spec with its `Guards:` line, and the test register regenerated.
- Admin documents in the same release.
- Active cron jobs stay 22 (the new targets are rollup rows, not cron jobs).

**C5. Batch sizes starting at 0** carry out the Platform Admin's point 6 (progressive re-enable). They are not an unrequested shadow period; say so in the PR.
- The Platform Admin switches each class on in Settings, with a reason.
- Each switch-on happens only after S1-Build posts the measured runs from the step before.

**C6. page_moved has never produced a result** (0 of 294 records reached a candidate page).
- After switch-on, report the candidates found per 100 records.
- If there are still none after its first full pass, propose retiring the class instead of keeping it running.

## Acceptance decision for the Platform Admin

"Lane A under 60 s" conflicts with the 10 Dec 19:20 settings, which let a tick run up to 100 to 110 s to admit more per minute. Choose one:

| Option | What it means | Trade-off |
|---|---|---|
| **A (recommended)** | Keep both settings. Accept when: 15 consecutive lane A ticks have no failure; no single target runs over 60 s; the three backlogs are falling; there is no regression. Include C2 in the P0 pull request | Admission throughput stays as set on 10 Dec |
| B | Lower `rollup.tick_budget_seconds` to 50 and `rollup.tick_finish_by_seconds` to 60, so each tick ends under 60 s | More targets deferred each minute, so the D74 writers and data delivery run less often |

## Next steps

1. **Platform Admin:** choose A or B, and give S1-Build approval by name for the P0 pull request, including C2 if option A.
2. **S1-Build:** build to the design plus C1 to C6. Rehearse rolled back, then release migration first, admin PR first.
3. **s1939:** S1-Build said it releases s1939 once the pause is in place. **The pause is in place (12:12:39).** The release still needs the Platform Admin's approval by name in S1-Build's chat.
4. **COORD-S1:** track lane A at every 10-minute scan: streak, run time, the failing target, and the three backlogs.
