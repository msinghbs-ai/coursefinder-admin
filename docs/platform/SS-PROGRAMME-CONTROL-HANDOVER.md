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
**Last material update** · 14 Dec 2026, 06:18 AEDT · [S1-Build 06:15 telemetry](https://github.com/msinghbs-ai/coursefinder-admin/blob/f619a98d6e1a0056e5dd0ab867bc54437ca7dedb/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [COORD-S1 06:01 return](https://github.com/msinghbs-ai/coursefinder-admin/blob/cd100d6270b649760b3a03600c031a80433c4337/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [previous PC direction](https://github.com/msinghbs-ai/coursefinder-admin/blob/af832368ef8c5da11085fba1b7b519b78157d5d7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [Batch 17 draft](https://github.com/msinghbs-ai/coursefinder-admin/tree/bbdc57dce684f45f8dcf3ba206c176f67c64fd24/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-17). Recheck newer returns and open PRs.

**Change since 05:46.** The 05:12 fast-path wave finished with no receipt: READY/checkpoint rows left the diagnostics table, while intake `NO_ROW_OFFERED` rose 940 → 1,111 and target-year-unproved rose 502 → 615. The screen cannot prove item-by-item attribution. The 05:00–06:00 closed hour had 424 checks and zero admissions, the third consecutive zero-admission closed hour; AU Priority 3 remained +5 complete with no aggregate loss. S1-Build also found a shared diagnostics paging defect by code reading: non-unique `at` ordering and a moving `now()` cutoff can repeat or skip rows. It has not been tested. Batch 17 adds one bounded SAE fee correction candidate, held before integration because the fee module is not active or currently qualified and the job rules digest is stale.

**Next action.** S1-Build owns a fixed-cohort paging and export-parity test, then the smallest generic stable-cursor correction under the existing named approval route; no branch is approved by this checkpoint. It must still split the 114 one-short courses inside `NO_ROW_OFFERED`, preserve receipt identity, and return authenticated Website/Zoho evidence for the five Canberra gains. COORD-S1 should record Batch 17 under the original -11 lane and secure a confirmed UniFinder owner for SAE 105478M: requalify fee mapping v12 only on reader `8932310b5ecc` and the current rules, then rerun exact proof and protection checks; no activation or writer use is implied. Recovery remains silent since 22:39 and has no timer. Preserve the separate 53-provider close around 07:01, by 07:29 AEDT, with both Filled views and restored filters. The interim readings do not replace it.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → COORD-S1 06:02:30, same 53-provider scope. Links 9,094 (0), tuition 6,230 (+5), dated starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5). No aggregate decrease. Provider-level closing rows remain due at 07:01. |
| Seven fields | Last independent comparable reading 05:22:52: 2,724 complete (+3), 2,590 one short (−1), fees 6,231 (+5). Keep seven-field fees separate from priority tuition. Missing academic entry 6,527, description 5,782, link 2,971, fees 5,834, starts 5,653, English 1,163 and scholarship flag 1,331 overlap. Newcastle 71, Murdoch 26 and UniSQ 22 were missing only academic entry with no provider signal at 22:01:52; country applicability is unknown and ownership is unclaimed. |
| Closed hours | 22:00–06:00 contains 3,037 checks/decisions, including five Canberra fee admissions and one intake rollback; repeated checks, corrections and holds are separate from net gains. The 03:00, 04:00 and 05:00 closed hours had 538, 853 and 424 checks with zero admissions. The 04:00 calendar checks were all SAE and do not prove 294 eligible courses. |
| Flow and exposure | s1947 seeded earlier states at deployment. The 05:12 wave is complete: READY intakes 51 and checkpoint-pending 61 disappeared, with no new receipt. `NO_ROW_OFFERED` rose 940 → 1,111 and target-year-unproved 502 → 615, but the changing page cannot prove which items moved. Exact eligible stock, oldest eligible age and proof-to-commit remain unknown; matched proof-to-commit n=0 in the closed hour. |
| Shared offer and configuration | `NO_ROW_OFFERED` is 1,111 queue items, oldest three days. Programme Control's earlier fixed-course view found 114 one-short courses inside the class; the sibling/other-cause split remains open. Target-year unproved 615, international view unproved 387, binding missing 439, quote not on page 115 and period not in quote 53 are UniFinder configuration or eligibility evidence classes, not engine admissions. |
| SAE fee candidate | [Batch 17 at bbdc57d](https://github.com/msinghbs-ai/coursefinder-admin/tree/bbdc57dce684f45f8dcf3ba206c176f67c64fd24/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-17) records CRICOS 105478M: active 2027 international tuition A$27,960, candidate A$29,640, one `ROW_SUPERSEDES` and 14 `FIELD_ALREADY_FILLED` controls. New admissions 0. First hold: no active fee mapping/module qualification; provider qualification uses superseded build `45a0b7eabcb9` and job/current rules digests differ. Owner: UniFinder via COORD-S1. |
| Fee retry | 32 native conflict items across 13 courses and eight one-short courses remain held. The 42 READY fees are 2026 and outside the 2027 selector. Unverified keys and alternating mappings still require stable A/B/A proof before submission. No bypass of Layer 4. |
| Intake correction | Curtin 095949E, `ar:7466`, run 501 row 2, reader `8932310b5ecc`, job `f8de7728`: v31 qualified against active v28. `SUPERSEDE_ROLLED_BACK` remains one item, oldest two hours. The inactive replacement row conflicts under the unique index; exact caught exception remains unknown. No receipt, loss or new completion. Preserve Deakin v18/v19 hold. |
| Receipts and release | Canberra run 439, receipts 234383–234387, exact job/course/batch/evidence match and retained +5. Validator and stored Website/Zoho parity were previously reported; authenticated consumer reads remain outstanding. Proof-to-queue receipt p50/p95 182.2/191.5 s (n=5); proof-to-commit unknown (n=0). [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) is merged and live. F-OPS.07 remains PENDING: one productive unattended cycle only, no comparable before/after eligible manifest, restart retrieval and full regression set incomplete. |
| Firecrawl and service | The earlier overrun alarm is withdrawn. At 06:06 the screen showed Other 1,853/200 and six refusals, but it does not split on-demand from automatic use. Verified midnight–05:00 automatic use was 17/200; 1,028/1,045 at 04:32 was on-demand and excluded from the automatic share. Current automatic usage and consumer attribution are unknown; no pause or limit change. |
| Engine and health | Timeout banner persisted for the ninth S1-Build check; Queues & yield returned HTTP 500 and the yield table was empty. Maintenance remained DRAINING with four active jobs/queries and 15 catalogue locks; the visible locks align with reader dispatch and do not prove a stall. `validator-batch` had 95 failures/24 h; 220 proofs remain not ready after retries. Bulk equivalence returned as 5,400 English and 951 fees, from skipped-log counts; bulk receipts are still 13 Dec 20:45. Queue age, retries and stalled claims outside diagnostics are unknown. |
| Diagnostics defect | S1-Build code reading of live s1947 found list ordering `at desc` without a stable tie-breaker and a fresh `until = now()` on each offset page. Concurrent updates can repeat or skip rows. First divergence is probably page 2; export/summary parity is untested. Owner S1-Build: reproduce with one fixed cohort and frozen cutoff, test `at, trace` ordering and export parity, then use the existing named-change route. |
| Ownership and readers | Recovery last posted 22:39 on 13 Dec under -11, with no timer or confirmed restart. Batches 13–16 and the academic-entry priorities are unclaimed. Batch 17 is reviewed only: one held SAE fee correction, no delta or admission. Newcastle, Murdoch and UniSQ still need a confirmed UniFinder owner through COORD-S1. Federation 085622M identity/scope and VU 0101340 Layer 4 remain held. |
| Timing | COORD-S1 actually ran 06:01 and declared 06:21, with the overnight close at 07:01. S1-Build actually ran 06:10 and declared 07:10. It reports every hourly :10 run from 22:10 through 06:10; requested :30/:50 remain blocked by the scheduler's one-hour minimum. Keep requested cadence distinct from achieved cadence. Silence is not an engine outage. |
| Measurement | The 06:13 diagnostics page is not a stable population: 15,183 attempts in a moving seven-day window and 50 rows sharing the 06:12 update time. Until stable paging/export is tested, list totals, samples and oldest values are partial. Coverage totals are independently observed; list-based attribution is lane-reported and not independently verified. |

**Control boundary.** The 06:15 engineering telemetry and Batch 17 review are reported evidence. The PC comparison used signed-in lane records, retained exports and offline review files only. Preserve maintenance DRAINING, paused university-evidence-steps, ownership, budgets, evidence, decisions and approvals. No SQL, database queries, RPC, probes, source re-reads, capture, replay, production, Pilot or settings changes, extra timers or inferred approvals. Missing evidence is unknown.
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
