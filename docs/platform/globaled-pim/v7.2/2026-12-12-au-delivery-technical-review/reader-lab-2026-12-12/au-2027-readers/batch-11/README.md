- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 11

One service-compatible, review-only provider rule delta is supported. It is a configuration row under Rule 0, not code.

| Provider / field | Before | Read-only trial | Decision |
|---|---:|---:|---|
| Federation University Australia / course identity | 0 `provider_course_code` identifiers; no mapping or reader-rule pattern | Evidence-qualified allowlist matches 57 official international links/courses; 57 unique pairs; 0 conflicts | Draft `all.course_code_patterns` with the exact 57-code allowlist. |
| Federation / broad current URL shape | 110 current Federation course pages plus one explicit 2027 handbook link | 52 courses reuse 16 codes; DSO0 evidence is bound to another course; the 2027 `EY9.MEC` handbook link is attached to Civil but its evidence identifies Mechanical | Hold all 54 rows outside the allowlist. Do not use the broad pattern. |

No rule, identifier, course URL, Layer 4 item or catalogue value was written. Active before/after coverage is unchanged. If the authorised integration lane applies the draft and separately runs the pinned identifier refresh, the tested projection is 0 → 57 Federation provider-course-code identifiers, with 0 projected conflicts. This is not a live admission.

## Exact boundary

- Provider `9cc8ef21-52ec-4c18-849a-598ba1072459`; active CRICOS registration `00103D`; registration evidence `abd3b6da-c538-48e8-aeda-f5cec7b44a23`, SHA-256 `abf00680d64ff3f634e53e5c0f043342be5a6027c825642feb45c3865c0948ef`.
- Active mapping v25 SHA-256 `eeafa9255e7e307d7cac088c96bdbeda5ec218389ca36cc5083d4271da6c8c0f`; qualified reader build `11945757b9bd`; mapping-level `identity.course_code_pattern` is absent.
- Existing active provider rules are AER `heading_sections` id 172 and intakes `period_aliases` id 147. No active `all.course_code_patterns` rule exists.
- Proposed value MD5 `d5995a21314586807dfe3852e16b703d`; SHA-256 `52ce4e686da596bb14153ccf4c8d0113204c221f8666496abf4bae1343856ef2`.
- The exact value passed `security.reader_rule_check_v1`; definition MD5 `6307184be3e46da4a215ecf6ad2f9747`. The writer contract `security.reader_rule_set_v1`, definition MD5 `66c2fd7bbcc48be983441d09d3093bd2`, was not called.
- The consumer is pinned to Pilot head `9060c137e501181e0e453be52c3e4a86b4102fbf`, Rule 0 blob `651165885680c13c0042b337d9e115d9319139df`, and migration blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`. Live resolver/refresh definition MD5s remain `ad7951af9de6a96583c285664cba4a10` and `6f3459123299b850e1d216fad34e005e`.
- Snapshot 13 Dec 2026 20:00 AEDT: 195 active courses, 117 missing `course_url`, 114 active official links and 0 existing provider-course-code identifiers. The allowlist covers 57 courses; eight currently lack `course_url`. The identifier refresh does not fill those URLs.
- All 57 accepted links are active, official, `audience=international`, and have stored evidence IDs and hashes. Evidence-level course bindings match where present; provider-level evidence bindings are accepted only for this exact provider.
- Zero manual locks and zero open identity conflicts cover the 57 pairs. Thirteen unrelated pending/claimed Layer 4 items remain untouched: seven tuition, four tuition validation, one course entry and one course description.
- Current Federation URLs are edition-neutral. They establish only the provider code carried by the official page address. They do not establish 2027 tuition, intake, English, eligibility, deadline, scholarship or any other applicability.

## Held identity inputs

The broad URL pattern is deliberately not proposed:

- 16 provider codes are reused across 52 courses: `DGS9` (12), `DBD0` (11), `DBU5` (3), and 13 further codes each used by two courses (`DCT5.BIS`, `DCT5.NS`, `DCT5.NSM`, `DCT5.SD`, `DEN8.CIV`, `DEN8.MEC`, `DEN8.MIN`, `DHH1`, `DHN9.RP`, `DIB5`, `DNN5`, `DPK5`, `DSI5`).
- `DSO0` is attached to Doctor of Philosophy CRICOS `119294D`, but evidence `13cea3ae-6972-48b9-a59b-218f47ef075a`, SHA-256 `374d99bb48d6907b1b708badd90e253a38929140ac1685369c6ef0100849a821`, binds to Doctor of Philosophy (VIOSH), CRICOS `096209M`.
- The only explicit edition-2027 handbook link carries `EY9.MEC` and is attached to Civil Engineering CRICOS `079924C`; evidence `1d94f360-98aa-46c3-9e71-977c563ab187`, SHA-256 `cd67236d412aa15b3e82e0f323062f6136b63dbfc04f084865683c333c979260`, identifies Mechanical Engineering CRICOS `079927M`. Capture year and URL edition do not cure the binding mismatch.
- Federation `fedflix` media and `/units/` URLs are negative controls and remain excluded.

## Held and next

Earlier tuition priorities and CSU/Deakin older-only intake cases remain delivered or held without a changed dependency and were not repeated. The next cursor is a distinct AU university or university-college explicit-deadline pair after excluding field-specific receipts, locks, pending work and mapping ambiguity, then other genuine gaps with current exact evidence.

[Configuration delta](config-deltas.json) · [Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Cases](cases.csv) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [engagement record](ENGAGEMENT.md).

No deployment, service write, capture, paid call, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Review-branch baseline `181df1f2a1d4bc2efbec7ac3177fae1342df051d`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck every pin and evidence binding. Integrate only the exact Federation allowlist through the authorised configuration lane. Run identifier refresh only under separate authority. Do not broaden to the URL-shape pattern or admit the 54 held rows.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 20:00 AEDT

