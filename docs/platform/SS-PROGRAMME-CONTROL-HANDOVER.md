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
**Last material update** · 14 Dec 2026, 02:15 AEDT · [Admin evidence commit](https://github.com/msinghbs-ai/coursefinder-admin/commit/bcd00c215d0f4a39510ee09083d2dc355f4b3605) · [COORD-S1 02:01 return](https://github.com/msinghbs-ai/coursefinder-admin/blob/e540db0f6a9cecf63a731cda27a754b9346a094b/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 02:15 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/bcd00c215d0f4a39510ee09083d2dc355f4b3605/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [reader Batch 15](https://github.com/msinghbs-ai/coursefinder-admin/tree/40c9ee00aac7eb9f3c9eeffb11ee0f5aefc18d8c/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-15). Review newer merged entries and open PRs before acting.

**What changed since the previous checkpoint.** COORD-S1 corrected its mailbox route and posted the 01:41 and 02:01 returns in its own outbox. The authenticated 02:01 AU International 2027 Priority 3 screen remained unchanged at 4,868 complete and 2,766 one short, with links 9,094, tuition 6,225 and dated starts 6,412. The closed 01:00–02:00 hour recorded 97 checks, 0 receipts and 0 admissions, the fourth consecutive zero-admission hour. S1-Build's actual 02:10 run showed the Course coverage card recovering at 02:12, but the timeout banner and Queues & yield HTTP 500 persisted. Firecrawl “Other” reached **223/200** daily units with two refusals: the guard did not hold at its configured limit and the consumer remains unknown. No-row-offered intakes rose to 788; 42 READY fees are still undecided after four hours and Layer 4-held fee items were rechecked for a fifth hour.

**First action.** S1-Build's next requested run is 03:10: identify the Firecrawl consumer, report any additional units/refusals and establish whether containment or a guard correction requires new authority; no capture, retry or limit increase is authorised. COORD-S1's next requested check is 02:21 and now returns through the correct outbox. It must record reader Batch 15's four verified deadline rows as unclaimed and seek a confirmed UniFinder owner; do not run them while no lane is active. The earlier Sydney/UniSQ handoffs remain unclaimed behind the 345 calendar and 379 binding blocks.

| Subject | Latest verified position | Owner and next evidence |
|---|---|---|
| Programme Control | This 02:16 pass read main through Admin #2107, all required S1 records, open Admin/Pilot PRs, Pilot #2244 and reader Batch 15. No open PR existed at the pre-write check. | Re-read main and open PRs before the next write. Keep the morning close separate. |
| COORD-S1 cadence | Requested at 01/21/41. The 01:41 check ran on time; 02:01 ran on time and posted at 02:05. Next requested 02:21. Mailbox routing correction is accepted and implemented. | COORD-S1 keeps every substantive return in its own outbox. |
| S1-Build cadence | Requested hourly at minute 10. Runs actually started at 22:10, 23:10, 00:10, 01:10 and 02:10:49; the fifth captured screens at 02:12:48 and posted at 02:15. No hourly run was missed. Next requested 03:10. | Keep requested and achieved cadence separate. |
| AU priority stock | At 02:01: 12,065 courses; links **9,094**; tuition **6,225**; dated starts **6,412**; **4,868 complete**; **2,766 one short**. Every value is net 0 from opening and no aggregate loss is reported. | COORD-S1 keeps AU, International, all providers, 2027, Priority 3 comparable. Seven-field and 2026 fees stay separate. |
| Closed-hour delivery | 01:00–02:00: 97 checks, 0 receipts and 0 admissions. Intakes: 55 evidence holds and 20 already filled; fees: 22 repeated conflicts. This is the fourth consecutive hour with no admission. | S1-Build separates no-ops and legitimate holds from eligible offer failures. |
| s1947 release acceptance | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains merged and deployed. Diagnostic visibility is PASS, but restart survival, comparable improvement, authenticated Website/Zoho parity and two productive unattended cycles remain PENDING. | The recovered card is monitoring recovery, not release acceptance. |
| Engine activity versus stall | The 02:04 inflow was claimed and classified as international-view-unproved. Already-filled intakes reached 1,381. This is activity, not a stall, and produced no retained gain. | University audience configuration goes to UniFinder via COORD-S1. |
| Fee repeat and READY items | Layer 4-held fee items were rechecked again 02:05–02:12 despite their decision retry condition: fifth hour, same generic defect. The separate 42 READY fees are undecided after four hours; ten READY English items remain open. | S1-Build retains the reproduction and requests named Pilot approval before code. Terminal classification remains required. |
| Largest eligible/shared block | Intakes no-row-offered **788**, +4 in the hour, oldest about three days. Eligible proof passes, a sibling takes the offer, and no receipt, gain or consumer check follows. | S1-Build owns the shared offer fault. Southern Cross 110587H/111196D remains the safe example. |
| University configuration backlog | Binding missing 379; calendar required 345; international view unproved 300; bulk fee equivalence not clean 552; bulk English equivalence not clean 4,978. S1-UniFinder-Recovery remains silent since 22:39. | COORD-S1 records work unclaimed and seeks a confirmed owner. Silence is not an outage. |
| Performance and receipts | Proof-to-commit p50/p95 remain unknown with matched **n=0** because there was no receipt and commit time is absent. Bulk receipts have not advanced since 13 Dec 20:45. | Report latency and credit only from exact matched receipts. |
| Monitoring and health | Course coverage rendered at 02:12 for the first time since 23:15. Timeout ST53F2 still affected Coverage, Queues & yield and Scheduled jobs; Queues & yield remained HTTP 500. Ten running plus 400 queued tasks were still not moving. | S1-Build owns the residual monitoring fault; recovery is partial. |
| Firecrawl control | At 02:01 “Other” showed **223/200**, two refused and two units in the last 15 minutes. Refusals began but did not stop all calls. “Discover course pages” shares the budget tag but was last finished 3 Dec, so attribution is unproved. | S1-Build identifies the actual consumer and reports containment. No new capture or spend authority. |
| Earlier reader handoffs | COORD-S1 recorded Sydney 036741K/108335B and UniSQ 089812F unclaimed because no UniFinder is active. Nothing ran. | Queue behind the larger calendar/binding blocks; preserve read-only/existing-route boundaries. |
| Reader Batch 15 | [Batch 15](https://github.com/msinghbs-ai/coursefinder-admin/tree/40c9ee00aac7eb9f3c9eeffb11ee0f5aefc18d8c/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-15) adds four existing D74 deadline routes: NIDA 113112H, 083699F, 113111J and UniSC 110838E. Every row is CRICOS-bound, international, current-hash, active-2027-intake and has zero locks, updates, Layer 4, receipts or existing deadline. No rule or live write occurred. | COORD-S1 names a UniFinder owner to recheck pins and use only the existing governed route. |
| Batch 15 negatives | NIDA: one already filled and one binding-missing row; UniSC: two already filled; two changed UNSW pages produced no field value; Newcastle already has an exact passing receipt. | Preserve holds and do not infer from page-wide years or duplicate the receipt. |
| Consumers and losses | No same-scope AU priority loss, wrong receipt or consumer regression is confirmed. Authenticated Website/Zoho parity remains unknown. | Keep incomparable trends separate. |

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
