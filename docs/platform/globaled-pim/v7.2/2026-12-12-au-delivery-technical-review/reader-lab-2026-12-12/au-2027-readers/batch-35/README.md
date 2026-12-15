# Batch 35 — Charles Sturt exact 2027 official course links

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `c8f831ca614bfa4b05adc545cefc52b78d6f3ba0`  
**Pilot baseline:** `c0267ba15d0729b2eb13433c994371510561968b`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027 service-run scope  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The current governed link proof returns fourteen exact `rebind / ROW_VERIFIED` rows for Charles Sturt University in the bounded `p_limit=30` cohort. Every positive is an active international course with a current active CRICOS registration and an already-active official link at the proved `study.csu.edu.au/international/courses/` URL. Nine canonical `course_url` values are blank; five already contain the same URL.

The existing writer route would rebind the fourteen active links to the newer exact page evidence and fill the nine blank canonical URLs. It would add no link row and replace no populated course URL. No provider rule delta is needed. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The real current proof contract was replayed twice with provider `f34fae5e-b5b9-4c82-a6ca-44bf0803020e`, reporting year 2027 and exact limit 30. Both replays returned the same cohort:

| Result | Rows | Positions | Treatment |
|---|---:|---|---|
| `ROW_VERIFIED` | 14 | 1–14 | Existing governed writer route; nine blank URL fills and fourteen evidence rebinds |
| `LAYER4_PENDING` | 5 | 15, 17, 22–23, 28 | Fail closed; no Layer 4 action |
| `LINK_OLD_YEAR` | 4 | 16, 21, 26–27 | Fail closed; preserve 2024/2026 editions |
| `IDENTITY_UNPROVED` | 5 | 18, 20, 24, 29–30 | Fail closed; no title or research-degree broadening |
| `LINK_NOT_COURSE_PAGE` | 2 | 19, 25 | Fail closed; no fee/archive or editorial page substitution |

The exact limit is part of the proposed service call. A different limit selects a different cohort and must not be substituted without a fresh review.

## Evidence, audience and identity

- Provider: Charles Sturt University; active CRICOS registration `00005F`, no `valid_to`.
- Positive CRICOS registrations: `119188F`, `057781F`, `016828B`, `074611E`, `119187G`, `025512C`, `103016B`, `120702E`, `022012C`, `0101018`, `036176A`, `107935H`, `068972G` and `107740H`.
- All positive URLs are provider-owned international course pages; every target course is `open_to_international=true`.
- Thirteen positives use exact title identity and `022012C` uses exact CRICOS-code identity. Exact evidence and link hashes are in `cases.csv`.
- Evidence metadata has no separate audience stamp. No audience default is inferred; the explicit international URL, international-open course state, active registration, current active link and current proof result remain mandatory gates.

These pages prove no fee, AER, English requirement, intake, deadline, scholarship, eligibility or domestic value. The 2027 value is the governed service-run scope for this link cohort; it is not copied to another field.

## Reader, mapping and rule pins

- Source jobs `0241bfff-23b2-4e1e-bd14-5d2852197bbd` and `9563227c-8f53-448d-9a4c-1c1314767e23`: `page_text_v1`, done, 11/11 and 22/22, zero failures, build `8932310b5ecc`.
- Both jobs pin result settings SHA-256 `d3de6f7be6629fb5670d784520cf72588f78b3fa858b117416566b83f36d6699` and manifest settings SHA-256 `f16976568effd1169bd72bf029a27c0bdd860f969703dbf685c6d7e7a7ae1cda`.
- Both manifests pin qualified mapping v15, SHA-256 `be56e2ecaa47fe88f18362e98e549c6cc2a87ed220c4cd4815d24c8d45d20646`; both return `job_mapping_qualified=true` under the current service gate.
- Active mapping versions 7 and 11 remain present, with SHA-256 `09acc1ff457c37d4360b5612d736f38e3a5d7afe9fe1c41fa916e7dc6ffdf40b` and `0dfd11b57dc49db848a6adecc5a7448d9d17e5514ef85426b50902e5a678b6d6`. This batch does not choose, activate or change a mapping. Claude must recheck the complete mapping state and abort if the current qualified-job gate no longer accepts both source jobs.
- Active rules SHA-256 `cad68c91e5e865252084a812f32d39eab251d72aa9dbdae546f70fb527f83276`; write stop null.
- Link proof MD5 `443faab51e20e681d7ac0e60a68a93d7`; link writer MD5 `b64f0a81dc04d80c7f88c9618a8844ab`.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Active international CSU courses | 67 | 67 | 67 |
| Active international CSU courses with `course_url` | 11 | 11 | 20 |
| Active international CSU courses without `course_url` | 56 | 56 | 47 |
| Active CSU `official_course` links | 45 | 45 | 45 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

The exact target has zero manual locks, open locked updates, open Layer 4 items, exact dispositions or active overlapping CSU reader jobs. Fourteen matching active official links already exist; the route adds no link row.

## Other distinct pairs screened

- Fresh CQU, Curtin, UTas, ACU, UniMelb, Wollongong, Western Sydney, Swinburne and Sydney field-reader jobs were already filled or failed the exact target-year, audience, binding or complete-English gates.
- Monash, Griffith, Macquarie, UWA, ANU, Bond, Federation, Southern Cross, Newcastle, Sunshine Coast, Wollongong and Melbourne 30-row link cohorts produced no verified missing-field route.
- Western Sydney now has a materially changed 30-row link cohort with sixteen verified rows; it was not mixed into this bounded batch. Its earlier older-edition/protection hold must be re-evaluated against the exact new cohort before any route is drafted.
- Murdoch has three current verified rebinds and Torrens has two. They remain the next distinct link cohorts for receipt, missing-field, protection and prior-hold reconciliation.

## Admissions observed separately

After the Batch 34 branch checkpoint, the authorised integration lane recorded Swinburne intake receipts `280167` and `280168` for CRICOS `098496E`, start dates 1 March and 2 August 2027. These are not work performed by SS-Programme-Control.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 30-row proof cohort and require the same fourteen positive course/URL/evidence/hash keys and sixteen fail-closed controls. Recheck current provider and course registrations, course states, nine blank canonical URLs, fourteen active exact links, job/build/settings, qualified mapping v15, the full active mapping state, rules hash, protections, dispositions, receipts, overlap and write stop.

Only the authorised integration lane may invoke the existing writer with `p_limit=30`. Do not call it with another limit, create duplicate link rows, replace a populated URL, revive old handbook editions, act on Layer 4, broaden identity, infer audience, or use these pages for another field.
