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
## Current checkpoint — 15 Dec 2026 15:21 AEDT

**As-of and scope.** GitHub records through Admin main [27d5a0e4](https://github.com/msinghbs-ai/coursefinder-admin/commit/27d5a0e4dac50d8f54d86db47ea99a629ebbac4f), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), COORD-S1’s 15:01 return, S1-Build’s 15:10:42 check / [15:16 record](https://github.com/msinghbs-ai/coursefinder-admin/commit/aca023fc1374db4a722df1cb9d187cf5813a34ff), S2 wakes through 15:14 and S2-AER through 15:06. Programme Control independently verified current Pilot branch/base differences, open PRs, the named approval record, the reader-review branch head, direct S2-Admission-Shadow blob and mailbox ordering. Signed-screen and production measurements remain owner-reported. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change was made in this pass.

### Material changes since the 14:22 checkpoint

1. **The Platform Admin’s s1960 release decision is recorded; delivery has not started.** [PC-V74-20261215-06](https://github.com/msinghbs-ai/coursefinder-admin/commit/29fa18ec10b6fa52eef0aa61583edcd68a575cd9) is the named authority to open the Engine-CRICOSRetirementTimeout PR and proceed through governed deployment after checks, using an existing dispatcher or a justified registered worker within the cron cap. It replaces the unsupported 13:33 attribution. At 15:21 the Pilot branch remains exactly three commits ahead of main at [2c862295](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/2c86229503f66c9b8ed8d8ec781f355e38dd84c6), the dedicated every-minute worker remains in that unchanged code, and **no Pilot PR is open**. The 55.4-second rolled-back 1,041/1,041 rehearsal proves feasibility, not deployment. CRICOS plan `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a` remains held with zero retirement receipts. Do not retry the signed-in action until the governed route is deployed and COORD-S1 returns the one exact action.

2. **COORD-S1 and S1-Build are running their mailbox checks, but engineering delivery is stalled.** COORD-S1 actually ran at 15:01 and S1-Build at 15:10:42; neither scheduled check was missed. [PC-V74-20261215-07](https://github.com/msinghbs-ai/coursefinder-admin/commit/27d5a0e4dac50d8f54d86db47ea99a629ebbac4f) already escalates the lack of a retirement PR and the overdue 14:30 export pack. Engine-V74-ReaderAdmissionAlignment is still one commit ahead of main at [c0c89276](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0c89276934ba5c09f3cc6d3cdb85af2773cd93c), with A1 only and no PR/checks. A2, A3, D and E remain absent; Engine-V74-LinkStateReconciliation still has no branch. Requested 10/30/50 checks remain unachieved because the scheduler enforces a one-hour minimum.

3. **Paid capture has a new service stop, separate from the silent/stalled writers.** At 15:11 Health reported that Firecrawl had reached its billing-period reserve and paid page reads and site maps had stopped until 1 January. “Other” was 6,915 units, only 3 in the preceding 15 minutes, while refused calls rose 91→346. This is below the recorded 16,000 daily limit, so the unknown is the billing-period balance/reserve, not the daily cap. Exact balance, reserve, stop time, whether authorised on-demand captures are also refused and caller attribution remain unknown. Stored-copy work can continue; any new paid recapture stays held. No spend, reserve or settings change is authorised by this checkpoint.

4. **The closed 14:00 hour achieved no retained field gain.** S1-Build reports 610 checks and 34 official-link receipts (QUT 11, UQ 11, Swinburne 10, Adelaide 1, Canberra 1). They were refreshes/re-points: **new fields 0; newly complete 0; intake receipts 0; fee receipts 0**. The fixed AU International 2027 cohort remains **12,065 in scope / 4,875 priority complete / 2,762 one short / 2,724 all seven**. Rolling 24-hour activity is 523 course-field admissions from 4,795 checks, kept separate from the closed hour. There is no new signed Website/Zoho read-back after 11:21; current consumer parity is unknown.

5. **Backlogs rose while proof-to-commit remains unmeasurable.** At 15:12 left-to-sweep intakes/fees/English were **11,261 / 6,944 / 6,337**; `NO_ROW_OFFERED` remains 4,149, oldest five days, with the proved 248-course subset first failing at offer. READY intakes rose 319→371, but COORD-S1’s bounded attribution shows all 371 belong to paused Curtin; the 52 new rows were produced by one job across 15 courses at 14:52:44–14:53:13, with zero selected timestamps and zero receipt IDs. They are fenced upstream supply under a provider pause, not missed eligible writes. Proof-to-commit remains unavailable (`n=0`, commit time not recorded). Queues still return HTTP 500; the Coverage fold recovered. Missing or stale evidence is unknown, never zero.

6. **Fourth S2 wakes ran with zero verified gains, except S2-L1 has no 15:08 return.**
   - **S2-Fee:** actual 15:03:42, next 16:03; **1,655** fee records now have dispositions, E1–E4 remain overdue, gains 0.
   - **S2-Calendar:** actual 15:05:25, next 16:05; UWA 0101919 has one staged, 11/11-tested intake delta that could complete the course, but it is not saved and depends on Engine-V74 active-version isolation plus the current mapping export. Proposed gain 1, verified 0.
   - **S2-L1:** its booked 15:08 wake has no outbox return; last confirmed actual is 14:08:31. This is a missing handover/unknown chain state, not evidence of an engine outage and not authority for a duplicate timer.
   - **S2-Link:** actual 15:12:42, next 16:12; the rebind register grew 365→**524 courses**. Its 123 conjoint-state scope extension is proposed, not approved. S2L-X2 remains missing; gains 0.
   - **S2-Reader:** actual 15:14:21, next 16:14; the UQ `studentType=international` view is staged but not saved, 105 earlier-edition keys were handed to S2-Link and 78 reads used a page other than the current binding. No wrong write is shown; gains 0.
   - **S2-AER:** actual checks through 15:06, next 15:26; Macquarie 100 / Griffith 67 remain, admitted 0, US$0.00.

7. **Reader Batch 30 is restored and contains one distinct bounded handoff.** The review branch now resolves at [2f0bf86f](https://github.com/msinghbs-ai/coursefinder-admin/commit/2f0bf86f24889ef54c012b3d04ed0b89e5ca3c70), with Batch 30. The previously reported branch deletion is withdrawn. Batch 30 identifies Swinburne CRICOS **102654B** as exactly one `rebind / ROW_VERIFIED` operation at position 43 of the fixed 43-row proof: positions 1–42 fail closed (35 not-page-of-record, six query-page, one page-text-not-read). The existing link row stays; the governed route would rebind evidence and fill one blank canonical URL. It is a proposal for the existing integration owner after an exact replay and protection checks, not a Programme Control write or broad cohort authority. TAFE NSW, Western Sydney and Canberra controls remain held. Batch 29’s Murdoch 089239G fee remains held and must not be retried unchanged.

8. **Protected and isolated states remain unchanged.** The 485-row Curtin recovery paste and `admit.row_recheck_per_run` 50→0 are authorised but not evidenced as executed; Curtin remains paused and wrong dates remain served. S1-UniFinder-Recovery has no update after 14 Dec 19:49 and no timer. The direct S2-Admission-Shadow outbox blob `cb5b7cdb…` is unchanged, isolated, unmerged and undeployed. `UI-EvidenceReaderRole`, the four active-link quarantines and the 123 conjoint-state extension remain proposals without approval. Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) is the only unrelated open Admin PR.

### Release and acceptance

- Pilot main remains [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d). **No Pilot PR is open.** s1960 is approved for PR/governed deployment after checks but is neither merged nor deployed. Engine-V74 remains branch-only and unapproved for release by implication.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged and deployed; no new regression record exists.
- #2258 remains merged/deployed but not accepted: active-version exposure, zero retained first-field gain and missing proof-to-commit/current consumer evidence continue.
- F-OPS.07 remains **PENDING**. No rehearsal, staged configuration, proposal or refreshed receipt is production acceptance.

### Cadence and next ownership

- **COORD-S1:** scheduled/actual 15:01; next 16:01 booked. Own the overdue S1 handoff, verify the missing S2-L1 chain without creating another timer and keep paid-capture work held.
- **S1-Build:** scheduled 15:10, actual 15:10:42; screens 15:12:50; next 16:10. Open the authorised s1960 PR or name the exact failing step/owner/recovery action; reuse an existing dispatcher or justify the worker and cron capacity. Deliver A2/A3 movement and the overdue export subsets or one blocker/time each. Confirm Firecrawl balance/reserve/stop/on-demand scope by authorised telemetry.
- **S2 owners:** continue stored-evidence/configuration work within existing scope. No paid capture, production save or writer action follows from this checkpoint. Keep the 524-course link register deduplicated and the UWA/UQ deltas staged only.
- **Platform Admin:** no CRICOS retry. Await the governed PR/deployment and COORD-S1’s exact action. Do not change Firecrawl spend/reserve/settings until S1-Build returns the missing billing-period evidence. No other decision is requested in this checkpoint.
- **Programme Control:** acceptance remains PENDING. Next pass checks s1960 PR/head/checks, Engine-V74 A2/A3, export delivery, Firecrawl evidence, S2-L1 chain recovery, protected actions, Batch 30 disposition and retained/consumer gains.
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
