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
## Current checkpoint — 16 Dec 2026, 05:36:26 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 05:13:03 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 06:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 05:36:26 AEDT**. Source cut-off: Admin main [8c70b9c6](https://github.com/msinghbs-ai/coursefinder-admin/commit/8c70b9c6bed3f5400b5129d6d16d68f14d8c9e03); Pilot main [8c01f29b6](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec); signed-in Feedback register A:H modified **16 Dec 2026, 02:27:57 AEDT**.

### What changed since 04:18

1. **[Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) passed independent QA only for dormant, report-only code at exact head `66abdec073ae19781d94fc5a90ab50ffee538e5e`.** Branch/base/head: `engine-v74-reader-normalisation` / `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec` / `66abdec073ae19781d94fc5a90ab50ffee538e5e`; draft, not merged or deployed. [Run 49604511889](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49604511889) completed **7,021 passed, 0 failed**; T06 is 11/11. S3-Release-QA [Admin #2964](https://github.com/msinghbs-ai/coursefinder-admin/pull/2964) independently reproduced the residual **79 wrong offers among 612,493 deliberately confusing synthetic wrong-labelled values (0.0129%)** and accepted only the dormant boundary because no job requests typed records and the existing proof/Layer 4 gates remain mandatory. Typed activation, writer use, admission, merge/deployment authority and integrated acceptance remain **HOLD**. This is proposed and QA-scoped-pass, not merged, deployed, activated or accepted for production data.

2. **The 511 writer-stage keys are now separated rather than miscredited as one shared-page fault.** S1-Build [Admin #2958](https://github.com/msinghbs-ai/coursefinder-admin/pull/2958) reports: **356** proofs resolve to another course; **154** have `OFFICIAL_COURSE_BINDING_MISSING`; **1** has `DOMESTIC_VIEW_SELECTED`; **0** resolve to the key's own course. The existing classifier wrongly labels the 155 NULL-course cases as `other_course`, but no wrong write occurred. COORD-S1 [#2963](https://github.com/msinghbs-ai/coursefinder-admin/pull/2963) routed the 154+1 to S2-Link/Calendar; S2-Link [#2965](https://github.com/msinghbs-ai/coursefinder-admin/pull/2965) has actually claimed them. The 356 genuine other-course cases and the label correction remain a new engine decision, not a retry or outage.

3. **Programme Control recommendation — new named approval is required; no approval is implied.** Recommend the Platform Admin approve a bounded **Engine-WriterSharedPageIdentityAndClassification** implementation/review-only PR for S1-Build/Build-Write, within WriterSupersession:
   - target only a course independently identified on the same stored page by its own CRICOS, otherwise its own provider course code, otherwise an exact unique title; ambiguous title-only identity stays held;
   - one proof, judgement, receipt and conflict key per target course; never fan out by evidence+ordinal, shared title or URL alone;
   - exclude the 154 binding-missing, one domestic-view and S2-Link's 24 non-owner variant bindings; invalidate stale/rebound keys and require a fresh read after governed rebind;
   - classify NULL proof course as `binding_missing`, not `other_course`;
   - preserve Curtin pause, locks, inactive/retired controls, Layer 4 and manual decisions.
   
   This approval would permit implementation and a review-only Pilot PR only. It would not approve data writes, merge, deployment, activation, unpause or admission. Deferring leaves the 356 held safely. COORD owns claims; S1-Build remains sole integrator.

4. **[Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) corrected its previously invisible type defect and is still PR-only.** Branch/base/head: `engine-english-band-phrases` / `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec` / **`7613938a0814537ec43d0304d25cc67dd655eb4b`**. The new commit adds `every?: string[]`, replaces the superseded B values with S2-Reader's `c73b1d3860c8` set, and adds R-N5/R-N1b controls. The exact-head coverage type-check and security gate are green; Test evidence and two other checks were still running at cut-off. This fixes the TS2339 gap; it does not constitute QA, merge or deployment approval. Save D remains `english.tests`; the distinct Save E band settings can only follow a separately approved #2269 release.

5. **Configuration, feedback and protected controls did not advance.** Saves A–D remain blocked on authorised operator access; Save B was refused before execution and nothing was written. Save E is not eligible before #2269 release. The signed-in register is unchanged at **201 verified, 16 retired, 35 held and 575 active-open**; the routed 53 remain **6 verified, 2 held and 45 open**. T01–T20 remain **0/20 integrated**. Curtin stays paused with 488 READY and zero receipts; all 21 F7 candidates stay held; `d74-promote` remains off. S2-Admission-Shadow is byte-unchanged at blob `cb5b7cdb08008453cae0988dc4b475c0537316b9`. No new P0 is evidenced and a silent lane is not an outage.

### Owners, next action and cursor

- **Platform Admin:** decide the bounded Engine-WriterSharedPageIdentityAndClassification implementation/PR-only request; separately choose the authorised operator route for Saves A–D. No production authority follows from either record.
- **COORD-S1:** keep the 356 with Build-Write; keep 154+1 with S2-Link/Calendar; reject broad fan-out; record any exact release action for #2267 separately from QA.
- **S1-Build / Build-Write:** no writer branch before named approval; if approved, implement the bounded identity and classification controls only. Complete #2269 exact-head CI and return it to QA without merging.
- **S3-Release-QA:** #2267 scoped PASS is report-only; typed activation stays held. Review #2269 only at its final exact head.
- **Feedback-Closure:** remains sole register writer; close only independently verified tracking IDs.
- **Programme Control cursor:** Admin `8c70b9c6bed3f5400b5129d6d16d68f14d8c9e03`; Pilot main `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`; #2267 `66abdec073ae19781d94fc5a90ab50ffee538e5e`; #2269 `7613938a0814537ec43d0304d25cc67dd655eb4b`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; S2-Admission-Shadow blob `cb5b7cdb08008453cae0988dc4b475c0537316b9`; Feedback register modified 02:27:57 AEDT. Records branch `pc/v741-programme-control-20261216-0536`, base `8c70b9c6bed3f5400b5129d6d16d68f14d8c9e03`.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, Build-Write, S2-Link, S3-Release-QA and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: decide the bounded writer identity/classification implementation-only request; preserve #2267's dormant-only boundary; complete #2269 exact-head CI/QA; resolve the save operator route without bypass.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 06:16:00 AEDT.

Finished: 16 Dec 2026, 05:36:26 AEDT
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
