# Batch 34 — JCU exact 2027 official course links

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `16ff20cd06424136c1559ec88978e191ffebc209`  
**Pilot baseline:** `c0267ba15d0729b2eb13433c994371510561968b`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027 service-run scope  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The current governed link proof returns two exact `course_url / ROW_VERIFIED` rows for James Cook University in the bounded `p_limit=30` cohort. Both courses are active and open to international students, have current active CRICOS registrations, retain an active official link at the proved international URL, and still have a blank canonical `course_url`.

This is a material change from the Batch 10 hold. That checkpoint found only older handbook links and inactive 2027 handbook inputs. The current proof uses two active `jcu.edu.au/courses/` links with fresh retained page evidence captured on 14 December 2026 and exact CRICOS identity.

The existing writer route would fill two blank canonical course URLs. It would not add or replace an official-link row. No provider configuration change is required. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The real current proof contract was replayed twice with provider `fe6af182-f5ca-4a3c-bfb4-b0773ff1b113`, reporting year 2027 and exact limit 30. Both replays returned the same cohort:

| Result | Rows | Positions | Treatment |
|---|---:|---|---|
| `ROW_VERIFIED` | 2 | 26–27 | Existing governed writer route; fill blank `course_url` only |
| `LINK_OLD_YEAR` | 14 | 1–3, 10–13, 15, 17, 19–22, 24 | Fail closed; preserve older editions |
| `LINK_NOT_COURSE_PAGE` | 10 | 5–9, 14, 16, 23, 25, 28 | Fail closed; no generic research-degree default |
| `LINK_NOT_PAGE_OF_RECORD` | 4 | 4, 18, 29–30 | Fail closed; no identity broadening |

The exact limit is part of the proposed service call. A different limit selects a different cohort and must not be substituted without a fresh review.

## Evidence, audience and identity

- Provider: James Cook University; active CRICOS registration `00117J`, no `valid_to`.
- Positive CRICOS courses: `086003G`, Graduate Certificate of Research Methods, and `118036H`, Graduate Certificate of Business Administration.
- Both official URLs contain the explicit `?international` view, and both courses are `open_to_international=true`.
- Page evidence IDs and SHA-256 hashes, link evidence IDs and hashes, current active link IDs, course registration evidence and exact job pins are in `cases.csv`.
- Identity basis is exact active CRICOS code on each retained page.
- The evidence metadata has no separate audience stamp. No audience default is inferred; the explicit international URL, active international course state, exact active registration and current proof result remain mandatory gates.

These pages prove no fee, AER, English requirement, intake, deadline, scholarship, eligibility or domestic value. The 2027 value is the governed service-run scope for this link cohort; it is not copied to another field.

## Reader, mapping and rule pins

- Source jobs `bc215428-7059-4d42-a08d-cb3952c5c8a8` and `dda62645-b2ec-4b5e-8e93-598b0c58ed18`: `page_text_v1`, done, 3/3 and 26/26, zero failures, build `8932310b5ecc`.
- Both jobs pin result settings SHA-256 `721100f69038f7e2696558b770d86e0baa42c0e186d2e5b5884e5971fa19115a` and manifest settings SHA-256 `244ebad6b23db828a7920a301a6b76b809d584f4a37244310fdd7854964145c9`.
- Both manifests pin active mapping v19, SHA-256 `4807278373cd37ad17bf8545bb7fe34814edaa9aa401697a0546b9c96f4dc357`; both return `job_mapping_qualified=true` under the current gate.
- Active mapping v19 was originally qualified on build `6a544707d971`; the current service gate explicitly accepts both later pinned jobs on build `8932310b5ecc`.
- Active rules SHA-256 `bb65df272414cda76464c1495d3570081610e39955527bed72ad61680e83326b`; write stop null.
- Link proof MD5 `443faab51e20e681d7ac0e60a68a93d7`; link writer MD5 `b64f0a81dc04d80c7f88c9618a8844ab`.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Active international JCU courses | 128 | 128 | 128 |
| Active international JCU courses with `course_url` | 34 | 34 | 36 |
| Active international JCU courses without `course_url` | 94 | 94 | 92 |
| Active JCU `official_course` links | 131 | 131 | 131 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

The exact two-course target has zero manual locks, open locked updates, open Layer 4 items, exact dispositions or active overlapping JCU reader jobs. Both matching active official links already exist; the route fills only the two blank canonical URLs.

## Other distinct pairs screened

- UTS intakes and English remain held: international view is unproved, one binding is missing, two intake rows are filled, and active mappings v28/v29 still conflict.
- Torrens and UTas fresh intake rows are already filled.
- Curtin has seven intake rows with missing official-course binding and a qualified mapping that is not the active mapping.
- Victoria University rows are filled, target-year unproved or fee-basis conflicts; its v29 job mapping is not the active v26 mapping.
- SAE intake rows still require an approved calendar; one SAE fee was already admitted externally.
- UNE deadlines are the previously delivered route and were not repeated.
- ECU's 30 verified rebind rows already have matching canonical URLs and active official links; they were not treated as missing-field gain.
- Flinders has eight current link positives, but Batch 9 already delivered the provider-link configuration. The changed exact proof cohort should be reconciled by the integration owner rather than overlapped here.

## Admissions observed separately

External authorised-lane activity after the Batch 33 watermark is recorded in `ENGAGEMENT.md` and `config-deltas.json`: one SAE 2027 fee, 62 UNSW official-link receipts across 31 courses, one Murdoch 2027 intake, and two La Trobe official-link receipts for one course. These are not work performed by SS-Programme-Control.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 30-row proof cohort and require the same two positive course/URL/evidence/hash keys and 28 controls. Recheck current provider and course registrations, course states, blank canonical URLs, active exact links, job/build/settings, mapping qualification, active mapping v19/hash, rules hash, protections, dispositions, receipts, overlap and write stop.

Only the authorised integration lane may invoke the existing writer with `p_limit=30`. Do not call it with another limit, create duplicate link rows, revive older handbook links, broaden research-degree identity, infer audience, or use these pages for another field.
