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
**Last material update** · 14 Dec 2026, 10:27 AEDT · [v7.3 visual and handover](https://github.com/msinghbs-ai/coursefinder-admin/blob/a4e4b03a8ac66bfc08f620eb82e928e85bf20712/docs/platform/nz-enrichment-brief/2026-12-14-v73-flow.md) · [COORD-S1 10:01](https://github.com/msinghbs-ai/coursefinder-admin/blob/4954f7fd82868bec21a52330d474bd1da25eab0d/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L931-L950) · [10:01 incident record](https://github.com/msinghbs-ai/coursefinder-admin/blob/4954f7fd82868bec21a52330d474bd1da25eab0d/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [S1-Build 09:13 diagnostics](https://github.com/msinghbs-ai/coursefinder-admin/blob/b8cf75f235e9908ae4dcd9cadd5abc88954037c7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L1463-L1555)

**PC-V73-20261214-02.** [Updated closure diagram, records and four prompts](https://github.com/msinghbs-ai/coursefinder-admin/blob/a4e4b03a8ac66bfc08f620eb82e928e85bf20712/docs/platform/nz-enrichment-brief/2026-12-14-v73-flow.md#register-closure) · [S1 thread](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-02). COORD-S1 and S1-Build started at 10:08, Recovery at 10:09. Both lanes posted at 10:11. At the 10:25 cut, four checked gaps were never approved. Signed acceptance is missing for all twelve new Admin screens. Local diagnosis and a provider claim are evidenced. Production acceptance is open. Confirm [Melbourne India’s held re-read](https://github.com/msinghbs-ai/coursefinder-admin/blob/8191681f615f8b70f93e6bedc318477d223e8aea/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md#L421-L487) without restoring withdrawals. [13 of 13 Layer 1 automations paused](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/84f8d57338344e423d12b90b2028f5831f776add/snapshots/20261213-2312-run67/03-scheduled-jobs.png) under maintenance. Source-level last errors unknown. S1-Build owns per-source investigation and separate validator-batch failures. COORD-S1 reconciles RM0G, RM1C, the duplicate internal ID and workbook refresh. S1-Feedback-Closure owns row 667 evidence consistency, retests and closures. Do not duplicate claims or grant an SQL exception. Continue with current main.

**PC-V73-20261214-01.** User requested updated diagrams, verification of the original controls and immediate manual starts. The [Flow](https://github.com/msinghbs-ai/coursefinder-admin/blob/269bc7a64beadf49feda0e44823a0f56b06a7e89/docs/platform/globaled-pim/v7.3/STUDYSEARCH-V7.3-FLOW.html) preserves v7.2 and shows the revised stations, T1–T8 and twelve control designs in place. The [Pilot component switch](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/admin/src/screens/Shell.jsx) confirms five partial, one read-only and six placeholder destinations in the new Admin. Signed-in action tests remain open. [COORD-S1’s correction](https://github.com/msinghbs-ai/coursefinder-admin/blob/7230c7e2de255d234d19367e3451e3ad065a01ff/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L922-L929) resolves the 09:40 label as 09:25. See the follow-up above for confirmed starts.

**Last comparable scope.** At 10:01:41 COORD-S1 reported 12,065 AU International 2027 courses across 53 providers with 9,094 official links, 6,230 qualifying fees, 6,412 dated starts, 4,873 complete and 2,761 one short, unchanged since the 07:01 close. Gross turnover and independent consumer confirmation remain unknown. These are signed report figures, not a fresh recount.

**PC-V72-20261214-01.** [Corrected design response](https://github.com/msinghbs-ai/coursefinder-admin/blob/7230c7e2de255d234d19367e3451e3ad065a01ff/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/V72-DESIGN-RESPONSE.md). T1 queueing and T3 source order demonstrated. T2 early skip, T5 last-valid retention and T8 repeat protection incomplete. T4 allowance displayed as zero, pickup unclaimed. T6 restart unproved. T7 v3 acknowledgement unknown. S1-Build to confirm the path against s1944, s1776 and the actual proposal caller. No decision on the interval, generic correction, AI or sync sizes is inferred.

**PC-AER-20261214-01.** COORD-S1 reports [87 university–country gaps](https://github.com/msinghbs-ai/coursefinder-admin/blob/7230c7e2de255d234d19367e3451e3ad065a01ff/docs/platform/globaled-pim/v7.2/TEST-CASES.md) across 15 universities. The table sums to 66 with replacements pending Layer 4 and 21 without, including Melbourne India. Row scope, causation, hashes and consumer impact remain unverified. S1-Build to test premature supersession and missing-country retention separately. COORD-S1 to reconcile country and qualification scope and confirm UniFinder capacity. Preserve deliberate withdrawals and prior decisions. No blanket reinstatement.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → 07:01:47 close: links 9,094 (0), tuition 6,230 (+5), starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5). [08:01](https://github.com/msinghbs-ai/coursefinder-admin/blob/675983ccd268d712f7a61e13c4e0e9d283b279f2/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) stayed flat. Seven-field close remains 2,724 complete (+3); keep its fees separate from priority tuition. |
| Closed-hour activity and acceptance | 03:00–10:00 AEDT, 5,169 + 143 = 5,312 checks across seven closed hours, zero receipts or admissions. In the 08:00 hour 1,457 of 1,781 checked fields were filled. In the 09:00 hour 110 of 143 were filled. An unchanged repeat needs a matched input key. The volume drop is unexplained. F-OPS.07 remains open after one productive cycle at 02:00. Require comparable controls, restart and regression evidence, two consecutive productive cycles and separate consumer checks. |
| Shared engine first failure | S1-Build 09:13 vs 08:13, queue items. No offer on 4,009 intake items (2,762 earlier, oldest three days). Proofs without a course 4,341 (3,163 earlier). Do not add these classes. Proof not ready 220, rolled-back supersessions two, READY fees 42 and English 15. READY intakes unlisted. The 08:11–08:13 sample had no attempts then. S1-Build to prove fixed-cohort paging and export parity before linking individual attempts to offers, receipts and retained gains. Course identity, offer failure and missing proof are separate. Exact eligible backlog, age and proof-to-commit p50/p95 remain unknown. |
| Configuration and attribution | 09:13 target year unproved on 934 intakes and 67 fees. Binding missing on 497 intakes, 37 English items and 31 fees. International view unproved 442, period missing from quote 65 and quote absent 115. Bulk English equivalence reappeared at 6,918, fees unlisted, receipts still dated 13 Dec 20:45. Count movement earns no credit. S1-Build owns display and receipt trace. UniFinder via COORD-S1 owns university-specific configuration, still unclaimed. |
| Academic entry | 5,538 of 12,065 courses had active course entry at close; 809 were one field short on entry, 646 with a provider signal. A signal does not prove course, country or qualification applicability. CSU has 17 affected countries and 60 rows pending individual decisions. CQU’s intentional Diploma withdrawal remains separate. Keep 085622M, 0101340, ACAP and the 19 earlier reviews plus CSU 107934J protected. Entry-by-qualification UI remains proposed and unapproved. |
| Reader and UniFinder | Batch 18 adds one bounded RMIT English route with one positive, 50 filled controls and two named negatives; COORD-S1 routed it to S1-Build. No live change reported. Exact pins must be rechecked. UNSW v23 activation is still unproved; SAE 105478M and Newcastle/Murdoch/UniSQ entry work remain unclaimed. Recovery last posted 13 Dec 22:39 with no timer. An idle mailbox cannot establish an engine outage. |
| Receipts and consumers | Canberra run 439 and receipts 234383–234387 still support the retained +5 once. Proof-to-queue p50/p95 was 182.2/191.5 s (n=5); proof-to-commit and authenticated Website/Zoho visibility remain unknown. |
| Telemetry and service | S1-Build reports twelfth incomplete Coverage refresh, timeout `HB8J7C`. At 09:01–09:13, 13 blockers, 96 validator-batch and four lessons-hold failures over 24 hours. Maintenance DRAINING. Catalogue locks fell from eight to zero and edge worker calls from 144 to 28. Queue panel dated 3 Dec. Retries, age and stalled claims outside current diagnostics remain unknown. S1-Build owns shared failures. |
| Firecrawl | At 09:03 the screen showed Other 5,062/200, seven refusals and 50 units in 15 minutes (698 at 08:03). S1-Build to split automatic and on-demand usage. No automatic-share breach or lane pause inferred. |
| Schedule | COORD-S1 returned the 09:41 and 10:01 checks. The 09:25 correction is recorded. S1-Build's last reviewed capture is 09:13. These manual starts do not change any schedule. Read each outbox before claiming work. |
| Publishing | [D47](https://github.com/msinghbs-ai/coursefinder-admin/blob/b8cf75f235e9908ae4dcd9cadd5abc88954037c7/docs/platform/globaled-pim/v7.2/DECISIONS.md) explains the temporary 2,000 and 3,000 limits pending priority sync. Later settings history and effective state are unverified. At 38,000 items, 600 and 1,500 per minute imply at least 64 and 26 full minutes. Measure backlog, oldest unacknowledged revision, lag and missed-event recovery by consumer before changing anything. Neither cursor sync nor stored v2 items prove v3 acknowledgement. |
| Release state | [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) merged at `d9a35920ff` and [was reported deployed](https://github.com/msinghbs-ai/coursefinder-admin/blob/d3c7a470aedc7721265e4d16ccfda35436443a82/docs/CURRENT-STATE.md#L1-L3). Visibility and outcome acceptance are separate. Continue S1-Build’s checks of both supersession rollbacks including Curtin 095949E, mapping alternation and held fee conflicts. No authority change. |

**Evidence boundary.** One read-only time, migration-head and active-cron-count query at 09:33 preceded reading the narrower no-SQL direction. No catalogue records read or changed. Use existing telemetry and logs only. No Pilot, spend, settings, capture, manual RPC, schedule or protected changes. Preserve maintenance and the paused university-evidence-steps target.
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
