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
**Last material update** · 14 Dec 2026, 01:14 AEDT · [Admin evidence commit](https://github.com/msinghbs-ai/coursefinder-admin/commit/1e401be65a9057e6087d933ca542609737160865) · [COORD-S1 01:01 record](https://github.com/msinghbs-ai/coursefinder-admin/commit/07717a63da9e9bf6bf2f3486f34d8289eda5c85d) · [S1-Build 01:14 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/1e401be65a9057e6087d933ca542609737160865/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [reader Batch 14](https://github.com/msinghbs-ai/coursefinder-admin/tree/348a0cb6a6e51e2093205ef81721c0eb5f225a57/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-14). Review newer merged entries and open PRs before acting.

**What changed since the previous checkpoint.** COORD-S1's authenticated 01:01 AU International 2027 Priority 3 screen again showed 4,868 complete and 2,766 one short, with links 9,094, tuition 6,225 and dated intakes 6,412 all unchanged from the 22:01 opening. The closed 00:00–01:00 hour produced 87 checks, 0 receipts and 0 admissions, the third consecutive zero-admission hour. S1-Build's actual 01:10 run showed the engine still classifying inflow, but no-row-offered intakes grew to 784 and the 32 Layer 4-held fee items were rechecked for a fourth hour. The Course coverage card and Queues & yield remained unavailable in S1-Build's capture for a fourth hour, although COORD-S1's filtered view rendered at 01:01: intermittent monitoring failure, not a total engine outage. Firecrawl “Other” used 130 of 200 daily units by 01:01 with one refusal; the initiating job is unknown.

**First action.** COORD-S1's next requested check is 01:21. It must return future operational results through its own GitHub mailbox: its 00:21 and 01:01 reports were committed only to the P0 register, leaving the COORD outbox stale. It must also name a UniFinder owner for the two new safe existing-route handoffs: Sydney dead-link re-find dry-runs and the verified UniSQ deadline. S1-Build's next requested run is 02:10: attribute the 130 Firecrawl units, confirm the guard, recheck monitoring availability and give the 42 READY fees a terminal classification. No reader rule, live re-point, deadline write, engine change or Pilot approval is granted by this checkpoint.

| Subject | Latest verified position | Owner and next evidence |
|---|---|---|
| Programme Control | This 01:18 pass read main through Admin #2103, all S1 records, open Admin/Pilot PRs, Pilot #2244 and reader Batches 13–14. No open PR existed at the pre-write check. | Re-read main and open PRs before the next write. Keep the morning close separate. |
| COORD-S1 cadence | Requested at 01/21/41. A 00:21 comparable result rendered; the 00:41 first refresh failed; 01:01 rendered on a retry. The next requested check is 01:21. The 00:21 and 01:01 results were written to the P0 register, not the required COORD outbox. | COORD-S1 records actual check time and result in its own outbox under PC-OD3-20261213-09/-10/-11. Do not rewrite the existing P0 history. |
| S1-Build cadence | Requested hourly at minute 10. Runs actually started at 22:10, 23:10, 00:10 and 01:10:40; the fourth captured screens at 01:12:44 and posted at 01:14. No hourly run was missed. Next requested 02:10. | Keep requested and achieved cadence separate. |
| AU priority stock | At 01:01: 12,065 courses; links **9,094**; tuition **6,225**; dated intakes **6,412**; **4,868 complete**; **2,766 one short**. Every value is net 0 from opening and no aggregate loss is reported. | COORD-S1 keeps AU, International, all providers, 2027, Priority 3 comparable. Seven-field and 2026 fees stay separate. |
| Closed-hour delivery | 00:00–01:00: 87 checks, 0 receipts and 0 admissions. Sixty-four of 66 intake checks were already filled; the 21 fee checks were the held repeat items. This is the third consecutive hour with no admission. | S1-Build separates no-ops and legitimate holds from the eligible offer failures. |
| s1947 release acceptance | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains merged and deployed. Diagnostic visibility is independently PASS, but restart survival, admission improvement, authenticated Website/Zoho parity and two productive unattended cycles remain PENDING. | S1-Build supplies retained before/after gains and regression retests; COORD-S1 independently verifies. |
| Engine activity versus stall | At 01:10 about 45 intake items were claimed and held as international-view-unproved. Already-filled intakes reached 1,361. This is classification activity, not an engine stall, and it produced no retained gain. | University audience configuration goes to UniFinder via COORD-S1. |
| Fee repeat and READY items | The 32 native fee-row conflict/key-missing items were rechecked again at 01:11–01:12 despite their Layer 4 retry condition: fourth hour, same generic engine defect. The separate 42 READY fees are undecided after three hours; 10 READY English items are two days old. | S1-Build keeps the generic reproduction and requests named Pilot approval before code. Terminal classification remains required. |
| Largest eligible/shared block | Intakes no-row-offered **784**, +35 since 00:13, oldest about three days. Eligible proof passes, the sibling takes the offer, then there is no receipt, gain or consumer check. | S1-Build owns the shared offer fault and cause split. Southern Cross 110587H/111196D remains the safe reproduction. |
| University configuration backlog | Binding missing 379; approved calendar required 345; international view unproved 262; Rule B period not in quote 53; bulk fee equivalence not clean 547. UniFinder's own outbox remains silent since 22:39. | COORD-S1 secures confirmed UniFinder ownership. Silence is not proof of a lane or engine outage. |
| Performance and receipts | Proof-to-commit p50/p95 remain unknown with matched **n=0** because the closed hour had no receipt and commit time is absent. Bulk receipts have not advanced since 13 Dec 20:45. | Report latency and credit only from exact matched receipts. |
| Monitoring and health | Timeout NAN2PV affected Coverage, Queues & yield and Scheduled jobs; Course coverage again showed “Refresh incomplete”, Queues & yield remained HTTP 500 and validator-batch failed at 00:52. Ten running plus 400 queued tasks were still not moving for an hour. | S1-Build owns restoration through existing telemetry. COORD's 01:01 success proves intermittency only. |
| Spend telemetry | At 01:01 Firecrawl “Other” was **130/200** daily units, one refused, 26 used in the last 15 minutes. The job identity is not shown. AI spend was US$0.00. | S1-Build identifies the job and confirms the existing guard; no new capture or spend authority. |
| Reader Batch 13 | [Batch 13](https://github.com/msinghbs-ai/coursefinder-admin/tree/dfaf7fcf4951f74a67565637004e496af00726d0/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-13) supports no rule. Sydney 036741K and 108335B each have one uniquely proving active page replacing a dead honours0 binding, with current 2027 proof and zero locks/Layer 4/receipts. | A confirmed UniFinder owner may run the existing re-find read-only dry-run only. No preference rule or live apply. |
| Reader Batch 14 | [Batch 14](https://github.com/msinghbs-ai/coursefinder-admin/tree/348a0cb6a6e51e2093205ef81721c0eb5f225a57/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-14) verifies UniSQ 089812F's 14 Sep 2026 deadline for its 18 Jan 2027 Block 1 intake through the existing D74 route. Evidence SHA-256 87531dab…a01dd; mapping v9; zero locks, updates, Layer 4, receipts or existing deadline. QUT English remains a negative control: 71/71 candidates incomplete. | COORD-S1 names an owner to recheck pins and use only the existing governed deadline route. No configuration delta. |
| Consumers and losses | No same-scope AU priority loss, wrong receipt or consumer regression is confirmed. Authenticated Website/Zoho parity remains unknown. | Keep incomparable all-country and scholarship trends separate. |

**Control boundary.** Preserve the maintenance hold and pause on university-evidence-steps. No SQL, RPC, per-university probe, source re-read, capture, production/configuration write, new schedule or implied Pilot approval in Programme Control. Missing, stale, restricted or incomparable evidence is unknown, never zero.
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
