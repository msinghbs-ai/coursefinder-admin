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
## Current checkpoint — 15 Dec 2026 20:24 AEDT

**PC-V74-PARALLEL-01 remains active.** Actual start: **15 Dec 2026, 20:18:19 AEDT**. Next confirmed Programme Control wake: **15 Dec 2026, 21:16:00 AEDT**. Actual operational finish: **15 Dec 2026, 20:24:34 AEDT**. Source cut-off: Admin main [e2726da43](https://github.com/msinghbs-ai/coursefinder-admin/commit/e2726da436b83c88513c7957e7018052749d539f); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 19:20

1. **AUTO-WAVE is paused, but the separate paused-Curtin path is not contained.** Platform Admin directed the pause and COORD-S1 disabled `StudySearch auto-wave (hourly)` at 20:14:07; its 20:37 run should not fire. This stops one unregistered caller but does not prove an engine outage or stop the two verified-admission targets. S1-Build reports all **427 READY intake keys are Curtin** and that `d74-verified-intakes` and `d74-verified-fees-english` do not enforce the provider pause. READY rose 371→427; 0 Curtin fee/intake receipts landed after the 09:26 pause and signed coverage did not move. This is reported immediately as a **P0 candidate**, not a confirmed wrong write or loss. Platform Admin owns containment; S1-Build owns attribution and the smallest generic guard through existing Rule 0 routing. [Pause evidence](https://github.com/msinghbs-ai/coursefinder-admin/commit/a45e5c8a11f0fb8d2bb256e85f6ee58fb98c1259) · [owner evidence](https://github.com/msinghbs-ai/coursefinder-admin/commit/a3c26a10e42ba17ab6421553264f84940bb740d9).

2. **Slot 1 advanced and CI is green, but acceptance is still held.** Pilot [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266), base `c0267ba15`, head `42681a4b0e31af14c5a586dff857092ec2f71b3d`, has successful test evidence, frontend, security, rolled-back migration dry run, coverage-sweep typecheck and provider-description acceptance; automerge skipped. The latest independent QA entry on Admin main remains a HOLD against older head `7b12f89f0`. No independent verdict for `42681a4b0` is recorded. The PR is not merged, deployed or accepted; verified gain 0.

3. **Admin #2496 is merged and COORD-S1 has cleared slot 3.** [#2496](https://github.com/msinghbs-ai/coursefinder-admin/pull/2496) merged at `59f9d34f` and the records package was read back, meeting condition 3. In the concurrent 20:21 record, COORD-S1 confirmed conditions 1, 2, 4, 5 and 6 were already evidenced in #2514/#2526, reserved the disjoint file set and recorded **CLEARED**. S2-Build-Reader may open one draft from current Pilot main, declare its dependency on #2266 and rebase after #2266 merges. It must not base on the #2266 branch. No labels, merge or deployment; `cloudflare/reader-burst/src/index.ts` waits for S1-Build's scope confirmation. [Clearance record](https://github.com/msinghbs-ai/coursefinder-admin/commit/e2726da436b83c88513c7957e7018052749d539f).

4. **Other drafts remain review-only; new fixtures are not acceptance.** Acquisition [#2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) is at `9d65543d0`, DataOps [#2263](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2263) at `7d0ff6fb2`, and Links [#2264](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2264) at `8262870ac`; exact-head workflows are green or intentionally skipped as applicable. All are draft, unlabelled, unmerged and undeployed. Links and Registers added offline R8/T20 fixtures, but independent acceptance and productive-cycle evidence remain open. Slot 5 stays held.

5. **Ownership changed for 185 feedback cases.** S1-UniFinder-Recovery released 55 academic-entry cases plus UWA Kenya to S2-AER, 38 English cases to S2-Reader and 92 general-field cases to S2-Link for triage only. Seven Sydney HDR intake cases remain held pending the existing decision. This is a claim transfer, not an admission or approval. COORD-S1 must name the general-field configuration owner without widening scope.

6. **No new data gain is verified.** AU International 2027 remains **11,630 courses / 4,865 priority complete / 2,743 one short / 2,722 all seven**. Closed 19:00–20:00: 11 checks, 0 receipts, 0 new fields and 0 newly complete. READY English is 165 (oldest four days), READY fees 46 and NO_ROW_OFFERED intakes 4,149. Proof-to-commit p50/p95 is unknown because the signed screen has matched n=0. Missing consumer lag and receipt identity are unknown, not zero.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** Search P0 remains closed, but #2266 exact-head QA, paused-provider containment, R2/R5/R8, one retained fee and intake trace and consumer acceptance remain open.
- **Platform Admin:** decide immediate containment for the two targets/write path; the AUTO-WAVE pause alone does not contain the Curtin batching.
- **S1-Build:** attribute the 14:52 and +56 Curtin batches, prove pause enforcement, return the smallest generic guard through existing approval, and deliver part 2b-2 by 21:30.
- **S3-Release-QA:** return the exact-head #2266 verdict plus independent R2/R5/R8.
- **COORD-S1:** verify no 20:37 AUTO-WAVE run, supervise the cleared slot-3 draft within its reservation/dependency order, and keep slot 5 held.
- **Programme Control cursor:** Admin `e2726da436b83c88513c7957e7018052749d539f`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; #2266 `42681a4b0e31af14c5a586dff857092ec2f71b3d`; #2262 `9d65543d0e87b02479d599bdcba39ee0614ed929`; #2263 `7d0ff6fb2c5238d76302a5852d74fa41ec9f921a`; #2264 `8262870ace0ef0004b5b0d9429a86c336c0847c8`; #2496 merge `59f9d34f58ef0b9004b52eb9ea7e97087b51d956`. Next pass checks AUTO-WAVE non-run, containment, exact-head QA, part 2b-2, retained gains and the flow artifact due from COORD-S1.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S2-Build-Reader and S3-Release-QA  
Receiving agent: existing project-capable sessions  
Recommended model / effort: as configured / high  
Required action: contain and attribute paused-Curtin batching; return exact-head #2266 QA; keep the cleared slot-3 draft disjoint; finish R2/R5/R8 and retained fee/intake traces.  
Return response to: SS-Programme-Control, with lane replies in each registered outbox.  
Next booking: 15 Dec 2026, 21:16:00 AEDT.

Finished: 15 Dec 2026, 20:24:34 AEDT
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
