# s1380: the entry cell reader splits a ruled row line into one cell line per level (TAFE NSW)

S2-Build, 29 Nov 2026 13:55 AEDT. Instruction PC-20261129-PARALLEL-RESET (S2-Build: isolated reader, extraction and normalisation engineering; TAFE entry cells and qualified three-level override). Standing Authority Charter item 1 (AER v2 proven-structure PDF readers pre-authorised); Decision 276 (AER v1 frozen).

Pilot branch `s2-build-s1380-entry-cells-row-split`, head `ca772f5c9b3c9a1e53ff563d0504c357c6ee6045`: `supabase/functions/coverage-sweep/entry-cells.ts` and spec `tests/uat/cf-247-s1380-entry-cells-row-split-contract.spec.mjs`. No migration, setting, worker version or `index.ts` change.

## Cause

TAFE NSW matrix run `79797300` (source `7bdad32f`) fell to the model, which timed out on slice 2 of 7 three times. `pdfTables` prints this table one line per row, with every level cell after a section label. The cell reader's one-cell pattern skipped those lines; for the Australia row it took the row's other cells as one cell.

## Fix

A row line with three or more `header: value` segments, after its section labels, is split into one cell line per level, in the form `pdfTables` also prints as its structural form, so the quote gate is unchanged. A grid read from split lines is not read (the page goes to the model, as before) when it gives no row, or when more than `splitUnknownShare` (default 0.25) of its cells have labels that are not a country, board or qualification. One-cell lines are read as before.

## Qualification (13 retained hash-verified PDFs, `tests/fixtures/entry-matrix/pdf`)

| Document | Minimum levels 4 (live) | Minimum levels 3 |
|---|---|---|
| TAFE NSW pages 1-3 | not read (unchanged) | 135 rows, 121 with a minimum; all kept by `entryMatrixParsed` |
| WSU (positive control) | 469 rows (unchanged) | 469 rows (unchanged) |
| VU, Auckland J-Z (negative controls) | not read | not read |
| Other 9 | not read | not read |

Specs passing locally: s1380 4/4, f-aer-07 8/8 (same on main), s1071, s1105, s1029, AER v2 completeness, s1378, s1379, s120, s57.

## Activation (not part of this change)

The live `reading.entry_cell_min_levels` is 4, so the release alone changes nothing. The qualified switch, after release, is 4 to 3 on Settings, Pipeline settings, with a reason: a protected setting decision for S1-Build or the Platform Admin. Then TAFE NSW `79797300` is read once more from its stored copy (deterministic, US$0), and admissions and consumer output are read back.

## For S1-Build

Confirm spec `s1380`; integrate into the next coverage-sweep worker release (worker version is S1-Build's); run the reader specs with s32, s42, s57 and s120 on the exact head; regenerate the test register.
