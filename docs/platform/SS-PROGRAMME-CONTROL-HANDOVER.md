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
## Current checkpoint — 15 Dec 2026 06:24 AEDT

**As-of and source scope.** GitHub records only, through Admin main [2a4caca](https://github.com/msinghbs-ai/coursefinder-admin/commit/2a4caca538c15b2709fd8bf2279ab227088d5642), Pilot pull requests and exact-head Actions. No SQL/database/RPC query, per-university probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made. Signed-screen figures below are reported by S1-Build or COORD-S1; Programme Control did not independently re-read the signed-in screens.

### What changed since PC-V73-20261215-40

1. **The reported #2258 test failure was real and is now superseded by a scoped test correction.** At prior head [c1dec8f83](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c1dec8f83db637551d9d9e29a380edcfd51d58d1), [Test evidence 49359864399](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49359864399) failed one assertion after 1,161 tests passed: the contract incorrectly forbade any read of the proof helpers. Head [6facfd59a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/6facfd59ac66db80bf8e679f5da1103b3cb5b29f) narrows that spec-only assertion to forbid redefining/editing those helpers. At that exact head, migration dry run, SingleQueue integration, security, frontend build and [Test evidence 49366318886](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49366318886) all passed. [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) remains open, mergeable and unmerged; no deployment or release acceptance follows.

2. **Scenario 29 is actually run and passed; scenario 03 remains a configuration block.** S1-Build’s four-university rehearsal used 2,401 keys over 56 runs: 371 keys written, 1,742 no-op, 288 held, 954 retried, 0 timeout/transient and 0 unaccounted; 374 writes matched 374 receipts with no duplicate receipt, mismatch, duplicate active 2027 tuition or written key missing its value. The corrected pre-release register is 39 passed, 0 failed and 1 blocked. Scenario 03 (Canberra 106359K) is already complete in production, but its whole-row replay still fails because the bound course page omits “/2027” while the English proof page includes it. COORD-S1 proposes a governed binding remediation and says this is not an engine defect; the bounded configuration correction and named Platform Admin approval reference are still absent. The earlier Programme Control pre-release condition is therefore not silently waived.

3. **Consumer parity is now verified at the corrected merged head for the eight nominated courses.** [Pilot #2259](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2259) first provided the governed read-back; its initial run [49367562340](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49367562340) reported 8/8 on both consumers but failed because it counted the one-row coverage function itself as one gap. [Pilot #2260](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2260) merged at [e25601d56](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/e25601d56eab0be7b108c305515cb54b4d4b0a05) after exact-head build, security and Test evidence passed. Post-merge deployed UAT [49371746029](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49371746029) succeeded; the corrected signed [consumer read-back 49371444574](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49371444574) completed at 06:23 with reporting year 2027, 8 passed, 0 failed, 0 UAT keys left on and 0 coverage gaps. This verifies the Website v3 and Zoho v3 path for the listed eight courses. It does not close #2258 scenarios 43/44 because #2258 is still unmerged and those are defined as post-release checks.

4. **Production still has eligible activity without retained gain.** COORD-S1’s signed 06:04 fixed AU international 2027 cohort is 12,065 courses / 53 providers: priority complete 4,874 (+1), one short 2,762 (+1), all-seven complete 2,724 (flat), seven-field one short 2,591 (+1), tuition coverage 51.7%. The +1 course, writer receipt and consumer identity remain unnamed, so it is not accepted as retained gain. The closed 05:00 hour had 26 checks and 0 admissions; proof-passed-without-write was 484 and intake NO_ROW_OFFERED remained 4,149. S1-Build’s 06:12 capture could not render the 05:00–06:00 fold; that hour is unknown, not zero.

5. **The first failed engine stage is understood but not deployed.** Intake NO_WRITER_ROW is now 40, oldest nine hours. S1-Build names the original 38 (JCU 25, Canberra 7, Murdoch 3, WSU 2, Adelaide 1): settlement checked database proof rows while the writer reads container candidates. A rolled-back rehearsal found 38/38 on the writer source; outcomes were JCU Rule-B-calendar hold 25, already filled 9, international view unproved 2 and target year unproved 2. The #2258 correction is tested but not deployed. The two new keys are unnamed. READY is English 142, fees 46 and intakes 3; S1-Build identifies the prior English surge as out-of-fast-path arrivals, while the UI still labels them ready.

6. **Observability and unattributed acquisition worsened.** The Course coverage fold failed S1-Build’s third consecutive capture, now under 85WMWD, although COORD-S1 rendered it eight minutes earlier: intermittent read fault, not evidence of an engine outage. Firecrawl Other is 1,852/200 with 13 refused and about 530 units in the hour. The pause panel shows 158 edge calls while Last 15 minutes says no calls. Caller, on_demand_open_v1 identity and counter reconciliation are unknown.

### Actual cadence and lane state

- **S1-Build:** scheduled 06:10, actually started 06:10:44, captured 06:12:56, next intended 07:10. No missed 05:10/06:10 runs.
- **COORD-S1:** 23:01–05:01 scorecards were not taken; 06:04 evidence was returned and 07:01 is booked. This was a silent mailbox, not an engine outage.
- **S2-AER:** wake receipts continued through 06:06; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00, unchanged.
- **S1-UniFinder-Recovery:** no new outbox evidence and no confirmed timer. Do not infer restart.
- **S2-Admission-Shadow:** isolated branch remains [804139f](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf); no new direct-outbox evidence, merge or deployment.
- **Reader review:** Batches 23 and 24 are unchanged and already routed; no duplicate drafting or handoff.

### Pending actions and owners

- **S1-Build:** keep #2258 unmerged until Programme Control’s explicit release hold is resolved; name the two new NO_WRITER_ROW keys and the disappeared English NO_WRITER_DECISION outcome; retain the successful #2260/s1958 result as the pre-release consumer baseline, then rerun the same bounded checks after #2258 is deployed before closing scenarios 43/44; restore the fold and provide the missing 03:00, 04:00 and 05:00–06:00 measures from existing records; attribute Firecrawl Other and both worker counters; name the +1 course/receipt.
- **COORD-S1 / UniFinder:** return the exact Canberra binding-remediation scope, read-only affected count and named Platform Admin approval request before any configuration write. JCU’s 25 keys require current 2027 calendar evidence and named Rule B approval; no new capture is authorised here. Return Batch 23/24 claims and receipts only through the authorised integration lane.
- **Programme Control:** the failed #2258 test and the consumer-readback measurement defect are closed by exact-head and post-merge evidence. Release acceptance remains held on the unresolved scenario-03 configuration condition; post-release scenarios 41–45 have not run. Do not infer approval, #2258 merge, deployment or acceptance.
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
