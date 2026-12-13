# Would Firecrawl JSON speed up StudySearch?

**SS-Programme-Control · 13 December 2026, 13:15 AEDT · RM0 · F-OPS.08 and F-FEE**

**Keep routine course captures on the existing formats.** Firecrawl JSON could shorten the time spent finding a field on an unfamiliar template. There is no evidence yet that it would increase the number of verified courses delivered per hour.

## Where time goes

I compared two separate stages for the 53 AU providers over seven days ending at 12:35 AEDT on 13 December. These are recorded durations for individual operations. They exclude queue delays and subsequent checks. The populations are different and cannot be used to estimate a JSON speed-up.

| Stage | Timed observations | Median | 95th percentile |
|---|---:|---:|---:|
| Successful Firecrawl page requests | 20,712 | 7.844 s | 34.355 s |
| Existing fields reader on a stored page | 4,730 | 0.603 s | 0.877 s |

Source: `pipeline.firecrawl_calls.duration_ms` for successful `ondemand_page_capture` calls and `pipeline.reader_job_item_results.wall_ms` for the latest successful `fields_v1` within the window per currently stored course-cycle evidence ID. This later intersection is smaller than the [earlier snapshot of 4,742 pages](2026-12-13-au-firecrawl-capture-independent-review.md).

[Firecrawl JSON mode](https://docs.firecrawl.dev/features/llm-extract) adds model-based extraction from the supplied page. At [published rates](https://www.firecrawl.dev/pricing), a basic page costs one credit and JSON adds four. Assuming all 16,000 daily credits were available for these simple billable pages with no other costs, the ceiling would fall from 16,000 to 3,200 pages. A page already stored can be read again for zero additional Firecrawl credits. Processing still uses compute.

## Practical choice

1. Prioritise the stored fee pages for the 122 Bond courses missing only tuition in the audit. Check the selected year and audience. A year in a menu alone cannot qualify a fee. Reconcile the 52 cases with an amount but a remaining fee gap through the existing validator.
2. Reuse university-published JSON-LD where applicable. The [existing reader](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/supabase/functions/coverage-sweep/ondemand.ts) supports configured course-instance data for intakes. This consumes no Firecrawl JSON add-on.
3. For a difficult new template, consider an authorised discovery-only comparison. Three billable sample pages would cost 15 credits with JSON versus three for basic scrapes. Compare analyst time to a reusable rule, verified admissions per hour and credits per verified admission against the existing route. Test false positives for domestic fees, year menus and semester amounts. Retain source text and exact quotes. Keep JSON suggestions outside direct admission.

The [current profiles](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/main/src/lib/fc-profiles.js) exclude generated JSON. This is a recommendation only. No JSON test, production change, platform AI call or Firecrawl spend occurred.
