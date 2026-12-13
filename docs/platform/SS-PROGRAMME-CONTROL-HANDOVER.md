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
**Last material update** · 14 Dec 2026, 04:36 AEDT · [PC signed-in findings](globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [COORD-S1 04:01](https://github.com/msinghbs-ai/coursefinder-admin/blob/b5d126a2c6771219dde3eaee956fa901ccf5ae31/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 04:20](https://github.com/msinghbs-ai/coursefinder-admin/blob/3488dc1d8a3a03e8a6301d526b955daf6a6c2187/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [Pilot run 61](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/a1fc67d95d34a102764f7e0c2b2e61acae019d13/snapshots/20261213-1712-run61/04-coverage.png) · [Batch 16](https://github.com/msinghbs-ai/coursefinder-admin/blob/3c248bd72234d77848c52704bcc683b93be06308/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-16/config-deltas.json) · [Earlier actions](https://github.com/msinghbs-ai/coursefinder-admin/blob/34d6af99292910a6683bc523d4d8850c1d073de0/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md). Read newer returns and outstanding PRs before acting.

**Change since 04:24.** Programme Control independently read signed-in diagnostics at 04:32 and trace `ar:7466` at 04:33. The intake failure is now identified. Curtin 095949E passed proof and matched the course, then the replacement rolled back at 03:44. The cause remains open. Firecrawl Other rose another 95 to **1,045/200**. The service table cannot attribute calls to jobs. Intake checks with no row offered rose from 896 to 910 and calendar holds from 442 to 599. Course coverage returned “Refresh incomplete”. No retry or provider scan. Current AU stock and losses after 04:02:05 are unknown.

**Next action.** S1-Build to match run 501 to its recorded writer failure and effective mapping, and isolate the Firecrawl caller from existing logs before any D52 request. COORD-S1 to reconcile the intake check missing from the published breakdown and report the next comparable AU reading. Confirm a UniFinder owner through COORD-S1. Keep the last available morning export separate, near 07:01 and by 07:29 AEDT, both Filled views for the same 53 providers. No simulated close.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [21:59:41 opening](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) independently summed to 12,065 courses across 45 universities and eight university colleges. COORD-S1 at 04:02:05 reported links **9,094 (0)**, tuition **6,230 (+5)**, dated starts **6,412 (0)**, complete **4,873 (+5)** and one short **2,761 (−5)**. Unchanged from 03:02:16. No aggregate decrease then. Opening All 7 fees 6,226 vs priority tuition 6,225. Current group splits and individual losses unknown. |
| Closed hours | 02:00–03:00 had five Canberra tuition receipts and five completions from 270 checks, fast path about 02:38. 03:00–04:00 had **538 checks, 0 admissions** independently visible on run 61. COORD-S1 reported 0 receipts. 22 fee checks repeated Layer 4 holds. Of 516 intake checks, 260 filled, 187 evidence, 54 calendar and 14 binding sum to 515. Leave the other reason unknown until linked. Do not count checks or corrections as gains. |
| Writer trace | [Admission diagnostics](https://coursefinder-pilot.techm.workers.dev/#coverage), release `20261217030000`. Curtin 095949E fast intake 2027, reader `8932310b5ecc`, proof and queue 03:43, run 501 attempt 1, row 2, same code, proof passed. Decision **03:44** held `SUPERSEDE_ROLLED_BACK`. No change retained or receipt shown. Evidence `298fb9a4bf76` and rules `5a6beb06ad` share Batch 16 prefixes only. No job match, causality, loss or miscredit established. S1-Build owns writer review before any retry. |
| Firecrawl | [Queues & yield](https://coursefinder-pilot.techm.workers.dev/#platform-health?tab=queues) 04:32 showed Other 1,045/200 versus 950/200 at 04:05, four refusals at both points, 29 vs 97 in the respective 15-minute windows. Overall 1,045/40,000. The group control remains unresolved. [Scheduled jobs](https://coursefinder-pilot.techm.workers.dev/#scheduled-jobs) breaks down use by purpose only. The 24-hour on-demand capture count is insufficient to name the caller. A pause was proposed only. No authority to pause Fees on suspicion. |
| Service discrepancy | At 04:33–04:34 the four non-zero [service rows](https://coursefinder-pilot.techm.workers.dev/#scheduled-jobs) totalled 9,435 calls and 8,527 credits over 24 h. [Operations](https://coursefinder-pilot.techm.workers.dev/#layer-2-discovery?tab=operations) at 04:34:31 showed 9,399 and 8,489. Different refresh windows and inclusion rules are possible. Its separate 04:10 university overview showed 0 billed today and a 04:06 notice showed Other 950/200. Do not net, add or substitute these for the group measurement. S1-Build owns attribution. |
| Shared work at 04:32 | Platform diagnostics, outside AU stock. No row offered on 910 fast intake items (+14 since 04:12), oldest three days. Proof passes but no offer reaches the writer. Southern Cross 110587H is the known sibling control. The eligible subset and distinct courses are unknown. 1,183 unresolved identities, 220 proofs unfinished after retries, 42 READY fees (6 h) and 32 fee conflicts held for Layer 4. S1-Build owns classification and the repeat defect. Named approval is still required for code. |
| Configuration | 04:32 intake holds for calendar 599, year 502, binding 421, international view 343. Fee year 61. Last reported bulk equivalence holds at 04:12 were 690 fees and 5,066 English. Keep categories separate. COORD-S1 routes to UniFinder. Recovery last posted 22:39 on 13 Dec with no timer or claim. COORD-S1’s 22:45 reply keeps UNSW v23 qualified only, Bond and Melbourne on hold. No restart confirmed. |
| Readers | Batches 13–15 still unclaimed, including the Sydney dry runs, UniSQ and four Batch 15 deadlines. Batch 16 remains latest. Adelaide English 27 proposed component corrections on existing rows, three already-filled negative controls. No writer ran. The projected 108 component values add no priority completions. Require owner, audience, 2027 edition, full hashes, effective mapping, protections and receipts. Preserve Curtin v31/v28 and Deakin v18/v19 holds. |
| Release | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) merged at `d9a35920ff`, deployment recorded and matching diagnostic release observed. Diagnostic visibility demonstrated. S1-Build reports sibling, genuine hold and idempotency controls passed in rehearsal. F-OPS.07 **PENDING** for comparable eligible improvement, two consecutive productive unattended cycles (one observed), restart retrieval, complete regression evidence including bulk 5272 and later/equal event controls, and authenticated Website/Zoho results for the five fees. Exact commit time and narrower writer identity unavailable. Proof-to-commit p50/p95 unknown, matched n=0. |
| Health | Queues timeout `3WCMU2` observed after run 61's `PWGB6M` and HTTP 500. 410 tasks not moving. 04:25 job snapshot showed validator-batch failed at 04:22 with 96 failures in 24 h. Independent scheduler log 151 + 3 failures at 04:32. Maintenance DRAINING. Work queues' 6/11 alert is dated 3 Dec. Current fleet failure rate, retries and stalled claims unknown. |
| Timing | COORD-S1 confirmed chained :01/:21/:41, last evidenced 04:01, posted 04:05. It named 04:21 next. No result posted for that slot at review. 04:41 is requested only. S1-Build requested :10/:30/:50, confirmed hourly :10 due to the scheduler minimum. Seven runs 22:10 through 04:10:43, screens 04:12:50, posted 04:20. Next owner-declared 05:10. Silence alone cannot establish a missed run or an outage. |

**Control boundary.** Preserve the maintenance hold, paused university-evidence-steps, evidence requirements, protected decisions, budgets and existing assignments. Programme Control uses reports and existing events only. No SQL, RPC, probes, page re-reads, capture, replay, production, Pilot or settings writes, new timers or implied approvals. Missing evidence is unknown.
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
