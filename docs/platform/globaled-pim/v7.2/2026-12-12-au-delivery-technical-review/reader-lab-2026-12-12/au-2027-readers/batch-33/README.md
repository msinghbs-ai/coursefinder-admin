# Batch 33 — QUT exact official course links

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `72253c233b67f77ac25aeb160330dddb3c3fed40`  
**Pilot baseline:** `c0267ba15d0729b2eb13433c994371510561968b`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027 service-run scope  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The existing governed official-link reader returns nine exact `ROW_VERIFIED` QUT course pages in the bounded `p_limit=30` cohort. Every positive page contains the exact active CRICOS course code, every course is active and open to international students, and no exact URL is already an active `official_course` link.

The existing writer route would:

- insert nine new international `official_course` link rows;
- fill the one blank `course_url`, CRICOS `080481D`, from its proved official page;
- retain, without overwriting, the eight other courses' current official URLs; and
- leave the other 21 cohort rows non-writing or unchanged.

No provider configuration change is required. SS-Programme-Control did not invoke `security.d74_link_batch_v1`.

## Positive and negative tests

The real current proof contract was replayed twice with provider `2c4f515c-c146-4e90-ba8a-294130aa1f40`, reporting year 2027 and exact limit 30. Both replays returned the same cohort:

| Result | Rows | Positions | Treatment |
|---|---:|---|---|
| `ROW_VERIFIED` | 9 | 1–9 | Existing governed writer route |
| `FIELD_ALREADY_FILLED` | 14 | 10, 12–15, 17–18, 20–21, 23, 25, 28–30 | No new write |
| `IDENTITY_UNPROVED` | 5 | 11, 16, 24, 26–27 | Fail closed |
| `LINK_HELD` | 1 | 19 | Fail closed |
| `LINK_NOT_COURSE_PAGE` | 1 | 22 | Fail closed |

The exact limit is part of the proposed service call. A different limit selects a different cohort and must not be substituted without a fresh review.

## Evidence, audience and identity

- Provider: Queensland University of Technology; active CRICOS registration `00213J`, no `valid_to`.
- Positive courses: nine active, international-open courses with nine current active CRICOS registrations and no `valid_to`.
- Evidence: nine retained official `qut.edu.au/courses/` pages, captured 5 December 2026; IDs and SHA-256 hashes are in `cases.csv`.
- Identity basis: exact CRICOS code on each page (`basis=cricos_code`).
- The evidence rows have no separate audience stamp. No audience default is introduced by this review. The existing governed link writer's international-link contract, exact active CRICOS identity and `open_to_international=true` are retained as mandatory gates.
- Eight target courses have earlier receipts for different QUT official-page URLs. The nine exact URL/evidence/hash inputs in this batch have zero dispositions and zero matching active links; the prior receipts are not treated as proof for these URLs.

These links prove no fee, AER, English requirement, intake, deadline, scholarship, eligibility or domestic value. Their 2027 scope is the governed service-run scope; the uneditioned URLs do not prove another edition or field.

## Reader, mapping and rule pins

- Source job `fbe4af55-5e30-4ba6-9dfa-e701906537eb`: `page_text_v1`, done, 300/300, zero failures, reader build `ac3969b4bb6c`.
- Job/result settings SHA-256 `48927161c39b76c69140d3d2889aef2fbfc9ea226cfd41ca238d7fc9479b4068`; manifest settings SHA-256 `a8b40edb63158c761526e814ddb0b7177f45e0aedf7895e3895cfc85fa785809`.
- Source manifest mapping v6, SHA-256 `48754f860e435a25d5ac8ef2fcf0db9d7827f1e7969d367549422dc77e9663b3`.
- Current active mapping v13, SHA-256 `7bed727877c12b0a60e68fa79df789df3745029ab0f64576b6881f62f4987648`; qualified reader build `ac3969b4bb6c`; the current gate returns `job_mapping_qualified=true` for the source job.
- Active rules SHA-256 `b932ca5736c59ecfa622caaf7a4fec10890509e7d847fb9fc49ab0857fb626fb`; write stop null.
- Link proof MD5 `443faab51e20e681d7ac0e60a68a93d7`; link writer MD5 `b64f0a81dc04d80c7f88c9618a8844ab`.
- Pilot head `c0267ba...` only changes search-refresh comparison logic; it does not change this link contract.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Active international QUT courses | 294 | 294 | 294 |
| Active international QUT courses with `course_url` | 113 | 113 | 114 |
| Active international QUT courses without `course_url` | 181 | 181 | 180 |
| Active QUT `official_course` links | 295 | 295 | 304 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

The exact target has zero manual locks, open locked updates, open Layer 4 items, exact dispositions or active overlapping QUT reader jobs. The route adds nine links plus one blank URL fill; it does not replace the eight populated URLs.

## Other distinct pairs screened

- The initial QUT limit-12 cohort had two valid alternate pages but no missing URL gain; it was not selected.
- Newcastle's fresh 32-row tuition job still has `international_view=false` and no proved international fee.
- Curtin's current proof remains held because the qualified v31 mapping is not the active v28 mapping.
- UQ intake rows remain `QUOTE_NOT_ON_PAGE`; Bond rows remain target-year unproved; UOW rows remain binding-missing or filled.
- Swinburne's fresh intake rows are already filled.
- No changed evidence, mapping, rules, registration or receipt dependency released the earlier UNSW, ECU, CQU, ANU, Newcastle, CSU or Deakin holds/deliveries.

## Admissions observed separately

One external authorised-lane intake admission not present in Batch 32 was observed: Flinders University, CRICOS `085908G`, Semester 2 start 26 July 2027, receipt `277568`. It is not work performed by SS-Programme-Control. The five Deakin receipt IDs `150001`–`150005` were old Batch 10 rows whose read-back timestamp changed; they are not new admissions and are excluded.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 30-row proof cohort and require the same nine positive course/URL/evidence/hash keys and the same 21 controls. Recheck current registrations, course states, existing URLs, exact active links, job/build/settings, mapping qualification, active mapping v13/hash, rules hash, protections, dispositions, receipts, overlap and write stop.

Only the authorised integration lane may invoke the existing writer with `p_limit=30`. Do not call it with another limit, overwrite any populated `course_url`, reactivate held links, infer audience, or use these pages for another field.
