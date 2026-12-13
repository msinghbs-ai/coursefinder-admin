- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 10

One service-compatible, review-only provider rule delta is supported. It is a configuration row under Rule 0, not code:

| Provider / field | Before | Read-only trial | Decision |
|---|---:|---:|---|
| Macquarie University / course identity for official handbook links | 0 `provider_course_code` identifiers; no mapping or reader-rule pattern | 113 matched official links/courses; 107 unique course/code pairs; 3 reused codes affecting 6 courses held | Draft `all.course_code_patterns`. Existing course-page preference remains authoritative for field reading. |
| Deakin University / explicit deadline | One current-bound 2027 proof; one 2027 intake lacks a deadline | Existing receipt 124863 is intake-only; active mapping versions 17 and 19 coexist | Hold. No configuration delta and no deadline admission while the active mapping is ambiguous. |
| James Cook University / course identity | 41 active handbook links are editions 2025–2026; seven edition-2027 links are inactive | Pattern passes validation on historical active links, but there is no active edition-2027 handbook input | Hold. Do not activate from older-only links when 2027 links are inactive. |

No rule, identifier, course URL, deadline, Layer 4 item or catalogue value was written. Before and after active coverage is unchanged. The only supported configuration output is the Macquarie draft in [config-deltas.json](config-deltas.json).

## Macquarie exact boundary

- Provider `188103a5-1aba-4f99-bd3e-0416659086d3`; registration `00002J`; active mapping v29 SHA-256 `020e4e2fd14cce38d4cda977d41b3d0c638c9bd8a46ec33f69b498c0eddf5a1c`; mapping-level `identity.course_code_pattern` is absent.
- Qualified reader build `d844fd813447`; settings SHA-256 `7ba837d262152f647e7a898450d13196515d478749ad9974b4993e76608e5e3b`.
- Proposed `all.course_code_patterns` value MD5 `f5564d508b3a01db140a405f8bff525f`, SHA-256 `7410b03a395e9c5e7e7e6dadb361551d0b9c216145e628030257a68cc28a3b1d`.
- The value passed `security.reader_rule_check_v1`; definition MD5 `6307184be3e46da4a215ecf6ad2f9747`. The writer contract is `security.reader_rule_set_v1(text,uuid,text,text,jsonb,text)`, definition MD5 `66c2fd7bbcc48be983441d09d3093bd2`; it was not called.
- The consumer contract is pinned to Pilot commit `7efce4808e757cb269d0c3c32683e7dc6af1f93d`, migration blob `46041fcf2e9f7e4d53ed229ec6afc3a308817987`. Live definitions: `mapping_course_code_pattern_v1` MD5 `ad7951af9de6a96583c285664cba4a10`; `provider_course_codes_refresh_v1` MD5 `6f3459123299b850e1d216fad34e005e`.
- Snapshot 13 Dec 2026 18:00 AEDT: 381 active courses, 191 missing `course_url`, 368 active official links and 0 existing provider-course-code identifiers. The trial finds 107 unique pairs; 16 of those courses currently lack `course_url`. This is identity exposure, not an admission forecast.
- All 113 matched links have `audience=international` and evidence. Edition distribution is 55 links for 2026 and 58 for 2027.
- Zero manual locks cover the 107 unique pairs. Three pending `official_course_link` and four pending tuition Layer 4 items exist among those courses; this batch does not resolve, close or alter any of them.
- The current engine guard holds `C000030`, `C000037` and `C000133`, each reused by a 2026 course and a distinct 2027 course. All six courses remain conflicts.
- Existing active `all.course_page_preference` selects `www.mq.edu.au/study/find-a-course/courses/...` for field reading. The handbook rule is identity-only and must not replace or broaden that policy.
- A URL edition is not applicability evidence for any other field. Earlier and later editions remain stored; the refresh uniqueness guard prevents an edition transition from silently moving a code.

## Deakin changed blocker

The single current-bound deadline proof is Bachelor of Occupational Therapy (Honours), CRICOS `088320A`: evidence `7e18bcf7-5398-481e-80a6-4b16a7fdaea2`, SHA-256 `7920b115632c848c41b4fc9d40185439555b82457bb20a9fdeb9d103afc20752`, reader build `8932310b5ecc`, rules SHA-256 `fe464061a2ecca702e324a6aedcb42477995f2cc8789f2850f30f43fb2c27020`, printed date 7 February 2027.

The course has one 2027 intake and no canonical deadline, with zero deadline locks or open deadline Layer 4 items. Receipt `124863` is not a deadline receipt: it inserted the 1 March 2027 Trimester 1 start date. It cannot prove or admit the application deadline. Active mapping v17 SHA-256 `0cc5cc1a6f6e8f22275fecac16984246621306fe9ca49e01b33bf80e1e026950` and v19 SHA-256 `ed6217cbb152c3cd78b97a27941ba5a223e5db9b9d5324fcbce4c2e2bc22da28` coexist. The deadline therefore stays held pending mapping-owner reconciliation.

## Held and next

Earlier tuition priorities and CSU/Deakin older-only intake cases remain delivered or held without a changed dependency and were not repeated. JCU's historical handbook identity shape is plausible, but the seven stored 2027 official handbook links are inactive; no rule is drafted from the older-only active set.

The next cursor is another distinct AU university or university-college course-link pair with active 2027 evidence and a single active mapping, followed by explicit deadlines after excluding field-specific receipts, locks, pending work and mapping ambiguity.

[Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [engagement record](ENGAGEMENT.md).

No deployment, service write, capture, paid call, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Review-branch baseline `7f4d0e1630a2a4d6de36f37df0b7a99717a7a700`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck exact pins; integrate only the Macquarie provider rule through the authorised configuration lane. Run identifier refresh only in its separately authorised lane, preserving all reused-code conflicts and all existing Layer 4 items. Do not integrate the Deakin deadline until the dual-active mapping is reconciled. Do not activate JCU from older-only active links.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 18:00 AEDT

