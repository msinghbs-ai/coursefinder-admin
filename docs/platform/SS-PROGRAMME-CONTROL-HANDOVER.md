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
**Last material update** · 14 Dec 2026, 04:24 AEDT · [S1-Build 04:20 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/3488dc1d8a3a03e8a6301d526b955daf6a6c2187/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [COORD-S1 04:01 return](https://github.com/msinghbs-ai/coursefinder-admin/blob/b5d126a2c6771219dde3eaee956fa901ccf5ae31/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [Pilot run61](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/a1fc67d95d34a102764f7e0c2b2e61acae019d13/snapshots/20261213-1712-run61) · [reader Batch 16](https://github.com/msinghbs-ai/coursefinder-admin/tree/3c248bd72234d77848c52704bcc683b93be06308/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-16). Review newer merged entries and open PRs before acting.

**What changed since the previous checkpoint.** The comparable AU International 2027 Priority 3 stock retained the earlier five Canberra tuition gains but the next closed hour was unproductive: 538 checks, zero receipts and zero admissions. F-OPS.07 therefore still has one productive unattended cycle, not the required two. Firecrawl “Other” doubled again from 472/200 to **950/200** in about an hour, with four refusals and 97 units in the last 15 minutes; the consumer remains unidentified. A single intake replacement reached the writer and returned `SUPERSEDE_ROLLED_BACK` at about 03:43; no aggregate loss is visible, so this is a shared writer-stage failure to trace, not a confirmed loss. The apparent deterministic-reader 6/11 failure is corrected to a stale Work queues panel frozen at 3 Dec: current reader state is unknown, not a confirmed new failure or engine outage. Reader Batch 16 adds a distinct, unclaimed Adelaide English correction set: 27 existing overall-only rows have complete four-component replacements through the existing governed route, with no writer invoked.

**First action.** S1-Build must identify the Firecrawl consumer from existing attribution before proposing a narrow D52 pause; it must not pause Fees or any other area merely because it appears likely. Preserve the rolled-back supersede's existing event/receipt/build lineage and reconcile it before the next writer pass; no retry is authorised. COORD-S1 must name a confirmed UniFinder owner before Batch 16 is touched and keep its Curtin inactive-mapping and Deakin dual-active-mapping holds intact. COORD-S1's next requested check is 04:21; S1-Build's is 05:10.

| Subject | Latest verified position | Owner and next evidence |
|---|---|---|
| Programme Control | This 04:24 pass read main through Admin #2115, all required S1 records, the merged s1947 record, current open Admin/Pilot PRs, and reader branch commit `3c248bd7`. No morning close was collected at this early check. | Re-read main and open PRs before the next write. Preserve the separate last-available morning close before 07:29 AEDT. |
| COORD-S1 cadence | Requested at 01/21/41. The 04:01 check ran on time, posted at 04:05 and named 04:21 next. | COORD-S1 keeps every substantive return in its own outbox. |
| S1-Build cadence | Requested hourly at minute 10. Runs actually started at 22:10 through 04:10:43; the seventh captured screens at 04:12:50 and posted at 04:20. No hourly run was missed. Next requested 05:10. | Requested 20-minute cadence remains blocked by the one-hour scheduler minimum; achieved cadence is hourly. |
| AU priority stock | At 04:02:05: 12,065 courses; links **9,094 (0)**; tuition **6,230 (+5)**; dated starts **6,412 (0)**; **4,873 complete (+5)**; **2,761 one short (−5)** from the 22:01 opening. No aggregate loss. | COORD-S1 maintains the same AU International all-provider 2027 Priority 3 scope. |
| Closed-hour activity | 03:00–04:00: **538 checks, 0 receipts, 0 admissions**. Of 516 intake checks, 260 were already filled, 187 evidence holds, 54 calendar and 14 binding; 22 fee checks repeated the Layer 4 hold. | Keep stock gains separate from checks, corrections, repeats and holds. |
| s1947 acceptance | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains merged and deployed at `d9a35920ff`. Visibility PASS; one productive cycle is confirmed, but the following cycle had eligible shared work and no receipts. Restart survival, a second productive cycle, exact commit latency and authenticated consumer readback remain PENDING. | COORD-S1 independently verifies later cycles; S1-Build supplies consumer and trace evidence. |
| Firecrawl guard failure | At 04:05 “Other” was **950/200**, +478 in about an hour, four refused and 97 units in the last 15 minutes. Refusals do not stop calls. Attribution is still unknown; the visible similarly tagged queue is stale. | S1-Build names the exact consumer from existing telemetry, then requests the smallest D52 containment authority. No likelihood-based pause. |
| Shared writer failure | One intake `SUPERSEDE_ROLLED_BACK`, oldest about 29 minutes at the 04:12 screen. First failed stage: replacement writer rollback. All-course intakes remained 14,648 and no scoped decrease is visible. | S1-Build preserves the redacted safe event around 03:43, exact build/receipt identity and retry condition before the next writer pass. No replay authorised. |
| Stale reader alert | The 6/11 deterministic-reader alert and all Work queues rows are dated 3 Dec; zero current attempts are shown. | S1-Build owns stale-panel recovery. Current reader state remains unknown; silence or stale telemetry is not an outage. |
| Consumer parity and receipt identity | Website v3 and Zoho v3 readback for the five Canberra fees is still not recorded; exact commit time and narrower writer route remain unknown. | S1-Build uses existing authenticated evidence only. Do not infer parity or latency. |
| Largest eligible/shared block | Intakes no-row-offered **896** (+52), oldest about three days: eligible proof passes, offer fails, then no receipt, gain or consumer check. Proof-not-ready-after-retries remains 220. | S1-Build owns the offer-stage fault and the existing safe reproduction. |
| University configuration backlog | Latest diagnostics: target-year-unproved intakes **462** (+278) and fees 61; calendar required **442**; binding missing **409**; international view unproved 343; bulk fee equivalence 690 and English equivalence 5,066. These diagnostic counts are not the AU stock scope. No UniFinder lane is active. | COORD-S1 records work unclaimed and seeks confirmed owners. |
| Batch 16 reader handoff | Adelaide job `0a91763f-48fc-418c-ae16-24e138576f87`, reader `8932310b5ecc`, active mapping v19 and active rules produced 27 `ROW_SUPERSEDES` for overall-only English rows; three complete rows returned `FIELD_ALREADY_FILLED`. Zero locks, open locked updates, Layer 4 items or prior same-job receipts are reported. No writer ran and projected new canonical admissions are zero; the gain is 108 explicit component cells. | COORD-S1 names a UniFinder owner, rechecks all pins/hashes/protections/receipts and uses only the existing governed English route within that claimed assignment. Curtin and Deakin holds stand. |
| Performance | The closed hour had no receipt, so proof-to-commit p50/p95 remain unknown with matched **n=0**. | Do not substitute screen or approximate run time for commit latency. |
| Monitoring and health | Timeout ref `PWGB6M` persisted for a seventh check; Queues & yield remained HTTP 500. Validator-batch had 96 failures/24h and timed out; 410 tasks were not moving. Catalogue locks reached zero, but maintenance remained DRAINING. | S1-Build owns residual monitoring; visibility remains partial. |
| Losses and miscredit | No same-scope loss, wrong receipt or consumer regression is confirmed. The single rollback is a watch item. The Canberra +5 remains independently visible but consumer publication is unknown. | Keep release acceptance open. |

**Control boundary.** Preserve the maintenance hold and pause on university-evidence-steps. No SQL, RPC, per-university probe, source re-read, capture, production/configuration write, new schedule, likelihood-based pause or implied Pilot approval in Programme Control. Missing, stale, restricted or incomparable evidence is unknown, never zero.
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
