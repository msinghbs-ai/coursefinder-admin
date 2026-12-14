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
**Last material update** · 15 Dec 2026, 00:23 AEDT · PC-V73-20261215-35 · [SingleQueue milestone 2](https://github.com/msinghbs-ai/coursefinder-admin/commit/fab8bef5ff02bbf1325c5de5ca981e4391509553) · [S1-Build 00:16 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/7664697347ff50ca9173545eddd201a0cc485c04).

**Source cut and limits.** S1-Build local canonical environment at 00:05 and first governed local admission at 00:12; telemetry actual 00:10:47 with signed screens 00:13:12; COORD-S1’s requested 23:01 and 00:01 returns had not landed by 00:16; S2-AER actual through 00:06 in [Admin #2334](https://github.com/msinghbs-ai/coursefinder-admin/commit/c7bb0126f55982f6632975dac75cc221809d045e); Feedback Closure remains open at [Admin #2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322); reader-review [Batch 22](https://github.com/msinghbs-ai/coursefinder-admin/tree/pc-aer-scholarship-pilot-review-20261203/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-22); direct S2-Admission-Shadow remains isolated at [`804139f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf). Programme Control used repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover the merged Engine-AdmissionDecisionConsolidation / bounded retry release [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257); no repeat approval. PC-V73-28 approves one Engine-AdditionalIntakeFacts PR after Reader-PrintedTextNormalisation, subject to build-key isolation. PC-V73-29 keeps P0 open until a fresh reader value has a committed receipt and canonical read-back. PC-V73-30 is the Sydney HDR calendar decision; no repeat approval. PC-V73-33 holds the stale CSU intake candidate and keeps two fee diagnostics uncounted. Platform Admin approved **Engine-AdmissionSingleQueue by name**; PC-V73-34 acknowledged the start once. [PC-V73-35](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261215-35) holds release acceptance on the newly exposed restoration boundaries and hands off the exact Macquarie deadline cases without granting a writer call. Historical replay/reopen, hold bypass, R5, broader matching and implied release remain unauthorised.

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

The fixed cohort is COORD-S1’s last signed-screen report, not independently re-queried by Programme Control. Same-scope net priority gain remains **0 through the 23:51 completeness cut**. The 20:00, 21:00, 22:00 and 23:00 closed-hour cards are unavailable because the Coverage fold read failed; they are not reported as zero. The hourly build itself did run at 23:51. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 23:25

1. **SingleQueue reached a canonical local environment and a first governed local admission.** S1-Build reports schema plus 209 configuration/data tables and 327,171 rows loaded locally; the real tick, prover, canonical fee writer, catalogue triggers, read-back and validator were used. The first positive locally wrote a 2027 annual fee and produced a receipt. This is local evidence, not a production gain or consumer acceptance.
2. **The actual branch advanced to RC1 without a PR.** `engine/admission-single-queue` is six commits ahead and zero behind Pilot main at exact head [`ce92653`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ce92653be34a0215e75ae93f10b565bba0caf036). It contains migration `20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql`. There is no Pilot PR, exact-head workflow run, merge, deployment, security result or UAT.
3. **The local demonstration exposed two restoration failures and one misleading settlement.** Removing a previously admitted fee produced `NO_STRUCTURED_FEE_ROWS`, while settlement reused the same job’s earlier decision and labelled the missing value `held / ADMITTED`. Superseding the row under its retained source key produced `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING`. RC1’s trace and Layer 4 fee-change work do not yet resolve those restoration paths.
4. **The local consumer result is incomplete.** The positive was visible through the local database v3 path, but Website and Zoho had no pulled copy. That is a local boundary, not authenticated production parity.
5. **Configuration collection completed, but its decrypted completeness remains owner-reported.** Four successful read-only workflows stored encrypted baselines. S1-Build reports only one view and vector embeddings excluded from the admission path. GitHub independently shows four temporary ciphertext branches, including the later `config-baseline/49294785113`; all four need deletion read-back when no longer required.
6. **Production remains at zero retained gain.** Completeness moved to 23:51 with all headline values unchanged. Seven fee diagnostics remain `ADMITTED` while tuition remains 12,067. The local missing-value/old-decision result is a plausible lead, not a production wrong-receipt finding. Three `NO_WRITER_ROW` intake keys are now three hours old without visible retry.
7. **The hourly build ran; the read model is failing.** The Coverage fold failed for the fifth run under `X54ZXR`, but its completeness snapshot says the hourly build ran at 23:51. The first failed stage is therefore the fold read, not the hourly build. The target behind the earlier scheduler failure remains unknown.
8. **COORD-S1 is silent for two requested hours.** No 23:01 or 00:01 return landed by 00:16. This is a silent mailbox, not evidence of engine outage.
9. **Reader Batch 22 produced two exact Macquarie deadline positives and one negative control.** On pinned reader `8932310b5ecc`, active mapping v29 and job `93d768de-b5e8-415c-95da-818df6aa42f4`, 116112F and 118457J return `ROW_VERIFIED` for a 13 November 2026 deadline against Session 1 starting 22 February 2027. 118458H returns `DEADLINE_TOO_FAR_BEFORE_START` and must not be admitted. No mapping delta or live deadline admission occurred; canonical Macquarie deadlines remain zero.
10. **Direct S2 and S2-AER remain unchanged.** S2-Admission-Shadow is isolated at `804139f`, local evidence only. S2-AER woke through 00:06; Macquarie 100 / Griffith 67 gaps, admitted 0, spend US$0.00. Decision M and the optional Griffith audience-evidence grant remain Platform Admin decisions.
11. **Feedback Closure remains open.** #2322 still reports the UQ fee-year card regression grouped with rows 52 and 207. No acceptance change has landed; do not duplicate the PR.
12. **Release acceptance remains held.** Before a SingleQueue PR, require exact-head tests for restoration after row loss, retained source-key collision, misleading prior-decision settlement, manual locks, duplicate replay, rollback, fee-change Layer 4 approval/rejection and consumers. Once a PR exists, apply the complete PC-V73-25 gate set; after merge, separately prove deployment, security, targeted UAT and retained production gain.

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
| COORD-S1 | :01/:21/:41 | last actual 22:01:39; 23:01 and 00:01 missing by 00:16 | silent mailbox; resume one comparable scorecard |
| S1-Build telemetry | hourly :10 | actual 00:10:47; signed screens 00:13:12; [Admin #2336](https://github.com/msinghbs-ai/coursefinder-admin/commit/7664697347ff50ca9173545eddd201a0cc485c04) | next declared 01:10 |
| S1-Build engineering | named SingleQueue approval | local environment 00:05; first local admission 00:12; RC1 at `ce92653`; no PR | resolve restoration boundaries; complete exact-head regressions |
| Recovery/UniFinder | manual, no timer | last return 19:49; Sydney routes published; no pickup | Platform Admin re-engages existing Recovery chat; no duplicate timer |
| Feedback Closure | hourly :05 | last material actual 22:05; #2322 still open; no new main record | update/rebase existing PR; row 498 stays Retest required |
| S2-AER | :06/:26/:46 | actual through 00:06 | next declared 00:26 |
| S2-Admission-Shadow | isolated, no timer | `804139f`; local tests only | review only; S1-Build is sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** no retained same-scope gain, matched production latency sample, productive unattended cycle or authenticated Website/Zoho parity.
- SingleQueue’s local M2 evidence is real but exposes restoration and settlement defects. It has no PR, checks, merged SHA, deployment or production UAT.
- Seven production fee diagnostics remain unproved; the three retryable intake keys remain open. Historical 4,149 keys remain closed and untouched.
- Queue activity remains churn: proofs without course 4,849; fee / English / intake left-to-sweep 4,179 / 4,001 / 2,710; binding 573 / 53 / 45; quote misses 122 / 3.
- Website/Zoho per-field lag, backlog, receipt identity and parity remain unknown. `ar:6683` still lacks production receipt/evidence linkage in the signed drawer.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, 415 tasks not moving and repeated read timeouts. Jobs: Degraded 3, Held 148, Active 111, Retired 133.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved.
- Macquarie Batch 22 is exact safe work only. Authority for a deadline writer must be confirmed; the negative control and course-specific binding must be preserved.
- The CSU 120702E stale candidate remains held. Sydney remains an inactive operator lane, not an engine outage.

## Owners and next actions

1. **S1-Build:** convert every local restoration boundary into an exact-head regression; prevent a missing value being labelled ADMITTED from a prior same-job decision; resolve or explicitly hold retained source-key collisions; complete manual-lock, duplicate, rollback, Layer 4 fee-change and consumer tests. Name and reconcile the seven production fee diagnostics, three `NO_WRITER_ROW` keys and failed scheduler target. Include all four temporary configuration branches in the deletion inventory.
2. **COORD-S1:** resume one comparable scorecard. For Macquarie Batch 22, identify whether an existing authorised deadline lane owns the two exact positives; if yes, require per-case receipt and canonical/consumer read-back while retaining 118458H as the negative control; if no, return one named decision. Keep local success separate from production gain.
3. **S1-UniFinder-Recovery:** once re-engaged, execute the already-authorised Sydney route. Separately preserve CSU 120702E at 1 Mar 2027; do not activate v15 or invoke its writer without newer official stored evidence satisfying PC-V73-33.
4. **Feedback Closure:** keep rows 52, 207 and 498 at Retest required; update/rebase #2322 rather than opening a duplicate; re-close only after card and details show the same correct year.
5. **Platform Admin action:** re-engage the existing Recovery chat for Sydney. No further SingleQueue approval is needed. Other open decisions remain shared-page attribution, departed-code visibility, binding route, non-Sydney calendars, Website/Zoho keys, Curator restoration/conflicts, S2-AER Decision M and the optional Griffith grant.
6. **Programme Control:** check for the first SingleQueue PR and exact-head tests; verify all temporary baseline branches are deleted when due; follow the Macquarie deadline handoff, production fee/retry reconciliation, COORD return, #2322, direct S2 and reader branch. Do not create duplicate timers, approvals or engineering branches.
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
