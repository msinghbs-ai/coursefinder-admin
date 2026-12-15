# Batch 30 tested output

All database checks were read-only against project `fxcwkweaxjtknorudmwp`. No writer, validator, capture, activation, Layer 4 action or other mutating service was invoked.

## Exact bounded replay

`security.d74_link_proofs_v1('349da14b-66b1-4c57-9dfd-6f9c36412432', 2027, 43)` returned:

| Kind | Reason | Rows |
|---|---|---:|
| `read_page` | `LINK_NOT_PAGE_OF_RECORD` | 35 |
| `read_page` | `LINK_QUERY_PAGE` | 6 |
| `read_page` | `PAGE_TEXT_NOT_READ` | 1 |
| `rebind` | `ROW_VERIFIED` | 1 |

The sole positive is position 43. No raw quote or page body is included.

## Positive checks

| Check | Result |
|---|---|
| Provider / course | Swinburne / CRICOS `102654B`, Master of Supply Chain Innovation |
| Operation | Existing active-link evidence rebind plus one blank `course_url` fill |
| Identity basis | exact `cricos_code` |
| Open to international students | true |
| Active course registration | yes; no `valid_to` |
| Existing active official link | exact URL, type `official_course`, audience `international` |
| Candidate evidence | `adf971ed-6a77-4ef0-a6b0-30e0941e5efd` / `d0a98c86...ce3729` |
| Current link evidence | `509e9f9a-0af3-4a1b-9bb3-d61dbcc8b946` / `d0e27af3...e478c7` |
| Canonical course URL | blank |
| Candidate audience metadata | absent; existing international audience is preserved |
| Active mapping | sole v24; same version and SHA in source manifest |
| Source reader | completed `page_text_v1`; build `ac3969b4bb6c`, the active mapping's qualified build |
| Current general fields jobs | pinned build `8932310b5ecc`; target course absent, so no conflicting output |
| Manual locks / open updates / open link Layer 4 | 0 / 0 / 0 |
| Exact dispositions / receipts | 0 / 0 |
| Write stop | null |

## Before and projected after

- Active Swinburne courses with a canonical URL: 147 before, 147 after this review, projected 148.
- Active Swinburne courses without a canonical URL: 263 before, projected 262.
- Active official course links: 264 before and projected 264.
- Existing-link evidence rebinds: zero live from this batch; one projected.
- Admissions by SS-Programme-Control: zero.

## Negative provider controls

| Provider | Result | Decision |
|---|---|---|
| TAFE NSW | No active mapping; mixed verified and identity-unproved bounded cohorts; existing approved link review rows | Hold |
| Western Sydney | 25-limit cohort includes 2024–2025 handbook URLs, pending Layer 4, rejected and identity-unproved rows | Hold full cohort |
| Canberra | One verified evidence-only rebind, URL already filled; remaining rows need page-of-record or are protected/unproved | No missing-field gain |
| UTS | English blocks incomplete; fees and intakes filled | Hold/skip |
| CQU / Swinburne field outputs | filled | Skip |
| Alphacrucis | official course binding missing | Hold |

## External admissions after Batch 29

- CQU intake receipts `273977`–`273981`.
- RMIT official-link receipts `274754`, `274756`, `274758`, `274760`, `274762`, `274764`, `274766`.

They are reported separately and are not attributed to this review batch.
