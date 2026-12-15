# Batch 32 — UniSQ explicit deadline for a 2027 intake

**Role:** SS-Programme-Control  
**Date:** 15 December 2026 (AEDT)  
**Review branch baseline:** `452436b291100fb4c5bfdcc1a519085c7b71cc8e`  
**Pilot baseline:** `9d7b9903dc8e485de8c4bd82506bb8fb6f2d451d`  
**Pinned general fields reader build:** `8932310b5ecc`  
**Target edition:** 2027  
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The current official University of Southern Queensland international course page for CRICOS `089812F`, Master of Professional Psychology, produces one exact `ROW_VERIFIED` application deadline for its active 2027 Block 1 intake:

| 2027 intake | Start date | Explicit application deadline | Proof |
|---|---|---|---|
| Block 1 | 18 January 2027 | 14 September 2026 | `ROW_VERIFIED` |

The deadline's calendar year is earlier than the intake's year, but applicability is not inferred from that date. The real D74 proof binds the printed deadline from the current official international course page to the exact active 2027 intake row. Replaying the same job against reporting years 2026 and 2028 fails closed with `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE`.

No provider configuration change is required. The existing governed deadline writer already represents this case. SS-Programme-Control did not invoke `security.d74_deadline_batch_v1`.

## Positive and negative tests

The completed `fields_v1` job `a32279e9-e048-415b-94bf-3703b71766b0` contains 46/46 successful outputs and zero failures. The real proof picker returned:

| Reporting year | Rows | Result | Treatment |
|---:|---:|---|---|
| 2027 | 1 | `ROW_VERIFIED` | Existing writer route, bounded to this exact course/intake/evidence key |
| 2026 | 1 | `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE` | Negative control; no write |
| 2028 | 1 | `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE` | Negative control; no write |

The other 45 successful job items produced no deadline proof for this bounded route. A capture date, URL year or another field's year is not substituted.

## Evidence, audience and identity

- Provider: University of Southern Queensland, `551383f9-7732-4588-a843-dd2b97c13f6f`; active CRICOS registration `00244B`, no `valid_to`.
- Course: `c7d3b6d8-cb64-4328-9092-6accd1a073f6`; CRICOS `089812F`; active, international-open, registration has no `valid_to`.
- Intake: `a7c6afc5-2ddd-4607-8d2e-afd26ba87eda`; active Block 1; start `2027-01-18`; current deadline null.
- Evidence: `2a08b101-fbbb-4a3d-8b4b-c01286e34d97`; SHA-256 `e5dfc94dd6f4deeb0e82d11de45e637f9372f9677e6a963639cbe750775124bc`.
- Official URL: `https://www.unisq.edu.au/study/degrees-and-courses/master-of-professional-psychology?studentType=international`.
- The evidence row has no separate audience stamp. The pinned reader output itself records `international_view=true`, `domestic_view=false`, `quote_on_page=true` and `date_in_quote=true`; the URL's explicit international view and the international-open course are retained as required guards. No audience default is created.

The deadline evidence proves no tuition, intake start, English requirement, AER, scholarship, eligibility, domestic value or course-link change.

## Reader, mapping and rule pins

- Job reader build `8932310b5ecc`; result settings SHA-256 `55cc8d7c1fb8647a43c2e4003e54608683628f587a3c829fc62fc2b2bfb10b5f`.
- Manifest settings SHA-256 `d9368d2e9d464e98aee8af5e7a50c56fb8f7e7ffc38ba7c0b751c74f4ab4efb9`; manifest year context `fee_year=2027`; 46 items.
- Manifest and current active mapping: v9, SHA-256 `93daa227c126d45f992ed8b19e86f999c388482f94eca4998386845d6687104a`.
- Mapping v9 was originally qualified on build `11945757b9bd`; the current D74 contract explicitly returns `mapping_qualified=true` for the later pinned job. The build difference remains a mandatory recheck.
- Active rules SHA-256 `bd993d1627111fdf0e41d94564e37db941a6c261c491e2b9bb48f61ca0176f38`; all 46 readings share this hash.
- Deadline proof picker MD5 `824175a9c2af89e23cc5989a49c1a222`; deadline writer MD5 `8473907cdcc65c032157f2702bdea986`.
- `d74_write_stop_v1(provider, 'deadline', 2027)` returned null.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| UniSQ active international courses | 253 | 253 | 253 |
| UniSQ courses with an active explicit deadline | 0 | 0 | 1 |
| UniSQ active 2027 intakes | 152 | 152 | 152 |
| UniSQ active 2027 intakes with a deadline | 0 | 0 | 1 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

The exact target has zero manual locks, open locked updates, open Layer 4 items, exact field batches, exact dispositions or receipt batches. No overlapping active reader job was found.

## Other distinct pairs screened

- Melbourne 2027 tuition: all 22 current proof rows are already filled.
- UTS 2027 tuition: current rows are already filled or lack an official course binding.
- Wollongong 2027 tuition: the unchanged session-versus-course fee-basis conflict remains held.
- UniSC fees are filled; UniSC English, JCU English, Avondale English and NIDA English fail exact IELTS or international-view controls.
- ACAP English is filled or lacks an official course binding; UQ College fees remain `FEE_BASIS_UNPROVED`.
- Federation's fresh deadline row is already filled; UNE's fresh positives repeat an already-delivered route.

## Admissions observed separately

After the Batch 31 watermark, the authorised integration lane recorded 132 official-link receipt records across 73 distinct courses: Flinders 20 receipts / 11 courses and Western Sydney 112 receipts / 62 courses. Exact IDs and course codes are in `ENGAGEMENT.md` and `config-deltas.json`.

These are external authorised-lane admissions, not admissions made by SS-Programme-Control.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Replay the exact 2027 proof and require the same single `ROW_VERIFIED` course/intake/evidence/hash. Require the 2026 and 2028 negative controls to remain `NO_REPORTING_YEAR_INTAKE_AFTER_DEADLINE`. Recheck current registrations, international view, job/build/settings, mapping v9/hash, rules hash, evidence, intake state, protections, dispositions, receipts and write stop. Only the authorised integration lane may invoke the existing deadline writer with `p_limit=1`.

Do not carry the 2026 date to another intake, treat it as a 2026 edition, infer audience, or use the evidence for another field.

