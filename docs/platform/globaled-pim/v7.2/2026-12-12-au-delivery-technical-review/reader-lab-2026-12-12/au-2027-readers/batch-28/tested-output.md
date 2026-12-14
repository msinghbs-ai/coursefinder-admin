# Batch 28 tested output

All database checks were read-only against project `fxcwkweaxjtknorudmwp`. No writer, validator, capture, activation, Layer 4 action or other mutating service was invoked.

## Exact bounded replay

`security.d74_link_proofs_v1('6f5cb7f7-7c70-4c06-970f-f368c3a786e2', 2027, 25)` returned:

| Kind | Reason | Positions | Rows |
|---|---|---|---:|
| `read_page` | `LINK_NEEDS_PAGE_OF_RECORD` | within 1–5 | 3 |
| `read_page` | `LINK_QUERY_PAGE` | within 3–18 | 15 |
| `rebind` | `ROW_VERIFIED` | 19–25 | 7 |

Only positions 19–25 are in `cases.csv`. No quote or raw page body is included.

## Positive cohort checks

| Check | Result |
|---|---|
| Exact ready operations / distinct courses | 7 / 7 |
| Operation | Existing active-link evidence rebind; writer fills three blank `course_url` values |
| Identity basis | `cricos_code` for all 7 |
| Open to international students | 7 |
| Active CRICOS course registrations | 7 |
| Blank / already-filled current `course_url` | 3 / 4 |
| Existing active international official link at candidate URL | 7 |
| Current link evidence differs from candidate | 7, including two links with no current evidence |
| Candidate evidence has separate audience signal | 0; existing link audience is preserved |
| Pinned reader build `8932310b5ecc` | 5 rows, including all 3 blank-URL fills |
| Completed build `11945757b9bd` | 2 evidence-only rows with already-filled URLs |
| Active mapping | sole v11, `660edb5b...d0fdd`; all source manifests also pin active v11 |
| Manual locks / open updates / open link Layer 4 | 0 / 0 / 0 |
| Exact dispositions / receipts / prior positive dispositions | 0 / 0 / 0 |
| Write stop | null |

## Before and projected after

- CDU active nonblank course URLs: 32 before, 32 after this docs-only review, projected 35 after authorised write and readback.
- CDU active blank course URLs: 143 before, projected 140.
- CDU active official course links: 154 before and projected 154; no new link row.
- Existing link evidence rebinds: zero live from this batch; seven projected.
- Live admissions made by SS-Programme-Control: zero.

## ACU negative path

The exact ACU 20-limit replay is held in full. It contains 17 `ROW_VERIFIED` rebinds, but two early rows would fill blank canonical URLs from editioned 2025 and 2026 handbook pages:

| Position | CRICOS | URL edition | Evidence | Decision |
|---:|---|---:|---|---|
| 1 | `084791B` | 2025 | `47fab9d2-4d04-4445-aab5-03c90259a201` / `00b49976...e5d7b5` | Hold; not current 2027 applicability |
| 11 | `117559M` | 2026 | `4c476395-6c04-4ace-8617-0c37ff0ea97a` / `32d59df3...e7acf54` | Hold; not current 2027 applicability |

The existing writer has no course exclusion argument, so no selective ACU service route is supported.

## Admission reconciliation

No new admission was found after the Batch 27 watermark after excluding the five already-reported USQ intake receipts and five already-reported Deakin fee receipts. Deakin's later readback timestamp represents the same receipts, not new rows.

