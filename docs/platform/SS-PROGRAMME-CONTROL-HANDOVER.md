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
## Current checkpoint — 16 Dec 2026, 10:18:15 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 10:12:45 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 11:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 10:18:15 AEDT**. Source cut-off: Admin main [32be618d](https://github.com/msinghbs-ai/coursefinder-admin/commit/32be618dc89033a405e659ff907be9157e502bd3); Pilot main [7ea1ef132](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7ea1ef132fb59456d228d785c00e7ba1871fbefa); private AU register reviewed after its **10:05:33 AEDT** modification.

### What changed since 09:29

1. **Curtin has 498 READY items while paused; the first new failed stage is now identified.**
   - S1-Build [#3139](https://github.com/msinghbs-ai/coursefinder-admin/pull/3139) measured **498 READY = 495 mapping-v31 items + 3 new mapping-v28 items**, all without writer receipts. The three new items (one fee, two intakes) came from reader job `03d48a45`, submitted by `ondemand-submit` at **09:56:52 AEDT** under the A10 gap controller while Curtin was paused. This is a pause-enforcement defect at dispatch/prepare, not a completed admission and not an engine outage.
   - The contaminated scope remains exactly **495** v29–v31 keys. S1-Build prepared, but did not run, a guarded ready→held transaction and rollback: key-list MD5 `183ecfa5185c31a1694f6f9ac26c9e49`; forward MD5 `25bc5609d84575de06fd48007bae9bc8`; rollback MD5 `2653107ec867b00e3044b6f12c5f6623`. It requires Curtin paused, all keys READY, listed jobs at v29–v31, no receipt, and no prior run; it dispatches or re-reads nothing and touches no other provider.
   - The earlier global A3 route was correctly not run: it skips paused Curtin, has no provider parameter and would act on other providers. QA must review the exact 495-key paste; execution then needs the Platform Admin or explicit permission to COORD. The three v28 items stay separate and must not be swept into the contaminated hold merely because they were produced while paused.

2. **The Curtin correction remains clean, but un-pause is not yet eligible.**
   - The governed correction remains 485 disputed rows withdrawn, 104 valid Semester 2 rows restored and 185 false 21 January dates reduced to zero. Five code-level Website/Zoho **database-function** checks remain clean; rendered Website and Zoho are still unverified. The 39 explicit intake gaps remain assigned to S2-Calendar through F4; F4 is now second in the export order.
   - Active mapping remains v28; v32 is qualified but not active. The new A10 producer proves the pause is not enforced upstream. COORD must keep Curtin paused until the 495-key hold is independently reviewed/applied, paused producers are fenced, no old version restages, the clean v32-era rebuild is evidenced and independent rendered checks pass.

3. **041070B must keep its valid prerequisite; current India/Nepal evidence is still insufficient.**
   - S2-AER [#3123](https://github.com/msinghbs-ai/coursefinder-admin/pull/3123), COORD [#3127](https://github.com/msinghbs-ai/coursefinder-admin/pull/3127) and Programme Control [#3129](https://github.com/msinghbs-ai/coursefinder-admin/pull/3129) supersede the retirement instruction. Row `44c493fe` is a country-null `subject_prerequisite` (“None”), not a v1 override. v1 is already step 5 for India, Nepal and GB; v3 relabels the course row as step 1/course_override. Retiring it would expose “contact provider”, not a stored academic minimum.
   - Acquisition [#3138](https://github.com/msinghbs-ai/coursefinder-admin/pull/3138) found an existing **historical 2026** country-guide candidate and an old stored-job reference, but not a qualified current IN/NP course table, full evidence identity/hash, current edition/applicability or authoritative country selection. It is a lookup lead only. No new capture, selector action or admission is authorised.
   - Next safe work: S1-Build returns the authorised AER-X1 derived export with exact course UUID, evidence identity, edition, audience/view, module/version and country applicability; S2-AER stages country-scoped rows only after the evidence qualifies; Layer 4 and QA then own the governed decision and both-consumer verification.

4. **One genuinely new protected Rule 0.4 decision is required.**
   - **Recommendation: approve.** Generic rule: `entry_resolve_v3` must not treat a `subject_prerequisite` row with no named subject and no academic minimum (“None”) as the course academic-entry outcome for every country. Impact: prevents a no-prerequisite statement masking country-specific entry minima. Until named approval, keep `44c493fe`, do not change the resolver, and use evidence-backed country-scoped rows for 041070B.
   - This is the only new protected decision in this checkpoint. Provider-pause enforcement and existing reader packages retain their current approvals and owners.

5. **Pilot review advanced, but no release is accepted.**
   - [Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) is draft at **`1af8ede4399735a443a2133562eb02ea496f469a`**. Exact-head required checks are successful; owner full suite and rolled-back rehearsal are green; S2-Reader independently reported 0 wrong across its ten cases. S3-Release-QA exact-head retest remains required. Save E, merge and release remain held.
   - [Pilot #2271](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2271) moved to **`9754e3ca82cf9a6983d08fe991fc4d2c3e9d03e0`** after part 1b. Owner local 43/43 outcomes, 65/65 specs and rolled-back rehearsal are green. DataOps [#3141](https://github.com/msinghbs-ai/coursefinder-admin/pull/3141) independently modelled 76/76 field outcomes and says the prior four findings are addressed, while retaining malformed-member, manifest/attempt and campus conditions for part 2. Exact-head Provider Description isolated acceptance was still in progress at the source cut; the database workflow was skipped but the separate exact-head rollback rehearsal passed. QA exact-head retest, part 2, caller, receipts, retention and both consumers are outstanding.
   - [Pilot #2270](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2270) remains review-only at `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; part 2 is outstanding. No Pilot merge, deployment or acceptance is inferred.

6. **Data-gap routing is active; count scopes must not be conflated.**
   - Programme Control [#3129](https://github.com/msinghbs-ai/coursefinder-admin/pull/3129) already routed CQU first, then Flinders, UNE, Adelaide, UQ and ACAP under existing field-owner controls. S2-Reader [#3140](https://github.com/msinghbs-ai/coursefinder-admin/pull/3140) returned stage-3-only flags: Flinders 62, UNE 20, Adelaide 30 and UQ 26. These are not comparable with Programme Control’s cross-pack joined counts (25, 24, 23, 21). COORD must reconcile by UUID/field against the S2-Fee disposition and link packs before assigning; missing, stale or incomparable counts remain unknown.
   - Feedback remains **827 = 201 verified + 16 retired + 35 held + 575 open**, with six sprint closures and no new QA-backed closure at 10:07. No gain is inferred from a staged rule, candidate, READY item or green CI.

7. **Private register review.**
   - Audience review G:H and Curtin evidence G:H remain blank; no user response was overwritten. Curtin consumer G:I remains the dated 09:11 function evidence; no new rendered evidence justified a change. The register was modified at 10:05:33 by the existing Programme Control work (reader priorities, CQU and Flinders records); this wake made no Sheet write and preserved manual edits.

### Owners, next action and cursor

- **S3-Release-QA:** review the exact 495-key hold and rollback; independently retest #2269 at `1af8ede43` and #2271 at `9754e3ca8`; return exact-head verdicts and rendered consumer evidence.
- **S1-Build:** stop the A10 paused-provider producer under the existing pause-enforcement scope, deliver F4 then the authorised export order, and keep the three v28 items separate from the 495 contaminated keys. No global A3, replay or unpause.
- **COORD-S1:** obtain the protected `entry_resolve_v3` decision; reconcile field counts by UUID/field; request Platform Admin permission for the reviewed 495-key hold only after QA.
- **S3-Build-Acquisition / S2-AER:** qualify existing stored 041070B evidence or return the exact missing identity/edition/audience fact; no new capture and no prerequisite retirement.
- **S2-Calendar / S2-Fee / S2-Link / S2-Reader:** work the existing F4 and #3129 routes one field at a time; report evidence gaps rather than simulated values.
- **Programme Control cursor:** Admin `32be618dc89033a405e659ff907be9157e502bd3`; Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`; #2269 `1af8ede4399735a443a2133562eb02ea496f469a`; #2270 `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; #2271 `9754e3ca82cf9a6983d08fe991fc4d2c3e9d03e0`; private register read-back **10:05:33 AEDT**.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: COORD-S1, S1-Build, S3-Release-QA, S3-Build-Acquisition, S2-AER, S2-Calendar, S2-Fee, S2-Link, S2-Reader and Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: fence paused Curtin producers, independently review the exact 495-key hold, qualify Psychology’s country evidence, reconcile data-gap counts by UUID/field and retain all Pilot release holds.  
Return response to: SS-Programme-Control and COORD-S1 through registered outboxes.  
Next booking: 16 Dec 2026, 11:16:00 AEDT.

Finished: 16 Dec 2026, 10:18:15 AEDT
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
