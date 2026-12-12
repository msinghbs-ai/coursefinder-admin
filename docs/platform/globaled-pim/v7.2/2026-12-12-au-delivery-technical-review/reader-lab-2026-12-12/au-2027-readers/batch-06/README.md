- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 06

Two service-compatible, review-only provider rule deltas are supported for academic entry. They are configuration rows under Rule 0, not code:

| Provider / field | Before | Trial | Decision |
|---|---:|---:|---|
| Australian Catholic University / AER | 3 rows across two pinned controls | 4 | Add the printed Graduate Certificate alternative. The 089310F course moves 2 → 3 rows; 111751D stays 1 → 1. |
| Victoria University / AER | 47 rows across ten course bindings (nine distinct stored copies) | 23 | Add three narrow skip phrases for generic explanatory prose. All 23 course-rule rows are retained; 24 generic work-experience rows are removed. |
| Torrens University / English | 2 held readings | 2 held | No provider delta. The pages print IELTS 6.5 and “no skills band less than 6.0”, but the stored results predate the generic full-stop band-score fix. Re-read through the authorised lane; do not encode an engine defect in provider rules. |

No canonical entry row, Layer 4 item or catalogue value was created. Before and after active AER coverage is therefore unchanged. The supported output is only the two configuration drafts in [config-deltas.json](config-deltas.json).

## Exact boundaries

- ACU rule 277, current value MD5 `682db0ba601f46522e2473723b05b42a`, trial `58a97a80ec90ba44704b7b26a5ef8997`; active mapping v23 SHA-256 `4d8b65a104db87e18d976a77a15a07b9fb62eee3c199e2b99887138d930922cc`.
- VU rule 174, current value MD5 `dbb0486627854424b5e09fbbba82a274`, trial `4fa15c776f513489a1c720ddd8c4940f`; active mapping v26 SHA-256 `0ba90abccf115090700ef663794ea7b7af2eaea7e05ea3915cbb3ebc02dd528f`.
- Both values passed the current `security.reader_rule_check_v1`. The writer contract is `security.reader_rule_set_v1(text,uuid,text,text,jsonb,text)`, definition MD5 `66c2fd7bbcc48be983441d09d3093bd2`; it was not called.
- Offline replay used the real Pilot `aerHeadingSectionRead` at commit `1b4c5c8510ded675b32105a357dc9633ee3821d8`, blob `50d86552eef882ef97ecd2f9109b947f025a3216`, with the stored evidence IDs and hashes in [cases.csv](cases.csv). No page bodies are included.
- VU 064447F and 077582C already have pending Layer 4 items and are test-only controls. VU 116633C and 116634B share one bound stored page; identity must be reconciled before either is replayed. The drafts do not bypass those conditions.

## Cohort cursor

The bounded VU screen found 164 current bound prepared pages: 150 print an Entry requirements heading; 66 contain the first generic phrase, 54 the second and 48 the third. This is exposure, not an admission forecast. ACU has 140 prepared pages; three contain the exact labelled Graduate Certificate alternative, but only one is both uncovered and in this tested cohort.

Earlier tuition and the CSU/Deakin older-only intake cases remain delivered or held without a changed dependency. UNSW/ACU/VU content reviewed in the production-readiness check was not re-admitted; this batch adds only the newly supported configuration proposals. The next distinct cursor is Macquarie English, UWA English and UTS English, then explicit course deadlines and official course links where the stored page proves the field itself.

[Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [engagement record](ENGAGEMENT.md).

No deployment, service write, capture, paid call, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Previous and later editions are preserved. Review-branch baseline `bb078b7b5173159c8e03e62428b6225a7ee3604c`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck exact pins; integrate only the two provider-rule values through the authorised configuration lane. Do not raise or decide Layer 4 items from this review.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 10:05 AEDT
