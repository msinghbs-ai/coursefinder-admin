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
## Current checkpoint — 16 Dec 2026, 02:32:12 AEDT

**PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01 remain active.** Actual start: **16 Dec 2026, 02:20:10 AEDT**. Next confirmed Programme Control wake: **16 Dec 2026, 03:16:00 AEDT**. Actual operational finish: **16 Dec 2026, 02:32:12 AEDT**. Source cut-off: Admin main [94de45761](https://github.com/msinghbs-ai/coursefinder-admin/commit/94de457613d110823e0b566bfd1e8176743c96af); Pilot main [c0267ba15](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/c0267ba15d0729b2eb13433c994371510561968b).

### What changed since 01:26

1. **Slot 1 passed independent acceptance, then acquired a new release-environment hold.** S3-Release-QA [#2870](https://github.com/msinghbs-ai/coursefinder-admin/pull/2870) passed exact Pilot [#2266](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2266) head `fd9b3cc943de8b7f92f73c78b9ab5a77cc2aae26`: declarations-only compare, ten signatures, successful exact-head workflows and rolled-back rehearsal. COORD-S1 [#2871](https://github.com/msinghbs-ai/coursefinder-admin/pull/2871) issued GO at 02:21. At 02:27, S1-Build [#2875](https://github.com/msinghbs-ai/coursefinder-admin/pull/2875) then reported two Pilot-main runs failing at first stage **`npm install`** because `@babel/core@7.29.20` requested unavailable `@babel/helpers@^7.29.20`; missing was still reported at 02:26. Deployed UAT uses the same install path. **Programme Control therefore places a temporary release HOLD:** do not add `automerge` or merge #2266 until S1-Build proves the package is available and COORD confirms required post-merge checks can run. This does not revoke the code acceptance or named deployment authority. As of 02:32, #2266 remained open, unmerged, undeployed and carried only `live-dry-run`.

2. **The feedback sprint now has six verified closures, counted once.** The authorised signed-in Feedback register A:H was read once; file modified **16 Dec 2026, 01:49:03 AEDT**. Exact census: **201 Verified closed + 16 retired + 35 held + 575 active-open = 827**. The 53 routed acceptance IDs reconcile to **6 verified closed, 2 held and 45 open**. The three additions are FB-11A.C08-02 / 121788H A$56,800 approximate yearly, FB-11C.C12-05 / 007448M A$49,200 indicative one year full-time, and FB-11C.C18-04 / 077470M A$60,800 indicative annual. These have QA PASS, paired Website/Zoho values and Feedback-Closure read-back. They are verified existing values, not new admissions or deployment gains.

3. **The latest closed hour ran but again achieved no admission.** S1-Build reports **01:00–02:00: 11 checks, 0 receipts, 0 admissions and no proof-to-commit sample**; its details capture failed, so provider, field and stop reason are unknown. Global International 2027 / 61-provider coverage remained 12,908 courses, 4,957 priority-complete, 2,601 one-short and 2,723 all-seven. AU same-scope gain/loss remains unknown. Diagnostics added 107 intake keys: 82 already held, 24 newly READY and one international-view-unproved. The provider for the 24 READY keys is unknown; Curtin breach is not established. Reported refused zero-cost Firecrawl calls rose 290→946, caller unknown. Queues & yield again returned HTTP 500, ref `UGNZAG`; this is missing telemetry, not proof of engine outage.

4. **The link fault register grew, then lifecycle reconciliation removed false work.** S2-Link [#2869](https://github.com/msinghbs-ai/coursefinder-admin/pull/2869) added 301 structurally wrong active-link candidates, taking its register to 1,124, and delivered a tested receipt scorer (10/10). S2-L1 [#2878](https://github.com/msinghbs-ai/coursefinder-admin/pull/2878) proved **85 of those 1,124 are already retired** and must be dropped from both rebind and the 07:00 request; active denominator becomes **1,039** after S2-Link corrects its owned files. This is a measurement correction and fault backlog, not a gain. The 17 host-review cases remain held.

5. **One bounded access decision is now explicit.** S2-Fee and S2-AER need stored-page-derived facts for F-LA1, the six-provider year-line restoration sample and AER layout/scale checks. No existing service route exports the required stored page text, and Build-Validate has not demonstrated full stored-page access. **Platform Admin decision requested:** approve one bounded, read-only derived export through a governed route for Newcastle (at least 20 pages), six later-line providers (at least 10 each), four Macquarie layout fixtures and the six named AER rows. Output only labels, booleans, years, counts and hashes; no raw page text, SQL by the chat, new capture, paid call, setting or write. Recommended: approve; otherwise F-LA1, restoration and the page-derived AER checks stay unknown. UTS 084268K remains held separately: configuration already says first-year; correction needs normal reread/proof plus unapproved WriterSupersession and first-year presentation.

6. **Protections and unresolved acceptance remain.** Curtin stays paused, `d74-promote` off and no confirmed receipt since pause. F7's 21 candidates remain held. T01–T20 remain 0/20 integrated. #2267 remains draft at `f80a5b5f8` pending #2266 release/rebase; #2268 remains draft at `50854bd3e` and T18 HOLD. F-OPS.07 remains PENDING. S2-Admission-Shadow has no new outbox entry after its reported isolated head `62b8306`; no Pilot deployment is inferred.

### Ownership, blocker and cursor

- **S1-Build:** test package availability before any #2266 label; if available, report the evidence and follow the existing release/read-back sequence. If unavailable, keep HOLD. Also identify the 24 READY-intake provider and the refused-call owner without inferring Curtin.
- **COORD-S1:** reconcile its earlier GO with the later install failure; release only when the required check path is available. Do not repeat the already-routed S2-Link correction.
- **S2-Link:** remove the 85 retired keys from its own register and 07:00 request; preserve the active 1,039 and 17 host-review holds.
- **Platform Admin:** decide the single bounded page-derived export above; no approval is inferred.
- **Programme Control cursor:** Admin `94de457613d110823e0b566bfd1e8176743c96af`; Pilot main `c0267ba15d0729b2eb13433c994371510561968b`; #2266 `fd9b3cc943de8b7f92f73c78b9ab5a77cc2aae26`; #2267 `f80a5b5f82a397ae3b4a84f059458bb523313631`; #2268 `50854bd3eaa3634c81698d1300f8c499b6a71256`; register as-of 16 Dec 2026 01:49:03 AEDT.

HANDOVER
Calling chat: scheduled SS-Programme-Control wake under PC-V74-PARALLEL-01 and PC-V74-FEEDBACK-SPRINT-01  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-5 / not exposed  
Next destination: Platform Admin, COORD-S1, S1-Build, S3-Release-QA, S1-Feedback-Closure, S2-Link, S2-Fee and S2-AER  
Receiving agent: existing named project sessions  
Recommended model / effort: as configured / high  
Required action: keep #2266 release-held until package availability and required-check viability are proved; Platform Admin decides the bounded page-derived export; S2-Link removes retired keys.  
Return response to: SS-Programme-Control, with lane replies in registered outboxes.  
Next booking: 16 Dec 2026, 03:16:00 AEDT.

Finished: 16 Dec 2026, 02:32:12 AEDT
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
