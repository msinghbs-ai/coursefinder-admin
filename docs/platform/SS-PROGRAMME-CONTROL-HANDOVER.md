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
## Current checkpoint — 16 Dec 2026, 09:29:16 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 09:20:36 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 10:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 09:29:16 AEDT**. Source cut-off: Admin main [c1cddcab](https://github.com/msinghbs-ai/coursefinder-admin/commit/c1cddcabfc8c92bc66a37db5ccbb560510e69bd2); Pilot main [7ea1ef132](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7ea1ef132fb59456d228d785c00e7ba1871fbefa); private AU register read back after its **09:24:33 AEDT** dated update.

### What changed since 08:19

1. **The Curtin P0 correction actually ran and the false dates are removed.**
   - COORD-S1 [#3095](https://github.com/msinghbs-ai/coursefinder-admin/pull/3095) records the directly approved one-call recovery at 08:56:56. S1-Build independently corroborated it in [#3105](https://github.com/msinghbs-ai/coursefinder-admin/pull/3105): **485 disputed rows withdrawn, 104 valid Semester 2 rows restored, 185 false 21 January 2027 dates reduced to zero**, with 250 active / 485 withdrawn / 4 inactive Curtin 2027 rows. Locks were unchanged and no outside-manifest Curtin write was found.
   - Website v3 and Zoho v3 **database functions** returned no withdrawn date across 238 affected courses. All 104 restored 19 July dates were served. 041070B and 102741C retain February/July undated; 103850A, 107667A and 110823A now correctly return no 2027 intake. These are function-level checks, **not rendered Website or Zoho verification**.
   - S2-Calendar [#3112](https://github.com/msinghbs-ai/coursefinder-admin/pull/3112) closed its calendar check **5/5**. The 39 courses left with no intake are explicit gaps, not regressions or inferred zero; F4 is widened to their stored labels and approved calendar decisions. No recovery admission or retained gain is claimed.

2. **Curtin v32 is saved as qualified, not activated; the provider remains paused.**
   - COORD-S1 [#3110](https://github.com/msinghbs-ai/coursefinder-admin/pull/3110) records the Platform Admin's direct approval and read-back: v32 MD5 `3c17486a197ed6c609304522fe60c973`, generic `dated` pattern absent, platform check clean. Active fees/intakes remain v28 and Curtin remains paused.
   - The queue held **449 READY** Curtin items made from v29–v31 evidence. S1-Build must invalidate them through the existing stale-supersede route, explain the 446→449 growth while paused, prove old versions cannot restage, then rebuild from v32-era evidence without replay. Independent QA must verify invalidation and recovery before COORD considers un-pause. Declared, saved, qualified, active and accepted remain distinct.

3. **The correction explains the coverage fall; operational delivery remains weak.**
   - S1-Build [#3113](https://github.com/msinghbs-ai/coursefinder-admin/pull/3113) measured all-country International 2027 coverage: complete **2,723→2,660 (−63, entirely Curtin)**, one-short **2,601→2,624 (+23)**, priority complete **4,957→4,848 (−109)** and intake coverage **51.0%→50.1%**. Curtin complete fell 149→86. This is a governed correction, not a retained loss or gain. AU same-cohort priority coverage remains **unknown** because the screen was all countries.
   - Closed hour 08:00–09:00: **20 checks, 2 receipts, 1 admission, 12 proof-held**. The admitted course is not named. All three receipts since 07:00 have first validation marked invalid or inconclusive; owner explanation is due. READY intakes remain 488 while COORD reports 449 Curtin READY; the provider split is not reconciled.
   - Queues & yield timed out on both loads; coverage failed twice before two successful loads. `SUPERSEDE_ROLLED_BACK` remains 6 and the Newcastle 118240D example still has no kept replacement. Refused Firecrawl calls rose 1,232 in the hour with zero units used; caller remains unknown. This evidence shows a silent/partial telemetry surface and specific engine faults, **not a general engine outage**.

4. **Psychology's case-by-case override now has an exact authorised removal path, not a completed removal.**
   - Programme Control [#3111](https://github.com/msinghbs-ai/coursefinder-admin/pull/3111) records the Platform Admin's specific instruction to remove only the verified 2 November 041070B override suppressing India and Nepal. It does not unpause Curtin, remove locks, authorise blanket deletion or change other courses.
   - S1-Build must first identify the exact active row, shared scope, evidence and protections. S2-AER [#3114](https://github.com/msinghbs-ai/coursefinder-admin/pull/3114) confirms that IN/NP-scoped rows can be retired individually; a country-null row cannot be narrowed without a new capability. Course-entry retirement requires the signed-in Platform Admin through Layer 4 unless S1-Build proves another governed live route. QA must verify the audit receipt, default/IN/NP plus an unaffected country, both consumers and next-cycle retention. Status is **authorised and assigned, not run**.

5. **Pilot work advanced but remains held.**
   - [Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) is draft at `47110e7d5a668c1698a58ef75236116e3af98c48`; full suite and rehearsal are green, but independent QA [#3107](https://github.com/msinghbs-ai/coursefinder-admin/pull/3107) reproduced SR-7: five unsafe same-line component cases wrote 6/6/6/6. Save E, merge and release remain held.
   - [Pilot #2271](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2271), Engine-TypedCandidateAdmission part 1, is draft at `fe32a5e48b9c32c9ffe7ebc674c177b050bace11`. Approval and implementation started; no caller or activation exists. QA found 13 unsafe direct outputs across seven hidden/qualified-layout cases, while DataOps found binding, malformed-envelope, rejected-sibling and receipt-identity gaps. Part 2 and release acceptance are outstanding.
   - [Pilot #2270](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2270) stays review-only at `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; the 356-key part 2 is missing. No Pilot merge, deployment or acceptance is inferred.

6. **Private register and feedback state.**
   - Programme Control preserved blank user-response columns in Audience review and Curtin evidence. It updated only Curtin consumer-check columns G:I with the dated five-code function read-back and appended one dated Changes row; read-back succeeded. No private link or private data is copied into GitHub.
   - Feedback remains **827 = 201 verified + 16 retired + 35 held + 575 open**, with six sprint closures and zero new verified closure this hour. T01–T20 remain unintegrated. Missing comparable evidence remains unknown.

### Owners, next action and cursor

- **S1-Build:** invalidate the 449 stale Curtin READY items first; return before/after counts, the paused producer explanation and v32-only rebuild evidence. Explain the three inconclusive first validations, six replacement rollbacks, queue/yield failures and Firecrawl refusal caller. Continue #2271 on the same branch and repair #2269 SR-7; no release by green CI alone.
- **COORD-S1:** keep Curtin paused until independent QA PASS; own routine un-pause decision only after invalidation/isolation/rebuild. Coordinate the exact 041070B override retirement under #3111 without touching unrelated scope.
- **S3-Release-QA:** rendered Website and Zoho checks, recovery/v32/invalidation verification, then a recorded un-pause recommendation; independently retest corrected #2269/#2271 heads.
- **S2-AER / authorised Layer 4 / Acquisition:** return exact stored evidence and selector scope for 041070B; retire only the verified blocker and preserve valid fallback/history.
- **S2-Calendar:** resolve the 39 explicit intake gaps only from printed labels plus approved calendar decisions; no inference.
- **Feedback-Closure:** remains sole register writer; close only paired, independently verified IDs.
- **Programme Control cursor:** Admin `c1cddcabfc8c92bc66a37db5ccbb560510e69bd2`; Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`; #2269 `47110e7d5a668c1698a58ef75236116e3af98c48`; #2270 `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; #2271 `fe32a5e48b9c32c9ffe7ebc674c177b050bace11`; private register dated read-back **09:24:33 AEDT**.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: COORD-S1, S1-Build, S3-Release-QA, S2-AER, authorised Layer 4, S2-Calendar, S3-Build-Acquisition and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: invalidate stale Curtin candidates, independently verify rendered consumers, rebuild only from v32-era evidence, and execute the exact 041070B override retirement through the governed route; retain the #2269/#2271 release holds.  
Return response to: SS-Programme-Control and COORD-S1 through registered outboxes.  
Next booking: 16 Dec 2026, 10:16:00 AEDT.

Finished: 16 Dec 2026, 09:29:16 AEDT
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
