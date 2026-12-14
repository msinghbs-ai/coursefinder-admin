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
## Current checkpoint — 15 Dec 2026 09:20 AEDT

**As-of and scope.** GitHub records through Admin main [9c2069df](https://github.com/msinghbs-ai/coursefinder-admin/commit/9c2069df7f803c5e83606b43104ca48880d5173c), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), exact workflow jobs and COORD-S1’s signed 09:01 report. Signed-screen measurements are owner-reported by COORD-S1 or S1-Build; Programme Control did not query the database or re-read signed-in screens. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made.

### Material changes since the 08:22 checkpoint

1. **Pilot #2258 is merged and deployed, not yet accepted.** The Admin authority record [#2379](https://github.com/msinghbs-ai/coursefinder-admin/commit/5e74d359b3f2aa06db28ce28e7ecb22e63eead10) was recovered and merged. Pilot [#2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) merged at 08:29:59 AEDT with reviewed head [6facfd59a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/6facfd59ac66db80bf8e679f5da1103b3cb5b29f) unchanged; merge/main commit is [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d). [Deploy on merge 49397593124](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49397593124) applied s1956 then s1957; file-history hashes matched `06742092` and `b59ebeb9`. No edge function changed. [Security 49397596994](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49397596994) and targeted [Deployed UAT 49398019383](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49398019383) passed. The live diagnostics release is `20261217160000`.

2. **The first post-release cycle wrote intake rows, but retained course gain is unproved.** The closed 08:00 hour contained 225 checks (208 intakes, 17 fees) and **94 intake receipts across 44 course-fields**: Curtin 69/20, UniSQ 12/12, UQ 6/6, Newcastle 2/2, Torrens 2/2, ACAP 2/1 and Canberra 1/1. These are the first dated-intake writes since 14 Dec 12:52. The fixed AU International 2027 snapshot built 08:54 remained priority complete **4,874**, one short **2,763**, all seven **2,724** and intake share 53.1%, with no course-field loss. S1-Build’s 09:12 live field table reports AU intake presence gain **0** over 24 hours, so none of the writes gave a course its first overall intake value; whether any gave a course its first *dated 2027* intake is still not exposed. Corrections/extra dates must remain separate from new course gains. The 24-hour fold reports 350 admissions from 5,011 checks, including 62 intakes; by subtraction about 18 intake admissions occurred in the open 09:00 hour, an inference rather than a closed-hour measure.

3. **The settlement symptom cleared from the screen, but the approved reconciliation is incomplete.** `NO_WRITER_ROW` is no longer listed after being 108 at 08:22. S1-Build has not supplied the required individual outcome for all 108 keys, including the 26 added after the 82-key rehearsal. READY intakes fell from 1,048 at 09:02 to **964 at 09:12**, so the released path is draining work; `FIELD_ALREADY_FILLED` intakes are 5,151, ADMITTED intakes 139 and passed-proof/no-write 492. The `NO_ROW_OFFERED` screen count is still 4,149, but its export returned no file twice at 09:03/09:04, so key-set identity and movement are unknown; the count alone is not a reconciliation.

4. **Consumer read-back failed 2 of 20.** Release-only run [49400415832](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49400415832) reports 18 passed, 2 failed, zero coverage gaps and zero temporary keys left enabled. Website v3 and Zoho v3 agree with each other, but both report `MISMATCH basis` against canonical for **079914E** (A$23,864; receipt 268627) and **092979A** (A$22,971; receipt 268985). The consumer projection rows were rewritten at 08:32:28 and 08:36:29 AEDT, after deployment, but the receipts’ origin and the exact canonical/consumer basis values are not reported. Whether the comparator used the correct field is also unknown. Therefore this is a possible consumer regression, not yet confirmed, and not a consumer outage.

5. **F-OPS.07 acceptance remains PENDING.** Merge, migration order, deployment, security and targeted deployed UAT are verified. Missing: S1-Build’s post-deploy function/build/drift checks; scenarios 41–45; individual outcomes for the 108 keys; first-intake course count among the 44; resolution/retest of the two consumer mismatches; the 94 guarded Canberra rebindings; and a second comparable unattended cycle with retained cohort/consumer evidence. No completion is inferred from merge, receipts or one cycle.

6. **The latest operational evidence still has gaps.** Course coverage at 09:02 used a snapshot built 08:54. Proof-to-commit p50/p95 and matched n remain unavailable. The earlier `lessons-hold` timeout, 25 catalogue locks, stale bulk-receipt panel, 3 Dec “Why values are missing”, Website/Zoho lag/backlog and the 03:00/04:00 hours remain unresolved or unknown. A silent S1-Build mailbox after 09:10 is not evidence that the engine stopped; the 08:00 receipts prove it ran.

### Cadence and other lanes

- **S1-Build:** intended 09:10; actually started **09:10:43**, screens captured 09:13:04 and record merged 09:15; next intended 10:10. This confirms the engine is moving but does not supply the outstanding post-deploy scenarios or key-level reconciliation.
- **COORD-S1:** intended 09:01; actual main read 09:01:40, coverage read 09:02:50 and hourly export 09:02:07; next booked 10:01.
- **S2-AER:** actual read-only checks 08:26:40, 08:46:35 and 09:06:58; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00; next booked 09:26.
- **S1-UniFinder-Recovery:** unchanged since 14 Dec 19:49 and no timer; do not infer restart.
- **S2-Admission-Shadow:** direct outbox unchanged since 14 Dec 19:40; isolated branch work is not merged or deployed.
- **Reader Batch 25:** no newer reader draft or claim than the prior Excelsia batch; it remains with the S1-Build integration lane and is not counted as admitted work.

### Actions and ownership

- **S1-Build — immediate:** return the post-deploy checks and scenarios 41–45; report every one of the 108 settlement-key outcomes; split the 44 course-fields into first dated-intake gains versus extra/corrected dates; explain and retest the two basis mismatches; and return the 94 guarded Canberra outcomes. Identify the 07:00 VU fee receipt and earlier +1 complete.
- **S1-Build — discrepancy:** for 079914E and 092979A, name the canonical basis, Website/Zoho basis, exact comparator field and whether the mismatch existed before #2258. If it is a test defect, correct the test under normal governance and rerun the same 20; if it is projection parity, name the first failed stage and recovery owner. Do not call the release accepted until green.
- **COORD-S1:** at 10:01 verify the second unattended cycle on the same fixed cohort and a later snapshot; keep receipt activity, corrections/extra dates, first-field gains and complete-course gains separate. Re-attempt the 4,149 export once at the scheduled check only; if absent, keep identity unknown.
- **Platform Admin:** no new approval is requested. Existing authority remains bounded to #2258, this release’s read-back route and the 94 guarded Canberra rebindings; it does not authorise unrelated settings, exceptions or broader remediation.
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
