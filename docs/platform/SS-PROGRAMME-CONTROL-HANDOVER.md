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
## Current checkpoint — 15 Dec 2026 10:24 AEDT

**As-of and scope.** GitHub records through Admin main [2abc3e91](https://github.com/msinghbs-ai/coursefinder-admin/commit/2abc3e91c759d64918ebd69d76ae542d50feedce), Pilot main [ad8825b8](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ad8825b803c9b626544231c7f3a4302e9debe05d), COORD-S1’s signed 10:01/10:16 records and S1-Build’s 10:10 run (screens 10:12:49). Signed-screen and production measurements are owner-reported; Programme Control independently verified the merged recovery files and their raw MD5s through GitHub. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made.

### Material changes since the 09:20 checkpoint

1. **The first-cycle progress conclusion is withdrawn; #2258 is deployed but not accepted.** A P0 source-correctness failure admitted Curtin application dates and event dates as commencements. The corrected recovery manifest contains **485 wrong active intake rows across 238 courses**: 299 application-window dates, 185 event-carousel dates and one other application-round date; 379 inserts and 106 supersedes. Of the 213 Curtin intake writes seen after release, **212 are wrong and one is a valid calendar row**. The wrong rows are already served by Website v3 and Zoho. Therefore the earlier 94 receipts/44 fields and the 10:02 complete-course increase are activity, not accepted gain. Evidence: [incident record](https://github.com/msinghbs-ai/coursefinder-admin/commit/a1f459a6fce3309c8d3101074461c410f8f995ba), [recovery pack](https://github.com/msinghbs-ai/coursefinder-admin/commit/15549f2c41cc3de8e8664376f65eb827b97be97a).

2. **Root cause is generic even though Curtin is the confirmed wrong-data cohort.** Curtin v28 remains active, but qualified v30/v31 added a broad “D Month 2027” dated pattern. Several engine paths select the highest qualified-or-active version, so qualification changed production behaviour without activation; proof then checked that a date was printed, not that it was a commencement. COORD-S1’s wider inventory found **13 providers / 20 provider-module combinations and 633 receipts** under a newer qualified manifest since 12 Dec: Curtin 490, Newcastle intakes 121, Melbourne fees 10, Sydney intakes 6, UTS fees 3, Sydney fees 2 and CSU intakes 1. These non-Curtin rows are exposure, not confirmed errors. CSU 029254F (receipt 270308, 30 Aug 2027) is under review. S1-Build separately reports 14 providers with a newer qualified intake mapping; only four have differing intake patterns. Owners must reconcile the scope definitions and classify hashes/quotes before declaring the issue confined. Evidence: [mapping exposure reconciliation](https://github.com/msinghbs-ai/coursefinder-admin/commit/0abb3cd6c6315c69602ff847a296355c86709284).

3. **Containment mostly holds, but one post-pause path needs explanation.** Curtin was paused at 09:26:46; the closed-hour export showed no Curtin receipt after 09:35 and none in the 10:00 partial hour. At 10:12, however, Curtin 095949E had a 10:09 fast-path attempt ending `SUPERSEDE_ROLLED_BACK`; no receipt or write is shown. S1-Build must identify whether the key was claimed after the pause or merely reclassified and confirm both admission routes remain fenced. Seven new Curtin READY keys arrived after the pause, so contaminated candidates are still being produced but were not selected. They must be re-prepared from corrected configuration, not resumed.

4. **Recovery is prepared and rehearsed, not authorised.** The pack proposes withdrawing 485 wrong rows and restoring 104 inactive valid “Semester 2, 19 Jul 2027” rows in one transaction; expected active Curtin 2027 rows are 631 → 250. Programme Control independently verified raw MD5s: paste `3205ac6502e5f285a3df418fe156eb72`, rollback `cc033d96301eac6a31edd7d77f52b649`, manifest `9a70e4743d5dab01bae376d2d1fd17b4`; the manifest has 485 data rows. Execution remains **HELD** because (a) quotations for 27 Monday-dated rows on 16 courses are absent and some may be real study-period starts, (b) COORD’s 490 exposed Curtin receipts exceed the manifest by five, and (c) the Platform Admin has not confirmed the broader scope including 273 pre-release rows. No bulk withdrawal follows from the 10:12 exception decision.

5. **Cycle 1 reconciles operationally but delivered no gap reduction.** The 09:15–10:15 cycle opened 1,170 READY, received 44, admitted 239 and newly held 469, closing 506 with zero unexplained. All 239 have receipts and remain canonical, but **60 are wrong Curtin rows in the recovery manifest**; source correctness therefore fails despite receipt retention. The other 179 add dates to already-filled courses. Net courses gaining a first 2027 intake: **0**. Proof-to-commit age was p50 20.9 h / p95 25.9 h. Cycle 2 opened at 10:15 with 506 keys: 321 Curtin quarantined and 185 outside the fast path by design, so there was no eligible in-scope non-Curtin work at opening.

6. **A separate recheck defect wastes work.** The same 26 intake keys are reclaimed and held `NO_WRITER_ROW` every tick because settlement overwrites the one-time recheck marker; S1 reports about 26 wasted claims per minute and no wrong writes. `SUPERSEDE_ROLLED_BACK` rose 3→8; six `NATIVE_FENCE_OR_DUPLICATE` and six `NO_WRITER_DECISION` intake keys also need classification. Unmerged reader Batch 27 independently flags Newcastle 096167E and 118240D as rolled-back supersedes whose prior disposition suppresses retry; this is a branch finding, not an accepted production diagnosis. The Course coverage fold failed at 10:12, so S1’s closed-hour measure is unknown; COORD’s 10:02 export remains the comparable source.

7. **Coverage and consumer acceptance remain unproved.** The fixed AU International 2027 snapshot at 10:02 showed priority complete **4,875**, one short **2,762**, all seven **2,724** and unchanged intake share 53.1%. The +1 complete course is unattributed and not retained as accepted gain. Closed 09:00 activity was 880 checks and 332 intake receipts on 208 course-fields, including Curtin 144/47. The 08:44 consumer run remains 18/20 with unresolved fee-basis mismatches on 079914E and 092979A. `NO_ROW_OFFERED` remains 4,149 with identity unverified. F-OPS.07 is **PENDING** and now explicitly requires source correctness as well as canonical retention and consumer parity.

### Governance and decisions

- **Retrospective P0 exceptions only:** at 10:12 the Platform Admin accepted X1 `admit.presence_wake_per_run` 50→0 (event 269890) and X2 the Curtin pause (event 270691). This did not approve the execution method or create standing authority. Original approval wording and audit actor/method fields remain due from S1-Build. All future protected actions use the Platform Admin’s own authenticated session.
- **Decision A — recovery paste:** **recommend HOLD** until S1-Build supplies the 27 quotations, explains the five-receipt difference and re-cuts/rehearses if any row leaves scope. Then the Platform Admin may decide the full 485-row scope. Owner: S1-Build prepares; Platform Admin executes through the governed path.
- **Decision B — Curtin v32 configuration correction:** prepared only; v32 removes the broad dated pattern and retains all 731 session matches across the 697-page stored regression. **Recommend approve by name**, with COORD-S1 assigning the UniFinder configuration owner, live re-run matching the regression, and Curtin remaining paused. No code PR is required.
- **Decision C — recheck containment:** `admit.row_recheck_per_run` 50→0 is requested. **Recommend approve**, applied only through the Platform Admin’s authenticated Pipeline settings. Live effect: stops 26 repeated claims/minute; risk is that these 26 stay held until the already-approved Engine-BoundedIntakePresenceWake durable-marker fix is deployed. No PR is required for the setting.
- **Part H engine correction:** every path must read one active mapping version and dated proofs need a commencement-semantic guard. S1-Build must first list all affected functions and return the named Rule 0 proposal; no engine approval is inferred here.

### Cadence and other lanes

- **COORD-S1:** intended 10:01; coverage read 10:02:44, hourly export 10:02:12, records at 10:06 and 10:16; next booked 11:01.
- **S1-Build:** intended 10:10; actual start **10:10:31**, screens 10:12:49, record merged 10:19; next intended 11:10. The 10:15 cycle record is actual; cycle 2 closes 11:15.
- **S2-AER:** actual read-only checks 09:26:40, 09:46:31 and 10:06:39; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00; next booked 10:26.
- **S1-UniFinder-Recovery:** unchanged since 14 Dec 19:49 and no timer; do not infer restart.
- **S2-Admission-Shadow:** direct outbox unchanged since 14 Dec 19:40; isolated branch remains unmerged and undeployed.
- **Reader Batch 27:** branch head [b20cf8e5](https://github.com/msinghbs-ai/coursefinder-admin/commit/b20cf8e5204f9c5c335ab9972e199349580d4399) is unmerged docs-only evidence. It proposes an exact `p_limit=19` Curtin official-link route: seven existing-link evidence rebinds plus seven blank `course_url` fills, with positions 8–19 held (10 identity-unproved, two non-course pages). This is distinct from intake recovery but remains unclaimed; COORD-S1 must recheck all pins, receipts, protections and mapping state and preserve the P0 pause. The same batch routes Newcastle 096167E/118240D rollback/retry suppression to S1-Build.
- **Open records:** Admin #2322 remains open and belongs to S1-Feedback-Closure; Programme Control did not edit it.

### Actions and ownership

- **S1-Build — immediate:** explain the 10:09 Curtin attempt; provide the 27 row quotations, five omitted Curtin receipts, non-Curtin qualified-manifest hash/quote classification and every `max(version)` path; classify the five new rollbacks, six native-fence/duplicate and six no-decision keys; reconcile the two consumer basis mismatches; quote original approvals and audit actors.
- **COORD-S1 / UniFinder:** hold Curtin paused; assign a confirmed owner for v32 if approved; ensure all 321 contaminated READY keys are re-prepared after correction; at 11:01 verify no Curtin writes and keep wrong/corrected/extra dates separate from first-field and complete-course gains. Separately claim or hold Batch 27’s exact seven-link route after conflict checks; do not broaden `p_limit=19` or use its 12 controls.
- **Platform Admin:** decisions B and C are recommended now. Decision A remains held pending the missing evidence. No other approval is requested.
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
