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
## Current checkpoint — 15 Dec 2026 08:22 AEDT

**As-of and scope.** GitHub records through Admin main [f334629b](https://github.com/msinghbs-ai/coursefinder-admin/commit/f334629b99e03a77c107b994150b1fb546af537d), open Admin [#2379](https://github.com/msinghbs-ai/coursefinder-admin/pull/2379), Pilot [#2258](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2258) and exact-head Actions. Signed-screen measurements and production route outcomes are owner-reported by S1-Build or COORD-S1; Programme Control did not independently query the database or re-read signed-in screens. No SQL/database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, Layer 4 action, merge, deployment, schedule change or approval was made.

### Material changes since the 07:21 checkpoint

1. **Scenario 03 passed and the technical pre-release evidence gate is clear.** Under S1-Build’s GitHub record of the Platform Admin’s conditional 07:42 authority, Canberra 106359K was re-bound in production to its official 2027 page through one guarded route; re-find log 2837 changed one binding and names a rollback. In the exact local canonical rebuild, fee, English and two dated intakes were removed and then re-admitted together with four receipts and equal independent read-back. This is pre-release fixture evidence, not deployed acceptance. The same review found 95 Canberra class-A courses with the bound-address/year-page discrepancy; the later 08:17 approval covers 94 guarded rebindings, excluding 081005B and all other exceptions.

2. **The Platform Admin has now authorised the bounded release, but its canonical record is blocked before merge.** Open Admin [#2379](https://github.com/msinghbs-ai/coursefinder-admin/pull/2379) records the 08:17 authority for S1-Build to merge and govern Pilot #2258 at exact head [6facfd59a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/6facfd59ac66db80bf8e679f5da1103b3cb5b29f), deploy s1956 then s1957, run scenarios 41–45 and two unattended cycles, use the one-time read-only consumer credential route for this release, drain/report the 82 named intake keys, and process the 94 Canberra rebindings in guarded batches. Admin #2379’s build and security checks passed, but Auto-merge run [49395101783](https://github.com/msinghbs-ai/coursefinder-admin/actions/runs/49395101783) failed because the branch conflicts with main after the 08:16 telemetry merge. The authority is therefore present in an open PR, not yet canonical main. Recovery owner: S1-Build must rebase/reconcile #2379 and let its required checks pass before touching Pilot #2258.

3. **Pilot #2258 has not started release.** At 08:22 it remains open, mergeable and unmerged at head 6facfd59a, with no automerge label, no Deploy on merge, no deployed SHA, no security/deployed-UAT result and no production acceptance. Its exact-head migration dry run, SingleQueue integration, security, frontend and test evidence remain green. Scenario 29 remains 2,401 frozen keys, 374 writes/374 receipts and no unaccounted or parity defect. The release status is **authorised but blocked at the Admin authority record**, not merged, deployed or accepted.

4. **The production settlement hold accelerated from 59 to 108 intake keys.** At 08:05 S1-Build had named 82 keys: Curtin 29, JCU 25, Canberra 7, RMIT 6, UQ 4, ANU 4, Murdoch 3, WSU 2, Adelaide 1 and Griffith 1. Twenty-eight resolved to 11 courses and 54 were unresolved across 17 pages; none had a live 2027 intake. Every key reached writer failure `NO_STRUCTURED_INTAKE_ROWS` because settlement measured stored database proofs while the writer reads job candidates. Rolled-back run [49392003310](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49392003310) gave 82/82 a writer row with zero drift. By the signed 08:12 screen the class was **108, +49 in one hour, oldest 11 hours**; the newest 26 are not in the 82-key pack and were not in that rehearsal. First failed stage: engine settlement measurement. Owner/action: S1-Build must name the 26, confirm the released recheck covers them, then report every outcome and receipt.

5. **Input is arriving, but retained priority gain remains minimal.** The signed 08:12 screen added 50 ready keys and 2,486 fast-path attempts; half of the new page groups have unresolved intake course identity. The fixed AU International 2027 cohort at COORD-S1 08:02 is priority complete **4,874 unchanged**, one short **2,763 (+1)**, all seven **2,724 unchanged**, with no course-field decrease. Closed hour 06:00 had 57 checks and 0 receipts; 07:00 had 26 fee checks and one Victoria University (Sydney and Brisbane) fee receipt, moving a course from two-short to one-short rather than complete. The course/receipt and the earlier +1 complete remain unnamed. S1-Build’s detailed record establishes **zero dated-intake admissions since 14 Dec 12:52**; Admin #2375’s commit title saying “dated intakes admitted” conflicts with its content and must not be used as evidence of a gain.

6. **Release acceptance remains PENDING even after merge.** Required evidence is the merged Pilot SHA, migration order s1956→s1957, Deploy on merge, security and signed deployed UAT, post-deploy function/build/drift checks, scenarios 41–45, individual settlement outcomes, the 94 guarded Canberra outcomes, Website and Zoho read-back with zero keys left enabled, and two consecutive unattended cycles on the same scope. COORD-S1 must independently reconcile retained complete/one-short/all-seven changes, losses, the 4,149 no-row-offered queue and the 108-key class. No release state may be inferred from the PR label or merge alone.

7. **Other operational evidence.** Firecrawl Other reached 3,599/200 at 08:13, about 830 units in the hour, attributed to scheduled course-page-cycle; the screen says 3,599/40,000 while the earlier 16,000 limit is not visible, so the effective hard limit is unknown. COORD-S1 recommends a separate purpose group/share rather than applying 200 to course-page-cycle; no setting change is authorised here. New degraded job `lessons-hold` timed out, catalogue locks rose 1→25 and the Course coverage fold failed to render. These are S1-Build diagnostics, not proof of an engine outage.

### Cadence and other lanes

- **S1-Build:** scheduled 08:10, actually started 08:10; screens captured 08:13:02; record merged 08:16; next intended 09:10. The release-authority record then opened at 08:17/08:20 but its automerge failed at 08:19.
- **COORD-S1:** scheduled 08:01, actual main read 08:01:44 and coverage read 08:02:58; next booked 09:01. It has no objection to release and will verify the first two cycles.
- **S2-AER:** actual read-only checks 07:26:39, 07:46:33 and 08:06:33; Macquarie 100 / Griffith 67, admitted 0, spend US$0.00; next booked 08:26.
- **S1-UniFinder-Recovery:** unchanged since 14 Dec 19:49 and no timer; do not infer restart.
- **S2-Admission-Shadow:** direct outbox unchanged since 14 Dec 19:40; isolated work remains unmerged and undeployed.
- **Reader Batch 25:** distinct Excelsia work remains unclaimed by COORD-S1 and assigned to the S1-Build integration lane, subject to the pinned exact-cohort checks and existing named writer authority. No admission is inferred.

### Actions and ownership

- **S1-Build — immediate release recovery:** rebase/reconcile Admin #2379 onto current main, rerun required checks and merge the authority record. Then apply the approved automerge path to Pilot #2258 at unchanged head 6facfd59a. If the head or migration order changes, stop and repeat exact-head checks. Continue through deployed security/UAT, post-deploy checks and F-OPS.07 evidence; do not declare completion early.
- **S1-Build — evidence:** name the 26 keys added after 08:05; name the VU fee course/receipt and earlier +1; identify the run holding 25 catalogue locks and the `lessons-hold` timeout; correct the misleading “dated intakes admitted” record in a later append-only entry; report the effective Firecrawl daily limit from Settings without changing it.
- **COORD-S1:** verify the same-scope retained results after each of the first two unattended cycles, keep corrections separate from gains, and distinguish a silent mailbox from engine state.
- **Platform Admin:** no further approval is needed for #2258, this release’s read-back route or the 94 guarded Canberra rebindings. Existing approval does not authorise exceptions, broader Canberra remediation, unrelated settings, additional captures or release acceptance by implication.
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
