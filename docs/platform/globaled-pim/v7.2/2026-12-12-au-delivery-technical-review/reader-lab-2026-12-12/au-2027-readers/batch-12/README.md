- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 12

One service-compatible, review-only provider rule delta is supported. It is configuration under Rule 0, not code.

| Provider / field | Before | Read-only trial | Decision |
|---|---:|---:|---|
| Australian National University / course page of record | No `all.course_page_preference`; 13 selected courses are bound to edition-neutral pages and four to 2026 pages | Exact 17-code allowlist selects one stored `/2027/program/<code>` page for each course; both old and target pages uniquely print that course's CRICOS code; 34 D74 2027 intake proof rows cover the target evidence | Draft the bounded `all.course_page_preference` allowlist. |
| ANU / broad 2027 program pattern | 276 non-manual courses would be re-pointed | 135 have target-page D74 2027 proof; 142 do not; one manual binding is protected and four multi-page courses have no single 2027 match | Hold the broad rule. Do not widen beyond the 17 codes. |
| University of Southern Queensland / international-query page preference | 54 courses have base plus `studentType=international` links | The reader reduces both addresses to the same `course_page_key` for all 43 non-manual candidates; 11 further bindings are manual | Hold as a no-op. No delta. |

No rule, course link, binding, intake, Layer 4 item or catalogue value was written. Active before/after coverage is unchanged. If the authorised integration lane applies the rule, a **separate read-only re-find dry-run** is required before any authorised re-pointing. The tested projection is 0 → 17 selected bindings on exact 2027 pages; it is not a live result.

## Exact boundary

- Provider `e47a940d-186f-4a17-bb22-2b794b73248c`; active CRICOS registration `00120C`; registration evidence `2fb1aa42-171a-432b-b6aa-715083a2a5f2`, SHA-256 `110ecc9cfee5ae995156c617eb0956ab3dadba3a683181d08bf6cb4299e8dc8f`.
- Active mapping v14 SHA-256 `eb0075f94b3cccc31598556b9a95cb064598522fff534a44b3270bebffb3d97f`; qualified reader build `904a50366d00`. Later v17 is qualified, not active, and was not substituted.
- Existing active rules are `all.course_code_patterns` id 224, `all.path_year_segment` id 148 and `fees.year_sources` id 170. No active `all.course_page_preference` exists.
- Proposed value MD5 `5d1d3430819b34d09f7766622ef8302b`; SHA-256 `0c100ed90e17228e511db5ac8b5f6a0a371d394fbb700b46325a6c47a2f63120`.
- The exact value passed `security.reader_rule_check_v1`; definition MD5 `6307184be3e46da4a215ecf6ad2f9747`. Writer `security.reader_rule_set_v1`, definition MD5 `66c2fd7bbcc48be983441d09d3093bd2`, was not called.
- The consumer is pinned to Pilot head `c07b5b6d51dc0d3121a266543d77ee0a5b443c7a`, Rule 0 blob `651165885680c13c0042b337d9e115d9319139df`, and s1882 migration blob `7f8f686d8f2e3a40541ad8fe0aeba6498d30a6c7`. Live `course_page_refind_v1` and its per-university page cache definition MD5s are `691e380128e3062763f7469d80bb13e7` and `7ab4a30da75b8cc34f18f2ae05ff89c9`.
- Snapshot 13 Dec 2026 22:05 AEDT: all 17 selected courses have two or more proven page keys; the allowlist matches exactly one target page per course and no target page for an unselected course in the tested set. Zero blocking locks, open official-link Layer 4 items or prior re-find receipts cover the 17.
- All 17 selected target pages are already active official course links. Their stored page-text reads uniquely print the corresponding active CRICOS code. No new link is projected for this bounded set.
- The 17 target evidence records carry 34 portable D74 intake proof rows for reporting year 2027, reader build `8932310b5ecc`, rules SHA `d0bfa8694dbcdfc34574a7d4bfe4998bf9799bba2c71811487ffaad7ca2fca5d`.
- Those intake proofs establish target edition for this page-selection trial only. This batch does not admit or change intakes, fees, deadlines, English, eligibility, scholarships or any other value.

## Bounded allowlist

The 17 program codes are `7410XMACTS`, `7414XMACCT`, `7420XMACTP`, `BASIA`, `BCOMM`, `BCOMP`, `BGENE`, `BMEDS`, `BPNP`, `CNSTE`, `CPAST`, `HCOMP`, `MAPAC`, `MAPF`, `VAAAD`, `VANTP` and `VAPF`. Matching is case-insensitive and `{year}` is resolved by the pinned consumer to the reporting year.

The broad ANU pattern is deliberately not proposed. Research degrees, exchange, non-award, flexible-double and global-summer cases were excluded even where a target-year proof existed. Three additional taught-program candidates (`6459XGCACC`, `6192XGCPPP`, `6600XGDSCI`) have stored 2027 evidence but no active target-page link and are held outside this batch.

## Held and next

Earlier tuition priorities and CSU/Deakin older-only intake cases remain delivered or held without a changed dependency and were not repeated. The explicit-deadline cursor produced no new intake-bound admission. Remaining ANU codes are held until this bounded rule is integrated or rejected, avoiding concurrent replacement of the same provider rule. The next distinct cursor is a different AU university or university-college page-preference/course-link pair with exact 2027 evidence, then other genuine gaps.

[Configuration delta](config-deltas.json) · [Test results](tested-output.md) · [Claude handover](COORD-S1.md) · [Cases](cases.csv) · [Checkpoint](CHECKPOINT.csv) · [Read-only reproduction](checks.sql) · [engagement record](ENGAGEMENT.md).

No deployment, service write, re-find invocation, paid call, capture, Layer 4 action, approval, schedule, setting, maintenance, CI or consumer change occurred. Review-branch baseline `d8b067aa4c951e0781687ca34544f86414045d93`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / GPT-5 / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck every pin, the 17 active target links and evidence hashes. Integrate only the exact allowlist through the authorised rule lane. After integration, run `course_page_refind_v1(..., false, ...)` for the 17 before seeking separate authority for any re-point. Do not broaden the pattern or admit intake values from this batch.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 22:10 AEDT

