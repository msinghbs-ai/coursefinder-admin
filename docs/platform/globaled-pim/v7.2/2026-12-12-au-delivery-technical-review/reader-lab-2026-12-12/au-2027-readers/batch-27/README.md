# Batch 27 — Curtin 2027 official-link rebind and course URL recovery

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `5f5bec342cc950f34e24733cd2062b304737e205`  
**Pilot baseline:** `ad8825b803c9b626544231c7f3a4302e9debe05d`  
**Pinned reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The real pinned D74 link proof path exposes seven exact Curtin University courses as `rebind / ROW_VERIFIED` in the deliberately bounded replay `security.d74_link_proofs_v1(provider, 2027, 19)`.

Each course has an active exact CRICOS registration, `open_to_international=true`, a blank canonical `course_url`, an existing active international `official_course` link at the same Curtin URL and a newer exact official evidence hash than the evidence currently bound to that link. Candidate evidence has no separate audience signal; it is used only to rebind the already-international link whose URL and CRICOS identity are exact. It is not evidence for a domestic value, tuition, intake, English requirement, deadline, scholarship or eligibility rule.

There are zero exact-course link/url locks, open updates, open Layer 4 items, positive link dispositions or target receipts. Four same-job link receipt rows exist for other records and are not treated as receipts for these seven evidence/course keys.

This is an existing service route, not a new provider default. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The exact `p_limit=19` replay returns 19 ordered operations:

| Positions | Proof result | Rows | Treatment |
|---|---|---:|---|
| 1–7 | `rebind / ROW_VERIFIED` | 7 | Review-ready exact evidence rebinds and blank URL fills |
| 8–19 | `rebind / IDENTITY_UNPROVED` or `LINK_NOT_COURSE_PAGE` | 12 | Fail closed; no identity, link or URL inference |

The negative split is 10 `IDENTITY_UNPROVED` and two `LINK_NOT_COURSE_PAGE`. A different limit is a different cohort: the authorised lane must replay exactly `p_limit=19` and require the same seven course IDs, evidence IDs, hashes and positions.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Curtin active courses with nonblank `course_url` | 209 | 209 | 216 |
| Curtin active courses with blank `course_url` | 164 | 164 | 157 |
| Curtin active official course links | 308 | 308 | 308 |
| Existing link evidence rebinds | 0 | 0 | 7 |
| New link rows | 0 | 0 | 0 |
| Live admissions made by this batch | 0 | 0 | 0 |

## Pins and guardrails

- Provider: Curtin University, `982fb12f-41ed-4358-9d1b-d7422b3089dd`; active CRICOS registration `00301J`.
- Provider-registration evidence: `abd3b6da-c538-48e8-aeda-f5cec7b44a23`; SHA-256 `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.
- Course-registration evidence for all seven rows: `f502f300-25b0-49ed-b88e-6b6ddc422d71`; SHA-256 `022074989379dd274c86ec396844c0220e603f15552e1f329f981ba2367bfe17`.
- Link proof definition MD5: `443faab51e20e681d7ac0e60a68a93d7`.
- Link writer definition MD5: `b64f0a81dc04d80c7f88c9618a8844ab`.
- Five source page-text jobs are pinned in `cases.csv`; all use reader build `8932310b5ecc`, result settings `8b9c58247e9bda8fe329475736cc8f401676ed2031d21acd81878626412fc264` and manifest settings `1b9de61927d17bb89f239db8f2b10ce5adeebad961632b199ed82895a1998ca4`.
- Sole active mapping v28: SHA-256 `3bc0af0b56918b7a76f46c18d94b07447f69b0d9f96e62b1d3d413ae38db1aac`.
- Source-job manifests record qualified mapping v31, SHA-256 `643b2260474afe97a4ed4570969afba97fdbbeccb3f81470f7097cca8a5566ea`. No mapping activation or replacement is proposed; the current link proof and writer bind exact URL, evidence hash and active CRICOS identity. Both states must be rechecked before write.
- Active rules: `5a6beb06adfca2bec1ff75a455d8e105c12128bf3d270f96131692a7bdba0cac`.
- `d74_write_stop_v1(provider, 'official_link', 2027)` returned null.

## Changed blocker: Newcastle intake supersedes

Two fresh Newcastle intake proofs are exact `ROW_SUPERSEDES` for Trimester 1, 1 February 2027, but the authorised integration writer rolled both back as `SUPERSEDE_ROLLED_BACK` with no receipt. A duplicate attempt on CRICOS `118240D` also rolled back. The current retry gates now report `row_unchanged=true`, `prior_disposition=true`, `retry_due=false` and `link_ready=false`, excluding both rows from the existing writer route.

No service-compatible retry delta is supported. Do not invoke the same writer again. The integration owner must first diagnose the hidden rollback and restore a governed retry path; this docs-only lane does not add code, a PR or an approval.

## Bounded screen and observed admissions

The completed-reader window after Batch 26 covered 62 jobs across 23 providers through `2026-12-14 22:46:11.045064+00`.

- Southern Cross English repeats the five exact evidence hashes already delivered in Batch 19 and is skipped unchanged.
- UNE and UniSC deadline positives repeat Batches 8 and 15.
- Newcastle 2027 tuition remains target-year-unproved. CQU and CSU intake outputs are filled or fail target-year/audience guards.
- The active USQ reader was excluded from the candidate scan. It later completed and the authorised lane admitted five exact 2027 Trimester 1 rows.
- A separate authorised lane admitted five Deakin annual international 2027 fee rows. Exact admissions are recorded in `tested-output.md` and `config-deltas.json`.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 19-limit Curtin proof; require positions 1–7 to remain the same seven rows and positions 8–19 to remain fail closed. Recheck active and qualified mapping state, rules, write stop, evidence hashes, CRICOS registrations, protections, exact receipts and dispositions. Only then may the authorised integration lane invoke the existing bounded writer. Do not broaden the limit, infer audience or identity, or count projected URL fills as admissions.

