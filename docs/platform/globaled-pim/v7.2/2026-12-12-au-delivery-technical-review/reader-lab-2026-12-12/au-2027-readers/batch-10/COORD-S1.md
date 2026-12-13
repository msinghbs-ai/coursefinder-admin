# COORD-S1 handover · Batch 10

## Integrate one configuration draft only

Macquarie University (`188103a5-1aba-4f99-bd3e-0416659086d3`) supports one provider reader rule:

- field: `all`
- key: `course_code_patterns`
- exact value: use [config-deltas.json](config-deltas.json)
- active mapping: v29, SHA-256 `020e4e2fd14cce38d4cda977d41b3d0c638c9bd8a46ec33f69b498c0eddf5a1c`, with no mapping-level course-code pattern
- qualified reader build: `d844fd813447`
- settings SHA-256: `7ba837d262152f647e7a898450d13196515d478749ad9974b4993e76608e5e3b`
- value MD5: `f5564d508b3a01db140a405f8bff525f`
- value SHA-256: `7410b03a395e9c5e7e7e6dadb361551d0b9c216145e628030257a68cc28a3b1d`

The rule passed the current validator. Read-only replay gives 107 unique course/code pairs across 2026–2027. The engine must continue to hold `C000030`, `C000037` and `C000133` across six courses.

Do not alter the existing `all.course_page_preference`: it selects Macquarie find-a-course pages for field reading. The course-handbook rule is identity-only. Preserve all existing Layer 4 items and never use URL edition as proof for another field.

## Required recheck immediately before integration

1. Branch, Pilot and migration pins are unchanged.
2. Macquarie mapping v29, its mapping SHA, reader build and settings SHA are still active/current.
3. No provider `all.course_code_patterns` rule or `provider_course_code` identifier has appeared.
4. Current official link/evidence hashes still match the positive controls.
5. Manual locks, open Layer 4 items and conflict counts are re-counted.
6. Apply the provider rule only via `security.reader_rule_set_v1` in the authorised configuration lane.
7. Treat `public.svc_provider_course_codes_refresh_v1` as a separate live mutation requiring its own authorised integration step. Preserve every reused-code conflict; do not force or move identifiers.

## Do not integrate

- Deakin deadline: active mapping v17 and v19 coexist. Receipt 124863 is intake-only and must not be treated as deadline admission proof.
- JCU course identity: all seven target-edition handbook links are inactive. Do not activate a pattern from the older-only active set.
- Do not touch Layer 4, CI, schedules, settings, maintenance or consumer APIs.

New admissions in this batch: **0**.

