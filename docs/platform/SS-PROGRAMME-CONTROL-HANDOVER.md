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
**Last material update** · 14 Dec 2026, 05:46 AEDT · [PC outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/af832368ef8c5da11085fba1b7b519b78157d5d7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [COORD-S1 05:41 check](https://github.com/msinghbs-ai/coursefinder-admin/blob/927ffc1a627915d083946731fa1f646a69fda67d/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [P0 correction](https://github.com/msinghbs-ai/coursefinder-admin/blob/927ffc1a627915d083946731fa1f646a69fda67d/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [S1-Build 05:15](https://github.com/msinghbs-ai/coursefinder-admin/blob/ed9587d781c5901d8957a8e61fbff1aa7c7033eb/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [Recovery](https://github.com/msinghbs-ai/coursefinder-admin/blob/ed9587d781c5901d8957a8e61fbff1aa7c7033eb/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) · [05:10 reconciliation](https://github.com/msinghbs-ai/coursefinder-admin/blob/9abfcb7757d91d06016e7058ee36b4e4c014e3f1/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [Provider report](https://github.com/msinghbs-ai/coursefinder-admin/blob/af832368ef8c5da11085fba1b7b519b78157d5d7/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-FIELD-GAPS-PC.csv) · [AER test controls](https://github.com/msinghbs-ai/coursefinder-admin/blob/af832368ef8c5da11085fba1b7b519b78157d5d7/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AU-AER-COUNTRY-CONTROLS-PC.json). Recheck newer returns and open PRs.

**Change since 05:36.** COORD-S1 withdrew the calendar ranking and blanket hunt in its 05:41 return and register. It has removed publication waits and uncertain availability from fault reporting and stopped discretionary fee hunting and daily rechecks by instruction. Runtime enforcement is unverified. Retain the provider, course, field, edition, last actual source check or unknown, evidence and change trigger. No release of admission or review gates. The signed-in export shows all 294 calendar checks in the 04:00 hour belonged to SAE. Its sole course one field short needs tuition. Treat the earlier calendar conversion estimate as withdrawn. At 05:41:46 COORD-S1 reported 4,873 complete and 2,761 one short, consistent with the independent 05:22:52 reading.

**Next action.** COORD-S1 acknowledged priority for India and Nepal. Newcastle, Murdoch and UniSQ are explicitly unclaimed. Confirm the UniFinder owner through COORD-S1. It committed to prepare the [F1–F3 update](https://github.com/msinghbs-ai/coursefinder-admin/blob/680c39cb7dc4d4b7831a8aa1b3a9760d5a466f3b/docs/platform/globaled-pim/v7.2/TEST-CASES.md) and [Firecrawl Monitor](https://github.com/msinghbs-ai/coursefinder-admin/blob/680c39cb7dc4d4b7831a8aa1b3a9760d5a466f3b/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md) manifest after the 07:01 close. Require five verified international course URLs total per university, bachelor and master where offered. Report exceptions, cost, existing watches and notification evidence. Preparation declared only. No activation, spend, capture or schedule changes. S1-Build pagination response outstanding. Preserve the separate 53-provider morning close around 07:01 by 07:29 AEDT on 14 Dec, both Filled views, then restore filters. The interim report does not replace it.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → independent 05:22:52, same provider IDs and sizes. Links 9,094 (0), tuition 6,230 (+5), starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5) comprising tuition 1,528, date 1,228 and link 5. Universities 4,844 complete and 2,618 one short of 11,785. Colleges 29 and 143 of 280. Only Canberra changed in the provider totals, no provider-level decline, individual losses unknown. |
| Seven fields | 05:22:52, 2,724 complete (+3), 2,590 one short (−1). Fees 6,231 (+5), separate from tuition. Missing academic entry 6,527, description 5,782, link 2,971, fees 5,834, starts 5,653, English 1,163, scholarship flag 1,331. Overlapping. [22:01:52 inventory](https://github.com/msinghbs-ai/coursefinder-admin/blob/ed9587d781c5901d8957a8e61fbff1aa7c7033eb/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN.csv) had matching course entry totals at all providers, 5,143 possible provider signals and 1,384 without. Of 807 then missing only entry, 163 had no signal, including Newcastle 71, Murdoch 26 and UniSQ 22. Country applicability unknown. [Prior matrix QA](https://github.com/msinghbs-ai/coursefinder-admin/blob/3c248bd72234d77848c52704bcc683b93be06308/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/README.md) and [12 Dec details](https://github.com/msinghbs-ai/coursefinder-admin/blob/3c248bd72234d77848c52704bcc683b93be06308/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/AU-Fields.csv) are separate. UNSW retained metadata passed 13 offline header and refusal checks. No scores extracted, admissions or release. Federation 085622M identity and scope and VU 0101340 Layer 4 stay held. |
| Closed hours | Independently summed 22:00–05:00, same providers and international course filter in the hourly definition. 2,613 decisions include 1,130 already filled, 651 evidence, 577 calendar, 98 binding, 151 conflicts, 1 rollback and 5 inserts. The 03:00 hour had 538 checks and the 04:00 hour 853, both with zero admissions. Calendar decisions spanned SAE 447, James Cook 119 and Adelaide 11. Curtin rollback overlaps proved-but-held. Never add corrections to net gains. |
| Flow and exposure | Prior 05:10 diagnosis only. s1947 seeded earlier states at deployment. Compare 23:00–05:00 only. Latest trace per item, AU provider cohort, 2027 fees/intakes, held or judged. 2,201 → 3,521. Known course/field pairs 656 → 908 using current identities, 555 end items unresolved. No observed net exit by item at an hourly boundary or earlier blocked key among the five writes. Current Priority 3 predicates on those known courses leave 392 missing a date and 59 missing tuition. **196 date and 49 tuition** lack that field alone. Counts by reason overlap. Eligibility and oldest eligible age unknown. |
| Shared offer and configuration | At 05:00 the 928 no-offer intake items covered 261 known courses, 114 one short across 16 providers and 195 unresolved items. Southern Cross 110587H → 111196D is one case. S1-Build to classify. The calendar item count cannot establish course eligibility. Preserve JCU month-heading hold. At 05:22 diagnostics across the platform showed 984 intake no-offer items, oldest about three days, 736 calendar, 502 year, 431 binding, 375 international, 61 fee year, 1,263 unresolved identities overall. Different cut-offs and scopes. Bulk equivalence counts stale since 04:12. |
| Fee retry | 32 native conflict items across 13 courses, eight one short. All 151 conflict decisions were for just 067687K (81 checks) and 089239G (70). Both lack tuition alone. Unverified keys block submission and alternating mappings change the shared judgement fingerprint. S1-Build to test stable A/B/A and real clearance without bypassing Layer 4. 42 READY fees observed near 05:00 were all 2026, queued about 6½ h across 24 courses with no attempts. The 2027 selector excludes them. Four intake items ready at 05:00 had no resolved course. |
| Intake correction | Curtin 095949E, `ar:7466`, run 501 row 2, reader `8932310b5ecc`, job `f8de7728` and full evidence hash match Batch 16. v31 qualified, active intake v28. Same course, proof 03:43, `SUPERSEDE_ROLLED_BACK` 03:44. 21 Jan 2027 still active, 28 Jan inactive under the proposed source key. The unique index covers both statuses and the writer skips a conflict then requires a new row. Strong reproduction, exact caught exception unknown. No receipt, loss or new completion. Preserve Deakin v18/v19 hold too. |
| Receipts and release | Run 439, Canberra fees 234383–234387, writer events 02:42:00, queue receipts 02:42:15. All five match job, course, batch, evidence and retained row. Validator stale at 02:43:07 then valid with Website and Zoho showing at 02:45. Stored parity only. Authenticated consumer reads outstanding. Proof to queue receipt p50/p95 182.2/191.5 s (n=5). Proof to commit unknown (n=0). [Pilot #2244](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2244) merged `d9a35920ff`, deployed and seen at `20261217030000`. [F-OPS.07](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee71495e6be37e5f0987341f6503c9530d90a94/docs/platform/STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) pending comparable eligible improvement, two consecutive productive unattended cycles (one observed), restart retrieval, exact writer identity and regressions including sibling, genuine hold, idempotency, bulk 5272, later/equal events and both new cases. |
| Firecrawl and service | Other at 04:32 reconciles to 1,028 on demand plus 17 automatic. Midnight–05:00 ledger 1,173 crawl and 22 map units on 245 open-at-use requests, plus 9 verify and 8 search automatic. Five directory-site refusals. Display groups all usage. Automatic share excludes on-demand requests under the live rule. S1-Build owns labelling and exact job attribution. No pause approved. Keep the 04:33–04:34 24 h totals 9,435/8,527 versus 9,399/8,489 calls/credits and 04:10 zero-billed display separate pending scope and cut-off reconciliation. |
| Engine and health | Platform 22:00–05:00 fast path ran 420 times, 324 with no jobs, one productive. 504 reader jobs created and done, 165 reused items, one failed page-text item, zero recorded repeated items or restarts. At 05:07:41 no claimed 2027 D74 proof rows for this cohort. Other stalled claims unknown. 220 proofs unfinished after retries. Scheduler 133/3 failures in the 05:22 snapshot. Earlier 410 tasks not moving, validator-batch 96 failures, stale 3 Dec 6/11 alert, Queues HTTP 500 and timeouts `PWGB6M` then `3WCMU2` and `KAAU4V` unresolved. Two PC diagnostic joins reached their own five-second cap. No retry. Full stock and sibling attribution rely on lane evidence. |
| Ownership and readers | Recovery last posted 22:39 on 13 Dec under -11, no claim or timer. COORD-S1 replied 22:45. UNSW v23 qualified only, Bond and Melbourne held. No confirmed restart. Batches 13–16 unclaimed including Sydney dry runs, UniSQ and four Batch 15 deadlines. Batch 16 unchanged, 27 proposed Adelaide English component corrections and three already-filled controls. No writer. The 108 potential component values add no priority gain. Require owner, audience, edition, full hashes, mapping, protections and receipts. |
| Timing | COORD-S1 chained :01/:21/:41. Checks 04:21:41, 04:41 incomplete, 05:01, 05:21:50 and 05:41:46, next declared 06:01. S1-Build requested :10/:30/:50, confirmed hourly :10 under the scheduler minimum. Eight evidenced runs 22:10 through 05:10:46. [Run 62](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/053e775b94c485a75cca14fbf9778ba1e70ec223/snapshots/20261213-1813-run62) 05:13:13, coverage refresh incomplete, report headed 05:15. Next declared 06:10. Silence alone cannot establish a missed run or outage. |
| Measurement | [Diagnostic list](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/src/ui-v1/AdmissionDiagnosticsView.jsx) at 05:27, seven-day calendar reason, 28 IDs shared over first two pages of 50, including ar:8401 (094743E). 736 displayed positions yielded 668 distinct trace IDs and 71 codes. Incomplete for attribution. S1-Build to reproduce with a fixed cohort and test paging and export. Keep this separate from closed hours. |

**Control boundary.** The 05:41 update is lane-reported. The PC comparison used signed-in screens, one hourly export, retained records and offline metadata only. Preserve maintenance DRAINING, paused university-evidence-steps, ownership, budgets, evidence, decisions and approvals. No SQL, database queries, RPC, probes, source re-reads, capture, replay, production, Pilot or settings changes, extra timers or inferred approvals. Missing evidence is unknown.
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
