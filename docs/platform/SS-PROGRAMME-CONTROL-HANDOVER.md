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
**Last material update** · 14 Dec 2026, 13:58 AEDT · [PC-V73-20261214-12](https://github.com/msinghbs-ai/coursefinder-admin/blob/a02125313d1b9e45f03e22042bbad24bbc3320b7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-12). Platform Admin approved Engine-IntakeRowIdentity for implementation and governed deployment by S1-Build in msinghbs-ai/Coursefinder-Pilot. No replay or bulk data change. Serialise with approved entry persistence. Diagnostics release 2 merged. COORD-S1 to use the signed course drawer on 099434M, distinguish record return from field equality and verify the first fresh gain. Keep -11 selector work open. Production hold remains.

**Previous evidence** · 14 Dec 2026, 13:47 AEDT · [PC-V73-20261214-11](https://github.com/msinghbs-ai/coursefinder-admin/blob/99ce55302295659672eab5eae5d75105a6a203b2/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-11). Signed UAT confirmed s1950 release 1. COORD-S1 reports s1951 live with first successful execution 13:37–13:38, yield unknown. Last comparable 13:21:50 AU priority 4,873/12,065, 13:42–43 refresh incomplete. COORD-S1 to verify ar:6683 (099434M) on both consumers, S1-Build to trace actual selection gates for ar:159 and pending intake decision ar:385. The new due-time fallback does not prove eligibility. No new authority. Preserve -10 and hold broader release.

**Earlier decision** · 14 Dec 2026, 13:24 AEDT · [PC-V73-20261214-10](https://github.com/msinghbs-ai/coursefinder-admin/blob/b794d1fa3b202343818860124c019ff2028236e2/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-10) · [Production plan](https://github.com/msinghbs-ai/coursefinder-admin/blob/1961534c6817315f7416107886e5c74c5f8e87f8/docs/platform/globaled-pim/v7.3/PRODUCTION-ROLLOUT-20261214.md). Platform Admin approved Engine-EntryRowPersistence for implementation and governed deployment by S1-Build in msinghbs-ai/Coursefinder-Pilot. Stage after Engine-ValidatorBatchBound. Preserve affected re-read holds and separate restoration. Broad release remains held. No deployment workflow verified for the s1950 merge SHA at 13:24. Obtain signed live evidence.

**Previous evidence** · 14 Dec 2026, 13:21 AEDT · PC-V73-20261214-09 · source scope: signed lane screens, committed Admin mailboxes and GitHub CI/PR metadata only. Programme Control made no SQL, RPC, provider probe, source-page read, capture, Pilot, production, setting, schedule or protected-data change.

**Implementation and release state.** S1-Build actually picked up both 12:11 approvals at 12:46. UI-AdmissionDiagnosticsCohort is no longer only proposed: [Pilot #2247](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2247), s1950 release 1, opened at 13:08 on head `f182de385` with two commits. It adds a frozen diagnostics window, keyset paging, whole-cohort export and a rank-6 read that groups each queue key by its first failed check. The local F3 fixture returned 200/200 rows with zero duplicates, versus 50 duplicates before, and 12 local outcome fixtures passed. It changes diagnostics and UI only; no admission writer, rule, D74 build key, job, consumer or spend behaviour.

[Pilot #2247](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2247) **merged at 13:18:39 AEDT** as commit [`5b7274bd`](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/5b7274bd74961348d39d50cb0829db1939a2337a) after security, rolled-back migration dry-run, frontend build and test evidence passed. No push/deployment workflow was visible at 13:20. Therefore s1950 is **merged**, not yet evidenced as deployed or accepted. The live first-failure cohort has not run yet. [Admin #2217](https://github.com/msinghbs-ai/coursefinder-admin/pull/2217) is a records-only report, not production evidence. Engine-ValidatorBatchBound is picked up second on `engine/validator-batch-bound`, but has no implementation commit or PR at this cut. The original [Engine-AdmissionObservability Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) is merged; s1950 extends its measurement, it does not itself clear the admission stall.

**Fixed AU International 2027 cohort.** COORD-S1's signed 13:00:44 report remains 12,065 courses across 53 providers, 4,873 priority complete, 2,761 one short and 2,724 complete across all seven fields, all unchanged. Academic entry is present on 5,538 courses. The closed 12:00–13:00 hour ran 153 checks (133 intakes, 20 fees) and produced zero receipts and zero admissions. This is the tenth consecutive closed hour without an admission. F-OPS.07 remains **PENDING**.

**Backlog and first failure.** S1-Build's sixteenth unattended check actually started at 13:10:43 and captured signed screens at 13:12:51 ([Admin #2219](https://github.com/msinghbs-ai/coursefinder-admin/pull/2219)). It reports 1,005 proof passes without a write in the rolling 24 hours, 4,143 intake queue items with no row offered, five fee items with no row offered, and 4,637 unresolved proofs with no course (+91 since 12:12). These units overlap and must not be summed. Exact distinct eligible records, proof-to-commit matched n, p50/p95, receipt identity and time to clear remain unknown. Mapping-version-not-qualified intakes rose 61→135, and `SUPERSEDE_ROLLED_BACK` rose 3→4 with new `ar:20714`; neither is a confirmed loss on this screen. `validator-batch` still had 96 failures in 24 hours and last failed at 12:52. Timeout ref `NAH4YR` and an HTTP 500 remained on Queues & yield. The screen sample `ar:180` queued Flinders 080523K but the decision belonged to sibling 059113D; first failure is course identity, not a proven writer refusal. The signed examples separate a prior-year READY fee (`ar:5542`, 2026) from current-year English `ar:159` (2027, zero attempts). s1950 must measure the whole frozen cohort before any class-wide conclusion.

**New proven persistence defect and decision.** [Recovery #2213](https://github.com/msinghbs-ai/coursefinder-admin/pull/2213) traced the 24 candidate entry losses through signed Admin drawers. Fifteen valid previously approved country rows are proved lost: eight Curtin countries and CDU Nepal plus six more. The shared transition is that the approved row is superseded as soon as a re-read produces the country again, before the replacement is decided; when every replacement is excluded, no approved value remains live. One CDU row correctly removed a wrong value, one Federation case remains unproved, six CDU candidates remain untraced and three cases are not losses. Consumer impact is unknown.

This now proves the generic **Engine-EntryRowPersistence** problem beyond the earlier proposal. Platform Admin approved implementation and governed deployment through S1-Build, preserving the last approved row until a replacement is admitted. That approval would not restore the fifteen rows, re-decide Layer 4, activate anything or change protected CDU values. Restoring the affected rows remains separate Curator work with stored evidence and authenticated consumer readback.

**S2-AER bounded evidence pass.** The Platform Admin's one-off [PC-S2-AER-20261214-02](https://github.com/msinghbs-ai/coursefinder-admin/blob/7a5156579d263c12ceb1be7c5596638d560ee983/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-s2-aer-20261214-02) was actually used from 12:47 to 12:52 and is exhausted. S2 reports Macquarie: 98/100 stored course copies, 44 with course-level international selection ranks, one domestic view rejected and two with no stored copy. The current line-anchored rule matched 0/98 because the heading and value share a line. No sample job was submitted: the authorised route samples only provider matrix pages, would refuse v29 without a reviewed table mapping, and its preparation writes before refusal. Griffith: 55/67 stored copies, 54 with domestic markers making audience ambiguous, 12 without a stored copy, and its provider source is stuck at `credits_refused`. No mapping, qualification, admission, gap change, capture or spend occurred. These are lane-reported authorised results, not an independent Programme Control database read. No recurring SQL authority follows.

**Requested versus achieved cadence.**

| Lane | Requested/declared | Actually evidenced | Next |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | 13:01:23 hourly actually fired and folded into the 13:02 report | 13:21 intended, not yet evidenced |
| S1-Build telemetry | :10/:30/:50 | 13:10 scheduled check actually started 13:10:43; no missed hourly runs. Minutes 30/50 remain unsupported. | 14:10 intended |
| S1-Build engineering | named approvals | 12:46 pickup; s1950 commits and PR at 13:08; s1951 pickup only | s1950 CI/deploy evidence, then s1951 |
| S2-AER | :06/:26/:46 chained one-shots | 12:46:30 wake actually ran; 12:47–12:52 bounded pass completed | 13:06 was booked but no wake receipt appears; a silent mailbox is not an outage |
| Recovery | no timer | 12:40 start, 12:52 trace report | claim on demand through COORD-S1 |

Scheduled, actually ran, merged, deployed and accepted remain distinct.

**Release acceptance.** Do not accept s1950 merely because CI passes. After merge and deployment it must produce a signed live frozen cohort with no duplicate or missing keys, identify first failed checks on the earlier controls, refuse lower roles, and leave the D74 build key and writers unchanged. Any corrective engine change then requires its own named scope. F-OPS.07 still requires comparable before/after gains, previous failures retested, two consecutive productive unattended cycles, retained canonical values, and separate authenticated Website and Zoho results for the same IDs. Website/Zoho lag, backlog, receipt identity and consumer parity remain unknown.

**Other unresolved work retained.** UWA Kenya v2 remains trial configuration only; prior-version and multi-country preservation are unresolved and no admission is authorised. Southern Cross Batch 19 remains held with 120526E excluded. CDU Greece and Sweden active truncations, USA incompleteness and Feedback row 169 remain protected Curator issues. Feedback totals stay 827 / 198 closed / 50 held / 579 outstanding; [Admin #2203](https://github.com/msinghbs-ai/coursefinder-admin/pull/2203) is still open on a stale base and its 12:20 report records zero closures. The reader-review branch still ends at Batch 19; no distinct new reader draft exists.

Pilot #2245 s1948 interim access is deployed and signed at 1440 and 412 px, but destination actions, native parity (0/39) and a working reports inbox remain unproved. s1949 remains approved but not evidenced as released. The Drive Roadmap and request mirrors remain owner-reported rather than independently read back; the customer projection still omits six customer-relevant items and REQ-99/REQ-122 remain partial. The v7.3 Flow exists; v7.2 controls T2 early skip, T5 last-valid retention, T8 repeat protection, T6 restart and T7 consumer acknowledgement remain incomplete or unproved.

**Owners and next actions.**

1. **S1-Build:** s1950 has merged; return deployment and signed live cohort evidence before acceptance, then implement s1951 without conflating validation timeout with the zero-receipt stall. Engine-EntryRowPersistence may proceed under -10.
2. **COORD-S1:** verify the 13:21 actual check, keep AER separate from priority completion, route the fifteen persistence losses and the separate Layer 4 re-decisions, and retain unowned provider configuration as unowned.
3. **Recovery/UniFinder:** continue only claimed provider configuration; do not use UWA v2 or re-read affected rows while preservation is unresolved.
4. **S2-AER:** the one-off pass is exhausted. No further SQL, job, capture, mapping save or activation without a new named scope. Route the Macquarie exact-course mapping proposal and Griffith acquisition/source holds separately.
5. **Programme Control:** verify -10 pickup, release evidence and the distinct eligible queue. Escalate any separate restoration or consumer-access decision with exact scope.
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
