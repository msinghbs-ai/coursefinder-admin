- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 09

One service-compatible, review-only provider rule delta is supported. It is a configuration row under Rule 0, not code:

| Provider / field | Before | Read-only trial | Decision |
|---|---:|---:|---|
| Flinders University / course identity for official handbook links | 0 `provider_course_code` identifiers; no mapping or reader-rule pattern | 108 matched handbook links/courses; 100 unique course/code pairs; 2 reused codes affecting 8 courses held | Draft `all.course_code_patterns`. The existing field-page preference remains authoritative for field reading. |
| Victoria University / explicit deadlines | 8 current-bound, current-hash course pages with exact CRICOS identity and printed 2027 dates; 2 already canonical | 6 remain review candidates | No provider delta is needed. Existing configuration already proves the values; any admission belongs to the authorised integration lane and requires per-intake binding. |

No rule, identifier, course URL, deadline, Layer 4 item or catalogue value was written. Before and after active coverage is unchanged. The only supported configuration output is the Flinders draft in [config-deltas.json](config-deltas.json).

## Flinders exact boundary

- Provider `0a42da16-8df1-4439-a929-4dfdd04b6d83`; registration `00114A`; active mapping v23 SHA-256 `8e4da529572e4ed8e014fe1a3ca8bc217032fdd5b19cccb061232781c985b22c`; `identity.course_code_pattern` is absent.
- Proposed `all.course_code_patterns` value MD5 `a65309e496a3648401f6172736acc70e`, SHA-256 `65e86edd6a6223796c6af0197e27996436fec49629f4c0454802be526966020d`.
- The value passed `security.reader_rule_check_v1`; definition MD5 `6307184be3e46da4a215ecf6ad2f9747`. The writer contract is `security.reader_rule_set_v1(text,uuid,text,text,jsonb,text)`, definition MD5 `66c2fd7bbcc48be983441d09d3093bd2`; it was not called.
- The consumer contract is pinned to Pilot commit `693866f3c75385a9bf460190443efef0c2e357dd`, migration blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`. Live definitions: `mapping_course_code_pattern_v1` MD5 `ad7951af9de6a96583c285664cba4a10`; `provider_course_codes_refresh_v1` MD5 `6f3459123299b850e1d216fad34e005e`.
- Snapshot 13 Dec 2026 15:53 AEDT: 483 active courses, 346 missing `course_url`, 0 existing provider-course-code identifiers. The trial finds 100 unique pairs; 73 of those courses currently lack `course_url`. This is identity exposure, not an admission forecast.
- Handbook editions are preserved: 2022 (1 link), 2024 (4), 2025 (2), 2026 (94) and 2027 (7). An edition in the URL proves neither fees nor intakes nor any other field.
- Three matched links lack an evidence row and are not positive controls. Every tested positive in [cases.csv](cases.csv) has `audience=international`, an evidence ID and SHA-256.
- Zero manual locks cover the 100 unique pairs. The engine guard retains shared `MA` and `PHD` codes across eight courses. A code that changes across editions is likewise held as multiple codes for one course.
- Existing active `all.course_page_preference` intentionally selects `www.flinders.edu.au/study/courses/...` for field reading. The handbook rule is identity-only and must not replace or broaden that policy.

## Victoria University existing-configuration result

Provider `bac82321-ded7-4e10-a71d-b18f3ae4d1c7`, registration `00124K`, has active mapping v26 SHA-256 `0ba90abccf115090700ef663794ea7b7af2eaea7e05ea3915cbb3ebc02dd528f`. The current D74 snapshot is edition 2027 with rules SHA-256 `e3fa4a4f933fd7113206e07dd2a7d0118427107baa3bc164405c752484a167cd`.

Eight stored official course pages have exact CRICOS identity, current evidence hash and portable 2027 deadline proof with `international_view=true`. Two canonical intake rows already carry the same date; six do not. There are 0 manual locks, open deadline Layer 4 items or deadline admission receipts for this set. No default is proposed: the authorised lane must bind each date to the applicable intake rather than copy a course-page date across all 2027 intakes.

## Held and next

Earlier tuition priorities and CSU/Deakin older-only intake cases remain delivered or held without a changed dependency and were not repeated. Flinders tuition remains separately held because the stored fee schedule labels amounts as “Commencing Fee” without provider-owned proof of the applicable period.

The next distinct cursor is the Deakin current-bound explicit-deadline case, then AU university and university-college course links lacking a provider-code rule. Providers with multiple active mappings or identity collisions remain held until reconciled. Scholarship years remain held where the extraction/configuration contract cannot express the field.

[Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [engagement record](ENGAGEMENT.md).

No deployment, service write, capture, paid call, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Previous and later editions are preserved. Review-branch baseline `4d11634de50aaba6e66a1c8af6a3813faf2889f3`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck exact pins; integrate only the Flinders provider rule through the authorised configuration lane. Run the identifier refresh only in its separately authorised lane, preserving shared-code and multiple-code holds. Treat the six VU deadlines as review candidates only; bind per intake and do not infer a default.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 16:00 AEDT

