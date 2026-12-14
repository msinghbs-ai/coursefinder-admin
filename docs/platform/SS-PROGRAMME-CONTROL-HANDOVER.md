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

Follow the restart steps and Master Plan §3b. Read and reply through the correct files in https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox. Check current PRs, evidence and existing schedules before continuing the next authorised action. Use telemetry and logs only, no SQL. Preserve owners, holds and approvals. Update the same handover on material changes. Report what changed, what is blocked and who acts next.

Standing Platform Admin mandate PC-V73-20261214-06. Read the current mailbox README section "Approval requests and mailbox timing" every engagement. For a decision, lead with the system, full owner/repository, linked PR or proposed name, owner and exact action. State purpose, live effect, risk, evidence and rollback. Recommend a choice first, then alternatives and consequences. Separate development, merge, deployment and runtime authority. For a service action state "No PR required" when applicable. For an already authorised action state "No action needed" and verify the result. Compare scheduled times with actual reads, main SHAs and merge times. Use Australian English.
```

## Current checkpoint

<!-- PC-CHECKPOINT:START -->
**Last material update** · 14 Dec 2026, 16:24 AEDT · [PC-V73-20261214-18](https://github.com/msinghbs-ai/coursefinder-admin/blob/401606757935232fdf462dffbc3d4e884fa48c1f/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-18). Source cut: COORD-S1 actual 16:01:38 / AU snapshot 16:02:21, S1-Build telemetry actual 16:10:49 / screens 16:13:06, S2-AER actual through 16:06:41, Feedback Closure actual 16:06 and GitHub main/PR/CI at 16:24. Sources are committed Admin records, signed lane screenshots recorded there, current Pilot PR/CI metadata and [Feedback PR #2260](https://github.com/msinghbs-ai/coursefinder-admin/pull/2260). Programme Control made no SQL or database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, schedule change or protected decision.

**Outcome.** The fixed AU International 2027 cohort remains **12,065 courses / 53 providers; 4,873 priority complete; 2,724 complete across all seven fields; academic entry present on 45.9%**. The last explicitly comparable one-short count is 2,761; the 16:02 return did not repeat it, so no newer one-short value is inferred. During 15:00–16:00 the engine performed **576 checks and produced 54 official-link receipts** (Victoria University 44, Sydney 9, Southern Cross 1), while the signed card showed 52 admitted. Link coverage stayed 75.4% and the official-page total stayed 24,072, so these are re-points or re-confirmations with **net priority gain 0**. The two-receipt mismatch remains unreconciled. This is the **thirteenth consecutive closed hour without a net priority gain** after the 02:00 Canberra cycle. F-OPS.07 remains **PENDING**.

**Material changes since the 15:54 checkpoint.**

1. **Three feedback rows regressed and were reopened.** [S1-Feedback-Closure #2260](https://github.com/msinghbs-ai/coursefinder-admin/pull/2260) records rows 795, 797 and 798: CSU 117253G, 117250K and 107739A. They were closed on 9 Dec as not open to international students; signed Admin and Portal now show all three open to international students with 2027 fees, and the course records show 10 Dec 17:39 updates after closure. The lane correctly set them to **Retest required**, preserved history and made no source or catalogue change. Feedback totals become **827 / 195 closed / 50 held / 582 remaining** after merge. The first failed stage is unknown: university configuration, catalogue writer or another shared route. [PC-V73-20261214-18](https://github.com/msinghbs-ai/coursefinder-admin/blob/401606757935232fdf462dffbc3d4e884fa48c1f/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-18) routes classification through COORD-S1, then either Recovery/UniFinder or S1-Build. No re-close from the catalogue flag alone.
2. **The first post-s1952 intake keys arrived.** The no-row-offered intake queue increased **4,143→4,149** at 15:30: two keys each for 0100200, 068924E and 000704A. The old 4,143-key set is unchanged and the oldest item remains 13 Dec 19:33. These are the first new intake queue items since Engine-IntakeRowIdentity went live at 14:45. Their identities are resolved, but the signed screen does not prove that each is the writer's own row. Current first failed stage is **offer none**; admission, retention and consumer checks were not reached. S1-Build owns the six-key trace under PC-V73-17/-18.
3. **Engine-EntryRowPersistence is merged and deployed, but not production-accepted.** [Pilot #2253](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2253) merged at 15:29:05 as [fa5755d](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/fa5755dddaca86578b42aec36f448cee0a1fa050). Deploy-on-merge 49212614878, Security gates 49212617300 and Deployed UAT 49212868543 succeeded; signed diagnostics shows release `20261217100000`. The first `keep_last_approved` event is not visible, the fifteen proved losses are not restored, and no live before/after retention comparison exists. It is deployed, not accepted.
4. **The conditional READY selector trace is no longer required.** S1-Build explained all 52 never-offered READY keys: 42 are 2026 records outside the 2027 selector and 10 are excluded provider types; zero eligible unexplained keys remain in that frozen sample. Do not branch Engine-ReadySelectionTrace unless a later signed current-year eligible record remains unexplained.
5. **Coverage access recovered, with scope caution.** S1-Build's Course coverage refreshed at 16:12:57 after two failed hours, but its default capture was all countries / 61 providers and is not comparable to the AU 53-provider cohort. The AU result above is COORD-S1's signed 16:02:21 read. Missing Website/Zoho receipt and lag views remain unknown.
6. **Service-health defects remain observable.** Timeout `WJ28D6` appears on Queues & yield, Scheduled jobs and Coverage; Queues & yield still logs HTTP 500 and the Pipeline yield table is empty. Under DRAINING, the displayed `catalogue.*` lock count increased 5→17 although the row list shows only one RowShareLock on `catalogue.providers`; the count/list discrepancy needs S1-Build reconciliation. Edge worker calls fell 72→0 and Course coverage recovered, so this is not evidence of an engine outage.
7. **Recovery has not picked up PC-V73-17.** The 69 Flinders/RMIT course codes remain unclaimed; Recovery's last committed return is 14:25. COORD-S1 escalated this at 16:04. The mailbox is silent, not proof of a platform outage, but there is no actual owner start or next run. The separate S2-Admission-Shadow offline comparison has no return at this cut and is not assumed started.
8. **S2-AER cadence is evidenced and unchanged.** Wakes actually ran at 15:06:47, 15:26:45, 15:46:42 and 16:06:41. Griffith Decision G remains held because the required signed source facts are absent; Macquarie Decision M remains unapproved; admitted 0 and spend US$0.00. Next declared wake 16:26.

**Comparable fixed-cohort result.**

| Measure | Previous comparable | Latest comparable | Net / status |
|---|---:|---:|---|
| AU International 2027 courses | 12,065 | 12,065 | 0 |
| Priority complete | 4,873 | 4,873 | 0 |
| Complete across all seven fields | 2,724 | 2,724 | 0 |
| One short | 2,761 | not repeated at 16:02 | unknown, no inference |
| Academic entry present | 45.9% | 45.9% | 0 pp |
| Closed-hour link receipts | 14 | 54 export / 52 screen | activity +40; net links 0 |
| Closed-hour fee/intake/English receipts | 0 / 0 / 0 | 0 / 0 / 0 | 0 |
| No-row-offered intake keys | 4,143 | 4,149 | +6 new; old set unchanged |
| Fixed-cohort measured decreases | 0 | 0 | 0 |
| Feedback offering-status regressions | 0 newly found | 3 reopened | outside priority-count comparison |

The cohort values are **reported and signed by COORD-S1**, not independently re-queried by Programme Control. S1-Build independently captured a broader default scope only. Missing, stale, restricted or incomparable evidence is unknown, never zero.

**First failed stages and owners.**

| Item | First failed stage / safe example | Owner and next action |
|---|---|---|
| Fresh retained priority gain | 54 link receipts; no official-page or completeness increase | S1-Build: reconcile 52 vs 54 and trace selected→offered→receipt identity; classify re-point/re-confirmation |
| First s1952 test | six resolved intake keys reached offer-none; exact writer-row identity not visible | S1-Build, read by COORD-S1: trace 0100200, 068924E and 000704A through identity, offer, decision and writer |
| Entry retention | s1953 live; first keep event unknown; 15 historical losses unrestored | S1-Build: show first live `keep_last_approved` event and approved controls; Curator retains restoration |
| CSU regression | three course flags changed after feedback closure; source/config/writer cause unknown | COORD-S1: trace the 10 Dec 17:39 event; route configuration to Recovery/UniFinder or shared fault to S1-Build |
| Provider configuration | 69 Flinders/RMIT candidates unclaimed; target-year-unproved intakes 952; mapping-version-not-qualified 257 | Recovery/UniFinder via COORD-S1: claim exact courses, prove course/year/audience/evidence and return blockers; no inferred date |
| Observability | `WJ28D6`, empty yield table, lock count/list mismatch | S1-Build: reconcile signed telemetry and provide validated receipt counts |
| Consumer parity | commit time and Website/Zoho checks “Not recorded” | COORD-S1: use existing authorised read-only paths for the same receipt/value; do not infer parity |

Proof-to-commit p50/p95 and matched n remain unmeasurable (**n=0 matched this closed hour**). Eligible throughput, exact retries/no-ops, stalled claims, unassigned work outside the recorded candidates and authenticated Website/Zoho parity remain unknown. Queue-item classes must not be added to course counts: target-year-unproved intakes 952, bulk-equivalence-not-clean English 7,320, binding missing 520/42/35 and international-view-unproved 479/13 are overlapping operational classes.

**Requested versus achieved cadence.**

| Lane | Requested/declared | Actually evidenced | Next / interpretation |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | 16:01:38 actual; AU refresh 16:02:21; queue export 16:03 | 16:21 intended; no committed receipt yet at this cut |
| S1-Build telemetry | hourly :10; :30/:50 unsupported | 16:10:49 actual; screens 16:13:06; entry 16:15, merged [Admin #2261](https://github.com/msinghbs-ai/coursefinder-admin/pull/2261) | 17:10 intended |
| S1-Build engineering | named approved scopes only | s1952 and s1953 live; all 52 READY exclusions explained | trace six new intake keys and first keep event; no READY-trace branch |
| Recovery/UniFinder | no confirmed timer | last return 14:25; PC-V73-17 list still unclaimed at 16:04 | owner pickup required; silence is not engine outage |
| S2-AER | :06/:26/:46 chained one-shots | four actual wakes through 16:06:41; no data action | 16:26 declared |
| Feedback Closure | hourly | 16:06 actual; nine regression checks; three reopened | 17:05 declared; recheck only after owner result |
| S2-Admission-Shadow | isolated local comparison, no timer | no return/start evidence | not assumed started; no GitHub artefact expected under its boundary |

Scheduled, actually ran, merged, deployed and accepted remain distinct.

**Release acceptance.** s1952 and s1953 are deployed but **not end-to-end accepted**. F-OPS.07 still requires comparable improvement, traceable events, previous failures retested, two consecutive productive unattended cycles, retained canonical values and separate authenticated Website/Zoho results for the same IDs. The 54 receipts with zero coverage gain do not satisfy that bar. The three CSU regressions are a material acceptance defect, but attribution to a particular engine release is not yet proved; keep them open rather than marking an unrelated release failed by inference.

**Standing decisions and unresolved work retained.**

- PC-V73-14's bounded Griffith stored read remains held because S2-AER cannot establish the required facts; no submission occurred. Macquarie remains unapproved.
- Engine-AdmissionShadowPreview remains local-test-only under PC-V73-15: no push, PR, CI, deployment, shared file or production action. S1-Build remains sole integrator.
- The fifteen entry losses remain unrestored. Curtin 2026 applicability, Viet Nam SAT/ACT and CDU recommendation cautions stay with the Curator pack.
- UWA Kenya v2 remains trial configuration only. CDU Greece/Sweden truncations, USA incompleteness and the protected CSU offering-status question remain unresolved.
- The reader-review branch still ends at Batch 19; no distinct new reader draft exists. It is 103 commits ahead and 740 behind main at this cut.
- Drive request/roadmap/feedback mirrors remain owner-reported rather than independently read back. v7.3 Flow exists, but early-skip, repeat protection, restart and consumer acknowledgement remain incomplete or unproved.

**Owners and next actions.**

1. **COORD-S1:** trace the three CSU 10 Dec changes under their original feedback IDs; read the six new intake traces at the next actual check; record Recovery pickup or continued silence; verify the first retained gain and both consumers.
2. **S1-Build:** reconcile the six s1952 keys, first s1953 keep event, 52/54 receipt mismatch, lock count/list discrepancy, timeout/yield defect and validated receipt counts. No Engine-ReadySelectionTrace branch.
3. **Recovery/UniFinder:** pick up PC-V73-17's 69 Flinders/RMIT list. If COORD-S1 classifies CSU as configuration, claim only the three exact codes and prepare a bounded tested suggestion from existing evidence; no production change by implication.
4. **S1-Feedback-Closure:** keep rows 795/797/798 reopened and preserve history until official status and the changed writer/configuration path are reconciled.
5. **Programme Control:** recheck Feedback #2260 merge/readback, COORD-S1's 16:21 return, Recovery pickup, the six-key trace, s1953's first live event and consumer parity. No duplicate timer or approval.
<!-- PC-CHECKPOINT:END -->

## Standing approval and timing mandate

[Decision format and schedule](globaled-pim/v7.2/coord-s1/mailbox/README.md#approval-requests-and-mailbox-timing) · PC-V73-20261214-06. Check S1 and S2 at each pass, distinguish intended cadence from confirmed starts and preserve the existing Programme Control task. The [msinghbs-ai/coursefinder-admin #2200 decision](https://github.com/msinghbs-ai/coursefinder-admin/pull/2200) records written approval to implement and deploy Engine-ValidatorBatchBound and UI-AdmissionDiagnosticsCohort under release controls. Neither approval grants a separate production admission call. Southern Cross Batch 19 remains held. No Pilot PR is required to invoke an existing service. A row limit alone cannot guarantee four particular course identities.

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
