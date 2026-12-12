Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Verify UNSW implementation, container activity, admissions and the next recoverable gap.

# UNSW reader audit · 12 December 2026

**The shared reader runs in the container using UNSW mapping v14. No D74 admission today through 19:20 AEDT.** The earlier handover changed no production reader. Do not activate the v20 draft on this evidence.

[Job and admission SQL](UNSW-container-check.sql) · [Historical receipts](UNSW-admission-receipts.csv) · [Missing dates](UNSW-intake-check.csv) · [Rerun the read-only date check](UNSW-intake-check.sql)

## What is live

The [container handler](https://github.com/msinghbs-ai/coursefinder-pilot/blob/8932310b5ecc5ae55190c4edba375fa064b3f344/cloudflare/reader-burst/container/server.ts#L65-L80) runs [readFields](https://github.com/msinghbs-ai/coursefinder-pilot/blob/8932310b5ecc5ae55190c4edba375fa064b3f344/supabase/functions/coverage-sweep/ondemand.ts#L471-L515) with stored evidence, year and mapping. It extracts fees, dates, page IELTS, links and delivery. The course field function does not resolve central PTE or TOEFL policies. AER, award processing and catalogue writes have separate routes. The legacy uni_adapters admit_fields flag lists delivery only. D74 has its own gates and receipts.

The installed mapping is v14. The most recent draft, v20, had one 22-item field job and one 58-item text job on 11 December. Its field run returned one IELTS result, zero fees and zero intakes. There is no evidence that switching versions would close the gaps.

| UNSW-only jobs on confirmed build 8932310b5ecc today | Jobs | Items | Result |
|---|---:|---:|---|
| Page text | 9 | 467 | 467 new |
| Field extraction | 22 | 854 | 790 new and 64 reused |
| Total | 31 | 1,321 | All done, zero failed or missing items |

The last job finished at 18:54:36 AEDT. No matching job was running at the check. Counts use the reader manifest for UNSW alone. They count work across stages, not unique courses. For example, the last fields job 553df947-d275-40f3-b5c8-b83f8920387b completed 2/2. The 061294J result identified the programme and delivery modes, with no fee, IELTS or intake value.

The 790 new field results produced nine IELTS observations, 174 pages with intake results (409 date observations), 620 delivery results and zero fee matches. Of these 790, 768 had separately retrievable matching prepared text. 561 contained the 2026 first-year label. None contained the exact 2027 first-year label. The broader match was Bengaluru, denominated in INR. Keep the Australian year and currency checks. No proof here that more waiting or buying unchanged pages recovers fees.

## What actually changed

All available UNSW D74 batches through the cut-off have 141 validated receipts across 96 unique courses. Each receipt links to its job and validator in the CSV. These overlap. The historical readbacks are stored validator results, separate from a fresh authenticated Website or Zoho test.

| Date in Melbourne | Mapping | Receipts | What changed |
|---|---|---:|---|
| 10 Dec | v9 | 3 | Existing IELTS 7.0 rows gained component minimums on 055189E, 102633G and 103145D. The overall scores were unchanged. |
| 11 Dec | v11 and v14 | 96 | Existing official link records rebound to evidence. One came from v11 and 95 from v14. |
| 11 Dec | v14 | 42 | Blank course_url fields filled on a subset of those same courses. All 42 still match. |
| 12 Dec | v14 | 0 | No new write receipts. No D74 fee or intake admission found in the history checked. |

Today the D74 batch ledger recorded 491 row decisions. Of 482 intake decisions, 467 were marked filled, six lacked a binding and nine failed the quote check. Of nine English decisions, seven were marked filled and two lacked a binding. Decisions may cover earlier jobs or repeats. They are not a one-to-one reconciliation of the 790 new results. No UNSW bulk admission receipts were found. Separate AER, matrix, description, scholarship admission and intake date event logs showed no new admissions today.

Current coverage among 667 active courses open to international students is 470 official links, 470 delivery values, 444 courses with a dated 2027 start, 422 with English, 329 with resolved academic entry, 327 descriptions and zero positive 2027 international provider tuition values. Of 42 scholarship records, 15 are published and 11 of the published awards have mappings. These totals include other routes and historical data.

## First change worth testing

51 of the 467 intake decisions marked filled were for dates absent from active rows. They reduce to **38 distinct missing dates on 32 courses**. Two absent dates in the quote-failure group are repeats also seen with successful proof. The final query selects a successful proof for each date, with matching stored hash, course identity, current binding, target year, term and approved Rule B date. No matching intake lock, prior row for that date, recorded withdrawal event or flagged intake source change was found by the stated checks. This is a screening result. It does not establish final eligibility or authorise a write.

- 32 dates on 27 Kensington-only courses are the first rehearsal set. Six dates on five courses listing both Kensington and Paddington require separate campus confirmation.
- The calendar returned by the live check is approved proposal 03a3de9e-99a0-4551-9a92-ac39e929074f. Nine dates are 15 February, 28 are 31 May and one is 13 September 2027. Confirm actual international commencement availability for each term. A general applications banner alone is insufficient.
- Example 008727G has 15 February and 13 September live. The [course page](https://www.unsw.edu.au/study/undergraduate/bachelor-of-engineering-honours-science) in stored evidence 79c17ea1-8917-4a1d-ae51-2fdbad10d0f4 names Terms 1, 2 and 3. The approved calendar maps Term 2 to 31 May. The writer classified it as FIELD_ALREADY_FILLED.
- Both security.d74_intake_proofs_v1 and security.d74_intake_proofs_from_candidates_v1 call security.d74_intake_on_filled_v1. It treats any existing dated intake in that year as filled for calendar-derived terms. security.d74_intake_batch_v1 repeats a year-wide check after the write fence. The differing-date supersession option cannot safely add a missing term. Verify whether supplementary starts are authorised separately from existing first-fill scope.
- A scoped additive path should preserve matching rows, reject duplicate or conflicting term/campus identities and never retire an existing date. Verify the second pass writes zero. The maximum benefit here is 38 extra dates and **zero additional courses** with a first date. Keep the other 223 courses as a separate missing-first-date cohort.

## Copy to Claude

```text
CALLING CHAT: Platform Admin
CALLING AGENT / MODEL / EFFORT: Platform Admin / Not exposed / Not exposed
PASSING TO CHAT: COORD-S1
REQUIRED AGENT: Claude Code
RECOMMENDED MODEL: Highest available
RECOMMENDED EFFORT: High
ASSIGNMENT: Test one missing UNSW term end to end on retained data under existing authority.
RETURN RESPONSE TO: Platform Admin and SS-Programme-Control

Use Master Plan §3b and the existing RM0 engagement, without duplicate time. Keep Engine and spend holds. No production write, recrawl, new Layer 4 submission or v20 switch.
Use Admin branch pc-aer-scholarship-pilot-review-20261203
docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/UNSW-container-audit.md
Run UNSW-intake-check.sql read-only. Trace 008727G Term 2 through the two proof paths, d74_intake_on_filled_v1 and the post-fence test in d74_intake_batch_v1. Check existing authority for adding an evidenced term to a partially filled year. Verify current term, location, audience and offering. Rehearse in isolation with no persisted changes. Preserve February and September and prove only 31 May 2027 would be added. Prove zero additions on replay and rejection of mismatched, withdrawn, locked, ambiguous or unsupported dates. If the existing route cannot do this, return the narrowest required change for S1-Build. Do not bypass the gate. Keep the six multi-campus dates separate. Report new dates and newly covered courses separately. Never count receipts, dry runs or queue items as new admissions.
```

GitHub holds the verified review. The Drive checkpoint returned HTTP 400 FAILED_PRECONDITION. This audit used read-only Pilot checks, no Firecrawl calls and no production changes.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Apply [Master Plan §3b](../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). Rehearse the missing term under the current hold.  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 12 Dec 2026, 19:24 AEDT
