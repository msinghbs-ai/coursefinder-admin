- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 08

One service-compatible, review-only provider rule delta is supported. It is a configuration row under Rule 0, not code:

| Provider / field | Before | Read-only trial | Decision |
|---|---:|---:|---|
| RMIT University / course identity for official course links | 0 `provider_course_code` identifiers; no mapping or reader-rule pattern | 355 matched official links across 349 courses; 221 unique course/code pairs; 58 reused codes affecting 128 courses held | Draft `all.course_code_patterns`. The pattern accepts only the base RMIT course page and excludes child plans and majors. |
| UWA + UTS / scholarship academic year | 61 active scholarships, all with `academic_year` null | 0 supportable changes | Hold. The registered scholarship extraction contract has no `academic_year` output or reader-rule key. Closing date, capture date and another field's year are not applicability evidence. |
| University of New England / explicit deadlines | 25 current-bound, current-hash course pages with exact CRICOS identity and 2027 dates under the active rules snapshot; 0 matching canonical deadlines | 25 remain review candidates | No provider delta is needed. Existing configuration already proves the values; any admission belongs to the authorised integration lane. |

No rule, identifier, course URL, deadline, scholarship, Layer 4 item or catalogue value was written. Before and after active coverage is unchanged. The only supported output is the RMIT configuration draft in [config-deltas.json](config-deltas.json).

## RMIT exact boundary

- Provider `8e1adb6c-e069-43db-9584-bd054255e702`; active mapping v20 SHA-256 `c2f1410055b10b0a24cabef84024953acd0a3c0e16616c5e04108a4e5e2946b2`; `identity.course_code_pattern` is absent.
- Proposed `all.course_code_patterns` value MD5 `6f06509f33b237e2bfece85dddb1b00d`, SHA-256 `943a215bdc90cba7cbb12fb6105b8b6f1943f7f584940310253b6b02e7d878b9`.
- The value passed `security.reader_rule_check_v1`; definition MD5 `6307184be3e46da4a215ecf6ad2f9747`. The writer contract is `security.reader_rule_set_v1(text,uuid,text,text,jsonb,text)`, definition MD5 `66c2fd7bbcc48be983441d09d3093bd2`; it was not called.
- The consumer contract is pinned to Pilot commit `0ead37a8253c6c5a8c3b734b64ff5144fc561d46`, migration blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`. Live definitions: `mapping_course_code_pattern_v1` MD5 `ad7951af9de6a96583c285664cba4a10`; `provider_course_codes_refresh_v1` MD5 `6f3459123299b850e1d216fad34e005e`.
- Snapshot 13 Dec 2026 14:06 AEDT: 507 active courses, 416 missing `course_url`, 0 existing provider-course-code identifiers. The trial finds 221 unique codes; 176 of those courses currently lack `course_url`. This is identity exposure, not an admission forecast.
- Seven matched links have no evidence row and are not positive controls. The tested positives in [cases.csv](cases.csv) each carry an official evidence ID and SHA-256.
- Zero manual locks cover the 221 unique pairs. Existing open Layer 4 items are not touched. The refresh conflict guard retains every reused code; the draft cannot override it.

## Held and next

UWA has 24 active scholarships and UTS 37; all 61 lack `academic_year` but all have source URLs, evidence and audience. The current extraction answers do not contain an academic-year key. UTS also has two active mappings (v28 and v29). No year default or inference is proposed.

UNE's active D74 snapshot is edition 2027, rules SHA `62383f85e85066e171bf3f4e6202b8dba2230081682cbd560385c66370087ff3`, with calendar evidence `152c1000-0f87-4a4a-8290-39aaff81351e`. The bounded current-page set contains 23 deadlines for 12 February, one for 15 February and one for 19 February 2027; none has a manual lock, open deadline Layer 4 item, matching canonical deadline or admission receipt. No new rule is justified.

Earlier tuition priorities and CSU/Deakin older-only intake cases remain delivered or held without a changed dependency and were not repeated. The next distinct cursor is AU university and university-college course links lacking a provider-code rule, followed by explicit deadlines whose current bound page proves 2027 applicability. Scholarship years stay held until the extraction/configuration contract can represent the field.

[Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [engagement record](ENGAGEMENT.md).

No deployment, service write, capture, paid call, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Previous and later editions are preserved. Review-branch baseline `66d687690ae1e6348a86149af2979c6eed9aef20`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck exact pins; integrate only the RMIT provider rule through the authorised configuration lane. Run the identifier refresh only in its separately authorised lane, preserving all conflict holds. Do not admit UNE deadlines or infer scholarship years from this review.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 14:20 AEDT

