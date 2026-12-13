# AU 2027 readers · Batch 17

**Role:** SS-Programme-Control

**Prepared:** 14 December 2026 06:06 AEDT

**Review baseline:** `3c248bd72234d77848c52704bcc683b93be06308`

**Pilot pin:** `d9a35920ff1466c3ad179665cfe750a2d089dce0`; fields reader `8932310b5ecc`

## Material changed blocker

The latest SAE University College read exposes one bounded 2027 international tuition replacement through the real D74 fee proof function. CRICOS `105478M`, Bachelor of Animation (Fast Track), has an active 2027 annual row of A$27,960 and current official course evidence reads A$29,640 for 2027. The proof returns `ROW_SUPERSEDES`; 14 other SAE rows are `FIELD_ALREADY_FILLED` controls.

This is **not** an integration-ready configuration delta. SAE has no active fee mapping and no fee-module qualification record. Mapping v12 is only provider-qualified, its qualification is bound to superseded reader build `45a0b7eabcb9`, and the job's embedded rules SHA differs from the current active rules SHA. The fee writer and mapping activation services are mutating and were not invoked.

| Check | Result |
|---|---:|
| Exact active CRICOS registration | 1/1 |
| `ROW_SUPERSEDES` fee proof | 1 |
| `FIELD_ALREADY_FILLED` controls | 14 |
| Active SAE fee mapping | 0 |
| Fee-module qualification records | 0 |
| Manual locks / open locked updates / open Layer 4 | 0 / 0 / 0 |
| Same-job fee receipts | 0 |
| New admissions | 0 |

No rule, mapping, fee or activation delta is proposed. The authorised integration lane must first qualify the fee module on the current intended build and active rules, then re-run the exact proof and protection checks. No page body is included.

## Bounded pass

- Bond's fresh active-mapping intake reads produced only already-filled, target-year-unproved or binding-missing results.
- James Cook University's intake dependency has not materially changed since the prior hold.
- Fresh active-mapping reads for RMIT, Canberra, Wollongong, Moore, ACAP, NIDA, UNSW, Swinburne, Avondale and Alphacrucis produced no distinct ready provider-field pair.
- Fresh qualified-mapping reads for Flinders, Sydney, Excelsia and Newcastle produced no ready pair. SAE's changed fee proof is the sole material result in this bounded batch.
- Earlier tuition priorities and CSU/Deakin older-only intake cases had no changed evidence, registration, edition, mapping, rule, review or receipt dependency and were not repeated.

## Files

- [config-deltas.json](config-deltas.json) — empty delta sets and the exact changed hold.
- [tested-output.md](tested-output.md) — positive/negative proof results and unchanged before/after counts.
- [cases.csv](cases.csv) — exact course, registration, evidence IDs/hashes and values.
- [checks.sql](checks.sql) — read-only reproducibility queries.
- [COORD-S1.md](COORD-S1.md) — concise Claude handover.
- [CHECKPOINT.csv](CHECKPOINT.csv) — tried, held and next cursors.
- [ENGAGEMENT.md](ENGAGEMENT.md) — scope and no-write record.

All live qualification, activation and canonical writes remain with the authorised integration lane.
