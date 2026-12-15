# Batch 37 — Torrens bounded current-page course links

**Role:** SS-Programme-Control  
**Date:** 16 December 2026 (AEDT)  
**Review branch baseline:** `86c4219c2e66b96e0afb34625c1741be5f480ad8`  
**Pilot baseline:** `8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027 service-run scope  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

Torrens University Australia now has a safe two-course route at exact `p_limit=20`. The real pinned proof returns two `rebind / ROW_VERIFIED` rows, twelve `IDENTITY_UNPROVED` controls and six `LINK_NOT_COURSE_PAGE` controls. The two positives are current provider-owned research course pages with exact CRICOS-code identity, active international courses, active registrations and existing active official links. Both canonical `course_url` values are blank.

The earlier Batch 13 Torrens hold does not apply to these exact keys: each has zero open link Layer 4 items and zero prior link receipts. Source job `c7d83f89-3778-43c9-8734-cb85ef3e8d93` pins active mapping v9 and returns the current two-argument `job_mapping_qualified=true` under the Pilot s1959 active-configuration contract.

The existing governed writer filters for `ROW_VERIFIED`. At exact limit 20 it would rebind two existing links to current evidence and fill two blank canonical URLs. It would add no link row, replace no populated URL and must not act on the eighteen controls. No provider rule delta is needed. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

| Exact proof | Result | Rows | Positions | Treatment |
|---|---|---:|---|---|
| `p_limit=20` | `ROW_VERIFIED` | 2 | 2–3 | Existing governed writer route; two URL fills and two evidence rebinds |
| `p_limit=20` | `IDENTITY_UNPROVED` | 12 | 4–10, 12, 16–17, 19–20 | Fail closed; do not broaden shared-page or title identity |
| `p_limit=20` | `LINK_NOT_COURSE_PAGE` | 6 | 1, 11, 13–15, 18 | Fail closed; no link or URL change |
| `p_limit=10` | no verified row | 10 | bounded control | Not a substitute: it omits both positives |
| `p_limit=39–40` | four verified courses, including duplicate course/kind rows | 5–6 verified rows | wider mixed cohort | Held pending separate exact-key reconciliation; do not widen this route |

The 20-row cohort SHA-256 is `3fd7aeef255428427f1428537ee5506a780c43ab2f775b92513a3bc2d1b790f8`; positive SHA-256 is `b5d2f870ed1475b667c812fadb869318e7a2c3ee8db095ecd664da9703716d19`; control SHA-256 is `09046f50b0711b09c338eb26053dfcc41f6b319fdb7bc1ecb1ee6984e6e1aa0b`. The exact limit is a safety boundary, not a throughput preference.

## Evidence, audience and identity

- Provider registration: active CRICOS `03389E`, no `valid_to`; registration evidence `abd3b6da-c538-48e8-aeda-f5cec7b44a23`, SHA-256 `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.
- `108075F` Graduate Certificate of Research Studies: evidence `e45f919b-3dfb-4490-81a2-3fe7f29f6774`, SHA-256 `3cf60d35d069c84c4686b0d050f8cdf9bcff143fe9437365e39cea22baefedb0`.
- `096608G` Doctor of Philosophy: evidence `2b30678c-c7b6-4e2a-a4c5-d5b1a59a93fd`, SHA-256 `d5797363b6ae2feabb6ffa84c280944938571658a9b8243f333570965f5ac46c`.
- Both pages were captured on 15 December 2026 AEDT, are exact provider course pages and print the course CRICOS code. Their evidence metadata has no separate audience stamp. Audience is not inferred: active international course state, active CRICOS identity, an existing international official link and `ROW_VERIFIED` are all mandatory gates.

These pages prove no fee, AER, English requirement, intake, deadline, scholarship, eligibility or domestic value. The 2027 value is the governed service-run scope for this link cohort only.

## Reader, mapping and rule pins

- Source job `c7d83f89-3778-43c9-8734-cb85ef3e8d93`: `page_text_v1`, done, 110/110, zero failures, build `8932310b5ecc`.
- Result settings SHA-256 `8dec15c5e69838e1c9393321a4b3e982f2d845527616ae16667b8a7a81fc3d5c`; manifest settings SHA-256 `e5adb2b37b8e9476156160368cc9a907fb169b0abc3dc212d86b135263f950ce`.
- Manifest and current active mapping both pin v9 SHA-256 `85fd48f4ff12a736990596d1994b650088d33b96d992d83d96e3d0e15ad6ecda`; the current two-argument job qualification is true.
- Active rules SHA-256 `f57031e885af48bedc7792bab04735e084dab1029f9e59164daa0a91a5959378`; write stop null.
- Link proof MD5 `443faab51e20e681d7ac0e60a68a93d7`; link writer MD5 `b64f0a81dc04d80c7f88c9618a8844ab`; two-argument mapping-qualification MD5 `67fe92b4f84a1375d887574cf4adb3ef`.
- The link writer does not enforce s1959 mapping qualification internally. The authorised integration lane must therefore recheck the two-argument qualification before any invocation.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Active international Torrens courses | 191 | 191 | 191 |
| Active international courses with `course_url` | 53 | 53 | 55 |
| Active international courses without `course_url` | 138 | 138 | 136 |
| Active `official_course` links | 130 | 130 | 130 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

The two positive targets have zero manual locks, open locked updates, open Layer 4 items, exact dispositions, prior target receipts or active overlapping reader jobs.

## Tried, held and next

- Murdoch limit 30 has four apparent current-page positives, but their only source job uses mapping v3/build `ac3969b4bb6c` while active mapping v24 is build `8932310b5ecc`; current two-argument job qualification is false. No Murdoch delta is supported.
- University of Divinity has eleven current 2027 fee readings, but every row is `FEE_BASIS_UNPROVED`; no annual international fee default is inferred. Sixteen active 2027 international fees already exist across seventeen active international courses.
- La Trobe's current qualified fee candidate is `FIELD_ALREADY_FILLED`.
- The current field-candidate feed contains 20 pairs: all ten English pairs fail active/qualified mapping alignment; nine of ten fee pairs align, but delivered, filled or recorded holds remain. Continue with a distinct changed pair after Claude integrates or rejects this bounded route.

## Admissions observed separately

Fifty-four authorised-lane receipt rows across forty courses were observed after the Batch 36 branch checkpoint: University of Canberra 2, UNSW 1, Charles Darwin 40, Monash 1, University of Wollongong 8 and QUT 2. Exact receipt IDs are in `ENGAGEMENT.md`. SS-Programme-Control made zero admissions.

## Claude handover

Replay exact `p_limit=20` and require the two positives and eighteen controls in `cases.csv`, source-job pins, active mapping v9, current two-argument mapping qualification, rules hash, write stop and every protection/receipt/overlap guard. Only the authorised integration lane may invoke the existing writer with limit 20.

Do not substitute 10, 39, 40 or another limit. Do not create duplicate links, replace a populated URL, infer audience or identity, act on the controls, or apply this evidence to another field.
