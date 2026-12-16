# D82: container reader and proof parity

S2-Build-Reader, 16 Dec 2026. Read against Pilot main `7ea1ef132` and the open reader releases #2269 `bb64a1c98`, #2271 `d9ca98401`, #2272 `d4ab2420d`, #2273 `f3ce59b94`.
Method: the checked-in code and migrations, published receipts, and invented pages. No live database access, capture, paid call or Pilot change.

## 1. Where each reader runs
`READER-ROUTE-MATRIX.csv` lists 35 routes by module: 10 read only in the container, 5 proofs run in the container and again in the database, 11 read in an Edge function, 5 only in the database, 2 are model calls in the Cloudflare gateway, 1 is pending and 1 row records the country limit. These are code routes. Whether an Edge route ran today needs its live mode count.

## 2. Parity test
- The SQL proofs were rebuilt from the checked-in migrations, with every later in-place edit applied in order. All 21 md5s that the migrations record for these functions match.
- One set of pages goes through the real rules snapshot, the real container proof, the real capture trigger and the real "from candidates" function, and is compared with the real database proof.
- Stubbed, the same for both sides: the page list, the course binding, live course rows, the fee level check, Rule B and the calendar default check.

| Field | Named cases equal | Random pages equal |
|---|---|---|
| Fees | 20 of 22 | 1,907 of 2,000 |
| English (IELTS) | 6 of 6 | 1,687 of 1,687 |
| Intakes | 11 of 11 | 2,000 of 2,000 |
| Closing date | 3 of 3 | 2,000 of 2,000 |
| Duration | 4 of 4 | 1,504 of 1,504 |

The same counts come from main and from the four open releases merged locally, so #2269 and #2272 add no new difference on these pages.

**The one difference.** When a fee carries an earlier year, the database answers `FEE_YEAR_NOT_PUBLISHED` and the container path answers `TARGET_YEAR_UNPROVED`. The database rule was added on 11 Dec and the candidate function was not changed. It is latent: the current reader always labels a fee with the target year or returns none. If that changed, one such row would mark the whole reader build "not equal". The candidate function needs the same line.

## 3. Why container proofs fall back to the database
The gate is `security.d74_proof_source_v1`. Shown on the real functions (`fingerprint.mjs`):

1. **One fingerprint covers five fields.** Adding one fee, intake, English or duration rule, or approving a calendar, changed the fingerprint for all five fields. In the four rule tests no proof outcome changed. s1897 (11 Dec) already keyed the database proof by field; the container fingerprint did not get that change.
2. **The two sides take the year context from different mappings.** The job uses its own mapping; the gate uses the active fees mapping. Where a university's intake mapping has a different year context, a proof made this minute is refused, and nothing can clear it.
3. **Reading again can return the old proof.** The submit function leaves the proof rules out of its reuse key. A page already read on the current build within `reader.reread_after_days` gets its earlier result, with the old fingerprint. PR J records this as intended, with the database as the judge.
4. **A new build starts again.** The equality gate needs `d74.equivalence_min_jobs` (default 20) compared jobs for each field on that build. The build name is the repository commit, so a deployment with unchanged reader files also starts again.
5. **Pattern forms.** The container does not translate `***:` directors or `[[=a=]]` classes. Such a rule sends the page to the database. The word, class, end, back-reference and look-ahead forms tested do translate.

**Order matters.** #2269 adds a key to the fingerprint. On release, every stored proof at every university becomes `rules_changed`, with no rule saved. The planned one-off re-proof of the parked rows should follow the last reader release and its rule saves.

## 4. Same work done more than once
- Proof: container, database prover, and two comparison jobs (`d74-proof-compare`, `proof-compare-confirmed`) that pick from overlapping jobs.
- Turning a page into text: separate routines for fields, page text, descriptions, entry tables, fee schedules, the older Edge reader and the callback. Proof text is the page-text routine.
- PDF: `pdf.ts` in the container; a second PDF library in `fee-schedule-etl`.
- IELTS block: written once in SQL and once in TypeScript; equal in this test.

## 5. Missing in the container
1. Proof for PTE, TOEFL iBT and OET (IELTS only today).
2. Proof block for descriptions and for official links.
3. A route for the AER heading and section reader. The file is already in the image; only the Edge function calls it. The D82 register lists `aer-section-read` as "keep thin", but it downloads and parses pages in the Edge function.
4. Fee schedules, Layer 1 register files and rankings.
5. Callback page preparation (`field_extract_prepare`), also found by S3-Release-QA #3275.
6. Countries: both D74 proof paths admit only Australian universities and university colleges. Layer 1 covers other countries.

## 6. Live counts
- `d82-container-receipts.sql` returns the live answer in one read-only statement: container items by route and build, database proofs, readings the container could not judge, equality by build, and the parked rows split by cause. 8 of 8 checks pass on invented rows.

## 7. Proposed change (part of ECB-1, not built; no branch before the Platform Admin approves Engine-ContainerExecutionBoundary by name)
1. A fingerprint for each field, from only what that field's proof reads, with that field's active mapping.
2. The reuse step accepts an earlier result only when its proof carries the current fingerprint.
3. The candidate fee function gets the earlier-year answer.
4. The AER section reader gets a container route.

## 8. Run
`npm i @electric-sql/pglite`, then `node parity-run.mjs <Pilot checkout>`, `node fingerprint.mjs <Pilot checkout>`, `node receipts-check.mjs`.
