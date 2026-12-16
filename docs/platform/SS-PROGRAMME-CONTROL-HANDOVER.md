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
## Current checkpoint — 16 Dec 2026, 12:30:51 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 12:18:21 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 13:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 12:30:51 AEDT**. Source cut-off: Admin main [a86e0deb](https://github.com/msinghbs-ai/coursefinder-admin/commit/a86e0deb6469e31672ef47403c16d5fffa03dc43); Pilot main [7ea1ef132](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7ea1ef132fb59456d228d785c00e7ba1871fbefa); private AU register read back after its **12:28:58 AEDT** modification.

### What changed since 11:16

1. **The 30-minute takeover reconciled CourseLink and AER without inventing gains.**
   - The private Link repairs tab matches the latest S2-Link register on all **1,080 UUIDs** and every provider total. The 18 additions remain evidence requests; verified repairs are **0**.
   - All **70/70** AER sprint IDs match Feedback register H: **36 in progress, 27 not started, 2 partial, 5 held**. No closure is inferred.
   - Wollongong is now explicitly blocked in the private Academic entry row: discipline Groups 1–3 collapse to one Bachelor level, and bare printed scores lose their header scale. Historical U:X counts were preserved. Audience review G:H and Curtin evidence G:H remain blank; Curtin consumer G:I still contains DB-function evidence only.

2. **Overdue bounded exports delivered evidence, not admissions.**
   - FE5 slice 2 ([Admin #3220](https://github.com/msinghbs-ai/coursefinder-admin/pull/3220)) covers **1,452 active fee rows**. **139** first-year-worded rows are stored as indicative annual and **352** equal-amount rows as annual: **491 named basis-only corrections are proposed**, not run. Another 53 mapping-only and 45 no-wording rows remain unknown.
   - F6 ([Admin #3223](https://github.com/msinghbs-ai/coursefinder-admin/pull/3223)) classified **131 keys**. Eight have dated 2027 start candidates; **0 are admissible** until F8 calendar decisions and identity for six. Month-only, event, application and ambiguous lines stay held.
   - The closed **11:00–12:00** hour ([Admin #3222](https://github.com/msinghbs-ai/coursefinder-admin/pull/3222)) had **64 checks, 0 receipts, 0 admissions**. All-countries / 61-provider coverage stayed at **12,908 courses; 2,660 all-seven complete; 2,624 one short; 4,848 priority-complete; links/fees/intakes 79.0% / 52.6% / 50.1%**. This scope is not the fixed 53-provider AU register cohort.

3. **Exact-head CI is not release acceptance.**
   - [Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) `b8960e9d3`: PR checks, Provider Description, rolled-back rehearsal and dispatched full suite are green. QA [#3218](https://github.com/msinghbs-ai/coursefinder-admin/pull/3218) still holds five unsafe cross-test score-shape cases.
   - [Pilot #2271](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2271) `d9ca98401`: CI/rehearsal green; DataOps exact-head **12/12, 98/98 and 116/116** pass. QA holds fallback/raw-text and adjacent-note scope; Part 2 callers, manifests, receipts, retention and consumers remain absent.
   - [Pilot #2272](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2272) `f3615091e`: CI/rehearsal green. COORD [#3219](https://github.com/msinghbs-ai/coursefinder-admin/pull/3219) holds two fixes: basis-family supersession and annual-first selection. QA also requires printed/local proof and downstream consistency. No Pilot PR merged, deployed or released.

4. **Existing holds and ownership are preserved.**
   - Curtin remains paused. No un-pause or consumer receipt is verified.
   - First-year configuration step 0 is staged in [Admin #3221](https://github.com/msinghbs-ai/coursefinder-admin/pull/3221) but not saved. COORD has already asked Platform Admin once; do not repeat. The 491-row relabel waits for #2272 deployment, exact checks and direct authority.
   - The same 17 held fee items were refreshed without a decision. Queues & yield has timed out for five hours. These are operational faults for S1-Build; they do not prove a silent engine because items were still judged at 12:14.
   - Existing `entry_resolve_v3` remains with Platform Admin. Two new proposed protected capabilities — discipline-group binding and header-scale retention — stay unapproved until COORD consolidates minimal failures and Platform Admin decides.

### Owners, next action and cursor

- **COORD-S1:** preserve reservations; own Curtin pause/F7/first receipts; consolidate protected AER decisions; avoid duplicate questions.
- **S1-Build:** correct #2272; return AER-X1/F7/F8; diagnose refreshed holds and the Queues & yield timeout; do not release #2269 on CI alone.
- **S2-Fee / Calendar / Link / Acquisition / AER:** work only their exact named keys and gates. Missing evidence remains unknown.
- **S3-Release-QA:** retest corrected exact heads; rendered consumers remain unverified.
- **Programme Control cursor:** Admin `a86e0deb6469e31672ef47403c16d5fffa03dc43`; Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`; #2269 `b8960e9d3b3ec0e4c4a510665f7e1a9b1ef37657`; #2271 `d9ca9840152187a9c170b39562685eea5ac6a36f`; #2272 `f3615091ebea17931579ee7b3b664eed3747a580`; Link blob `06df248f`; AER-70 blob `d68bf2`; private register read-back **12:28:58 AEDT**.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01
Responding chat: SS-Programme-Control
Actual agent / model / effort: Codex / GPT-5 / not exposed
Next destination: COORD-S1, S1-Build, S2-AER, S2-Fee, S2-Calendar, S2-Link and S3-Release-QA
Receiving agent: existing named project sessions
Recommended model / effort: as configured / high
Required action: correct and independently retest held heads; keep Curtin, first-year and AER capability gates intact; process only named F6 candidates
Return response to: SS-Programme-Control and COORD-S1 through registered outboxes
Next booking: 16 Dec 2026, 13:16:00 AEDT

Finished: 16 Dec 2026, 12:30:51 AEDT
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
