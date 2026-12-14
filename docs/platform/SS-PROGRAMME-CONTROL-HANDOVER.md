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
**Last material update** · 15 Dec 2026, 02:22 AEDT · PC-V73-20261215-37 · [S1-Build 02:15 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/a92f9bf317a198abd63d624ff2ef6d2484ffbe3e) · [v7.4 STARTED record PR #2345](https://github.com/msinghbs-ai/coursefinder-admin/pull/2345) · [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258).

**Source cut and limits.** Programme Control reviewed GitHub Admin main through the 02:15 S1-Build record, open Admin PRs #2345 and #2322, Pilot PR #2258, S2-AER through 02:06, reader-review Batch 22, Recovery through 19:49 and the unchanged direct S2-Admission-Shadow outbox. COORD-S1’s requested 23:01, 00:01, 01:01 and 02:01 returns had not landed. Programme Control used repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment or schedule change. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover the merged Engine-AdmissionDecisionConsolidation / bounded retry release [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257). PC-V73-28 approves one Engine-AdditionalIntakeFacts PR after Reader-PrintedTextNormalisation, subject to build-key isolation. PC-V73-29 keeps P0 open until a fresh reader value has a committed receipt and canonical read-back. PC-V73-30 is the Sydney HDR calendar decision. PC-V73-33 holds CSU 120702E. Platform Admin approved Engine-AdmissionSingleQueue; PC-V73-34 acknowledged it once. PC-V73-35 is the Macquarie deadline handoff. PC-V73-36 holds RC1 acceptance. S1-Build now reports a 02:11 Platform Admin mandate for **Engine-BuildKeyStableIdentity, Engine-TransientWriteRetry, Engine-RestoreMissingAdmitted, Engine-IntakePresenceByStart and the Engine-AdmissionSingleQueue RC1 corrections**. The STARTED record is in open, conflicted Admin PR #2345 and is not yet on main. Programme Control acknowledges the reported start once in PC-V73-37; it does not infer code, merge, deployment or acceptance. The 299 historical fee differences remain a separate bounded record, beginning with 20 qualified cases; no backfill is approved by implication.

## Current result

| Same-scope AU International 2027 measure | Previous comparable | Latest comparable | Net / status |
|---|---:|---:|---|
| Courses / providers | 12,065 / 53 | no newer comparable cohort | unknown |
| Priority complete | 4,873 | no newer comparable cohort | unknown |
| Priority one-short | 2,761 | no newer comparable cohort | unknown |
| Complete across all seven fields | 2,724 | 2,724 | 0 |
| Seven-field one-short | 2,590 | no newer comparable cohort | unknown |
| Link / fee / intake coverage | 75.4% / 51.6% / 53.1% | no newer comparable cohort | unknown |
| No-row-offered intake keys | 4,149 | 4,149 | 0 |
| Fixed-cohort measured decreases | 0 | no confirmed decrease | none confirmed |

The Coverage fold loaded at 02:13, but its rendered scope is all countries, 61 providers and 13,343 international courses, not COORD-S1’s fixed AU 2027 cohort. Only the all-seven count is comparable and remains 2,724. Hourly and daily provider-tuition totals now both show **12,069**, closing the 12,067/12,069 measurement discrepancy. The two additions remain unnamed and lack signed receipts, so they are not claimed as retained gain. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 01:25

1. **Five named v7.4 scopes are reported STARTED.** [Admin PR #2345](https://github.com/msinghbs-ai/coursefinder-admin/pull/2345) records a reported 02:11 Platform Admin mandate and a plan to extend the existing engine/admission-single-queue branch and Pilot #2258 with one second migration. Work order: stable build-key identity, transient writer retry, restore missing admitted values, intake presence by exact start, then RC1 wording/field-code corrections. S1-Build projects a first working fix by about 04:11 and engineering by about 08:11.
2. **Start is evidenced; implementation is not.** Pilot #2258 remains open and unchanged at exact head [86e955f](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/86e955f885b35a12dfa0d4b3f494faccd5fc8e8b), base 907fecdfb. No second migration, new exact-head workflow, merge, deployment or UAT exists yet. The reversed switch wording remains on the branch.
3. **The STARTED records PR failed to merge.** Admin #2345’s security and PIM finalisation checks passed, but [Auto-merge run 49319547842](https://github.com/msinghbs-ai/coursefinder-admin/actions/runs/49319547842) failed in “Wait for green checks and merge”: GitHub returned HTTP 405, “Pull Request has merge conflicts”. Recovery owner is S1-Build; rebase/update the existing PR and rerun its records-only automerge. Do not open a duplicate.
4. **Planned acceptance is explicit but not yet run.** Scenarios 01–40 are declared for the canonical local copy through real writers, triggers, receipts and validator. Scenarios 41–45 are declared production-only after a governed release. These are scheduled tests, not completed evidence.
5. **The last closed hour remained unproductive.** For 01:00–02:00, 22 checks produced 0 admissions. The previous hour also produced 0. The 24-hour panel reports 286 admissions from 9,730 checks: 283 links, 3 fees, 0 intakes and 0 English. It also reports 487 checks that passed proof but did not write.
6. **The 39 READY intake keys did not stall; they parked.** The READY row disappeared at the next tick and intake left-to-sweep rose by 205. Fast-path attempts advanced by about 224 with no measured gain. This closes the READY-stall watch, not the intake delivery gap.
7. **The retry failure worsened.** NO_WRITER_ROW intakes increased from 3 to **4**, oldest **5 hours**, with no retry visible. Seven ADMITTED fee diagnostics are now about 24 hours old without recorded commit time or Website/Zoho observation. Course codes and receipt identity remain unknown.
8. **The tuition measurement split closed, but acceptance did not.** Both hourly and daily totals now show 12,069, implying two rows appeared between the 23:51 and 00:51 builds and remained through 01:51. S1-Build has not named the courses or receipts; the fixed AU cohort was not re-read, so no retained priority gain is claimed.
9. **The Coverage fold rendered despite persistent timeout faults.** The banner now carries 6DVNQB, with HTTP 500s on Health checks and Queues & yield. The first failed stage remains the signed read model, not the hourly build.
10. **On-demand-style activity stopped, but Firecrawl attribution became material.** Current worker calls and catalogue locks returned to zero. Today’s Firecrawl “Other” share is **264/200 with 5 refused**, 64 units above the share. This is not a spend breach, but either enforcement differs by call path or the counter and gate are incomparable. Owner S1-Build must attribute the units and explain the control.
11. **Cadence ran for Build, not COORD.** S1-Build’s 02:10 check actually started 02:10:55 and captured screens at 02:13:12; next intended 03:10. COORD-S1 has been silent for four requested hours. This remains a silent mailbox, not proof of engine outage.
12. **Other lanes remain unchanged.** Recovery/UniFinder has no timer and no return after 19:49. S2-AER ran through 02:06: Macquarie 100 / Griffith 67 gaps, admitted 0, spend US$0.00. Direct S2-Admission-Shadow is unchanged; reader Batch 22 remains latest and no Batch 23 exists. Feedback Closure PR #2322 remains open and unmerged.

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
| COORD-S1 | :01/:21/:41 | last actual 22:01:39; 23:01–02:01 missing | silent mailbox; resume one comparable AU 2027 scorecard |
| S1-Build telemetry | hourly :10 | actual 02:10:55; signed screens 02:13:12; [Admin a92f9bf](https://github.com/msinghbs-ai/coursefinder-admin/commit/a92f9bf317a198abd63d624ff2ef6d2484ffbe3e) | next intended 03:10 |
| S1-Build v7.4 engineering | reported STARTED at 02:16 | plan only in conflicted Admin #2345; Pilot head unchanged | first working fix declared about 04:11; engineering about 08:11 |
| Recovery/UniFinder | manual, no timer | last return 19:49; no pickup | Platform Admin re-engages existing Recovery chat; no duplicate timer |
| Feedback Closure | hourly :05 | #2322 open, unchanged materially | update/rebase existing PR; row 498 stays Retest required |
| S2-AER | :06/:26/:46 | actual through 02:06 | next declared 02:26 |
| S2-Admission-Shadow | isolated, no timer | unchanged branch/outbox; local tests only | review only; S1-Build remains sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **F-OPS.07 remains PENDING:** no comparable retained AU gain, matched production latency sample, productive unattended intake/English cycle or authenticated Website/Zoho parity.
- Five named v7.4 scopes are reported started, but no implementation commit or test result exists. #2258 remains the held RC1.
- #2345 is records-only but conflicted; main does not yet contain its STARTED record.
- Build-key identity must preserve re-judgement when evidence, page proof or configuration changes and must expose function-body drift. Retry must be bounded to transient classes. Restoration must never revive withdrawn, inactive, manually deleted or locked values. Intake presence must be exact-start idempotent. These are acceptance contracts, not implied outcomes.
- The 299 historical fee differences remain separate. A first batch of 20 requires its own bounded record, current-value retention, receipts and consumer acceptance.
- Four NO_WRITER_ROW keys, seven old fee diagnostics and 487 proof-passed-not-written checks remain unresolved. Website/Zoho lag, backlog and parity are unknown.
- Queue activity remains churn: proofs 4,853; fee / English / intake left-to-sweep 4,235 / 4,083 / 2,992; binding 576 / 54 / 45.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two SUPERSEDE_ROLLED_BACK, 416 tasks not moving, 45 validator failures and repeated read timeouts.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved.
- Macquarie Batch 22 remains exact safe work only; 118458H remains the negative control. CSU 120702E remains held.

## Owners and next actions

1. **S1-Build:** rebase/update Admin #2345 and rerun its automerge; do not create a duplicate. On Pilot #2258, return exact new head/base, second-migration order, forward and rolled-back rehearsal, scenarios 01–40 with negative controls, D74 build-key before/after, transient retry bounds, restoration exclusions, exact-start duplicate prevention and corrected switch/field-code text. Keep scenarios 41–45 post-release and the 20-case fee batch separate.
2. **S1-Build operations:** name the two tuition rows and receipts; name the four NO_WRITER_ROW keys and trace one through the next existing trigger; reconcile the seven old fee diagnostics and 487 proof-passed-not-written checks; attribute Firecrawl Other 264/200 and explain the five refusals; identify the 23:12 scheduler target and 6DVNQB read fault.
3. **COORD-S1:** resume one comparable fixed AU 2027 scorecard now that the fold renders. Keep v7.4 STARTED, implemented, tested, merged, deployed and accepted states separate. Continue the existing Macquarie handoff without generalising deadlines.
4. **S1-UniFinder-Recovery:** once re-engaged, execute the authorised Sydney route. Preserve CSU 120702E at 1 Mar 2027 unless newer official stored evidence satisfies PC-V73-33.
5. **Feedback Closure:** keep rows 52, 207 and 498 at Retest required; rebase/update #2322 rather than opening a duplicate.
6. **Programme Control:** acknowledge the first v7.4 operation once; hold #2258 acceptance; verify the next exact head and required checks. After merge, separately verify deployment, security, targeted UAT, retained gain and consumers. Follow #2345 recovery, the 03:10 telemetry, COORD return, #2322, direct S2 and reader branch.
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
