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
## Current checkpoint — 15 Dec 2026 12:25 AEDT

**As-of and scope.** GitHub records through Admin main [ce6a4389](https://github.com/msinghbs-ai/coursefinder-admin/commit/ce6a43893734a5cc16e6eceb8bf65a8ebaa852b7), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), COORD-S1’s 12:01 record, S1-Build’s 12:25 return, the five S2 first scheduled wakes and S2-AER through 12:06. Signed-screen and production measurements are owner-reported; Programme Control independently verified the GitHub states, approval boundaries, open PRs and mailbox ordering. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change was made in this pass.

### Material changes since the 11:58 checkpoint

1. **All five S2 schedules actually fired once; that proves the schedules, not a gain.** S2-Fee ran 12:03:28 (next 13:03), S2-Calendar 12:08:14 after its 12:05 booking (next 13:05), S2-L1 fired 12:08:44 and was handled 12:13:36 (next 13:08), S2-Link ran 12:12:36 (next 13:12), and S2-Reader ran 12:14:19 (next 13:14). Their pinned worklists reconcile to **1,491 fee / 1,199 calendar / 764 Layer 1 / 2,598 link / 1,343 reader** records and all reported checksum matches. Verified first-cycle gains are **zero**. This replaces the prior “booked only” state. S2-AER separately ran at 11:26:38, 11:46:32 and 12:06:38 with Macquarie 100 / Griffith 67, admitted 0 and US$0.00.

2. **Two Engine-V74 authorities now have different boundaries.** Under [PC-V74-20261215-01](https://github.com/msinghbs-ai/coursefinder-admin/commit/8986c5ffbab051fcf67cf713d0bd187fbf5d6456), Engine-V74-ReaderAdmissionAlignment is approved for implementation, a Pilot PR and governed deployment only after exact-head checks; S1-Build acknowledged it at 12:25 and says work starts now, but no branch, first commit or Pilot PR is yet evidenced. Under [PC-V74-20261215-02](https://github.com/msinghbs-ai/coursefinder-admin/commit/e136f7baa3397336eba99781220587520fbb1373), Engine-V74-LinkStateReconciliation is approved for **implementation and a separate Pilot PR only**. It must stop before merge or deployment. Its bounded scope is the 484 automatic no-page conflicts and idempotent enrolment of nine eligible new registrations, preserving manual locks and confirmed exceptions; the 52 consistent automatic outcomes are negative controls. A combined change must not broaden the link authority. S1-Build has not yet acknowledged this second approval.

3. **The first S2 passes name useful work, but still expose the same first failed stages.** S2-Link found 417 queued, 64 found and 3 blank search states conflicting with automatic no-page, plus nine registrations that never entered search; 835 further cases remain queued with no outcome. S2-Reader split 291 untraced cases into U1 no mappings 147, U2 mapped/linked but never checked 24, U3 link not verified 63 and U4 one field checked/other untraced 57; its stale-year fixture passes 13/13 versus 6/13 current. S2-Calendar assigned 105 La Trobe/Griffith keys but corrected the La Trobe projected gain to about zero until international-view evidence exists. S2-Fee prepared ten UNSW **2026** fallbacks, not 2027 gains; Torrens’ 2026 third-party CDN schedule remains a Platform Admin source-policy decision. S2-L1 classified the 435 university departure subset as 399 retirement proposals, 11 identity/audience cases and 25 cases with manual-edit history. Configuration remains with the S2 owners; shared executable faults go to S1-Build.

4. **CRICOS freshness and button scope are now reported, but the protected action remains held for one reconciliation.** S2-L1 reports the current published resource is still the 1 December edition. S1-Build reports the displayed 2 December run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a` recomputes **1,041** active memberships at approval (course-id MD5 prefix `5c38b798…`), cannot retire a subset and cannot accidentally apply the 17 November plan. It reports **0 active locks** among the 1,041, while 455 have manual-edit history; the 25 previously called locks are in that historical class. Retirement changes lifecycle/register status, not the edited fields. All five runs since 4 November were manually started; “Weekly / Next” is a display defect while the effective interval is 30 days. COORD-S1 and S2-L1 must reconcile the 25 historical cases against standing protections and confirm the 1,041 digest immediately before returning one decision. **Do not press either run yet.** The projected post-action cohort remains 11,630 in scope / 4,865 complete until an authorised action and downstream consumer checks actually run.

5. **Comparable delivery remains flat and the closed-hour activity produced no first-field gain.** The signed AU International 2027 fixed cohort remains **4,875 complete / 2,762 one short / 2,724 all seven**. The closed 11:00 hour recorded three intake receipts — CQU 083579C twice and Murdoch 098366D once — all from newer-than-active mappings; Curtin 0, CSU 0 and first-2027-intake gain 0. The active-version exposure therefore continues until Engine-V74 ships. CSU 029254F remains withdrawn with Session 1/2 retained and no readmission evidenced. Coverage numbers are owner-reported from the 11:53 snapshot, not independently re-queried in this pass.

6. **The shared engine stall is clearer, while telemetry is less reliable.** `NO_ROW_OFFERED` is 4,149 with an oldest age of five days; the 248 judged courses lacking a 2027 intake are the proved stranded subset, with first failed stage **offer**. Curtin READY intakes remain 319 and `MAPPING_VERSION_NOT_QUALIFIED` rose 257→263. The Coverage fold failed for a third consecutive hour (ref `9DR2T4`); Health, Queues and Coverage returned HTTP 500 and proof-to-commit matched n remained zero. Held keys, including Curtin 095949E, are re-touched every 3–4 minutes without an attempt or write, but the responsible path remains unknown. Firecrawl “Other” increased by about 427 in the hour and ten New Zealand page-search tasks have not progressed since 10:41; both initiators are unknown. These are telemetry/ownership gaps, not evidence of zero work or an engine outage.

7. **Curtin and row-recheck are still authorised but not evidenced as executed.** The unchanged 485-row Curtin recovery paste, rollback and H1–H9 verification remain reserved to the Platform Admin’s signed-in session; wrong dates remain canonical and served. `admit.row_recheck_per_run` was not readable this hour. The disappearance of the VU loop after 11:11 does not prove the setting changed. Treat the setting and recovery as not run until timestamped audit and read-back evidence exist.

8. **Silent and isolated lanes remain distinct from runtime state.** S1-UniFinder-Recovery has no mailbox update after 14 Dec 19:49 and no timer; do not infer restart or outage. The direct S2-Admission-Shadow outbox blob `cb5b7cdb…` remains unchanged since 14 Dec 19:40; its branch is isolated, unmerged and undeployed. Reader Batch 27 remains unmerged on head [b20cf8e5](https://github.com/msinghbs-ai/coursefinder-admin/commit/b20cf8e5204f9c5c335ab9972e199349580d4399).

### Release and acceptance

- Pilot main is unchanged since [#2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258), and no Pilot PR is open. #2258 is merged and deployed but not accepted: the measured cycles contained wrong Curtin rows and no first-intake gain.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged, deployed and previously verified; no new head or post-merge failure exists.
- Neither Engine-V74 approval is a deployed release. ReaderAdmissionAlignment is acknowledged/start declared only; LinkStateReconciliation is routed and limited to implementation/PR only.
- Curtin v33 and CSU v16 remain staged only. Neither is saved, qualified, active or deployed.
- F-OPS.07 remains **PENDING**: Curtin recovery and active-version correction have not run; source correctness, retained gains, current consumer parity, proof-to-commit latency and two comparable productive cycles are absent.

### Cadence and lane state

- **COORD-S1:** actual 12:01:45, signed Coverage read 12:03:29 from the 11:53 snapshot; next 13:01.
- **S1-Build:** scheduled 12:10, actual 12:11:01, screens 12:13:17, response recorded 12:25; next 13:10. Requested 10/30/50 cadence remains unachieved.
- **S2-AER:** actual through 12:06:38; next booked 12:26.
- **S2-Fee / Calendar / L1 / Link / Reader:** first scheduled wakes all actually ran; next 13:03 / 13:05 / 13:08 / 13:12 / 13:14.
- **S1-Feedback-Closure:** Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) remains open, owned by that lane and not edited by Programme Control. Drive register closure is not inferred.

### Actions and ownership

- **Platform Admin — outstanding authorised operations:** apply `admit.row_recheck_per_run` 50→0 through the signed-in settings session and run the unchanged 485-row Curtin recovery paste through its reserved signed-in path; return timestamps and read-backs. Keep Curtin paused.
- **Platform Admin — CRICOS:** do not press the 2 December or 17 November banner until COORD-S1/S2-L1 reconcile the 25 historical-edit cases, standing protections and current 1,041 digest. If cleared, the route is all-or-nothing and only the 2 December run may be returned as the single action.
- **Platform Admin — open policy choices:** whether Curtin research terms count as intakes; whether Torrens’ first-party-branded but third-party-hosted 2026 schedule qualifies as the provider’s own document; and the previously requested Curtin trimester preparation/staging boundary.
- **S1-Build:** return the ReaderAdmissionAlignment branch and first working commit, then its Pilot PR; implement LinkStateReconciliation in a separate PR-only scope; supply S2L-X1 before 13:01; diagnose the Coverage fold, held-key retouch path, Firecrawl/NZ ownership and row-recheck audit; keep CSU recurrence monitoring active.
- **COORD-S1 / S2 lanes:** reconcile CRICOS protection/digest; retain the worklist denominators; report gains separately from reclassification/corrections; advance owned configuration without treating staged drafts as active.
- **Programme Control:** acceptance remains PENDING. Next pass checks actual Engine-V74 commit/PR evidence, the 13:01 ownership returns, CRICOS readiness, protected actions and comparable gains.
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
