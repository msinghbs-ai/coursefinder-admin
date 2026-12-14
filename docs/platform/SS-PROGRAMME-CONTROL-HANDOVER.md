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
## Current checkpoint — 15 Dec 2026 07:21 AEDT

**As-of and scope.** GitHub records through Admin main [cf4c18c](https://github.com/msinghbs-ai/coursefinder-admin/commit/cf4c18c8fcc1d6fa8e8b9b3ade7794d3fe62845a), Pilot pull requests and exact-head Actions. Signed-screen measurements are owner-reported by S1-Build or COORD-S1; Programme Control did not independently query the database or re-read the signed-in screens. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made.

### Material changes since the 06:24 checkpoint

1. **The production engine hold is accumulating faster.** S1-Build’s signed 07:13 diagnostics show intake NO_WRITER_ROW 40→59 in one hour, oldest ten hours. Forty-four are now named: the original 38 plus six RMIT keys. All named keys reached writer NO_STRUCTURED_INTAKE_ROWS and then settlement checked database proof rows instead of the container candidates the writer reads; their own outcomes are legitimate holds or already-filled, not lost admissions. Fifteen new keys are unnamed. New fee NO_WRITER_DECISION is 2, oldest 44 minutes. The first failed stage is settlement measurement; the tested correction exists only in unmerged [Pilot #2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258).

2. **The latest closed hour did work but retained no gain.** The restored Course coverage fold reports 06:00–07:00: 57 checks, 0 admitted. Over 24 hours, all countries/four fields report 287 admissions from 6,639 checks, with 489 proof-passed-without-write. The same-scope AU international 2027 cohort at COORD-S1 07:02 is unchanged: 12,065 courses / 53 providers, priority complete 4,874, one short 2,762, all-seven 2,724 and tuition 51.7%. The earlier +1 is still unnamed, so it remains unaccepted as retained gain. The 03:00 and 04:00 closed hours remain unknown.

3. **#2258 is ready by engineering evidence but not authorised to merge.** Exact head [6facfd59a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/6facfd59ac66db80bf8e679f5da1103b3cb5b29f) remains open, mergeable and unmerged. Migration dry run, SingleQueue integration, security, frontend and Test evidence all pass. Scenario 29 passed its frozen 2,401-key comparison: 0 unaccounted, 374 writes/374 receipts and no duplicate, receipt or retained-value mismatch. Pre-release register: 39 passed, 0 failed, 1 configuration-blocked. Scenario 03 is Canberra 106359K: production is already complete, but whole-row replay cannot re-admit English because the bound page omits “/2027” while its official proof page includes it. No merge, deployment or acceptance is inferred.

4. **Consumer monitoring is live and verified, not projected.** [Pilot #2260](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2260) merged at [e25601d56](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/e25601d56eab0be7b108c305515cb54b4d4b0a05). Security and deployed UAT passed. Signed [consumer read-back 49371444574](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49371444574) reports eight courses passed on both Website v3 and Zoho v3, 0 failed, 0 UAT keys left on and 0 coverage gaps. It is the pre-release baseline for post-release scenarios 43/44; those scenarios remain pending while #2258 is unmerged.

5. **Firecrawl is attributed; enforcement semantics remain a decision.** “Other” rose 1,852→2,772 against displayed share 200, 14 refused and about 920 units in the hour. S1-Build attributes it to scheduled course-page-cycle (s1905, rollup B every three minutes): 2,376 calls over eight hours have null run_id and therefore no on_demand_open_v1 record. The “no calls” card counts calls with a run; Other counts these scheduled calls. Daily consumption remains within 16,000 and there is no spend breach. Whether the share-200 control should cover scheduled calls is unresolved with Platform Admin/COORD-S1.

6. **New reader review Batch 25 is distinct bounded work.** Reader branch head [d83844130](https://github.com/msinghbs-ai/coursefinder-admin/commit/d83844130f1d150f737f7925d7ce225c1a251efa) identifies nine Excelsia University College courses twice in the exact 50-limit proof: nine existing-link evidence rebinds and nine blank course_url fills. Every positive has active CRICOS identity, an existing international official link at the same URL, changed current evidence and zero link locks/open review/field receipts. Expected effect is nine URL fills and nine evidence rebinds, with zero new link rows. Eight identity-unproved operations and one PAGE_TEXT_NOT_READ control remain held. This is reviewed and handed off, not claimed, invoked or admitted.

### Cadence and other lanes

- **S1-Build:** scheduled 07:10, actually started 07:10; screens captured 07:13:43; next intended 08:10. The Course coverage fold rendered after three intermittent failures; timeout 2UF45U and other HTTP 500s remain.
- **COORD-S1:** actually read the fixed cohort at 07:02; next booked 08:01. It closed its consumer-key escalation and kept the #2258 hold with Programme Control.
- **S2-AER:** actual checks 06:26:38, 06:46:42 and 07:06:39; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00; next booked 07:26.
- **S1-UniFinder-Recovery:** unchanged since 14 Dec 19:49 and no timer; do not infer restart.
- **S2-Admission-Shadow:** isolated head [804139f](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/804139fc07788ee56b8ea1f75b5f034ae25be0bf), no new direct-outbox evidence, PR, merge or deployment.
- **Stale/unknown evidence:** bulk receipt panel still 13 Dec 20:45; Work queues and Why values are missing still 3 Dec; Website/Zoho lag and backlog are not on a signed screen.

### Decision and actions

- **Platform Admin decision — recommended:** explicitly authorise S1-Build to merge and govern the release of Coursefinder-Pilot #2258 now, recording scenario 03 as a known Canberra configuration exception rather than implying it passed. Purpose: stop the settlement fault now accumulating about 19 additional held keys per hour. Live effect: deploy s1956 then s1957 and immediately run post-deploy checks plus scenarios 41–45 and two unattended cycles. Risk: scenario 03 remains unpassed until the separate bound-page correction; mitigation: do not change Canberra configuration in the release, retain the exception, use the prepared rollback papers and keep acceptance PENDING until post-release evidence passes. Alternative: retain the hold until the rebind is approved and retested; consequence: NO_WRITER_ROW continues accumulating and the tested correction remains undeployed. No approval is inferred from this recommendation.
- **S1-Build:** meanwhile keep #2258 unmerged; name the 15 new NO_WRITER_ROW and two fee NO_WRITER_DECISION keys; return outcomes for the disappeared READY intakes/fees and English no-decision key; supply the unknown 03:00/04:00 hours and name the +1 course/receipt.
- **COORD-S1 / integration lane:** claim Batch 25 only if the exact 50-limit positions, course IDs, evidence hashes, mapping/rules/write-stop/protections and absence of field receipts still match. Use the existing governed link writer through the authorised lane; return actual receipts, canonical before/after and Website/Zoho read-back. Keep eight identity holds and the unread-page negative control unchanged. Do not broaden the cohort or count projections as admissions.
- **COORD-S1:** provide a measured recommendation on whether course-page-cycle must obey the displayed Other share of 200, distinguishing daily budget from per-caller share; no setting change is authorised here.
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
