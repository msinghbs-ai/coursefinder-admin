# StudySearch Programme Control handover

Open [the latest copy on main](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md) whenever a chat fills up. For a replacement ChatGPT chat, paste the first block. For a replacement Claude chat, use its [role-specific block](#claude-restarts). No transcript or upload is needed.

## Resume Programme Control

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: SS-Programme-Control
REQUIRED AGENT: ChatGPT
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume StudySearch Programme Control after a chat change.
RETURN RESPONSE TO: Platform Admin

Read these on GitHub main in order, using the GitHub connector.
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md

Follow the restart steps and Master Plan §3b. Read and reply through the correct files in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox. Check current PRs, evidence and existing schedules before continuing the next authorised action. Use telemetry and logs only, no SQL. Preserve owners, holds and approvals. Update the same handover on material changes. Report what changed, what is blocked and who acts next.

Standing Platform Admin mandate PC-V73-20261214-06. Read the current mailbox README section "Approval requests and mailbox timing" every engagement. For a decision, lead with the system, full owner/repository, linked PR or proposed name, owner and exact action. State purpose, live effect, risk, evidence and rollback. Recommend a choice first, then alternatives and consequences. Separate development, merge, deployment and runtime authority. For a service action state "No PR required" when applicable. For an already authorised action state "No action needed" and verify the result. Compare scheduled times with actual reads, main SHAs and merge times. Use Australian English.
```

## Current checkpoint

<!-- PC-CHECKPOINT:START -->
## Current checkpoint — 16 Dec 2026, 03:21:58 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 03:14:39 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 04:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 03:21:58 AEDT**. Source cut-off: Admin main [ef5e9b504](https://github.com/msinghbs-ai/coursefinder-admin/commit/ef5e9b5047f31a4be074688665be5376642e3992); Pilot main [8c01f29b6](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec); signed-in Feedback register A:H modified **16 Dec 2026, 02:27:57 AEDT**.

### What changed since 02:44

1. **Slot 1 is now actually live on both reader routes; release and gain remain distinct.** S1-Build [#2892](https://github.com/msinghbs-ai/coursefinder-admin/pull/2892) reports reader-container deployment [run 49581751561](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49581751561) succeeded on released Pilot main `8c01f29b6` with `rotate_keys=no`; Programme Control independently verified the run's `deploy` job concluded success. Live owner read-back reports worker version `e116c049-27c5-4359-9249-0deba884abd6`, reader build `8c01f29b6f4d`, first new-build results at 02:54:16 and the prior in-flight item finishing normally at 02:52:58. Engine migration `20261217170300`, build drift 0 and the retained build key remain as previously read back. Release Currentness [run 49585851856](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49585851856) was **actually run** and its `deployed-release-currentness` job independently verifies success. This classifies #2266 as merged and deployed on both routes; no retained coverage or admission gain is inferred.

2. **The first bounded A3 wave ran; it is preparation, not admission.** S1-Build and COORD-S1 report **26 keys** re-prepared with `MAPPING_STALE_REPREPARED`, within the existing 100-per-run / 200-requeue bounds and using stored evidence with $0 Firecrawl. `d74-promote` remains off. This is the stale-mapping cohort, not a replay of 37,366 pages. The reported +24 READY intakes are now fully attributed: **all 24 are paused Curtin**, queued by one exact changed-page recheck across five courses, with **0 attempts**; `engine_pick_ok_v1(Curtin)=false`. They prove queued work under a pause, not a pause breach, receipt, admission or gain.

3. **Isolation is demonstrated and COORD has cleared the existing ordered save sequence; no save had run at cut-off.** S1-Build [#2903](https://github.com/msinghbs-ai/coursefinder-admin/pull/2903) reports the active-module digest gate passed active versions and rejected changed older module blocks for Central Queensland, Charles Sturt, Flinders and La Trobe. An older job whose module block is byte-equivalent to active passes by design. COORD-S1 [#2907](https://github.com/msinghbs-ai/coursefinder-admin/pull/2907) cleared the existing delegation-03 order: `english.tests` after QA accepts staged stored-page rows; date-role rows after released-code T06; fee notice rows; Sydney G0; then Curtin v32 while Curtin stays paused and before any un-pause its READY keys are invalidated. Every save still needs S1-Build as named operator, its stated gate and read-back; a failed read-back stops the sequence. Programme Control adds no authority.

4. **The next Pilot release candidate moved and is not accepted.** [Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) is a draft on branch `engine-v74-reader-normalisation`, base `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`, exact head **`3002dabea27e5c45fc3cc49aa7f5e952592c1431`**. Its last change is reported as a speed-only typed-record optimisation: a synthetic 2 MB / 300-date case fell from 10.8 s to 0.4 s and 136,000 generated readings were identical. At the source cut-off, security, type-check and frontend jobs were green, but **Provider description isolated acceptance remained in progress** and the non-deferral manual Test evidence [run 49586159675](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49586159675) had five of six shards green with shard 1/6 still running. S3-Release-QA had not yet published an exact-`3002dabea` verdict. Earlier T06 11/11 evidence was on `b5c87040d` and does not substitute for exact-head acceptance. Status: proposed and tested in part; not QA-accepted, merged, deployed or released.

5. **Feedback pace remains below target and is independently reconciled.** The signed-in register A:H contains 827 rows: **201 Verified closed, 16 Retired, 35 Held and 575 active-open** (168 In progress, 32 Partially implemented, 3 Implemented, 4 Planned, 65 Decided/in build, 295 Not started, 8 Retest required). The routed 53 IDs are **6 verified, 2 held and 45 open**; no tracking ID is missing. Feedback-Closure reports **0 closures in 02:00–03:00**, cumulative six for the sprint; T01–T20 remain 0/20 integrated. These are register states, not release gains.

6. **Protected decisions and unknowns remain.** Curtin stays paused with zero receipts; all 21 F7 candidates stay held under #2761; #2268 CardFeeYearParity remains a PR-only draft at `50854bd3e`; WriterSupersession is not cleared; current same-scope AU priority gains/losses, proof-to-commit distribution and consumer parity after deployment are unknown because no comparable authorised snapshot was produced this pass. The bounded page-derived export decision remains open; Build-Validate has not demonstrated the required governed stored-page access. The isolated S2-Admission-Shadow outbox adds only the 19:40 ownership/publication record for the approved `62b8306` work, reports no deployment or live effect and has no timer. A quiet lane is not evidence of an engine outage. No new P0 is evidenced.

### Ownership, next action and cursor

- **S3-Release-QA:** review exact #2267 head `3002dabea` only after the full non-deferral run completes; publish PASS/HOLD with mapped cases. No older-head verdict carries forward.
- **S1-Build:** do not release #2267 before exact-head QA PASS; continue bounded A3/D read-backs and preserve Curtin, inactive-course and `d74-promote` guards.
- **COORD-S1:** retain claim ownership, reconcile staged-save operators and record the next actual run rather than requested cadence.
- **Feedback-Closure:** remains the sole register writer; close only independent QA PASS IDs and retain tracking-ID evidence.
- **Platform Admin:** the bounded page-derived export decision remains outstanding; no approval is inferred.
- **Programme Control cursor:** Admin `ef5e9b5047f31a4be074688665be5376642e3992`; Pilot main `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`; #2267 `3002dabea27e5c45fc3cc49aa7f5e952592c1431`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; S2-Admission-Shadow direct outbox blob `cb5b7cdb08008453cae0988dc4b475c0537316b9`; Feedback register modified 02:27:57 AEDT. Records branch `pc/v741-programme-control-20261216-0322`, base `bfb68fcb73218797a484c253f3770d9a68fd9731`, PR [Admin #2908](https://github.com/msinghbs-ai/coursefinder-admin/pull/2908).

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S1-Feedback-Closure and the staged configuration owners  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: hold #2267 at exact head `3002dabea` until full CI and independent QA; preserve Curtin/F7/promotion guards; record actual staged-save runs and independently verified feedback closures.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 04:16:00 AEDT.

Finished: 16 Dec 2026, 03:21:58 AEDT
<!-- PC-CHECKPOINT:END -->

## Standing approval and timing mandate

[Decision format and schedule](globaled-pim/v7.2/coord-s1/mailbox/README.md#approval-requests-and-mailbox-timing) · PC-V73-20261214-06. Check S1 and S2 at each pass, distinguish intended cadence from confirmed starts and preserve the existing Programme Control task. The [msinghbs-ai/coursefinder-admin #2200 decision](https://github.com/msinghbs-ai/coursefinder-admin/pull/2200) records written approval to implement and deploy Engine-ValidatorBatchBound and UI-AdmissionDiagnosticsCohort under release controls. Neither approval grants a separate production admission call. Southern Cross Batch 19 remains held. No Pilot PR is required to invoke an existing service. A row limit alone cannot guarantee four particular course identities.

## Restart steps

1. **Verify fresh state.** Start with the [operating model](AGENT-OPERATING-MODEL.md), [current state](../CURRENT-STATE.md), [Quick Start](nz-enrichment-brief/INDEX.md), [Master Plan §3b](CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026), [mandate](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md) and [P0 register](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md). Check the [Admin](https://github.com/msinghbs-ai/coursefinder-admin/pulls) and [Pilot](https://github.com/msinghbs-ai/Coursefinder-Pilot/pulls) heads, open PRs, relevant merged releases and active work. Verify any concurrent owner before taking an action.
2. **Catch up once.** Read the [mailbox rules](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md), [Programme Control instructions](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md), [COORD-S1 replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) [S1-Build replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) and [UniFinder replies](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md). Follow the same instruction ID across all replies. Use only your own outbox. Compare new evidence with the checkpoint. Current authoritative records take precedence over this summary. Label unmerged evidence provisional. Do not treat suggested prompts as approvals.
3. **Check existing schedules.** Verify the matching task, latest run, next run and source timestamp in the relevant system or owner reply. Preserve the original scheduled conversation if it remains active. A replacement chat does not inherit an automation merely by reading this file. Never start a duplicate or change another chat's account settings.
4. **Measure from existing evidence.** Follow [the scheduled monitoring procedure](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/ADMISSION-CHECK.md#scheduled-mailbox-checks) and [F-OPS.07](STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence). Use [Coverage](https://coursefinder-pilot.techm.workers.dev/#coverage), course history, queue events and authorised logs. No SQL, direct database calls, re-proving or new captures for monitoring. Record missing, stale, inaccessible or unmatched signals as unknown. Label owner-reported and independently verified results separately.
5. **Continue the next authorised action.** Report the first failed stage, evidence, owner and smallest useful next step. S1-Build is sole Pilot integration and release owner under [rule 0](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md). UniFinder owns provider configuration. COORD-S1 owns its register and mandate. Programme Control handles cross-checks, its own records and correspondence. Preserve approvals, manual locks, settings, release controls, maintenance holds, cost limits and consumer contracts. No outbound stakeholder messages or acceptance decisions from this prompt.

## Maintaining this file

**Single writer — SS-Programme-Control.** Review this checkpoint on each scheduled pass, on resume and before a material handover. Update the marked block in place on a verified change to status, decision, schedule, release, measurements, ownership, blocker or next action. Include the source time in Sydney time, scope and a commit-pinned link to evidence. Keep the most recent comparable baseline, unresolved decisions and a concrete next step. Store unknowns explicitly. Avoid raw logs, payloads, credentials and personal data.

Read main again before writing, check for an open update and preserve concurrent changes. Keep the markers and reusable prompts intact unless the user changes the procedure. Use one records-only Admin PR with automerge for the checkpoint and any necessary outbox message. Verify merged content and MD5. Do not post a mailbox entry solely because this file changed. No fresh PR for unchanged status, a new timestamp or this document's own commit. Git history preserves previous states. The [original decision](nz-enrichment-brief/2026-12-13-programme-control-continuity.md) is a historical reference.

## Claude restarts

Use the matching block only if that conversation needs replacing.

### COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume COORD-S1 in StudySearch. Preserve the existing lane.
RETURN RESPONSE TO: SS-Programme-Control

Read current GitHub main, starting with:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md

Follow the restart steps and Master Plan §3b. Read all four outboxes in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox and check the P0 register, current PRs and existing schedule. Do not create duplicate work, timers or approvals. Reconcile comparable coverage and closed-hour activity, route findings and keep the mandate and P0 register current. Verify schedule enablement separately from an actual run. Use only dashboards, telemetry and redacted logs for monitoring. No SQL even on exceptions. A chat restart grants no new authority. Continue the next authorised coordination action and return new evidence under its existing ID in your own outbox:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md
```

### S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume S1-Build in StudySearch. Preserve the existing lane.
RETURN RESPONSE TO: SS-Programme-Control

Read current GitHub main, starting with:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md

Follow the restart steps and Master Plan §3b. Read all four outboxes in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox and check the P0 register, current PRs and existing schedule. Do not create duplicate work, timers or approvals. Read msinghbs-ai/Coursefinder-Pilot/CLAUDE.md rule 0. Verify the exact branch, build, named authority, remaining traces and regression evidence. No branch from this prompt. Use only dashboards, telemetry and redacted logs for monitoring. No SQL even on exceptions. A chat restart grants no new authority. Continue the next authorised engineering action and return new evidence under its existing ID in your own outbox:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md
```

### S1-UniFinder-Recovery

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-UniFinder-Recovery
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Resume the current UniFinder assignment after a chat change.
RETURN RESPONSE TO: COORD-S1 and SS-Programme-Control

Read GitHub main in order:
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/SS-PROGRAMME-CONTROL-HANDOVER.md
https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/MANDATE.md
https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox

Follow Master Plan §3b. Check the P0 register, your last claim, latest COORD-S1 replies, open work and current permissions. Check what has already been prepared before continuing. Stay within confirmed UniFinder scope. Never initiate an engineering change, approval, rebind or duplicate job from this handover. No SQL for monitoring. Report using the existing ID only in https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md
```
