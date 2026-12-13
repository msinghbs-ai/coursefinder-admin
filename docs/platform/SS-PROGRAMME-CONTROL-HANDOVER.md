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
**Last material update** · 13 Dec 2026, 23:15 AEDT · [Admin source commit](https://github.com/msinghbs-ai/coursefinder-admin/commit/d6300ae9a6682137ed03e420618326714764ee88) · [COORD-S1 outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/a87f8a500bebaf6bb02aeaf166eda939ba3a6f82/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 23:15 evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/d6300ae9a6682137ed03e420618326714764ee88/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [UniFinder qualification record](https://github.com/msinghbs-ai/coursefinder-admin/blob/98f58b6874d30ce255b989853831857bfdafedff/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md). Review newer merged entries and open PRs before acting.

**What changed.** Engine-AdmissionObservability s1947 merged and deployed at 22:32 AEDT. COORD-S1 independently opened the signed-in diagnostics at 23:02 and marked visibility PASS. Admission improvement, restart survival and two unattended productive cycles remain PENDING. The 23:01 comparable AU priority screen still shows 4,868 complete and 2,766 one short, unchanged from the 21:59:41 opening. The closed 22:00–23:00 hour ran 521 checks with 0 write receipts and 0 admissions. S1-Build's second unattended check ran at 23:10 and exposed new one-minute-old inflow, a 42-item fee wait and persistent monitoring failures.

**First action.** Read the current S1 outboxes, COORD-S1's next 23:21 check and a claimed UniFinder calendar block. At S1-Build's next 00:10 check, distinguish new arrivals from unclaimed work and verify whether the 42 fee items received a decision. Do not infer a run from a schedule. Keep the 53-provider morning close separate and do not duplicate its task.

| Subject | Latest verified position | Owner and next evidence |
|---|---|---|
| Programme Control | The 22:16 check failed without a result. This 23:16 replacement pass read main and all S1 outboxes, reviewed the unchanged reader branch and refreshed this checkpoint. | Verify later hourly execution from output. Morning report remains separate. |
| COORD-S1 cadence | Requested 01/21/41. Evidence exists for 22:01, 22:21, 22:41 and 23:01, all reported on time. Next requested 23:21. | COORD-S1 supplies a comparable AU screen and routes claims. A silent future mailbox is unknown, not an engine outage. |
| S1-Build cadence | Requested hourly at minute 10. Runs actually started at 22:10 and 23:10. The second captured screens at 23:12:57 and posted at 23:15; no missed runs. Next requested 00:10 on 14 Dec. | Keep requested and achieved cadence separate. Minute 30/50 remain unsupported by the scheduler's one-hour minimum. |
| AU priority stock | Opening 21:59:41 and COORD-S1 23:01:38 both show 12,065 courses, 4,868 complete and 2,766 one short. No aggregate decrease was reported. Link, tuition and start-date stock at 23:01 were not published, so their net deltas are unknown. | COORD-S1 keeps like-for-like AU, International, 2027, Priority 3. Seven-field fees remain separate. |
| Closed-hour delivery | 22:00–23:00: 521 checks, 0 receipts and 0 admissions. Intake outcomes were 249 already filled, 165 calendar, 47 evidence and 38 binding; 21 of 22 fee checks conflicted. S1-Build's wider 24-hour screen at 23:12 had 475 admissions from 44,452 checks and 1,253 proof-passed checks without a write. These are checks, not distinct eligible course-fields. | S1-Build identifies the first failed stage for truly eligible items and verifies retained gains. |
| s1947 release acceptance | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) merged at 22:32. Deploy, security gates and deployed UAT passed by 22:34; live read-back 22:33–22:37. Visibility PASS independently at 23:02. Commit time and authenticated Website/Zoho checks are absent. Restart survival, admission improvement and two productive cycles are PENDING. | S1-Build retests after restart, records exact lineage and produces two comparable productive cycles. COORD-S1 verifies. The release is deployed, not accepted. |
| Current diagnostic inflow | At 23:12, unresolved identities grew 927 to 1,185 and 185 intake items were READY, all one minute old with 0 attempts. Binding-missing grew 295 to 351. This is inflow, not yet an engine stall. The 42 UNSW 2026 fee trial items remained READY with no decision after 41 minutes. | At the next check, S1-Build shows whether the fresh items were claimed and gives the 42 fees a recorded outcome. UniFinder includes 351 binding items in governed re-find dry-runs. |
| Largest established blocks | `NO_ROW_OFFERED` intakes 743, oldest about 3 days, first failure at course identity/offer, S1-Build; approved calendar required 345, UniFinder; proof not ready after retries 220, S1-Build. | S1-Build splits the 743 using the redacted reason export. UniFinder claims calendar cohorts first. Shared-page correction still requires named approval. |
| Performance and trace | First five post-release fast-path runs: p50 956 ms, p95 2.4 s; the pre-release hour had p50 422 ms and p95 13.1 s over 61 runs. The 23:12 screens did not expose this measure. It is run time, not proof-to-commit latency, and the post sample is too small. Proof-to-commit p50/p95 and matched n remain unknown because no receipt completed the observed hour. | S1-Build reports proof-to-commit only when exact receipts match. |
| Monitoring and health | Timeout `NEVP9T` and the Queues & yield HTTP 500 persisted into the second hourly check; yield by stage is unknown. `validator-batch` failed again at 23:07. The screen showed 10 running and 400 queued tasks not moving for an hour, while older queue panels remain stale under the maintenance hold. | S1-Build owns the persistent monitoring timeout, 500, validator failure and edge drift. Missing telemetry stays unknown. |
| Receipt identity | UQ bulk receipt 5272 correctly shows an older row validation as not validating that receipt. [Programme Control's five static cases](https://github.com/msinghbs-ai/coursefinder-admin/blob/3b60d324403c3ac4dbf0850a95966ce6475f9f80/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-READER-TRIALS.json) still show that a later or equal-time outcome for the same row needs exact event lineage. No live wrong write is established. | S1-Build keeps validation and consumer credit unknown unless the requested receipt is proven. |
| UniFinder | UNSW fees v23 qualified at 22:37 and remains inactive. It repairs the 2026 international annual fee read, with 24/24 positive equality controls and 2/2 negatives; it produces no 2027 gain today. Three versions were created, 46 stored-page reads ran, 0 catalogue rows changed, 0 admissions. Melbourne governed re-find was dry-run only. | Switch-on, rebind and Bond captures wait under COORD-S1's recorded limits. The 42 trial queue items need a non-SQL engine outcome. UniFinder's calendar assignment at 23:05 awaited a claim when read. |
| Reader review | The dedicated review branch remains at batch 12, commit `eebe4f519c91`; no new repository reader draft was available in this pass. UNSW v23 is a qualified configuration record reported by UniFinder, not a reader-lab commit. | Review only new distinct drafts. Do not duplicate the separate reader task. |
| Consumers and losses | Same-scope coverage was unchanged and no loss, wrong receipt or consumer regression was confirmed. Two consumer calls were visible, but authenticated Website and Zoho parity was not recorded. Database projection is not HTTP verification. | Consumer parity remains PENDING. Do not infer success or zero failures from calls alone. |

**Control boundary.** Preserve the maintenance hold and the pause on `university-evidence-steps`. No SQL, RPC, per-university probe, capture, production/configuration write or new schedule in Programme Control. A missing mailbox entry or UI signal is unknown. A deployed diagnostic is not evidence of admission improvement.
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
