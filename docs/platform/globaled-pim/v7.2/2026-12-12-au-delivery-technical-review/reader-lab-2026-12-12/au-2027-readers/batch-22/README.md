# Batch 22 — Macquarie 2027 explicit-deadline proof recovery

**Role:** SS-Programme-Control
**Review branch baseline:** `e0af1f41e11b13d2b6c1a36c912b4d4b7d32e690`
**Pilot baseline:** `907fecdfba501c9c0b1deb8e695bea480858d938`
**Pinned reader build:** `8932310b5ecc`
**Target edition:** 2027
**Scope:** review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

Macquarie's deadline blocker changed materially. Batch 7 held 30 printed 2026 close dates because no stored relationship proved that a date applied to a specific 2027 intake. A fresh three-course run on the real pinned reader now binds two exact official course pages to active Session 1 2027 intake rows and returns `ROW_VERIFIED` for the deadline. The same proof path correctly rejects a third date as `DEADLINE_TOO_FAR_BEFORE_START`.

| Course | CRICOS | Active 2027 intake | Explicit deadline | Proof result |
|---|---|---|---|---|
| Bachelor of Education (Secondary) | `116112F` | Session 1, 22 February 2027 | 13 November 2026 | `ROW_VERIFIED` |
| Bachelor of International Studies | `118457J` | Session 1, 22 February 2027 | 13 November 2026 | `ROW_VERIFIED` |
| Master of Education | `118458H` | Session 1, 22 February 2027 | 5 July 2026 | `DEADLINE_TOO_FAR_BEFORE_START` |

No provider configuration change is required or justified. Mapping v29 already expresses the route and the pinned service proof is positive for the two exact pairs. The supported handover is therefore an existing-reader route for the authorised integration lane, not a new mapping or a live write from this lane.

## Before and after

| Measure | Before this review | After this review |
|---|---:|---:|
| Macquarie active 2027 intake rows | 302 | 302 |
| Macquarie active 2027 intake rows with a canonical deadline | 0 | 0 |
| Exact cases in this bounded run returning `ROW_VERIFIED` | 0 previously established for these inputs | 2 |
| Exact negative controls retained | 0 | 1 |
| Live admissions made by SS-Programme-Control | 0 | 0 |

The canonical count remains unchanged because live activation and admission are reserved for the authorised integration lane.

## Pins and evidence

- Job: `93d768de-b5e8-415c-95da-818df6aa42f4`; `fields_v1`; three of three items completed; zero failed; finished 14 December 2026 23:44 AEDT.
- Active mapping: Macquarie v29; hash `020e4e2fd14cce38d4cda977d41b3d0c638c9bd8a46ec33f69b498c0eddf5a1c`.
- Manifest settings: `1db08f71aea8000efcf8c1c982860332cb5ca536aff23cfae9f68234e08e6317`.
- Result settings: `612b40fffb55b32bbae6f3370573b8aa42f49e65a924624981e367d0ed970e5a`.
- Active rules: `0c461d90a66afbdcd735d0ad2975bf2b7405fb90dbb98e33bf0f99a7abaf9670`.
- Provider registration: active CRICOS `00002J`, evidence `abd3b6da-c538-48e8-aeda-f5cec7b44a23`, hash `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.
- Each course has an active CRICOS registration and `open_to_international=true`. The deadline snapshots have no separate `evidence_audience_signals` record, so this result must remain confined to the exact international course/registration/intake bindings; it is not a provider default and must not be broadened to domestic or other courses.

## Guardrails

For all three exact course/intake pairs: zero manual locks, zero open locked-field updates, zero open Layer 4 items, zero same-job receipts, zero prior course deadline receipts and zero current canonical deadlines. Earlier and later editions remain untouched.

The bounded post-Batch-21 scan covered 34 university or university-college `fields_v1` jobs completed after `2026-12-14 10:47:03.82789+00` through `2026-12-14 12:50:51.889698+00`. The only other fresh `ROW_VERIFIED` deadline output was UNE, whose existing deadline route was already delivered in Batch 8; it was skipped as unchanged. Newcastle fee outputs remained `TARGET_YEAR_UNPROVED`; ANU and UNSW fresh outputs were already filled. No repeated hold was republished.

## Claude handover

Use `COORD-S1.md` and `config-deltas.json`. Re-run the two positive and one negative proofs against the same pins. If the authorised integration lane writes deadlines, require per-case receipts and readback; do not admit the Master of Education control and do not convert the 13 November date into a Macquarie-wide rule.
