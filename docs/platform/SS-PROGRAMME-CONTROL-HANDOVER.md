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
**Last material update** · 14 Dec 2026, 20:18 AEDT · PC-V73-20261214-31 · [COORD-S1 20:01](https://github.com/msinghbs-ai/coursefinder-admin/commit/62e641b8e4ce26c361c3ae68c2d3b55bd6aa630d) · [S1-Build 20:10](https://github.com/msinghbs-ai/coursefinder-admin/commit/0f7fd45f0f800babd61fbbfacabfefe0bf5de9ba).

**Source cut and limits.** COORD-S1 actual 20:01:21, signed coverage 20:02:25, hourly export 20:04:49 and queue export 20:05:22; S1-Build actual 20:10:45, signed screens 20:12:57; Feedback Closure actual 20:05 / signed Portal 20:06–20:10 in open [Admin #2260](https://github.com/msinghbs-ai/coursefinder-admin/pull/2260); S2-AER actual through 20:06:29 in [Admin #2311](https://github.com/msinghbs-ai/coursefinder-admin/commit/fa23d083bf915886c928ed2a931541322589fa01); S2-Admission-Shadow isolated head [`804139f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf). Programme Control used repository and owner evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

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

The fixed cohort is COORD-S1’s signed-screen report, not independently re-queried by Programme Control. Net priority gain is **0 for seventeen consecutive closed hours**. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 19:53

1. **Hourly evidence resumed, but useful throughput remains zero.** The measure was late rather than stopped: 18:00 closed with 40 checks/0 receipts and 19:00 with 15 checks/0 receipts, after 648 checks at 17:00. Check volume alone does not establish a tick outage.
2. **Inputs are arriving and being parked before the writer.** Attempt IDs rose by about 318. Intake `FIELD_HELD_LEFT_TO_SWEEP` rose 1,408→1,651 (+243), with new page-one examples parked `not_lacking` at zero attempts. The number that are genuinely additional dates is unknown. This is approved Engine-AdditionalIntakeFacts scope; pickup and build-key safety are pending.
3. **s1955 is deployed and exact-head release gates passed.** [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) merged as [`907fecdfb`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938). Deploy, security and [signed targeted UAT 49246140979](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49246140979) passed after one validator-read retry. No historical replay. No new s1955 outcome class or admission gain is visible on a signed screen.
4. **The deployed weekly run failed and release acceptance remains held.** [Run 49240059993](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49240059993), on pre-s1955 main `d289a72ed`, ended 19 failed / 2 flaky / 4 skipped / 106 passed versus 14 failed on 7 Dec. First observed stages include Admin HTTP 500/response timeouts, performance timeouts and a `portal_course_search_v2` statement timeout for “Social Work”. Owner: S1-Build. This does not prove an s1955 regression or require rollback; it requires classification and a current-main retest.
5. **The timeout family worsened.** Rollup failures doubled 8→16, dispatcher failures 9→18 and banner reference moved to `DKU5G8`. Coverage loaded at 20:12, Queues & yield still returned HTTP 500 and the yield table remained empty. S1-Build must establish one fault or several.
6. **A bounded fee candidate now exists for PC-V73-29.** Sydney has 22 `FEE_LEVEL_BAND_MISSING` keys across six otherwise priority-complete courses. Safe first example: `ar:21879`, 006430G. Potentially +6 courses is an upper bound, not a forecast. UniFinder must prove the exact Graduate Diploma band from stored first-party evidence; never widen it to fit a value. Writer follow-through begins only after a qualified configuration exists.
7. **Sydney HDR execution remains authorised but unclaimed after the decision.** Recovery is the only authorised Sydney owner and has no timer; last return was 19:49. PC-V73-30 needs an authenticated operator, not another approval. Feedback Closure recorded the signed before-state for all seven courses: displayed intakes are undated and fees are unchanged controls.
8. **Feedback evidence advanced without a new closure.** At 20:05, 44 closed rows had been regression-checked today; four regressions remain reopened (CSU 795/797/798 and VU 207). Totals remain 827 / 194 closed / 50 held / 583 remaining. [Admin #2260](https://github.com/msinghbs-ai/coursefinder-admin/pull/2260) is records-only; Programme Control added its missing automerge label after green checks.
9. **S2 lanes remain distinct.** Direct S2 is isolated at `804139f`, reports 46 local passes and strict TypeScript, and remains four commits behind Pilot main with no PR, CI, deployment or production inference. S2-AER actually woke 19:26:43, 19:46:59 and 20:06:29; gaps Macquarie 100 / Griffith 67, admitted 0, spend US$0.00. Sydney delegation does not imply Decision M or a Griffith grant.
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
| COORD-S1 | :01/:21/:41 | actual 20:01:21; coverage 20:02:25; exports 20:04–20:05 | 20:21 booked |
| S1-Build telemetry | hourly :10 | actual 20:10:45; screens 20:12:57; [Admin #2312](https://github.com/msinghbs-ai/coursefinder-admin/commit/0f7fd45f0f800babd61fbbfacabfefe0bf5de9ba) | next intended 21:10 |
| S1-Build engineering | named approvals | s1955 merged/deployed/UAT green; no Pilot PR open | Reader normalisation next; then PC-V73-28 after isolation proof |
| Recovery/UniFinder | manual, no timer | Sydney evidence through 19:49; no post-decision pickup | route HDR and fee-band scopes; no second approval |
| Feedback Closure | hourly :05 | actual 20:05; signed before-state and regressions read 20:06–20:10 | next 21:05; #2260 open pending automerge |
| S2-AER | :06/:26/:46 | actual through 20:06:29 | next declared 20:26 |
| S2-Admission-Shadow | isolated, no timer | `804139f`; local tests only | review only; S1-Build is production integrator |

Scheduled, fired, read, changed, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** no comparable retained gain, matched latency sample, two productive unattended cycles or authenticated Website/Zoho parity for a new retained transition.
- Current queue changes are activity, not gains: queued proofs without course 4,811; intake left-to-sweep 1,651; intake binding 549; English binding 49; bulk-equivalence English 7,472. READY fees 42 and English 33 remain unproved.
- Website/Zoho per-field lag, backlog, receipt identity and parity remain unknown. The `ar:6683` Portal display matches, but the Admin drawer still shows zero attempts, no linked evidence and not verified.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, scheduled job counts stale at 18:59, 415 tasks not moving.
- Firecrawl “Other” rose to 8,051/200 with 31 refused, about +268 in the hour. Automatic/on-demand attribution is unknown; no breach is inferred.
- Fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/card fee-year rendering, field evidence-view defect and consumer monitoring keys remain unresolved.

## Owners and next actions

1. **S1-Build:** classify weekly-run failures and retest failed paths on current main; explain rollup/dispatcher timeout growth; expose signed per-hour offers and s1955 outcomes; return PC-V73-28 pickup, affected population and build-key assessment; classify the historical 4,143 keys or fixed sample; investigate READY rows, supersede rollbacks, Firecrawl attribution and stuck entry reads.
2. **COORD-S1:** route the authorised HDR and fee-band scopes to the existing Sydney owner without another approval. Maintain the scorecard and independently verify the first new value through receipt, canonical read-back, cohort movement and consumers. Report unavailable operator or consumer access explicitly.
3. **S1-UniFinder-Recovery:** prove one HDR course end to end before the other six; separately check the Sydney Graduate Diploma fee band from stored evidence and stop if it is not exact. No fresh capture for the fee route, widening, replay or forced admission.
4. **Feedback Closure:** compare any reported receipt with the recorded Sydney before-state; retain the four reopened regressions until their owners return; merge records through #2260.
5. **Platform Admin decisions still open:** shared-page attribution, departed-code visibility, binding route, non-Sydney calendars, read-only Website/Zoho keys, Curator restoration/conflicts, S2-AER Decision M and optional Griffith audience-evidence grant.
6. **Programme Control:** check current-main timeout retest, Recovery pickup, #2260 merge, direct S2, reader branch and a reader→receipt→canonical result. Route a hold for a failed/stale/cancelled required gate; do not create duplicate timers, approvals or engineering branches.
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
