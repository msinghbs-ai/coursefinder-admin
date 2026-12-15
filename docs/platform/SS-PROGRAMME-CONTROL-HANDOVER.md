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
## Current checkpoint — 15 Dec 2026 16:31 AEDT

**As-of and scope.** GitHub records through Admin main [45fc727a](https://github.com/msinghbs-ai/coursefinder-admin/commit/45fc727a6e1c351e6a4e0e269cdc4b9d8087825d), Pilot main [9d7b9903](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d), COORD-S1’s 16:21 return, S1-Build’s 16:10:37 telemetry / 16:12:42 screens, S2 wakes through S2-L1 16:28, S2-Calendar 16:25, S2-Fee 16:23 and S2-Reader 16:14, S2-AER through 16:06, S1-Build’s 16:27 ownership return and COORD-S1’s 16:29 roster reconciliation. Programme Control independently verified PR state, branch divergence, the merged migration/spec diff, the targeted deployed-UAT status, reader-review Batch 31 and the unchanged isolated S2-Admission-Shadow blob. Production and signed-screen measurements below remain owner-reported unless stated otherwise. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, approval, retirement, Layer 4 action, schedule creation or deployment was made in this pass.

### Material changes since the 15:21 checkpoint

1. **s1960 is merged and deployed; the one human action is now handed back, but nothing has retired yet.** Pilot [#2261](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2261) merged at 16:09:33 with merge [9d7b9903](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d). S1-Build reports live dry run, six test-evidence shards, Security gates and Deploy on merge succeeded; Programme Control independently sees the targeted deployed-UAT status succeeded at the merge SHA. Live read-back reports migration `20261217170100`, worker `layer1-departures-worker` active and idle, 23/140 active cron jobs, 600,000 ms job-local limit, empty approvals table and the sync-trigger change live. The held plan remains **1,041 courses, md5 `5c38b798…`, zero retired and no open approval**. COORD-S1’s signed 16:2x screen shows the held row and Approve retirement offered. **Platform Admin may press Approve retirement once in their own signed-in Layer 1 Register now, before any Check source or Run now.** The request should return immediately; actual application is expected on the following worker ticks. COORD-S1 then runs R1–R8 and reports applied/failed, retained counts and consumer results. Deployed is not executed or accepted.

2. **Two review findings entered the deployed file; one is a records correction and one remains a separately governed gap.** The migration header, setting reason and contract guard still cite an unsupported 13:33 authority even though the PR body correctly cites [PC-V74-20261215-06](https://github.com/msinghbs-ai/coursefinder-admin/commit/29fa18ec10b6fa52eef0aa61583edcd68a575cd9). COORD-S1 assigned an Admin records correction; the applied migration stays unchanged. The target selector also hard-codes CRICOS. For this exact run rehearsal and live read-back report the same 1,041-course md5, so COORD-S1 did not block the action; generalising the scheme remains a Rule 0 item 7 gap requiring a separately named Pilot PR. The shared course-trigger change still needs the first comparable ordinary-hour before/after enqueue result after 18:00. Future-dated S1 headings remain a records defect.

3. **The fixed AU cohort and closed-hour outcome are unchanged despite 57 refreshed links.** AU International 2027 remains **12,065 courses / 4,875 priority complete / 2,762 one short / 2,724 all seven**. Closed 15:00–16:00: **761 checks; 62 link receipts over 57 course-fields** (Victoria University 49, Sydney 8); **new fields 0, newly complete 0, fee receipts 0, intake receipts 0; no regression reported**. The 16:12 all-provider Coverage fold timed out, so its rolling throughput and completeness are unknown rather than zero. Current Website/Zoho parity remains unknown: last signed read-back was 11:21, before this deployment.

4. **No new eligible input reached the writer; persistent engine and telemetry gaps remain.** At 16:12 the 99 new keys were 98 already-filled fields plus one unbound course. `NO_ROW_OFFERED` intakes remain **4,149**, oldest five days; the proved 248-course subset still first fails at offer and item D has not started. Left-to-sweep intakes/fees/English are **11,331 / 6,944 / 6,365**. READY intakes remain 371, all paused Curtin and fenced. Proof-to-commit remains unmeasurable (`n=0`, commit time not recorded). Held keys are re-touched without a new attempt or receipt; cause remains with S1-Build. Queues and Coverage each returned one HTTP 500; the timeout reference changed to `GEKZ32`. A silent or timed-out screen is not evidence of an engine outage.

5. **Firecrawl is still a confirmed capture stop with incomplete billing evidence.** The reserve banner persists; “Other” moved 6,915→6,916 while refused calls rose 346→663 in the hour. Paid page reads and site maps remain stopped until 1 January. Balance, reserve, exact stop time, whether authorised on-demand capture is refused and caller attribution for the refusals remain unknown and already routed to S1-Build. Stored-copy work may continue; no reserve, plan, cap or settings change is authorised.

6. **Requested and achieved cadence are now distinct and evidenced.**
   - **COORD-S1:** 20-minute chain achieved; actual 16:01:43 and 16:21:26, next 16:41.
   - **S1-Build engineering:** one sequential 20-minute chain at :10/:30/:50; first engineering return delivered A2/export work. The separate telemetry check remains hourly (scheduled 16:10, actual 16:10:37; next 17:10), so it does not prove engineering activity.
   - **S2-Fee / Calendar / L1 / Link / Reader:** first 20-minute wakes actually ran at 16:03:28 / 16:05 / 16:08:36 / 16:12:44 / 16:14:22. S2-Fee then actually ran at 16:23:38 and booked 16:43; S2-Calendar then actually ran at 16:25:39 and booked 16:45; other next bookings are 16:28 / 16:32 / 16:34. S2-AER ran 15:26, 15:46 and 16:06; next 16:26. No duplicate chain is evidenced.

7. **Engine-V74 progressed to A2 but is not release-ready.** Branch `engine-v74-reader-admission-alignment` has A2 [14614c2fa](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14614c2fa), with per-module writer checks and a passed rolled-back dry run (reported md5 `0dde0fde`). It is now **diverged: two commits ahead and one behind Pilot main** because s1960 merged first; no PR is open. S1-Build must reconcile main and preserve migration order before exact-head checks. A3, D, E and LinkStateReconciliation remain open. At 16:27 S1-Build acknowledged PC-V74-PARALLEL-01 and proposed releasing five scopes to S2-Build-Reader and S3-Build-Links/Acquisition/Registers/DataOps only after COORD-S1 confirms each named owner. COORD-S1 registered the six lanes and designated disjoint reservations at 16:29, but none is cleared: each still lacks its own direct Platform Admin paste, main-branch outbox acknowledgement, workspace proof, named Rule 0 authority and accepted reservation. Ownership has **not transferred** and S1-Build remains responsible meanwhile. C, RegisterLifecycle and CoverageDiagnostics have no named Pilot approval. Export pack part 1 delivered E4, Wollongong/Griffith/La Trobe page views and AUT 054670D’s route history. Part 2 (E1–E3, Calendar keys and S2L-X2 items 2–4) remains due.

8. **S2 evidence now distinguishes proposals, ownership and first failed stages.**
   - **AUT 054670D:** stored own-host evidence exists, but neither link route ever received the course; first failure is dispatch. COORD-S1 assigned one governed existing-route run to S1-Build under the Batch 30 controls. Proposed gain 1; ran 0; verified gain 0.
   - **Wollongong:** the proposed page-view delta was withdrawn because active mappings already declare the international view. Of 38 keys, 30 have no stored international copy, five are capture-variant mismatches, two need stored text to test marker/window configuration and one is a legacy binding. Capture-dependent work remains held; no configuration save.
   - **USQ Sydney:** COORD-S1 assigned the tested `studentType=international` view to S2-Reader, staged only; up to three reads, gain unknown.
   - **S2-Fee:** E4 proves six providers already have active 2027 own-domain schedules, so its registration proposal is withdrawn. **Seventy-three fee keys** now first fail at the schedule route (VU 21, Newcastle 20, Federation 14, Flinders 12, CDU 4, ACU 2); E5 asks whether each CRICOS is loaded, offered and written/held. Proposed gain up to 73; ran 0; verified gain 0.\n   - **S2-Calendar:** Griffith’s staged view was withdrawn because active v15 already declares `location=intl`; its 48-key gap is missing stored international copies. La Trobe’s 31-key gap is also engine acquisition, not configuration. In UTS Batch 7, 46/50 keys have an international copy but no intake rule match; up to 46 remain proposed pending bounded stored-text evidence. Ran 0; verified gain 0.\n   - **S2-L1:** the 16:28 return isolates ten current-register courses created with `open_to_international=null`; first failure is Layer 1 apply. Its configuration-driven null-only proposal is owned by S1-Build **only after a new named Rule 0 approval**; no branch/write is authorised. The 16:08 successor-exposure review says at most one field (Griffith intake) is at stake across the 435 scoped university retirements; ten complete retirements remain an expected scope change, not regression evidence.
   - **S2-AER:** Macquarie 100 / Griffith 67 remain proposed/held; admitted 0.
   - **S1-UniFinder-Recovery:** no update after 14 Dec 19:49 and no timer; silence is not restart evidence.

9. **Reader Batch 31 is new, bounded and not yet executed.** Review head [452436b2](https://github.com/msinghbs-ai/coursefinder-admin/commit/452436b291100fb4c5bfdcc1a519085c7b71cc8e) identifies ten Adelaide University IELTS rows whose overall score already matches and whose four component scores are blank. The exact pinned job reports 12 supersession proofs across ten selected courses, two same-value duplicate controls and one already-filled control; projected result is 10 in-place supersessions, zero new English rows. Mapping v19 was originally qualified on an older build, while the proof uses build `8932310b5ecc`; that difference, audience/identity, evidence hashes, registrations, protections, receipts and write stop must be revalidated by the authorised integration route. Programme Control does not authorise the draft’s SQL/RPC snippet. COORD-S1 assigns only the existing governed English writer to S1-Build after a non-manual authorised recheck; different cohort/build/hash remains held.

10. **Protected and isolated states remain.** Curtin recovery paste and `admit.row_recheck_per_run` remain authorised but not evidenced as executed; wrong Curtin dates remain served. The direct S2-Admission-Shadow outbox blob `cb5b7cdb…` is unchanged, isolated, unmerged and undeployed. `UI-EvidenceReaderRole`, four active-link quarantines and the 123 conjoint-state extension remain proposals. Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) is the only unrelated open PR.

### Release and acceptance

- s1960 is **merged and deployed**, but the real retirement has **not run**. Acceptance waits for applied/failed evidence, exact retained counts, provider review, R1–R8 and consumer parity.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged/deployed; no new regression record exists. #2258 remains deployed but not accepted.
- F-OPS.07 remains **PENDING**. Proposals, rehearsals, refreshed receipts and a deployed but unused route are not acceptance.

### Next ownership

- **Platform Admin:** press **Approve retirement once** on the held CRICOS row now; do not press Check source or Run now first. Await COORD-S1’s applied/failed and R1–R8 return. No other approval is implied.
- **COORD-S1:** observe the approval/application, run R1–R8 only after applied, enforce the six builder-clearance gates and release order, assign Batch 31 once and keep proposed/staged S2 work distinct from saves and gains.
- **S1-Build:** execute the assigned existing link route for AUT after controls; revalidate and, if exact, run the existing governed English supersession route for Batch 31; correct s1960 Admin records; reconcile the diverged Engine-V74 branch; deliver part 2; trace Firecrawl refusals, held-key re-touches and `GEKZ32`.
- **Programme Control:** acceptance remains PENDING. Next pass checks the actual retirement, R1–R8/consumers, ordinary-hour trigger comparison, Engine-V74 exact head, Batch 31 outcome, Firecrawl evidence and retained AU gains.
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
