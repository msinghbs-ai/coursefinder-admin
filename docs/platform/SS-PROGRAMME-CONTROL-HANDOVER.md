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
## Current checkpoint — 15 Dec 2026 11:25 AEDT

**As-of and scope.** GitHub records through Admin main [75caa707](https://github.com/msinghbs-ai/coursefinder-admin/commit/75caa707ee4170b5ef5b92a199a1c066b6114eaa), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), COORD-S1’s signed 11:01 record, S1-Build’s 11:10 run (screens 11:13:40), S2-AER through 11:06, and the five new S2 lane start records through 11:24. Signed-screen and production measurements are owner-reported; Programme Control independently verified the prior recovery-file raw MD5s and the GitHub state/commit separation. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made.

### Material changes since the 10:24 checkpoint

1. **The Platform Admin’s 10:39 decision is canonical, and the 485-row recovery scope is now ready for the Platform Admin’s execution.** The decision accepted the full corrective scope, including the 273 pre-release rows and 104 proposed restorations, but reserved execution to the Platform Admin’s signed-in session. S1-Build then checked all 485 rows, supplied the three 30 August course/audience/campus/calendar cases, retained those rows in the withdrawal because their evidence lineage is wrong, and returned final execution instructions. The manifest, paste and rollback are unchanged: paste MD5 `3205ac6502e5f285a3df418fe156eb72`, rollback `cc033d96301eac6a31edd7d77f52b649`, manifest `9a70e4743d5dab01bae376d2d1fd17b4`; row-id precondition `455f064f…`. At 10:41 it still had 485 receipts, zero manual locks, Curtin paused and no Curtin writes after the pause. COORD-S1 withdrew its extra collision note and independently fixed H1 scope at 485. **The paste has not run; wrong Curtin dates remain canonical and served by Website v3 and Zoho.** Evidence: [Platform Admin decision](https://github.com/msinghbs-ai/coursefinder-admin/commit/a38ededb1856b12f2f0d075342f3d3f6da8622f2), [S1-Build final pack](https://github.com/msinghbs-ai/coursefinder-admin/commit/b02099f9dc3586676d0a6a8a10baaa939db9d1e9), [COORD-S1 H1 review](https://github.com/msinghbs-ai/coursefinder-admin/commit/f7148407f0f50d5fe5ed6ddbb76bd7e68504b1d8).

2. **Curtin remains contained, not recovered.** v32 exists only as a repository-staged copy of v31 without the unsafe dated pattern; it was not saved, qualified or activated because draft dispatch, auto-build and requalification can make a non-active version effective under the open `max(version)` defect. Curtin stays paused with 321 v31-produced READY keys, none eligible for replay. The three valid 2027 trimester commencements (4 January, 3 May and 30 August) need a separate staged session-pattern/calendar-proof proposal; no approval is inferred. Curtin 095949E was re-touched at 11:10, still `SUPERSEDE_ROLLED_BACK` with attempts = 1 and no write. The path that updates it hourly remains unknown. No new Curtin write is shown.

3. **The approved row-recheck containment had not been applied by 11:11.** `admit.row_recheck_per_run` still appeared to be 50; the same 26 VU `NO_WRITER_ROW` keys were re-attempted at 11:11 and continue to cost about 26 claims/minute. `admit.presence_wake_per_run` remains 0. S1-Build has returned the exact Settings navigation, reason text, the nine-course/26-key deferred register and the controlled recovery plan. The setting change is still reserved to the Platform Admin’s own authenticated session. The permanent Engine-BoundedIntakePresenceWake work remains authorised but not released.

4. **Part H has advanced from a finding to a bounded inventory, not a fix.** S1-Build found 87 functions, 16 with no mapping-state filter; confirmed dispatch selects the newest qualified version and the write gate accepts any qualified version. Its 711-receipt inventory is Curtin 490, Newcastle 121, Excelsia 73, Sydney 22, UTS 3, CSU 1 and ANU 1. This still differs from Programme Control’s 633 because the earlier cut included Melbourne fees 10 and split Sydney but omitted Excelsia/ANU. Receipt-by-receipt reconciliation is open. CSU 029254F is now a confirmed wrong-campus write: its 30 August 2027 Term 3 belongs to Jilin, but receipt 270308 was written from qualified v15 without campus for the Port Macquarie course. Withdrawal requires a separate Platform Admin decision.

5. **There is no productive intake backlog for the current fast path.** S1-Build reports 5,649 AU international university courses lacking a 2027 intake: 2,960 have no official page, 248 have a page but no intake mapping, 2,093 are mapped but never produced a candidate, 148 are held and **0 are READY**. The closed 10:00 hour had 19 fee checks, zero receipts and zero intake checks. At 11:11 two intake writes appeared for 083579C, but provider, source correctness, first-field gain and consumer state are unknown. The fixed cohort at 11:02 remained **4,875 complete / 2,762 one short / 2,724 all seven**; AU intake share remained 53.1%. No loss was shown, but no accepted gain was proved.

6. **Telemetry is degraded and source activity under the pause is unattributed.** The Course coverage fold failed for a second hour (ref `N2SC94`); proof-to-commit matched n = 0 and the hourly measure is unknown on S1-Build’s screen. Health, Queues and Coverage each showed an HTTP 500. Firecrawl “Other” rose about 534 units in the hour; 186 edge-worker calls, 30 catalogue locks and ten NZ “Find course pages” operations appeared from 10:41. The initiating lane and `on_demand_open_v1` record are unknown. This is telemetry evidence, not an engine outage. Dispatcher failures rose 22→23; the dispatcher still ran at 11:11.

7. **A new shared stale-year reader defect is reproducible, but production exposure is unknown.** S2-Reader reproduced that a mapping pattern with a literal past year can yield a value labelled with the run’s target year when page-heading or calendar-edition year sources are present. Twelve of thirteen synthetic controls passed; the literal-year case failed. No live wrong row was identified and no Pilot change exists. COORD-S1 must route the minimal case to S1-Build for an exposure inventory and named Rule 0 proposal; do not classify it as P0 or approve code by implication. Evidence: [S2-Reader first batch](https://github.com/msinghbs-ai/coursefinder-admin/commit/6cbb644d618b8c4730f18922d147454ca7b7c0e9).

8. **Five new S2 lanes are registered; starts are records-only, not achieved cadence or gains.** COORD-S1 registered S2-Fee, S2-Calendar, S2-L1, S2-Link and S2-Reader at 11:09 without a new COORD timer. All five subsequently posted STARTED records. Their first booked wakes are 12:03, 12:05, 12:08, 12:12 and 12:14 respectively; none has yet produced a scheduled-wake receipt. Verified gains are zero. All report the AU release-pack `Dispatch/*.csv` unavailable, so their counts use older committed exports and are not live. They may review/stage only; no mapping qualification or activation while Part H is open.

### Release and acceptance

- Pilot main is unchanged since [#2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258). No Pilot PR is open. #2258 is merged and deployed, but not accepted because its first cycle included wrong Curtin rows and no first-intake gain.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged, deployed and previously verified; no new head or post-merge failure exists.
- Consumer read-back remains stale at 08:44: 18/20, with fee-basis mismatches on 079914E and 092979A still unclassified. Website/Zoho lag, backlog and receipt identity remain unknown.
- F-OPS.07 remains **PENDING**: recovery has not run; source correctness and consumer parity remain open; there are not two comparable productive post-fix cycles.

### Cadence and lane state

- **COORD-S1:** scheduled 11:01; actual main read 11:01:37, hourly export 11:02:12, coverage 11:02:55; next booked 12:01.
- **S1-Build:** scheduled 11:10; actual start **11:10:59**, screens 11:13:40, record merged 11:18; next intended 12:10. Requested 10/30/50 cadence remains unachieved; only hourly minute 10 runs.
- **S2-AER:** actual 10:26:32, 10:46:35 and 11:06:34; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00; next booked 11:26. Its mailbox is live; the unchanged result is not an outage.
- **S1-UniFinder-Recovery:** unchanged since 14 Dec 19:49 and no timer; do not infer restart.
- **S2-Admission-Shadow:** direct outbox blob `cb5b7cdb…` remains unchanged since 14 Dec 19:40; isolated branch is unmerged and undeployed.
- **Reader Batch 27:** unmerged branch head [b20cf8e5](https://github.com/msinghbs-ai/coursefinder-admin/commit/b20cf8e5204f9c5c335ab9972e199349580d4399) is unchanged. COORD-S1 holds its exact Curtin link route until P0 recovery and resume; Newcastle 096167E/118240D retry suppression remains with S1-Build.
- **S1-Feedback-Closure:** Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) remains open, mergeable and owned by that lane; no Programme Control edit. Drive feedback closure is not inferred from the open PR.

### Actions and ownership

- **Platform Admin — action now:** (1) apply `admit.row_recheck_per_run` 50→0 in the signed-in Pipeline Settings session using S1-Build’s returned reason text; (2) run the unchanged 485-row Curtin recovery paste only through the reserved signed-in path, then return the finish time for H1–H9 verification. Curtin stays paused. These are previously approved actions, not new approvals.
- **Platform Admin — decisions still open:** (a) approve preparation/staging only of the Curtin Trimester 1/2/3 session patterns and 2027 calendar proof, with no save/qualification/activation until Part H is fixed and separately approved; (b) decide whether receipt 270308 for CSU 029254F is withdrawn through the governed route.
- **S1-Build:** identify the hourly Curtin 095949E touch; reconcile 633/711 receipt scope and classify UNSW v23 exposure; inventory literal-year mappings for the S2-Reader defect; attribute the 10:41 NZ/Firecrawl/edge activity; explain the repeated Coverage fold failure; identify 083579C and the unresolved proofs; finish the Newcastle rollback and consumer-basis classifications.
- **COORD-S1 / UniFinder:** keep Curtin paused; after recovery independently verify all 238 courses, 104 restores, 631→250 active rows, no stale candidate reuse, consumer revocation and two productive cycles. Consolidate the five new S2 lane exports/claims without overlapping Recovery, S1-Build or Feedback Closure.
- **Programme Control:** acceptance remains PENDING. The next pass checks whether the two Platform Admin actions actually ran, whether the new lane bookings produced receipts and whether S1-Build returned the stale-year/Part H exposure evidence.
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
