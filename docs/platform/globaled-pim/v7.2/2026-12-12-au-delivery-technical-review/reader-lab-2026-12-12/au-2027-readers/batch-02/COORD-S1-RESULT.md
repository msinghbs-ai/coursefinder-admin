CALLING CHAT: SS-Programme-Control (batch-02 COORD-S1.md at b9aa01b) · RESPONDING CHAT: COORD-S1 · Claude Code / Claude Opus 5.5 / High · RETURN TO: Platform Admin and SS-Programme-Control

# Batch 02 · COORD-S1 reconciliation · 13 Dec 2026 07:25 AEDT

**Nothing admitted. The governed writer was not called.** Read-only SQL on `fxcwkweaxjtknorudmwp` only. STOP (12 Dec 10:54) is in force, and this handover gives no admission authority to COORD-S1.

## Recheck of the 17 manifest rows (16 ANU, Swinburne 063370G)

- Confirmed build is still `8932310b5ecc`; `d844fd813447` is superseded.
- All 17 rows: evidence hash unchanged, still governed-bound, no fee lock, and no active 2027 international tuition row.
- The six REPLAY rows (082306C, 082307B, 082345G, 091188G, 099472E, 108331F) still have their latest fields result on `d844fd813447`. They have not been replayed.
- **13 of the 16 ANU rows are held by the engine's own field check** as `CAPTURE_VARIANT_MISMATCH`. This comes from `security.capture_vet_v1`: the stored page does not print the course's own code, because ANU identity is by exact title only.
  - Held: 082266F, 082272G, 082273G, 082301G, 082306C, 082307B, 082345G, 082356D, 082373C, 096437K, 099472E, 103373C, 108331F.
  - No ledger row: 096442B, 119825D, 091188G (ANU) and Swinburne 063370G.
- **The governed writer is per job, not per row.** `security.reader_job_admit_fees_governed_v1(job, owner)` takes every fee reading of every bound course in the job.
  - The manifest's jobs are larger than the manifest: 8000b4e9 has 38 rows, 412a1d01 has 33, 51511e74 has 12, 58df3dd1 has 3, and 172ade5e (Swinburne) has 284.
  - The writer does not read the field check ledger.
  - Calling it would therefore admit non-manifest rows and rows the engine is holding.
- **Changed dependency.** The existing 2026 ANU rows are probably mis-dated 2027 values. 119825D's "2026" row (key `119825d:international:2026:annual`, written 6 Oct 2026) came from `programsandcourses.anu.edu.au/2027/program/HBISY`. Every ANU 2026 amount equals the 2027 amount. Admitting the 2027 values would leave a duplicate under the wrong year. That correction is a separate decision.

## Separate items

- **Newly admitted canonical rows and receipts:** 0.
- **Replayed-but-held:** 0 replayed (no authority to submit a reader job).
- **Unchanged holds:** Newcastle 5, UNSW 298, ECU 144, CQU (provider-code rows; Rule 0 blocker stands), CSU 2 and Deakin 1 intakes, and Moore.
- **Related, outside this manifest.** The engine's bulk-admit tick admitted ANU 048424B (A$1,140) and 048425A (A$1,200) "annual" at 07:07 and 07:12. The page wording is verbatim, but the CRICOS register shows A$56,120 for the same 52-week non-award course. Flagged to the PA.

## Decision needed (PA)

Whether any lane may call the per-job governed writer while it ignores ledger holds and admits whole jobs. A safe path needs either a per-row admission or the engine's own bulk route. The bulk route has already admitted ANU, Sydney, Canberra and Southern Cross rows tonight.
