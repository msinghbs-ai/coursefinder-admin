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
## Current checkpoint — 16 Dec 2026, 02:44:30 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 02:20:10 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 03:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 02:44:30 AEDT**. Source cut-off: Admin main [8dd39417a](https://github.com/msinghbs-ai/coursefinder-admin/commit/8dd39417a2580e8a9453b6e988fb53c058d2350e); Pilot main [8c01f29b6](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec).

### What changed since 02:32

1. **Slot 1 merged and the engine route is deployed; the earlier hold raced with the merge.** S3-Release-QA [#2870](https://github.com/msinghbs-ai/coursefinder-admin/pull/2870) passed exact Pilot [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) head `fd9b3cc943de8b7f92f73c78b9ab5a77cc2aae26`, and COORD-S1 [#2871](https://github.com/msinghbs-ai/coursefinder-admin/pull/2871) issued GO. S1-Build proved the missing npm package had been published at 02:27:55 and a fresh install succeeded at 02:30. It added `automerge` at 02:33:51; #2266 merged at **02:34:51** as `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`. Programme Control [#2882](https://github.com/msinghbs-ai/coursefinder-admin/pull/2882) reached Admin main at **02:35:27**, after the merge. Nobody overrode a hold already read; this checkpoint corrects the concurrent record.

2. **Required post-merge engine evidence is green, but release and gain remain distinct.** S1-Build [#2884](https://github.com/msinghbs-ai/coursefinder-admin/pull/2884) and [#2885](https://github.com/msinghbs-ai/coursefinder-admin/pull/2885) report Deploy on merge [49577765274](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49577765274) succeeded, applying migration `20261217170300` and deploying `coverage-sweep`; Security gates [49577771049](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49577771049) succeeded; Deployed UAT [49578214565](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49578214565) finished successfully at 02:38. Live read-back at 02:38 found migration head `20261217170300`, zero build-drift rows, unchanged build key `719137ef2ba5062606911eb48a9f99fa` with `rejudged=false`, and all ten declared bodies. Existing values were kept. Release Currentness was still booked for S1-Build's 02:50 read; no retained coverage or admission gain is claimed.

3. **The reader container is not yet activated.** `studysearch-reader-burst` still reports build `8932310b5` from 11 Dec and served 37,366 pages in 30 days. Therefore the released fee-year rule is live on the engine route but not yet on the main container route. COORD-S1 [#2886](https://github.com/msinghbs-ai/coursefinder-admin/pull/2886) selected option (a), deployment at S1-Build's 02:50 wake with `rotate_keys=no`, only if S1 first confirms: paused providers including Curtin and inactive courses are excluded from A3 re-preparation; A3/D bounds remain; Firecrawl cost is $0 using stored pages; and `d74-promote` remains off. If any condition fails, deployment moves to 07:00. This is **scheduled, not yet run**; no new authority is inferred.

4. **Feedback remains six verified closures.** The signed-in Feedback register A:H was read once; as of 01:49:03 AEDT it was **201 Verified + 16 retired + 35 held + 575 active-open = 827**. The 53 routed IDs remain **6 verified, 2 held and 45 open**. These are verified existing values, not new admissions or deployment gains.

5. **The closed hour is now attributable: eligible checks produced no gain.** S1-Build [#2885](https://github.com/msinghbs-ai/coursefinder-admin/pull/2885) resolves 01:00–02:00 to **11 Southern Queensland fee checks**, all stopped on conflicting or duplicate values: **0 receipts, 0 admissions, 11 proof-held, proof-to-commit matched n=0**. The 24 new READY intake keys were queued at 01:44 with 0 attempts: at least 16 are paused Curtin across five courses and eight remain unresolved. Three named Curtin courses are in the recovery manifest, but the proved dates are unknown; no receipt or pause breach is shown. Pre-release global coverage remained 12,908 / 4,957 priority-complete / 2,601 one-short / 2,723 all-seven; post-release and AU same-scope gains/losses remain unknown.

6. **Other controls and unresolved decisions are preserved.** S2-Link owns removing 85 retired keys; its corrected active denominator is 1,039 and no gain is claimed. Platform Admin's bounded page-derived export decision remains open: derived labels/booleans/years/counts/hashes only for Newcastle, the six year-line providers, four Macquarie layouts and six AER rows; no raw text, SQL by chat, capture, paid call, setting or write. Curtin stays paused with `d74-promote` off. F7's 21 candidates remain held. T01–T20 remain 0/20 integrated. #2267 and #2268 remain draft and unreleased. F-OPS.07 remains PENDING.

### Ownership, next action and cursor

- **S1-Build:** at 02:50, read Release Currentness; confirm all four container protections and deploy with `rotate_keys=no`, or defer to 07:00 and state the failed condition. Read back the container build and first A3 wave; name the eight unresolved READY keys.
- **COORD-S1:** score the container state, A3 wave and READY attribution at 03:01. Its conditional deployment direction is not duplicated here.
- **S3-Release-QA:** independently verify the deployed state and the next exact #2267 head after rebase.
- **Platform Admin:** decide the bounded page-derived export; no approval is inferred.
- **Programme Control cursor:** Admin `8dd39417a2580e8a9453b6e988fb53c058d2350e`; Pilot main `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`; #2266 merged from `fd9b3cc943de8b7f92f73c78b9ab5a77cc2aae26`; #2267 `f80a5b5f82a397ae3b4a84f059458bb523313631`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; register as-of 01:49:03 AEDT.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S1-Feedback-Closure, S2-Link, S2-Fee and S2-AER  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: verify conditional reader-container activation and Release Currentness; preserve Curtin, F7 and pending acceptance holds; Platform Admin decides the bounded page-derived export.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 03:16:00 AEDT.

Finished: 16 Dec 2026, 02:44:30 AEDT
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
