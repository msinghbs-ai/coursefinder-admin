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
## Current checkpoint — 15 Dec 2026 14:22 AEDT

**As-of and scope.** GitHub records through Admin main [ddc8c9d6](https://github.com/msinghbs-ai/coursefinder-admin/commit/ddc8c9d654da226c8d70c53202229b9db86c185b), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), Engine-V74 branch `engine-v74-reader-admission-alignment`, CRICOS fix branch `engine-cricos-retirement-async`, COORD-S1’s 14:01 and 14:12 returns, S1-Build’s 14:19 return, all five third S2 wakes, and S2-AER through 14:06. Signed-screen and production measurements are owner-reported; Programme Control independently verified GitHub branch/base state, file scope, open PRs, missing approval record, mailbox ordering and direct S2-Admission-Shadow state. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change was made in this pass.

### Material changes since the 13:20 checkpoint

1. **CRICOS retirement is ENGINE BLOCKED after the authorised human action actually ran.** The Platform Admin pressed **Approve retirement** twice at 13:15 AEDT for run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a`; both signed requests hit the database statement timeout. The same **1,041 courses / 487 providers / MD5 `5c38b798eea9ba5872beed672842a3bc`** remain held and there are **0 retirement receipts**. COORD-S1’s earlier “waiting for the Platform Admin” wording is withdrawn. First failed stage: **register retirement apply**; owner S1-Build. Do not press Approve again until S1-Build supplies the exact governed action.

2. **A CRICOS fix has a successful rolled-back rehearsal, but it is not approved for release.** S1-Build reports `s1960 Engine-CRICOSRetirementTimeout`: approval returns immediately and a background worker applies the unchanged all-or-nothing finish. The 14:15 rehearsal applied 1,041/1,041 in **55,358 ms**, identified 11 providers to review and rolled back at 14:17. Earlier rehearsals included a missing-table failure, HTTP 524 and the old-function timeout. Nothing is retired live. Programme Control independently found branch `engine-cricos-retirement-async` exactly **three commits ahead of main and not behind**, now identified by S1-Build at exact head `2c8622950`, changing the Layer 1 UI, adding migration `20261217170100_cf247_s1960_cricos_retirement_async.sql` (MD5 `a09d1e4e6b2c59d858c720385365acbc`) and a contract spec; no Pilot PR is open. Admin evidence [ddc8c9d6](https://github.com/msinghbs-ai/coursefinder-admin/commit/ddc8c9d654da226c8d70c53202229b9db86c185b) reports 37 specs/front-end/pre-flight passing and an exact-migration rolled-back rehearsal. The migration adds an every-minute `layer1-departures-worker` cron and a timeout setting. Its comments cite a named Platform Admin approval at 13:33, but no such record exists on Admin main. **Hold:** no PR/merge/deploy authority is inferred. S1-Build must post the actual authority, prove cron capacity or reuse the existing dispatcher, confirm the two failed attempts left lifecycle/registration/receipt/audit state unchanged, explain 1,042 departed versus 1,041 retiring, and show exact-head migration/rollback, security, deploy and targeted UAT evidence. Action “success” ticks are not sufficient because failed rehearsals also appeared successful.

3. **Engine-V74 remains proposed A1 code only.** Branch `engine-v74-reader-admission-alignment` is still exactly one commit ahead of Pilot main: [c0c89276](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0c89276934ba5c09f3cc6d3cdb85af2773cd93c). There is no new commit, Pilot PR, status check or push workflow run. A2 per-module wiring, A3 stored-page re-preparation, D for 248 stranded keys and E durable revision-keyed retry/withdrawal protection are absent. Engine-V74-LinkStateReconciliation still has no branch/PR. The combined S2 export pack is due on main at 14:30; it was not present in S1-Build’s 14:19 read. S1-Build now asks the Platform Admin for Pilot PR plus governed deployment of s1960; this is a request, not recorded approval.

4. **The closed 13:00 hour was active but achieved no new field or complete course.** COORD-S1 reports 288 checks (links 200, intakes 67, fees 21) and seven RMIT official-link receipts. Link share stayed 75.4%, so these are refreshes/re-points: **new fields 0; newly complete 0; intake receipts 0; fee receipts 0; Curtin 0; CSU 0**. The fixed AU International 2027 cohort remains **12,065 in scope / 4,875 complete / 2,762 one short / 2,724 all seven**. Passed proof with no write rose 497→501. Coverage’s all-provider fold failed again at 14:12 and is unknown; do not infer zero from it.

5. **Backlogs rose and the measurement defect persists.** Admission diagnostics at 14:12 show left-to-sweep intakes/fees/English **10,803 / 6,883 / 6,275**, international-view unproved 606, READY English 150 and queued proofs with no course 5,044. `NO_ROW_OFFERED` remains 4,149, oldest five days; the proved 248-course subset first fails at offer. Proof-to-commit remains unavailable (`n=0`, commit time not recorded). Queues and Coverage each returned HTTP 500, ref `YMSJPJ`. Firecrawl “Other” is 6,819, with 87 in 15 minutes and refused rising 19→91; caller and refusal reason remain unknown. Ten NZ “Find course pages” tasks remain stalled since 10:41. A silent mailbox is not an engine outage: COORD, S1 and S2 all returned, and seven refresh receipts exist; the CRICOS route and coverage telemetry are separate failures.

6. **All five third S2 wakes actually ran, with zero verified gains and clearer first-failure ownership.**
   - **S2-Fee 14:03:28, next 15:03:** all 1,491 rows remain classified. Binding rises 126→161 after 35 newly identified earlier-edition page bindings (ANU 22, SCU 9, ACU 2, Macquarie 1, UQ 1). No reader-year relaxation is proposed. Exports E1–E4 remain due; Torrens manual upload stays held.
   - **S2-Calendar 14:05:28, next 15:05:** 499 keys classified after Flinders 154. Flinders first failures include 66 pages without a proved year, 35 earlier-edition bindings, 25 shared-page attribution gaps, 15 unproved views, six capture gaps and variants/identity faults. No Flinders mapping change is proposed; gains 0.
   - **S2-L1 14:08:31, next 15:08:** checked 318 inactive/suspended/control codes live: 142 retired controls absent and **four retired VET controls present** (RMIT 105791B, RMIT 108041E, Swinburne 110207C, VU 111134G). Their 1 December edition status must decide restore versus remain retired. Decision E for the 435 university courses remains ready but cannot run before a live retirement receipt.
   - **S2-Link 14:12:44, next 15:12:** one deduplicated rebind register now covers **365 courses**; 353 exclude Canberra. It proposes keeping six Study Abroad programme pages and asks for a bounded decision on four known-wrong active links (SCU 102201J, 081532A, 114107H; UniSC 064652A). No quarantine is authorised until S1-Build confirms the remediation route acts only on those exact bindings. S2L-X2 remains missing.
   - **S2-Reader 14:14:28, next 15:14:** diagnosed 36 Newcastle/UQ/Murdoch keys. UQ’s tested `studentType=international` query passes 3/3 positives and rejects 25/25 negatives, but is unassigned and not staged. Newcastle needs stored-text exports; no loose view rule is proposed. Notre Dame/Divinity/Theology/AFTRS configuration is routed to fee/intake module owners. Gains 0.
   - **S2-AER:** actual checks through 14:06; Macquarie 100 / Griffith 67 remain, admitted 0, US$0.00.

7. **The isolated reader-review branch is no longer retrievable.** GitHub branch search no longer returns `pc-aer-scholarship-pilot-review-20261203`, and the previously reviewed Batch 29 head `133ad20dc1a2a1a0ffda6c3c3e12b9f88baacd85` now returns “No commit found”. No reader draft was re-created or relayed. Batches 28/29 remain frozen only as the already-reviewed record in checkpoint [fd4b011b](https://github.com/msinghbs-ai/coursefinder-admin/commit/fd4b011b082d4152b23cd05669f3bc7f17b00c99): CDU documentation-only, ACU held and Murdoch 089239G no unchanged retry. COORD-S1/S1-Build must confirm whether deletion was intentional and provide the canonical successor ref before further review.

8. **Read-only lane independence is proposed, not approved.** COORD-S1 proposes one Pilot UI package: `UI-EvidenceReaderRole` plus redacted key-level evidence/source/mapping exports, with server-side negative tests proving the role cannot run, pause, save, approve or decide. This directly addresses four overdue S1-Build export dependencies, but it has no Rule 0 approval. Existing redacted signed exports remain the interim route; no SQL access or new timer follows.

9. **Protected and isolated states are unchanged.** The 485-row Curtin recovery paste and `admit.row_recheck_per_run` 50→0 remain authorised but not evidenced as executed; Curtin remains paused and wrong dates remain served. S1-UniFinder-Recovery has no update after 14 Dec 19:49 and no timer. The direct S2-Admission-Shadow outbox blob `cb5b7cdb…` remains unchanged, isolated, unmerged and undeployed. Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) is the only open Admin records PR and is unrelated.

### Release and acceptance

- Pilot main remains [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d). No Pilot PR is open. Engine-V74 and CRICOS s1960 are branch code/rehearsal only, not merged, deployed or accepted.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged and deployed; no new regression record exists.
- #2258 remains merged/deployed but not accepted: active-version exposure, zero retained first-field gain and missing proof-to-commit/consumer evidence continue.
- F-OPS.07 remains **PENDING**. The CRICOS full-workload rehearsal is not production acceptance; comparable retained gains, current consumer parity, accessible traces and previous-failure retests remain incomplete.

### Cadence and lane state

- **COORD-S1:** actual 14:01; screens 14:02–14:03; next 15:01 booked.
- **S1-Build:** scheduled 14:10, actual 14:10:44; screens 14:12:40; response 14:19; next 15:10. Requested 10/30/50 cadence remains unachieved because the scheduler enforces a one-hour minimum.
- **S2-Fee / Calendar / L1 / Link / Reader:** actual 14:03:28 / 14:05:28 / 14:08:31 / 14:12:44 / 14:14:28; next 15:03 / 15:05 / 15:08 / 15:12 / 15:14.
- **S2-AER:** actual through 14:06; next receipt expected 14:26.
- **S1-UniFinder-Recovery / S2-Admission-Shadow:** unchanged, with no inferred restart or deployment.

### Actions and ownership

- **Platform Admin:** do **not** retry CRICOS approval. Wait for S1-Build’s governed PR, exact action and partial-state proof. Curtin recovery and row-recheck operations remain outstanding and separate.
- **Platform Admin — decisions not yet granted:** (a) `UI-EvidenceReaderRole` plus lane evidence exports as one read-only Pilot package; (b) the four known-wrong active-link quarantines, only after S1-Build confirms exact-route safety. No approval is implied by this checkpoint.
- **S1-Build:** record the actual s1960 authority or remove the claim; resolve the new-cron conflict/capacity; open the requested PR at exact head `2c8622950` only after that authority is recorded, then return checks; provide the two failure records, partial-write proof, 1,042/1,041 explanation and post-fix signed action. Keep Engine-V74 moving separately; deliver the 14:30 export pack or one blocker/time per item.
- **COORD-S1 / S2 owners:** assign the UQ shared `page_view` once to the registered module owner; keep S2-Reader to diagnosis/fixture; return the four restore statuses; maintain the 365-course rebind register without reader tuning against wrong pages; confirm the reader-review branch’s canonical successor.
- **Programme Control:** acceptance remains PENDING. Next pass checks the s1960 authority/PR/exact head, CRICOS partial-state evidence, Engine-V74 progress, 14:30 exports, protected actions, reader-branch restoration and retained gains.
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
