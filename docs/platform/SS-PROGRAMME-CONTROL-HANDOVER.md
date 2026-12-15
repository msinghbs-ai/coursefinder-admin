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
## Current checkpoint — 15 Dec 2026 22:26:32 AEDT

**PC-V74-PARALLEL-01 remains active.** Actual start: **15 Dec 2026, 22:11:29 AEDT**. Next confirmed Programme Control wake: **15 Dec 2026, 23:16:00 AEDT**. Actual operational finish: **15 Dec 2026, 22:26:32 AEDT**. Source cut-off: Admin main [280f7dc79](https://github.com/msinghbs-ai/coursefinder-admin/commit/280f7dc793f7201a9b722460fbbaf2a252181e93); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 21:24

1. **Pilot #2266 improved but still fails independent acceptance.** [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266), base `c0267ba15`, head `7d270bb6f001fc6229ab15041e71d8230733de31`, has green required workflows and 0 wrong-year reads on the two known 46,000-case corpora. It remains **HOLD, unmerged, undeployed and unaccepted**: QA found two wrong values in seven untuned amount-column cases, and S2-Build-Reader found 319 “rises from” wrong-year reads in a separate 44,000-page untuned holdout. COORD-S1 already routed one bounded correction within the existing package; S1-Build returns one new exact head and QA retests it. [QA](https://github.com/msinghbs-ai/coursefinder-admin/commit/90295b9466fef852cd4e80d1e5e5a0372328c1d9) · [holdout](https://github.com/msinghbs-ai/coursefinder-admin/commit/83c6797b510383758b79349123e38aee356c2b20) · [routing](https://github.com/msinghbs-ai/coursefinder-admin/commit/280f7dc793f7201a9b722460fbbaf2a252181e93).

2. **R5’s exact Decision E checker now passes; historical retention remains separate.** S1 delivered the 435-row observed file; QA reproduced **435 PASS / 0 FAIL / 0 UNKNOWN / 0 MISSING**. Per-key fee/intake history and receipt provenance are outside that contract and remain due 16 Dec 07:00. Slot 5 does not clear. [R5](https://github.com/msinghbs-ai/coursefinder-admin/commit/51128041e569904e23e38f7897aa9909efa85d58) · [QA](https://github.com/msinghbs-ai/coursefinder-admin/commit/90295b9466fef852cd4e80d1e5e5a0372328c1d9).

3. **Keyed R8 fails at capture selection.** There were 0 retired-course reader items and 0 new evidence, but 42 capture requests: 39 retired-only and three shared-active URLs, all refused at $0. The spend rule contained cost; it did not exclude inactive work. Slot 5 and retired drivers stay held. The proposed shared paused-provider/inactive-course selection fence still needs named Platform Admin approval.

4. **One real intake gain occurred after the closed hour.** Closed 21:00–22:00 was 370 checks, two receipts, one admission and no net gain. At 22:14, Swinburne **098496E** received two 2027 starts from stored evidence (receipts 280167/280168) and became complete: one retained course-field gain. The 61-provider fold moved to **12,908 / 4,957 priority complete / 2,601 one short / 2,723 all seven**. Website/Website v3/Zoho projections show the values, but live consumer calls and commit time remain unverified. S2-Calendar must reconcile its contradictory `NO_BUILDABLE_VIEW` classification without new capture. [Telemetry](https://github.com/msinghbs-ai/coursefinder-admin/commit/d43746a6c21a55c7c2cf301db26b5c9d21d684c1).

5. **The paused-Curtin suspicion was not a receipt breach, but selection risk remains.** The 20:00–21:00 fee/intake receipts were SAE and Murdoch; Curtin has 0 receipts since 09:26. READY intakes nevertheless rose to 434, with seven new provider identities unknown on the signed screen. Platform Admin still owns Curtin containment; S1-Build names the producer if the new keys are Curtin.

6. **The approved feedback sprint is running and was not duplicated.** [Admin #2707](https://github.com/msinghbs-ai/coursefinder-admin/pull/2707) merged at `a56aa7796`; COORD-S1 recorded STARTED and claims at [#2714](https://github.com/msinghbs-ai/coursefinder-admin/commit/280f7dc793f7201a9b722460fbbaf2a252181e93). Two closed hours remain below the sprint target; Feedback-Closure is the sole register writer. Admin #2666 remains open and provisional.

7. **Other holds remain explicit.** F7 provider-row activation is held pending the v3 provider/course precedence decision. The English package is staged only; its 20-key QA sample lacks matching source text/hash. Publication of VU 121412G and Adelaide 115684M, also gating fee rows 427/742, remains a Platform Admin decision. Retired-code search remains a separate proposed Rule 0 change.

### Acceptance and next ownership

- **F-OPS.07: PENDING.** #2266 exact-head QA and R8 fail; history retention, live consumer acceptance and one retained fee trace remain open.
- **Platform Admin:** decide selection fences, retired-code search, Curtin containment, rows 429/741 publication and F7 precedence. Existing approvals do not decide these.
- **S1-Build:** return one corrected #2266 head; provide 07:00 history/provenance; attribute the seven new READY keys, `NO_WRITER_ROW` rise to 76 and Firecrawl refusal growth.
- **S3-Release-QA:** retest only the named exact head; preserve tuned/untuned controls and proof/replay/protected gates.
- **COORD-S1:** keep slots 1 and 5 held; reconcile the Swinburne trace and feedback sprint acknowledgements; compare the next AU cohort on the same scope.
- **S2-Calendar:** re-check the 24 Swinburne case-F keys from existing stored evidence only.
- **S1-Feedback-Closure:** continue as sole register writer; count unique verified closures separately from retirements, held moves and admissions.
- **Programme Control cursor:** Admin `280f7dc793f7201a9b722460fbbaf2a252181e93`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; #2266 `7d270bb6f001fc6229ab15041e71d8230733de31`; #2267 `cd40553de276a31afe9fa60b8038b6e95e606841`; #2262 `9d65543d0e87b02479d599bdcba39ee0614ed929`; #2263 `7d0ff6fb2c5238d76302a5852d74fa41ec9f921a`; #2264 `8262870ace0ef0004b5b0d9429a86c336c0847c8`.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S2-Calendar and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: keep #2266 and slot 5 held; correct and retest one exact head; preserve R5/history distinctions; reconcile the retained gain and approved feedback sprint without duplicate work.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 15 Dec 2026, 23:16:00 AEDT.

Finished: 15 Dec 2026, 22:26:32 AEDT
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
