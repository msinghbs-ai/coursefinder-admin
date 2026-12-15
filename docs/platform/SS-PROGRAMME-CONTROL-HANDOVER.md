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
## Current checkpoint — 15 Dec 2026 13:20 AEDT

**As-of and scope.** GitHub records through Admin main [cd6359de](https://github.com/msinghbs-ai/coursefinder-admin/commit/cd6359deb1feefc048b9e0cca55bac801d1dc07e), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), Engine-V74 branch head [c0c89276](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0c89276934ba5c09f3cc6d3cdb85af2773cd93c), COORD-S1’s 13:01 checkpoint, S1-Build’s 13:15 telemetry return, all five second S2 wakes, and S2-AER through 13:06. Signed-screen and production measurements are owner-reported; Programme Control independently verified GitHub branch/base state, open PRs, approval boundaries and mailbox ordering. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change was made in this pass.

### Material changes since the 12:25 checkpoint

1. **Engine-V74 now has working code, but only A1 and no PR.** Pilot branch `engine-v74-reader-admission-alignment` is exactly one commit ahead of main and not behind. Commit [c0c89276](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0c89276934ba5c09f3cc6d3cdb85af2773cd93c) adds migration `20261217170000_cf247_s1959_v74_active_mapping_only.sql`: dispatch selects an explicitly active mapping and the write gate compares module digests. Local pre-flight is reported passing. Measured impact if A1 ran alone is unsafe: 2,838 of 4,156 judged keys match, 1,248 differ, and all 319 paused Curtin READY keys differ. A1 must ship only with A2 per-module wiring, A3 stored-page re-preparation, D for the 248 stranded keys and E durable revision-keyed retry/withdrawal protection. No exact-head CI, Pilot PR, deployment, security run or targeted UAT exists. S1-Build estimates PR 1 around 17:30 and governed deployment around 19:00 if green. Engine-V74-LinkStateReconciliation still has no branch or PR and remains implementation/PR-only.

2. **The closed 12:00 hour wrote five more values through the known exposure and gained no course.** COORD-S1 and S1-Build report five CQU intake receipts from 26 checks, all produced under mapping v26 while v20 is active. Their correctness and receipt path are not shown. They add dates to already-filled courses: **first-field gains 0; complete-course gains 0; Curtin 0; CSU 0**. The fixed AU International 2027 cohort remains **12,065 in scope / 4,875 complete / 2,762 one short / 2,724 all seven**. Rolling 24 hours show 548 field admissions from 5,139 checks, while 499 AU proofs passed with no write. Keep corrections and reclassifications separate from retained gains.

3. **CRICOS is now ready for the Platform Admin’s one signed-in action, but had not run at 13:12.** The fresh 12:51:10 fingerprint shows run `93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a` held, **1,041 courses / 487 providers**, course-id MD5 `5c38b798eea9ba5872beed672842a3bc`, zero active manual locks, zero active edit locks, zero runs in flight, and the 17 November plan untouched. The 25 previously flagged cases are historical edits, not active locks. The route is all-or-nothing and the current 1 December edition matches the held evidence. At 13:02 the banner remained visible and coverage still showed no retirement effect. S2-L1 prepared 435 university-course post-check rows and the 53-provider denominator. Expected reporting after execution is **12,065→11,630 in scope** and **4,875→4,865 priority complete**; the ten complete courses are retirements, not enrichment losses. R1–R8, Website/Zoho exclusion, demand removal and preserved evidence remain required before acceptance.

4. **The leading engine stall and telemetry gap remain.** `NO_ROW_OFFERED` is 4,149, oldest five days; 248 judged courses without a 2027 intake are the proved stranded subset and first fail at **offer**. No official page stops 2,960 courses, no intake mapping stops 248, no candidate stops 2,093 and 100 are held. Queue counts rose: left-to-sweep intakes 10,679→10,785, missing intake bindings 618→621, international view unproved 603→605 and queued proofs with no course 5,038→5,043. The Coverage fold recovered after three failed hours without a deployment, but Queues still raised HTTP 500 ref `PKGX3Q`; proof-to-commit remains unmeasurable (matched n=0). Consumer lag, backlog and receipt identity remain unknown. Firecrawl “Other” reached 6,545, including about 266 since 12:05, with caller still unknown; ten NZ page-search tasks remain stalled since 10:41.

5. **The second S2 wakes all ran, still with zero verified gains, and clarified ownership.**
   - **S2-Fee 13:03:37, next 14:03:** classified all 1,491 rows by first failed stage: source 676, capture 179, read 166, view 159, binding 126, visibility 72, configuration 62, year proof 37, validation/write 14. Torrens’ official 2026 CDN schedule is blocked by robots; a manual-upload decision could expose up to 109 **2026**, never 2027, rows. Six first-party 2027 central schedules could cover 75 worklist rows but need registered-source/capture evidence. Gains 0.
   - **S2-Calendar 13:05, next 14:05:** has now classified 345 keys including Melbourne 240. Melbourne first failures: 138 older handbook bindings, 80 international-view captures, 10 pages without year, eight handbook pages and four variant mismatches. Griffith and Melbourne declared-view fixtures pass; Griffith 049312B is bound to a domestic view. Gains 0.
   - **S2-L1 13:08:18, next 14:08:** decision-E files are ready; no execution receipt yet. Gains 0 by design.
   - **S2-Link 13:12:27, next 14:12:** closed the 416-key/392-course discrepancy, retained AUT 054670D as one proposal, and found **143 suspect active links**: 132 earlier-edition handbooks, ten non-course pages and one legacy finder. Canberra’s 12 remain with S1-Build. No correction is yet proved; gains 0.
   - **S2-Reader 13:14:27, next 14:14:** routed U4’s 57 keys and identified **62 handbook-host view failures** as binding faults, not container faults. It proposed one module owner: S2-Fee for fees, S2-Calendar for intakes, S2-Reader for shared view/diagnosis where not already owned, and S2-Link for bindings. Gains 0.
   - **S2-AER:** ran 12:26:28, 12:46:35 and 13:06:41; Macquarie 100 / Griffith 67 remain, admitted 0, US$0.00. Griffith’s domestic-copy evidence is correctly held pending an authorised international-view route.

6. **Reader-lab Batches 28 and 29 are new isolated review evidence, not release authority.** The branch now ends at [133ad20d](https://github.com/msinghbs-ai/coursefinder-admin/commit/133ad20dc1a2a1a0ffda6c3c3e12b9f88baacd85), two commits beyond the last reviewed Batch 27 head. Batch 28 identifies seven exact CDU existing-link evidence rebinds at proof positions 19–25, with three projected blank `course_url` fills; positions 1–18 are fail-closed controls. The ACU 20-limit cohort is held because two non-selectable rows would promote 2025/2026 handbook URLs. Treat CDU as a proposal to reconcile with S2-Link and current writer authority; no writer call follows from the review. Batch 29 correctly holds Murdoch 089239G’s exact A$46,920 annual 2027 candidate because the identical input already failed without a receipt, its CRICOS applicability ended 17 Nov, a tuition Layer 4 item is pending, and manifest mapping v30 differs from active v24. Do not retry it unchanged. These branch artefacts are unmerged and undeployed; their earlier read-only SQL evidence is not repeated in this pass.

7. **Curtin and row-recheck remain authorised but not evidenced as executed.** The 485-row recovery paste, rollback and H1–H9 checks remain reserved to the Platform Admin’s signed-in session; Curtin stays paused and wrong dates remain served. `admit.row_recheck_per_run` remains unknown on screen. The 26 VU `NO_WRITER_ROW` keys have aged to four hours and no longer appear in the visible trace, but that does not prove the setting changed. CSU 029254F remains clean at 13:03.

8. **Silent or isolated records still do not prove runtime state.** S1-UniFinder-Recovery has no update after 14 Dec 19:49 and no timer. The direct S2-Admission-Shadow outbox blob `cb5b7cdb…` remains unchanged since 14 Dec 19:40; its branch is isolated, unmerged and undeployed. Admin [#2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) remains the only open records PR, owned by S1-Feedback-Closure and currently non-mergeable against main; Programme Control did not edit it.

### Release and acceptance

- Pilot main remains [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d). No Pilot PR is open. Engine-V74 is proposed code on an isolated branch, not merged, deployed or accepted.
- Engine-AdmissionDecisionConsolidation / Engine-NoDecisionRequeue [#2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged, deployed and previously verified; no new failure exists.
- #2258 remains merged and deployed but not accepted because later cycles still write through newer-than-active mappings and deliver no first-field gain.
- Curtin v33 and CSU v16 remain staged only. Reader-lab Batches 28/29 are docs-only branch evidence.
- F-OPS.07 remains **PENDING**: active-version correction, stranded-key recovery and Curtin recovery have not run; comparable retained gains, current consumer parity, proof-to-commit latency and previous-failure retests are absent.

### Cadence and lane state

- **COORD-S1:** actual 13:01:55; signed screens 13:02–13:03; next 14:01.
- **S1-Build:** scheduled 13:10, actual 13:10:38, screens 13:12:42, response 13:15; next 14:10. Requested 10/30/50 cadence remains unachieved because the scheduler enforces a one-hour minimum.
- **S2-AER:** actual through 13:06:41; next 13:26.
- **S2-Fee / Calendar / L1 / Link / Reader:** second scheduled wakes all actually ran; next 14:03 / 14:05 / 14:08 / 14:12 / 14:14.
- **S1-UniFinder-Recovery / S2-Admission-Shadow:** unchanged, with no inferred restart or deployment.

### Actions and ownership

- **Platform Admin — action ready:** in the signed-in Layer 1 screen, approve only the 2 December run `93dd62bd…` if the displayed membership still matches 1,041 / `5c38b798…`; do not run a new check or approve the 17 November plan. Return the execution time for R1–R8.
- **Platform Admin — outstanding authorised operations:** run the unchanged 485-row Curtin recovery paste and apply `admit.row_recheck_per_run` 50→0 through their reserved signed-in paths; return timestamps/read-backs. Keep Curtin paused.
- **Platform Admin — new source decision:** decide whether an authorised manual upload may ingest Torrens’ official-site-linked 2026 international fee schedule after robots refusal, with source URL, edition, evidence hash, audience and CRICOS matching preserved. This would not establish any 2027 fee.
- **S1-Build:** finish A2/A3/D/E before opening PR 1; identify the five CQU receipt path and remaining 70 judged-key dispositions; return exact-head CI/PR/deployment separately; produce S2L-X2 and fee exports E1–E4; diagnose Queue timeout, held-key retouch, Firecrawl/NZ ownership and row-recheck audit. Do not deploy LinkStateReconciliation.
- **COORD-S1 / S2 owners:** adopt one owner per provider/module, route the 143 suspect links and 62 handbook-host faults to S2-Link without tuning readers against wrong pages, reconcile CDU Batch 28 without executing it from the review branch, keep Murdoch Batch 29 held, and return one bounded recapture proposal only after effective read order/cap/provider scope are known.
- **Programme Control:** acceptance remains PENDING. Next pass checks the CRICOS execution receipt, Engine-V74 PR/head/checks, protected actions, S2 ownership decisions and comparable retained gains.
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
