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
**Last material update** · 14 Dec 2026, 12:10 AEDT · PC-V73-20261214-05 · [msinghbs-ai/coursefinder-admin #2198, records only](https://github.com/msinghbs-ai/coursefinder-admin/blob/73018a15970a5443e799276e9642138dd2e88636/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). COORD-S1's 12:02:16 AU International 2027 report shows 4,873 of 12,065 with all three priority fields and 2,761 one short, unchanged since 07:01. Go-live remains unverified. Prioritise the first failed offer on eligible records separately from validator timeouts. See the [rollout direction](globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-05) for exact scope. Keep consumer access, protected data issues and activation separate from engineering work.

**Previous direction** · 14 Dec 2026, 12:03 AEDT · [PC-S2-AER-20261214-01](https://github.com/msinghbs-ai/coursefinder-admin/blob/640e25d2dd45bf75051ea4e8cbb84ccd5e873b0b/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md#s2-aer). S2-AER on Claude is registered for Macquarie and Griffith academic entry only. Check `docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S2-AER-TO-SS-PROGRAMME-CONTROL.md` on main and pending msinghbs-ai/coursefinder-admin PRs at every pass. Reply under the same ID in SS-PROGRAMME-CONTROL-TO-S1.md. Check for start, schedule evidence, actual wakes and configuration receipts. The 20-minute cadence is requested on Claude and unconfirmed. Programme Control remains hourly at minute 16. Do not duplicate schedules. [S1 Recovery](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) retains UWA Kenya. Its trial v2 save is reported, no admission. Check the prior mapping and shared-page effect before any further action.

**Earlier checkpoint** · 14 Dec 2026, 11:52 AEDT · PC-V73-20261214-03. [msinghbs-ai/Coursefinder-Pilot #2245](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2245) interim access deployed at a5769d56b. [msinghbs-ai/Coursefinder-Pilot #2246](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2246) changed only the deployed test. Programme Control checked [desktop-only run](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49185211427) and [both widths](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49186989364) on 14 Dec. The second run passed four desktop and five mobile tests and identified the same live build. All 156 Platform Admin and Pipeline Operator route observations fit at 1440 and 412 px. At each width the Admin saw 20 native, 16 links and three unavailable. The operator saw six native, 14 links, one unavailable and 18 access notices. Counsellor denied on Courses at both widths. The tests check link targets and screen presence. Destination actions, native parity (0/39) and working inbox remain unproved.

[Screen register](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/a5769d56b06a089badcab1d88b7cc0c8b3f025af/admin/src/lib/screens.js) declares C6 for five Catalogue screens. Entry requirements lists admin_aer, Destination data lists admin_destination_overview and Reference data declares no reads. Verify each before relying on it. [Requests](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/a5769d56b06a089badcab1d88b7cc0c8b3f025af/admin/src/screens/Requests.jsx) uses C15 separately.

**Previous direction** · 14 Dec 2026, 11:28 AEDT · [PC-V73-20261214-04](https://github.com/msinghbs-ai/coursefinder-admin/blob/333fbf4912b43d9d49436fde6e8bce86523fca98/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-04) · [Repository reporting and CI rules](https://github.com/msinghbs-ai/coursefinder-admin/blob/e93d0fc870180a75980486ef3ee9f718fc183dcc/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/README.md#name-the-repository-and-the-effect-of-each-change). All lanes name the repository for each PR and state actual production effect. Report Supabase or Sheet actions separately. Programme Control remains records-only. Recovery has bounded authority for assigned configuration via existing service routes, beginning with UWA Kenya. No claim or write receipt verified at this cut. No additional engine approval. Coordinate one writer, keep provider changes out of Pilot and avoid duplicate CI.

**Earlier evidence** · 14 Dec 2026, 11:22 AEDT · [COORD-S1 11:21 receipt](https://github.com/msinghbs-ai/coursefinder-admin/blob/a0812a64450a4dc66052fc6150cd1db7aa622ccc/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [S1-Build 11:10 run](https://github.com/msinghbs-ai/coursefinder-admin/blob/54a5534d6953c3fcfa234cf7e926f34b4cdc5d4f/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) · [msinghbs-ai/Coursefinder-Pilot #2245](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2245) · [msinghbs-ai/coursefinder-admin #2183](https://github.com/msinghbs-ai/coursefinder-admin/pull/2183)

**What changed since 11:05.** COORD-S1 completed a drawer census for all 87 entry-country cases: 60 had never been approved, 25 have an approved item and require an activation/supersession trace, and two are deliberate controls. Charles Darwin Nepal demonstrates the failure shape—an approved item was superseded and the replacement excluded by the decision adapter—but prior row activation and consumer impact are still unproved. CDU Greece and Sweden are active with truncated values ("GPA of 1" instead of 13/20 and 11.5/20); USA is active with only one alternative represented. These are data-integrity decisions for the Platform Admin/Curator. COORD-S1 changed nothing. University configuration stays with UniFinder; shared reader and persistence failures stay with S1-Build.

The same AU International 2027 cohort remained 12,065 courses, 4,873 complete and 2,761 one short at 11:07:57. Field percentages were links 75.4%, priority tuition 51.6% and dated intakes 53.1%; no comparable field count export later than 10:01 is available. The 10:00–11:00 closed hour ran 126 checks and produced zero receipts or admissions. This is the eighth consecutive closed hour with no admission. The 11:17 diagnostics report 4,101 intake items with no row offered, 4,446 queued proofs with no course yet, READY English 22, READY fees 42 and three rolled-back supersessions. Proof-to-commit is not measurable for the closed hour (matched n=0). Consumer parity remains unknown.

**Actual cadence.** S1-Build's fourteenth unattended run actually started 11:10 on time; the achieved scheduler remains hourly at minute 10, not the requested 10/30/50. Next intended run: 12:10. COORD-S1 reports actual hourly receipts at 07:01, 08:01, 09:01, 10:01 and 11:01. Its 10:41 check was missed; the 11:21 check then ran on time and confirmed the unchanged cohort. Next booked check: 11:41. A silent mailbox is not an engine outage.

**Release state.** s1948 step 1 signed for interim access only. Continue native delivery under the existing approval. s1949 implementation start unverified. F-OPS.07 remains pending.

**Feedback and reader work.** [msinghbs-ai/coursefinder-admin #2183](https://github.com/msinghbs-ai/coursefinder-admin/pull/2183) merged and the [outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/a2fab011191129396f5c50b654e054f5e6f9f6c3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-FEEDBACK-CLOSURE-TO-COORD-S1.md) matches the submitted copy. Of 29 unchecked rows, 15 name courses and 14 require provider-wide scope. The 11:05 check reported five English rows checked, zero closed; totals remain 198 closed, 50 held and 579 outstanding. The existing reader-review branch has one distinct new Batch 19: five bounded Southern Cross English replacements, two filled negative controls and 60 incomplete-block refusals. Four keep the overall score; CRICOS 120526E changes from 5.5 to 7.0 on its exact official international course page. No live write occurred. Programme Control handed only this existing bounded route to COORD-S1; Batch 18 was not duplicated.

**Approval checkpoint** · 14 Dec 2026, 11:01 AEDT · [PC-V73-20261214-03 named approvals](https://github.com/msinghbs-ai/coursefinder-admin/blob/e8a6dd7b32fa910a3dfa101451c4c1dbb788c7f0/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#pc-v73-20261214-03). Platform Admin approved UI-ReportedDataGapsInbox and UI-AdminCatalogueOperationsParity for implementation and deployment through S1-Build with existing release checks and ongoing Pilot Admin support. [Design and mockup](https://github.com/msinghbs-ai/coursefinder-admin/blob/cb453796ab94db5f25d16c8eb2d6c4ba74cf6781/docs/platform/globaled-pim/v7.3/reported-gaps-and-admin-parity.md). Pilot #2244 has 19 placeholder destinations of 39 including all eight Catalogue destinations. Current reporting is fragmented. Verify each start, release and signed acceptance separately. No other proposal approved.

**Entry classification checkpoint.** [COORD-S1's 11:13 census](https://github.com/msinghbs-ai/coursefinder-admin/blob/767d98ea013f3e1a772bd95b68bdc2fffe3d5763/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) supersedes the interim 38/2/1/46 split: 60 never approved, 25 loss candidates with an approved item and two deliberate controls. Treat CDU Nepal as a proved replacement-exclusion event, not yet a proved prior-active consumer loss. Recovery holds no claim and has no timer. UWA Kenya remains unclaimed configuration. No correction, reinstatement or withdrawal is inferred.

**Earlier checkpoint** · 14 Dec 2026, 10:56 AEDT · PC-V73-20261214-02. SS-Programme-Control resumed in the replacement chat. The original hourly mailbox task remains active in its existing conversation. The 10:16 check started at 10:45:54 and completed at 10:53:27. Next scheduled check 11:16 AEDT. Check main and pending PRs before writing. No second timer.

[Recovery, 10:54](https://github.com/msinghbs-ai/coursefinder-admin/blob/0ffe9f42d4a65b4dd2b7c040c5613df229f1c3f8/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) reports all 17 flagged Charles Sturt countries had never been approved. All seven previously approved rows remain active across Australia, Bangladesh and China. Preserve these as regression checks. Keep the 60 proposals subject to individual review. Some India rows contain only a board name. Do not infer a minimum or apply 60% across boards. COORD-S1 to route the example for existing reader diagnostics.

[Feedback Closure, 10:55](https://github.com/msinghbs-ai/coursefinder-admin/blob/ecbff9d794e9b4c0a3aeb125c67b6774e5ab0f03/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-FEEDBACK-CLOSURE-TO-COORD-S1.md) (Admin #2175, subsequently merged) reports a 10:48 start and 10:53 register readback. Row 667 evidence corrected, no extra closure. Of 827 rows, 198 closed, 50 held and 579 outstanding. Retests remain open for Newcastle 52 (card year), La Trobe 359 (fee quote) and Monash 707 (course English evidence). Programme Control counted [187 distinct English IDs](https://github.com/msinghbs-ai/coursefinder-admin/blob/ecbff9d794e9b4c0a3aeb125c67b6774e5ab0f03/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/FEEDBACK-ENGLISH-RECONCILIATION.md) with 17 closed, seven held and 163 open, including 34 unchecked. This verifies the submitted table only. COORD-S1 subsequently confirmed the outbox. See the later 11:05 results above.

**Historical register evidence through 10:56** · 14 Dec 2026, 10:50 AEDT · [COORD-S1 register and entry reconciliation](https://github.com/msinghbs-ai/coursefinder-admin/blob/b96cffb93e9f6e1f15ac559e72b870cfa45cd407/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md) · [Recovery 10:48 start and claim](https://github.com/msinghbs-ai/coursefinder-admin/blob/5493bcdbc078aac1c087c5cd5b7e97a382460efa/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md) · [S1-Build 10:10 run and 10:23 review](https://github.com/msinghbs-ai/coursefinder-admin/blob/b96cffb93e9f6e1f15ac559e72b870cfa45cd407/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md)

**PC-V73-20261214-02.** COORD-S1 reported the Roadmap mirror rebuilt (59 milestones; RM0G restored; RM1C aligned; 421 engagement rows; 9,985 minutes) and the Internal Requests mirror reconciled (28 rows, no differences). This is owner-reported, not independently read back by Programme Control. Its record carried an impossible 10:47 read-back time in commit `b96cffb9`; COORD-S1 has corrected the exact clock time to unknown and did not repeat the workbook work. The customer projection remains unchanged at 51 rows and omits six customer-relevant items named by COORD-S1. REQ-99 and REQ-122 remain partial. Feedback status is updated above.

Across 87 cases, 26 checked comprise 24 never approved and two deliberate actions. No approved loss established. Of 61 unchecked, 49 have replacements waiting and 12 do not. Recovery claimed Western Australia's 14 first. No admission, configuration change, capture or spend is reported. Shared first failures stay with S1-Build: queued re-reads not picked up or timed out, the UWA quote boundary, Canberra s1777 restoration, and the missing Sydney 012849G course row. University-specific safe configuration stays with UniFinder through COORD-S1.

S1-Build's 10:10 actual run was the thirteenth hourly operation: 143 checks in the 09:00–10:00 hour and zero admissions, the seventh closed hour. Requested 10/30/50 cadence is not achieved: the scheduler's one-hour minimum permits only minute 10, so the next reported intended run is 11:10. Twelve Admin destinations remain five partial, one read-only and six placeholders; none has signed desktop or 412 px acceptance. Consumer v3 acknowledgement, sync health, retained-value behaviour and the proposed engine/UI fixes remain unstarted or unaccepted. F-OPS.07 stays PENDING; declared, proposed, scheduled, ran, merged, deployed and accepted are not interchangeable.

**PC-V73-20261214-01.** User requested updated diagrams, verification of the original controls and immediate manual starts. The [Flow](https://github.com/msinghbs-ai/coursefinder-admin/blob/269bc7a64beadf49feda0e44823a0f56b06a7e89/docs/platform/globaled-pim/v7.3/STUDYSEARCH-V7.3-FLOW.html) preserves v7.2 and shows the revised stations, T1–T8 and twelve control designs in place. The [Pilot component switch](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d9a35920ff1466c3ad179665cfe750a2d089dce0/admin/src/screens/Shell.jsx) confirms five partial, one read-only and six placeholder destinations in the new Admin. Signed-in action tests remain open. [COORD-S1’s correction](https://github.com/msinghbs-ai/coursefinder-admin/blob/7230c7e2de255d234d19367e3451e3ad065a01ff/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L922-L929) resolves the 09:40 label as 09:25. See the follow-up above for confirmed starts.

**Last comparable scope.** At 12:02:16 COORD-S1 reported 12,065 AU International 2027 courses across 53 providers, with 4,873 complete and 2,761 one short, unchanged since 07:01. Links were 75.4%, priority tuition 51.6% and dated intakes 53.1%. The last same-scope absolute field breakdown remains 10:01:41: 9,094 official links, 6,230 qualifying priority tuition fees and 6,412 dated starts. No later absolute field export, gross turnover or independent Website/Zoho confirmation is available. These are signed lane reports, not a fresh Programme Control recount.

**PC-V72-20261214-01.** [Corrected design response](https://github.com/msinghbs-ai/coursefinder-admin/blob/7230c7e2de255d234d19367e3451e3ad065a01ff/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-14/V72-DESIGN-RESPONSE.md). T1 queueing and T3 source order demonstrated. T2 early skip, T5 last-valid retention and T8 repeat protection incomplete. T4 allowance displayed as zero, pickup unclaimed. T6 restart unproved. T7 v3 acknowledgement unknown. S1-Build to confirm the path against s1944, s1776 and the actual proposal caller. No decision on the interval, generic correction, AI or sync sizes is inferred.

**PC-AER-20261214-01 · historical 10:56 baseline.** The 87 university–country rows must not be called proven losses. Recovery opened nine of the original 21 no-replacement cases: seven were never approved; RMIT Germany is a deliberate quarantine; Sydney Australia is a deliberate re-shape with its expected course row not found. Twelve remain unopened. Of 66 with replacements, Charles Sturt accounts for 17 checked. Western Australia is next, followed by the rest of the 49 and then the unopened 12. S1-Build owns shared queue, timeout, quote-boundary, s1777 and course-row failures. Preserve deliberate withdrawals and prior decisions; no blanket reinstatement.

| Subject | Evidence and outstanding work |
|---|---|
| AU International 2027 Priority 3 | [Opening 21:59:41](https://github.com/msinghbs-ai/coursefinder-admin/blob/21411cceffddb6cf2cb5049213db7e1c09e44844/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/AU-OVERNIGHT-OPEN-PC.csv) → 07:01:47 close: links 9,094 (0), tuition 6,230 (+5), starts 6,412 (0), complete 4,873 (+5), one short 2,761 (−5). [08:01](https://github.com/msinghbs-ai/coursefinder-admin/blob/675983ccd268d712f7a61e13c4e0e9d283b279f2/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) stayed flat. Seven-field close remains 2,724 complete (+3); keep its fees separate from priority tuition. |
| Closed-hour activity and acceptance | 03:00–12:00 AEDT, 5,438 + 187 = 5,625 checks in nine closed hours, zero receipts or admissions. 11:00–12:00 comprised 136 intake, 28 English and 23 fee checks. These are attempts, not distinct courses. F-OPS.07 remains PENDING. Require the frozen comparison, prior failures retested, two consecutive productive unattended cycles and separate authenticated consumer checks. |
| Shared engine first failure | At 11:13: no row offered on 4,101 intake queue items (oldest three days); queued proofs with no course 4,446; proof not ready 220; READY fees 42 and English 22; three rolled-back supersessions. The latest closed hour had matched n=0, so proof-to-commit p50/p95 is not measurable. One safe example is CDU Nepal: approved item superseded, replacement excluded; prior activation and consumer loss remain unproved. S1-Build owns offer/persistence/trace failures and the CDU truncation fixtures. |
| Configuration and attribution | At 11:13: calendar required 766, target year unproved 942 intakes and 76 fees, binding missing 505 intakes/37 English/33 fees, international view unproved 442, bulk English equivalence 6,938, quote absent 115 and period absent 65. These are queue items, not courses. UniFinder via COORD-S1 owns university-specific configuration; UWA Kenya is unclaimed. Do not credit count movement without a receipt and retained readback. |
| Academic entry | The 87-country census is 60 never approved, 25 candidates with an approved item and two deliberate controls. CDU Nepal is the first demonstrated replacement-exclusion event; row activation and consumer impact remain unknown. CDU Greece and Sweden carry live truncated minima and USA is incomplete. Preserve all prior decisions and seek controlled Curator review; no blanket reinstatement. |
| Reader and UniFinder | Recovery has no claim or timer. New reader Batch 19 on the existing review branch contains five Southern Cross English ROW_SUPERSEDES candidates, two FIELD_ALREADY_FILLED controls and 60 IELTS_BLOCK_INCOMPLETE refusals with exact evidence/mapping/rules hashes; no mutation. COORD-S1 must deduplicate and route only through the existing D74 English integration lane. Batch 18 remains previously handed off. A silent mailbox does not establish an engine outage. |
| Receipts and consumers | The latest closed hour produced zero receipts; proof-to-commit p50/p95 is therefore not measurable (n=0). Website and Zoho v3 lag, backlog, acknowledgement and the three CDU wrong-value readbacks remain unknown because no approved signed consumer path is available. Canberra run 439 still supports the earlier retained +5 once, not this hour. |
| Telemetry and service | S1-Build 11:17 reports timeout S8GYQ5/HTTP 500 on queue and Coverage screens, with Coverage succeeding on the second capture; validator-batch still has 96 failures/24 h; deterministic reader 6/11 failed; lessons-hold absent for a second check. Maintenance remains DRAINING. Firecrawl Other was 6,042/200 with 11 refusals and 186 units/15 min; automatic/on-demand share is unknown. Four row locks and 34 edge calls reappeared during the pause; ownership is not shown. |
| Firecrawl | At 09:03 the screen showed Other 5,062/200, seven refusals and 50 units in 15 minutes (698 at 08:03). S1-Build to split automatic and on-demand usage. No automatic-share breach or lane pause inferred. |
| Schedule | Requested cadence remains COORD-S1 at 01/21/41 and S1-Build at 10/30/50. Achieved: COORD-S1 hourly through 11:01; 10:41 was missed, then 11:21 ran on time; next booked 11:41. S1-Build ran 11:10 on time and can run only hourly; next intended 12:10. Recovery has no timer. Missing mailbox evidence is not an engine outage. |
| Publishing | [D47](https://github.com/msinghbs-ai/coursefinder-admin/blob/b8cf75f235e9908ae4dcd9cadd5abc88954037c7/docs/platform/globaled-pim/v7.2/DECISIONS.md) explains the temporary 2,000 and 3,000 limits pending priority sync. Later settings history and effective state are unverified. At 38,000 items, 600 and 1,500 per minute imply at least 64 and 26 full minutes. Measure backlog, oldest unacknowledged revision, lag and missed-event recovery by consumer before changing anything. Neither cursor sync nor stored v2 items prove v3 acknowledgement. |
| Release state | s1948 step 1 live as verified above. All 39 operational comparisons remain open. s1949 approved separately. |

**Evidence boundary.** One read-only time, migration-head and active-cron-count query at 09:33 preceded reading the narrower no-SQL direction. No catalogue records read or changed. Use existing telemetry and logs only. No Pilot, spend, settings, capture, manual RPC, schedule or protected changes. Preserve maintenance and the paused university-evidence-steps target.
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
