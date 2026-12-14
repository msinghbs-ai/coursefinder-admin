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
**Last material update** · 14 Dec 2026, 14:57 AEDT · [PC-V73-20261214-16](https://github.com/msinghbs-ai/coursefinder-admin/blob/3a12eb4ceeaf8a8590c336bbed68f0cfd4c19fb8/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-16). Corrected month-only exclusions. Signed Courses shows no exact commencement or intake year on 082919G, 079778G and 068968D. Verify the current exact gap, preserve unsafe offer holds. Historical join yields 116 candidates with link and fee present on 13 Dec. Keep -15 offline restrictions and decision point.

**Earlier checkpoint** · 14 Dec 2026, 14:54 AEDT · [PC-V73-20261214-15](https://github.com/msinghbs-ai/coursefinder-admin/blob/054e97d7b53989f0eaf18fc7cf5b5e579269e884/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-15) · [offline design](https://github.com/msinghbs-ai/coursefinder-admin/blob/99750e28edcc73b0e2e7fabac986493684385499/docs/platform/globaled-pim/v7.3/ADMISSION-SHADOW-PREVIEW.md). S2-Admission-Shadow approved for isolated local development only. Verify actual pickup separately. No push or deployment. S1-Build retains sole integration. At 16:00 AEDT compare eligible evidence and first failed stage. Pilot intake correction deployed 14:45 (run 49207507266). AU 14:48 priority complete 4,873/12,065. UNSW 442 only tuition missing. No inference of new admissions. Preserve -14 conditions.

**Earlier checkpoint** · 14 Dec 2026, 14:44 AEDT · [PC-V73-20261214-14](https://github.com/msinghbs-ai/coursefinder-admin/blob/04cb075be8f46ddddb2d110a905ecdd9a4c1c2a7/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-14). S2-AER Decision G is approved once only if still deferred, max 5 credits, no new captures or bypass. Check its outbox before any action. Decision M remains unapproved due to shared collection and proposal scope. Engine-ReadySelectionTrace approved only if signed release 4 leaves eligible jobs unexplained. Feedback records #2203 merged and verified. COORD-S1 and Recovery to join existing queue IDs to dated missing fields. NULL decisions can be counted as other courses. No evidence of a fresh gain or consumer parity. Keep restoration and protected controls held.

**Earlier checkpoint** · 14 Dec 2026, 14:29 AEDT · PC-V73-20261214-13 · source scope: committed GitHub Admin mailboxes, signed lane evidence already recorded there, Pilot PR/branch/CI metadata and existing signed Admin screens only. Programme Control made no SQL, database query, RPC, provider probe, source-page read, capture, Pilot, production, setting, schedule or protected-data change.

**Outcome.** The 14:01 hourly operation actually ran, but production delivery remains stalled. COORD-S1's signed 14:04:12 AU International 2027 snapshot is still 12,065 courses across 53 providers, 4,873 priority complete, 2,724 complete across all seven fields and academic entry present on 45.9%. During 13:00–14:00 the engine performed 335 checks (300 links, 19 fees, 16 intakes) and produced **zero receipts and zero admissions**. This is the eleventh consecutive closed hour without an admission. COORD-S1 refreshed the same cohort again at 14:22:33: 4,873/12,065 priority complete, zero newly admitted and zero measured regressions. The requested hourly cadence is therefore running; productive admission is not. F-OPS.07 remains **PENDING**.

**What changed since 13:58.**

1. [s1950 release 3, Pilot #2250](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2250) merged at 14:10:24 AEDT as [ee01a90b](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/ee01a90b31032694b61411f32e5f9e40e9b55d68). Security, test evidence, frontend build and rolled-back migration rehearsals passed before merge. It adds the selector condition for a due READY key. Deploy-on-merge run 49203457118 and Deployed UAT run 49203701904 succeeded; the latter finished at 14:13:30 and Admission diagnostics showed release 20261217070000. Release 3 is therefore **merged and deployed with signed UAT**, but it is not end-to-end accepted: the selector result is not yet in a correctly timestamped committed integrator return and no admission followed.
2. [s1951 Engine-ValidatorBatchBound, Pilot #2248](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2248) is live. Scheduled jobs at 13:37 and 13:52 both succeeded, but no validated-receipt increase, backlog fall or admission gain is recorded. Two successful firings prove scheduling recovery only; they do not meet F-OPS.07.
3. The Platform Admin's 13:58 **Engine-IntakeRowIdentity** approval has been picked up. Pilot branch [engine/intake-row-identity](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/engine/intake-row-identity) is one commit ahead of main with migration 20261217080000 and a contract test. It changes new, unchecked intake items to resolve the writer's exact CRICOS identity and leaves non-unique rows unresolved. [Pilot #2251](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2251) opened at GitHub 14:19:55 and is in PR with a passed rolled-back rehearsal. It is not merged or released. Its Admin record claims a 14:20 start under a 14:35 heading merged at 14:19:34, so those stated times are not accepted; the branch and PR prove implementation exists. The approved shared-page, single-course, no-match, retry, filled, locked, rollback and no-duplicate cases remain acceptance requirements. **Engine-EntryRowPersistence is approved but has no branch or PR at this cut.**
4. [Recovery #2233](https://github.com/msinghbs-ai/coursefinder-admin/pull/2233) rechecked the first binding example, ar:185 / 0102074, on signed Admin screens. The course already holds intakes and Website v3 serves the field; the proposed calendar row also lacks printed semester/day proof. It is excluded from a missing-field recovery. This proves that release 2's 54 binding failures, and the wider 92 configuration-condition rows, are **candidates**, not 54 or 92 eligible gains.
5. [COORD-S1 #2232](https://github.com/msinghbs-ai/coursefinder-admin/pull/2232) opened the queue register: 4,143 intake keys have no row offered; 742 keys resolve to 263 distinct courses and 3,401 have unresolved identity. The oldest queued item is 13 Dec 19:33; the newest arrival is 14 Dec 11:28; admissions from this register are zero. These are queue keys, not courses or gains, and overlap the frozen cohort. At 14:13, queued proofs without a course rose 4,637→4,761 and mapping-version-not-qualified intakes rose 135→257. The +124/+122 movements appear to be the same 14:02 wave, so they must not be added. This is new input stopping at configuration, not a delivered gain.
6. Academic-entry recovery started at 14:05. S2-AER's Macquarie heading-sections configuration and one scoped $0 stored-page sweep, and Griffith's one paid provider-page re-read, are recommendations only. No approval, mapping, job, capture or production change follows from this checkpoint.
7. Release 3 explains 10 of 52 never-offered READY keys as provider type outside the fast path. Forty-two remain unexplained; ar:5542 is a 2026 negative control because the selector is running 2027. Release 4 is proposed to separate prior-year keys. Engine-ReadySelectionTrace is only a proposed measurement scope after that split; no approval is granted or requested by this checkpoint.
8. [Recovery #2238](https://github.com/msinghbs-ai/coursefinder-admin/pull/2238) proved the four available release-2 examples (Alphacrucis, RMIT, SAE and Western Sydney) already hold intakes; three sibling courses are also complete. None is a gain. Recovery prepared [the 15-record Curator pack](https://github.com/msinghbs-ai/coursefinder-admin/blob/4f0d8fb68ebb4ffe55ab4d247eda0c59fe791296/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/AER-LOST-ENTRY-CURATOR-PACK.md), but nothing is restored. Important corrections: Curtin Viet Nam's short value omits an SAT/ACT condition; Curtin's stored document is named 2026 and needs 2027 applicability checked; CDU's source column says “New recommendation” and needs Curator confirmation.

**Frozen cohort correction.** Release 2 split 197 of 200 no-offer intake keys into 104 FIELD_ALREADY_FILLED, 54 binding missing, 19 target-year unproved, 15 calendar approval required, four international-view unproved and one ADMITTED; three further keys had no page decision. The configuration-condition subtotal is **92, not 93**, and Recovery shows it is not an eligible-gain count. Do not route a provider correction until the exact course drawer proves the field is missing, the evidence belongs to that course, the year/audience match and the protected binding/calendar controls permit it.

**Known path and first failures.**

| Item | First failed stage / status | Safe example | Owner and next action |
|---|---|---|---|
| Fresh priority admission | No fresh receipt in 13:00–14:00; eleven zero-admission hours | none available | S1-Build: deploy/read release 3, then prove first selected, offered, decided, committed and validated key |
| Intake identity | Page-bound course used instead of row's resolved CRICOS; implementation started, not released | ar:180: queued 080523K, decision for 059113D | S1-Build: finish Engine-IntakeRowIdentity under -12 and return exact fixtures plus signed live evidence |
| READY selection | Release 3: 52 never offered; 10 excluded by provider type, 42 still unexplained | ar:5542 is a 2026 fee and cannot be selected in active year 2027 | S1-Build: release 4 must separate prior-year controls; only then decide whether Engine-ReadySelectionTrace is needed |
| Provider configuration | 92 sampled condition rows; exact eligible count unknown | four of four available examples already hold intakes; none is a gain | Recovery through COORD-S1: obtain the per-key provider/course list before further examples; no mapping or protected decision by inference |
| Entry retention | 15 previously approved country rows proved lost on re-read | Curtin UK; CDU Singapore/Nepal | S1-Build: implement approved Engine-EntryRowPersistence after the current serial release; restoration remains Curator work |
| Consumer delivery | ar:6683 / 099434M Website v3 field served; Zoho per-field delivery unknown; drawer freshness is course-wide | tuition A$44,500, 2027 | COORD-S1: obtain the existing read-only Website and Zoho monitoring keys and verify the same receipt/value; do not infer display parity |

Proof-to-commit p50/p95 and matched n, throughput of eligible records, receipt identity for the closed hour, retries/no-ops by exact course, stalled claims, unassigned work and authenticated Website/Zoho parity remain unknown. At 14:13 Course coverage returned Refresh incomplete, timeout RPKSKF and HTTP 500 had spread across Queues & yield, Platform health and Coverage; this is an observability/access fault, not evidence of zero coverage. Missing or incomparable evidence is not zero.

**Requested versus achieved cadence.**

| Lane | Requested/declared | Actually evidenced | Next |
|---|---|---|---|
| COORD-S1 | :01/:21/:41 | 14:21:35 actually fired; cohort refreshed 14:22:33, unchanged | 14:41 intended, not yet evidenced |
| S1-Build telemetry | hourly :10; :30/:50 unsupported | 14:10 check actually started 14:11:03; screens captured 14:13:24; entry written 14:16 | 15:10 intended; the integrator's 14:15 heading and Admin #2235's 14:35 heading are future-labelled records, not execution times |
| S1-Build engineering | approved named scopes | s1950 r3 deployed; s1952 intake-identity [Pilot #2251](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2251) open, rehearsal passed; persistence not started | finish #2251 CI/release evidence, then stage persistence |
| S2-AER | :06/:26/:46 chained one-shots | 14:06 wake actually ran 14:11:19 after the recovery return; 14:26 wake ran 14:26:37; no data change | 14:46 booked; Decisions M/G supersede A/B and remain proposed |
| Recovery | no timer | 14:05 start; signed ar:185 trace written 14:13:21 | continue the 19/15/4 examples on claim; silence is not an engine outage |

Scheduled, actually ran, merged, deployed and accepted remain distinct. S1-Build's 14:15 heading was committed at 13:59:58, and Admin #2235's 14:35 heading was merged at 14:19:34 AEDT; neither heading is an execution receipt. GitHub commit time and explicit start receipts are the reliable times.

**Release acceptance.** Do not accept s1950 release 3 or s1952 from a merge alone. Release 3 must be deployed and show the selector gate on the fixed cohort. Engine-IntakeRowIdentity must preserve row evidence/ordinal, refuse ambiguous or contradictory identity, make no retroactive reassignment, and pass the approved controls. Engine-EntryRowPersistence must retain the last approved value without double-active rows and preserve authorised withdrawal. End-to-end acceptance still requires comparable before/after gains, previous failures retested, two consecutive **productive** unattended cycles, retained canonical values, and separate authenticated Website and Zoho results for the same IDs.

**Other unresolved work retained.** The fifteen entry losses are not restored. Recovery has prepared a per-record Curator pack, with the Curtin 2026-applicability, Viet Nam SAT/ACT and CDU recommendation-column cautions preserved. UWA Kenya v2 remains trial configuration only; prior-version and multi-country preservation remain unresolved. CDU Greece and Sweden truncations, USA incompleteness and Feedback row 169 remain protected Curator issues. Feedback totals remain 827 / 198 closed / 50 held / 579 outstanding; [Admin #2203](https://github.com/msinghbs-ai/coursefinder-admin/pull/2203) is still open and no later accepted closure is on main. The reader-review branch still ends at Batch 19; no distinct new reader draft exists. Pilot s1948 provides interim links but native Admin parity remains unproved. The Drive roadmap/request mirrors remain owner-reported rather than independently read back. v7.3 Flow exists; the production controls for early skip, last-valid retention, repeat protection, restart and consumer acknowledgement remain incomplete or unproved.

**Owners and next actions.**

1. **S1-Build:** correct the future-labelled telemetry record; return actual 14:10 evidence. Use the signed s1950 release-3 read to return the selector exclusions. Complete [Engine-IntakeRowIdentity Pilot #2251](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2251) under -12, then implement approved Engine-EntryRowPersistence serially. Do not count queue removal as data delivered.
2. **COORD-S1:** retain the queue register, record only missing-field candidates proved on the exact course, identify existing authorised Website/Zoho access without issuing keys and verify the first fresh retained priority gain. Route binding/calendar decisions separately; no implied approval.
3. **Recovery/UniFinder:** the four proposed values stay held, but review course gaps under -16. Continue only when a per-key provider/course list or a new claimed code is available; do not infer the remaining 88 candidates or make a mapping/protected decision.
4. **S2-AER:** Use -14 for Griffith only. Macquarie remains on hold.
5. **Programme Control:** verify release-3/release-4 selector results, Pilot #2251 fixtures/release, persistence pickup, correctly timestamped telemetry and end-to-end consumer evidence at the next material pass.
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
