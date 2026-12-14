# Batch 26 tested output

All database checks were read-only against project `fxcwkweaxjtknorudmwp`. No writer, validator, capture, activation, Layer 4 action or other mutating service was invoked.

## Exact bounded replay

`security.d74_link_proofs_v1(provider, 2027, 50)` returned:

| Kind | Reason | Positions | Rows |
|---|---|---|---:|
| `rebind` | `ROW_VERIFIED` | 1–3 | 3 |
| `rebind` | `IDENTITY_UNPROVED` | 4 | 1 |
| `course_url` | `ROW_VERIFIED` | 5–7 | 3 |
| `course_url` | `IDENTITY_UNPROVED` | 8 | 1 |

Only the three courses represented at positions 1–3 and 5–7 are in `cases.csv`. No quote or raw page body is included.

## Positive cohort checks

| Check | Result |
|---|---|
| Exact ready operations | 3 evidence rebinds and 3 course URL fills |
| Distinct courses | 3 |
| Identity basis | `cricos_code` for all 3 |
| Open to international students | 3 |
| Active CRICOS course registrations | 3 |
| Blank current `course_url` | 3 |
| Existing active official link at candidate URL | 3 |
| Link audience / locale | `international` / null for all 3 |
| Current link evidence differs from candidate evidence | 3 |
| Reader job | `2c32bdeb-9712-492e-905d-aec5f2391ddf` |
| Reader build | `8932310b5ecc` |
| Manual locks / open updates / open link Layer 4 | 0 / 0 / 0 |
| Link-specific receipts / positive dispositions | 0 / 0 |
| Write stop | null |

The sole active NIDA mapping is v8. Its qualification predates the current reader, but the proof and writer route bind each stored evidence artefact, official URL, hash and active CRICOS identity. This draft does not activate, replace or broaden the mapping. The authorised lane must recheck mapping state before writer use.

## Before and projected after

- NIDA nonblank course URLs: 6 before, 6 after this docs-only review and projected 9 after authorised-lane write and readback.
- NIDA active official course links: 10 before, 10 after this review and projected 10 after rebind.
- Existing link evidence rebinds: zero live from this batch; three projected.
- New link rows: zero.
- Live admissions made by SS-Programme-Control: zero.

## Negative assertions

- The study-abroad operation at positions 4 and 8 remains `IDENTITY_UNPROVED`; title or URL similarity is not identity proof.
- No domestic value, provider default, new link row or broad link rule is drafted.
- NIDA deadline work is not repeated; the current deadline values were already delivered in Batch 15.

## Observed external admission

The post-Batch-25 fields screen found a new exact Victoria University Sydney/Brisbane 2027 semester-fee proof for CRICOS `083015F`. Before this review could draft it, the authorised integration lane admitted the row with receipt `266605`. The canonical row is A$20,250 per semester, evidence `1fe42bbf-956a-4465-a33c-aa570c489e02`, hash `c9488fe0...f0a87`; governed readback completed at `2026-12-14 20:57:53.15429+00`. It is excluded from this route as already admitted and read back.

