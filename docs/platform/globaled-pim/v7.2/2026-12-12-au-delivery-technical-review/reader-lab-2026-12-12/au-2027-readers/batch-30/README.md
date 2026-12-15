# Batch 30 — Swinburne official-link rebind and one course URL recovery

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `133ad20dc1a2a1a0ffda6c3c3e12b9f88baacd85`  
**Pilot baseline:** `ad8825b803c9b626544231c7f3a4302e9debe05d`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The current D74 link proof exposes one exact Swinburne University of Technology course as `rebind / ROW_VERIFIED` at position 43 of the deliberately bounded replay `security.d74_link_proofs_v1(provider, 2027, 43)`.

CRICOS `102654B`, Master of Supply Chain Innovation, has:

- an active exact CRICOS registration with no `valid_to`;
- `open_to_international=true`;
- an existing active international `official_course` link at the exact official Swinburne URL;
- blank canonical `course_url`;
- changed official evidence `adf971ed-6a77-4ef0-a6b0-30e0941e5efd`, SHA-256 `d0a98c861dbf562873c8722059f8c4384384c5bbdf6659e785347159e2ce3729`.

The existing governed writer would rebind the active link evidence and fill the blank canonical URL. It would not create a new link row. Candidate evidence has no separate audience signal, so the route preserves the existing international link audience and does not infer one.

This is an existing service route, not a new provider default. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The exact `p_limit=43` replay returns 43 ordered operations:

| Positions | Proof result | Rows | Treatment |
|---|---|---:|---|
| Within 1–42 | `read_page / LINK_NOT_PAGE_OF_RECORD` | 35 | Fail closed |
| Within 1–42 | `read_page / LINK_QUERY_PAGE` | 6 | Fail closed |
| 38 | `read_page / PAGE_TEXT_NOT_READ` | 1 | Fail closed |
| 43 | `rebind / ROW_VERIFIED` | 1 | Review-ready evidence rebind and one blank URL fill |

A different limit is a different cohort. The authorised lane must replay exactly `p_limit=43` and require the same ordered reasons and the same positive course/evidence/hash key.

## Reader and mapping basis

The positive row comes from completed `page_text_v1` job `6433fc6e-2c2d-46e6-941d-067cfa8c585d`, build `ac3969b4bb6c`. That is the build explicitly qualified by Swinburne's sole active mapping v24. The job manifest also pins qualified mapping v24 with the same SHA-256 `d0063d3445107fedf9a35b8f7fb443e1b4f0ca644d898c6b32663037d4035e8a`.

Two newer general `fields_v1` jobs completed on pinned build `8932310b5ecc`, but neither contained this course. They provide no contradictory link output and are not substituted for the exact active-mapping page-text result. The official link proves no fee, intake, English requirement, deadline, scholarship, eligibility or domestic value.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Swinburne active courses with nonblank `course_url` | 147 | 147 | 148 |
| Swinburne active courses with blank `course_url` | 263 | 263 | 262 |
| Swinburne active official course links | 264 | 264 | 264 |
| Existing link evidence rebinds | 0 | 0 | 1 |
| New link rows | 0 | 0 | 0 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

## Pins and guardrails

- Provider: Swinburne University of Technology, `349da14b-66b1-4c57-9dfd-6f9c36412432`; active CRICOS registration `00111D`.
- Provider-registration evidence: `2fb1aa42-171a-432b-b6aa-715083a2a5f2`; SHA-256 `110ecc9cfee5ae995156c617eb0956ab3dadba3a683181d08bf6cb4299e8dc8f`.
- Course-registration evidence: `4a2ce18a-5db4-4407-ad7e-aeffd89ac83c`; SHA-256 `022074989379dd274c86ec396844c0220e603f15552e1f329f981ba2367bfe17`.
- Link proof definition MD5: `443faab51e20e681d7ac0e60a68a93d7`.
- Link writer definition MD5: `b64f0a81dc04d80c7f88c9618a8844ab`.
- Sole active mapping v24 SHA-256: `d0063d3445107fedf9a35b8f7fb443e1b4f0ca644d898c6b32663037d4035e8a`.
- Source job result settings: `48f2f6aee66b3a64499aaebd5c0c7f0542f2d1fb9a0aaec5d9afc9050ab8819c`.
- Source job manifest settings: `8712acb805f8ea82fdaee84ab6162098c67e4501302c440c3e039a5e881033e9`.
- Active rules SHA-256: `228bef8191ba53f06575030113bd1389204bdad0ba896419da33ee17eca7af6c`.
- `d74_write_stop_v1(provider, 'official_link', 2027)` returned null.
- Exact positive cohort has zero manual locks, open locked updates, open link Layer 4 items, exact dispositions or target receipts.
- Stored evidence URL differs from the canonical link only by a trailing slash; the current proof normalises it and binds by exact CRICOS code. No redirect, query or edition substitution is introduced.

## Other distinct pairs screened

- TAFE NSW: all source rows use pinned build `8932310b5ecc`, but there is no active provider mapping; bounded cohorts also include identity-unproved rows and existing approved official-link review items. No route is drafted.
- Western Sydney University: the 25-limit cohort contains six verified rows, but two would fill blank URLs from 2024–2025 handbook pages; it also contains pending Layer 4 rows, one rejected page and 16 identity-unproved rows. No route is drafted.
- University of Canberra: the 35-limit cohort has one evidence-only rebind with an already-filled URL, plus 30 page-of-record reads and protected/unproved rows. No missing-field gain.
- Swinburne, CQU, UTS, Canberra, Western Sydney and Alphacrucis field outputs were filled or refused by exact audience, binding or IELTS controls.

## Admission reconciliation

New authorised-lane admissions after the Batch 29 watermark:

- CQU intakes: receipts `273977`–`273981` across five courses.
- RMIT official links: receipts `274754`, `274756`, `274758`, `274760`, `274762`, `274764` and `274766` across seven courses.

These are external authorised-lane admissions, not admissions made by SS-Programme-Control.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 43-limit Swinburne proof; require positions 1–42 to remain fail closed and position 43 to remain the same exact rebind. Recheck mapping v24, source job/build/settings, evidence URL/hash, active CRICOS registration, existing international link, blank canonical URL, rules, write stop, protections, exact dispositions and receipts. Only then may the authorised integration lane invoke the existing bounded writer. Do not widen the limit, infer audience or use the link as evidence for another field.
