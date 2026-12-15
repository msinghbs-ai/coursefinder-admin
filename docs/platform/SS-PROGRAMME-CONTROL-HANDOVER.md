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
## Current checkpoint — 15 Dec 2026 23:24:10 AEDT

**PC-V74-PARALLEL-01 remains active.** Actual start: **15 Dec 2026, 23:19:05 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 00:16:00 AEDT**. Actual operational finish: **15 Dec 2026, 23:24:10 AEDT**. Source cut-off: Admin main [5df9eed6d](https://github.com/msinghbs-ai/coursefinder-admin/commit/5df9eed6d00951d325c182126c99c5cfd2aa8ef1); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 22:26

1. **Paused Curtin work is now an active containment/P0 candidate, not a proven write breach.** At 23:04, stored evidence for Curtin 096505C was read under build `8932310b5ecc` and settings `c3d928685bad`; 28 January and 1 March 2027 passed proof and reached READY with 0 attempts. COORD evidence already rules both dates wrong. READY intakes moved 434→464; six visible keys are Curtin and 24 provider identities are unknown. There is no Curtin receipt, retained gain or consumer result. Keep Curtin paused, prevent queue drain, identify the producer and mapping version, and report any receipt immediately. [Evidence](https://github.com/msinghbs-ai/coursefinder-admin/pull/2768).

2. **Pilot #2266 has a final owner head and green CI but still awaits independent acceptance.** [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) is open at `f5dc000f631f70b76b78757e14371fee1f1302bd`; frontend, migration dry run, security, typecheck, test-evidence and provider-description checks passed, automerge skipped. S1 reports zero wrong across both holdouts, both fuzz sets, hand cases and 160 specs. The 23:19 QA verdict is not yet on Admin main. It remains **unmerged, undeployed and HOLD**.

3. **The authorised card fee-year fix is delivered only as a draft PR.** [Pilot #2268](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2268), branch `engine-card-fee-year-parity`, base `c0267ba15`, head `50854bd3eaa3634c81698d1300f8c499b6a71256`, has green returned frontend/security/test-evidence checks; GitHub's migration dry-run workflow is skipped, while S1 separately reports a rolled-back rehearsal passed. It is review-only, unmerged, undeployed and unaccepted; exact-head C1–C7/B1–B5/T18 QA is next. A new Platform Admin decision is required before deployment.

4. **F7's narrow exception yielded zero writable candidates.** Whole-provider course-level academic rows are nonzero for La Trobe 105/49 active courses, Federation 72/35 plus five overrides, CSU 24/4 and VU 93/54. All 21 class-A candidates stay held. S2-AER's six-ID provider-country-row clarification is a new decision, not covered by the approval. [Evidence](https://github.com/msinghbs-ai/coursefinder-admin/pull/2761).

5. **Feedback evidence is materially sharper but verified closures remain zero.** Build-Validate completed 51/51: 23 ready for source comparison/QA, 28 not ready. Feedback-Closure sent 19 to QA; authorised evidence search timed out (`3VXAGG`), so missing comparison is unknown. JCU is provider-wide: 66/70 active 2027 fee rows name tuition plus student-services/amenities, four have no stored quote. Hold acceptance; do not infer tuition-only or withdraw without evidence.

6. **New decisions, not implied authority:** Platform Admin must decide Engine-V741-ProviderPauseEnforcement and the Curtin write stop; Engine-V74-WriterSupersession review-only PR after S1 disjoint-scope confirmation; direct Build-UI approval for UI-V74-PortalFiltersAndFeeYear; the six-ID narrower F7 condition; and retirement of old S1 kick one-shots. No work begins from this checkpoint alone.

7. **Other release distinctions remain.** Slot 3 [#2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) is draft at actual API head `14eb510d754276780904b00f2547df568a908f77`, dependent on #2266. R5's 435 checker remains PASS while fee/intake history and receipt provenance remain due. R8 selection still fails. Swinburne 098496E's one retained course-field gain remains attributed once to the 22:14 event window; independent live Website/Zoho acceptance is still unproved.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** #2266 exact-head QA, #2268 QA, Curtin containment, R8, history retention and live consumer acceptance remain open.
- **Platform Admin:** decide the five named scopes above; no approval by implication.
- **S1-Build:** return the 23:30 Curtin producer/version/count, keep paused keys from draining, and answer Build-Write's disjoint scope.
- **S3-Release-QA:** publish the exact-head #2266 verdict, then independently test #2268.
- **COORD-S1:** preserve one owner per scope; keep F7/Curtin/JCU held; correct the Swinburne hour once; route genuine P0 evidence immediately.
- **Feedback-Closure:** remain the sole register writer; closures require source comparison plus QA and observed consumer proof where specified.
- **Programme Control cursor:** Admin `5df9eed6d00951d325c182126c99c5cfd2aa8ef1`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; #2266 `f5dc000f631f70b76b78757e14371fee1f1302bd`; #2267 `14eb510d754276780904b00f2547df568a908f77`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; #2262 `9d65543d0e87b02479d599bdcba39ee0614ed929`; #2263 `7d0ff6fb2c5238d76302a5852d74fa41ec9f921a`; #2264 `8262870ace0ef0004b5b0d9429a86c336c0847c8`.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S2-AER, S2-Calendar, Build-Write, Build-UI and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: contain paused Curtin work, keep F7/JCU held, obtain exact-head QA and decide only named scopes.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 00:16:00 AEDT.

Finished: 15 Dec 2026, 23:24:10 AEDT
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
