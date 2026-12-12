Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Prepare missing AU university readers and identify pre-2027 values for Claude  

# AU 2027 university readers · Batch 01

13 December 2026 AEDT · **Nine provider and field combinations at eight institutions. Review drafts only.** No service changes, new captures, paid calls, production jobs, admissions or settings edits. The coverage audit includes all 53 active Australian universities and university colleges with active courses open to international students.

[Claude integration instruction](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/COORD-S1.md) · [AU provider priorities](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/priorities.csv) · [Recheck reporting years](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/years.sql) · [Separate approval relay to S1-Build](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/S1-Build.md).

## Start with evidence that can change the catalogue

| University | Field | Stored evidence result | Next decision |
|---|---|---|---|
| [Tasmania](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/fee/README.md) | International tuition | 0100808 changed from no match to an indicative **A$25,450 total** for 2027. Four annual controls stayed unchanged. | Confirm total and indicative basis through the existing writer. Never annualise this or use the printed zero. |
| [Sydney](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/aer/README.md) | Academic entry | 23 of 30 pages have candidate lines and an explicit 2027 international entry marker. | Retain qualification alternatives, experience and other conditions. |
| [Western Australia](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/aer/README.md) | Academic entry | 29 of 101 passed the initial 2027 handbook screen. | Establish applicability to international students and the full course pathway. |
| [Tasmania](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/aer/README.md) | Academic entry | 3 of 18 have candidate lines under the international heading with a 2027 overview. | Verify course-specific scope and exclusions. |
| [Wollongong](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/aer/README.md) and [Southern Queensland](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/aer/README.md) | Academic entry | 25 and 6 pages respectively contain useful text without sufficient year proof. | Hold. A year beside a different field cannot date the rule. |
| [Charles Darwin](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/english/README.md) | IELTS | 33 missing IELTS cases. 26 agree with policy, seven have higher course conditions. Full-page selection differed on 25. | Hold both regex changes. The correct international block and minimum must survive the original reader together. |
| [Canberra](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/intake/README.md) | Intakes | 182 baseline rows retained, 12 campus-specific observations added. The ten distinct course/date combinations already exist. | Verify the original international view and reconcile null-campus rows. Zero new dates. |
| [Edith Cowan](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/award/README.md) | Scholarships | Eight published 2027 awards lack an academic year. Kickstart fixed amount comparison tested. | Eight year findings only. The current writer lacks a required source key here. No blanket eligibility or replacement writes. |

## What is older than 2027

12,065 courses. Each row below partitions the same cohort. The later-year column includes courses with any later value but no exact 2027 value, even if an older year exists. Older active editions are preserved.

| Field | 2027 present | Pre-2027 only | Later, no 2027 | No qualifying dated value |
|---|---:|---:|---:|---:|
| International provider-current tuition | 6,118 | 1,066 | 1 | 4,880 |
| Dated intake | 6,375 | 3 | 1 | 5,686 |
| Intake application deadline | 23 | 0 | 0 | 12,042 |

Older-only tuition is concentrated at UNSW (298), Edith Cowan (144), CQU (66), ANU (65) and Newcastle (53). Focus on stored official fee schedules and correctly scoped international pages. The three older-only dated intakes are Charles Sturt (two) and Deakin (one). Missing deadlines may be unpublished or inapplicable. Do not infer dates. Undated requirements and scholarships need evidence of applicability. Capture time alone does not prove expiry or currency. A missing fee mapping does not establish a missing fee-list reader.

The priorities file joins this edition inventory to the earlier [coverage audit](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/../../production-readiness/README.md). Its prior_* columns are separate snapshots. The earlier English gap counts courses with no active English rows. It is possible for IELTS to be missing even where a different test exists. The stored evidence screening found 743 records at 37 providers needing a section rule or a central route. Of 679 CRICOS-bound records, 208 failed the international marker check and five failed course identity. The AER replay is a selected 209-page subset. The 55 leads are evidence for review only. Initial mapping checks cannot demonstrate live extraction or admission.

## Continue without redoing old work

Read the latest branch and existing results first. Use [priorities.csv](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/priorities.csv) to select untested provider and field pairs. Continue with older-only tuition and dated intake cases, then 2027 blanks, central academic sources, awards and substantive course fields. Reuse the stored official copies. Compare exact content, rule version, real build, view, edition and target. A rejected combination needs changed evidence or a changed supported proposal before another attempt. Maintain separate child folders per batch with previous SHA, reviewed targets, changed hashes, tests, outcomes and the next cursor. Preserve every earlier result. Stop on a provider-specific obstacle and continue with other pairs.

The [latest engine response](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/au-2027-readers/batch-01/../../production-readiness/COORD-S1-RESULT.md) says the original approval did not reach S1-Build in its own chat. The separate relay above preserves that approval. No engine candidate or deployment is asserted. This work follows [Rule 0](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/CLAUDE.md), the [operating model](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/AGENT-OPERATING-MODEL.md) and [Master Plan §3b](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026).

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1 and S1-Build  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Use the two separate handovers under Master Plan §3b. Keep live changes outside this review.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 13 Dec 2026, 01:48 AEDT
