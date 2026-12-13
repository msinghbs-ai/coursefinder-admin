# Australian course delivery handover for COORD-S1 and S1-Build

**SS-Programme-Control · 13 December 2026 · Melbourne time · RM0 · F-OPS, F-FEE, F-INT and F-DISC**

## Consolidated release recommendation for 13 December

**Decision for the Platform Admin.** Reuse [Pilot #2165](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2165) for its existing, speed-only API scope. Use **one new Pilot PR** named `Engine-C23-Recovery` for the dispatcher guard (C2), bounded C23 readback, checkpointing, monitoring and regression coverage. Keep both with S1-Build, qualify in parallel where safe and release one at a time. Use one coordinated Admin release record for these scopes with separate evidence for each. The approval proposed in chat takes effect only if the Platform Admin sends it in S1-Build’s chat. This document grants no authority.

[Live P0 register](../globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [13:42 checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/blob/084ecd2a5b23ee5a850b608167260ec4955f3b8c/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [P0 conditions C1–C6](../globaled-pim/v7.2/coord-s1/2026-12-13/P0-DESIGN-REVIEW.md) · [OD3 cohort SQL](../globaled-pim/v7.2/coord-s1/2026-12-13/OD3-ONE-FIELD-COHORTS.sql) · [Pilot Rule 0 and G3](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/CLAUDE.md) · [Master Plan §3b](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).

### Evidence for action

- At 13:42 AEDT, 9 of 51 completed lane A ticks since the pause failed, all in C23. The most recent 15 averaged 103.3 seconds. Zero C23 batch checks had committed. There were 745 outstanding batches and a configured limit of 1,000. The first batch has three receipts. The largest has 149. A batch limit alone cannot bound the cost of an individual batch.
- The C23 selection in `security.d74_c23_record_v1` includes both done and stopped batches with a receipt. The count reconciles as **744 done batches with 6,947 distinct receipts plus one stopped fee batch with one receipt**, or 745 batches and 6,948 receipts. All 6,948 have a control event and a row ID that passes the function’s format check. Distinguish recorded checks from passed checks. Include the stopped case without re-admitting its fee.
- At 13:43 AEDT the production bodies of both `public.website_v2_course` overloads matched the **before** hashes in #2165 (190f74ae and f667a4ea). A read-only comparison for 117609F returned the same single course ID. The original identifier search took 619.273 ms and filtered out 34,827 rows. The candidate took 5.398 ms. These are single execution plans for the lookup, without full API serialisation or C23. They establish a concrete opportunity and do not predict end-to-end speed.
- #2165 was still open. Its last automated merge attempt stopped on a then-failing main UAT check. Check the current main status. Its migration 20261214050000 was absent and behind the live head 20261216230000 as at 13:44. Refresh it in that PR with a fresh monotonic migration slot, reconcile current guards, G3 approval, baseline and all intervening changes. Preserve signatures, error behaviour, match precedence, duplicates, country-specific entry data and full payloads. Repeat the mixed-identifier comparison and authenticated UAT. Keep the API shape and field-selection policy unchanged. No second lookup implementation. If G3 is blocked, move the independent scheduler work forward.
- At 13:43:52 AEDT the narrower eligibility query confirmed 4,855 of 12,065 complete and 2,775 missing one field. Links 9,094, fees 6,209 and dated intakes 6,411. A combined query timed out. The detailed 118 and 62 are the last ranked snapshot and should be refreshed before processing. COORD-S1 at 13:42 recorded the UNE claims cleared and 508 moved pages pending.

### S1-Build execution and finish criteria

1. Deliver C2 and C23 together. Bound by actual remaining time, row cost and batch count. Include failures in estimates. Preserve fair rotation and progress on large batches. Deduplicate identical readbacks where the full context matches. Checkpoint completed work across real transaction boundaries. Demonstrate with an injected slow row, interruption, overlapping runners and restart that unrelated results survive, an incomplete batch cannot pass and a retry cannot duplicate work. Test the oldest, largest and stopped batches. Use existing controls and worker routes. A temporary one-batch Settings trial, if chosen by the Platform Admin, needs measured runtime, a review point and a safe ramp. One batch every ten minutes cannot be the permanent drain rate.
2. Start the authorised OD3 work from stored evidence immediately alongside engineering. Recount and process the first 118 candidates and 62 verification cases, then proceed through the five link gaps, schedule/calendar matches and configuration across the 53 providers. Use the below priorities and six source checks. Resolve via the normal service routes. Keep per-course and per-field decisions, receipts, locks, international proof, course identity, year and basis. No inherited calendar dates, duplicate submissions, withdrawn writers, blanket source approvals, new cron, spending or changes to the paused target. Keep the three staged activations with the Platform Admin. Retain the approved post-P0 Firecrawl scope separately.
3. Use Master Plan §3b. Reconcile live, main, other heads and shared callers. Rehearse with rollback, use targeted tests during development, generate the governed test register and qualify each final head once. Admin record before Pilot release. Verify deployed versions, committed and passed counts, pending and failed work, net drain per hour and estimated clearance based on observations. Continue independent work through CI, with no further planning round. Report the first real receipt or precise failure as soon as available.
4. COORD-S1 updates the one P0 register. Report same-scope before and after, additions and withdrawals where available, holds, remaining, actual spend and named blockers. Keep catalogue, projection, Website v3 and Zoho v3 results separate. Check all six examples below by source, history, annual versus total, and main amount. Identify an authorised path or specific hold for each. Do not infer consumer parity from a stored value. Keep P0 open until 15 consecutive successes averaging under 60 seconds, zero timeouts in that window, committed C23 checks, declining backlogs, no regressions, verified consumers and two unattended cycles producing results. The 100/110-second budgets are an unresolved constraint. Give the Platform Admin a single measured settings recommendation if required. Keep the original acceptance metric.
5. Use RM0 and the [engagement rule](../AGENT-OPERATING-MODEL.md#roadmap-milestones-and-human-engagement-time). This planning event is ENG-PC-20261213-OD3-CONSOLIDATE-RM0. Log a separate human implementation direction once across recipients, at least 15 minutes excluding autonomous work.

**Scope of this update.** Read-only verification and Admin handover. No Pilot branch, merge, release, production change, paid call or message to Claude. The two proposed assignments are supplied in chat for the Platform Admin. The earlier drafts in the 13:30 version are superseded.

---

## Earlier evidence at 13:28–13:31 AEDT

[Current incident register](../globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [13:30 COORD-S1 checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/blob/899122b6f6cb9987dbf4b0d8b42be9f41b9ce29b/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [Morning delivery package](https://github.com/msinghbs-ai/coursefinder-admin/blob/bb078b7b5173159c8e03e62428b6225a7ee3604c/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/on-demand-3-20261213/README.md) · [Original S1-Build brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/bb078b7b5173159c8e03e62428b6225a7ee3604c/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/on-demand-3-20261213/S1-Build.md)

**4,855 of 12,065 eligible courses have all three fields in the catalogue (40.2%).** COORD-S1’s 13:30 checkpoint confirms the two new fees recorded at 13:18 and no subsequent data writes. Both appear in fee history. The main annual figure for Charles Sturt 117609F still differs by A$1,440. Keep data coverage, publication and consumer verification separate.

### What changed since this morning

- **08:50 data, 08:56 handover.** Programme Control prepared the university source matrix, two exact fee requests and a correction to the stored-page workflow. The baseline counted 4,820 of 11,794 active courses at 45 universities. Do not calculate net gains by comparing this directly with the later 53-provider international cohort.
- **11:21 to 12:21.** COORD-S1 registered the three-field delivery work (OD3), then scheduler recovery. The Platform Admin paused only `university-evidence-steps` at 12:12:39. The later scope includes 45 universities and eight university colleges, restricted to active courses open to international students.
- **12:41 to 13:18.** [Pilot #2237](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2237) separated three recovery jobs and added the page index. [Pilot #2238](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2238) added page-read receipts and course-specific outcomes. COORD-S1 records two successful unattended gap-controller runs at 13:06 and 13:16. The 1,323 historical targets still require individual resolution. The earlier references to awaiting approval for s1939 and the two fees have been superseded.
- **13:18.** COORD-S1 recorded the two prepared tuition admissions, UniSC 084896D and CSU 117609F. This moves the 13:05 count from 4,853 to 4,855, and courses missing one field from 2,777 to 2,775. Do not replay these requests. The incident register records the Firecrawl control design as approved for after P0. That entry does not authorise JSON extraction.

- **13:30.** [Admin #1976](https://github.com/msinghbs-ai/coursefinder-admin/pull/1976) records a further C23 failure at 13:19, followed by five successful scheduler runs. Two University of New England intake proof claims have been stuck since 12:54. The gap controller completed its 13:26 run. COORD-S1 reports 6,979 Firecrawl credits since midnight, US$0 recorded in the AI ledger and unmeasured container costs.

### What remains

I used the [COORD-S1 eligibility and priority query](../globaled-pim/v7.2/coord-s1/2026-12-13/OD3-ONE-FIELD-COHORTS.sql) for the live read at 13:28. This measure requires a current official URL, active evidenced international provider tuition for 2027 with a positive AUD amount and a basis, and at least one evidenced 2027 start date. It includes both annual and total fee bases.

| Field | Present | Missing across 12,065 | Only missing field |
|---|---:|---:|---:|
| Official course link | 9,094 | 2,971 | 5 |
| International tuition for 2027 | 6,209 | 5,856 | 1,545 |
| Dated 2027 intake | 6,411 | 5,654 | 1,225 |

**7,210 courses remain incomplete.** Exactly one field is missing on 2,775, two on 1,599 and all three on 2,836. Universities have 4,826 complete courses out of 11,785. University colleges have 29 out of 280.

| First relevant condition for the 2,775 | Fees | Intakes | Links | Total |
|---|---:|---:|---:|---:|
| A stored read contains a candidate | 53 | 65 | 0 | 118 |
| A value check needs resolution | 22 | 40 | 0 | 62 |
| Schedule or calendar route | 252 | 1,033 | 0 | 1,285 |
| Configuration | 740 | 58 | 5 | 803 |
| Acquisition or vetting | 231 | 27 | 0 | 258 |
| Recorded absence | 247 | 2 | 0 | 249 |

Start with the 118. James Cook (37) and Flinders (20) account for 57 of the 65 intake candidates. Newcastle (17), Sydney (14) and UQ (8) account for 39 of the 53 fee candidates. A reader result needs exact course and audience proof. A calendar still requires matching course, campus and period evidence. The [Bond review](2026-12-13-au-firecrawl-capture-independent-review.md) found stored fee-page candidates for 122 courses missing only tuition. These overlap the table and should not be added to it.

### Two blockers confirmed independently

**C23 readback.** COORD-S1 reports 44 completed scheduler runs since the pause, seven failures and a current streak of five successes against the required 15. My 13:28 check of the first 43 completed runs confirmed all seven failures included `d74_c23_record_v1`. Mean duration was 102.9 seconds against the target below 60 seconds. There were 745 eligible batches and zero committed C23 batch checks. I counted 6,948 distinct non-null receipt IDs against eligible batches, one higher than the register. Reconcile that difference at a common cut-off. The current limit is 1,000 batches a run. The original combined target remains paused. The new calendar, mapping and moved-page jobs are enabled with batch sizes of zero. Successful ticks cannot establish that those queues are draining.

**Main tuition versus fee history.** At 13:28–13:31 the Website and Zoho v3 database functions agreed with each other. For these six courses, fee history held the new provider value but the main tuition object came from regulatory data. Four of the six count as complete in the catalogue. The quoted annual amounts are in AUD.

| Provider and CRICOS | Catalogue provider fee | Main annual amount in both responses | Three fields present |
|---|---:|---:|---|
| Charles Sturt 117609F | $39,440 annual | $38,000 derived | Yes |
| Charles Sturt 0101014 | $39,040 annual | $37,040 derived | No |
| Charles Sturt 109133D | $38,400 annual | $37,040 derived | No |
| UniSC 084896D | $21,000 annual | $21,000 derived | Yes |
| UQ College 110742B | $36,280 total | No annual amount | Yes |
| UQ College 110743A | $24,940 total | No annual amount | Yes |

The course projection requires an approved source entry in `search.enrichment_source_gates` for provider tuition. The domain was approved, but none of these six rows had a matching source entry. Their search documents had no provider tuition. The two UQ College totals cannot be equated to annual amounts. Check source eligibility before any action. A missing approval alone does not establish that approval is warranted.

For both newly admitted courses the function responses matched the official links and evidenced dates. The catalogue course-level publication flags were still `unpublished`. Check what the publication receipts cover. These are database responses only. Public HTTP responses, the live screens and full consumer acceptance remain unverified.
