# UNSW international undergraduate entry review, 12 December 2026

Offline QA of the existing pdf-grid-v1 result. No network, admission, job registration or writes. The mapping draft in profile.json is scoped to one provider, year, guide, prepared text hash, column order and three exact course identities. Never upload this file as an engine mapping.

## Reproduce

Run `node --test audit.test.mjs` for five synthetic tests. Run the read-only `export.sql` against the authorised project, save the single input object as UTF-8 JSON outside the repository, then run `node audit.mjs ../input.json`. A comparison issue gives exit code 1. The observed anomaly below is expected. Live course coverage and evidence can change.

## Observed replay

The [2027 international guide](https://www.unsw.edu.au/content/dam/pdfs/future-students/2027-int-ug-entry-table.pdf) has 65 programme rows and 35 columns. The November grid and the stored text have different hashes at the same URL. Numeric comparison against the earlier evidence in export.sql found 1,931 of 1,932 country cells equal and 260 of 260 qualification cells equal. The grid splits GCE AL and NCUK from one column. One inactive B Cyber Security (Sydney) British Columbia value reads `3..6` in the grid and 3.6 in the text. Hold it for source verification.

| Earlier grid label | Programme | CRICOS | Prepared line | 2027 INT ATAR | Review |
|---|---|---|---|---|---|
| B Arts | 3409 | 001916C | 9 | 78 | Already AER-covered control |
| School B Commerce | 3502 | 001919M | 27 | 92 | Strip faculty prefix, review |
| B Economics | 3543 | 001920G | 30 | 87 | Review |

These are indicative values. The guide allows actual requirements to vary. The latter two rows carry an unresolved marker. No inferred minimum, automatic double-degree application or approval. A covered control means the course appears in the AER coverage function. It does not establish that its ATAR is live.

The earlier country matrix has 1,310 active cells across 44 labels and 622 inactive across 21 labels. All 260 qualification records compared were inactive. Numeric agreement cannot verify title links, validity dates, qualification equivalence or admission semantics. INT ATAR is absent from these prior cells.

## Existing pathway

Keep the existing grid route for this programme-by-qualification layout. The pdf_rows mapping expects a different layout with a country column or section. Check the two proposed labels against catalogue.entry_course_links before any link decision. Check score type, year, footnotes and resulting scope for all 30 country cells per programme first. Hold if linking would expose indicative scores as minima. No generic title expansion or cross-provider fallback.
