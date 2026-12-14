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
**Last material update** · 14 Dec 2026, 21:18 AEDT · PC-V73-20261214-32 · [COORD-S1 21:01](https://github.com/msinghbs-ai/coursefinder-admin/commit/0c7d69b1fdfbb8dfbab3ccd0bd53f4e8c82787d6) · [S1-Build 21:10](https://github.com/msinghbs-ai/coursefinder-admin/commit/e36fe262db680b416dcf61e1e2f01122412e3a16).

**Source cut and limits.** COORD-S1 actual 21:01:24, signed coverage 21:02:12 and queue export 21:02:56; S1-Build actual 21:10:43, signed screens 21:13:01; Feedback Closure actual 20:05 / signed Portal 20:06–20:10 in merged [Admin #2260](https://github.com/msinghbs-ai/coursefinder-admin/commit/a67b5976757263cbe6eb88434f21be65f4a7db24); S2-AER actual through 21:06:36 in [Admin #2316](https://github.com/msinghbs-ai/coursefinder-admin/commit/a6998e18cbde875a52ed07fc475e093e41b95439); S2-Admission-Shadow isolated head [`804139f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf). Programme Control used repository and owner evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover s1955 and bounded future retry; do not request them again. [PC-V73-28](https://github.com/msinghbs-ai/coursefinder-admin/blob/5425c4f826ccdf1eb39f229ab38d01b3ec70d033/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-28) approves one Engine-AdditionalIntakeFacts PR after Reader-PrintedTextNormalisation, subject to build-key isolation. [PC-V73-29](https://github.com/msinghbs-ai/coursefinder-admin/blob/b05e0cf55fa4679d6f38b3505c29e4667b22bab7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-29) keeps P0 open until a fresh reader value has a committed receipt and canonical read-back. [PC-V73-30](https://github.com/msinghbs-ai/coursefinder-admin/blob/9e8e45972787a9c3af5388fe7f9e5200a4d330a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-30) is the written Sydney HDR calendar decision; no repeat approval. Historical replay/reopen, hold bypass, R5, broader matching and implied release remain unauthorised.

## Current result

| Same-scope AU International 2027 measure | Previous comparable | Latest comparable | Net / status |
|---|---:|---:|---|
| Courses / providers | 12,065 / 53 | 12,065 / 53 | 0 |
| Priority complete | 4,873 | 4,873 | 0 |
| Priority one-short | 2,761 | 2,761 | 0 |
| Complete across all seven fields | 2,724 | 2,724 | 0 |
| Seven-field one-short | 2,590 | 2,590 | 0 |
| Academic entry present | 45.9% | 45.9% | 0 pp |
| Link / fee / intake coverage | 75.4% / 51.6% / 53.1% | same | 0 pp |
| No-row-offered intake keys | 4,149 | 4,149 | 0 |
| Fixed-cohort measured decreases | 0 | 0 | 0 |

The fixed cohort is COORD-S1’s signed-screen report, not independently re-queried by Programme Control. Net priority gain is **0 for seventeen confirmed closed hours**; the 20:00 closed hour is unavailable, not zero. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 20:18

1. **The first live s1955 outcome is visible, but it is not an admission.** Signed diagnostics at 21:12 show three intake keys at `NO_WRITER_ROW`, oldest 25 minutes. Path: eligible proof → offer → writer returned no row → retryable outcome recorded → no retained value → consumer check not reached. Historical `NO_ROW_OFFERED` stayed 4,149. This confirms new offers were not immediately misclosed; retry execution and success remain unproved.
2. **The fast-path parking cohort accelerated.** Intake `FIELD_HELD_LEFT_TO_SWEEP` rose 1,651→2,174 (+523) after +243 in the prior hour; attempt IDs rose by about 660. Page-one examples were parked `not_lacking` at zero attempts. Genuinely additional dates are unknown. This is approved Engine-AdditionalIntakeFacts scope; pickup, population sizing and build-key isolation remain pending.
3. **The 20:00 closed-hour measure is unknown.** At 21:02 the export still had its 20:04:49 measurement and the screen still named 19:00 as last full hour. At 21:13 the Coverage fold failed under `MVPSUA`; the bulk-equivalence class also disappeared and is unknown, not zero. COORD-S1 observes a possible two-hour cadence; S1-Build owns confirmation and repair.
4. **s1955 remains deployed with exact-head gates green.** [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) is [`907fecdfb`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938). Deploy, security and [signed targeted UAT 49246140979](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49246140979) passed. No historical replay. The three new retryable outcomes are post-deploy behaviour, but retained improvement remains zero.
5. **Weekly acceptance remains held.** [Run 49240059993](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49240059993), on pre-s1955 main `d289a72ed`, failed 19 / flaky 2 / skipped 4 / passed 106. Admin HTTP 500s, response/performance timeouts and a `portal_course_search_v2` “Social Work” statement timeout remain with S1-Build for current-main retest. No s1955 rollback is inferred.
6. **Sydney’s two authorised routes are written but not operating.** COORD-S1 published the exact HDR calendar and Graduate Diploma fee-band paste at 20:21. Recovery remains the only authorised Sydney owner, has no timer and has not returned since 19:49. This is an inactive operator lane, not an engine outage. PC-V73-30/31 already supply authority; no second approval.
7. **The Sydney fee candidate is unchanged.** Twenty-two `FEE_LEVEL_BAND_MISSING` keys on six otherwise priority-complete courses; first example `ar:21879`, 006430G. Potential +6 is an upper bound only. UniFinder must prove the exact level band from stored first-party evidence before any configuration and writer follow-through.
8. **Queue and health moved without a gain.** Queued proofs without course 4,811→4,827; intake binding 549→561; target-year-unproved intakes 957→964; READY English 33→34. Rollup/dispatcher failures were flat, while the signed read timeout moved to `MVPSUA`. Firecrawl “Other” rose only +51 to 8,102/200 with 34 refused; attribution remains unknown.
9. **Feedback and S2 are unchanged operationally.** Feedback remains 827 / 194 closed / 50 held / 583 remaining with four reopened regressions and the Sydney before-state recorded. Direct S2 remains isolated at `804139f`, four commits behind Pilot main, local tests only, no PR/CI/deployment. S2-AER woke through 21:06:36; Macquarie 100 / Griffith 67 gaps, admitted 0, spend US$0.00.
10. **The reader-review branch has no distinct new draft.** It remains Batch 20 `ad5fb3d`; do not duplicate the separate drafting task.

## Historical 4,143-key distribution

| Population | Known | First missing transition / next action |
|---|---:|---|
| Unresolved identity | 3,401 keys (82.1%) | course-field, proof, cause and recovery unknown; S1-Build full diagnostic or fixed 50 |
| Resolved export | 742 keys | 263 codes plus 479 repeat references; classify proof→offer→decision without losing ordinals |
| Flinders/RMIT reviewed | 69 course-fields / 137 keys | 56 other-course rows already filled; 5 year; 7 binding; 1 international view; zero safely actionable |
| Other dated-intake cohort | 194 courses / 605 keys | prioritise stored-evidence La Trobe and ANU after Sydney |
| Six newer Sydney keys | 6 keys / 3 courses | current evidence held by missing exact date/calendar; historical 15:30 writer return unknown |

Potentially recoverable counts remain unknown until first failed transition and valid stored evidence are established.

## Requested versus achieved cadence

| Lane | Requested | Actually evidenced | Next / status |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | actual 21:01:24; coverage 21:02:12; queue 21:02:56 | 21:21 booked; 20:00 hourly result unavailable |
| S1-Build telemetry | hourly :10 | actual 21:10:43; screens 21:13:01; [Admin #2317](https://github.com/msinghbs-ai/coursefinder-admin/commit/e36fe262db680b416dcf61e1e2f01122412e3a16) | next intended 22:10 |
| S1-Build engineering | named approvals | s1955 live; first `NO_WRITER_ROW` x3; no open Pilot PR | name keys/follow retry; Reader normalisation next; PC-V73-28 after isolation proof |
| Recovery/UniFinder | manual, no timer | last return 19:49; COORD routes published 20:21; no pickup | Platform Admin re-engages existing Recovery chat; no duplicate timer |
| Feedback Closure | hourly :05 | actual 20:05; before-state and regressions merged in #2260 | 21:05 result not yet recorded on main |
| S2-AER | :06/:26/:46 | actual through 21:06:36 | next declared 21:26 |
| S2-Admission-Shadow | isolated, no timer | `804139f`; local tests only | review only; S1-Build is production integrator |

Scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** the retryable classification improves accountability but has produced no retained gain, matched latency sample, productive unattended cycle or authenticated Website/Zoho parity.
- The three `NO_WRITER_ROW` keys are an engine action: identities and actual retry state are not on the signed first page. The historical 4,149 intake keys remain closed and untouched.
- Current queue changes are activity, not gains: queued proofs without course 4,827; intake left-to-sweep 2,174; intake binding 561; target-year intakes 964; READY fees 42 and English 34. Bulk-equivalence is unknown after the failed read.
- Website/Zoho per-field lag, backlog, receipt identity and parity remain unknown. `ar:6683` still lacks receipt/evidence linkage in the signed drawer.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, 415 tasks not moving and read timeouts across Coverage/Queues/Scheduled jobs.
- Fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/card fee-year rendering, field evidence-view defect, edge drift and consumer monitoring keys remain unresolved.

## Owners and next actions

1. **S1-Build:** name the three `NO_WRITER_ROW` keys, confirm retry armed and follow one through the next existing trigger to writer decision/receipt/canonical result; repair the `MVPSUA` read fault and establish hourly cadence; retest weekly failures on current main; return PC-V73-28 pickup/population/build-key assessment; classify historical 4,143 keys or fixed sample; investigate READY rows, supersede rollbacks and evidence-view gaps.
2. **COORD-S1:** keep one scorecard; independently verify any s1955 retry result and the first Sydney value through receipt, canonical read-back, net cohort movement and consumers. Keep the 20:00 hour unknown until a real cut exists.
3. **S1-UniFinder-Recovery:** once re-engaged, execute the published 20:21 paste: one HDR course end to end before six more; separately prove the Sydney Graduate Diploma fee band from stored evidence. No second approval, fresh capture for fee, widening, replay or forced admission.
4. **Feedback Closure:** compare any receipt against the Sydney before-state and retain the four reopened regressions until owners return.
5. **Platform Admin action:** re-engage the existing S1-UniFinder-Recovery chat with COORD-S1’s 20:21 paste. Decisions still open separately: shared-page attribution, departed-code visibility, binding route, non-Sydney calendars, Website/Zoho keys, Curator restoration/conflicts, S2-AER Decision M and optional Griffith audience-evidence grant.
6. **Programme Control:** check the named s1955 retry, Recovery pickup, current-main timeout retest, Feedback 21:05 return, direct S2 and reader branch. Do not create duplicate timers, approvals or engineering branches.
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
