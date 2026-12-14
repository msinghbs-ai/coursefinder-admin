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
**Last material update** · 15 Dec 2026, 01:25 AEDT · PC-V73-20261215-36 · [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) · [SingleQueue milestone 4](https://github.com/msinghbs-ai/coursefinder-admin/commit/2a0fd8b15d64e6cd855e3b4686634d53a7769ab5) · [S1-Build 01:15 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/3a183b825bcd8eb941e422218efff20780c41653).

**Source cut and limits.** Programme Control reviewed GitHub Admin main through the 01:15 S1-Build record, Pilot PR #2258 at exact head `86e955f885b35a12dfa0d4b3f494faccd5fc8e8b` over base `907fecdfba501c9c0b1deb8e695bea480858d938`, S2-AER through 01:06, Feedback Closure PR #2322, reader-review Batch 22 and the isolated S2-Admission-Shadow outbox. COORD-S1’s requested 23:01, 00:01 and 01:01 returns had not landed. Programme Control used repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover the merged Engine-AdmissionDecisionConsolidation / bounded retry release [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257); no repeat approval. PC-V73-28 approves one Engine-AdditionalIntakeFacts PR after Reader-PrintedTextNormalisation, subject to build-key isolation. PC-V73-29 keeps P0 open until a fresh reader value has a committed receipt and canonical read-back. PC-V73-30 is the Sydney HDR calendar decision. PC-V73-33 holds CSU 120702E. Platform Admin approved **Engine-AdmissionSingleQueue by name**; PC-V73-34 acknowledged its first operation once. [PC-V73-35](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261215-35) handed off two exact Macquarie deadline positives and one negative control. [PC-V73-36](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261215-36) acknowledges RC1 checks but holds merge and release acceptance. Engine-RestoreMissingAdmitted, Engine-TransientWriteRetry, BuildKeyStableIdentity, Engine-IntakePresenceByStart, configuration rule changes and the 299-key backfill are proposed only, not approved by implication.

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

The fixed cohort is S1-Build’s signed Coverage view, not independently re-queried by Programme Control. Same-scope retained priority gain remains **0**. The daily trend now reports tuition 12,069 while the hourly “Every field” result remains 12,067; these are not comparable and the extra two are not counted. Closed-hour activity remains unavailable because the Coverage fold failed for a sixth run. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 00:23

1. **A governed release candidate now exists.** [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) is open, non-draft and mergeable at exact head [`86e955f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/86e955f885b35a12dfa0d4b3f494faccd5fc8e8b), eight commits ahead and zero behind Pilot main `907fecdfb`. It changes ten files. It has no automerge and is not merged, deployed or accepted.
2. **Exact-head checks are substantially green, but green is not acceptance.** GitHub independently shows SingleQueue integration, migration dry-run, security gates, frontend build and test evidence succeeded at the reviewed head; the auto-merge workflow was deliberately skipped. Separate rolled-back rehearsal job [49299380052](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49299380052) succeeded. Its job payload does not expose the head SHA, so exact-head association is S1-Build-reported. The exact-head migration workflow’s rehearsal job itself was skipped.
3. **Previous failures were partly retested.** S1-Build reports 128 affected tests and s1955 passing, trace mismatches reduced from 2 to 0, manual-lock and duplicate cases passing, and Layer 4 fee-change approve/reject working in the local canonical rebuild. RC1 also stops labelling a missing current value ADMITTED; it records `ADMITTED_VALUE_MISSING`.
4. **Four release boundaries remain unmet.** A previously admitted missing value is not restored; a retained source-key collision still blocks readmission; a transient writer lock still settles permanently as `NATIVE_FEE_ROW_REFUSED`; Website and Zoho observation is absent. These are not documentation gaps: they are missing release behaviour or missing acceptance evidence.
5. **The fee-change switch documentation contradicts the code.** The migration setting description and function show value **1 = on** and values below 1 = off. The migration comment and PR body say “(1) turns it off”. The PR body also calls the item `provider_current_tuition`, while the migration opens `provider_current_tuition_validation`. Correct the operational text before release; no operator should be given a reversed control.
6. **Item 8 is not a global fee-change guarantee.** The new review helper handles post-deploy parked SingleQueue fee keys. S1-Build reports the existing sweep path still uses global `on_filled=supersede_if_differs`, with one Canberra hold override. A rolled-back probe found 4,214 parked fee keys and 299 clean differing proofs. A global/per-university `hold` change and any 299-key backfill require an explicit decision and re-proof plan; they are not included by implication.
7. **Temporary configuration branches are cleaned up.** GitHub branch search now returns no `config-baseline/*` branch, matching S1-Build’s deletion report. The decrypted manifest result remains lane-reported: 209 tables, zero failed and 327,171 rows; one absent view and embeddings remain excluded.
8. **Production is still stalled and now internally inconsistent.** At actual 01:10:39 / signed 01:12:52, the fixed cohort remained unchanged. Seven fee diagnostics are still `ADMITTED` and about 23 hours old; three `NO_WRITER_ROW` intake keys are about four hours old. Thirty-nine intake keys are freshly READY at 01:12 and are not yet stale; check the next existing tick before escalation.
9. **Unattributed activity continues under the pause.** The signed 24-hour view reports 178 on-demand-style edge calls, 22 catalogue locks and Firecrawl Other 153/200 with 3 refused. Attribution and intended owner are unknown. This is not counted as productive work or an outage.
10. **The hourly build ran; its read model failed.** The hourly build ran at 00:51, while the Coverage fold failed under `BKWS4C`. The first evidenced failure is the fold read. The production scheduler target behind earlier failures remains unidentified.
11. **COORD-S1 is silent for three requested hours, not proved down.** No 23:01, 00:01 or 01:01 return landed by the 01:15 record. S1-Build telemetry continues, so the silence is not evidence of engine outage.
12. **Other lanes are unchanged.** Recovery/UniFinder last returned at 19:49 and has no timer; do not assume it restarted. S2-AER woke through 01:06 with Macquarie 100 / Griffith 67 gaps, admitted 0 and spend US$0.00. S2-Admission-Shadow remains isolated at [`804139f`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf). Reader Batch 22 remains the latest; no Batch 23 or live deadline admission exists.
13. **Feedback Closure remains open.** [Admin #2322](https://github.com/msinghbs-ai/coursefinder-admin/pull/2322) still groups the UQ fee-year card defect with rows 52 and 207. It is records-only and unmerged; no acceptance change.
14. **No post-merge state exists.** #2258 has no merged SHA, deployment, security confirmation at a merged SHA, targeted UAT, retained production gain or consumer parity. Those gates remain future work, not inferred from PR status.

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
| COORD-S1 | :01/:21/:41 | last actual 22:01:39; 23:01, 00:01 and 01:01 missing | silent mailbox; resume one comparable scorecard |
| S1-Build telemetry | hourly :10 | actual 01:10:39; signed screens 01:12:52; [Admin #2341](https://github.com/msinghbs-ai/coursefinder-admin/commit/3a183b825bcd8eb941e422218efff20780c41653) | next declared 02:10 |
| S1-Build engineering | approved SingleQueue scope | PR #2258 open at `86e955f`; exact-head checks green except deliberate auto-merge skip; release boundaries open | correct control text; return bounded release plan |
| Recovery/UniFinder | manual, no timer | last return 19:49; no new pickup | Platform Admin re-engages existing Recovery chat; no duplicate timer |
| Feedback Closure | hourly :05 | #2322 open, unchanged materially | update/rebase existing PR; row 498 stays Retest required |
| S2-AER | :06/:26/:46 | actual through 01:06 | next declared 01:26 |
| S2-Admission-Shadow | isolated, no timer | `804139f`; local tests only | review only; S1-Build remains sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** no retained same-scope gain, matched production latency sample, productive unattended cycle or authenticated Website/Zoho parity.
- #2258 is a tested release candidate, not an accepted release. Restoration after row loss, retained-key recovery, transient retry and consumer observation remain unmet.
- The reversed switch text is an operational defect. The global existing-fee rule and 299-key backlog are unresolved scope/decision questions.
- Seven production fee diagnostics remain unproved; three retryable intake keys remain open. The 39 fresh READY keys need the next scheduled observation before being called stalled.
- Queue activity remains churn: proofs 4,892; fee / English / intake left-to-sweep 4,218 / 4,043 / 2,787; binding 576 / 54 / 45.
- Website/Zoho per-field lag, backlog, receipt identity and parity remain unknown. `ar:6683` still lacks production receipt/evidence linkage in the signed drawer.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, 415 tasks not moving and repeated read timeouts. Jobs: Degraded 3, Held 148, Active 111, Retired 133.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved.
- Macquarie Batch 22 remains exact safe work only. Authority for a deadline writer must be confirmed; 118458H remains the negative control.
- CSU 120702E remains held. Sydney remains an inactive operator lane, not an engine outage.

## Owners and next actions

1. **S1-Build:** correct #2258’s switch text and field-code description. Return one bounded release plan for restoration, retained-key recovery, transient retry and consumer observation, naming which items need BuildKeyStableIdentity or one deliberate re-judge. Do not merge or broaden scope without the required named decisions. Reconcile the global existing-fee rule and 299-key backlog separately. Name the seven production fee keys, three `NO_WRITER_ROW` keys, daily/hourly tuition difference and unattributed on-demand activity.
2. **COORD-S1:** resume one comparable scorecard. Keep PR checks/local tests separate from deployed production gain. Continue the existing Macquarie Batch 22 handoff under PC-V73-35 without generalising the deadline.
3. **S1-UniFinder-Recovery:** once re-engaged, execute the already-authorised Sydney route. Preserve CSU 120702E at 1 Mar 2027 unless newer official stored evidence satisfies PC-V73-33.
4. **Feedback Closure:** keep rows 52, 207 and 498 at Retest required; update/rebase #2322 rather than opening a duplicate.
5. **Platform Admin action:** decide only after S1-Build returns bounded contracts for Engine-RestoreMissingAdmitted, Engine-TransientWriteRetry, BuildKeyStableIdentity / deliberate re-judge, Engine-IntakePresenceByStart, fee-rule scope and the 299-key backfill. No repeat SingleQueue approval is needed.
6. **Programme Control:** hold #2258 acceptance; verify any corrected head and exact-head checks, then after merge separately verify deployment, security, targeted UAT, retained production gain and consumer parity. Follow the next telemetry tick, COORD return, #2322, direct S2 and reader branch. Do not create duplicate timers, approvals or engineering branches.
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
