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
## Current checkpoint — 16 Dec 2026, 07:24:05 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 07:16:06 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 08:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 07:24:05 AEDT**. Source cut-off: Admin main [2bb02da9](https://github.com/msinghbs-ai/coursefinder-admin/commit/2bb02da95dfdfd4eadda08dd859b98584a64fb7e); Pilot main [7ea1ef132](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7ea1ef132fb59456d228d785c00e7ba1871fbefa); Feedback register metadata modified **16 Dec 2026, 02:27:57 AEDT**.

### What changed since 05:36

1. **The two approved engine scopes are now distinct and in execution.**
   - [Pilot #2270](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2270), **Engine-WriterSharedPageIdentityAndClassification**, is the one review-only PR authorised by [Admin #2978](https://github.com/msinghbs-ai/coursefinder-admin/pull/2978). Branch/base/head: `engine-writer-shared-page-identity` / `7ea1ef132` / `7d7ae7f1d`. Part 1 has a failing-then-passing five-case test, a successful rolled-back rehearsal and green exact-head CI. It changes only the diagnostic label for NULL-course and domestic-view cases; state, offer and writes are unchanged. Part 2 for the 356 genuine shared-page keys has not started.
   - **Engine-TypedCandidateAdmission** has implementation, PR and gated-release authority from [Admin #2983](https://github.com/msinghbs-ai/coursefinder-admin/pull/2983), separate from #2270. S2-Build-Reader delivered `proof.direct` synthetic evidence (**103,091 correct, 0 wrong** among the direct subset across 12 random sets), a 32/32 draft admission gate and 28/28 draft settings checks. These are offline synthetic results, not live acceptance. Four generic rule keys are missing; COORD [#3032](https://github.com/msinghbs-ai/coursefinder-admin/pull/3032) placed them inside `s1966`, migration `20261217171600`, with no values in code. **No S1-Build branch, first commit or Pilot PR exists yet.**

2. **[Pilot #2267](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2267) is merged and deployed only as dormant/report-only code.** Pilot main is `7ea1ef132`; deploy, security and deployed-UAT checks passed, and S1-Build reported zero typed producers and zero typed records live. This is not typed admission acceptance.

3. **[Pilot #2269](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2269) is exact-head green but not independently accepted.** Branch/base/head: `engine-english-band-phrases` / `8c01f29b6` / `d05cf1d191c11c61ec2e6c71bc9e925b15bb2dea`. All PR checks and full non-deferral run [49633247465](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49633247465) succeeded. PTE, TOEFL and empty-line handling are inside the approved package. The independent S3-Release-QA 07:19 return was absent at cut-off, so QA, release, merge, deployment and Save E remain **HOLD**. No release follows from green CI alone.

4. **Save B actually ran under a direct approval in S1-Build and was read back.** Provider rows 339–344 for RMIT, USC, Griffith, JCU, USQ and USQ Sydney now carry `fees.year_disclaimer_patterns`; S2-Fee independently matched all six to the prepared sheet. Newcastle was correctly excluded; global row 110 and UQ row 111 were untouched. This is a configuration save, not a verified data gain. The first post-save reads and any retained fee gain remain owed. Save A still waits for G1; Saves C–E remain held by their own prerequisites and authority.

5. **Delivery remained below target.** The signed-in 06:00–07:00 telemetry reported **233 checks, 0 admissions and 0 coverage gain**; ten `course_page_refind` receipts were CRICOS-proved rebinds but cited no sha256 and are not admissions. All-country International 2027 coverage stayed 12,908 courses, 2,723 all-seven, 2,601 one-short and 4,957 priority-complete from 06:26 to 07:15. AU same-cohort coverage is **unknown** because the signed-in capture opened a provider and Programme Control's connected-browser route was unavailable; no zero is inferred. At 07:06, Swinburne 079135K gained a valid, retained 2 Aug 2027 intake on build `7ea1ef132`, receipt 289013. It is an extra date on an already-filled course, not a first fill or coverage gain. Sydney 077470M retained its two intakes through Website v3 and Zoho v3 at 07:11.

6. **Links and AER now have explicit owners, but no gains.** S2-Link reconciled 1,319 E1/B7 courses: 18 missing stored copies and 1,301 unresolved pending derived export item E. No proposed binding or verified gain resulted. COORD assigned the ten incomplete re-find receipts to S3-Build-Links within the approved #2264 package, receipt fields only. AER-X2's six canonical rows are assigned to S3-Release-QA using the existing bounded read-only method; AER-X1's 12-provider matrix state is assigned to S1-Build after Reader A2 and Link A1. VU 103254K remains an unconfirmed candidate loss; no retry or regression is proved.

7. **Feedback and protected controls did not close.** Sheet metadata is unchanged, so the last direct A:H result remains **201 verified, 16 retired, 35 held and 575 active-open**; **0 new closures** this hour. T01–T20 remain **0/20 integrated**. Curtin stays off the critical path but paused: 488 contaminated READY rows have zero receipts and 485 wrong dates remain live pending the Platform Admin's recovery paste. All 21 F7 candidates remain held. No new P0 is evidenced.

### Owners, next action and cursor

- **COORD-S1:** decisions in #3032 stand. Do not duplicate them. At 07:41 issue no #2269 release order without an exact-head independent PASS; keep Save E off. Preserve the A2 → Link A1 → AER-X1 ordering and add link item E without displacing the feedback blockers.
- **S1-Build:** deliver Reader A2, Link A1 and AER-X1; record the exact `s1966` editor, branch and first failing commit before TypedCandidateAdmission edits; finish #2270 part 2 without overlapping writers. Return Save B's first changed/held/no-op reads.
- **S3-Release-QA:** return the overdue exact-head #2269 verdict and bounded AER-X2 results. Separately reproduce #2270 part 1. No release by implication.
- **S2-Link / S3-Build-Acquisition:** score item E when exported; hold the 18 missing-copy courses without new capture or spend.
- **Feedback-Closure:** remains sole register writer; close only paired, independently verified tracking IDs.
- **Programme Control cursor:** Admin `2bb02da95dfdfd4eadda08dd859b98584a64fb7e`; Pilot main `7ea1ef132fb59456d228d785c00e7ba1871fbefa`; #2269 `d05cf1d191c11c61ec2e6c71bc9e925b15bb2dea`; #2270 `7d7ae7f1d6defa1a39a37dc4ecdaaaefc6bae19a`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; Feedback register modified 02:27:57 AEDT.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: COORD-S1, S1-Build, S3-Release-QA, S2-Link, S3-Build-Links, S2-Fee and S1-Feedback-Closure  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: obtain exact-head QA before #2269 release; start the approved typed-admission branch with its first failing test; complete the ordered exports; return verified gains rather than deployment status.  
Return response to: SS-Programme-Control and COORD-S1 through registered outboxes.  
Next booking: 16 Dec 2026, 08:16:00 AEDT.

Finished: 16 Dec 2026, 07:24:05 AEDT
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
