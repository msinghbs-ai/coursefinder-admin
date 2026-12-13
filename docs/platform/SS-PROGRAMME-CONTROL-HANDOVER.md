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
**Last material update** · 14 Dec 2026, 05:10 AEDT · [PC reconciliation](globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [COORD-S1 05:05](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee71495e6be37e5f0987341f6503c9530d90a94/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 04:20](https://github.com/msinghbs-ai/coursefinder-admin/blob/3488dc1d8a3a03e8a6301d526b955daf6a6c2187/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [Recovery](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee71495e6be37e5f0987341f6503c9530d90a94/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) · [Previous PC actions](https://github.com/msinghbs-ai/coursefinder-admin/blob/0c730a3fab63fd3b082728e39fcb19f56381450b/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [Trace definition](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/supabase/migrations/20261217030000_cf247_s1947_engine_admission_observability.sql) · [Batch 16](https://github.com/msinghbs-ai/coursefinder-admin/blob/3c248bd72234d77848c52704bcc683b93be06308/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-16/config-deltas.json). Recheck newer returns and open PRs.

**Change since 04:36.** COORD-S1 recovered a comparable reading at 05:01:36 after the incomplete 04:41 refresh. Programme Control independently reconciled decisions, traces and retained rows by authorised read-only SQL through 05:08. The main constraint is conversion of held work. Six complete hours after trace installation show **1,320 additional held or unoffered items** with no exits at hourly boundaries. The five retained fees came through separately. Two fee rows alternate between jobs, an inactive intake occupies the proposed key and the Firecrawl dashboard includes exempt usage. Previous claims of automatic group failure are withdrawn.

**Next action.** S1-Build owns the two writer reproductions and proof-to-offer failures. Its [run 61](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/a1fc67d95d34a102764f7e0c2b2e61acae019d13/snapshots/20261213-1712-run61/04-coverage.png) is the prior screen control. COORD-S1 to confirm a UniFinder claimant against the affected courses and retain the date-proof holds. Prioritise one-short courses with safe evidence. Preserve the separate 53-provider morning export around 07:01 by 07:29 AEDT on 14 Dec, both Filled views, and restore filters if used. Do not create a close from partial rows.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [21:59:41 opening](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) independently summed to 12,065 courses across 45 universities and eight university colleges. COORD-S1 at 05:01:36 reported links **9,094 (0)**, tuition **6,230 (+5)**, dated starts **6,412 (0)**, complete **4,873 (+5)** and one short **2,761 (−5)**. Flat since 03:02:16. No aggregate loss. Individual losses and latest group splits unknown. Opening All 7 fees 6,226 vs priority tuition 6,225. [Worklist](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee71495e6be37e5f0987341f6503c9530d90a94/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-WORKLIST.csv) starts with 1,533 missing tuition alone, 1,228 date and 5 link. |
| Closed hours | 22:00–05:00, same providers and international course filter in the hourly definition. 2,613 decisions include 1,130 already filled, 651 evidence, 577 calendar, 98 binding, 151 conflicts, 1 rollback and 5 inserts. The 03:00 hour had 538 checks and the 04:00 hour 853, both with zero admissions. The 516th intake check at 03:00 is the only other and overlaps proved-but-held. Never add corrections to net gains. |
| Flow and exposure | s1947 seeded earlier states at deployment. Compare 23:00–05:00 only. Latest trace per item, AU provider cohort, 2027 fees/intakes, held or judged. 2,201 → 3,521. Known course/field pairs 656 → 908 using current identities, 555 end items unresolved. No observed net exit by item at an hourly boundary or earlier blocked key among the five writes. Current Priority 3 predicates on those known courses leave 392 missing a date and 59 missing tuition. **196 date and 49 tuition** lack that field alone. Counts by reason overlap. Eligibility and oldest eligible age unknown. |
| Shared offer and configuration | 928 intake items without an offer, 261 known courses, 195 items without identity, **114** one short across 16 providers. Oldest proof about three days. Southern Cross 110587H → sibling 111196D is one known case. Do not generalise to every item. S1-Build owns classification. Calendar 736 items across 72 known courses, **43** one short at one provider. Reader jobs span JCU and SAE. Preserve JCU month-heading hold. Intake year 502, binding 424, international view 347, fee year 61. COORD-S1 at 05:02 reported 1,207 unresolved identities overall. Bulk equivalence at 04:12 was 690 fees and 5,066 English. |
| Fee retry | 32 native conflict items across 13 courses, eight one short. All 151 conflict decisions were for just 067687K (81 checks) and 089239G (70). Both lack tuition alone. Unverified keys block submission and alternating mappings change the shared judgement fingerprint. S1-Build to test stable A/B/A and real clearance without bypassing Layer 4. 42 READY fees observed near 05:00 were all 2026, queued about 6½ h across 24 courses with no attempts. The 2027 selector excludes them. Four intake items ready at 05:00 had no resolved course. |
| Intake correction | Curtin 095949E, `ar:7466`, run 501 row 2, reader `8932310b5ecc`, job `f8de7728` and full evidence hash match Batch 16. v31 qualified, active intake v28. Same course, proof 03:43, `SUPERSEDE_ROLLED_BACK` 03:44. 21 Jan 2027 still active, 28 Jan inactive under the proposed source key. The unique index covers both statuses and the writer skips a conflict then requires a new row. Strong reproduction, exact caught exception unknown. No receipt, loss or new completion. Preserve Deakin v18/v19 hold too. |
| Receipts and release | Run 439, Canberra fees 234383–234387, writer events 02:42:00, queue receipts 02:42:15. All five match job, course, batch, evidence and retained row. Validator stale at 02:43:07 then valid with Website and Zoho showing at 02:45. Stored parity only. Authenticated consumer reads outstanding. Proof to queue receipt p50/p95 182.2/191.5 s (n=5). Proof to commit unknown (n=0). [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) merged `d9a35920ff`, deployed and seen at `20261217030000`. [F-OPS.07](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee71495e6be37e5f0987341f6503c9530d90a94/docs/platform/STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) pending comparable eligible improvement, two consecutive productive unattended cycles (one observed), restart retrieval, exact writer identity and regressions including sibling, genuine hold, idempotency, bulk 5272, later/equal events and both new cases. |
| Firecrawl and service | Other at 04:32 reconciles to 1,028 on demand plus 17 automatic. Midnight–05:00 ledger 1,173 crawl and 22 map units on 245 open-at-use requests, plus 9 verify and 8 search automatic. Five directory-site refusals. Display groups all usage. Automatic share excludes on-demand requests under the live rule. S1-Build owns labelling and exact job attribution. No pause approved. Keep the 04:33–04:34 24 h totals 9,435/8,527 versus 9,399/8,489 calls/credits and 04:10 zero-billed display separate pending scope and cut-off reconciliation. |
| Engine and health | Platform 22:00–05:00 fast path ran 420 times, 324 with no jobs, one productive. 504 reader jobs created and done, 165 reused items, one failed page-text item, zero recorded repeated items or restarts. At 05:07:41 no claimed 2027 D74 proof rows for this cohort. Other stalled claims unknown. 220 proofs unfinished after retries. Scheduler 141/3 failures reported 05:02. Earlier 410 tasks not moving, validator-batch 96 failures, stale 3 Dec 6/11 alert, Queues HTTP 500 and timeouts `PWGB6M` then `3WCMU2` unresolved. Two PC diagnostic joins reached their own five-second cap. No retry. Full stock and sibling attribution rely on lane evidence. |
| Ownership and readers | Recovery last posted 22:39 on 13 Dec under -11, no claim or timer. COORD-S1 replied 22:45. UNSW v23 qualified only, Bond and Melbourne held. No confirmed restart. Batches 13–16 unclaimed including Sydney dry runs, UniSQ and four Batch 15 deadlines. Batch 16 unchanged, 27 proposed Adelaide English component corrections and three already-filled controls. No writer. The 108 potential component values add no priority gain. Require owner, audience, edition, full hashes, mapping, protections and receipts. |
| Timing | COORD-S1 confirmed chained :01/:21/:41. Evidence at 04:21:41, 04:41 incomplete and 05:01, next declared 05:21. S1-Build requested :10/:30/:50, confirmed hourly :10 under the scheduler minimum. Seven evidenced runs from 22:10 through 04:10:43, screens 04:12:50, report headed 04:20. 05:10 declared, result unconfirmed at checkpoint. Silence cannot establish a missed run or an outage. |

**Control boundary.** This diagnosis alone used read-only SQL by express direction. Routine -09 checks stay on existing telemetry and reports. Preserve maintenance DRAINING, paused university-evidence-steps, all ownership, budgets, evidence and approvals. No RPC, probes, source re-reads, capture, replay, changes to production, Pilot or settings, extra timers or inferred approvals. Missing evidence is unknown.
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
