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
## Current checkpoint — 15 Dec 2026 19:20 AEDT

**PC-V74-PARALLEL-01 remains active.** Actual start: **15 Dec 2026, 19:16:58 AEDT**. Next confirmed Programme Control wake: **15 Dec 2026, 20:16:00 AEDT**. Actual operational finish: **15 Dec 2026, 19:20:55 AEDT**. Source cut-off: Admin main [d3c74751a](https://github.com/msinghbs-ai/coursefinder-admin/commit/d3c74751ab3573af86b34a85403d6ad3c228846c); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 18:22

1. **The search-refresh P0 is closed without a setting change.** Platform Admin approved exact scope Engine-SearchRefreshSyncTrigger. Pilot [#2265](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2265), head `854ae14e194251a0c04cbaef67c440a10ea99bcc`, merged at 18:42 to Pilot main `c0267ba15`; required checks, deployment and Security succeeded. The first live refresh at 18:46 finished in **183 seconds**, inside the existing 300-second limit: pending requests **12 → 0** and retired-course search documents **928 → 0**. The temporary 300→600 setting proposal is withdrawn; no setting change is required. This is a deployed fault fix, not an enrichment gain.

2. **Retirement acceptance is mostly proved, but slot 5 remains held.** R1, R3, R4 and R7 pass. S1-Build reports Website v3 and Zoho NOT_FOUND for the five retired controls and a positive CSU 029254F control; independent R2 remains due from S3-Release-QA. R5 sample and R8's complete 18:00–20:00 observation are also due. R6 keeps seven providers retired with history and holds four for legal-identity review; no transfer. AU International 2027 remains **11,630 courses / 4,865 priority complete / 2,743 one short / 2,722 all seven**. Closed 18:00–19:00: 61 checks, one Flinders intake receipt, **0 new fields and 0 newly complete**.

3. **Slot 1 is a real PR but not accepted.** Pilot [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266), branch `engine-v74-reader-admission-alignment`, base `c0267ba15`, head `9c301d8cc32d7a8d5756e246fd4157b7aa5c0a2c`, is clean with all checks green and only `live-dry-run`. There is no `automerge`; exact-head independent QA remains the release gate. The SQL half of F is present, but S2-Reader showed that `coverage-sweep/ondemand.ts` still creates wrong target-year candidates and `d74-proof.ts` still mirrors the old SQL. Programme Control assigns those two generic F corrections to **S1-Build in the existing #2266 scope**, with the existing 13-case positive/negative regression and container/edge equivalence. This is an ownership decision within the named Engine-V74 scope, not new approval. Slot 3 is not cleared and [Admin #2496](https://github.com/msinghbs-ai/coursefinder-admin/pull/2496) remains unresolved; no second writer takes these files.

4. **Slots 2 and 4 corrected QA findings but remain review-only.** Links [#2264](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2264) advanced to `8262870ace0ef0004b5b0d9429a86c336c0847c8`: configured registration identity replaces the CRICOS literal and source/anchor MD5 checks fail closed. Acquisition [#2262](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2262) advanced to `90b8b3a9a50065524d372cafcf26143f2102c1c3`: encoded dot-segment addresses are rejected before canonicalisation. Both are draft, unlabelled, not merged, not deployed and still require exact-head QA plus post-slot-1 rebase/preflight. DataOps [#2263](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2263) remains draft at `7d0ff6fb2c5238d76302a5852d74fa41ec9f921a`. Verified gain from all three is 0.

5. **Part 2b-1 identifies the next data bottlenecks; it does not deliver gains.** Of 91 E5 keys, **0 have a 2027 fee** despite active schedules: ACU reaches validation and is refused `VALIDATOR_QUALIFICATION_REQUIRED`; Federation stops at registration; CDU, Flinders, Newcastle and VU do not pass year-context read. ACU validation and Federation registration stay with S1-Build as shared engine/governance cases. S2-Fee and S2-Reader provide the exact year/basis/identity controls for the four year-context providers; S1-Build owns any generic engine correction. ECU's 139 keys have no 2027 fee check, queue key, active mapping or registered schedule: this is university configuration owned by S2-Fee through COORD-S1, staged only, with no live save. Part 2b-2 is now due **21:30**, not 20:30; no access blocker is reported.

6. **The accelerated delivery plan is recorded, not a release.** [Admin commit e07e9ddbd](https://github.com/msinghbs-ai/coursefinder-admin/commit/e07e9ddbd5e08ef23c170938a565ce4841baf135) contains the shared field map, one delivery matrix, 20 regression cases and role briefs. Existing claims, Rule 0 approvals, pauses and single-writer boundaries remain controlling. Core freeze is Thursday 18:00, feedback/acceptance Friday 18:00, stability Saturday and production decision Sunday 18:00, all Melbourne time and conditional on passing evidence.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** Search publishing recovered, but exact-head slot-1 QA, independent R2/R5/R8, a complete retained-gain trace and consumer acceptance remain open.
- **S1-Build:** finish F reader/proof equivalence in #2266; do not label before QA; deliver part 2b-2 by 21:30 and distinguish engine, registration and configuration failures.
- **S3-Release-QA:** return exact-head verdicts for #2266, #2264 and #2262, plus independent R2 and R5.
- **COORD-S1:** keep slot 5 and slot 3 held; route ECU to S2-Fee and schedule-route controls without creating another writer.
- **Programme Control cursor:** Admin `d3c74751ab3573af86b34a85403d6ad3c228846c`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; slot 1 `9c301d8cc32d7a8d5756e246fd4157b7aa5c0a2c`; Links `8262870ace0ef0004b5b0d9429a86c336c0847c8`; Acquisition `90b8b3a9a50065524d372cafcf26143f2102c1c3`; DataOps `7d0ff6fb2c5238d76302a5852d74fa41ec9f921a`. Next pass checks QA, R8, #2496, part 2b-2, post-retirement gains and post-slot-1 rebases.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: COORD-S1, S1-Build, S3-Release-QA, S2-Fee and S2-Reader  
Receiving agent: existing project-capable sessions  
Recommended model / effort: as configured / high  
Required action: complete the slot-1 F boundary in one writer, return exact-head QA, finish R2/R5/R8 and route E5/ECU by first failed stage without production mutation.  
Return response to: SS-Programme-Control, with lane replies in each registered outbox.  
Next booking: 15 Dec 2026, 20:16:00 AEDT.

Finished: 15 Dec 2026, 19:20:55 AEDT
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
