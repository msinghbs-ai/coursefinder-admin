Calling chat: Platform Admin  
Responding chat: SS-Programme-Control  
Actual agent / model / effort: Codex / GPT-6 / Not exposed  
Assignment: Maintain a GitHub sheet showing AU institutional coverage and the reader associated with each field.

# AU university readers and field coverage

[Open the university list](AU-Universities.csv) · [Filter the field sheet](AU-Fields.csv) · [Check a reader](AU-Readers.csv) · [Read the definitions and AU totals](AU-Definitions.csv) · [Download the Excel workbook](AU-Overview.xlsx)

**12 December 2026, Melbourne time.** The first snapshot covers 45 universities and eight university colleges, with 12,065 active courses open to international students. The initial CSV checks took about 15 minutes. The Excel export and verification followed. This is a derived view of the existing catalogue and reader controls. It cannot activate a mapping, open work or set an admission status.

## What to do first

Use **Gaps with page** to choose which stored evidence to examine first. It means the missing course has a bound page record with a storage pointer and hash. Check identity, audience, edition, usable bytes and relevant section before replay. A paid fetch requires a separate reason. Counts can overlap between fields.

| Priority measure | Present | Missing | Missing with a stored page |
|---|---:|---:|---:|
| International provider tuition for 2027 | 6,109 | 5,956 | 3,428 |
| Dated 2027 start | 6,241 | 5,824 | 3,183 |
| Any active English requirement | 10,902 | 1,163 | 481 |
| Academic entry covered by the resolver | 6,214 | 5,851 | 3,512 |
| Course description | 6,283 | 5,782 | 3,097 |

**First checks for each owner**

1. **Intakes and fees** — filter `dated_y` and `fee_y` separately. At Melbourne, 184 courses have an intake record in some year but only 38 have a dated 2027 start. There are 404 dated-start gaps, 335 with a page on record. The [prior 25 proposed dates](melbourne-candidates.csv) remain trial results. Only the live catalogue contributes to this sheet.
2. **Academic entry** — use `aer` for the existing resolver and `direct_aer` for quoted course-level records. 3,512 unresolved courses already have a page pointer. Check the linked central matrix before escalating a direct-page miss. There are 6,534 active matrix rows. Do not sum course, matrix and provider counts together.
3. **Scholarships** — 43 institutions have active awards and ten have none recorded. Check discovery status at the latter before classifying any absence. Of 1,923 active award records, 1,081 are published and 184 lack a numeric amount or percentage. All have detail-page evidence IDs. Reconcile those sources first. Some benefits have no numeric value. Twenty published records have a closed-round flag and warrant review. The [Dixson example](README.md) shows why presence cannot prove a correct maximum.
4. **Reader qualification** — use the reader key to compare the active mapping, tested revision and confirmed build. Of 78 active pointers, 13 have an exact build match. The other 65 require compatibility checks. Do not mass-requalify or switch them off on this count. Among the 53, 35 latest Scout profiles were failed, three probing, one passed and 14 absent. No fee, intake or English field passed the full Scout verdict at this snapshot. This verdict combines profile, field probe, qualification and build conditions. Existing catalogue values and active mappings can coexist with this result.

## How the sheets join

- **Universities** has one summary per institution with stable provider UUID, core gaps, missing courses with stored pages, three mapping versions and scholarship counts. Filtering by the UUID handles aliases. The summary uses the database display names. Two particularly long name variants are shortened in the detail views.
- **Fields** contains 85 checks for each institution, or 4,505 rows. Filter by institution, then by Status or Field key. Present, Partial and Missing indicate all, some or none of that row's base has the value. No base means the count of eligible records is zero. Unmeasured leaves the counts blank. One course may contribute to many checks. A missing optional value is not automatically a defect.
- **Readers** has one row for every institution and registered module, including draft modules and unassigned pointers. Match the exact **Reader key** in Fields, for example `de6d32b0/intakes` for Melbourne. The prefix is checked for uniqueness. The full UUID is on Readers and Universities. All 3,392 field rows associated with a registered module resolve to exactly one of the 477 reader rows. The other 1,113 show the relevant catalogue source family. They have no separate reader mapping asserted by this report.
- **Definitions** gives each field's measurement and unit, coverage counts and the distribution across institutions. It covers the AU institution-attributable platform measures and adds operational checks for fees, dated starts, source availability, English, AER and award components. National destination editions and country-level settings are outside this institution view. This is not an inventory of internal database columns.

The active pointer comes from `pipeline.mapping_module_state` for that provider and module. Melbourne fees are v30 and intakes v52. The binding view identifies the tested versions as v27 and v49 respectively. A version is a configuration revision. A build is an executable revision. “Unassigned” means the module has no active provider pointer recorded. A global or country rule, alternate domain route or provider rule may still be used. Registry routes describe intended processing, not execution evidence. AER table trials and award discovery are shown separately in **Other route evidence**. Latest result records the newest available 2027 D74 judgement for the provider and field. It does not identify the author of every historical value.

Three measurements stay unknown where their base exists. The platform's normalised grade counter is a placeholder. No direct curriculum-heading field was found on active matrix records. A standalone intake month cannot be measured reliably by counting labels. The sheet includes separate intake label and date measures. No figure here certifies correctness, currency, Website rendering or Zoho delivery.

## Maintaining the same files

SS-Programme-Control can refresh the same filenames at AU reviews. Git history records prior snapshots. These CSVs are generated from the authoritative sources. Correct data and rules in the existing governed systems. Never use a manual sheet edit to mark delivery. No unattended job, new schedule or production changes were created.

**Data times.** The primary read at 13:57:59 AEDT on 12 December 2026 supplied the course, institution, active award and reader snapshot. A second read at 13:59:14 AEDT supplied the underlying fee, intake, English, matrix, raw URL and award component checks. The two reads agree on all 53 provider IDs and each provider's course, matrix and active award totals. Component detail can change independently. Each query reads current data at execution. Keep future extraction times together.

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
Finished: 12 Dec 2026, 14:07 AEDT
