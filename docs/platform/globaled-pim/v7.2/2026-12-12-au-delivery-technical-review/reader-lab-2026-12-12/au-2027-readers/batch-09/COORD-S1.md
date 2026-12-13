# COORD-S1 handover · Batch 09

## Integrate one configuration draft only

Flinders University (`0a42da16-8df1-4439-a929-4dfdd04b6d83`) supports one provider reader rule:

- field: `all`
- key: `course_code_patterns`
- exact value: use [config-deltas.json](config-deltas.json)
- active mapping: v23, SHA-256 `8e4da529572e4ed8e014fe1a3ca8bc217032fdd5b19cccb061232781c985b22c`, with no mapping-level course-code pattern
- value MD5: `a65309e496a3648401f6172736acc70e`
- value SHA-256: `65e86edd6a6223796c6af0197e27996436fec49629f4c0454802be526966020d`

The rule passed the current validator. Read-only replay against active official links gives 100 unique course/code pairs. The engine must continue to hold shared `MA` and `PHD` codes across eight courses and any course that presents multiple edition-specific codes.

Do not alter the existing `all.course_page_preference`: it intentionally selects `www.flinders.edu.au/study/courses/...` for field reading. The handbook rule is identity-only. A handbook edition path does not prove applicability of any field.

## Required recheck immediately before integration

1. Branch and Pilot pins are unchanged.
2. Flinders mapping v23 and its SHA are still active.
3. No provider `all.course_code_patterns` rule has appeared.
4. Current official link/evidence hashes still match the positive controls.
5. Manual locks, pending work and existing `provider_course_code` identifiers are re-counted.
6. Apply the provider rule only via `security.reader_rule_set_v1` in the authorised configuration lane.
7. Treat `public.svc_provider_course_codes_refresh_v1` as a separate live mutation requiring its own authorised integration step. Preserve every conflict; do not force or move identifiers.

## Review only; do not admit from this artefact

Victoria University has six non-canonical deadline candidates under existing configuration. Recheck each evidence hash, active rules SHA and exact intake applicability. Do not copy a course-page date to every 2027 intake. This batch authorises no write or admission.

Flinders tuition remains held separately. Do not use handbook edition, capture year or a different field's date to resolve it.

Do not touch Layer 4, CI, schedules, settings, maintenance or consumer APIs.

New admissions in this batch: **0**.

