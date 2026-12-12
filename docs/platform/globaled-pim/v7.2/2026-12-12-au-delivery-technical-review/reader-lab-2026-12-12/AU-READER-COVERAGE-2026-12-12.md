Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Refresh AU coverage and reconcile the 16:04 AEDT scan with proof, capture and consumer records.

# AU university readers and field coverage

[Open the university list](AU-Universities.csv) · [Filter the field sheet](AU-Fields.csv) · [Check a reader](AU-Readers.csv) · [Read the definitions and AU totals](AU-Definitions.csv) · [Download the Excel workbook](AU-Overview.xlsx)

**12 December 2026 AEDT. Red for delayed proofs and validation timeouts.** The [first snapshot](https://github.com/msinghbs-ai/coursefinder-admin/blob/1a4a3dbe977650c026965f777f057c41bda755ad/docs/platform/globaled-pim/v7.2/2026-12-12-au-delivery-technical-review/reader-lab-2026-12-12/AU-READER-COVERAGE-2026-12-12.md) and this refresh both cover 45 universities and eight university colleges. All 53 provider IDs and each institution’s active international course count matched, for 12,065 courses in total. The exports do not contain a complete frozen list of course IDs. I checked the nine affected course IDs against the underlying records.

## What changed since 13:57

| Course measure | 13:57 | 16:05 | Net | Missing | Missing with stored page |
|---|---:|---:|---:|---:|---:|
| International provider tuition for 2027 | 6,109 | 6,114 | +5 | 5,951 | 3,423 |
| Dated start in 2027 | 6,241 | 6,244 | +3 | 5,821 | 3,180 |
| Any active English requirement | 10,902 | 10,902 | 0 | 1,163 | 481 |
| Academic entry covered by the resolver | 6,214 | 6,214 | 0 | 5,851 | 3,512 |
| Course description | 6,283 | 6,283 | 0 | 5,782 | 3,097 |

A stored page has a bound record, storage pointer and hash. Before replay, check the bytes, identity, edition, audience and relevant section. Gaps overlap. Melbourne remains at 38 of 442 courses with dated starts. Of the 404 missing, 335 have a stored page. The [25 trial candidates](melbourne-candidates.csv) remain separate.

**Sydney** rose from 311 to 316 courses with 2027 provider fees. Each amount and basis matches the stored reader result. The four bulk receipts point to the retained fee rows and newer captures of the same bound URLs. Their hashes differ from the older bound copies. Retain the exact evidence version for replay.

| Course code and source | AUD | Fee basis | Receipt |
|---|---:|---|---|
| [093741D](https://www.sydney.edu.au/courses/courses/uc/bachelor-of-arts-and-bachelor-of-advanced-studies-dalyell-scholars.html) | 55,100 | Annual | D74 200633 |
| [031912C](https://www.sydney.edu.au/courses/courses/pc/graduate-certificate-in-project-management.html) | 30,400 | Total | Bulk 518 |
| [118414J](https://www.sydney.edu.au/courses/courses/pc/graduate-diploma-in-educational-studies-special-and-inclusive-education1.html) | 56,800 | Total | Bulk 521 |
| [083645J](https://www.sydney.edu.au/courses/courses/pc/master-of-science-in-medicine-metabolic-health.html) | 64,800 | Total | Bulk 549 |
| [075522J](https://www.sydney.edu.au/courses/courses/uc/bachelor-of-political-economic-and-social-sciences-honours.html) | 55,100 | Total | Bulk 573 |

**Wollongong** rose from 196 to 199 courses with a dated start. D74 batch `1901c08c` retained six rows for [120006G](https://www.uow.edu.au/study/courses/bachelor-of-science---bachelor-of-arts/), [078345G](https://www.uow.edu.au/study/courses/master-of-philosophy---smah/?major=43784&students=international&year=2027) and [073059K](https://www.uow.edu.au/study/courses/doctor-of-philosophy-integrated/?major=44234&students=international&year=2027). Receipts 201819–20, 201822–23 and 201825–26 match the active row IDs, evidence hashes and reader results for 1 March and 26 July 2027. The stored quotes establish Autumn and Spring sessions and the year. The quotes alone do not establish the exact day or applicability to each research course. The reader returned both sessions, so these are distinct from the earlier empty-reader calendar review.

**Adelaide** rose from 263 to 264 courses with IELTS component data. Receipt 202608 for 115729C records 6.5 overall with 6 in each component. English course coverage stayed at 475.

**Consumer check at 16:18:13.** In a read-only transaction, the Website and Zoho v3 course functions matched the stable IDs and returned identical relevant data on all nine courses. I verified five amounts, years and fee bases, the six dated starts, and IELTS overall and minimum band. The functions returned a minimum band rather than four distinct band scores. These were database responses. External HTTP endpoints and rendered screens were not tested. Six additional active month-only entries also appear. For 120006G, March and July carry `conflicting_evidence`. For 078345G and 073059K, both carry `own_calendar`. Review scope and the two date sources before changing anything. I have not concluded that the exact dates are wrong.

## Reconciliation of the 16:04 scan

| Check | Independent observation | Interpretation |
|---|---|---|
| Proof queue | Reported 37, 43, 48. Direct reads found 44 at 16:07:34, 39 at 16:08:28 and 50 across 35 institutions at 16:14:55. | The count fluctuates. Intake delays remain the largest issue. |
| Age | Of 50 pending judgements, 44 were first judged over 24 hours earlier. Intakes accounted for 29 of 30, English for 8 of 11 and fees for 7 of 9. | First judgement age cannot establish continuous time blocked. At 16:15:37 none of the latest claims was over 24 hours old. |
| Progress | At 16:14:55, 43 had open claims and seven had a more recent completed claim awaiting recheck. Of the 40 older judgements still pending at 16:16:02, six had proof output during 16:00–16:15. | The six were intake cases. The remaining 34 had no completed proof output in that window. Recheck with the current provider, evidence and input key before counting any as ready to write. |
| Bulk receipts, 15:04–16:04 | 156 fee receipts comprised 151 unchanged, three held and two admitted. The two admissions were Sydney 083645J and 075522J. Adelaide 115729C was a separate English update. | Three changed values across the two routes. The two earlier hourly totals of eight and five were reported, not independently reproduced. |
| Bulk receipts, 15:15–16:15 | 87 receipts comprised 84 unchanged, three held and zero admitted. One English verification fell in the hour. | This rolling window overlaps the preceding one. Do not add the counts. |
| Course pages, 16:00–16:15 | Three recorded cycles, no captures and zero due at each cycle. At 16:15:17 the live picker predicates also found zero selectable pages, including the mapping-change exception. | The page capture gate was open. This check does not count every discovery, profile or evidence gap. |
| Reader jobs, 16:00–16:15 | 23 finished as done, all on confirmed build `8932310b5ecc`. | Distinct from the earlier 17. The reported 210 outcomes and zero scheduled failures used the earlier scan window. |
| Firecrawl | The daily page-capture meter was 12,787 of 16,000 at the 16:15 cutoff, leaving 3,213 against that limit. | This is recorded page usage. Vendor balance, final billing and unresolved charges were not measured. |

### Scheduled failures require separate attention

The reported zero does not hold for the database scheduler. Five 120-second timeouts started and finished during 15:49–16:04 AEDT. The count remains five for any scan second within 16:04. The reader total does depend on the exact second. It was 15 at the minute boundary and 17 for cutoffs at 16:04:32–59. The field ledger tracks the latest check per key, so a later query cannot reliably reconstruct the 210 reported outcomes.

| Job | Start times in AEDT | Failed stage |
|---|---|---|
| rollup-scheduler, 417 | 15:51:59 | Waiting for the pilot validation advisory lock |
| validator-batch, 549 | 15:52:00 | Fee read-back through Zoho and the Website v2 identifier lookup |
| rollup-scheduler, 417 | 15:53:59, 15:55:59, 16:01:22 | Moved-page proof during the governed recovery step |

- **Validation.** Between 14:00 and 16:20, all nine scheduled validator runs timed out. Seven error stacks included `website_v2_course`. Both live source hashes still matched the pre-change hashes in [Pilot #2165](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2165), `190f74ae` and `f667a4ea`. The PR was open. Its migration `20261214050000` was absent and below live head `20261216220000`. S1-Build should reconcile that existing work against the stop, consumer controls and migration order before any release. The seven-PR draft does not include #2165. No additional approval follows from this observation.
- **Rollup.** Moved-page proof timed out again at 16:07:03, 16:14:11 and 16:17:53 by finish time. A later scheduler run succeeded at 16:19:39. That does not establish completion of the failed target.
- **Reporting.** The last three attempted consolidated health checks failed on `platform_issues_area_check`, most recently at 16:08:49. Compare the raw scheduler history and target history separately. WP1A covers health reporting. WP4 addresses proof and bulk admission. Neither a green parent run nor a drop in pending count establishes recovery.

**AUTO-WAVE requires a separate decision.** The 15:37 run generated 209 page requests, 104 stored pages and 151 credits across six providers outside the 53. Canada used 96 credits, New Zealand 54 and an Australian TAFE one. At 16:09:55 the day’s AUTO-WAVE subtotal was 4,091 credits, of which 3,396 were outside the group. The next run was reported for 16:37. The ledger identifies a Claude session. No matching ChatGPT automation was found. Desktop access to Claude was denied, so its current schedule and pause could not be verified. Do not pause the course-page cycle in its place.

**Decision status at review.** The [consolidated decision](../ENGINE-DECISION-CONSOLIDATED-2026-12-12.md) remains a draft. The 10:54 stop remains controlling in the evidence reviewed. The seven named PRs include [WP4](WP4-IMPLEMENTATION.md). The live claim and rejudge function bodies still match the prior investigation. Existing jobs can advance under the stop. The current counts do not attribute every delay to cross-provider cancellation. For WP4, reconcile exact outstanding claims and completed proofs by provider, job, field, year and current input key. Preserve the authority and order in the draft. No release, reset, withdrawal, job, settings change, new AI call or paid acquisition was made by this review.

## Other field and reader checks

- **Links.** Raw course URLs rose from 4,432 to 4,492. Active official course links remained at 9,094. Raw changes were Southern Cross +19, Griffith +16, Sydney +10, Southern Queensland +9 and Central Queensland +6. The two measures are separate.
- **Academic entry.** The resolver and 6,534 active matrix rows were unchanged. Check central coverage alongside direct evidence.
- **Scholarships.** 1,081 of 1,923 active awards were published, including 20 with a closed-round flag. All 1,923 had a linked page evidence ID. Its existence alone cannot confirm award identity or value. Of 184 without numeric values, some may have non-numeric benefits. Of ten institutions without active awards, seven had insufficient evidence, two had domestic or ineligible awards, and the University of Divinity had a located source awaiting processing.
- **Reader readiness.** There were still 78 active mappings. The bound build matched the confirmed build for 13. All 78 active revision numbers differed from the recorded tested revision. Neither comparison establishes incompatibility. Scout showed 35 failed, five probing, one passed and 12 without profiles. Sydney and Alphacrucis moved into probing. None of the 159 fee, intake or English field verdicts passed. The 76 latest provider and field judgements marked complete all reported no structured rows. The latest provider and field result can omit earlier successful jobs. Use the full queue for operational totals.

## How the sheets join

- **Universities** has one summary per institution with stable provider UUID, core gaps, missing courses with stored pages, three mapping versions and scholarship counts. Filtering by the UUID handles aliases. The summary uses the database display names. Two particularly long name variants are shortened in the detail views.
- **Fields** contains 85 checks for each institution, or 4,505 rows. Filter by institution, then by Status or Field key. Present, Partial and Missing indicate all, some or none of that row's base has the value. No base means the count of eligible records is zero. Unmeasured leaves the counts blank. One course may contribute to many checks. A missing optional value is not automatically a defect.
- **Readers** has one row for every institution and registered module, including draft modules and unassigned pointers. Match the exact **Reader key** in Fields, for example `de6d32b0/intakes` for Melbourne. The prefix is checked for uniqueness. The full UUID is on Readers and Universities. All 3,392 field rows associated with a registered module resolve to exactly one of the 477 reader rows. The other 1,113 show the relevant catalogue source family. They have no separate reader mapping asserted by this report.
- **Definitions** gives each field's measurement and unit, coverage counts and the distribution across institutions. It covers the AU institution-attributable platform measures and adds operational checks for fees, dated starts, source availability, English, AER and award components. National destination editions and country-level settings are outside this institution view. This is not an inventory of internal database columns.

The active pointer comes from `pipeline.mapping_module_state` for that provider and module. Melbourne fees are v30 and intakes v52. The binding view identifies the tested versions as v27 and v49 respectively. A version is a configuration revision. A build is an executable revision. “Unassigned” means the module has no active provider pointer recorded. A global or country rule, alternate domain route or provider rule may still be used. Registry routes describe intended processing, not execution evidence. AER table trials and award discovery are shown separately in **Other route evidence**. Latest result records the newest available 2027 D74 judgement for the provider and field. It does not identify the author of every historical value.

Three measurements stay unknown where their base exists. The platform's normalised grade counter is a placeholder. No direct curriculum-heading field was found on active matrix records. A standalone intake month cannot be measured reliably by counting labels. The sheet includes separate intake label and date measures. These counts measure presence. The nine-course consumer check above covers only the changed fields.

## Maintaining the same files

SS-Programme-Control can refresh the same filenames at AU reviews. Git history records prior snapshots. These CSVs are generated from the authoritative sources. Correct data and rules in the existing governed systems. Never use a manual sheet edit to mark delivery. No unattended job, new schedule or production changes were created.

**Data times.** The primary read at 16:05:54 AEDT on 12 December 2026 supplied the course, institution, active award and reader snapshot. A second read at 16:06:07 AEDT supplied the underlying fee, intake, English, matrix, raw URL and award component checks. The two reads agree on all 53 provider IDs and each provider's course, matrix and active award totals. Component detail can change independently. Each query reads current data at execution. Keep future extraction times together.

1. Use the existing read-only diagnostic role. Check that `security.aer_covered_courses_v1` and `security.uniscout_verdict_v1` remain read-only, then run [AU-coverage.sql](AU-coverage.sql) and [AU-components.sql](AU-components.sql). Save each result privately as a JSON array of rows with nested objects intact. Keep the aggregates only. No credentials or raw pages are required in Git.
2. Run the following from this folder, with Node 22 or newer. The destination must be new. The script checks keys, changing denominators, edition, count ranges, and stored subsets. It emits the four CSVs plus temporary workbook inputs. Confirm cohort, registry and edition changes against the mandate before replacing the prior snapshot.
   
   ```sh
   node AU-refresh.mjs coverage.json components.json review-output
   ```

3. Refresh the workbook from the same generated inputs. From the new output directory run `node ../AU-workbook.mjs` and `python ../AU-verify.py`. The supplied builder uses the existing Node workbook runtime with `@oai/artifact-tool` resolvable or ARTIFACT_RUNTIME pointing to its runtime root. The verification step uses Python 3 and lxml and restores the frozen panes. The builder renders review images in the temporary output directory. Keep those images, working JSON and generated logs out of the repo. Compare the overview with the first 13 columns of Universities and verify every detail tab against its CSV. Reconcile present plus missing to base on measured rows. Check changed field definitions, the provider ID list, reader joins and Melbourne, Sydney and a zero-award provider. Commit the four CSVs and refreshed workbook together on the same review branch, update this dated summary or add a dated review note, then read back by commit. Keep the previous snapshot if validation fails.

The review branch is `pc-aer-scholarship-pilot-review-20261203`. The [reader qualification report](README.md) and [WP4 implementation notes](WP4-IMPLEMENTATION.md) remain separate. This is a reporting refresh under RM0 with no engineering approval, spending or hold change.

HANDOVER  
Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Next destination: No handover required  
Receiving agent: Not applicable  
Recommended model / effort: Not applicable  
Required action: No handover required  
Return response to: Platform Admin  
Finished: 12 Dec 2026, 16:21 AEDT
