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
## Current checkpoint — 15 Dec 2026 21:24 AEDT

**PC-V74-PARALLEL-01 remains active.** Actual start: **15 Dec 2026, 21:19:44 AEDT**. Next confirmed Programme Control wake: **15 Dec 2026, 22:16:00 AEDT**. Actual operational finish: **15 Dec 2026, 21:24:16 AEDT**. Source cut-off: Admin main [9b3befcf4](https://github.com/msinghbs-ai/coursefinder-admin/commit/9b3befcf4af28612a15a985bb02a8a507940a725); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 20:24

1. **Closed-hour writing resumed, but retained gain is zero verified and the paused-Curtin risk is unresolved.** The all-country 20:00–21:00 hour records 33 admitted course-fields from 454 checks: 31 links, 1 fee and 1 intake. Provider and receipt identities are absent. AU coverage and the broader fold did not move. S1-Build must attribute the fee and intake first; if either is Curtin, the existing P0 candidate becomes a confirmed breach. Platform Admin still owns the Curtin-only write-stop decision. [Telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/0573b9dc7a21ca1e22f4d5f324f62126072ffd64) · [priority routing](https://github.com/msinghbs-ai/coursefinder-admin/commit/9b3befcf4af28612a15a985bb02a8a507940a725).

2. **Pilot #2266 is green in CI but fails independent exact-head acceptance.** [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266), base `c0267ba15`, head `366e81b5843b42040f37d1890769b2a7b505a740`, produced 2,702 and 2,616 wrong-year reads on the two QA layout corpora. It remains HOLD, unmerged, undeployed and unaccepted. S2-Build-Reader offers one replacement patch (md5 `0189f4af3bef01c0dd2a54fdb1833d13`) reporting zero wrong-year reads, but it is not in the PR head and has no stored/live replay. S1-Build takes or declines it once and names one head; QA retests that head. [QA](https://github.com/msinghbs-ai/coursefinder-admin/commit/2f218c937285e5002110e4d8164b9b1499d794f8) · [reader evidence](https://github.com/msinghbs-ai/coursefinder-admin/commit/3c4f501c8abcb8b334a1c10071159e4b7b9b2c3d).

3. **Two configuration proposals remain staged, not authorised live work.** S2-AER F7 is held because a provider India/Nepal row would mask course-specific rows for 18 of 55 cases; all provider-row activation stays held pending a Platform Admin decision on governed v3 combination semantics, while v1 stays frozen. S2-Reader's ten-provider `english.tests` package is merged to Admin records only; COORD-S1 must name an already-authorised configuration operator and satisfy the existing guards. Neither record implies a save, deployment or gain. [F7](https://github.com/msinghbs-ai/coursefinder-admin/commit/8cba8ca01a86c24797f096ef7a5babde99e4df8d) · [English staging](https://github.com/msinghbs-ai/coursefinder-admin/commit/70856b0da905630192b7b793fd174757191d12e5).

4. **R2 passed, R5 is partial, and the delivery schedule slipped.** QA independently passed the paired 21-code consumer sample; exactly 16 feedback rows may be marked `retired, not applicable`, not counted as closures or gains. R5's aggregate is 435/435, but the full per-key consumer/history file is due **16 Dec 07:00** and acceptance remains partial; slot 5 stays held. E3, link E1/E2/B7/B8, calendar, S2L-X2, inactive/suspended items, ECU 139 and other part 2b-2 evidence also moved to 07:00. R8 remains due 21:30; retired-code UI scope and rows 429/741 are due 21:50. [S1 record](https://github.com/msinghbs-ai/coursefinder-admin/commit/7436b476bbf5ec95a2b9aca08eaba7b6a7da4b0d) · [Registers](https://github.com/msinghbs-ai/coursefinder-admin/commit/0a0971117c9fdfbbf035618cfc9acfba4bff40e0).

5. **Acquisition refusals are not an engine outage.** From 20:14–21:10, 187 calls were refused at $0: course-page cycle 128, UniScout 57 and Stream B 2; AUTO-WAVE 0. Requested activity continues, achieved capture is zero by policy. The caller activity is separate from the 33 admissions.

6. **No comparable retained coverage gain is verified.** AU International 2027 remains **11,630 / 4,865 priority complete / 2,743 one short / 2,722 all seven**. The broader 61-provider fold remains 12,908 / 4,956 / 2,602 / 2,722; scopes are not interchangeable. `NO_ROW_OFFERED` intakes remain 4,149; `NO_WRITER_ROW` intakes rose 26→61; READY English is 165 and READY fees 46. Proof-to-commit p50/p95, consumer lag and receipt identity remain unknown.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** #2266 exact-head QA fails; possible paused-Curtin receipt attribution, R5/R8, one retained fee/intake trace and consumer acceptance remain open.
- **Platform Admin:** decide Curtin-only containment and F7/v3 precedence; existing approvals do not decide either.
- **S1-Build:** attribute the 1 fee, 1 intake and 31 links; investigate the `NO_WRITER_ROW` rise; take/decline one year-association patch and name one head; deliver R8 and the rescheduled evidence.
- **S3-Release-QA:** retest only the named corrected #2266 head and complete R5/R8.
- **COORD-S1:** name an existing authorised English configuration operator, keep F7 held, supervise the 21:30/21:50 actions and keep slot 5 held.
- **S1-Feedback-Closure:** disposition only the exact 16 R2 rows as retired/not applicable; Admin #2666 remains open and unlabelled.
- **Programme Control cursor:** Admin `9b3befcf4af28612a15a985bb02a8a507940a725`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; #2266 `366e81b5843b42040f37d1890769b2a7b505a740`; #2267 `2610c69b4a9d3b50884f4610c3853d91a749731c`; #2262 `9d65543d0e87b02479d599bdcba39ee0614ed929`; #2263 `7d0ff6fb2c5238d76302a5852d74fa41ec9f921a`; #2264 `8262870ace0ef0004b5b0d9429a86c336c0847c8`.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S2-AER, S2-Reader, S1-Feedback-Closure and S3-Release-QA  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: attribute the closed-hour receipts; keep #2266, F7 and English staged until their named prerequisites pass; complete R5/R8 and one retained fee/intake trace.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 15 Dec 2026, 22:16:00 AEDT.

Finished: 15 Dec 2026, 21:24:16 AEDT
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
