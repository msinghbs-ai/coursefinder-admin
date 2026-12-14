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
**Last material update** · 14 Dec 2026, 22:24 AEDT · PC-V73-20261214-33 · [COORD-S1 22:01](https://github.com/msinghbs-ai/coursefinder-admin/commit/8b820f22ac93c43537f33f0ba47bbcc6bc393c16) · [S1-Build 22:10/22:13](https://github.com/msinghbs-ai/coursefinder-admin/commit/f79d83e3876eba3d2015d68776f04067ca23842a).

**Source cut and limits.** COORD-S1 actual 22:01:39, signed Coverage 22:02:31 and exports 22:03:14; S1-Build actual 22:10, signed screens 22:13:10; S2-AER actual through 22:06:48 in [Admin #2321](https://github.com/msinghbs-ai/coursefinder-admin/commit/cb059c8b9576cf3460a4f882c25f3b553cbac7a3); Feedback Closure actual 22:05 / signed Portal 22:06–22:07 in open [Admin #2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322); reader-review [Batch 21](https://github.com/msinghbs-ai/coursefinder-admin/blob/pc-aer-scholarship-pilot-review-20261203/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-21/README.md); S2-Admission-Shadow isolated head [`804139f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf). Programme Control used repository and owner evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover s1955 and bounded future retry; do not request them again. [PC-V73-28](https://github.com/msinghbs-ai/coursefinder-admin/blob/5425c4f826ccdf1eb39f229ab38d01b3ec70d033/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-28) approves one Engine-AdditionalIntakeFacts PR after Reader-PrintedTextNormalisation, subject to build-key isolation. [PC-V73-29](https://github.com/msinghbs-ai/coursefinder-admin/blob/b05e0cf55fa4679d6f38b3505c29e4667b22bab7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-29) keeps P0 open until a fresh reader value has a committed receipt and canonical read-back. [PC-V73-30](https://github.com/msinghbs-ai/coursefinder-admin/blob/9e8e45972787a9c3af5388fe7f9e5200a4d330a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-30) is the Sydney HDR calendar decision; no repeat approval. [PC-V73-33](https://github.com/msinghbs-ai/coursefinder-admin/blob/pc-v73-20261214-33-stale-evidence-and-telemetry/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-33) holds the stale CSU intake candidate and keeps two fee diagnostics uncounted. Historical replay/reopen, hold bypass, R5, broader matching and implied release remain unauthorised.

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

The fixed cohort is COORD-S1’s signed-screen report, not independently re-queried by Programme Control. Same-scope net priority gain remains **0 through the 22:02 cut**. The 20:00 and 21:00 closed-hour activity is unavailable because the hourly source is stale; it is not reported as zero. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 21:18

1. **The hourly source is now confirmed stale, not two-hourly.** It last refreshed at 20:04:49; the 20:00 and 21:00 hours and “passed proof, no write” are unavailable. Coverage/Queues/Scheduled jobs again failed under HTTP 500 / `TCPQHK`. Scheduler failure counters are flat, so whether the build is not started or times out inside a recorded-success run is unknown.
2. **Engine activity slowed without a measured gain.** Dispatcher and automation 24-hour starts both fell by 767. Attempt IDs rose about 220 (`ar:23705`→`ar:23926`) after about 660 in the prior hour. Intake parking grew +118 after +523. Queued proofs without course rose 4,827→4,839. The cause is unknown; activity is not retained value.
3. **Two fee attempts are reported `ADMITTED`, but acceptance is unknown.** Fee diagnostics moved 5→7. The 21:51 tuition total stayed 12,067, the Coverage fold did not load, and receipt, canonical before/after and Website/Zoho observation are absent. PC-V73-33 requires named keys and complete read-back before any gain is counted.
4. **The first s1955 retryable class has not retried visibly.** Three intake keys remain at `NO_WRITER_ROW`, now about one hour old, with no new keys, closure or retry visible. Historical `NO_ROW_OFFERED` remains 4,149. This is a recorded retryable outcome, not a recovered value.
5. **The configuration backlog grew.** Target-year-unproved intakes 964→969; binding missing 561→568; READY English 34→39; intake left-to-sweep 2,174→2,292; fee / English left-to-sweep 4,085 / 3,870. Bulk-equivalence remains absent from the signed class list and is unknown, not zero.
6. **Reader Batch 21 found a distinct stale-evidence regression and correctly admitted nothing.** CSU 120702E has a 28 Feb 2027 `ROW_SUPERSEDES` candidate from 3 Dec evidence, while the active 1 Mar 2027 row cites newer 12 Dec same-URL evidence and reads `FIELD_ALREADY_FILLED`. Candidate mapping v15 is inactive; v11 remains active; receipts are zero. PC-V73-33 routes the hold through COORD-S1/UniFinder: no v15 activation or writer call.
7. **Feedback found another card fee-year regression.** Open #2322 reports UQ 082609K: details show 2027 A$91,428 per year; card says “year not stated”. It joins rows 52 and 207 under S1-Build’s rendering defect. Open-record totals are 827 / 193 closed / 50 held / 584 remaining; main still records 194 / 50 / 583 until the PR merges.
8. **The v7.4 UniPIM review merged as review only.** [Admin #2323](https://github.com/msinghbs-ai/coursefinder-admin/commit/6c85f767b39b02ccae21335b03a4c882ccd52a30) says **ACCEPT WITH CHANGES**, recommends nine capabilities, a canonical function snapshot, one submit path, a durable conservation ledger, consumer observation and a standing UniFinder runner. Its `Engine-AdmissionSingleQueue` assignment is explicitly a draft. Nothing is approved, scheduled, built, deployed or accepted from it.
9. **Release state is unchanged.** [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257) remains merged/deployed as [`907fecdfb`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938), exact-head targeted UAT green. No open Pilot PR or new gate. The pre-s1955 weekly failures still need current-main retest; no rollback is inferred.
10. **Sydney remains an inactive operator lane, not an engine outage.** The exact HDR calendar and Graduate Diploma fee-band routes were published at 20:21. Recovery’s last return remains 19:49, it has no timer and no authorised operator has picked them up. PC-V73-30/31 already provide authority; no duplicate approval or timer.
11. **Direct S2 and S2-AER are unchanged.** S2-Admission-Shadow remains isolated at `804139f`, four commits behind Pilot main, local tests only, no PR/CI/deployment. S2-AER woke through 22:06:48; Macquarie 100 / Griffith 67 gaps, admitted 0, spend US$0.00. Decision M and the optional Griffith audience-evidence grant remain Platform Admin decisions.
12. **The reader-review branch advanced from Batch 20 to Batch 21.** The new branch artefact is the CSU stale-evidence hold above. It contains no configuration delta or admission. Do not duplicate the separate reader drafting task.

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
| COORD-S1 | :01/:21/:41 | actual 22:01:39; coverage 22:02:31; exports 22:03:14 | 22:21 booked; hourly source stale since 20:04:49 |
| S1-Build telemetry | hourly :10 | actual 22:10; screens 22:13:10; [Admin #2324](https://github.com/msinghbs-ai/coursefinder-admin/commit/f79d83e3876eba3d2015d68776f04067ca23842a) | next intended 23:10 |
| S1-Build engineering | named approvals | s1955 live; `NO_WRITER_ROW` x3 at ~1 h; fee diagnostics 5→7 unverified; no open Pilot PR | name keys; prove retries/fees; diagnose stale measure and −767 starts |
| Recovery/UniFinder | manual, no timer | last return 19:49; COORD routes published 20:21; no pickup | Platform Admin re-engages existing Recovery chat; no duplicate timer |
| Feedback Closure | hourly :05 | actual 22:05; 21:05 non-material; #2322 open | 23:05 booked; update existing PR; row 498 stays Retest required |
| S2-AER | :06/:26/:46 | actual through 22:06:48 | next declared 22:26 |
| S2-Admission-Shadow | isolated, no timer | `804139f`; local tests only | review only; S1-Build is production integrator |

Scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** neither the s1955 retryable class nor the two fee `ADMITTED` diagnostics have a retained same-scope gain, matched latency sample, productive unattended cycle or authenticated Website/Zoho parity.
- Hourly admissions and bottleneck evidence is stale. Coverage totals are comparable and unchanged; closed-hour activity is unknown.
- The three `NO_WRITER_ROW` keys remain an engine action. Historical 4,149 keys remain closed and untouched.
- Queue activity is not gain: queued proofs 4,839; intake left-to-sweep 2,292; binding 568; target year 969; READY fees 42 and English 39. Bulk-equivalence is unknown.
- Website/Zoho per-field lag, backlog, receipt identity and parity remain unknown. `ar:6683` still lacks receipt/evidence linkage in the signed drawer.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, 415 tasks not moving and repeated read timeouts. Jobs: Degraded 3, Held 148, Active 111, Retired 133.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved.
- The CSU 120702E stale candidate is a hold, not a regression to apply. The v7.4 review is not authority to build.

## Owners and next actions

1. **S1-Build:** identify and prove the two fee diagnostics end to end; name the three `NO_WRITER_ROW` keys and follow one through the next existing trigger; establish why the hourly measure is stale and why start counts fell 767; repair `TCPQHK`; retest weekly failures on current main; return PC-V73-28 isolation/population; classify the historical 4,143 keys or fixed sample; investigate READY rows, rollbacks, grouped card-year rendering and evidence-view gaps.
2. **COORD-S1:** keep one scorecard; verify any fee/retry result through receipt, canonical read-back, comparable cohort and consumers; route the Batch 21 CSU hold to UniFinder and prevent v15 activation/writer use; keep 20:00/21:00 activity unknown.
3. **S1-UniFinder-Recovery:** once re-engaged, execute the published 20:21 Sydney routes. Separately preserve CSU 120702E at 1 Mar 2027; do not activate v15 or invoke its writer unless newer official stored evidence satisfies PC-V73-33.
4. **Feedback Closure:** maintain rows 52, 207 and 498 at Retest required; update/rebase existing #2322; compare any Sydney or fee receipt against the before-state.
5. **Platform Admin action:** re-engage the existing Recovery chat for the already-authorised Sydney work. Separately decide whether to accept the v7.4 review and name its proposed step 0/step 1 scope; no decision is implied. Other open decisions remain shared-page attribution, departed-code visibility, binding route, non-Sydney calendars, Website/Zoho keys, Curator restoration/conflicts, S2-AER Decision M and optional Griffith audience-evidence grant.
6. **Programme Control:** check #2322 merge, named fee/retry outcomes, stale measure recovery, Recovery pickup, current-main weekly retest, direct S2 and reader branch. Do not create duplicate timers, approvals or engineering branches.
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
