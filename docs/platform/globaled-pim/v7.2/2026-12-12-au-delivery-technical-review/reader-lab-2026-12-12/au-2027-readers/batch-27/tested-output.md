# Batch 27 tested output

All database checks were read-only against project `fxcwkweaxjtknorudmwp`. No writer, validator, capture, activation, Layer 4 action or other mutating service was invoked.

## Exact bounded replay

`security.d74_link_proofs_v1('982fb12f-41ed-4358-9d1b-d7422b3089dd', 2027, 19)` returned:

| Kind | Reason | Positions | Rows |
|---|---|---|---:|
| `rebind` | `ROW_VERIFIED` | 1–7 | 7 |
| `rebind` | `IDENTITY_UNPROVED` | within 8–19 | 10 |
| `rebind` | `LINK_NOT_COURSE_PAGE` | within 8–19 | 2 |

Only positions 1–7 are in `cases.csv`. No quote or raw page body is included.

## Positive cohort checks

| Check | Result |
|---|---|
| Exact ready operations / distinct courses | 7 / 7 |
| Operation | Existing active-link evidence rebind; writer also fills blank `course_url` |
| Identity basis | `cricos_code` for all 7 |
| Open to international students | 7 |
| Active CRICOS course registrations | 7 |
| Blank current `course_url` | 7 |
| Existing active official link at candidate URL | 7 |
| Current link audience | `international` for all 7 |
| Candidate evidence has separate audience signal | 0; no audience is inferred from it |
| Current link evidence hash differs from candidate | 7 |
| Reader build | `8932310b5ecc` for all 7 |
| Result / manifest settings | `8b9c5824...fc264` / `1b9de619...8ca4` |
| Manual locks / open updates / open link Layer 4 | 0 / 0 / 0 |
| Exact target positive dispositions / receipts | 0 / 0 |
| Same-job link receipts outside the exact target keys | 4 |
| Write stop | null |

The sole active mapping is v28. Source page-text jobs record qualified v31. The exact link proof does not propose or activate either mapping; it binds retained official URLs and CRICOS identity. The authorised lane must recheck both states and stop if the exact proof changes.

## Before and projected after

- Curtin active nonblank course URLs: 209 before, 209 after this docs-only review, projected 216 after authorised write and readback.
- Curtin active blank course URLs: 164 before, projected 157.
- Curtin active official course links: 308 before and projected 308; no new link row.
- Existing link evidence rebinds: zero live from this batch; seven projected.
- Live admissions made by SS-Programme-Control: zero.

## Newcastle negative path

| CRICOS | Proof | Writer result | Retry state |
|---|---|---|---|
| `096167E` | `ROW_SUPERSEDES`, Trimester 1, 1 February 2027 | `SUPERSEDE_ROLLED_BACK`, no receipt | prior disposition suppresses retry |
| `118240D` | `ROW_SUPERSEDES`, Trimester 1, 1 February 2027 | `SUPERSEDE_ROLLED_BACK` twice, no receipt | prior disposition suppresses retry |

The existing service cannot express a safe retry. No route is drafted for these rows.

## Observed external admissions after the Batch 26 watermark

### University of Southern Queensland — five 2027 intakes

| Receipt | CRICOS | Course | Intake |
|---:|---|---|---|
| 271157 | `062647C` | Bachelor of Psychology (Honours) | Trimester 1, 15 February 2027 |
| 271158 | `009258A` | Bachelor of Arts | Trimester 1, 15 February 2027 |
| 271159 | `067689G` | Master of Professional Engineering | Trimester 1, 15 February 2027 |
| 271160 | `067688J` | Graduate Diploma of Professional Engineering | Trimester 1, 15 February 2027 |
| 271161 | `098991A` | Associate Degree of Biomedical Science | Trimester 1, 15 February 2027 |

### Deakin University — five annual international 2027 fees

| Receipt | CRICOS | Course | Fee |
|---:|---|---|---:|
| 150001 | `119808E` | Master of Artificial Intelligence for Design and Creative Practice | A$40,800 |
| 150002 | `118467G` | Bachelor of Communication and Creative Arts (Honours) | A$38,600 |
| 150003 | `075374E` | Master of Applied Science | A$48,200 |
| 150004 | `083228D` | Bachelor of Vision Science / Master of Optometry | A$71,400 |
| 150005 | `119518D` | Bachelor of Digital Marketing and Advertising | A$40,800 |

These 10 rows were admitted by authorised integration lanes, not by SS-Programme-Control, and are excluded from this draft.

