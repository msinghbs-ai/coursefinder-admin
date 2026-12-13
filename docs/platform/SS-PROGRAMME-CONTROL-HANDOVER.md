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
**Last material update** · 14 Dec 2026, 00:14 AEDT · [Admin evidence commit](https://github.com/msinghbs-ai/coursefinder-admin/commit/d6fc8dd75fb112393272fbaa0e0a71ba7d3289d5) · [COORD-S1 00:01 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/76312e093010355c80bf82fc06832cb0743d61a3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 00:14 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/d6fc8dd75fb112393272fbaa0e0a71ba7d3289d5/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [UniFinder qualification record](https://github.com/msinghbs-ai/coursefinder-admin/blob/98f58b6874d30ce255b989853831857bfdafedff/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md). Review newer merged entries and open PRs before acting.

**What changed since the previous checkpoint.** COORD-S1's 00:01 comparable AU priority screen remained 4,868 complete and 2,766 one short. The closed 23:00–00:00 hour then recorded 247 checks, 0 receipts and 0 admissions, the second consecutive zero-admission hour. S1-Build's actual 00:10 run classified the 23:12 intake inflow, but the database timeout worsened on its third hourly observation: at 00:13 the Course coverage card itself returned “Refresh incomplete”, so that run's 61-provider coverage and hourly table are unknown. The repeated UNSW trial checks now have a first failed stage: 32 fee items are held at the native fee-row writer check, yet the engine rechecks them without the stated Layer 4 retry condition. The separate 42 READY fee items remain undecided after two hours.

**First action.** COORD-S1's next requested check is 00:21; use the authenticated AU International, all-provider, 2027 Priority 3 screen if it still renders and keep the [21:59:41 opening](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) as the like-for-like 45-university/eight-college baseline. S1-Build's next requested run is 01:10: verify whether Course coverage recovered, give the 42 READY fees a terminal classification and preserve the writer-hold recheck as a minimal generic reproduction. No engine change is approved by this checkpoint. UniFinder's silent mailbox means the calendar and binding work is unclaimed, not that an engine or lane outage is proved.

| Subject | Latest verified position | Owner and next evidence |
|---|---|---|
| Programme Control | This 00:16 pass read main through Admin #2099, all four S1 outboxes, open records PRs, Pilot #2244 and the unchanged reader branch. The 00:14 S1-Build PR was allowed to merge before this update. | Re-read main and open PRs before the next write. Keep the separate morning close task intact. |
| COORD-S1 cadence | Requested at 01/21/41. Timestamped evidence exists for 22:01, 22:21, 22:41, 23:01, 23:21 and 00:01. No 23:41 result is posted, so that execution is unknown; a silent mailbox is not an engine outage. Next requested 00:21. | COORD-S1 reports actual run time, comparable AU stock, losses and the next booking. |
| S1-Build cadence | Requested hourly at minute 10. Runs actually started at 22:10, 23:10 and 00:10; the third captured screens at 00:13 and posted at 00:14. No hourly run was missed. Minute 30/50 remain unsupported by the scheduler's one-hour minimum. Next requested 01:10. | Keep requested and achieved cadence separate. |
| AU priority stock | Opening 21:59:41, COORD-S1 23:01, 23:21 and 00:01 all show 12,065 courses, **4,868 complete** and **2,766 one short**. No aggregate decrease is reported. Per-field link, tuition and start-date stock was not published after opening, so net field deltas are unknown. | COORD-S1 keeps AU, International, all providers, 2027, Priority 3 comparable. Seven-field fees and 2026 fees stay separate. |
| Closed-hour delivery | 23:00–00:00: 247 checks, 0 receipts and 0 admissions. Intakes: 178 already filled, 25 evidence, 12 binding, 11 calendar; fees: 21 conflicts, all proof held. Across the two closed zero-admission hours there were 768 check events, not 768 distinct eligible course-fields. | S1-Build distinguishes repeats/no-ops, legitimate holds and genuinely eligible failures. |
| s1947 release acceptance | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains merged and deployed. Signed-in diagnostic visibility is PASS. Restart survival, comparable admission improvement, authenticated Website/Zoho parity and two unattended productive cycles remain PENDING. The shared-page regression still fails at offer; UQ receipt attribution remains correctly uncredited without exact lineage. | S1-Build supplies retained before/after gains and previous-failure retests; COORD-S1 independently verifies. Deployed is not accepted. |
| 23:12 inflow outcome | By 00:13 the 185 READY intakes were no longer listed, unresolved identities fell 1,185→1,016 and “already filled” rose to 1,314. Binding missing rose 351→379. This proves classification activity and is not an engine stall. It does not prove a retained gain. | S1-Build reports terminal outcomes; UniFinder owns university configuration classes through COORD-S1. |
| Fee-trial repeat defect | The first 50 attempts show 32 fee items held at NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING; the writer is the first failed stage and the declared retry condition is a Layer 4 decision. The same keys were updated again 23:47–00:10, so the recheck ignores its own retry condition. The separate 42 READY fees are still undecided, oldest two hours. | S1-Build preserves a minimal generic reproduction and requests named Pilot approval before any engine branch. Layer 4 ownership and whether tasks exist remain unknown. |
| Largest established blocks | Intakes NO_ROW_OFFERED **749**, oldest about three days; approved calendar required **345**; binding missing **379**, oldest four hours; proof not ready **220**. New visible classes: international view unproved 213, Rule B period not in quote 53 and bulk fee equivalence not clean 509. | Shared offer fault: S1-Build. University calendar, binding, period and equivalence configuration: UniFinder via COORD-S1. No unclaimed university defaults to S1-Build. |
| Safe shared-fault example | Southern Cross 110587H has eligible proof, but the sibling 111196D takes the offer; no receipt, retained gain or consumer check follows. The first failed stage is course identity/offer. | S1-Build retains this minimal reproduction; the correction still needs named approval. |
| Performance and trace | Proof-to-commit p50/p95 remain unknown with matched **n=0** because the closed hour had no receipt and commit time is not recorded. The earlier five-run post-release runtime sample (p50 956 ms, p95 2.4 s) is not proof-to-commit latency. | Report latency only from exact matched receipts. |
| Monitoring and health | At 00:13 timeout YB2CHX affected Coverage, Queues & yield and Scheduled jobs for a third hourly check; Course coverage failed to render, Queues & yield remained HTTP 500, and validator-batch timed out at 23:52. Ten running plus 400 queued tasks were still not moving for an hour. A listed management query and one catalogue lock may be related, but causation is not established. | S1-Build owns restoration and diagnosis through existing telemetry. Missing 61-provider coverage, yield and stale queue panels stay unknown. |
| UniFinder | Last post remains 22:39. UNSW fees v23 is qualified but inactive; its 2026 controls do not create a 2027 gain. The 345 calendar block routed at 23:05 and binding block now 379 remain unclaimed. | COORD-S1 secures a confirmed owner. Do not infer restart, create a timer or repeat the already-posted request. |
| Reader review | The dedicated branch remains at batch 12, commit [eebe4f519c91](https://github.com/msinghbs-ai/coursefinder-admin/commit/eebe4f519c91ed6c5ba3be1f5cc370a147f6f730). No new distinct reader draft was available. | Review only a new distinct draft; do not duplicate the separate reader task. |
| Consumers and losses | No same-scope AU priority loss, wrong receipt or consumer regression is confirmed. The all-country completeness trend showed fee-year tuition +68 at 23:52, but it is incomparable with AU International 2027. A scholarship 7-day percentage fall is also incomparable without its denominator history. Authenticated Website/Zoho parity remains unknown. | Keep incomparable screens separate and route only confirmed losses. |

**Control boundary.** Preserve the maintenance hold and pause on university-evidence-steps. No SQL, RPC, per-university probe, capture, production/configuration write, new schedule or implied Pilot approval in Programme Control. Missing, stale, restricted or incomparable evidence is unknown, never zero.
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
