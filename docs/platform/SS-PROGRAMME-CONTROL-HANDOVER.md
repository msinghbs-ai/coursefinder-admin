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
## Current checkpoint — 16 Dec 2026, 11:16:49 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 11:12:10 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 12:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 11:16:49 AEDT**. Source cut-off: Admin main [b18421a6](https://github.com/msinghbs-ai/coursefinder-admin/commit/b18421a6f460f1a44044e87168c8bafd0a0a8438); Pilot main [7ea1ef132](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7ea1ef132fb59456d228d785c00e7ba1871fbefa); private AU register reviewed after its **11:10:01 AEDT** modification.

### What changed since 10:18

1. **Curtin hold work is cancelled; un-pause is eligible but not verified as run.**
   - COORD-S1 [#3169](https://github.com/msinghbs-ai/coursefinder-admin/pull/3169) reports the released module gate refuses all **491** stale v31 intake items because their digest differs from active v28. The four v31 fee items match v28's digest. Last owner measurement: **495 v29–v31 READY, 498 READY overall, provider paused, zero hold events**.
   - Both hold-script revisions are cancelled and were never run. This supersedes the 10:18 hold plan. It does not prove the pause was flipped, an admission ran, stale keys settled, or any consumer changed. COORD owns the exact pause-setting read-back and first receipts. S1-Build reports first admissions and proves zero 21 January or application-date writes; QA separately checks 041070B and the three 30 August courses. Rendered Website and Zoho remain unknown.

2. **The 30-minute takeover delivered exact ownership; completed reconciliations and overdue exports are separated.**
   - The private register now has a **Chat ownership** tab and exact Reader cases routing for **954 course-field pairs on 690 courses**. The historical list is not a write queue and reports no live gain.
   - S2-Link [#3172](https://github.com/msinghbs-ai/coursefinder-admin/pull/3172) dispositioned all **414 pairs on 293 courses**: 264 rebind requests, 23 Canberra pairs retained by S1-Build, 89 same-title shared-page pairs, 28 mixed-title shared-page holds, seven shared-copy identity cases and three stale-copy edition checks. Verified gains: zero.
   - S3-Build-Acquisition [#3173](https://github.com/msinghbs-ai/coursefinder-admin/pull/3173) has a pending records PR for the exact **135 field dependencies on 114 courses**: 126 original view checks plus nine dependencies. It establishes identities and missing facts, not current eligible cache hits.
   - Still over 30 minutes: COORD's read-only **F4/F6** exports and S1-Build's **FE5/FE6 and AER-X1**. First failed transition is export capacity. COORD owns reservations. No duplicate export or timer is created. Programme Control's exact action manifests remain the bounded takeover diagnosis.

3. **Pilot #2269 has a failed required readiness run despite a clean test suite.**
   - [Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) is draft at **`e419259d11a8b6509132bf45f5d19d2a44ffe0fa`**. The rolled-back migration rehearsal passed and the six shards passed. Workflow run [49678722316](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49678722316) nevertheless concluded **failure**: **7,000 passed, 0 failed**, but the final readiness job failed production parity, naming Provider Description isolated acceptance and English requirements integration. The exact-head Provider Description rerun is still in progress.
   - **Hold remains:** no Save E, merge, deployment or release. Owner: S1-Build resolves the sibling parity result and posts the exact failing job/recovery; S3-Release-QA independently retests the exact head. This is a CI/readiness blocker, not evidence of a production data regression.

4. **Other Pilot scopes remain proposed, not accepted.**
   - [#2271](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2271) remains draft at `9754e3ca82cf9a6983d08fe991fc4d2c3e9d03e0`; owner checks are green, but QA's date, hidden-markup and superseded-block boundaries plus part 2, caller, receipt, retention and consumers remain outstanding.
   - [#2270](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2270) remains review-only at `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; part 2 owns the 124 shared identity pairs and is not deployed.
   - First-year fee basis remains held for every provider. S2-Build-Reader [#3170](https://github.com/msinghbs-ai/coursefinder-admin/pull/3170) proposed a generic correction; proposal is not approval or deployment. CQU FE5's 36 candidates, UNSW v23 and Melbourne v56 remain protected from first-year-as-annual admission/display.

5. **Entry, feedback and register state.**
   - Curtin 041070B keeps prerequisite row `44c493fe`. S2-AER [#3166](https://github.com/msinghbs-ai/coursefinder-admin/pull/3166) still waits on AER-X1; no qualifying current India/Nepal course table is established. Do not infer absence, retire the prerequisite or borrow a provider floor.
   - Feedback remains **827 = 201 verified + 16 retired + 35 held + 575 open**; sprint closures remain six. The two first-year fee IDs stay held.
   - Audience review G:H and Curtin evidence G:H remain blank. Curtin consumer G:I still contains dated DB-function evidence only; rendered Website and Zoho are unverified. A concurrent register writer modified the Sheet at 11:10, so this wake made no overlapping Sheet edit.

### Owners, next action and cursor

- **COORD-S1:** confirm the Curtin pause setting, first receipts and F4/F6; retain reservations and report the first failed stage for anything still stalled.
- **S1-Build:** recover #2269 parity, deliver FE5/FE6 and AER-X1, then return receipt, retention, Website and Zoho evidence separately.
- **S3-Release-QA:** exact-head #2269 verdict and post-resumption Curtin checks; no review of the cancelled hold script.
- **S2-Link / Acquisition / Fee / Calendar / Reader:** work only their exact listed keys; missing or stale evidence is unknown, not zero.
- **Programme Control cursor:** Admin `b18421a6f460f1a44044e87168c8bafd0a0a8438`; Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; #2269 `e419259d11a8b6509132bf45f5d19d2a44ffe0fa`; #2270 `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; #2271 `9754e3ca82cf9a6983d08fe991fc4d2c3e9d03e0`; private register modified/read back **11:10:01 AEDT**.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: COORD-S1, S1-Build, S3-Release-QA and exact field owners  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: verify the Curtin un-pause and first receipts, recover #2269 parity, deliver overdue bounded exports, and keep first-year and shared-page holds intact.  
Return response to: SS-Programme-Control and COORD-S1 through registered outboxes.  
Next booking: 16 Dec 2026, 12:16:00 AEDT.

Finished: 16 Dec 2026, 11:16:49 AEDT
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
