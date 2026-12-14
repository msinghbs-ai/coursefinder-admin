# Batch 23 — Adelaide 2027 English component recovery

**Role:** SS-Programme-Control
**Review branch baseline:** `7b4563c7704333e66fc84ee1737c7ab536e6738e`
**Pilot baseline:** `907fecdfba501c9c0b1deb8e695bea480858d938`
**Pinned reader build:** `8932310b5ecc`
**Target edition:** 2027
**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

One distinct Adelaide University course–English pair is immediately service-compatible through its own one-item job:

| Course | CRICOS | Current IELTS | Candidate IELTS | Proof | Decision |
|---|---|---|---|---|---|
| Bachelor of Aviation | `115678J` | Overall 6.5; component object empty | Overall 6.5; Reading/Writing/Speaking/Listening 6.0 | `ROW_SUPERSEDES` | `READY_EXISTING_READER_ROUTE` |

The exact official snapshot is evidence `64843ded-1746-4c66-9219-4aa3197e5f96`, hash `9bc87d71438db90667557fd94a9a3e1208c948cce3651cf13a9c0d1d81fe4e89`, from Adelaide's Bachelor of Aviation page. The course is open to international students and has an active CRICOS registration. There is no standalone audience-signal row, so this result remains confined to this exact international course/evidence/registration binding and is not a provider default.

No provider configuration delta is required: active mapping v19 and the existing governed English route already express the case. The supported handover is one exact existing-reader service call for the authorised integration lane.

## Shared-job hold

The second fresh Adelaide job contains 20 further unreviewed `ROW_SUPERSEDES` courses after excluding three courses already delivered in Batches 16/20. The governed function `security.d74_english_batch_v1(uuid,uuid,integer,integer)` has a limit but no course filter. Invoking it on that job would also reconsider those three prior inputs. The 20 new cases are therefore fully pinned in `cases.csv` but held as `HELD_SHARED_JOB_REQUIRES_FILTERED_INTEGRATION_JOB` until the authorised lane creates or selects an exact filtered job. This lane did not create a job or invoke a writer.

## Before and after

| Measure | Before | After this docs-only review |
|---|---:|---:|
| Adelaide active IELTS rows | 475 | 475 |
| Rows with empty component objects | 207 | 207 |
| Rows with populated component objects | 268 | 268 |
| New exact review-ready routes | 0 | 1 |
| New exact cases pinned but held for filtered job | 0 | 20 |
| Live admissions | 0 | 0 |

## Contract and guardrails

- Ready job: `0798162e-3d94-4d96-bdef-169d4013fb23`; one of one item completed; zero failed; finished 15 December 2026 01:23 AEDT.
- Shared held job: `e4f71125-55d6-4460-ac0a-83725cc63660`; 31 of 31 items completed; zero failed; 24 `ROW_SUPERSEDES` and seven `FIELD_ALREADY_FILLED` controls.
- Mapping: active v19, hash `1db588e5b562524f8d7a23c8a2d4ce9546a578aedb7f37fe8fa12dbc69e7a0a2`.
- Manifest settings: `47306a3b0a9c1def12efe08db8f951f9330c2e135fd36ed4914ed42eb26ea258`.
- Result settings on the shared job: `bc6802b988b169df0fe3be01c26beeaf8d79aee447e97235c12f46f94adcf31f`; the one-item ready job has no stored result-settings value, so Claude must recheck that pin before writer use.
- Active rules: `313af6ae46c3ffde2198be0a2c96d30df8f808f1240050ee20077bd388e7f866`.
- All 21 exact new courses have active CRICOS registrations, empty current component objects, zero manual locks, zero open locked updates, zero open Layer 4 items and zero prior or same-job English receipts.

## Bounded cohort screen

Twenty university or university-college `fields_v1` jobs and 52 total jobs were screened after the Batch 22 watermark through `2026-12-14 14:56:56.111742+00`.

- CSU's new intake proofs are already filled or remain `TARGET_YEAR_UNPROVED`; the Batch 21 stale-evidence hold is unchanged.
- ECU produced only page text on draft mapping v3; no field proof exists.
- Newcastle and UNSW returned no new field proof suitable for integration.
- Sydney and Swinburne were already filled or lacked exact binding; Western Sydney remained `INTERNATIONAL_VIEW_UNPROVED`.
- Flinders English remained incomplete/unproved and its intake rows were already filled.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json` and `checks.sql`. Replay the exact positive proof for `115678J`; recheck the missing result-settings pin, protections and receipts; then use the existing governed writer only through the authorised integration lane. Do not invoke the shared 31-item job for the 20 held cases until an exact filtered job prevents prior delivered inputs from being reconsidered.
