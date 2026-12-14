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
**Last material update** · 15 Dec 2026, 04:19 AEDT · PC-V73-20261215-39 · [04:15 production telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/0394b2cedb8b72ecda864a3228ac5afe649b28e4) · [reader Batch 23](https://github.com/msinghbs-ai/coursefinder-admin/commit/009f4ebb5134726d966d974f1389d4e24f46dacf) · [reader Batch 24](https://github.com/msinghbs-ai/coursefinder-admin/commit/c2714d219574fe0e4299a0a726ef42f5c9ddd32e) · [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) exact head [15bd188e1](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/15bd188e155e3b4a869a6ad3abc9852cde4afd01).

**Source cut and limits.** Programme Control reviewed GitHub Admin main through the merged 04:15 S1-Build telemetry and S2-AER 04:06, the open Pilot release, exact head/base and prior required checks, the unchanged direct S2-Admission-Shadow outbox, reader-review Batches 23 and 24, open Admin records PRs, COORD-S1 through 22:50 and Recovery through 19:49. COORD-S1's requested 23:01–04:01 returns have not landed. Repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover the merged Engine-AdmissionDecisionConsolidation / bounded retry release [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257), base [907fecdfb](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938), whose deploy, security and signed targeted UAT were previously verified. PC-V73-28, -29, -30, -33 and -36 remain in force. PC-V73-37 acknowledged the v7.4 start once. PC-V73-38 holds #2258 for scenario 29, scenario 03 configuration and the inconsistent scenario count. No later record relaxes that hold.

## Current result

| Same-scope AU International 2027 measure | Latest comparable | Change in this pass |
|---|---:|---:|
| Courses / providers | 12,065 / 53 | no newer comparable cohort |
| Priority complete | 4,873 | unknown |
| Priority one-short | 2,761 | unknown |
| Complete across all seven fields | 2,724 | unknown this hour; fold failed |
| Link / fee / intake coverage | 75.4% / 51.6% / 53.1% | unknown |
| No-row-offered intake keys | 4,149 | unchanged at last signed diagnostic |
| Production gain from #2258 | 0 | not released |

The 03:00–04:00 closed-hour admissions and checks are **unknown**, because the signed Course coverage fold failed to render under new reference `CETKE5`. This is not zero. Every-field tuition remains 12,069, while the daily trend row moved to 12,070; the unnamed one-course difference is not accepted as retained gain. Intake `NO_WRITER_ROW` rose 13→38 in one hour, oldest seven hours. Firecrawl Other rose 585→1,036 against share 200, with nine refusals and no visible worker calls. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. Website/Zoho parity remains unknown. F-OPS.07 remains **PENDING**.

## Material changes since 03:25

1. **The hourly measure is now unavailable.** The 04:10:36 run captured signed screens at 04:12:51, but Course coverage failed to load. The 24-hour admissions, checks, bottleneck shares, proof-passed-not-written count and broad 2,724 / 2,613 / 4,965 fold are unknown this hour. `CETKE5` replaced `TT5VA4`; Coverage and Queues & yield returned HTTP 500.
2. **The writer-side intake failure is growing.** `NO_WRITER_ROW` rose 4→13→38 over two hours, with 25 new keys in the latest hour and oldest age seven hours. The path remains eligible proof → offer → writer returns no row → retryable outcome → no retained gain → consumer check not reached. Course codes are absent from the signed page and therefore unknown. Owner: S1-Build.
3. **The visible fee count disagrees by one.** Every field still says tuition 12,069; the daily 14 Dec row says 12,070. That may be the prior unnamed fee reaching one aggregation, but the receipt, course, current value and consumer readback are absent. No gain is accepted.
4. **Firecrawl share enforcement worsened.** Other moved to 1,036/200, up about 451 units in the hour, with only nine refused, while signed worker calls remain zero. This is not a declared spend breach, but caller attribution and why the share permits more than five times its value are unresolved. The 22 catalogue locks seen at 03:12 released to zero; running cron jobs and DB queries each rose to three under the pause.
5. **Configuration backlog increased.** Approved-calendar-required intakes rose 845→891; official binding missing moved intakes / English / fees 576 / 54 / 45 → 587 / 59 / 46; target-year-unproved intakes 980→985. This is UniFinder work through COORD-S1, distinct from the engine failure.
6. **Reader Batch 23 adds one bounded Adelaide English route.** Adelaide University course 115678J, Bachelor of Aviation, has an exact existing-reader supersede from overall 6.5 with empty components to 6.5 with four 6.0 components. Provider `de2201a1-69ee-40ff-b6aa-0e54e535e6c0`, course `3855c0b0-a139-429c-8b39-c1fc0d08b0b5`, target 2027, candidate evidence `64843ded-1746-4c66-9219-4aa3197e5f96` / SHA-256 `9bc87d71438db90667557fd94a9a3e1208c948cce3651cf13a9c0d1d81fe4e89`, reader build `8932310b5ecc`. Locks, open updates, Layer 4 and prior receipts were all zero in the branch review. The exact one-item route is ready for the authorised integration lane after rechecking pins. The shared job's 20 other new courses remain held because the writer lacks a course filter; seven already-filled rows are negative controls and three prior deliveries remain excluded.
7. **Reader Batch 24 adds 19 bounded UNSW link rebinds.** Positions 4–22 of the exact 34-row proof are active CRICOS courses with blank course URLs, existing official UNSW links, `international` audience and newer stored evidence. Provider `22657140-1cb0-4fa7-91df-90518ea8b35b`, target 2027, reader build `8932310b5ecc`, manifest SHA-256 `6c4a6064f9007bc0272c89c94d3cebbf465d29af6dfbb7f867d70f24782886e7`, result SHA-256 `743ec1cbe79bbaaa7769da24002f38c8529ec592ce33552a8e31671eb47ef56f`. Expected authorised-lane result is 19 evidence rebinds and 19 blank `course_url` fills, with no new link rows. Positions 1–3 remain page-of-record controls; ten identity-unproved, one 2026 old-year and one rejected row remain held. Both active mappings, protections, receipts, evidence hashes and exact ordering must be rechecked; no broader limit is authorised. The repeated UNE deadline output was correctly skipped.
8. **The v7.4 release state did not change.** Pilot #2258 remains open and mergeable at exact head 15bd188e1, base 907fecdfb, 13 commits, not merged or deployed. No new deployment/security/UAT exists. Scenario 29 still has not run across multiple universities; scenario 03 still needs an exact English binding correction; the milestone still reports 37 while enumerating 38 passes. Release acceptance remains **HOLD**.
9. **Cadence remains partially operational.** S1-Build's 04:10 run fired on time and S2-AER woke at 03:26, 03:46 and 04:06 with no change. COORD-S1 has no hourly return for six hours; that is a silent mailbox, not evidence of an engine outage. Recovery remains manual with no timer. Direct S2 remains isolated and unchanged. Feedback Closure PR #2322 remains open.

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
| COORD-S1 | :01/:21/:41 | last operational return 22:01:39; later 22:10–22:50 design records only; 23:01–04:01 operational scorecards missing | silent mailbox; claim reader Batches 23/24, resolve scenario 03 and resume one comparable AU 2027 scorecard |
| S1-Build telemetry | hourly :10 | actual 04:10:36; signed screens 04:12:51; merged 04:17 | next intended 05:10 |
| S1-Build v7.4 | completion evidence | exact head 15bd188e1; prior checks green; reported 37 but enumerated 38 pass; two blocked | correct register; run scenario 29; do not merge yet |
| Recovery/UniFinder | manual, no timer | last return 19:49 | re-engage existing chat only; no duplicate timer |
| Feedback Closure | hourly :05 | #2322 open | update/rebase existing PR |
| S2-AER | :06/:26/:46 | actual through 04:06 | next declared 04:26 |
| S2-Admission-Shadow | isolated, no timer | unchanged branch/outbox; local evidence only | review only; S1-Build remains sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Release acceptance and unresolved work

- **#2258 acceptance remains HOLD.** Green exact-head checks close the earlier CI gate, not the missing scenario 29 evidence, scenario 03 configuration or register correction.
- No merge, production deployment or release follows from this record. Preview deployments are not production release.
- After any later authorised merge, separately verify deployment, security and targeted UAT at the merged SHA, then scenarios 41–45, two unattended cycles, retained AU gain, canonical receipts and Website/Zoho parity.
- The four-case Layer 4 fee paste remains post-release and Platform-Admin-only. Held fees remain live until a person approves each review.
- Thirty-eight `NO_WRITER_ROW` intake keys, one English `NO_WRITER_DECISION`, eight old fee diagnostics, unnamed proof-passed-not-written checks, Website/Zoho parity, the 23:12 scheduler target, `CETKE5`, Firecrawl Other 1,036/200 and the 12,070/12,069 discrepancy remain unresolved.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two `SUPERSEDE_ROLLED_BACK`, 416 tasks not moving, validator failures/unmeasured work and signed-read timeouts.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved. CSU 120702E remains held.
- Batch 23's 20-course shared Adelaide job remains held; Batch 24's 15 UNSW controls/holds remain unchanged. Neither branch record is an admission or release authority.

## Owners and next actions

1. **S1-Build:** keep #2258 unmerged; correct the scenario count and complete scenario 29 at the same exact head. Return slice identities, manifest/hash, 2,400-update result, duplicates, receipt parity, timeouts, retry/no-op counts and cleanup.
2. **S1-Build operations:** name the 38 `NO_WRITER_ROW` keys and first failed stage; restore the Course coverage fold and provide the 03:00 closed-hour measure from an existing run record; reconcile 12,070 versus 12,069 and name the prior fee/receipt; attribute Firecrawl Other 1,036/200 and nine refusals. Do not infer zero while the fold is unavailable.
3. **COORD-S1 / authorised integration lane:** claim and recheck reader Batch 23's one Adelaide course and Batch 24's exact 19 UNSW rows. Preserve the pinned identity, audience, edition, evidence hashes, exact limits, protections and negative controls; return writer receipts and canonical/consumer readback. Do not invoke Batch 23's shared job or broaden Batch 24's 34-row proof.
4. **COORD-S1 / UniFinder:** own scenario 03's exact English binding correction, UoW/VU periods-per-year rules, and the rising calendar/binding/year configuration classes. Return qualified configuration evidence under the originating IDs; do not broaden the engine.
5. **COORD-S1:** resume one fixed-scope AU 2027 scorecard and keep correction activity separate from retained admissions.
6. **Programme Control:** re-check main, exact Pilot head and Batch 23/24 receipts on the next pass. Do not approve by implication. If an authorised merge later occurs, verify merged SHA, deployment, security, targeted UAT, production scenarios 41–45, consumers and retained gain before acceptance.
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
