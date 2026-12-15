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
## Current checkpoint — 15 Dec 2026 11:58 AEDT

**As-of and scope.** GitHub records through Admin main [15e1a6e6](https://github.com/msinghbs-ai/coursefinder-admin/commit/15e1a6e649ff7e10b9226b519c42277316713d96), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), COORD-S1’s 11:29 record, S1-Build’s 11:50 return, S2-AER through its 11:06 mailbox receipt, and the five new S2 lane start batches. Signed-screen and production measurements are owner-reported; Programme Control independently verified the GitHub state, evidence separation and prior raw recovery-file MD5s. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made.

### Material changes since the 11:25 checkpoint

1. **CSU 029254F was actually withdrawn and passed consumer read-back.** Under the Platform Admin’s 11:27 decision, S1-Build withdrew receipt 270308 at **11:20:49 AEDT** (event 273126). Session 1 and Session 2, their evidence and proofs remain. Signed run 49428220688 passed Website v3 and Zoho v3 intake-date read-back with zero UAT keys left enabled. This is the first confirmed operation of that decision. It is containment, not prevention: no engine rule blocks the same Jilin-only 30 August date from being readmitted, so COORD-S1 and S1-Build must monitor hourly. The CSU v16 correction is staged only and is not qualified or active. Evidence: [decision/routing](https://github.com/msinghbs-ai/coursefinder-admin/commit/10047a2e8b263877ce3d17d783444a1231acebaf), [execution and read-back](https://github.com/msinghbs-ai/coursefinder-admin/commit/15e1a6e649ff7e10b9226b519c42277316713d96).

2. **The 1,041-course CRICOS retirement is identified, but approval is held pending authoritative-edition and successor checks.** COORD-S1’s signed-in Layer 1 screen reported run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a`: 24,917 register rows, 1,042 departed keys and 1,041 active courses above the 499 automatic guard; the older 17 November run is fully contained in this scope. S1-Build recommends approving only the 2 December plan and reports 1,041 courses across 487 providers (435 university, 590 private VET, 9 TAFE, 5 higher-education institutes and 2 schools), 11 providers left with no active course, and all 1,041 carrying active fees, 177 carrying active intakes. No physical delete occurs. However, data.gov.au freshness after 1 December remains unconfirmed, and S2-L1 found that retirement does not transfer admitted fields to a successor course. Its first batch checked 1,489 course keys and deferred 44, including 12 code-pairs where one active course page prints another active course’s code. **Do not approve a retirement yet.** S2-L1 must confirm the current resource edition; S1-Build must publish the held-edition membership/export and successor impact; COORD-S1 then reconciles the exact run and returned codes. Evidence: [S2-L1 Batch 1](https://github.com/msinghbs-ai/coursefinder-admin/commit/b838ba4ae338563cfebc1aa8f8cd308968a9cbed), [S1-Build decision evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/15e1a6e649ff7e10b9226b519c42277316713d96/docs/platform/globaled-pim/v7.3/evidence/s1build/layer1-cricos-retirement-decision.md).

3. **Curtin remains contained, not recovered; the verification pack is stronger but the paste has not run.** The 485-row paste, rollback and manifest remain unchanged and execution remains reserved to the Platform Admin’s signed-in session. S1-Build added 12 tested post-execution checks covering all 485 withdrawals, 104 restores, 589 audit events, 250 active rows, whole-provider fingerprint `5df457be…`, continued pause, absence of a later Curtin write and search-head advancement. All 12 pass on the rehearsed copy; a wrong fingerprint and untouched copy fail. Website/Zoho read-back is bounded over all 238 affected courses. After correction, 118 courses emptied by the paste plus 114 already empty leave 232 international Curtin courses without a 2027 intake. Of the 118, 77 are research-term courses requiring a product decision on whether research terms are intakes. Wrong Curtin dates remain canonical and served until the paste runs.

4. **The approved row-recheck containment still has not actually run.** `admit.row_recheck_per_run` remained 50 at 11:11. Cycle 2 shows the cost: 58 ticks claimed 1,539 keys to admit two courses. The setting change to zero remains reserved to the Platform Admin’s own authenticated session; S1-Build has prepared the deferred-key recovery plan. `admit.presence_wake_per_run` remains zero.

5. **Part H is now reconciled enough to show a live shared defect, not to accept it.** S1-Build reports 636 newer-than-active mapping writes since 12 December: Programme Control’s 633 plus three cycle-2 writes. The all-time count is 729 because the earlier 711 omitted 15 Melbourne fees and preceded those three writes. UNSW fee v23 is qualified and read with zero fee writes, demonstrating per-module activation against per-provider dispatch. The 5,649-course intake supply inventory now closes to zero unexplained: 2,960 no official page, 248 bound with no intake mapping, 2,093 bound/mapped with no candidate, 100 held, zero READY, and **248 proved `judged / NO_ROW_OFFERED` keys stranded since 13–14 December**. S1-Build owns the active-version enforcement and stranded-key recovery package; no engine approval is inferred.

6. **Cycle 2 ran but delivered no first-intake gain.** For 10:15–11:15, S1-Build reports opening 506, new 4, admitted 2, held 0, closing 508 and unexplained 0. Three D74 writes landed on two courses: CQU 083579C Term 2/3 and Murdoch 098366D Semester 1, all from newer-than-active mappings. **First 2027 intake gains: zero.** The fixed cohort therefore remains **4,875 complete / 2,762 one short / 2,724 all seven** on the latest comparable signed snapshot. This is reported evidence, not independently re-queried evidence.

7. **Telemetry remains degraded, while a silent mailbox is not an engine outage.** At the 11:10 check, the Coverage fold failed for a second hour (ref `N2SC94`), proof-to-commit matched n was zero, Health/Queues/Coverage each showed an HTTP 500, and the 10:41 NZ page-search activity remained unattributed. The dispatcher still ran and two course writes occurred. Website/Zoho parity outside the CSU read-back remains stale at 08:44 and unknown for lag/backlog/receipt identity. S2-AER has no mailbox receipt after 11:06; whether its booked 11:26/11:46 wakes ran is unknown, not evidence of an engine outage.

8. **The five new S2 lanes have completed start batches, but not a scheduled wake.** S2-Fee reviewed 470 linked UNSW keys; S2-Calendar reviewed 53 La Trobe intake-only gaps; S2-Link held all five first link cases; S2-Reader reproduced the stale-year defect; S2-L1 checked 1,489 course keys and raised the successor-transfer retirement precondition. Verified gains remain zero. First booked wakes remain 12:03, 12:05, 12:08, 12:12 and 12:14; none has yet produced a scheduled-wake receipt. Missing `Dispatch/S2-*.csv` files remain an evidence/access gap, not zero backlog.

### Release and acceptance

- Pilot main is unchanged since [#2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258); no Pilot PR is open. #2258 is merged and deployed but not accepted because the first cycles included wrong Curtin rows and no first-intake gain.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged, deployed and previously verified; no new head or post-merge failure exists.
- Curtin v33 trimester configuration and CSU v16 are staged only. Neither is saved, qualified, active or deployed. Reader Batch 27 remains unmerged on head [b20cf8e5](https://github.com/msinghbs-ai/coursefinder-admin/commit/b20cf8e5204f9c5c335ab9972e199349580d4399).
- F-OPS.07 remains **PENDING**: Curtin recovery and active-version correction have not run; source correctness, retained gains, current consumer parity and two comparable productive cycles are absent.

### Cadence and lane state

- **COORD-S1:** scheduled and actually ran at 11:01; the 11:29 decision-routing record is records-only. Next booked check 12:01.
- **S1-Build:** scheduled 11:10; actual start 11:10:59, screens 11:13:40, decision return recorded 11:50. Next intended 12:10. Requested 10/30/50 cadence remains unachieved.
- **S2-AER:** last evidenced wakes 10:26:32, 10:46:35 and 11:06:34; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00. Next booked 11:26, but no later receipt is on main.
- **Five new S2 lanes:** start batches only; first booked wakes 12:03/05/08/12/14. Bookings are not run receipts.
- **S1-UniFinder-Recovery:** unchanged since 14 Dec 19:49 and no timer; do not infer restart.
- **S2-Admission-Shadow:** direct outbox blob `cb5b7cdb…` remains unchanged since 14 Dec 19:40; isolated branch is unmerged and undeployed.
- **S1-Feedback-Closure:** Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) remains open, mergeable and owned by that lane; no Programme Control edit. Drive register closure is not inferred.

### Actions and ownership

- **Platform Admin — previously approved actions still to execute:** (1) apply `admit.row_recheck_per_run` 50→0 in the signed-in Pipeline Settings session using S1-Build’s reason; (2) run the unchanged 485-row Curtin recovery paste through the reserved signed-in path and return its finish time. Keep Curtin paused.
- **Platform Admin — do not approve CRICOS retirement yet:** wait for S2-L1’s authoritative-resource freshness check, S1-Build’s held-edition/returned-code export and successor-impact list, and COORD-S1’s one-run reconciliation. Then approve or supersede exactly one plan through the signed-in Layer 1 screen.
- **Platform Admin — decisions still open:** whether Curtin research terms count as course intakes; and whether to authorise preparation/staging only of the Curtin Trimester 1/2/3 patterns and 2027 calendar proof. No save, qualification, activation or provider resume follows.
- **S1-Build:** publish the CRICOS held-edition export; classify the 12 successor-code pairs; monitor CSU hourly; finish the active-version and 248-stranded-key packages; identify Curtin 095949E’s hourly touch; attribute the NZ/Firecrawl activity; fix/diagnose the Coverage fold; preserve the stale-year fixture.
- **COORD-S1 / S2-L1:** independently verify current CRICOS edition, returned codes, exact course/provider impact and consumer consequences before any retirement. COORD-S1 verifies Curtin H1–H9 after execution and consolidates the five S2 scheduled-wake receipts at 12:01.
- **Programme Control:** acceptance remains PENDING. Next pass checks whether the protected settings/recovery actions actually ran, whether S2 scheduled wakes produced receipts, and whether the CRICOS edition/successor gate is resolved.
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
