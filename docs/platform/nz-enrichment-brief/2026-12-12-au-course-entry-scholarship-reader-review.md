Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: RM0 • Test the course link, academic entry and scholarship readers against stored Australian evidence.

# Australian university readers | 12 December 2026

**Start with stored evidence.** The best immediate test is 40 Charles Sturt scholarship sections with explicit conditions. At UNSW, isolate the entry guide's course labels from the meaning of its scores. For course URLs, reuse the existing link validator and investigate conflicts first.

These are offline readers, read-only SQL and review lists. No production jobs, admissions, decisions, publications, mappings, configuration or releases changed through this work. Firecrawl and paid model requests from this review were zero. [COORD-S1 handover](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/COORD-S1.md) • [Provider totals](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/au-coverage.csv) • [Reproduce the totals](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/au-coverage.sql)

## What the catalogue covers

| Measure | AU cohort | UNSW |
|---|---:|---:|
| Active courses open to international students | 12,065 | 667 |
| Active official course link | 9,094 | 470 |
| Missing official link | 2,971 | 197 |
| Academic entry requirements (AER) covered | 6,214 | 329 |
| Course evidence or override only | 4,323 | 285 |
| Central matrix only | 1,182 | 20 |
| Both | 709 | 24 |
| Missing AER | 5,851 | 338 |
| Missing AER despite a link | 3,257 | 141 |
| Active scholarship records | 1,923 | 42 |
| Published awards | 1,081 | 15 |
| Published awards with zero mapped courses | 300 | 4 |

The read-only snapshot covers 53 active AU universities and university colleges with at least one active international course. Scholarship counts cover the providers' active awards. They do not assert eligibility on an international course. A mapping here means at least one mapped row. It can still be incomplete. The [all-provider scholarship audit](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/scholarships/README.md) includes other Australian institution types, giving 326 unmapped awards across 1,143 published.

The AER split reconciled to `security.aer_covered_courses_v1()` with zero differences. That resolver accepts provider minima for a matched level, course-specific matrix entries, course overrides and evidence-backed course requirements. Coverage can be a prerequisite alone. It does not guarantee a complete 2027 country-by-country decision. The matrix contributes to 1,891 courses across the cohort, including 709 with direct coverage. No single central score applies to all courses.

## 1. Academic entry requirements

[UNSW replay](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/aer/README.md) • [21 labels with candidate evidence](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/aer/label-review.csv) • [Label check](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/aer/label-review.sql) • [Observed result](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/aer/replay-result.json)

- There were 126 central source records marked read in the cohort. Of these, 21 came through Firecrawl and 117 had an `entry_tables_v1` status of `ok` on the same evidence ID and hash. These measures overlap. An OK reader result can still have an unproven layout. For example, Melbourne had four of four OK sources, yet 410 of 442 courses lack AER. RMIT has 196 courses covered by the matrix alone.
- Separately, the **platform-wide** 14-day `pipeline.aer_container_outcomes` ledger had 125 outcomes. Of these, 112 were unproven, 12 recorded 677 rows for Layer 4 and one recorded 63 already decided. No receipt showed a positive admitted row count. The admission field was null, so later writes cannot be ruled out by this ledger.
- UNSW's November grid read produced 1,932 country cells, including 1,310 active against 44 course labels. The other 622 belong to 21 unresolved labels. Replaying a separately stored copy of the guide gave one numeric disagreement, the inactive British Columbia value for Cyber Security (Sydney). Hold `3..6` for verification against `3.6`. The 260 prior qualification entries compared equal and were inactive. Each guide copy keeps its own hash.
- For each of 20 suggested registrations an official course page printed the proposed CRICOS code and one programme number. The guide itself does not print those identifiers. Four suggestions have another matching title, page or programme. Combined Law has no single proposed registration. The remaining 16 still need scope checks. Three of the 20 already have AER coverage. **No assignment is approved.**
- Commerce (3502 / 001919M) and Economics (3543 / 001920G) are the first two comparison cases. Their 2027 indicative international ATARs of 92 and 87 must remain separate from admission minima. Keep the footnote flags, the year, audience, selected qualification, raw cell and source. Check all affected country rows before a label decision. Keep Arts as a covered control. Do not turn a maximum-score example of 99.95 into an admission rule.
- Use the existing course-by-qualification grid for this layout. The current [PDF configuration reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/supabase/functions/coverage-sweep/aer-table-map.ts#L167-L257) expects country rows, emits a null course name and writes minimum fields. A `pdf_rows` mapping cannot preserve this course grid or the distinction between guidance and a minimum. The registered UNSW source has no matching table mapping. The prior grid has no populated edition or intake year. Review the stored rows before any wider release.

## 2. Scholarships

[300 awards with source IDs, evidence types, hashes and holds](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/scholarships/award-inputs.csv) • [Reproduce the routing check](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/scholarships/award-inputs.sql) • [Charles Sturt reader](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/csu/README.md) • [UNSW reader](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/scholarships/README.md)

- Discovery used sitemaps, map results, registers and search. Read status on the 300 was 291 read, six name mismatches and three gone. All had stored evidence. A stored page can be a search result or an old round.
- The existing `security.scholarship_award_item_v1` input builder recognised 103 directly linked records. **197 linked records were `scholarship_ai_page`** and returned `AWARD_NOT_A_SCHOLARSHIP_PAGE`. Each had another `scholarship_page` with the same source URL and stored content hash, matching award owner, provider and complete prepared text. Use that evidence for review, preserving both IDs and dates. Do not rewrite provenance. This tests the linked ID, not which ID a previous scheduler actually submitted.
- The 300 inputs break down into 169 for detail review, 119 Monash search cards, nine page status holds, two title checks and one source mismatch. The input builder uses up to 14,000 characters. Use the complete stored section for any exclusion, continuation or deadline check. Search filter choices never establish eligibility. Seek an award-specific page or detail record for each of the 119 cards before ordering a fresh capture.
- **The course matcher has no pending pairs for these awards.** `scholarship.scope_auto_on` is 1 but `security.scholarship_links_waiting_v1()` selects only `needs_review` pairs without a decision. 285 awards had no candidate history, 15 had only superseded pairs. No scope decision or saved suggestion was found. Three already have provider inclusion scopes and four have study-level scopes. Verify these scopes against exclusions before using them. The stored named-course facts supplied 110 distinct award/title combinations on 65 awards, with zero exact title matches in this cohort.
- `scholarship_course_fill_service` can preview explicit scopes. Its queue action pairs awards broadly by provider and preserves superseded pairs. Avoid broad queueing. Qualify the provider, international audience, round, benefit, campus, course or level restrictions, exclusions, preferences, and conditions on later payments independently. An applicant condition cannot become a course admission threshold. A genuine award may have no eligible course in this cohort.
- For Charles Sturt, seven of 47 open awards yielded their specific conditions on the directly linked evidence. Same-URL, same-hash evidence recovered another 33. Seven remain held. For UNSW, the four targeted awards yielded review evidence. The 665 prior International Student Award pairs were superseded. Keep SQA's old deadline and the NDARC and KoSASA name conflicts visible. No batch eligibility inference.

## 3. Course links

[Validator and replay](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/links/README.md) • [URL conflicts](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/links/review-collisions.csv)

The UNSW sample covers 1,245 retained on-demand addresses at 22:00 AEDT, including 1,232 Firecrawl captures. Of 817 with labelled CRICOS codes, none identified a missing registration. There were 360 agreements with existing official URLs and 25 conflicting catalogue codes. The 26 pairs in the CSV account for shared addresses and redirects. Treat the 67 missing matching text results and two truncated results as stored evidence checks before any acquisition. This sample does not rule out other discovery records.

Retain `security.d74_link_proofs_v1`. Check the actual provider, course route, final address, evidence hash, unique registration owner and conflicts. Preserve international selectors. Keep unlinked programmes waiting for a year-specific official programme-to-CRICOS match. A parent page cannot prove that every specialisation shares its registration.

## Execution and checks

The hour sampled at about 22:13 AEDT showed 41 completed reader jobs on build `8932310b5ecc` with zero failed items. They comprised 15 field, 23 text and three calendar jobs. No central entry or award jobs were in that hour. The active dispatcher can process submitted work. I found no direct scheduled database call to submit or admit central entry tables, or to submit award jobs. External producers remain possible. The native PDF retry covers failed native candidates and skips a completed UNSW grid. The current generic submit function omits `entry_tables_v1`. Use the dedicated AER service only where its source and mapping checks apply.

The Pilot [dispatcher](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/cloudflare/reader-burst/src/index.ts#L216-L257) sends entry tables to the [container](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/cloudflare/reader-burst/container/server.ts#L140-L175). It sends [award extraction](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1b4c5c8510ded675b32105a357dc9633ee3821d8/cloudflare/reader-burst/src/award.ts#L17-L25) and UniFinder to the model gateway. A successful field job does not prove either route ran. The links cite Pilot main at the inspected commit. The live reader build is recorded separately.

Run from this directory with Node.js, using temporary exports outside the repository as described in each folder.

```sh
node --test aer/audit.test.mjs links/audit.test.mjs scholarships/test.mjs csu/test.mjs
```

35 of 35 tests passed. The separate real AER comparison deliberately exits with status 1 for the malformed cell. Recheck live locks, status, decisions, hashes, owner and source before any use. CSV identifiers should be imported as text to preserve leading zeroes. A hold in any column takes precedence over a review suggestion. Counts are snapshots from 12 December 2026, with live reads between 22:02 and 22:17 AEDT. The Drive checkpoint failed twice with HTTP 400 `FAILED_PRECONDITION`. This record is the handover.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: COORD-S1  
Receiving agent: Claude Code  
Recommended model / effort: Highest available / High  
Required action: Apply Master Plan §3b and the [stored-evidence assignment](../globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/reader-qa/COORD-S1.md).  
Return response to: Platform Admin and SS-Programme-Control  
Finished: 12 Dec 2026, 22:20 AEDT
