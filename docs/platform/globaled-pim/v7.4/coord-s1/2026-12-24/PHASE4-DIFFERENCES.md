# Untether phase 4: difference report (S1-Build; COORD-S1 release 154 D6 step 3)

For COORD-S1's review; SS-Programme-Control accepts gate C. Each difference is classed (a) configuration gap, (b) old code wrong (any live value change goes to Layer 4), (c) design cannot express it. The machine only pre-classes (`match`, `config_gap` = (a) candidate, `review` = (a) or (b), `run_fault` = the run itself is wrong; gate C cannot pass while one remains). Class (c) is the reviewer's call and goes to the Platform Admin as one line.

## Run 1: pin 19702b71…63af (every harness but fee_schedule_block), 24 Dec 2026

Untether equivalence run **51474204689** on Pilot main ac04a8cc, mode run, pin_run_id 51462485787 (pin `19702b7175592a7bc022532d6de95323e09a66cd7feab521f6a4e38c8ae263af`, set `d0ce090b…350b`: 15,228 pins, 10,610 copies, central term 1 of 1), drafted configuration 12, 13, 14, 21. Started 11:34, ended 12:35 AEDT (about 61 minutes). Read-only: nothing written, captured or spent. It passed every gate (set, overlay, month keys, every case set and manifest equal to the pin), so every row below was compared on the pinned bytes. Exit 1 because run faults remain (by design).

| Harness | Match | Config gap (a?) | Review (a or b) | Run fault |
|---|---:|---:|---:|---:|
| term_date_join | 397 | 0 | 0 | 0 |
| term_row_deadline | 763 | 0 | 13 | 0 |
| central_deadline_join | 1 | 0 | 0 | 0 |
| accordion | 0 | 1,896 | 0 | 0 |
| labelled_value | 0 configured cases | | | |
| list | 6,345 | 0 | 1,211 | 0 |
| table | 0 configured cases | | | |
| band_ladder.english | 7,723 | 0 | 1 | 3 |
| band_ladder.aer | 7,710 | 0 | 14 | 3 |
| official_link_identity | 1,426 | 0 | 33 | 0 |
| pdf_cell_grid | 9 | 0 | 0 | 0 |
| stored_bytes | 0 | 0 | 0 | 166 |
| **Total** | **24,374** | **1,896** | **1,272** | **172** |

Gate C on this run: partial (fee_schedule_block was not yet wired; 166 stored copies unreadable or not the signed bytes; 1,096 copies without a page text reading for the term harnesses).

**What can be read already, before the rows are classed:**
- **accordion: every one of its 1,896 cases (12 providers) is a configuration refusal.** The operation refuses for a rule key or value on every page, so this is one systematic (a) candidate, not 1,896 separate ones. Which key and refusal it is comes with the grouped rows (below).
- **list: 1,211 of 7,556 (16%) differ** from today's reader; review (a or b).
- term_row_deadline 13, band ladder 15, official_link_identity 33: small review sets.
- **Run faults: the 166 stored copies** (the 165 Markdown copies of record §17 and PDF copies) and 3 band ladder rows per field. The exact list goes to `PHASE4-BYTE-FAULTS.md` for COORD-S1 to capture again (D3).

**Why the rows are not classed here yet:** the run's row-level report (DIFFERENCE-REPORT.json) is in the run artifact, and the artifact host is not reachable from S1-Build's sessions (the run log is). The runner now prints the differences grouped by harness, class, refusal, the harness's own class and the note's kind, with counts and sample evidence ids, and no page text, values or addresses (Untether-Equivalence follow-up PR). Run 2 below, on the pin with fee_schedule_block, carries that table, and the classes (a), (b) and (c) are written against it.

## Run 2: pin with fee_schedule_block (all harnesses wired)

To follow: re-pin run 51484788748 on main 7484bf77 (set `484a736a…f0cb`, started 12:42), then the run on that pin.
