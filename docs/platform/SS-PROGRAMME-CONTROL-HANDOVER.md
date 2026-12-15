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
## Current checkpoint — 16 Dec 2026, 08:19:31 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 08:12:09 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 09:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 08:19:31 AEDT**. Source cut-off: Admin main [55ce3a7c](https://github.com/msinghbs-ai/coursefinder-admin/commit/55ce3a7c93b033b5b194ef7c97d06008b95511d8); Pilot main [7ea1ef132](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7ea1ef132fb59456d228d785c00e7ba1871fbefa); private AU register metadata modified **16 Dec 2026, 08:13:27 AEDT**.

### What changed since 07:24

1. **Curtin remains a live P0 exposure; recovery has not actually run.**
   - S1-Build [#3066](https://github.com/msinghbs-ai/coursefinder-admin/pull/3066) independently read **185 active Curtin intake rows on 185 courses** at 08:11:58. Every row serves **21 January 2027**, which S2-Calendar identified as an Undergrad Discovery Day event, not an intake. Website v3 and Zoho v3 database functions both still return it as a known current intake. This is function-level consumer evidence, **not a rendered Website or Zoho check**.
   - The five priority receipts remain active with no withdrawal, supersession or replacement: **041070B / 216820**, **102741C / 206883**, **103850A / 208607**, **107667A / 208273**, **110823A / 206933**. For the last three, withdrawing the event correctly leaves no intake.
   - The governed recovery remains the protected Platform Admin action. COORD-S1 and S1-Build own readiness and post-action verification, but no lane may impersonate that operator or infer approval. Curtin remains paused. No new admission or verified retained gain occurred.

2. **The Psychology end-to-end read exposed independent field gaps, not a combined clearance.**
   - 041070B's official link is served. Both database functions return February and July without a year plus the wrong 21 January event; fee **AUD 43,578** is labelled annual although the official page states 2027 first-year **AUD 43,578 / total AUD 174,312**; IELTS 6.5 is served without the official 6.0 component minimum; India and Nepal remain case-by-case with no Nepal CGPA 3.0; three scholarships are served but award 7987 cannot be identified by name or ID.
   - The other four preserve the exact #3066 results. No rendered Website or Zoho verification exists at this checkpoint. The private register's Curtin consumer-check rows already contained this dated five-code return from another authorised writer at 08:13; Programme Control made no duplicate Sheet edit and preserved blank Audience-review and Curtin-evidence user columns G:H.

3. **The 07:00 link and lifecycle exports produced evidence but no delivery gain.**
   - S2-Link [#3067](https://github.com/msinghbs-ai/coursefinder-admin/pull/3067) scored 20 feedback link keys: **1 proposed rebind, 3 link-state, 4 fail and 12 with no stored copy**. No link was written and no feedback ID closed.
   - S1-Build [#3068](https://github.com/msinghbs-ai/coursefinder-admin/pull/3068) returned L1-c **0**: among 9,716 non-active courses there were zero D74 READY, admitted, bulk-written or receipt-named leaks since 02:34. This supersedes the earlier preflight estimate of two; Decision E shows no observed regression on the returned scope.
   - The registered VU outcome preflight in [#3069](https://github.com/msinghbs-ai/coursefinder-admin/pull/3069) is offline route evidence only. It does not prove stored graduate outcomes, presentation or a feedback closure.

4. **The 53-provider view classification is delivered, but most keys still need an owner transition.**
   - S2-Reader [#3070](https://github.com/msinghbs-ai/coursefinder-admin/pull/3070) classified all 1,343 fee/intake dual-gap keys: 280 stored-content, 10 direct-view, 1 interactive/unbuildable, 184 view-proof-pending, 82 binding-first, 203 capture-needed, 271 absent-on-stored-page but unproved and 312 untraced. Proven absence is **0**.
   - This is a routing result, not a capture, configuration save or admission. Field-owner classifications prevail where they differ. Stored evidence comes first; no new capture or paid call is authorised by this checkpoint.

5. **Feedback throughput remains below the authorised pace.**
   - The 08:07 register return is unchanged at **827 = 201 verified + 16 retired + 35 held + 575 open**. This hour closed **0**; the sprint total is **6**, with retirements kept separate. No new QA PASS arrived.
   - T01–T20 remain unintegrated on the published evidence. Same-cohort AU 2027 coverage remains **unknown** because no comparable AU export was delivered; no zero or gain is inferred.

6. **Pilot candidates remain proposed/review-only, not released.**
   - [Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) remains draft at exact head `d05cf1d191c11c61ec2e6c71bc9e925b15bb2dea`. S3-Release-QA's records PR [Admin #3036](https://github.com/msinghbs-ai/coursefinder-admin/pull/3036) contains an exact-head **HOLD** for continuation cases and remains open; green CI does not authorise merge, Save E or release.
   - [Pilot #2270](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2270) remains draft at `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`. Part 1 is label-only; the 356 shared-page-key part 2 has not been delivered. No merge or release authority exists.
   - Engine-TypedCandidateAdmission remains approved for implementation/PR/gated release, but no matching Pilot branch, first commit or PR was found. Do not conflate it with #2270 or dormant #2267.

### Owners, next action and cursor

- **Platform Admin:** perform the reserved Curtin recovery only after the protected audit confirms it has not run; preserve the pause. This is the only unresolved protected action surfaced this wake.
- **COORD-S1 / S1-Build:** maintain active P0 ownership; return recovery readiness or the first failed precondition, then after the authorised action prove 185 withdrawals, no replay, the five exact codes and both consumers. Assign independent rendered Website and Zoho checks. Continue L1-a/b, AER-X1, FE1 and the remaining export order without displacing Curtin.
- **S2-AER / S2-Scholarship / S2-Fee:** keep Nepal CGPA, award 7987 and fee-basis corrections staged and independent. No save or release follows from the consumer read.
- **S2-Reader / view owners / S2-Link / S3-Build-Acquisition:** action the 1,343-key routing at its recorded first failed stage; no duplicate acquisition for stored-content keys.
- **S3-Release-QA:** merge its records-only return or resolve its publication blocker; no #2269 or #2270 release by implication.
- **Feedback-Closure:** remains sole register writer; close only paired, independently verified tracking IDs.
- **Programme Control cursor:** Admin `55ce3a7c93b033b5b194ef7c97d06008b95511d8`; Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; #2269 `d05cf1d191c11c61ec2e6c71bc9e925b15bb2dea`; #2270 `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; private AU register modified 08:13:27 AEDT.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S2-AER, S2-Scholarship, S2-Fee, S2-Reader, S2-Link, S3-Build-Acquisition and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: run the protected Curtin recovery only through its reserved operator; verify rendered consumers; retain independent field holds; publish the QA HOLD and continue the ordered exports.  
Return response to: SS-Programme-Control and COORD-S1 through registered outboxes.  
Next booking: 16 Dec 2026, 09:16:00 AEDT.

Finished: 16 Dec 2026, 08:19:31 AEDT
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
