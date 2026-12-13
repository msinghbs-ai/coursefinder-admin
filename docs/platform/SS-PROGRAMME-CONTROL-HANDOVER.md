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
**Last material update** · 14 Dec 2026, 03:14 AEDT · [Admin evidence commit](https://github.com/msinghbs-ai/coursefinder-admin/commit/4306ee910cbc917b72f8d4d231e71a13fdba5e26) · [COORD-S1 03:01 return](https://github.com/msinghbs-ai/coursefinder-admin/blob/69363ea4c84fb54cb22a3bfa2a3a441625a27036/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 03:14 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/4306ee910cbc917b72f8d4d231e71a13fdba5e26/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [Pilot snapshot](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/eba0fb9565b12721c73c08f9dfc5a026a3166f1a/snapshots/20261213-1612-run60). Review newer merged entries and open PRs before acting.

**What changed since the previous checkpoint.** The authenticated 03:01 AU International 2027 Priority 3 screen recorded the first retained overnight gains: five University of Canberra 2027 tuition admissions, taking tuition 6,225→6,230, complete 4,868→4,873 and one short 2,766→2,761, with links and dated starts unchanged and no aggregate loss. S1-Build independently identified five fast-path fee admissions at about 02:38 and retained tuition +5 in the 02:55 completeness snapshot. Exact receipt commit times and authenticated Website/Zoho readback are not recorded. This is the first unattended productive cycle since s1947, not release acceptance. Firecrawl “Other” worsened from 223/200 to **472/200** in about an hour, with three refusals and 52 units in the last 15 minutes: the guard is failing and the consumer remains unknown.

**First action.** S1-Build's next requested run is 04:10: name the Firecrawl consumer and smallest containment authority request; verify Website v3 and Zoho v3 readback for the five Canberra courses; and give the new stuck deterministic reader's first failed stage and one safe example. No capture, retry, limit change, production mutation or engine approval is granted. COORD-S1's next requested check is 03:21 and must look for a second unattended productive cycle while keeping corrections and repeat holds separate. Reader Batches 13–15 remain unclaimed because no UniFinder lane is active.

| Subject | Latest verified position | Owner and next evidence |
|---|---|---|
| Programme Control | This 03:17 pass read main through Admin #2111, all required S1 records, open Admin/Pilot PRs, Pilot #2244 and the unchanged reader branch at Batch 15. The concurrent S1-Build PR merged before this update. | Re-read main and open PRs before the next write. Keep the morning close separate. |
| COORD-S1 cadence | Requested at 01/21/41. The 02:21 check ran on time; 03:01 ran on time and posted at 03:05. Next requested 03:21. | COORD-S1 keeps every substantive return in its own outbox. |
| S1-Build cadence | Requested hourly at minute 10. Runs actually started at 22:10 through 03:10:44; the sixth captured screens at 03:12:54 and posted at 03:14. No hourly run was missed. Next requested 04:10. | Keep requested and achieved cadence separate. |
| AU priority stock | At 03:01: 12,065 courses; links **9,094 (0)**; tuition **6,230 (+5)**; dated starts **6,412 (0)**; **4,873 complete (+5)**; **2,761 one short (−5)** from the 22:01 opening. No aggregate loss. | COORD-S1 maintains the same AU International all-provider 2027 Priority 3 scope. |
| Productive closed hour | 02:00–03:00: 270 checks, five receipts and five admissions, all Canberra tuition. The Canberra row moved tuition 66→71, complete 64→69 and one short 40→35. Each fee completed one course. Intakes wrote zero; 22 additional fee checks were repeated holds. | Separate retained admissions from corrections, repeats and holds. |
| Writer and receipt identity | Diagnostics classify the five as fee **fast path**, not bulk, at about 02:38. Exact commit time and the narrower writer route are not recorded. Retained tuition +5 is independently visible at 02:55. | S1-Build preserves exact lineage if the existing trace exposes it; never credit a later/equal row without receipt identity. |
| s1947 acceptance | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) remains merged and deployed. Visibility PASS. One unattended productive cycle is now confirmed; restart survival, a second productive cycle, exact commit latency and authenticated Website/Zoho readback remain PENDING. | COORD-S1 independently verifies the next cycle; S1-Build supplies consumer evidence. |
| Consumer parity | The authenticated Website and Zoho source says “Not recorded” for the five Canberra fees. No consumer regression is confirmed, but parity is unknown. | S1-Build uses existing authenticated reports only; no SQL. |
| Firecrawl guard failure | At 03:03 “Other” was **472/200**, +249 in about an hour, with three refused and 52 units in the last 15 minutes. Refusals do not stop calls. Every other group shows zero; the similarly tagged discovery queue remains dated 3 Dec, so attribution is unknown. | S1-Build names the consumer and requests the minimum containment authority. Preserve the run59/run60 reproduction. |
| Fee repeat and READY items | Layer 4-held fee items were rechecked again at 03:08: sixth hour, same retry-condition defect. The separate 42 READY fees are undecided after five hours. | S1-Build retains the existing reproduction; morning named approval remains required before code. |
| Largest eligible/shared block | Intakes no-row-offered **844**, +56 in the hour, oldest about three days. Eligible proof passes, offer fails, then no receipt, gain or consumer check. Proof-not-ready-after-retries is 220. | S1-Build owns the shared offer fault and safe Southern Cross reproduction. |
| University configuration backlog | Calendar required **424** (+79); international view unproved **343**; binding missing 379; target year unproved 184 intakes/61 fees; bulk fee equivalence 660 and English equivalence 5,056. No UniFinder lane is active. | COORD-S1 records the work unclaimed and seeks a confirmed owner. Silence is not an outage. |
| New reader failure | “Deterministic fee, intake and deadline reader: failing is stuck”; 6 of 11 attempts failed in the last 60 minutes. | S1-Build provides the first failed stage, one safe example and existing recovery owner. |
| Performance | Five receipts exist, but proof-to-commit p50/p95 remain unknown with matched **n=0** because commit time is not recorded. | Do not substitute approximate 02:38 receipt time for exact latency. |
| Monitoring and health | Timeout N5ZNUE persisted for a sixth check; Queues & yield remained HTTP 500, validator-batch timed out and 410 tasks were still not moving. Course coverage rendered. | S1-Build owns residual monitoring; visibility is partial. |
| Reader work | Batches 13–15 are recorded unclaimed behind calendar, binding and audience blocks. Batch 15's four deadline rows were not run. No new reader draft appeared. | Do not duplicate drafting or infer a restart. |
| Losses and miscredit | No same-scope loss, wrong receipt or consumer regression is confirmed. The five Canberra gains are reported and independently retained, but consumer publication remains unknown. | Keep release acceptance open. |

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
