# COORD-S1 handover · Batch 08

## Integrate one configuration draft only

RMIT University (`8e1adb6c-e069-43db-9584-bd054255e702`) supports one provider reader rule:

- field: `all`
- key: `course_code_patterns`
- exact value: use [config-deltas.json](config-deltas.json)
- active mapping: v20, SHA-256 `c2f1410055b10b0a24cabef84024953acd0a3c0e16616c5e04108a4e5e2946b2`, with no mapping-level course-code pattern
- value MD5: `6f06509f33b237e2bfece85dddb1b00d`
- value SHA-256: `943a215bdc90cba7cbb12fb6105b8b6f1943f7f584940310253b6b02e7d878b9`

The rule passed the current validator. Read-only replay against active official links gives 221 unique course/code pairs. The engine must continue to hold 58 reused codes affecting 128 courses. Do not add a course-page-preference rule: the tested ambiguity set is zero and it would not address identity conflicts.

## Required recheck immediately before integration

1. Branch and Pilot pins are unchanged.
2. RMIT mapping v20 and its SHA are still active.
3. No provider `all.course_code_patterns` rule has appeared.
4. Current official link/evidence hashes still match the positive controls.
5. Manual locks, pending work and existing `provider_course_code` identifiers are re-counted.
6. Apply the provider rule only via `security.reader_rule_set_v1` in the authorised configuration lane.
7. Treat `public.svc_provider_course_codes_refresh_v1` as a separate live mutation requiring its own authorised integration step. Preserve every conflict; do not force or move identifiers.

## Do not integrate

- No scholarship-year rule exists. UWA and UTS remain held; never use closing date, capture date or another field's edition as scholarship applicability.
- No UNE deadline reader change is needed. The 25 current-page candidates are an integration review set only; this batch authorises no admission.
- Do not touch Layer 4, CI, schedules, settings, maintenance or consumer APIs.

New admissions in this batch: **0**.

