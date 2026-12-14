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
**Last material update** · 14 Dec 2026, 15:54 AEDT · [PC-V73-20261214-17](https://github.com/msinghbs-ai/coursefinder-admin/blob/f95b6655c00cb58d11c77baae0195a415766bce4/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-17) · [Flinders/RMIT course list](https://github.com/msinghbs-ai/coursefinder-admin/blob/f2888c0392f30f15eac0df60ddda0680b8dfa19c/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/RECOVERY-FLINDERS-RMIT-QUEUED-CODES.csv). COORD-S1's 15:41 check found no Recovery claim. Recovery is manual. Confirm actual pickup before counting it staffed. S1-Build deployed persistence (msinghbs-ai/Coursefinder-Pilot #2253, deploy 49212614878). All 52 unoffered keys explained, trace approval inactive. UI work remains. 263 confirmed dated gaps, 117 showing 2027 fees, no proof of safe admission. Last comparable coverage 15:05:05 at 4,873, later refresh incomplete. Feedback #2251 merged at 15:52 AEDT. No change to authority or production hold.

**Earlier checkpoint** · 14 Dec 2026, 15:18 AEDT · source cut: COORD-S1 actual 15:01:23 / signed refresh 15:05:05, S1-Build engineering 15:00, S1-Build telemetry actual 15:10:59 / screens 15:13:12, Feedback Closure 15:05 and GitHub PR/CI state at 15:18. Sources are committed Admin records, [COORD-S1 #2250](https://github.com/msinghbs-ai/coursefinder-admin/pull/2250), [S1-Build #2245](https://github.com/msinghbs-ai/coursefinder-admin/pull/2245), [S1-Build telemetry #2252](https://github.com/msinghbs-ai/coursefinder-admin/pull/2252), signed Admin screenshots recorded by those lanes, Pilot PR/CI metadata and the existing frozen cohort. Programme Control made no SQL query, database/RPC call, provider probe, source-page read, capture, Pilot/production/settings change or schedule change.

**Outcome.** The requested hourly operation ran, but it still did not deliver a net priority-field gain. The fixed AU International 2027 cohort remains **12,065 courses / 53 providers; 4,873 priority complete; 2,724 complete across all seven fields; academic entry present on 45.9%**. During 14:00–15:00 the engine performed **837 checks and created 14 write receipts, all official links** (QUT 10, Swinburne 4), but link coverage stayed 75.4% and priority complete stayed 4,873. The receipts are therefore real activity with **net gain 0**; whether each was a re-point or re-confirmation still needs receipt trace. This is the twelfth consecutive closed hour with no net priority gain. F-OPS.07 remains **PENDING**, not failed solely from a silent mailbox and not passed from merges or receipts.

**What materially changed since 14:57.**

1. **s1950 release 4 is merged and live, not accepted.** [Pilot #2252](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2252) merged at 14:57:35 as [176ec007](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/176ec007a69f496993fb86f9686eab4507b4edbc). Deploy-on-merge, Security gates and Deployed UAT succeeded; Admission diagnostics shows release `20261217090000`. Its committed prior-year/current-year split for the READY queue is still absent. The conditional **Engine-ReadySelectionTrace** approval in PC-V73-20261214-14 is therefore not yet triggered.
2. **s1952 Engine-IntakeRowIdentity is merged and live, but its effect is unmeasured.** [Pilot #2251](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2251) merged at 14:45:15 as [789f294](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/789f2949087582688856eac0da08cc0f569f71fe), with migration `20261217080000` and successful deployment evidence. It applies to new intake proofs. COORD-S1's 15:06 export contains the same **4,143 no-row-offered intake keys** as 14:07, with the same set identity and oldest item at 13 Dec 19:33. No new eligible intake proof was shown resolving this hour, so no success or failure may be inferred from the flat queue.
3. **s1953 Engine-EntryRowPersistence is built but blocked in CI.** [Pilot #2253](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2253) is open, not merged and not deployed. Its rolled-back rehearsal, Security gates and frontend build passed, and seven local fixtures cover replacement, signed-in withdrawal, rollback, retry and human replacement. Auto-merge stopped at 15:01 because `test-evidence-shard (6/6)` failed. S1-Build owns correction and must not claim retention or restoration before the PR is green, merged, deployed and accepted.
4. **Validator scheduling improved without proved delivery.** s1951's `validator-batch` succeeded at 13:37, 13:52, 14:07, 14:22, 14:37 and 14:52. Six consecutive successes prove the schedule is firing; validated receipt counts, backlog reduction and retained admissions are still absent from the signed screens.
5. **The 15:15 telemetry found broader observability faults.** Course coverage returned “Refresh incomplete” for the second hour. Timeout reference `YD9QC2` and HTTP 500s appear on Queues & yield, Scheduled jobs and Coverage. Under the long-running DRAINING state, edge worker calls rose 26→72 and `catalogue.*` locks 1→5; the only named catalogue lock is a RowShareLock on `catalogue.providers`, so no catalogue write is inferred. These are S1-Build observability/service-health actions, not proof that the engine is down or that coverage is zero.
6. **Feedback Closure found no new admission to accept.** [Admin #2251](https://github.com/msinghbs-ai/coursefinder-admin/pull/2251) records a 15:05 check of four more closed rows with zero regressions and no fresh admission. It is open at this cut. Feedback totals remain **827 total / 198 closed / 50 held / 579 outstanding**; ar:6683 / 099434M still lacks source/receipt/per-field acceptance evidence and Zoho per-field delivery remains unknown.
7. **PC-V73-20261214-16 corrected the candidate interpretation.** Western Sydney 082919G, RMIT 079778G and Charles Sturt 068968D have month labels but no exact commencement date and year on the signed course view, so they are unsafe candidates, not already-filled gains. The historical 13 Dec join found 263 queued codes: 116 then had link+fee, 137 link only, one fee only and nine neither; it is historical triage, not a current eligible count. COORD-S1 routed RMIT 079778G to Recovery; no correction is authorised by inference.

**Comparable fixed-cohort result.**

| Measure | Previous comparable | Latest comparable | Net |
|---|---:|---:|---:|
| AU International 2027 courses | 12,065 | 12,065 | 0 |
| Priority complete | 4,873 | 4,873 | 0 |
| Complete across all seven fields | 2,724 | 2,724 | 0 |
| Academic entry present | 45.9% | 45.9% | 0 pp |
| Closed-hour write receipts | 0 | 14 links | +14 activity |
| Closed-hour net priority gain | 0 | 0 | 0 |
| No-row-offered intake keys | 4,143 | 4,143 | 0 |
| Measured losses | 0 | 0 | 0 |

The signed S1-Build screen could not independently refresh Course coverage at 15:13, so the latest cohort values are **reported by COORD-S1 from its signed 15:05:05 refresh**, not independently reverified by Programme Control. Missing or incomparable evidence is unknown, never zero.

**First failed stages and ownership.**

| Item | First failed stage / status | Safe example | Owner and next action |
|---|---|---|---|
| Fresh retained priority gain | 14 link receipts did not change coverage | QUT/Swinburne receipt set; exact per-receipt reason untraced | S1-Build: trace selected → offered → decided → committed receipt identity and explain re-point/re-confirmation |
| READY selection | READY fees 42 and English 30 remain never offered; current-year eligibility not yet committed | ar:5542 remains a 2026 negative control | S1-Build: return release-4 year split; only eligible unexplained jobs activate the approved selection trace |
| Intake identity | s1952 live; no new eligible proof observed; 4,143-key set stationary | ar:180 remains the known sibling-identity reproduction | S1-Build/COORD-S1: wait for a new proof, then show exact CRICOS identity, writer receipt and retained result |
| Entry retention | s1953 PR red and not deployed; 15 proved losses remain unrestored | Curtin UK; CDU Nepal/Singapore | S1-Build: fix failing evidence shard, merge/deploy, then retest approved fixtures; Curator owns any restoration |
| Provider configuration | Mapping-version-not-qualified intakes 257; target-year-unproved 946; international-view-unproved 479/10; bulk-equivalence English 7,141 | RMIT 079778G exact dated intake gap | Recovery/UniFinder via COORD-S1: prove exact course/year/audience and controls before a mapping or protected decision |
| Observability | Coverage refresh failed twice; timeout/500 spread; validated receipts absent | timeout `YD9QC2` | S1-Build: repair/read back signed screens and publish validated receipt counts per validator firing |
| Consumer delivery | Website/Zoho lag, backlog and same-receipt parity unavailable | ar:6683 Website field previously served; Zoho unknown | COORD-S1: use an existing authorised read-only path and compare the same receipt/value; do not infer parity |

Proof-to-commit p50/p95 and matched n remain unmeasurable (**n=0 matched this hour**). Eligible throughput, retries/no-ops by exact course, stalled claims, unassigned work and authenticated Website/Zoho parity are also unknown. “Queued proofs with no course” increased 4,761→4,764; “already filled” intake queue items increased 5,318→5,430; fees/English “left to sweep” increased 3,660/3,374→3,747/3,441. These are queue items, not distinct courses or gains, and must not be added to the frozen cohort.

**Requested versus achieved cadence.**

| Lane | Requested/declared | Actually evidenced | Next / interpretation |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | 15:01:23 actual; signed cohort refresh 15:05:05; 15:06 queue export | 15:21 intended; cadence achieved, gain not achieved |
| S1-Build telemetry | hourly :10; :30/:50 unsupported | 15:10:59 actual start; screens 15:13:12; entry 15:15 in [Admin #2252](https://github.com/msinghbs-ai/coursefinder-admin/pull/2252) | 16:10 intended |
| S1-Build engineering | approved named scopes, serial integration | release 4 and s1952 live; s1953 open/red | fix #2253 evidence shard; return release-4 split and receipt trace |
| S2-AER | :06/:26/:46 chained one-shots | 14:46 return committed: Griffith Decision G held because guards were not established; Macquarie Decision M remains unapproved | 15:06 was declared; no later committed receipt at this cut. Silence is not an outage |
| Feedback Closure | hourly | 15:05 actually ran; no admission accepted; four regressions checked, zero found | 16:05 intended |
| Recovery/UniFinder | no follow-up timer confirmed | RMIT 079778G newly routed under PC-V73-16; no production correction recorded | work only a claimed, exact provider/course field; no timer or silent mailbox proves an engine outage |

Declared, acknowledged, scheduled, actually ran, merged, deployed and accepted remain distinct.

**Release acceptance.** Release 4 and s1952 are deployed but **not end-to-end accepted**. s1953 is only proposed in an open PR. F-OPS.07 still requires a fixed before/after cohort, first-failed-stage and event trace, previous failures retested, two consecutive **productive** unattended cycles, retained canonical values and separate authenticated Website and Zoho results for the same IDs. The 14 receipts with zero coverage gain do not satisfy that bar.

**Standing decisions and unresolved work retained.**

- PC-V73-20261214-14 permits one bounded Griffith stored provider-page read only if it is still deferred and every stated guard is established; max five credits, no new capture or bypass. S2-AER reported those guards missing and correctly did not submit it. Macquarie remains unapproved.
- PC-V73-20261214-15 permits Engine-AdmissionShadowPreview only as isolated local development/tests in S2-Admission-Shadow: no push, PR, CI, deployment, shared-file or production change. No GitHub pickup is expected from that boundary; compare its offline result at the declared 16:00 checkpoint. S1-Build remains sole integration owner.
- The fifteen entry losses are not restored. The Curator pack remains held with the Curtin 2026-applicability, Viet Nam SAT/ACT and CDU recommendation-column cautions.
- UWA Kenya v2 remains trial configuration only; prior-version and multi-country preservation remain unresolved. CDU Greece/Sweden truncations, USA incompleteness and Feedback row 169 remain protected Curator issues.
- The reader-review branch still ends at Batch 19; no distinct new reader draft exists. Pilot s1948 gives interim Admin links, not native UI acceptance.
- Drive request/roadmap/feedback mirrors remain owner-reported rather than independently read back. v7.3 Flow exists, but production early-skip, last-valid retention, repeat-loop protection, restart and consumer acknowledgement remain incomplete or unproved.

**Owners and next actions.**

1. **S1-Build:** fix [Pilot #2253](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2253)'s failing evidence shard; return release-4 current/prior-year READY counts; trace the 14 link receipts; repair the repeated coverage refresh/timeout path; provide validated receipt counts, `lessons-hold` failures and the four `SUPERSEDE_ROLLED_BACK` cases before another writer pass.
2. **COORD-S1:** keep the 4,143-key register identity stable; verify the first new s1952 intake proof and first retained priority gain; obtain existing authorised Website/Zoho evidence for the same receipt; route exact provider configuration only through Recovery/UniFinder.
3. **Recovery/UniFinder:** investigate RMIT 079778G and other claimed rows using existing signed evidence. Preserve holds where exact date/year, audience, binding, calendar or mapping qualification is absent.
4. **S2-AER:** keep Griffith held unless all PC-V73-14 guards can be established; Macquarie remains unapproved.
5. **Programme Control:** no duplicate mailbox instruction is added because the new S1-Build actions are already recorded in its own outbox. Recheck #2253, release-4 selector evidence, s1952's first eligible input, the 16:00 offline comparison and consumer parity at the next material pass.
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
