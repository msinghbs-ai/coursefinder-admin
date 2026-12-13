# COORD-S1 handover · Batch 11

## Integrate one configuration draft only

Federation University Australia (`9cc8ef21-52ec-4c18-849a-598ba1072459`, CRICOS `00103D`) supports one review-only provider reader rule:

- field: `all`
- key: `course_code_patterns`
- exact value: use [config-deltas.json](config-deltas.json)
- active mapping: v25, SHA-256 `eeafa9255e7e307d7cac088c96bdbeda5ec218389ca36cc5083d4271da6c8c0f`
- qualified reader build: `11945757b9bd`
- value MD5: `d5995a21314586807dfe3852e16b703d`
- value SHA-256: `52ce4e686da596bb14153ccf4c8d0113204c221f8666496abf4bae1343856ef2`

The exact allowlist passed the current validator. Read-only replay gives 57 unique course/code pairs, 57 projected stores, zero verifies and zero conflicts. Eight accepted courses lack `course_url`; the identifier refresh does not fill them.

## Required recheck immediately before integration

1. Branch, Pilot, Rule 0 and migration pins are unchanged.
2. Federation mapping v25, mapping SHA and reader build remain the single active mapping.
3. No provider `all.course_code_patterns` rule or `provider_course_code` identifier has appeared.
4. Registration `00103D` and all accepted evidence IDs/hashes still match.
5. Re-count locks, Layer 4 work and identity conflicts.
6. Apply only the exact allowlist via `security.reader_rule_set_v1` in the authorised configuration lane.
7. Treat `public.svc_provider_course_codes_refresh_v1` as a separate live mutation requiring separate authority.

## Do not integrate

- Do not replace the allowlist with the broad Federation URL shape.
- Keep all 16 reused codes / 52 courses excluded.
- Keep `DSO0` excluded until its course/evidence binding is reconciled.
- Keep the explicit 2027 `EY9.MEC` handbook link excluded until Civil/Mechanical ownership is reconciled.
- Do not treat URL edition or evidence capture date as proof for another field.
- Do not touch Layer 4, CI, schedules, settings, maintenance or consumer APIs.

New admissions in this batch: **0**.

