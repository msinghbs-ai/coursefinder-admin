# Tested output · Batch 12

## Pinned contracts

- Admin review baseline: `d8b067aa4c951e0781687ca34544f86414045d93`.
- Pilot main: `c07b5b6d51dc0d3121a266543d77ee0a5b443c7a`.
- Pilot Rule 0 blob: `651165885680c13c0042b337d9e115d9319139df`.
- s1882 migration blob: `7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7`.
- Live definitions: rule check `6307184be3e46da4a215ecf6ad2f9747`; rule writer `66c2fd7bbcc48be983441d09d3093bd2`; course page re-find `691e380128e3062763f7469d80bb13e7`; per-university page cache `7ab4a30da75b8cc34f18f2ae05ff89c9`.

Testing used the live validator and a read-only replay of the pinned re-find page cache and selection logic: own-host stored evidence, content-hash-matched latest `page_text_v1`, unique active CRICOS ownership, one best copy per `course_page_key`, manual binding and refusal exclusions, and first-regex single-match selection. Neither writer nor re-find was called.

## ANU results

Snapshot: 13 Dec 2026 22:05 AEDT.

| Check | Result |
|---|---:|
| Validator | PASS |
| Positive 2027 page controls | 17/17 |
| Negative current-page controls | 8/8 excluded |
| Old and target pages uniquely prove same CRICOS | 17/17 |
| Exact single target matches | 17 |
| Target pages already active official links | 17 |
| Target evidence with D74 reporting year 2027 | 17 |
| Target-year D74 rows | 34 intake rows |
| Blocking locks / open official-link Layer 4 items | 0 / 0 |
| Prior re-find receipts | 0 |
| Live writes / new admissions | 0 / 0 |

The broad provider pattern is rejected for this batch. It would project 276 non-manual re-points; 142 selected target pages have no D74 2027 proof, one binding is manual and four multi-page courses have no single target match. The exact allowlist contains only 17 taught-course program codes with active target links and current target-year proof.

The 34 intake rows are validation evidence for the target-page edition. They are not admitted by this batch and are not treated as a default or as proof for another field.

## Before / projected after

| Measure | Live before | Live after this review | Projected after authorised rule + read-only dry-run | After a separately authorised re-point |
|---|---:|---:|---:|---:|
| Active ANU provider reader rules | 3 | 3 | 4 | 4 |
| Selected bindings on exact 2027 pages | 0 | 0 | 17 `would_rebind` | 17 |
| Selected active target links | 17 | 17 | 17 | 17 |
| Selected current generic/2026 bindings | 13 / 4 | 13 / 4 | unchanged | 0 / 0 |
| New admissions | 0 | 0 | 0 | 0 |

The final column is a projection, not authority. Re-pointing can mutate bindings and link status and remains outside this batch.

## No-op candidate held

UniSQ has 54 base/international-query pairs. For the 43 non-manual candidates the pinned `course_page_key_v1` returns the same key for both copies, so `course_page_preference` is never consulted. Eleven further bindings are manual. No UniSQ rule is proposed.

