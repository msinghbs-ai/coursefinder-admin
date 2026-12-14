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
**Last material update** · 15 Dec 2026, 05:19 AEDT · PC-V73-20261215-40 · [05:15 production telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/9b6849e4591a64a68cd1409a12157fc666518e83) · [reader Batch 23](https://github.com/msinghbs-ai/coursefinder-admin/commit/009f4ebb5134726d966d974f1389d4e24f46dacf) · [reader Batch 24](https://github.com/msinghbs-ai/coursefinder-admin/commit/c2714d219574fe0e4299a0a726ef42f5c9ddd32e) · [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) exact head [15bd188e1](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/15bd188e155e3b4a869a6ad3abc9852cde4afd01).

**Source cut and limits.** Programme Control reviewed GitHub Admin main through the merged 05:15 S1-Build telemetry and S2-AER 05:06, the open Pilot release, exact head/base and required checks, the unchanged direct S2-Admission-Shadow outbox, reader-review Batches 23 and 24, open Admin records PRs, COORD-S1 through 22:50 and Recovery through 19:49. COORD-S1's requested 23:01–05:01 operational scorecards have not landed. Repository evidence only: no SQL, database/RPC query, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval. Missing, stale, restricted and incomparable evidence is unknown, never zero.

**Standing decisions.** PC-V73-25/26 cover the merged Engine-AdmissionDecisionConsolidation / bounded retry release [Pilot #2257](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2257), base [907fecdfb](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/907fecdfba501c9c0b1deb8e695bea480858d938), whose deploy, security and signed targeted UAT were previously verified. PC-V73-28, -29, -30, -33 and -36 remain in force. PC-V73-37 acknowledged the v7.4 start once. PC-V73-38/39 hold #2258 for scenario 29, scenario 03 configuration and the inconsistent scenario count. No later record relaxes that hold.

## Current result

| Same-scope AU International 2027 measure | Latest comparable | Change in this pass |
|---|---:|---:|
| Courses / providers | 12,065 / 53 | no newer comparable cohort |
| Priority complete | 4,873 | unknown |
| Priority one-short | 2,761 | unknown |
| Complete across all seven fields | 2,724 | unknown for two hours; fold failed |
| Link / fee / intake coverage | 75.4% / 51.6% / 53.1% | unknown |
| No-row-offered intake keys | 4,149 | unchanged at last signed diagnostic |
| Production gain from #2258 | 0 | not released |

The 03:00–04:00 and 04:00–05:00 closed-hour admissions/checks are **unknown**, because the signed Course coverage fold failed twice, most recently under 3SQ46C. This is not zero. Tuition now agrees at 12,070 on both broad cards, but the extra course, receipt and consumer readback remain unnamed, so no retained AU gain is accepted. Intake NO_WRITER_ROW is flat at 38 but oldest age increased to eight hours. English READY rose 42→138 in one hour. Firecrawl Other rose 1,036→1,322 against share 200, with 11 refusals; the pause panel reports 16 edge calls while the last-15-minute panel reports none. Proof-to-commit p50/p95 remain unavailable because matched retained-gain n=0. Website/Zoho parity remains unknown. F-OPS.07 remains **PENDING**.

## Material changes since 04:19

1. **The hourly measure has failed for two consecutive hours.** The 05:10:52 run captured signed screens at 05:13:20, but Course coverage again failed to load. 3SQ46C replaced CETKE5; Coverage, Queues & yield and Platform health returned HTTP 500. The two closed hours, 24-hour admissions/checks, bottleneck shares, proof-passed-not-written count and broad 2,724 / 2,613 / 4,965 fold are unknown.
2. **English READY work increased sharply without an offer or receipt.** READY English rose 42→138 and queued proofs without a course rose 4,882→4,978, both +96. The screens do not prove these are the same keys. First visible incomplete transition is eligible proof → engine classification pending → no offer → no receipt. Course identities, ages by key and drain rate are absent. Owner: S1-Build.
3. **The writer-side intake failure stopped growing but did not recover.** NO_WRITER_ROW remains 38 and oldest age increased seven→eight hours. The path remains eligible proof → offer → writer returns no row → retryable outcome → no retained gain → consumer check not reached. Course identities remain unknown. Owner: S1-Build.
4. **The one-course tuition display discrepancy closed, not the acceptance gap.** Every field moved 12,069→12,070 and now agrees with Daily 12,070. This closes the display lag, but the course, writer receipt, current value and Website/Zoho readback are still absent. The +1 is not accepted as retained gain.
5. **Firecrawl and worker telemetry diverged further.** Other moved to 1,322/200, up about 286 units in the hour, with only 11 refused. The pause panel now reports 16 edge worker calls while Last 15 minutes says no calls. Running cron jobs and DB queries each rose to four, and catalogue locks returned at three under the pause. Caller, enforcement and the two worker counters are unresolved.
6. **Parking grew without proven gain.** Left-to-sweep moved fees / English / intakes 4,363 / 4,181 / 3,670 → 4,393 / 4,266 / 4,290. The signed attempts identify newly swept items as already-held not_lacking with zero attempts. Configuration classes stayed flat: approved calendar 891; binding 587 / 59 / 46; target year 985 / 83.
7. **The v7.4 release state did not change.** Pilot #2258 remains open and mergeable at exact head 15bd188e1, base 907fecdfb, 13 commits, not merged or deployed. Exact-head migration dry run, build, security, single-queue integration and test evidence remain green; no newer deployment/security/UAT exists. Scenario 29 is still unrun across multiple universities; scenario 03 still needs exact English binding; the register still reports 37 while enumerating 38 passes. Release acceptance remains **HOLD**.
8. **Reader work did not change.** Batch 23 still has one exact Adelaide 115678J English route ready after pin recheck; its 20-course shared job stays held. Batch 24 still has 19 exact UNSW link rebind/course-URL fills ready after recheck; its 15 controls/holds stay excluded. COORD-S1 has not returned a claim or receipt. No duplicate handoff is issued.
9. **Other lanes are unchanged.** S2-AER woke at 04:26, 04:46 and 05:06 with Macquarie 100 / Griffith 67 gaps, admitted 0 and spend US$0.00. Direct S2 remains isolated at head 804139f / outbox blob cb5b7cd, with local evidence only. Recovery remains manual with no timer. Engine-AdmissionObservability [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains closed; the required screen evidence is demonstrably incomplete, so this pass does not treat its existence as F-OPS.07 acceptance. Feedback Closure PR #2322 remains open.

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
| COORD-S1 | :01/:21/:41 | last operational return 22:01:39; later 22:10–22:50 design records only; 23:01–05:01 operational scorecards missing | silent mailbox; claim reader Batches 23/24, resolve scenario 03 and resume one comparable AU 2027 scorecard |
| S1-Build telemetry | hourly :10 | actual 05:10:52; signed screens 05:13:20; merged 05:17 | next intended 06:10 |
| S1-Build v7.4 | completion evidence | exact head 15bd188e1; prior checks green; reported 37 but enumerated 38 pass; two blocked | correct register; run scenario 29; do not merge yet |
| Recovery/UniFinder | manual, no timer | last return 19:49 | re-engage existing chat only; no duplicate timer |
| Feedback Closure | hourly :05 | #2322 open | update/rebase existing PR |
| S2-AER | :06/:26/:46 | actual through 05:06 | next declared 05:26 |
| S2-Admission-Shadow | isolated, no timer | unchanged branch/outbox; local evidence only | review only; S1-Build remains sole Pilot writer |

Requested, scheduled, fired, read, changed, offered, retried, admitted, merged, deployed and accepted remain distinct.

## Reader routes already handed off

- **Batch 23 — Adelaide English:** provider de2201a1-69ee-40ff-b6aa-0e54e535e6c0, course 115678J / 3855c0b0-a139-429c-8b39-c1fc0d08b0b5, target 2027, candidate evidence 64843ded-1746-4c66-9219-4aa3197e5f96, SHA-256 9bc87d71438db90667557fd94a9a3e1208c948cce3651cf13a9c0d1d81fe4e89, reader build 8932310b5ecc. One-item existing route only; 20-course shared job held, seven already-filled controls and three prior deliveries excluded.
- **Batch 24 — UNSW links:** provider 22657140-1cb0-4fa7-91df-90518ea8b35b, target 2027, exact proof positions 4–22, reader build 8932310b5ecc, manifest SHA-256 6c4a6064f9007bc0272c89c94d3cebbf465d29af6dfbb7f867d70f24782886e7, result SHA-256 743ec1cbe79bbaaa7769da24002f38c8529ec592ce33552a8e31671eb47ef56f. Nineteen international-audience evidence rebinds/course-URL fills only; three page-of-record controls, ten identity holds, one 2026 old-year and one rejected row excluded.

Neither branch record is an admission, approval or release authority. The authorised integration lane must recheck exact identity, audience, edition, hashes, mappings, protections, limits and receipts.

## Release acceptance and unresolved work

- **#2258 acceptance remains HOLD.** Green exact-head checks close the earlier CI gate, not the missing scenario 29 evidence, scenario 03 configuration or register correction.
- No merge, production deployment or release follows from this record. Preview deployments are not production release.
- After any later authorised merge, separately verify deployment, security and targeted UAT at the merged SHA, then scenarios 41–45, two unattended cycles, retained AU gain, canonical receipts and Website/Zoho parity.
- The four-case Layer 4 fee paste remains post-release and Platform-Admin-only. Held fees remain live until a person approves each review.
- READY English 138, 38 NO_WRITER_ROW intake keys, one English NO_WRITER_DECISION, eight old fee diagnostics, unavailable proof-passed-not-written totals, Website/Zoho parity, the 23:12 scheduler target, 3SQ46C, Firecrawl Other 1,322/200 and conflicting worker counters remain unresolved.
- Service health remains “Something is broken”: 13 blockers, Layer 4 2,052, two SUPERSEDE_ROLLED_BACK, 416 tasks not moving, validator failures/unmeasured work, deterministic readers 6 of 11 failed and signed-read timeouts.
- Weekly acceptance failures, fifteen historical entry losses, UWA Kenya v2, CDU wrong values, CSU offering status, VU/UQ/Newcastle fee-year rendering, evidence-view defect, edge drift and consumer monitoring keys remain unresolved. CSU 120702E remains held.

## Owners and next actions

1. **S1-Build:** keep #2258 unmerged; correct the scenario count and complete scenario 29 at the same exact head. Return slice identities, manifest/hash, 2,400-update result, duplicates, receipt parity, timeouts, retry/no-op counts and cleanup.
2. **S1-Build operations:** identify the 138 READY English keys and determine whether the +96 matches queued proofs; report eligible age and next-tick drain. Name the 38 NO_WRITER_ROW keys and first failed stage. Restore Course coverage and provide both missing closed-hour measures from existing run records. Attribute Firecrawl Other 1,322/200, 11 refusals, 16 edge calls and the conflicting no-calls panel. Name the receipt behind tuition 12,070. Do not infer zero while the fold is unavailable.
3. **COORD-S1 / authorised integration lane:** return a claim or held reason for the already-routed Batch 23 one-item Adelaide route and Batch 24 exact 19 UNSW rows. Preserve all pins and controls; do not invoke the shared Adelaide job or broaden the UNSW limit.
4. **COORD-S1 / UniFinder:** own scenario 03's exact English binding correction, UoW/VU periods-per-year rules, and carried calendar/binding/year classes. Return qualified configuration evidence under the originating IDs; do not broaden the engine.
5. **COORD-S1:** resume one fixed-scope AU 2027 scorecard and keep correction activity separate from retained admissions. Seven hours of mailbox silence is not an engine-outage finding.
6. **Programme Control:** re-check main, exact Pilot head, the two-hour fold outage, READY English drain and Batch 23/24 receipts on the next pass. Do not approve by implication. If an authorised merge later occurs, verify merged SHA, deployment, security, targeted UAT, production scenarios 41–45, consumers and retained gain before acceptance.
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
