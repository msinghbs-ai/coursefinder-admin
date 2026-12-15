# Batch 31 — Adelaide course-level IELTS component supersessions

**Role:** SS-Programme-Control

**Date:** 15 December 2026 (AEDT)

**Review branch baseline:** `2f0bf86f24889ef54c012b3d04ed0b89e5ca3c70`

**Pilot baseline:** `ad8825b803c9b626544231c7f3a4302e9debe05d`

**Pinned general fields reader build:** `8932310b5ecc`

**Target edition:** 2027

**Scope:** GitHub review artefacts only; no deployment, writer, admission, Layer 4 action or live mutation

## Material result

The completed pinned `fields_v1` job `54df4fba-7cd0-4194-a3cb-e76c833dc641` exposes ten distinct Adelaide University courses whose existing active IELTS rows have the correct overall score but no component scores. Exact official course-page evidence supplies all four components without changing the overall score:

- eight courses remain IELTS overall 6.5 with reading, writing, speaking and listening each 6;
- Master of Social Work and Bachelor of Laws (Honours), Bachelor of Journalism remain IELTS overall 7 with every component 7.

The existing governed English writer supports an in-place `ROW_SUPERSEDES` operation. It preserves the prior row in `pipeline.field_supersessions`, replaces the evidence binding and adds the exact component scores. No new English row or inferred test is proposed. SS-Programme-Control did not invoke `security.d74_english_batch_v1`.

## Exact cohort and controls

`security.d74_english_proofs_pick_v1(provider, job, 2027)` returned 13 evidence rows across 11 courses:

| Proof result | Evidence rows | Distinct course treatment |
|---|---:|---|
| `ROW_SUPERSEDES` | 12 | Ten writer-ready courses; two same-value generic pages are duplicate controls |
| `FIELD_ALREADY_FILLED` | 1 | Non-writing control |

Master of Strategic Communication and Master of Environmental Policy and Management each have a year-specific international page and a generic current page with the same IELTS reading. The writer's deterministic evidence ordering selects the lower evidence UUID, which is the `/2027/.../int/` page in both cases, and treats the generic page as `DUPLICATE_VERIFIED_IELTS`. Conflicting duplicates would fail closed.

## Edition and audience basis

English is not assigned a reporting edition. Active global rule 164 explicitly sets `year_sources=["not_required"]`: the current course's own page can prove its current English requirement because English rows carry no edition year. This is not an inference from a fee, intake or capture date.

Where both page forms exist, Adelaide's active provider rule 231 prefers `/study/degrees/<year>/<slug>/int/`. All selected and control outputs record `international_view=true`. Evidence metadata has no separate audience label, so the international-view reader result and each course's `open_to_international=true` status are retained as explicit guards. No domestic value is introduced.

The English evidence proves no fee, intake, deadline, scholarship, eligibility or course-link value.

## Reader, mapping and rule pins

- Reader job: `54df4fba-7cd0-4194-a3cb-e76c833dc641`; route `fields_v1`; state `done`; 13/13 successful; zero failed.
- Reader build: `8932310b5ecc`; result settings SHA-256 `bc6802b988b169df0fe3be01c26beeaf8d79aee447e97235c12f46f94adcf31f`.
- Manifest settings SHA-256: `47306a3b0a9c1def12efe08db8f951f9330c2e135fd36ed4914ed42eb26ea258`.
- Manifest and current active mapping: v19, SHA-256 `1db588e5b562524f8d7a23c8a2d4ce9546a578aedb7f37fe8fa12dbc69e7a0a2`.
- Mapping v19 was originally qualified on build `e4963441dda6`; the current D74 proof explicitly accepted the later pinned build and the same active mapping hash. This build difference must be rechecked, not hidden or converted into a default.
- Service rules SHA-256: `313af6ae46c3ffde2198be0a2c96d30df8f808f1240050ee20077bd388e7f866`.
- Relevant active rules: IELTS only (11), `band_detail=lowest_only` (14), `on_filled=supersede_if_differs` (81), `year_sources=["not_required"]` (164), Adelaide page preference (231).
- English proof MD5: `ecc24b969e5624a35db68ccb46c98c9c`; picker MD5: `a9f91874450b1a1243de605453985993`; writer MD5: `0c0ea778d018b9e3215236dea845739f`.
- Provider registration: CRICOS `04249J`, active with no `valid_to`; evidence `abd3b6da-c538-48e8-aeda-f5cec7b44a23`, SHA-256 `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.

## Before and after

| Measure | Before | After this docs-only review | Projected after authorised-lane recheck and write |
|---|---:|---:|---:|
| Adelaide active IELTS rows | 475 | 475 | 475 |
| Active IELTS rows with component scores | 268 | 268 | 278 |
| Active IELTS rows with empty component scores | 207 | 207 | 197 |
| Candidate rows updated in place | 0 | 0 | 10 |
| New English rows | 0 | 0 | 0 |
| Prior rows recorded as superseded | 0 | 0 | 10 |
| Live admissions made by SS-Programme-Control | 0 | 0 | 0 |

## Guard results

- all 11 courses have active CRICOS registrations with no `valid_to` and are open to international students;
- ten candidate rows have matching current overall scores and empty component JSON;
- zero exact D74 batches, dispositions or receipts exist for this provider/job/field/year;
- zero candidate manual locks, open English Layer 4 items or prior field resolutions;
- `d74_write_stop_v1(provider, 'english', 2027)` returned null;
- automatic publication is disabled;
- the only other provider-matching reader job is an old `stopped` link job from 5 December 2026, not active overlapping work.

## Other distinct pairs screened

- Adelaide fees were already filled in this reader job.
- Six Adelaide intake rows were filled; five correctly failed `RULE_B_PERIOD_NOT_IN_QUOTE` and are not broadened.
- UWA, Curtin, Federation and Victoria University fresh cohorts were filled or held by existing proof controls.
- UTS remained held by incomplete IELTS blocks and unproved international view.
- SAE remained held by quote-not-on-page or target-year-unproved controls.
- AFTRS and AIE produced no supported D74 fee, English or intake candidate.

## Admission reconciliation

After the Batch 30 watermark, the authorised integration lane recorded 109 receipt records across 91 distinct course-link updates: UQ 11 courses, QUT 11, Swinburne 10, Canberra 1, Adelaide 1, Victoria University 49 and Sydney 8. Exact receipt and course-code lists are in `config-deltas.json` and `ENGAGEMENT.md`.

These are external authorised-lane admissions, not admissions made by SS-Programme-Control.

## Claude handover

Use `COORD-S1.md`, `config-deltas.json`, `cases.csv` and `checks.sql`. Re-run the exact proof for provider `de2201a1-69ee-40ff-b6aa-0e54e535e6c0`, job `54df4fba-7cd0-4194-a3cb-e76c833dc641`, year 2027. Require the same 13 evidence rows, ten selected distinct supersessions, two same-value duplicates and one already-filled control. Recheck the reader build, settings, mapping v19/hash, rules, evidence hashes and URLs, international view, registrations, current rows, protections, receipts, dispositions and write stop. Only the authorised integration lane may invoke the existing writer with exact `p_limit=13`.

Do not convert the English rule into a 2027 value, use fee or intake years as English proof, broaden beyond IELTS, admit the duplicate controls, alter the overall score or infer domestic applicability.
