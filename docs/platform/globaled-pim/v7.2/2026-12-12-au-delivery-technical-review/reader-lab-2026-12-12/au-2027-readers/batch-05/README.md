- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / Not exposed / Not exposed
- Assignment: Continue distinct AU 2027 provider-field reader configuration drafts under Master Plan §3b.

# AU 2027 readers · Batch 05

One service-compatible, review-only provider-rule delta is supported: narrow UQ's 2027 fee disclaimer so that a page is not held merely because a general disclaimer appears elsewhere when the same stored copy carries an explicit international 2027 annual amount. This is a proof-classification correction, not an admission recommendation.

The latest branch checkpoint, [scan-0736](../../scan-0736/README.md), lists 21 UQ fee gaps: 17 already held and five held on the same evidence ID. Those five are the exact bounded cases tested here. The scan added no Batch 05 path and its COORD-S1 direction is preserved.

## Material result

| Provider / field | Before | Trial | Decision |
|---|---:|---:|---|
| UQ / fees, active international bound pages matching the active disclaimer | 180 | 2 | [Provider-rule draft](uq/provider-rule.json) supported. The 178 released rule matches all contain an explicit `Approximate yearly cost ... AUD $N 2027` block. |
| UQ / older-only tuition registrations affected | 5 | 5 proof checks corrected | Keep held for authorised replay and individual review. UQ's separate `on_filled=hold` rule remains active. |
| UQ / genuine disclaimer-only controls | 2 | 2 | Remain held; no fee is manufactured. |
| Further distinct priority tuition registrations | 20 | 20 held | Deakin 7, ACU 2, Curtin 5, Torrens 3, Griffith 1, Canberra 1 and VU Sydney/Brisbane 1. No supported delta. |
| New admissions by SS-Programme-Control | 0 | 0 | No live operation. |

The proposed value changes only `pipeline.reader_rules(provider, UQ, fees, year_disclaimer_patterns)`. It leaves the active mapping, amount, audience, basis, year source, canonical fields and every other provider rule unchanged. The exact call shape is in [config-deltas.json](config-deltas.json); it was **not invoked**.

## Why the five UQ rows are not admissions

The five bounded older-only rows have exact stored-copy identity, an international view and an explicit 2027 annual AUD quote. Their current proof result is held solely at `year_disclaimer=true`, but UQ also has an active `on_filled=hold` rule introduced for the 26-week basis/supersession issue. An authorised integration lane must therefore replay and inspect each row after any rule activation. It must not use this draft to bypass the independent hold or overwrite an existing value.

Two other UQ older-only registrations are unchanged: 079383E remains held after `VALIDATOR_VALUE_DIFFERS` and an unbound receipt; 092445J remains tied to a 2026 page with no target-year fee match.

## Other priorities

- UNSW, ECU, CQU and Newcastle tuition, and the three CSU/Deakin older-only intake cases, were already delivered and reconciled in Batch 02. ANU tuition was re-reconciled in Batch 04. Their evidence, rules and holds had no material dependency change, so this batch did not repeat them.
- Deakin: both active schedule registrations point to the same official 2027 guide, but the stored schedule preview is absent. The seven page-level candidates either return a different CRICOS code, no code or a year conflict. No title-only or nearby-price admission.
- ACU: the official 2027 schedule preview exists, but its latest work row remains `VALIDATOR_QUALIFICATION_REQUIRED`; one older-only course is unbound and the other has no fee on its bound page.
- Curtin: two stored copies contain a nearby 2027 amount and three do not. None proves that amount for the target registration through the active reader.
- Torrens, Griffith, Canberra and VU Sydney/Brisbane: no qualifying target-year international tuition block in the pinned result. The Griffith copy is a domestic view.

[Test results](tested-output.md) · [pinned replay result](uq/replay-result.json) · [COORD-S1 handover](COORD-S1.md) · [Checkpoint](CHECKPOINT.csv) · [Read-only checks](checks.sql) · [engagement record](ENGAGEMENT.md). Minimal QA fragments are not raw stored pages and contain no secrets.

No deployment, capture, service write, new job, paid call, Layer 4 action, approval, schedule change, settings change, consumer change or canonical mutation occurred. Earlier and later editions remain untouched. Review baseline `ae648cb310f0357dc164eafdea275c435407a355`.

HANDOVER

- Calling chat: Platform Admin
- Responding chat: SS-Programme-Control
- Actual agent / model / effort: Codex / Not exposed / Not exposed
- Next destination: COORD-S1
- Receiving agent: Claude Code
- Recommended model / effort: Highest available / High
- Required action: Recheck the current UQ rule and pins; if unchanged, integrate only through the authorised configuration lane, then replay the five exact evidence hashes without admitting around `on_filled=hold`.
- Return response to: Platform Admin and SS-Programme-Control
- Finished: 13 Dec 2026, 08:09 AEDT
