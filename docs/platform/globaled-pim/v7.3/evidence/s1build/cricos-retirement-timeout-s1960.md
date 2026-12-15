# Engine-CRICOSRetirementTimeout (s1960): fix and verification

Authority: **PC-V74-20261215-06** (Platform Admin decision relayed by SS-Programme-Control, 15 Dec 2026 15:06 AEDT: "Approve PR and governed deployment after checks…"). *Correction 16:45 (PC-V74-20261215-09 item 2): an earlier version of this record cited a 13:33 direction as the authority; that attribution is withdrawn. The applied migration is not rewritten.* Run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a`, 1,041 courses, 487 providers. Status: **built and rehearsed; not deployed**. No course has been retired; the plan is still held.

## Why both approvals failed

| Cause | Measured (live, rolled back) |
|---|---|
| The approval ran the whole retirement inside the signed-in request, which has an 8-second limit | The 1,041-course work cannot fit in 8 s |
| One step inside the retirement was pathologically slow: the course "sync priority" trigger compared old and new rows with a pair join. Its plan was made for the routine's earlier small statements and reused for the 22,114-course verification update | Over 4 minutes in that one statement (probe stopped at 240 s, context: `sync_priority_enqueue_v1` line 11, finish line 69); the first full rehearsal ran past 15 minutes |
| Every other step | Under 6 s each (snapshots 5.9 s and 2.4 s, course update 3.2 s, registrations 3.5 s, verification update 16.4 s when the trigger plan is right) |

## The fix (Pilot branch `engine-cricos-retirement-async`, commit `2c8622950`)

Migration `20261217170100_cf247_s1960_cricos_retirement_async.sql` (md5 `a09d1e4e6b2c59d858c720385365acbc`):

1. **Approval only records the decision.** The Approve retirement button keeps the same checks (signed-in Platform Admin, rank 6, reason of 5+ characters). It also now refuses an older held plan when a newer plan exists for the source (the 17 November plan can never be approved), and refuses a second approval while one is approved or processing. It returns at once.
2. **Background worker** (`layer1-departures-worker`, each minute, catalogued): marks the approval processing, then runs the unchanged retirement routine on the next minute. The routine runs all or nothing, keeping the before and after consumer snapshots, the retirement rows, registrations, provider departures and search refresh. The worker then records the outcome as applied, or as failed with the error, with the plan back to held and nothing retired. Each change is in the audit events.
3. **Time limits:** the job's own transaction uses the setting `layer1.departures_apply_timeout_ms` (default 10 minutes). No global, role or database time-out is changed.
4. **Sync trigger:** the `catalogue.courses` comparison groups old and new rows by id (one pass) instead of the pair join. It enqueues the same rows: on the local copy, a verify-only update enqueued 0 rows, a no-op update 0, and 7 real changes 7, the same as the original. The other branches are unchanged.
5. **Admin screen** (Layer 1 Register › Departures): shows approved, processing (refreshes every 15 s), applied (retired / reactivated / providers to review) and failed (the error, plus Approve again).

## Verification

| Check | Result |
|---|---|
| Local disposable copy: tests T1–T9 and F1–F4 (`s1960-local-tests.sql`) | Pass: no-session, short-reason, older-plan and double approval refused; approval returns without retiring; processing then applied; idempotent re-run; a time-out mid-apply leaves 0 retired, the plan held, the approval failed, and re-approval allowed |
| Live rolled-back end-to-end rehearsal (migration plus approval plus two worker ticks, full workload), dry-run run 49453524202 | **Applied in 55.4 s.** 1,041 retired; course-ID md5 `5c38b798eea9ba5872beed672842a3bc` (matches); 1,041 retirement rows; 11 providers to review; reactivated 0; 17 Nov plan still held; all rolled back |
| Same rehearsal before the trigger fix (run 49448996462) | Failed cleanly at the 900 s cap: 0 retired, plan back to held, approval failed: this is the failure path proven on live |
| Exact committed migration, live rolled-back dry run (run 49454125374) | Passed and rolled back (md5 `a09d1e4e`) |
| Specs: `s1960` (6), plus s32, s42, s57, s120, s557, s810, s980 | 37 passed; frontend build passed; pre-flight passed; UI map unchanged |

## Not done, and why

- No Pilot pull request, no deployment and no retirement: awaiting the Platform Admin's word.
- Throwaway rehearsal branches `engine-cricos-retirement-async-probe2`, `-probe3` and `-probe5` could not be deleted from this session (the proxy refuses branch deletion), and their names are not swept automatically. They hold rehearsal files only and should be deleted.

## Release update, 15 Dec 2026 ~16:20 AEDT (under PC-V74-20261215-06)

- **Pilot PR:** [#2261](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2261), head `cac2e3633`.
- **Added since the rehearsal:**
  - The approval records the course set (count and md5).
  - Before applying, the worker refuses with `SUPERSEDED` (a newer plan for the source) or `TARGET_CHANGED` (the course set moved). The plan goes back to held with nothing retired.
  - Local tests G1 and G2 pass.
- **Final live rolled-back end-to-end rehearsal** (run 49467391027): the approval was recorded in **128 ms**, against the 8 s request limit, and its md5 matched `5c38b798…`. The apply took **42.7 s**: 1,041 retired, 11 providers to review, 17 Nov plan held. All rolled back.
- **Worker justification:**
  - The rollup dispatchers run every due target in one tick, and group B already reaches its 120 s limit, so a roughly 45–55 s all-or-nothing apply would delay or exhaust it.
  - One dedicated job: active jobs 22 → 23 (cap 140).
  - Limit: `layer1.departures_apply_timeout_ms`, transaction-local to that job.
- **Rollback:** `docs/paste/PASTE-S1960-CRICOS-RETIREMENT-ROLLBACK.sql` (md5 `36fc467d…`), verified on a disposable copy with s1960 applied.
- **Full-run state, read-only at 15:58 AEDT:**
  - Plan `93dd62bd`: held; 1,041 to retire.
  - Retirement rows 0; audit events for the run 0; queue status held.
  - No approvals table yet (not deployed); active locks on target courses 0.
  - Live migration head `20261217160000`.
  - The 15:05 timeout left no trace, as expected.

## Open items after deployment (PC-V74-20261215-09 item 2)

- **Rule 0 item 7 gap:** "cricos" is written as a literal scheme in `security.layer1_departure_targets_v1`. It mirrors `security.layer1_plan_finish_v1`, which has the same literal. This needs a separately named PR; none is opened now.
- **Sync trigger:** S1-Build returns the comparable ordinary-hour enqueue result (sync priority events per closed hour, before and after s1960) after 18:00 AEDT.
