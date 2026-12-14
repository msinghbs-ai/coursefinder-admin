# Batch 26 — NIDA 2027 official-link evidence rebind and course URL recovery

**Role:** SS-Programme-Control  
**Review branch baseline:** `d83844130f1d150f737f7925d7ce225c1a251efa`  
**Pilot baseline:** `e25601d56eab0be7b108c305515cb54b4d4b0a05`  
**Pinned reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The real pinned D74 link proof path exposes three distinct National Institute of Dramatic Art (NIDA) courses as both `rebind / ROW_VERIFIED` and `course_url / ROW_VERIFIED` within `security.d74_link_proofs_v1(provider, 2027, 50)`.

Each course has exact active CRICOS identity, an international audience, a blank canonical `course_url`, an existing active `official_course` link at the same NIDA URL and newer exact official evidence than the evidence currently bound to that link. There are no matching locks, open updates, open Layer 4 items, link receipts or prior positive link dispositions.

This is an existing service route. It does not add a link-pattern default, infer identity or propose a mapping activation. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The exact `p_limit=50` replay returns eight ordered operations:

| Positions | Proof result | Rows | Treatment |
|---|---|---:|---|
| 1–3 | `rebind / ROW_VERIFIED` | 3 | Review-ready evidence rebinds |
| 4 | `rebind / IDENTITY_UNPROVED` | 1 | Held; no identity inference |
| 5–7 | `course_url / ROW_VERIFIED` | 3 | Review-ready URL fills for the same three courses |
| 8 | `course_url / IDENTITY_UNPROVED` | 1 | Held; no URL fill |

Claude must replay the same proof with the exact limit and require the same positions, course IDs and hashes before authorised-lane use. A different ordering or limit is a different cohort.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| NIDA courses with nonblank `course_url` | 6 | 6 | 9 |
| NIDA active official course links | 10 | 10 | 10 |
| Existing link evidence rebinds | 0 | 0 | 3 |
| Blank course URL fills | 0 | 0 | 3 |
| New link rows | 0 | 0 | 0 |
| Live admissions made by this batch | 0 | 0 | 0 |

## Pins and guardrails

- Provider: National Institute of Dramatic Art, `ec5e44d4-33c9-4d0f-89b1-02fce066d591`; active CRICOS registration `00756M`.
- Provider-registration evidence: `abd3b6da-c538-48e8-aeda-f5cec7b44a23`; SHA-256 `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.
- Course-registration evidence is pinned per row in `cases.csv`; all three registrations are active.
- Link proof definition MD5: `443faab51e20e681d7ac0e60a68a93d7`.
- Link writer definition MD5: `b64f0a81dc04d80c7f88c9618a8844ab`.
- Page-text job: `2c32bdeb-9712-492e-905d-aec5f2391ddf`; build `8932310b5ecc`.
- Manifest settings: `51b3face02d545f07734c55e2d246844c24d69d7b389290973806249e77fc77b`.
- Result settings: `9d469cc8af5763b9b1eca1247bba009f9fc32fc9e6112696aed89a93788b3e09`.
- Active rules: `09bdd6ebac8180145e841a37342a323a6553eb29abe8adec1b4c9d6e28c87b66`.
- `d74_write_stop_v1(provider, 'official_link', 2027)` returned null.
- Sole active mapping v8 is SHA-256 `5aa40279fc0660f76fe28e27cb97b5d98afd24b369f83eb1edf5a248b1d79650`, qualified on older build `ac3969b4bb6c`. The link proof/writer binds exact evidence, URL, hash and active CRICOS identity rather than proposing an adapter default; mapping state remains a mandatory pre-write recheck.

## Bounded screen and observed admission

Sixty-one AU university, university-college or named specialist-provider `fields_v1` jobs across 21 providers were screened after the Batch 25 watermark through `2026-12-14 20:54:21.264451+00`.

- ANU tuition repeated the previously reviewed 276 filled controls and one verified no-delta row. Newcastle produced no 2027 fee proof. Neither is redelivered.
- UTS remained `INTERNATIONAL_VIEW_UNPROVED`; the latest USC item produced no field proof.
- Victoria University Sydney/Brisbane CRICOS `083015F` changed materially from the Batch 5 no-target-year hold: a current exact official 2027 value was proved. The authorised integration lane admitted A$20,250 per semester at `2026-12-14 20:55:38.850288+00`, receipt `266605`; governed readback completed at `2026-12-14 20:57:53.15429+00`. This review skips the completed admission and does not draft or invoke a duplicate write.
- NIDA deadlines remain the already-delivered Batch 15 route; only the distinct course-link pair is delivered here.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Re-run the exact 50-limit proof, confirm positions 1–3 and 5–7 remain the same three courses, then recheck mapping state, rules, write stop, evidence hashes, protections, receipts and dispositions. Use the governed writer only through the authorised integration lane. Do not admit positions 4 or 8, create a provider default, infer identity or treat projected counts as live admissions.

