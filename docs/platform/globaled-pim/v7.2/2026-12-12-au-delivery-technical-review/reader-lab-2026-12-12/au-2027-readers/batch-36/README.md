# Batch 36 — Western Sydney bounded current-page course links

**Role:** SS-Programme-Control  
**Date:** 16 December 2026 (AEDT)  
**Review branch baseline:** `2e62ffb39b4e915ff32a63dbe0473d9ea7b05959`  
**Pilot baseline:** `c0267ba15d0729b2eb13433c994371510561968b`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027 service-run scope  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

Western Sydney University's changed link evidence now supports a narrower safe service cohort. The real pinned proof at exact `p_limit=12` returns six `rebind / ROW_VERIFIED` rows from current provider-owned course pages, followed by six `IDENTITY_UNPROVED` controls. All six positives have active CRICOS registrations, active international course state and an existing active official link at the proved URL. Three canonical `course_url` values are blank and three already contain the same URL.

The existing governed writer filters for `ROW_VERIFIED`. At this exact limit it would rebind six existing links to the current evidence and fill three blank canonical URLs. It would add no link row, replace no populated URL and touch none of the six controls. No provider rule delta is needed. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

| Exact proof | Result | Rows | Positions | Treatment |
|---|---|---:|---|---|
| `p_limit=12` | `ROW_VERIFIED` | 6 | 1–6 | Existing governed writer route; three blank URL fills and six evidence rebinds |
| `p_limit=12` | `IDENTITY_UNPROVED` | 6 | 7–12 | Fail closed; no identity or title broadening |
| `p_limit=14` | verified set includes a 2024–2025 handbook page | 1 old-edition positive | outside the safe prefix | Held; do not substitute this limit |
| `p_limit=30` | verified set includes two 2024–2025 handbook pages | 2 old-edition positives | mixed cohort | Held; preserve older editions |

The 12-row cohort SHA-256 is `00f7034d3ef215d22068c193e24f12f636380b1a9517ebd326613907d2d6bafd`; positive SHA-256 is `a4414ef55e8e604601622d8d955cf5194534232cb3808794be04a2e751dead62`; control SHA-256 is `6835c3ee914a9e63e4b04d862a39b5aecc3abf3f66b301d62a47e515af09eba7`. The exact limit is a safety boundary, not a throughput preference.

## Evidence, audience and identity

- Provider: Western Sydney University; active CRICOS registration `00917K`, no `valid_to`.
- Positive CRICOS registrations: `079492M`, `044818E`, `095774A`, `079262C`, `079261D` and `089386G`.
- All six positives use exact CRICOS-code identity and current `westernsydney.edu.au/future/study/courses/` pages captured on 14–15 December 2026 UTC.
- All six target courses are active and `open_to_international=true`; all six matching links already exist.
- Evidence metadata has no separate audience stamp. No audience default is inferred; active international course state, active CRICOS identity, current provider course page, current active link and `ROW_VERIFIED` proof remain mandatory gates.

These pages prove no fee, AER, English requirement, intake, deadline, scholarship, eligibility or domestic value. The 2027 value is the governed service-run scope for this link cohort only.

## Reader, mapping and rule pins

- Positive source jobs `cb5ceff1-fccf-4a51-8589-39081fe8f12c`, `42c492fe-ad44-4cfc-9815-c143b1f3b7fc` and `bf8d6a79-a070-4935-a0f3-9b94db301a0a`: `page_text_v1`, done, zero failures, build `8932310b5ecc`.
- Each job pins result settings SHA-256 `761f0780b3d88faf4b562930984f47225b01e069495e9b8802e1a0190fa1c176`, manifest settings SHA-256 `0991002ab5b8a493ec1c2f0ed822232009fae74ae6b262cdd693632ca46fe9de` and active mapping v31 SHA-256 `aa53e64a053ca68af3c9bdf2acab53f2e6e3ee3b862b99a791059f392c2d9c1d`.
- All three return `job_mapping_qualified=true`. Active mapping v31 remains qualified from build `d844fd813447`; this batch changes no mapping.
- Active rules SHA-256 `52e56fd44fbf978dcaa2d156343a9da9ca2fb549f90e1505c66a006c1eb64ae5`; write stop null.
- Link proof MD5 `443faab51e20e681d7ac0e60a68a93d7`; link writer MD5 `b64f0a81dc04d80c7f88c9618a8844ab`. The writer definition reads the proof route and gates on `ROW_VERIFIED`.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Active international Western Sydney courses | 306 | 306 | 306 |
| Active international courses with `course_url` | 243 | 243 | 246 |
| Active international courses without `course_url` | 63 | 63 | 60 |
| Active `official_course` links | 334 | 334 | 334 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

The six positive targets have zero manual locks, open locked updates, open Layer 4 items, exact dispositions, prior target receipts or active overlapping reader jobs.

## Held and next

- Western Sydney limits above 12 remain held because the verified set begins to admit older-edition handbook URLs. The six identity-unproved rows at positions 7–12 also remain fail closed.
- Murdoch remains the next distinct current-link proof with three verified rebinds.
- Torrens remains after Murdoch; its two current verified rebinds require reconciliation with the earlier pending Layer 4 and prior-receipt hold.
- Previously screened pre-2027 tuition and older-only intake priorities remain delivered or held under their recorded target-year, audience, identity, protection or evidence reasons; no material dependency change was found in this batch.

## Admissions observed separately

No new authorised-lane receipt rows were recorded after the Batch 35 branch checkpoint at `2026-12-15T13:10:04Z`. SS-Programme-Control made zero admissions.

## Claude handover

Replay the exact 12-row proof and require the six positive and six control keys in `cases.csv`, the three source-job pins, active mapping v31, rules hash, write stop and all protection/receipt/overlap guards. Only the authorised integration lane may invoke the existing writer with `p_limit=12`.

Do not substitute another limit. In particular, do not invoke 14, 30 or a larger limit: those cohorts include verified 2024–2025 handbook URLs. Do not create duplicate links, replace a populated URL, infer audience or identity, use the controls, or apply this evidence to another field.
