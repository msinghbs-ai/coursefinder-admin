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
**Last material update** · 14 Dec 2026, 17:25 AEDT · [PC-V73-20261214-20](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-20). Source cut: COORD-S1 actual 17:01:22 / AU snapshot 17:01:48 / queue 17:03, then actual 17:21:29 / signed traces 17:22–17:24; S1-Build actual 17:10:49 / signed screens 17:12:56 / record 17:15; S1-UniFinder-Recovery actual 17:02:28; S2-AER actual through 17:06:32; Pilot merge and Deployed UAT through 17:19:56; GitHub main and open PRs 17:23. Sources are committed Admin records, their recorded signed-in screen evidence, current Pilot PR/CI metadata and the successful Deployed UAT job. Programme Control made no SQL or database/RPC call, provider probe, source-page read, capture, Pilot/production/settings write, protected decision or schedule change.

**Outcome.** The fixed AU International 2027 cohort remains **12,065 courses / 53 providers; 4,873 priority complete; 2,724 complete across all seven fields; academic entry present on 45.9%**. The last explicitly comparable one-short count is 2,761; it was not repeated at 17:01, so no newer value is inferred. The closed hour 16:00–17:00 ran **137 checks** (intakes 111, fees 26; evidence 74, already filled 42, conflict 21) and produced **zero receipts and zero admissions**. This is the **fourteenth consecutive closed hour without a net priority gain**. Queue size was unchanged at 4,149. F-OPS.07 remains **PENDING**.

**What changed since the 17:08 checkpoint.**

1. **Release 5 is merged, deployed and evidenced; it is not admission-accepted.** [Pilot #2254](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2254) merged at 17:16:35 as [1203a10](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/1203a10122a67f40cda832e5b6664b8f317fe1b9). Deployed UAT run [49225978939](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49225978939), job 151438386036, passed at 17:19:56. Its signed rank-6 read used a frozen seven-day window and changed no data.
2. **The first exact post-s1952 trace is now measured.** COORD-S1 traced `ar:21876`, Sydney 0100200 intakes 2027: queued at 15:30 as new and not backfilled, but run 1201 made no writer decision and settled `NO_ROW_OFFERED` by **prior_judgement**. The proposed value “Research Period 2” also has no date, so Rule B would stop it even if offered. The prior-judgement path is a shared S1-Build question; the absent date is an evidence stop.
3. **The broad cohort confirms identity is the dominant stop but does not replace the exact six-key work.** In the capped 200-key intake no-row-offered cohort, 197 first failed at identity and 3 at offer. Safe broad-cohort example `ar:180`: queued 080523K, resolved to 059113D, then one no-row-offered attempt. The “updated since s1952” view was capped at 200 keys: 196 unchanged and 4 decision. One of the exact six new keys is now traced; the other five remain to classify.
4. **No retained entry event has yet been observed.** The deployed diagnostic reports **entry rows kept by s1953: 0**. This is an observed zero for that view, not evidence of a lost approved value. The fifteen historical losses remain unrestored.
5. **Controls now have precise traces.** `ar:6683` (Canberra 099434M fees 2027) reached the writer after three attempts and was admitted at A$44,500 per year; the course list matched and Website v3 served the tuition. Zoho per-field parity remains unknown and commit time is not recorded. Held conflict `ar:146` (ANU 118565E fees 2027) reached the writer and was held as `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING` for Layer 4. The ready cohort had 72 keys: 52 never offered for explicit selector exclusions (42 reporting year 2026, 10 provider type outside the fast path) and 20 without a unique course; the oldest excluded wait was 1,306 minutes.
6. **Recovery has genuinely started.** [Admin #2264](https://github.com/msinghbs-ai/coursefinder-admin/pull/2264) records 17:02:28 pickup: Flinders 35 claimed, RMIT 34 queued, read-only. The earlier “already filled” interpretation was withdrawn. The lane still has no timer, so silence outside a pasted task is not an engine outage.
7. **S2-AER closed Decision G without submitting.** [Admin #2267](https://github.com/msinghbs-ai/coursefinder-admin/pull/2267) records actual wakes at 16:26:39, 16:47:08 and 17:06:32. Griffith remains deferred under the 3 Dec pause; the available copy is 29 Oct rather than the approved 6 Dec target and five rows were already approved on 24 Nov. No read, job, spend or write occurred. Macquarie remains unapproved.
8. **CSU attribution is closed, status is not.** [Admin #2263](https://github.com/msinghbs-ai/coursefinder-admin/pull/2263) traces 117253G, 117250K and 107739A to a manual publication revert, not a shared writer or CSU configuration. Feedback rows 795, 797 and 798 remain Retest required pending authorised evidence of official international availability. [Feedback PR #2260](https://github.com/msinghbs-ai/coursefinder-admin/pull/2260) is still open.
9. **Service evidence changed but did not prove an outage.** Queued proofs without a course increased 4,764→4,784. Timeout reference is now `WR3WE3`; Queues & yield still returns HTTP 500 and the Pipeline yield table is empty. Displayed `catalogue.*` locks improved 17→1, scheduler failures 9→8 and validator failures 86→82. The closed hour nevertheless had no eligible input against the writer: 74 evidence stops, 42 already-filled and 21 conflicts.
10. **One Build record is future-labelled.** Admin #2268 was merged at 17:09:05 but is headed 17:25 and claims a later main read. It is not evidence of a 17:25 execution. COORD-S1 accepted its content at 17:23 while recording the clock conflict; S1-Build's 17:15 telemetry assigned the heading correction to the integrator.

**Comparable fixed-cohort result.**

| Measure | Previous comparable | Latest comparable | Net / status |
|---|---:|---:|---|
| AU International 2027 courses | 12,065 | 12,065 | 0 |
| Priority complete | 4,873 | 4,873 | 0 |
| Complete across all seven fields | 2,724 | 2,724 | 0 |
| One short | 2,761 | not repeated at 17:01 | unknown |
| Academic entry present | 45.9% | 45.9% | 0 pp |
| Closed-hour receipts / admissions | 54 / 52 screen in prior hour | 0 / 0 | activity 0; net gain 0 |
| No-row-offered intake keys | 4,149 | 4,149 | 0; old 4,143 and six newer keys unchanged |
| Fixed-cohort measured decreases | 0 | 0 | 0 |
| Feedback offering-status regressions | 3 reopened | 3 remain open | no new regression |

The fixed-cohort values are **reported from COORD-S1's signed screens**, not independently re-queried by Programme Control. S1-Build's 17:12 coverage screen was the broader all-country default (13,343 courses / 4,964 complete) and is not comparable. Missing, stale, restricted or incomparable evidence is unknown, never zero.

**First failed stages, examples and ownership.**

| Item | First evidenced stop / safe example | Owner and next action |
|---|---|---|
| Exact post-s1952 test | `ar:21876` / 0100200 settled by prior judgement without a writer decision; its value also lacks a date | S1-Build: determine whether reuse of the prior judgement for a new proof is intended; COORD-S1: classify the other five exact keys |
| Broad intake cohort | identity 197/200; `ar:180` queued 080523K but resolved 059113D | S1-Build: explain identity divergence without substituting the capped cohort for the exact six |
| Entry retention | s1953 deployed; kept-event count 0 | S1-Build: wait for and evidence the first real keep event; Curator retains restoration authority |
| Historical success control | `ar:6683` admitted A$44,500; course list and Website v3 match; Zoho and commit time missing | PC-V73-19 control closed; do not infer full consumer parity |
| Held conflict | `ar:146` reached writer and was held for native fee conflict / missing key | Layer 4 policy owner; not writer unavailability |
| Provider configuration | Recovery claimed Flinders 35 then RMIT 34 | Recovery/UniFinder via COORD-S1: use existing evidence, return blockers; no configuration save granted |
| CSU feedback | manual publication revert; official offering status unknown | Feedback Closure: preserve retests; no new source read |
| Observability | `WR3WE3`, HTTP 500, empty yield table; queued proof rows +20 | S1-Build: reconcile telemetry and validated receipt counts |
| Consumer parity | no approved read-only Website/Zoho result for the same receipt/value | COORD-S1 / Platform Admin: existing authorised access only; no inference |

Proof-to-commit p50/p95 remain unmeasurable for the closed hour (**matched n=0**). The deployed control shows a receipt but not commit time. Exact retries/no-ops, stalled claims outside the visible cohorts, unassigned work and authenticated consumer parity remain unknown. Queue classes overlap and must not be added to course counts.

**Requested versus achieved cadence.**

| Lane | Requested / declared | Actually evidenced | Next / interpretation |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | 17:01:22 fired; 17:21:29 fired; signed traces 17:22–17:24 | -19 trace return complete; remaining five exact keys continue |
| S1-Build telemetry | hourly :10; :30/:50 unsupported | 17:10:49 actual; screens 17:12:56; record 17:15 | next declared 18:10 |
| S1-Build engineering | named approved scopes only | release 5 merged 17:16:35; Deployed UAT passed 17:19:56 | exact six-key return and first keep event remain |
| Recovery/UniFinder | manual, no timer | 17:02:28 started; Flinders claimed, RMIT queued | continue only within existing read-only task |
| S2-AER | :06/:26/:46 chained one-shots | actual through 17:06:32; Decision G closed with no submission | no extra G action; Macquarie held |
| Feedback Closure | hourly | 16:06 actual; PR #2260 still open | retest only after owner evidence |
| S2-Admission-Shadow | local only, no timer | 15:48–16:05 returned via Platform Admin; 14/14 Node checks | completed locally; no push, PR, CI or production action |

Proposed, acknowledged, scheduled, actually ran, merged, deployed and accepted remain distinct.

**Release acceptance.** Release 5's observability is deployed and its targeted UAT read passed. That accepts the diagnostic display only. s1952 and s1953 are **not end-to-end accepted**: no comparable priority gain, no first retained-entry event, no exact six-key closure, no two consecutive productive unattended cycles and no authenticated Website/Zoho parity. The fourteenth zero-gain hour does not meet F-OPS.07.

**Standing decisions and unresolved work retained.**

- The fifteen entry losses remain unrestored. Curtin 2026 applicability, Viet Nam SAT/ACT and CDU recommendation cautions stay with the Curator pack.
- UWA Kenya v2 remains trial configuration only. CDU Greece/Sweden truncations, USA incompleteness and official CSU offering status remain unresolved.
- Engine-AdmissionShadowPreview remains local-test-only under PC-V73-15/-16; S1-Build remains sole integrator.
- The reader-review branch still ends at Batch 19, commit `bb7ccd4` (14 Dec 10:01 AEDT). No distinct new reader draft exists; do not duplicate the separate drafting task.
- Drive request, roadmap and feedback mirrors remain owner-reported rather than independently read back. v7.3 Flow exists, while early skip, repeat protection, restart and consumer acknowledgement remain incomplete or unproved.

**Owners and next actions.**

1. **COORD-S1:** PC-V73-19's control/blocked/held return is acknowledged and closed. Continue only the other five exact new keys; verify both consumers after a retained gain.
2. **S1-Build:** use `ar:21876` as the minimal prior-judgement reproduction; reconcile whether a new proof can be settled from an earlier judgement. Also reconcile `ar:180` identity divergence, the remaining exact keys, first s1953 keep event, timeout/yield defect, queued-proof increase and validated receipt counts. Correct the future-labelled #2268 heading. No new branch from Programme Control.
3. **Recovery/UniFinder:** continue the claimed Flinders then RMIT review within existing read-only authority and report through COORD-S1.
4. **S1-Feedback-Closure:** keep rows 795/797/798 reopened until official status and signed Portal/Admin state are reconciled; merge/read back #2260 when its own controls permit.
5. **Programme Control:** recheck the next actual COORD-S1 return, Recovery findings, exact six-key outcomes, first keep event, Feedback #2260 and consumer parity. Do not create a duplicate timer, reader task or approval.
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
