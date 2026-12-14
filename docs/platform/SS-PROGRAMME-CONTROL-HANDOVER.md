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
**Last material update** · 15 Dec 2026, 03:25 AEDT · PC-V73-20261215-38 · [03:15 production telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/0996ae06c5b9251781f9d8272d3a256c2eadf734) · [v7.4 milestone 2](https://github.com/msinghbs-ai/coursefinder-admin/commit/b67bf405fa25c4b510c8c43a1594eaac42a3b707) · [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) exact head [15bd188e1](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/15bd188e155e3b4a869a6ad3abc9852cde4afd01).

**Source cut and limits.** Programme Control reviewed GitHub Admin main through the 03:15 S1-Build telemetry and S2-AER 03:06, Pilot #2258 exact head and checks, open Admin PRs, the unchanged direct S2-Admission-Shadow outbox, reader-review Batch 22 and Recovery through 19:49. COORD-S1’s requested 23:01–03:01 returns had not landed. Repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover the merged Engine-AdmissionDecisionConsolidation / bounded retry release [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257), base [907fecdfb](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938), whose deploy, security and signed targeted UAT were previously verified. PC-V73-28, -29, -30, -33 and -36 remain in force. PC-V73-37 acknowledged the v7.4 start once. S1-Build has now implemented the five reported scopes on #2258 and returned local and rolled-back rehearsal evidence. That is implemented and tested, not merged, deployed or accepted.

## Current result

| Same-scope AU International 2027 measure | Latest comparable | Change in this pass |
|---|---:|---:|
| Courses / providers | 12,065 / 53 | no newer comparable cohort |
| Priority complete | 4,873 | unknown |
| Priority one-short | 2,761 | unknown |
| Complete across all seven fields | 2,724 | 0 at last signed read |
| Link / fee / intake coverage | 75.4% / 51.6% / 53.1% | unknown |
| No-row-offered intake keys | 4,149 | 0 at last signed read |
| Production gain from #2258 | 0 | not released |

The signed 03:15 telemetry reports 1 fee admission from 76 checks in the closed 02:00–03:00 hour; the previous hour was 0 from 22. The rolling 24 hours are 287 admissions from 9,292 checks (283 links, 4 fees, 0 intakes, 0 English) with 484 proof-passed-not-written. The all-seven count remains 2,724. The broad all-country priority count is 4,965 (+1), but the course and receipt are unnamed and tuition remains 12,069, so no retained AU gain is accepted. NO_WRITER_ROW intakes rose 4→13, oldest 6 hours; one new English NO_WRITER_DECISION appeared; ADMITTED fee diagnostics rose 7→8. Firecrawl Other rose to 585/200 with 7 refused and 22 catalogue locks returned under the pause. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. F-OPS.07 remains **PENDING**.

## Material changes since 02:22

1. **Implementation exists at an exact head.** Pilot #2258 is open, mergeable, 13 commits ahead / 0 behind base 907fecdfb, with s1956 followed by s1957. It is labelled `live-dry-run` only and is not merged.
2. **Required exact-head checks are green.** [Database dry run 49329934072](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49329934072), Pilot Frontend Build, Security gates, Admission single queue integration and [Test evidence 49329934086](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49329934086) all completed successfully at 15bd188e1. All six evidence shards and the final aggregation passed. Auto-merge was deliberately skipped; that is not a failed release check.
3. **Forward and rollback evidence exists.** S1-Build reports live rolled-back rehearsal [49323545784](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49323545784) for s1956+s1957 and fee measurement [49328193929](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49328193929). Admin main contains [PASTE-S1957-ROLLBACK.sql](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/paste/PASTE-S1957-ROLLBACK.sql), blob `3133368d9eae…`, independently verified MD5 `7220900e4d63e9114478b8024e0a9690`.
4. **The four v7.4 fixes passed their bounded evidence.** Build key stayed `719137ef`, page-proof key stayed `73862a86`, drift 0; transient lock failure retried and wrote one receipt without duplication; only the engine’s own superseded fee row was restored while withdrawn/deleted values stayed held; a second dated intake was added without changing the first or adding a calendar default.
5. **Scenarios 01–40 are not all complete, and the register count is inconsistent.** S1-Build reports 37 passed and none failed, but the numbered set 01, 02, 04–28 and 30–40 contains **38** scenarios. Scenario 03 is blocked by English page-binding configuration and scenario 29 has not run across multiple universities. Until S1-Build corrects the register, the authoritative pass count is unknown; the enumerated outcomes show 38 pass and 2 blocked. Scenarios 41–45 correctly remain post-release production acceptance. Programme Control therefore keeps release acceptance **HOLD** despite green CI.
6. **Scenario 03 belongs to COORD-S1/UniFinder.** The test page is the 2027 year URL, while the bound page omits `/2027`; fees and intakes pass but English is held `ELR_NATIVE_EVIDENCE_UNBOUND`. This is a configuration hold, not an engine outage.
7. **Scenario 29 belongs to S1-Build.** The one-university local copy passed 600-key producer/drain evidence, but the required 2,400-update multi-university case needs three more slices through the already-approved read-only encrypted baseline export. Until that runs, multi-university concurrency acceptance is unknown.
8. **The historical fee cohort was corrected materially.** Of 298 proof-qualified parked keys across 237 courses, only four are like-for-like annual fee changes: QUT 096577J, QUT 096565B, SAE 105478M and SAE 080193A. The other 233 courses are non-comparable per-session, per-semester or whole-course amounts, not fee changes. The controlled batch is therefore four, not twenty. [PASTE-S1956-FEE-REVIEW-FIRST-CASES.sql](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/paste/PASTE-S1956-FEE-REVIEW-FIRST-CASES.sql) is present, blob `19ae35ab886d…`, verified MD5 `d5b91625dcf8b3c25615526ef9d02bb6`; it remains post-release and Platform-Admin-only.
9. **UoW and VU need configuration, not review churn.** COORD-S1/UniFinder must provide periods-per-year rules for UoW “session” and VU “semester” fees before those values can be annualised. UQ whole-course values remain non-comparable unless an approved duration basis exists.
10. **Records recovery completed.** Conflicted Admin #2345 closed unmerged; its material content was superseded on main by #2347 and #2349. The leftover branch is records-only. No duplicate recovery PR is needed.
11. **One fee wrote, but production acceptance did not improve.** The 02:00–03:00 hour admitted one fee, yet the signed screens do not name the course or receipt and the 02:52 completeness build still shows tuition 12,069. The same pass worsened engine-side holds: NO_WRITER_ROW 13 (oldest 6 hours), one English NO_WRITER_DECISION, 484 proof-passed-not-written and 8 ADMITTED fee diagnostics. Firecrawl Other reached 585/200 with 7 refused while 22 catalogue locks returned under the pause; owner S1-Build must attribute both. TT5VA4 replaced 6DVNQB on read timeouts. No fixed AU 2027 scorecard or consumer acceptance exists. COORD remains a silent mailbox, not proof of engine outage. S2-AER, direct S2, reader Batch 22, Recovery and Feedback Closure are otherwise unchanged.

## Historical 4,143-key distribution

| Population | Known | First missing transition / next action |
|---|---:|---|
| Unresolved identity | 3,401 keys (82.1%) | course-field, proof, cause and recovery unknown; S1-Build full diagnostic or fixed 50 |
| Resolved export | 742 keys | 263 codes plus 479 repeat references; classify proof→offer→decision without losing ordinals |
| Flinders/RMIT reviewed | 69 course-fields / 137 keys | 56 other-course rows already filled; 5 year; 7 binding; 1 international view; zero safely actionable |
| Other dated-intake cohort | 194 courses / 605 keys | prioritise stored-evidence La Trobe and ANU after Sydney |
| Six newer Sydney keys | 6 keys / 3 courses | missing exact date/calendar; historical 15:30 writer return unknown |

Potentially recoverable counts remain unknown until the first failed transition and valid stored evidence are established.

## Requested versus achieved cadence

| Lane | Requested | Actually evidenced | Next / status |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | last actual 22:01:39; 23:01–03:01 missing | silent mailbox; resolve scenario 03 and resume one comparable AU 2027 scorecard |
| S1-Build telemetry | hourly :10 | actual 03:10:33; signed screens 03:12:47; merged 03:17 | next intended 04:10 |
| S1-Build v7.4 | completion evidence | exact head 15bd188e1; green CI; reported 37 but enumerated 38 pass; 2 blocked | correct register; run scenario 29; do not merge yet |
| Recovery/UniFinder | manual, no timer | last return 19:49 | re-engage existing chat only; no duplicate timer |
| Feedback Closure | hourly :05 | #2322 open | update/rebase existing PR |
| S2-AER | :06/:26/:46 | actual through 03:06 | next declared 03:26 |
| S2-Admission-Shadow | isolated, no timer | unchanged branch/outbox; local evidence only | review only; S1-Build remains sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **#2258 acceptance remains HOLD.** Green exact-head checks close the CI gate, not the missing scenario 29 evidence or scenario 03 configuration.
- No merge, production deployment or release follows from this record. Preview deployments are not production release.
- After any later authorised merge, separately verify deployment, security and targeted UAT at the merged SHA, then scenarios 41–45, two unattended cycles, retained AU gain, canonical receipts and Website/Zoho parity.
- The four-case Layer 4 fee paste is post-release only. Held fees remain live until a person approves each review.
- Thirteen NO_WRITER_ROW keys, one English NO_WRITER_DECISION, eight old fee diagnostics, 484 proof-passed-not-written checks, Website/Zoho parity, the 23:12 scheduler target, TT5VA4 read fault, Firecrawl Other 585/200 and 22 returned catalogue locks remain unresolved.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two SUPERSEDE_ROLLED_BACK, 416 tasks not moving, 45 validator failures and repeated signed-read timeouts.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved. Macquarie Batch 22 remains bounded safe work; 118458H remains the negative control. CSU 120702E remains held.

## Owners and next actions

1. **S1-Build:** correct the scenario register arithmetic (reported 37 versus 38 enumerated). Using the existing approved read-only encrypted baseline path, add three university slices and complete scenario 29 at the same exact head. Return slice identities, manifest/hash, 2,400-update result, duplicates, receipt parity, timeouts, retry/no-op counts and cleanup. Do not merge #2258 meanwhile.
2. **COORD-S1 / UniFinder:** own scenario 03’s exact English binding correction and UoW/VU periods-per-year configuration. Return qualified configuration evidence under the originating IDs; do not broaden the engine.
3. **S1-Build operations:** name the 02:00-hour fee and its receipt/current value; name the 13 NO_WRITER_ROW and one English NO_WRITER_DECISION keys; reconcile 8 old fee diagnostics and 484 proof-passed-not-written checks; attribute Firecrawl Other 585/200, 7 refusals and the 22 returned catalogue locks.
4. **COORD-S1:** resume one fixed-scope AU 2027 scorecard and keep correction activity separate from retained admissions.
5. **Programme Control:** re-check exact head after scenario 29 and any configuration commit. Do not approve by implication. If authorised merge later occurs, verify merged SHA, deployment, security, targeted UAT, production scenarios 41–45, consumers and retained gain before acceptance.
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
