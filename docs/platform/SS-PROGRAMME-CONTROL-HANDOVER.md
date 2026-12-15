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
## Current checkpoint — 16 Dec 2026, 01:26:30 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 01:12:43 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 02:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 01:26:30 AEDT**. Source cut-off: Admin main [e61831258](https://github.com/msinghbs-ai/coursefinder-admin/commit/e61831258d4390704269c38e5b5f1d273a60e005); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 00:26

1. **The feedback sprint has its first three verified closures.** The authorised signed-in Feedback register A:H was read once after Feedback-Closure's 00:48 write; file modified **16 Dec 2026, 00:49:07 AEDT**. Exact census is **198 Verified closed + 16 retired + 35 held + 578 active-open = 827**. The 53 routed acceptance IDs reconcile to **3 verified closed, 2 held and 48 open**. The verified IDs are FB-9.C09-01 / 048930F fee A$30,500 2027 annual, FB-9.C18-01 / 109236H fee A$33,500 2027 annual, and FB-11C.C18-01 / 077470M intakes 22 Feb and 2 Aug 2027. Each has scoped QA PASS and matching Website v3 and Zoho v3 values. This is register-verified closure, not a new deployment or admission gain.

2. **Slot 1 remains unreleased at exact head `e745b52243e4d4843045ecea2818125168dd8cf3`.** Pilot [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) is open, mergeable, unmerged and undeployed on base `c0267ba15d0729b2eb13433c994371510561968b`. Direct workflow summaries show six successful workflows and skipped auto-merge; S1 reports 17 successful and four skipped checks, zero failed. The broad year-below patch removes the 619 wrong-year synthetic reads but S1 measures 462 correct reads held; that is synthetic impact, not a live loss. The scheduled independent 01:19 verdict had **not posted by COORD's 01:21 check**. No release clearance is inferred.

3. **Newcastle lookahead is a recorded follow-up, with one fact still unknown.** S1 confirmed a future-publication sentence cannot satisfy the active fee lookahead; it requires a dated start line. Whether version-49 `year_context` can match such a notice remains unknown because S1's database connector returned 503. S1 owns the 01:30 read; COORD [#2841](https://github.com/msinghbs-ai/coursefinder-admin/pull/2841) records F-LA1 and follows the overdue QA verdict at 01:41. The existing semantic risk (current-year fee beside next-year start) needs stored-page judgement; no configuration save or new authority is implied.

4. **The latest closed hour actually ran but produced no write.** S1 [#2842](https://github.com/msinghbs-ai/coursefinder-admin/pull/2842) reports 00:00–01:00: **41 checks, 0 receipts, 0 admissions, 13 proof-held**. Stops were 28 incomplete English, 11 fee conflicts/duplicates and 2 unconfirmed course/link cases. Of 220 new diagnostic keys, 214 were already held. Global 61-provider coverage stayed 12,908 courses / 4,957 priority-complete / 2,601 one-short / 2,723 all-seven; a fresh AU-only comparable snapshot is unavailable, so AU gain/loss is unknown. The coverage fold failed again near quarter past with HTTP 500 and Queues & yield ref `XCDT8T`; adjacent reads loaded. This is an intermittent screen/read defect, not an engine outage.

5. **Protections and unresolved acceptance are unchanged.** Curtin remains paused, `d74-promote` off, 0 receipts since pause and 464 READY intakes + 4 READY fees unselected. F7's 21 candidates remain held. T01–T20 remain 0/20 integrated. #2267 stays draft/report-only behind slot 1; #2268 stays draft and integrated T18 HOLD. F-OPS.07 remains PENDING.

### Ownership, blocker and cursor

- **S3-Release-QA:** post the exact-head `e745b5224` verdict; 01:19 evidence was overdue at 01:21. Preserve stale conflicted #2783 only for attribution.
- **S1-Build:** answer Newcastle version-49 year-context at 01:30; retain build-identity declarations and the next exact-head correction; distinguish the repeated Southern Cross English and Southern Queensland fee checks from unique work.
- **Feedback-Closure:** sole register writer; the three closures are counted once. Close the remaining basis/English candidates only after QA PASS.
- **COORD-S1:** follow the overdue QA verdict at 01:41, preserve one writer per scope and all Curtin/F7 holds.
- **Programme Control cursor:** Admin `e61831258d4390704269c38e5b5f1d273a60e005`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; #2266 `e745b52243e4d4843045ecea2818125168dd8cf3`; #2267 `f80a5b5f82a397ae3b4a84f059458bb523313631`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; register as-of 16 Dec 2026 00:49:07 AEDT.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: keep #2266 unreleased; QA posts the exact-head verdict; S1 answers Newcastle year-context; Feedback-Closure alone records any further exact-ID closures.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 02:16:00 AEDT.

Finished: 16 Dec 2026, 01:26:30 AEDT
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
