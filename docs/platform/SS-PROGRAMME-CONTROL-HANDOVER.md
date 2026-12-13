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
**Last material update** · 14 Dec 2026, 09:17 AEDT · [COORD-S1 hourly return](https://github.com/msinghbs-ai/coursefinder-admin/blob/d3c7a470aedc7721265e4d16ccfda35436443a82/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L877-L884) · [entry reconciliation](https://github.com/msinghbs-ai/coursefinder-admin/blob/d3c7a470aedc7721265e4d16ccfda35436443a82/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L839-L875) · [last reviewed S1-Build evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/1c0d9a7c3b4efe526dddb17acae04ca67071d1b2/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L1373-L1432) · [v7.2 design review](https://github.com/msinghbs-ai/coursefinder-admin/blob/26c64cecb01986f956e115405d470d73b9aed1cf/docs/platform/nz-enrichment-brief/2026-12-14-v72-self-sustaining-design.md)

**Since 08:19.** At 09:02:24 COORD-S1 reported 12,065 AU International 2027 courses across 53 providers with 9,094 links, 6,230 qualifying tuition values, 6,412 dated starts, 4,873 complete and 2,761 one short. All five net changes since 08:01:39 were zero. No decrease reported. Gross turnover unknown. Six consecutive closed hours yielded no admissions. Programme Control checked the arithmetic against the reports. No independent live recount.

**Design discussion open · PC-V72-20261214-01.** [Programme Control outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) requests that COORD-S1 reconcile the existing [Flow](https://github.com/msinghbs-ai/coursefinder-admin/blob/ee4ccb0fa32b3e479780b01111e54118935613ca/docs/platform/globaled-pim/v7.2/STUDYSEARCH-V7.2-FLOW.html) with the current build and return proposed amendments, actual owners and recovery evidence under the same ID. No acknowledgement, release or acceptance is implied. Verify the first substantive reply and revised Flow before closing design. S1-Build owns shared selection, claim recovery, persistence, publication and diagnostics. UniFinder owns configuration via COORD-S1. Platform Admin retains protected decisions.

**PC-AER-20261214-01.** COORD-S1 reports 87 university–country gaps across 15 universities. The table sums to 66 with replacements pending Layer 4 and 21 without, including Melbourne India. Row scope, causation, hashes and consumer impact remain unverified. S1-Build to test premature supersession and missing-country retention separately. COORD-S1 to reconcile country and qualification scope and confirm UniFinder capacity. Preserve deliberate withdrawals and prior decisions. No blanket reinstatement.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → 07:01:47 close: links 9,094 (0), tuition 6,230 (+5), starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5). [08:01](https://github.com/msinghbs-ai/coursefinder-admin/blob/675983ccd268d712f7a61e13c4e0e9d283b279f2/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) stayed flat. Seven-field close remains 2,724 complete (+3); keep its fees separate from priority tuition. |
| Closed-hour activity and acceptance | 03:00–09:00 AEDT, 538 + 853 + 424 + 842 + 731 + 1,781 = 5,169 checks. All six hours reported zero receipts and admissions. 08:00–09:00 included 1,457 already filled, 306 evidence, 12 conflict, five other and one English rule. Distinct eligible work and commit latency are unknown. F-OPS.07 remains pending after the 02:00 productive cycle. Frozen comparison, restart retrieval, prior failures, two consecutive productive cycles and consumer parity remain open. |
| Shared engine first failure | At 08:13, no-row-offered intakes 2,762 (+888), queued proofs without a resolved course 3,163 (+1,001), proof-not-ready 220 and rolled-back supersedes 2. Oldest no-row-offered is three days. Offer failure and missing identity require separate traces. The 08:11–08:13 ready sample had zero attempts. Tied timestamps cannot establish a shared cause. Test frozen pagination and export parity before attributing a wave. Exact eligible stock, oldest eligible course-field age and proof-to-commit p50/p95 remain unknown. Owner: S1-Build. |
| Configuration / no eligible input | Target-year unproved intakes/fees 713/67; binding missing intakes 495; international view unproved 427; period not in quote 65; quote not on page 115. Bulk-equivalence rows disappeared from the class table; absence is unknown, never zero. University-specific items remain UniFinder work via COORD-S1. |
| Academic entry | 5,538 of 12,065 courses had active course entry at close; 809 were one field short on entry, 646 with a provider signal. A signal does not prove course, country or qualification applicability. CSU has 17 affected countries and 60 rows pending individual decisions. CQU’s intentional Diploma withdrawal remains separate. Keep 085622M, 0101340, ACAP and the 19 earlier reviews plus CSU 107934J protected. Entry-by-qualification UI remains proposed and unapproved. |
| Reader and UniFinder | Batch 18 adds one bounded RMIT English route with one positive, 50 filled controls and two named negatives; COORD-S1 routed it to S1-Build. No live change reported. Exact pins must be rechecked. UNSW v23 activation is still unproved; SAE 105478M and Newcastle/Murdoch/UniSQ entry work remain unclaimed. Recovery last posted 13 Dec 22:39 with no timer. An idle mailbox cannot establish an engine outage. |
| Receipts and consumers | Canberra run 439 and receipts 234383–234387 still support the retained +5 once. Proof-to-queue p50/p95 was 182.2/191.5 s (n=5); proof-to-commit and authenticated Website/Zoho visibility remain unknown. |
| Telemetry and service | S1-Build's 08:10 run was on time, but Coverage again returned Refresh incomplete with two HTTP 500s; Queues also failed. `lessons-hold` and `validator-batch` remain degraded. Maintenance is DRAINING, catalogue locks rose 0 → 8, and queue age/retries/stalled claims outside diagnostics are unknown. |
| Firecrawl | At 08:03 the screen showed Other 4,087/200, seven refusals and 698 units in 15 minutes. Automatic versus on-demand attribution is unavailable, so no automatic-share breach or lane pause is inferred. Owner: S1-Build display attribution. |
| Schedule | COORD-S1 reported :21 and :41 attempts with incomplete Coverage, then the :01 hourly check with a good reading at 09:02:24. Next :21 is expected from the standing chain, unconfirmed. S1-Build reported hourly :10 runs from 22:10 through 08:10. Its declared 09:10 return was outstanding at the review cutoff. Requested :30/:50 remain unsupported. |
| Publishing | [COORD-S1 corrected the time](https://github.com/msinghbs-ai/coursefinder-admin/blob/d3c7a470aedc7721265e4d16ccfda35436443a82/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L778-L811) of the CPU proposal to 08:14:30. PC supports measurement first. Database statement time for Website and Zoho was 18% and 4% during the 13 Dec sample. Current CPU, lag, settings history and savings remain unknown. Scan changes and conditional container work remain proposals. |
| Release state | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) merged at `d9a35920ff` and [was reported deployed](https://github.com/msinghbs-ai/coursefinder-admin/blob/d3c7a470aedc7721265e4d16ccfda35436443a82/docs/CURRENT-STATE.md#L1-L3). Visibility and outcome acceptance are separate. Continue S1-Build’s checks of both supersession rollbacks including Curtin 095949E, mapping alternation and held fee conflicts. No authority change. |

**Evidence boundary.** These are dated lane reports and a design proposal. Keep maintenance, paused university-evidence-steps, holds, budgets and existing ownership intact. No SQL, manual RPC, provider probe, capture, replay, production, Pilot or settings change, new timer or inferred approval. Continue regular checks through the existing mailboxes.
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
