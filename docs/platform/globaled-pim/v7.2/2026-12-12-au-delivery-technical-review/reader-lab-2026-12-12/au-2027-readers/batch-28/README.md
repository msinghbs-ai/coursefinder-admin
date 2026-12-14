# Batch 28 — CDU 2027 official-link rebind and course URL recovery

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `b20cf8e5204f9c5c335ab9972e199349580d4399`  
**Pilot baseline:** `ad8825b803c9b626544231c7f3a4302e9debe05d`  
**Pinned reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The real D74 link proof path exposes seven exact Charles Darwin University courses as `rebind / ROW_VERIFIED` at positions 19–25 of the deliberately bounded replay `security.d74_link_proofs_v1(provider, 2027, 25)`.

All seven have active exact CRICOS registrations, `open_to_international=true`, an existing active international `official_course` link at the same official CDU URL and a changed exact stored evidence hash. Three have blank canonical `course_url` values and would be filled by the existing governed writer; those three all come from pinned reader build `8932310b5ecc`. Four already have the same canonical URL and receive only an evidence rebind. Two of those four evidence-only rows came from completed reader build `11945757b9bd`; they are retained as explicit dependencies because the service cannot selectively omit them. Candidate evidence has no separate audience signal, so the route preserves the existing international link audience and does not infer one.

This is an existing service route, not a new provider default. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The exact `p_limit=25` replay returns 25 ordered operations:

| Positions | Proof result | Rows | Treatment |
|---|---|---:|---|
| 1–18 | `read_page / LINK_NEEDS_PAGE_OF_RECORD` or `LINK_QUERY_PAGE` | 18 | Fail closed; no link or URL admission |
| 19–25 | `rebind / ROW_VERIFIED` | 7 | Review-ready exact evidence rebinds; three blank URL fills |

The negative split is three `LINK_NEEDS_PAGE_OF_RECORD` and 15 `LINK_QUERY_PAGE`. A different limit is a different cohort. The authorised lane must replay exactly `p_limit=25` and require the same positions, course IDs, evidence IDs and hashes.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| CDU active courses with nonblank `course_url` | 32 | 32 | 35 |
| CDU active courses with blank `course_url` | 143 | 143 | 140 |
| CDU active official course links | 154 | 154 | 154 |
| Existing link evidence rebinds | 0 | 0 | 7 |
| New link rows | 0 | 0 | 0 |
| Live admissions made by this batch | 0 | 0 | 0 |

## Pins and guardrails

- Provider: Charles Darwin University, `6f5cb7f7-7c70-4c06-970f-f368c3a786e2`; active CRICOS registration `00300K`.
- Provider-registration evidence: `2fb1aa42-171a-432b-b6aa-715083a2a5f2`; SHA-256 `110ecc9cfee5ae995156c617eb0956ab3dadba3a683181d08bf6cb4299e8dc8f`.
- Exact course-registration evidence is pinned per row in `cases.csv`.
- Link proof definition MD5: `443faab51e20e681d7ac0e60a68a93d7`.
- Link writer definition MD5: `b64f0a81dc04d80c7f88c9618a8844ab`.
- Sole active mapping v11: SHA-256 `660edb5b14b3a9c1606d9778023c0a17bd431e61d87e5510671d99d89a6d0fdd`.
- The four source page-text jobs also record active mapping v11. Three use pinned build `8932310b5ecc`, manifest settings `3335435f2dddf4b30c0965e5cb3cd10522a2f67b2f0a2a9e7282bf11f9602a30` and result settings `d08f80b29ef24a667879488909dd1e9e3afb876410459d194bc7840b3ef45d1a`. One evidence-only job uses build `11945757b9bd`, manifest settings `13dd60257b8a92ad00fbfc359257c4d5f7c3775cf0fdaa0eae3275f4119106e6` and result settings `057b0f137340be0fd15342f1d7aded81c38b49036ff10ec61e3f7a2d110d5ccd`.
- Active rules: `7b8d3b36d36979d5224f1c0b936482fadedec40915ad7e5e900d71125b3eb916`.
- `d74_write_stop_v1(provider, 'official_link', 2027)` returned null.
- Exact cohort guards: zero manual locks, open locked updates, open link Layer 4 items, exact dispositions, target receipts or prior positive link dispositions.

## Changed blocker: ACU older-edition contamination

The ACU 20-limit route returns 17 `ROW_VERIFIED` rebinds, but positions 1 and 11 are editioned handbook URLs for 2025 and 2026 and both current canonical course URLs are blank. The writer would therefore promote those older-edition URLs while processing the otherwise-ready cohort. The service accepts only provider, year and limit and cannot omit those rows.

No ACU route is drafted. CRICOS `084791B` is held on evidence `47fab9d2-4d04-4445-aab5-03c90259a201` / `00b49976bac755aba561e974a389514502ef6742835710c4363d0bca86e5d7b5`; CRICOS `117559M` is held on evidence `4c476395-6c04-4ace-8617-0c37ff0ea97a` / `32d59df3741d1e8d1293a93f08efa39bf402d77f9fe966875101ff370e7acf54`. A capture date or successful title match does not make either URL applicable to the 2027 current-link fill.

## Admission reconciliation

No new authorised admissions appeared after the Batch 27 admission watermark once the already-reported USQ receipts `271157`–`271161` and Deakin receipts `150001`–`150005` were excluded. Deakin's batch readback timestamp advanced, but it contains the same five receipts and is not a new admission.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 25-limit CDU proof; require positions 1–18 to remain fail closed and positions 19–25 to remain the same seven exact rebinds. Recheck mapping v11, both source reader-build/settings pairs, rules, write stop, evidence hashes, active CRICOS registrations, current international links, protections, exact receipts and dispositions. Only then may the authorised integration lane invoke the existing bounded writer. Do not widen the limit, infer audience, admit the ACU cohort or count projected URL fills as admissions.

