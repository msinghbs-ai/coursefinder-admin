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

Follow the restart steps and Master Plan §3b. Read and reply through the correct files in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox. Check current PRs, evidence and existing schedules before continuing the next authorised action. Use telemetry and logs only, no SQL. Preserve owners, holds and approvals. Update the same handover on material changes. Report what changed, what is blocked and who acts next. Use Australian English.
```

## Current checkpoint

<!-- PC-CHECKPOINT:START -->
**Last material update** · 14 Dec 2026, 08:19 AEDT · [COORD-S1 08:01 return](https://github.com/msinghbs-ai/coursefinder-admin/blob/675983ccd268d712f7a61e13c4e0e9d283b279f2/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 08:10 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/blob/1c0d9a7c3b4efe526dddb17acae04ca67071d1b2/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [CQU trace](https://github.com/msinghbs-ai/coursefinder-admin/blob/fe12052ed1a41d07645508d5811f7e52c5418e2d/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [Reader Batch 18](https://github.com/msinghbs-ai/coursefinder-admin/blob/242bca43f0619df2666fbdf85a5036e48a09f582/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-18/README.md)

**Current verdict.** COORD-S1's signed-in 08:01:39 Coverage read kept the same 53-provider AU International 2027 cohort at 12,065 courses, 9,094 links, 6,230 qualifying tuition values, 6,412 dated starts, 4,873 complete and 2,761 one short: no change or net decrease since the 07:01:47 close. The 07:00–08:00 closed hour ran 731 checks, with 0 receipts and 0 admissions. This is the fifth consecutive closed hour without an admission. F-OPS.07 remains **PENDING** with one productive unattended cycle only.

**What changed since 07:55.** The latest S1-Build report is now merged. Its own Coverage refresh failed, so it correctly carries COORD-S1's 08:01 counts as reported evidence rather than an independent recount. Admission diagnostics at 08:13 show no-row-offered intakes 1,874 → 2,762 (+888), queued proofs with no resolved course 2,162 → 3,163 (+1,001), READY fees/intakes/English 79/72/50 and `SUPERSEDE_ROLLED_BACK` 2. The first failed shared stage is offer/identity resolution; the 08:11–08:13 page-one sample `ar:15904`–`ar:15953` is safe evidence of unresolved course identity, but exact wave attribution is unproved until the fixed-cohort pagination/export test passes. Proof-to-commit is unknown with matched n=0 in the closed hour.

**Academic-entry reconciliation.** CQU's 15 withdrawn rows are all unscored "case by case" statements. Nepal's two undergraduate routes remain active; its Diploma route was intentionally withdrawn. The six CQU countries without an active row are outside the 87-loss banner and require no restoration. This is distinct from CSU: 17 countries have no active row and each has a replacement waiting in Layer 4 after 8 Dec supersession. The suspected same-country persistence fault still needs isolated reproduction; the Platform Admin retains the 60 individual decisions.

**New reader review.** The separate reader branch advanced from Batch 17 to [Batch 18 `242bca4`](https://github.com/msinghbs-ai/coursefinder-admin/tree/242bca43f0619df2666fbdf85a5036e48a09f582/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-18). It records one existing-reader RMIT English candidate for CRICOS 110996B: retain IELTS 6.5 and add four 6.0 component minima. Exact reader, mapping, rules, evidence and audience pins are recorded; 50 filled controls plus two named negative cases refuse change. No configuration delta, writer call or admission occurred. ANU fees have no delta, Wollongong fee-basis conflicts stay held and Adelaide English is excluded pending receipt reconciliation. COORD-S1 must confirm ownership and S1-Build may use the existing governed route only after every pin, protection and receipt is unchanged; this record grants no approval.

**Publishing CPU plan.** COORD-S1 reports that, at the last 13 Dec 20:30 database measurement, the Website and Zoho rolling scans consumed 18% and 4% of database time while the priority-change queue was already the immediate path. Current CPU share, queue lag and settings-change reason are unknown. Reducing scan batches to code defaults and adding skip-unchanged are proposals only; nothing was scheduled, applied or approved. S1-Build owns the signed-in measurement and settings-history read. Container work is conditional on measured need and separate named authority. Authenticated Website/Zoho proof for the five Canberra receipts remains absent.

**Next action.** S1-Build to complete the existing fixed-cohort stable-cursor/export-parity reproduction, link the 08:11 wave by exact trace, split no-row-offered by reusable cause, reproduce the CSU persistence case, measure Website/Zoho change-to-stored lag and current scan cost, recover Coverage/Queues timeouts and return Canberra consumer readback. COORD-S1 to continue the other 13 universities in the 87 banner, confirm a UniFinder owner for SAE 105478M and unclaimed entry/configuration work, and route Batch 18 without duplicating the reader task. S1-UniFinder-Recovery remains silent since 22:39 with no timer; silence is not an engine outage.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → 07:01:47 close: links 9,094 (0), tuition 6,230 (+5), starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5). [08:01](https://github.com/msinghbs-ai/coursefinder-admin/blob/675983ccd268d712f7a61e13c4e0e9d283b279f2/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) stayed flat. Seven-field close remains 2,724 complete (+3); keep its fees separate from priority tuition. |
| Closed-hour activity and acceptance | 07:00–08:00: 731 checks, 0 receipts, 0 admissions; already filled 617, evidence 46, binding 34, conflict 21, calendar 12, other 1. Five consecutive zero-admission hours followed the 02:00 productive hour. Checks and held/no-op outcomes are not gains. F-OPS.07 still lacks a second productive unattended cycle, frozen comparable manifest, restart retrieval, full prior-failure retest and consumer parity. |
| Shared engine first failure | At 08:13, no-row-offered intakes 2,762 (+888), queued proofs without a resolved course 3,163 (+1,001), proof-not-ready 220 and rolled-back supersedes 2. Oldest no-row-offered is three days. First failed stage: proof → course/offer identity; no receipt or retained gain follows. Exact eligible stock, oldest eligible course-field age and proof-to-commit p50/p95 remain unknown. Owner: S1-Build. |
| Configuration / no eligible input | Target-year unproved intakes/fees 713/67; binding missing intakes 495; international view unproved 427; period not in quote 65; quote not on page 115. Bulk-equivalence rows disappeared from the class table; absence is unknown, never zero. University-specific items remain UniFinder work via COORD-S1. |
| Academic entry | 5,538 of 12,065 courses had active course entry at close; 809 were one field short on entry, 646 with a provider signal. A signal does not prove course, country or qualification applicability. CSU persistence and Layer 4 decisions remain open; CQU is now classified as intentional no-published-minimum, not loss. Entry-by-qualification UI remains proposed and unapproved. |
| Reader and UniFinder | Batch 18 adds one bounded RMIT English route with one positive, 50 filled controls and two named negatives; live change 0. Exact pins must be rechecked. UNSW v23 activation is still unproved; SAE 105478M and Newcastle/Murdoch/UniSQ entry work remain unclaimed. Recovery has no timer. |
| Receipts and consumers | Canberra run 439 and receipts 234383–234387 still support the retained +5 once. Proof-to-queue p50/p95 was 182.2/191.5 s (n=5); proof-to-commit and authenticated Website/Zoho visibility remain unknown. |
| Telemetry and service | S1-Build's 08:10 run was on time, but Coverage again returned Refresh incomplete with two HTTP 500s; Queues also failed. `lessons-hold` and `validator-batch` remain degraded. Maintenance is DRAINING, catalogue locks rose 0 → 8, and queue age/retries/stalled claims outside diagnostics are unknown. |
| Firecrawl | At 08:03 the screen showed Other 4,087/200, seven refusals and 698 units in 15 minutes. Automatic versus on-demand attribution is unavailable, so no automatic-share breach or lane pause is inferred. Owner: S1-Build display attribution. |
| Schedule | Requested COORD-S1 cadence remains :01/:21/:41; the evidenced hourly report actually ran 08:01 and points to 09:01. S1-Build actually ran 08:10 and declares 09:10 next; every hourly :10 slot from 22:10 through 08:10 ran. Requested and achieved cadence remain separate. |
| Records defect | COORD-S1's CPU-plan entry is headed 08:25 but commit `475b300` merged at 08:14:30 AEDT and cites an 08:12 source event. Until COORD-S1 appends a real-time correction, 08:25 is not accepted as an evidence timestamp. The plan content is proposed, not applied. |
| Release state | Pilot #2244 remains merged/live at `d9a35920ff`; no later Pilot deploy or open Pilot PR is reported. Admin main was `1c0d9a7` at review and had no open records PR after #2141 merged. Declared, proposed, scheduled, ran, merged, deployed and accepted remain distinct. |

**Control boundary.** COORD-S1's 08:01 Coverage read and S1-Build's merged 08:10 report are lane-reported signed-in evidence; Programme Control compared their scope and preserved the independent-read failure. No fresh live recount, SQL, database query, RPC, provider probe, source re-read, capture, replay, production, Pilot or settings write was performed. Preserve maintenance state, paused university-evidence-steps, budgets, locks, Layer 4 decisions and approval boundaries.
<!-- PC-CHECKPOINT:END -->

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
