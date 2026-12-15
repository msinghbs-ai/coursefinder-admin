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
## Current checkpoint — 16 Dec 2026, 04:18:54 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 04:12:00 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 05:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 04:18:54 AEDT**. Source cut-off: Admin main [e2c01623a](https://github.com/msinghbs-ai/coursefinder-admin/commit/e2c01623af5b0280321aa76c2b89318a8c3e6300); Pilot main [8c01f29b6](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec); signed-in Feedback register A:H modified **16 Dec 2026, 02:27:57 AEDT**.

### What changed since 03:21

1. **#2267 moved to a new exact head, completed CI, and remains on HOLD because the owner found a further acceptance fault.** [Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) is still a draft on branch `engine-v74-reader-normalisation`, base `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`, exact head **`b65ed3903b7e12df6e46eb18e2d5fde6a6d02f94`**. All pull-request checks are green and the non-deferral [Test evidence run 49595673486](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49595673486) completed successfully; S2-Calendar reports T06 **11/11** at this exact head. Those results do not establish acceptance. S2-Build-Reader [#2934](https://github.com/msinghbs-ai/coursefinder-admin/pull/2934) then found **106 and 130 wrong values offered per seed among about 151,000 deliberately mixed-page wrong values** (0.07%–0.09%), principally a narrower AF-1 broken-label ordering fault. Live effect is **none reported** because typed records are report-only and no job requests them. A local correction `87df41ed0` is prepared but not pushed: it reduces the same seeds to 3 and 12 wrong offers, with about 5% fewer correct values offered and stated residual limits. Status: proposed and fully CI-tested at `b65ed3903`, but self-held; not QA-accepted, merged, deployed or released. COORD and S3-Release-QA own the next push/verdict decision.

2. **The first authorised configuration save did not run: S1-Build has an exact operator-access blocker.** In [Admin #2929](https://github.com/msinghbs-ai/coursefinder-admin/pull/2929), S1-Build read all six Save B providers first and found effective `fees.year_disclaimer_patterns = []`; Newcastle remained excluded pending COORD. Its first call, for RMIT, was refused by the session safety control **before execution**. Immediate read-back remained `[]` with zero rows; no provider changed and no retry or alternate route was used. Saves A (Sydney G0) and C (Curtin v32) were not attempted; Sydney G1 remains independently unverified. The ordered queue is therefore **blocked on operator access**, not running or failed in production. Platform Admin must either explicitly approve each save in the S1-Build chat or execute the already prepared calls in an authorised session. Programme Control grants no authority by implication.

3. **The release produced queue movement, but acceptance and gain remain pending.** S1-Build reports `NO_ROW_OFFERED` intakes **4,149 → 3,117** and `NO_WRITER_DECISION` **6 → 501**. For 02:00–03:00 it reports **5 admissions from 428 checks and 7 receipts**, but the two unmatched admissions, receipt validation and why seven receipts left the ADMITTED count and coverage unchanged remain unresolved. The first failed stage is the writer decision for 501 keys; one safe example, Murdoch 103442F, was read and proved on build `8c01f29b6f4d`, then settled already-held with zero attempts and no receipt required. Retained complete-course gain and Website/Zoho parity remain unknown, not zero. The 488 READY Curtin intakes remain held by the pause with zero receipts.

4. **The staged-save evidence is narrower and still gated.** S2-Reader [#2932](https://github.com/msinghbs-ai/coursefinder-admin/pull/2932) reconciles the `english.tests` save to **11 provider rows**, not 10 or 13: VU is withdrawn as a no-op, its second record is out of scope, and EIT is withdrawn because it has no active mapping. Save D waits on the A2 derived proof reasons, independent QA and then the same operator access. S2-Link's prepared AUT 054670D binding remains HOLD and is not yet on COORD's save queue; its 07:00 exact-key facts are the gate. No save, binding or configuration change is inferred.

5. **Feedback and protected controls are unchanged.** The direct signed-in register A:H remains 827 rows: **201 Verified closed, 16 Retired, 35 Held and 575 active-open**. The routed 53 IDs remain **6 verified, 2 held and 45 open**; Feedback-Closure reports zero new QA PASS closures in the last closed hour and six cumulative. T01–T20 remain 0/20 integrated. Curtin stays paused; all 21 F7 candidates stay held under #2761; `d74-promote` remains off; #2268 remains PR-only; WriterSupersession is uncleared; Feedback-Closure remains the sole register writer. The direct S2-Admission-Shadow outbox is byte-unchanged at blob `cb5b7cdb08008453cae0988dc4b475c0537316b9`. A silent mailbox is not an engine outage, and no new P0 is evidenced.

### Ownership, next action and cursor

- **Platform Admin:** choose the operator route for Saves A–D; no save can be described as scheduled to run until an authorised session is confirmed.
- **COORD-S1:** mark the save queue blocked on operator access; decide whether S2-Build-Reader may push the prepared correction once; queue or reject S2-Link row 4b with a reason; continue exact actual-run reconciliation.
- **S3-Release-QA:** HOLD exact #2267 head `b65ed3903`; review the next pushed exact head and its stated residual limits. No green CI result substitutes for the independent verdict.
- **S1-Build / Build-Write:** reconcile the 501 writer-decision stalls, seven receipts, two unmatched admissions and zero retained gain before acceptance.
- **Feedback-Closure:** remains sole register writer; close only independently verified tracking IDs.
- **Programme Control cursor:** Admin `e2c01623af5b0280321aa76c2b89318a8c3e6300`; Pilot main `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`; #2267 `b65ed3903b7e12df6e46eb18e2d5fde6a6d02f94`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; S2-Admission-Shadow outbox blob `cb5b7cdb08008453cae0988dc4b475c0537316b9`; Feedback register modified 02:27:57 AEDT. Records branch `pc/v741-programme-control-20261216-0418`, base `e2c01623af5b0280321aa76c2b89318a8c3e6300`.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S1-Feedback-Closure and the staged configuration owners  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: resolve the S1-Build operator-access blocker; hold #2267 at `b65ed3903`; preserve Curtin/F7/promotion controls; reconcile actual writer decisions, receipts and retained gains.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 05:16:00 AEDT.

Finished: 16 Dec 2026, 04:18:54 AEDT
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
