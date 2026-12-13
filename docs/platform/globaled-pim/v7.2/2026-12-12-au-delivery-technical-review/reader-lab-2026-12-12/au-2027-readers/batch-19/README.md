# AU 2027 readers — Batch 19

**Role:** SS-Programme-Control  
**Date:** 14 December 2026 (AEDT)  
**Target edition:** 2027  
**Baseline:** `242bca43f0619df2666fbdf85a5036e48a09f582`  
**Outcome:** five bounded Southern Cross University English replacements are ready for the authorised integration lane; no live write was made.

## Material result

Two fresh reads under the sole active Southern Cross mapping v23 expose five service-compatible IELTS replacements through the real D74 proof function. Every row is bound to an active CRICOS registration, the exact current official course page and an international view.

| CRICOS | Course | Current | Candidate |
|---|---|---|---|
| `082686G` | Master of Social Work (Professional Qualifying) | IELTS 7.0; no components | 7.0; R7/W7/S7/L7 |
| `108576G` | Master of Naturopathic Medicine | IELTS 7.0; no components | 7.0; R7/W7/S7/L7 |
| `118520G` | Graduate Certificate in Information Technology | IELTS 6.0; no components | 6.0; R5.5/W5.5/S5.5/L5.5 |
| `119127H` | Graduate Diploma of Information Technology | IELTS 6.0; no components | 6.0; R5.5/W5.5/S5.5/L5.5 |
| `120526E` | Diploma of Health and Human Sciences | IELTS 5.5; no components | 7.0; R7/W7/S7/L7 |

The last row is an exact course-specific correction from the current official page. It is not a provider default and is not propagated to another course. No fee or intake date is used to prove English applicability.

## Pinned proof

| Proof result | Rows | Treatment |
|---|---:|---|
| `ROW_SUPERSEDES` | 5 | Ready through the existing governed English route. |
| `FIELD_ALREADY_FILLED` | 2 | Negative controls; no update. |
| `IELTS_BLOCK_INCOMPLETE` | 60 | Fail closed; no score or component inference. |

- Reader build: `8932310b5ecc`
- Jobs: `17dae05b-6a58-421e-9b1c-8d6bc09fdb39` and `3f7310c6-39e9-4fef-a2f7-0b501a652da8`
- Active mapping: v23, `2c93369af9cfd4272b4c0b80b91e8db8ab2d044a25651dfc8f8fec950553cfb8`
- Active rules: `3fbae2623bef0e90f02c72644eb53cb0c761f98a70c3331fda85cb733b4e5ffb`
- Result settings: `37c29f34383234c62951f5204edd04c29e4d1bf37219d2161ad29b4b160af98d`
- Manifest settings: `682df5a99a3f64bfcc08661b07ed0918b77a4f71b37b40af6d351d9f07020864`

Before/projected after: five active IELTS rows remain five; complete component blocks increase from zero to five; four overall scores remain unchanged and one exact course score changes from 5.5 to 7.0. This batch changes no live count.

## Priority recheck

- Newcastle's fresh qualified v51 fee read returns 89 `TARGET_YEAR_UNPROVED` rows. No 2027 tuition delta is proposed.
- Deakin's fresh active v19 intake read returns five `FIELD_ALREADY_FILLED` controls.
- CSU's fresh qualified v15 intake read returns 12 `FIELD_ALREADY_FILLED` and four `TARGET_YEAR_UNPROVED`; no intake delta is proposed.

Southern Cross tuition was reviewed in Batch 03; Southern Cross English has not previously been delivered in batches 01–18.

## Authorised lane only

Claude/S1-Build may recheck every pin and guard and, only if unchanged, invoke the two bounded `security.d74_english_batch_v1` routes recorded in `config-deltas.json`. No provider default, broad English policy or inferred component is authorised. This folder contains no raw page, quote or secret and performs no activation or canonical write.

New admissions: **0**.
