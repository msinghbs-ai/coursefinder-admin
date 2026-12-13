# Australian course delivery handover for COORD-S1 and S1-Build

**SS-Programme-Control · 13 December 2026 · Melbourne time · RM0 · F-OPS, F-FEE, F-INT and F-DISC**

[Current incident register](../globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [13:30 COORD-S1 checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/blob/899122b6f6cb9987dbf4b0d8b42be9f41b9ce29b/docs/platform/globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md) · [Morning delivery package](https://github.com/msinghbs-ai/coursefinder-admin/blob/bb078b7b5173159c8e03e62428b6225a7ee3604c/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/on-demand-3-20261213/README.md) · [Original S1-Build brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/bb078b7b5173159c8e03e62428b6225a7ee3604c/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/on-demand-3-20261213/S1-Build.md)

**4,855 of 12,065 eligible courses have all three fields in the catalogue (40.2%).** COORD-S1’s 13:30 checkpoint confirms the two new fees recorded at 13:18 and no subsequent data writes. Both appear in fee history. The main annual figure for Charles Sturt 117609F still differs by A$1,440. Keep data coverage, publication and consumer verification separate.

## What changed since this morning

- **08:50 data, 08:56 handover.** Programme Control prepared the university source matrix, two exact fee requests and a correction to the stored-page workflow. The baseline counted 4,820 of 11,794 active courses at 45 universities. Do not calculate net gains by comparing this directly with the later 53-provider international cohort.
- **11:21 to 12:21.** COORD-S1 registered the three-field delivery work (OD3), then scheduler recovery. The Platform Admin paused only `university-evidence-steps` at 12:12:39. The later scope includes 45 universities and eight university colleges, restricted to active courses open to international students.
- **12:41 to 13:18.** [Pilot #2237](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2237) separated three recovery jobs and added the page index. [Pilot #2238](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2238) added page-read receipts and course-specific outcomes. COORD-S1 records two successful unattended gap-controller runs at 13:06 and 13:16. The 1,323 historical targets still require individual resolution. The earlier references to awaiting approval for s1939 and the two fees have been superseded.
- **13:18.** COORD-S1 recorded the two prepared tuition admissions, UniSC 084896D and CSU 117609F. This moves the 13:05 count from 4,853 to 4,855, and courses missing one field from 2,777 to 2,775. Do not replay these requests. The incident register records the Firecrawl control design as approved for after P0. That entry does not authorise JSON extraction.

- **13:30.** [Admin #1976](https://github.com/msinghbs-ai/coursefinder-admin/pull/1976) records a further C23 failure at 13:19, followed by five successful scheduler runs. Two University of New England intake proof claims have been stuck since 12:54. The gap controller completed its 13:26 run. COORD-S1 reports 6,979 Firecrawl credits since midnight, US$0 recorded in the AI ledger and unmeasured container costs.

## What remains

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

## Two blockers confirmed independently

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

## Copy-ready follow-ups

These are drafts for the Platform Admin. They were not sent. They carry no new approval, activation or spend authority. Both reference [Master Plan §3b](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026) and the shared RM0 review ENG-PC-20261213-OD3-RESUME-RM0. Reuse that engagement for this review. Log a distinct human implementation direction once, with the 15-minute minimum.

### COORD-S1

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: RM0 under Master Plan §3b. Read docs/platform/nz-enrichment-brief/2026-12-13-au-od3-coordination-handover.md in coursefinder-admin. Reconcile the existing incident register against current live data, using the 53-provider international cohort. Track field gains, withdrawals, C23 commits, six source exceptions and consumer outcomes separately. Report any progress after the 13:30 checkpoint and recheck the two UNE intake claims. Keep the original combined target paused. Report the next measured checkpoint and remaining decisions. Reuse the review engagement and log new human direction once, minimum 15 minutes.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control
```

### S1-Build

```text
CALLING CHAT: SS-Programme-Control
CALLING AGENT / MODEL / EFFORT: Codex / GPT-6 / Not exposed
PASSING TO CHAT: S1-Build
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: RM0 under Master Plan §3b. Read docs/platform/nz-enrichment-brief/2026-12-13-au-od3-coordination-handover.md in coursefinder-admin. Verify C23 batch cost and the smallest bounded recovery within existing authority. Show commits and shrinking backlog. Check the six fee sources against the approved publication rules and compare main tuition, history, Website and Zoho. Keep independent work moving on the 118 stored candidates and 62 verification cases. Recheck exact course and edition before admission. Do not replay either completed fee or the withdrawn Batch 02 and 03 writers. No new approval, setting change or activation is granted. Reuse the review engagement and log new human direction once, minimum 15 minutes.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control
```

**Review scope.** No production writes, job starts, settings changes, deployments or paid acquisition. COORD-S1 owns the incident register and S1-Build owns engineering. This is a dated handover. For subsequent progress use the [live register](../globaled-pim/v7.2/coord-s1/INCIDENT-P0-REGISTER.md).
