Calling chat: Platform Admin
Responding chat: SS-Programme-Control
Actual agent / model / effort: Codex / GPT-5 / Not exposed
Assignment: Continue AU 2027 reader drafts from Batch 02 without live changes

# AU 2027 university readers · Batch 03

13 December 2026 AEDT · **Seven new provider/tuition pairs.** Review artefacts only. No service invocation, live write, activation, Layer 4 item, paid call, capture, deployment, schedule, setting, approval, CI run or external message occurred.

## Material result

This batch found **no safe new provider configuration delta**. It did find a bounded integration manifest from existing official stored evidence:

- **Southern Cross University:** 13 exact 2027 first-year fee outcomes have complete D74 proof. Nine use confirmed reader build `8932310b5ecc`; four must be replayed on that build.
- **Murdoch University:** nine exact 2027 first-year fee outcomes. Eight have complete D74 proof on the confirmed build; one must be replayed.
- **Flinders University:** the retained official 2027 international schedule contains 307 degree rows with CRICOS and an amount, but calls the value only `Commencing Fee`. The source does not state annual, per year or full-time-load basis. Configuration must not manufacture an annual period.
- **University of New England:** the active `une_2027` schedule is already registered and has a completed stored year-context/admission result. Do not save a duplicate mapping; reconcile its existing admission separately.
- **University of Melbourne:** the active `unimelb_intl_fee_tables_2027` schedule already reports 278 preview rows, 276 CRICOS-bound rows and 13 new rows in its registration reason. Do not save a duplicate mapping.
- **Excelsia University College:** 36 older-only courses have stored pages, but 35 reader outcomes are `no_pattern`; the pages do not provide course-applicable 2027 year context.
- **ACAP University College:** 21 older-only courses have stored pages and 21 `no_pattern` outcomes; no safe 2027 value was found.

## Integration order

1. Re-run the five `REPLAY_ON_CONFIRMED_BUILD` rows against unchanged evidence on build `8932310b5ecc`.
2. Recheck the 17 `QUALIFIED_CONFIRMED_BUILD` rows immediately before the governed fee writer.
3. Inspect the full job cohort before calling `security.reader_job_admit_fees_governed_v1(job_id, owner)` from the authorised integration lane; the CSV is a review manifest, not authority.
4. Do not save duplicate provider mappings for Southern Cross, Murdoch, UNE or Melbourne.
5. Keep Flinders, Excelsia and ACAP held for the recorded evidence limitations.

[Claude handover](COORD-S1.md) · [tested outcomes](tested-output.md) · [candidate manifest](fees/qualified-existing-outcomes.csv) · [provider status](fees/provider-status.csv) · [Flinders boundary](fees/FLINDERS.md) · [read-only recheck](checks.sql) · [checkpoint](CHECKPOINT.csv)

## Counts

| Measure | Before Batch 03 | After this review |
|---|---:|---:|
| Canonical admissions | 0 | 0 |
| Provider mappings saved or activated | 0 | 0 |
| Layer 4 items | 0 | 0 |
| Confirmed-build fee outcomes with complete D74 proof | 0 identified in this batch | 17 |
| Outcomes requiring confirmed-build replay | 0 identified in this batch | 5 |
| Candidate rows already locked | 0 | 0 |
| Candidate rows already carrying an active 2027 canonical fee | 0 | 0 |

Continue with a new provider/field pair after Claude reconciles this manifest, or when a held dependency materially changes. Do not rescan these unchanged inputs.

HANDOVER
Calling chat: Platform Admin
Responding chat: SS-Programme-Control
Actual agent / model / effort: Codex / GPT-5 / Not exposed
Next destination: COORD-S1
Receiving agent: Claude Code
Recommended model / effort: Highest available / High
Required action: Apply the bounded integration sequence in COORD-S1.md under Master Plan §3b; keep all live actions in the authorised integration lane.
Return response to: Platform Admin and SS-Programme-Control
Finished: 13 Dec 2026, 05:53 AEDT
