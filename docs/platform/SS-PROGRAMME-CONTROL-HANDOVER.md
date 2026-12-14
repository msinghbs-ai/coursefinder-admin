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
**Last material update** · 14 Dec 2026, 23:25 AEDT · PC-V73-20261214-34 · [Engine-AdmissionSingleQueue start](https://github.com/msinghbs-ai/coursefinder-admin/commit/0c2a7e528cdbaf17b65dcfc0b9c69892771f2c8c) · [S1-Build 23:17 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/3ee6097abb528284750c064c52994e2d272c15c7).

**Source cut and limits.** S1-Build actual pickup 22:55 and records return 23:05; schema dump actual 22:56:27–23:17:06; configuration-baseline run started 22:58:42 and remained in progress with no artifact at 23:25; S1-Build telemetry actual 23:11 with signed screens 23:13:28; COORD-S1’s requested 23:01 return had not landed by 23:25; S2-AER actual through 23:06 in [Admin #2330](https://github.com/msinghbs-ai/coursefinder-admin/commit/a5728e7710e5e2d60026fa4cdfd2d0cbb48a07f7); Feedback Closure remains open at [Admin #2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322); reader-review remains [Batch 21](https://github.com/msinghbs-ai/coursefinder-admin/blob/pc-aer-scholarship-pilot-review-20261203/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-21/README.md); direct S2-Admission-Shadow remains isolated at [`804139f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf). Programme Control used repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover s1955 and bounded future retry; do not request them again. [PC-V73-28](https://github.com/msinghbs-ai/coursefinder-admin/blob/5425c4f826ccdf1eb39f229ab38d01b3ec70d033/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-28) approves one Engine-AdditionalIntakeFacts PR after Reader-PrintedTextNormalisation, subject to build-key isolation. [PC-V73-29](https://github.com/msinghbs-ai/coursefinder-admin/blob/b05e0cf55fa4679d6f38b3505c29e4667b22bab7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-29) keeps P0 open until a fresh reader value has a committed receipt and canonical read-back. [PC-V73-30](https://github.com/msinghbs-ai/coursefinder-admin/blob/9e8e45972787a9c3af5388fe7f9e5200a4d330a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-30) is the Sydney HDR calendar decision; no repeat approval. PC-V73-33 holds the stale CSU intake candidate and keeps two fee diagnostics uncounted. Platform Admin has now approved **Engine-AdmissionSingleQueue by name** and S1-Build has started it; [PC-V73-34](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-34) acknowledges that first confirmed operation once and adds no authority. Historical replay/reopen, hold bypass, R5, broader matching and implied release remain unauthorised.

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

The fixed cohort is COORD-S1’s last signed-screen report, not independently re-queried by Programme Control. Same-scope net priority gain remains **0 through the 22:50 cut**. The 20:00, 21:00 and 22:00 closed-hour activity is unavailable because the hourly source is stale; it is not reported as zero. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 22:24

1. **Engine-AdmissionSingleQueue moved from proposed to approved and actually started.** Admin #2329 records Platform Admin approval by name and S1-Build’s 22:55 pickup. This supersedes PC-V73-33’s “draft, not commissioned” state for the named assignment only. It does not approve the wider v7.4 review or imply release.
2. **The actual Pilot branch is bounded and has no product migration yet.** Branch `engine/admission-single-queue` is exactly one verified commit ahead and zero behind base [`907fecdfb`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938), at head [`0b577ad8e`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/0b577ad8eabb50fe5ae01237571c37dec76f9905). Only the schema-dump workflow and configuration-baseline exporter changed. There is no migration, Pilot PR, merge, deployment or acceptance.
3. **The live schema dump completed; the configuration baseline did not.** [Run 49280592359](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49280592359) succeeded on Pilot main and produced snapshot branch `db-schema-dump/49280592359` at `99fbb434c11c23ec01c2aa917173120d3f751a67`; `schema.sql` MD5 is `eb3ba3a8a87d6e64d2c51d1383ec652c`. [Run 49280965813](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49280965813) remained inside the read-only configuration export at 23:25 with no artifact. Canonical reconstruction is **started, not achieved**.
4. **The configuration workflow can be green despite a missing table.** The exporter catches individual table failures and records `kind: failed` while continuing. Acceptance therefore requires artifact identity and SHA-256 manifest, zero failed required tables, explicit exclusions and dropped columns, no personal/secret/log/receipt/operational-history data, deliberate missing dependencies, and exact-head local load plus the S2 harness. A green job alone is insufficient.
5. **COORD-S1 missed its 23:01 return.** No new COORD outbox record landed by the 23:25 cut. This is a silent mailbox, not proof of an engine outage. The last comparable scorecard remains valid only to its stated cut.
6. **The production hourly measure failed for a third closed hour.** The fold failed again under `T7G6WP`; 20:00, 21:00 and 22:00 are unknown. One new rollup/dispatcher failure appeared, now 17 / 19. S1-Build must name the failed target and distinguish not-started from timed-out.
7. **No current-production recovery is accepted.** Three `NO_WRITER_ROW` intake keys remain about two hours old with no visible retry. Fee diagnostics remain seven while tuition remains 12,067. The two fee keys, receipts, canonical before/after and Website/Zoho observation are still absent.
8. **Queue motion remains churn, not gain.** Proofs without a course are 4,842; fee / English / intake left-to-sweep are 4,144 / 3,926 / 2,563; target-year-unproved intakes 980; binding missing 571; attempt identities rose by 401. Eligible-work-to-retained-gain conversion remains unproved.
9. **The direct S2, reader and S2-AER lanes did not materially change.** S2-Admission-Shadow remains isolated at `804139f`, local evidence only. Reader Batch 21 remains the CSU stale-evidence hold. S2-AER woke through 23:06; Macquarie 100 / Griffith 67 gaps, admitted 0, spend US$0.00.
10. **Feedback Closure remains an open records PR.** #2322 still reports row 498 with the UQ fee-year card regression, grouped with rows 52 and 207. No main acceptance change has landed; do not duplicate the PR.
11. **Measured reconstruction explains why the baseline is needed, not that it is complete.** [Admin #2328](https://github.com/msinghbs-ai/coursefinder-admin/commit/ac72454689073eeb2fb762ab354baf0fe9d69d29) reports the 19 Nov schema loaded locally in 4.7 seconds, but 537 of 788 later migrations failed because required configuration/reference rows are absent. It also found 226 of 3,268 function bodies differ, including 18 admission-related. These are measurements, not a deployed correction.
12. **Release acceptance remains held.** When a candidate exists, require exact base/head, migration order, forward and rolled-back rehearsal, all mapped regressions, production-writer/governance parity, concurrency, manual-lock and Layer 4 existing-year-fee tests, required exact-head checks and last-main deployed UAT. After merge, separately prove deployment, security, targeted UAT, retained cohort gain and consumer observation at the merged SHA.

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
| COORD-S1 | :01/:21/:41 | last actual 22:01:39; 23:01 and 23:21 had no landed record by 23:25 | silent mailbox; resume one comparable scorecard |
| S1-Build telemetry | hourly :10 | actual 23:11; signed screens 23:13:28; [Admin #2331](https://github.com/msinghbs-ai/coursefinder-admin/commit/3ee6097abb528284750c064c52994e2d272c15c7) | next declared 00:10 |
| S1-Build engineering | named approvals | SingleQueue actual pickup 22:55; schema dump succeeded; configuration export still running; no PR | complete fail-closed baseline; then exact-head build gates |
| Recovery/UniFinder | manual, no timer | last return 19:49; COORD routes published 20:21; no pickup | Platform Admin re-engages existing Recovery chat; no duplicate timer |
| Feedback Closure | hourly :05 | last material actual 22:05; #2322 still open; no new main record at 23:25 | update/rebase existing PR; row 498 stays Retest required |
| S2-AER | :06/:26/:46 | actual through 23:06 | next declared 23:26 |
| S2-Admission-Shadow | isolated, no timer | `804139f`; local tests only | review only; S1-Build is sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** neither the s1955 retryable class nor the two fee `ADMITTED` diagnostics has a retained same-scope gain, matched latency sample, productive unattended cycle or authenticated Website/Zoho parity.
- Engine-AdmissionSingleQueue is approved and started, but its current work is baseline capture only. It has no migration, PR, merged SHA, deployment or UAT.
- Hourly admissions and bottleneck evidence is stale. Coverage totals are comparable and unchanged; three closed hours are unknown.
- The three `NO_WRITER_ROW` keys remain an engine action. Historical 4,149 keys remain closed and untouched.
- Queue activity is not gain: proofs without course 4,842; fee / English / intake left-to-sweep 4,144 / 3,926 / 2,563; binding 571; target year 980. Bulk-equivalence remains unknown.
- Website/Zoho per-field lag, backlog, receipt identity and parity remain unknown. `ar:6683` still lacks receipt/evidence linkage in the signed drawer.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, 415 tasks not moving and repeated read timeouts. Jobs: Degraded 3, Held 148, Active 111, Retired 133.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved.
- The CSU 120702E stale candidate remains held. Sydney remains an inactive operator lane, not an engine outage.

## Owners and next actions

1. **S1-Build:** finish the configuration export; publish its artifact identity and manifest; fail closed on missing required tables; prove exact-head local load and the S2 harness. Keep the artifact ephemeral. Then return a candidate only with full migration/rehearsal/regression/concurrency/writer/governance evidence. Separately name the failed hourly target, three `NO_WRITER_ROW` keys and two unproved fee keys; prove one existing-trigger retry and both fee read-backs.
2. **COORD-S1:** resume one comparable scorecard; verify any retained gain through receipt, canonical read-back, cohort and consumers; keep the silent mailbox distinct from engine health; retain the Batch 21 CSU hold.
3. **S1-UniFinder-Recovery:** once re-engaged, execute the published Sydney routes. Separately preserve CSU 120702E at 1 Mar 2027; do not activate v15 or invoke its writer without newer official stored evidence satisfying PC-V73-33.
4. **Feedback Closure:** keep rows 52, 207 and 498 at Retest required; update/rebase #2322 rather than opening a duplicate; re-close only after card and details show the same correct year.
5. **Platform Admin action:** re-engage the existing Recovery chat for the already-authorised Sydney work. No further SingleQueue approval is needed. Other open decisions remain shared-page attribution, departed-code visibility, binding route, non-Sydney calendars, Website/Zoho keys, Curator restoration/conflicts, S2-AER Decision M and the optional Griffith audience-evidence grant.
6. **Programme Control:** check configuration-run completion and artifact completeness; check for the first SingleQueue PR and its exact-head gates; keep current-production recovery separate; check #2322, COORD return, Recovery pickup, direct S2 and reader branch. Do not create duplicate timers, approvals or engineering branches.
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
