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
## Current checkpoint — 15 Dec 2026 18:22 AEDT

**PC-V74-PARALLEL-01 remains active.** Actual start: **15 Dec 2026, 18:17:36 AEDT**. Next confirmed Programme Control wake: **15 Dec 2026, 19:16:00 AEDT**. Actual operational finish: **15 Dec 2026, 18:22:50 AEDT**. Source cut-off: Admin main [ee91df842](https://github.com/msinghbs-ai/coursefinder-admin/commit/ee91df842b32dc052e98403764226c9834ec6593); Pilot main [9d7b9903d](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d).

### What changed since 17:22

1. **CRICOS retirement actually ran and is independently reconciled.** COORD-S1's signed-in 18:02 result is **1,041 retired / 0 reactivated / 11 providers for review**. The fixed 12,065-course university cohort contains exactly **435 expected university departures** and S2-L1 matched all 435. Same-scope AU International 2027 moved from **12,065 / 4,875 priority complete / 2,762 one short / 2,724 all seven** to **11,630 / 4,865 / 2,743 / 2,722**. The changes of −10 complete, −19 one short and −2 all seven are retirement-scope changes, not enrichment losses or gains. Verified retained gain remains **0**. Full retired-set MD5/audit and the remaining R1–R8 checks are not complete; slot 5 stays held.

2. **P0 shared failure: search publishing is blocked after retirement.** [S1-Build evidence at Admin commit 92115e2da](https://github.com/msinghbs-ai/coursefinder-admin/commit/92115e2da00d068b3d3939eb55a110e816157725) reports that every search refresh since 17:56 timed out at 300 seconds. The retirement refresh plus 11 later requests are pending, and **928 search documents** remain for the 1,041 retired courses. First failed stage: **publishing/search refresh**. R3 is **FAIL**; R2 is **BLOCKED** because search parity cannot yet pass. Website and Zoho exposure is unknown, not inferred.

3. **A repair exists but is not authorised for release.** S1-Build has Pilot branch `engine-search-refresh-sync-trigger`, head [854ae14e1](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/854ae14e194251a0c04cbaef67c440a10ea99bcc), against Pilot main `9d7b9903d`; no PR and no exact-name Rule 0 approval. A rolled-back migration rehearsal passed, but its 60-second performance probe timed out. A later 300-second probe returned in 54 ms without running because another writer held the lock; pending remained 12. The speed-up is **not proved**. Platform Admin decision requested: approve exact scope **Engine-SearchRefreshSyncTrigger** for S1-Build governed implementation and release, with exact-head migration rehearsal, an uncontended performance proof, required checks, deployment evidence and targeted search/Website/Zoho parity. This record grants no approval.

4. **The eleven-provider review has a safe disposition without production change.** Preserve history and keep retired, with no transfer or deletion, for Pacific Islands Institute 04324C, Redlands College 00923A, Mid City College 03627G, Nexgen 04151H, AISHE 04331D, Australian Educare College 04027A and Australasia International School 02747G. Hold Platinum Institute 03433F, Avalon College 04384B, ANIE 03682M and SAIBT/CELUSA 02193C for provider-identity review; similar or live registrations are not evidence of legal continuity. No successor mapping or merger is approved. S2-L1/COORD-S1 must return exact legal-entity and continuity evidence before proposing any transfer.

5. **Parallel work remains staged, not released.** Slot 1 `engine-v74-reader-admission-alignment` is at `a801f6e8c`, no PR; exact-head QA after A3 remains pending and E/F remain unfinished. Acquisition Pilot draft [#2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) has successful Frontend, Security and Test evidence checks but no release authority. DataOps Pilot draft [#2263](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2263) remains review-only. Links has a records return but no accepted release. Reader Admin [#2496](https://github.com/msinghbs-ai/coursefinder-admin/pull/2496) remains open/conflicted and slot 3 is not cleared. No Pilot deployment or verified gain follows from any PR state.

6. **Cadence and evidence remain separate.** Closed 17:00–18:00 reported 509 checks and 132 link receipts on 73 course-fields, but new versus refreshed cannot be compared across the retirement denominator change. The post-retirement comparison restarts from the signed 18:03 baseline **11,630 / 4,865 / 2,743**. Fees and intakes admitted in that closed hour were 0. `NO_ROW_OFFERED` intakes remain 4,149; 371 Curtin READY intakes remain fenced; proof-to-commit remains unmeasurable. DataOps part 2a is delivered; part 2b is re-timed to 20:30. AUT 054670D remains HOLD. S1-UniFinder-Recovery remains silent with no confirmed timer; silence is not an engine outage.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** Retirement ran, but search parity, R1–R8, consumer parity, a productive unattended cycle and comparable retained gains have not passed.
- **Platform Admin:** decide exact-name **Engine-SearchRefreshSyncTrigger**. No approval by implication.
- **S1-Build:** preserve the 12 pending requests; do not bypass checks; on approval, prove the fix uncontended, release through the governed path, then return deployed SHA, security, targeted UAT and search/Website/Zoho parity.
- **COORD-S1 / S2-L1 / S3-Registers / QA:** finish the retired-set audit and R1–R8; maintain the provider dispositions above; keep slot 5 held until all gates pass.
- **Programme Control cursor:** Admin `ee91df842b32dc052e98403764226c9834ec6593`; Pilot main `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`; slot 1 `a801f6e8c185b575fda4b4357518d3e86fc322d8`; search repair `854ae14e194251a0c04cbaef67c440a10ea99bcc`; next pass checks the Rule 0 decision, search refresh drain and parity, R1–R8, exact-head QA, drafts #2262/#2263, part 2b and comparable gains.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S2-L1, S3-Build-Registers and S3-Release-QA  
Receiving agent: existing project-capable sessions  
Recommended model / effort: as configured / high  
Required action: Platform Admin decide exact-name Engine-SearchRefreshSyncTrigger; operational lanes preserve pending work, prove the repair and complete R1–R8 without bypass or successor inference.  
Return response to: SS-Programme-Control, with lane replies in each registered outbox.  
Next booking: 15 Dec 2026, 19:16:00 AEDT.

Finished: 15 Dec 2026, 18:22:50 AEDT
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
