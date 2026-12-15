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
## Current checkpoint — 15 Dec 2026 17:22 AEDT

**PC-V74-PARALLEL-01 remains active.** This pass started at **15 Dec 2026, 17:20:00 AEDT**. Next confirmed Programme Control wake: **15 Dec 2026, 18:16:00 AEDT**. Records completion: **15 Dec 2026, 17:25:40 AEDT**. Source cut-off: Admin main [4c52d6b7f](https://github.com/msinghbs-ai/coursefinder-admin/commit/4c52d6b7f63028ef014c3d9c133c11eefac7ba16); Pilot main [9d7b9903d](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d).

### What changed since 16:31

1. **Parallel ownership moved, but only for two review branches.** [COORD-S1's 17:22 clearance](https://github.com/msinghbs-ai/coursefinder-admin/blob/1de947e81e1b76c4ed588a4792258611a4a1f876/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) clears:
   - **slot 2 — S3-Build-Links**, branch `engine-v74-link-state-reconciliation`, migration `20261217170400`;
   - **slot 4 — S3-Build-Acquisition**, branch `engine-v74-declared-view-acquisition`, migration `20261217170600`.
   
   Both are review-only: no automerge, live dry run, merge, deployment, SQL, capture, setting or production action. S1-Build retains release integration. Slot 5 Registers has all six clearance conditions but its branch remains held until CRICOS run `93dd62bd` is applied and R1–R8 finish. Slot 6 DataOps still lacks its first scheduled permission receipt on main. Slot 3 Reader remains uncleared because [Admin #2496](https://github.com/msinghbs-ai/coursefinder-admin/pull/2496) is open without `automerge`; its evidence is provisional. S3-Release-QA remains read-only.

2. **Engine-V74 advanced, but nothing is released.** S1-Build's slot-1 branch is [`d88056200`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/d880562008d955bba8d47caff96e95b12607d3e6), six commits ahead and zero behind Pilot main, no PR and no CI. A3 now addresses QA's split active-version counterexample; D is committed and its exact-head rolled-back run [49477320421](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49477320421) is owner-reported passing. The probe reports 2,907 legacy judged keys across 39 providers could return to the fast path, 565 remain for A3 and 0 lack an active mapping; these are potential re-judgements, not gains. E, the F SQL twin, final PR, exact-head QA and release remain unfinished. Deployment and acceptance are both **not started**.

3. **The same-scope AU result is still flat and the closed-hour cadence collapsed.** The signed-in 17:01 AU International 2027 screen remains **12,065 courses / 4,875 priority complete / 2,762 one short / 2,724 all seven**, all unchanged. Closed 16:00–17:00: **19 checks, 0 receipts, 0 new fields, 0 newly complete, 0 refreshes and no reported regression**, versus 761 checks and 57 refreshed fields in the prior hour. S1-Build's 17:12 signed-in evidence independently agrees that no admission occurred and no retirement applied. Firecrawl paid reads stayed at 6,916 while refused calls increased to 846; the screen does not identify the caller. The first observed failed stage for the near-zero hour is **capture/no eligible input**, not a proved writer outage. A silent or timed-out screen remains unknown.

4. **Persistent stalled work is now bounded more accurately.** `NO_ROW_OFFERED` remains **4,149 intakes**; D is a proposed recovery path, not live. READY English rose to 159, oldest four days; nine new keys may lack a course, but that identity is unconfirmed. Proof-to-commit remains unmeasurable (`n=0`, commit time not recorded). The Course coverage fold loaded at 17:12 after intermittent failures; Queues & yield still has timeout reference `2JDWEF` and no Pipeline yield figures. Current Website/Zoho correctness and lag remain unknown.

5. **Link delivery has an explicit control decision.** The legacy search/enrolment/link jobs and `official-link-admit` target are inactive; the status of the current v7.2 `d74-official-links` consumer is not yet independently verified. Slot 2 reconciles state and produces **zero links by itself**. S2-Link's register is now 649 courses. AUT 054670D has exact own-host stored evidence and an expected first-field gain of one, but no live caller has consumed it. Programme Control has asked Platform Admin to choose a bounded current-v7.2 route action and explicitly rejects reviving retired legacy jobs by implication.

6. **S2 work remains staged or diagnostic, not achieved delivery.** S2-Fee has **91** schedule-route keys awaiting E5; S2-Reader expanded the capture-identity case to **90 keys** (78 with verified links); S2-AER's Macquarie delta is 14/14 in its offline reader check; S2-L1's 435-row decision-E checker is ready. Verified retained gain from these items remains **0**. S1-UniFinder-Recovery is still silent after 14 Dec 19:49 and has no confirmed timer; silence is not an engine outage.

7. **CRICOS remains the immediate operational blocker.** The signed screen still offers **Approve retirement** for held run `93dd62bd`; active counts remain unchanged after the s1960 deployment, so actual retired = **0**. R1–R8, decision E, consumer parity and slot 5 remain waiting. The prior instruction to press Approve retirement once is unchanged and was not duplicated in the mailbox.

### Decisions now with Platform Admin

- **Two valid dates for one course period:** approve the generic rule that, where two current official start dates are valid for the same course/period and no precedence is evidenced, the automatic writer admits neither and sends both evidence-backed candidates to one Layer 4 decision. Recommend **approve**; it preserves GOLD2 and current values. No code or data action follows until the named Reader scope is cleared and implements it.
- **AUT 054670D link operation:** approve one governed operation through the **current v7.2 `d74-official-links` path only**, conditional on S1-Build's existing export confirming a current D74 proof, exact course identity, no lock/pause and a currently consumed route. Recommend **approve conditionally**. If any condition is absent, do not run and return the first missing gate. Do not reactivate retired legacy search, no-page, Layer 4 auto-admit or old official-link jobs.

This record requests decisions; it grants none.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** No new Pilot deployment, retained AU gain, productive unattended cycle or consumer parity proof exists.
- **COORD-S1:** enforce slots 2/4 terms; clear other slots only on their recorded gates; observe CRICOS/R1–R8.
- **S1-Build:** finish E/F and the one slot-1 PR; deliver export part 2 by 18:30; identify the Firecrawl refusal caller and current v7.2 link consumer.
- **S3-Release-QA:** verify the exact final slot-1 head, including D under per-module active versions; verify R1–R8 only after application.
- **Programme Control cursor:** Admin `4c52d6b7f`; Pilot main `9d7b9903d`; slot 1 `d88056200`; next pass checks the two decisions, retirement/application, slots 2/4 branches and PRs, DataOps/Reader gates, QA, export part 2 and retained AU gains.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1 and the named S1/S2/S3 lanes  
Receiving agent: existing project-capable sessions  
Recommended model / effort: as configured / high  
Required action: Platform Admin decide the two-date rule and bounded current-v7.2 AUT link operation; COORD-S1 and S1-Build continue the recorded gates without legacy-route reactivation.  
Return response to: SS-Programme-Control, with lane replies in each registered outbox.  
Next booking: 15 Dec 2026, 18:16:00 AEDT.

Finished: 15 Dec 2026, 17:25:40 AEDT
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
