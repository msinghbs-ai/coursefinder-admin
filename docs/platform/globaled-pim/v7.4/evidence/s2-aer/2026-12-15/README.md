# S2-AER evidence, 15 Dec 2026 (PC-V74-PARALLEL-01)

Owner: S2-AER (Macquarie and Griffith academic entry). Records only: nothing here is set, run or admitted.

| File | What it is |
|---|---|
| `S2-AER-MACQUARIE-DELTA.json` | Staged Decision M delta: the `aer.heading_sections` provider rule value, its expected mapping, the set call and rollback, the structured reading a Layer 4 reviewer confirms (qualification, audience, country, scale, thresholds), 14 tests, risks R1 to R3, generic gap G1 and the Griffith position |
| `macquarie-heading-sections-test.mjs` | Test harness. It runs the Pilot reader itself (`aerHeadingSectionRead`, `aerTableMappingProblem`) on the delta's tests |
| `S2-AER-MACQUARIE-DELTA-TEST-OUTPUT.json` | Output of the run at 16:34 AEDT: 14 passed, 0 failed, Pilot main `9d7b9903d` |

**Reproduce:**
1. Copy `supabase/functions/coverage-sweep/{aer-table-map,entry,entry-html-table,entry-cells}.ts` from msinghbs-ai/Coursefinder-Pilot main into a folder with the harness.
2. Run `node --experimental-strip-types macquarie-heading-sections-test.mjs S2-AER-MACQUARIE-DELTA.json` (Node 22).

**Fixture pages are synthetic.** They are built only from short lines already quoted in S2-AER records (#2214, #2231). No stored page, raw HTML or private data is used. The tests prove the rule against the reader's logic, not against the stored copies; the real line layout is risk R1.

## Layout probe (16:52 AEDT)

| File | What it is |
|---|---|
| `macquarie-layout-probe.mjs` | Six synthetic HTML layouts of the same block, run through Pilot's `readPageText` (the preparation the `aer_section_read` route uses) and then `aerHeadingSectionRead` |
| `S2-AER-MACQUARIE-LAYOUT-PROBE-OUTPUT.json` | The run's output, Pilot main `9d7b9903d` |

| Layout | Prepared lines | Result |
|---|---|---|
| L1 heading, then a paragraph "International selection rank: 70" | separate | 1 row, value in the quote |
| L2 label and value in two inline spans | joined, "International selection rank 70" | 1 row, value in the quote |
| L3 label and value in separate blocks (`dt`/`dd`) | "International selection rank", then "70" | **1 row with no value in its quote; "70" dropped as `no_kind_phrase` (R4)** |
| L4 plain `div` blocks with a colon | separate | 1 row, value in the quote |
| L5 heading inline in the same paragraph as the rank | one line | **no block, no row (R1)** |
| L6 two table cells | joined, "International selection rank 70" | 1 row, value in the quote |

Same synthetic-page caveat as above: these are layouts the reader could meet, not Macquarie's actual markup.

## T08 India and Nepal entry policy (PC-V74-PARALLEL-01 v7.4.1)

| File | What it is |
|---|---|
| `S2-AER-T08-FIELD-MAP.md` | Field map (compact block), results and findings F1 to F5 |
| `t08-entry-india-nepal-test.mjs` | Harness on Pilot's `entryHtmlTableRead` with `tests/fixtures/aer-minimum-rules.mjs` |
| `S2-AER-T08-OUTPUT.json` | Run output, Pilot main `c0267ba`: 7 PASS, 3 FAIL, 1 BLOCKED |

## 55 released academic-entry feedback cases (COORD-S1 20:01 transfer)

| File | What it is |
|---|---|
| `S2-AER-ENTRY-FEEDBACK-55.csv` | The 55 cases from `COORD-FEEDBACK-ROUTING-1935.csv` (md5 c8dc7c28…), joined offline to the 19:15 evidence text, the AU dispatch files and the CRICOS retirement list: feedback class, retired flag, link and capture where listed, first failed stage offline, next owner |

## Feedback sprint (PC-V74-FEEDBACK-SPRINT-01)

| File | What it is |
|---|---|
| `S2-AER-SPRINT-70.csv` | The 70 rows routed to S2-AER in `FEEDBACK-ROUTING-PC-V74-2110.csv` (md5 4add5e92…): 65 active, 5 COORD decision holds; class A (no entry for India or all countries) or B (course lines, no India/Nepal table); retired flag; next step under the F7 hold |

## Build-Validate batch 1 causes (23:1x)

| File | What it is |
|---|---|
| `wsu-minimum-probe.mjs`, `S2-AER-WSU-MINIMUM-PROBE-OUTPUT.txt` | Current entry minimum rules read "an overall GPA of 60%" as 60 percentage, not GPA 6 (WSU 089205G): the served value is an old 11 Nov reading, not today's rules |
| `grade-scale-cell-probe.mts`, `S2-AER-GRADE-SCALE-CELL-PROBE-OUTPUT.txt` | Pilot cell reader (main `c0267ba`) with the global minimum rules: a bare number reads as no minimum and never as `points`; "Average of 90" with no % sign reads as `aggregate`; only "N points" reads as `points`. Synthetic cell texts, no page text (Sydney `7fb14f06` six FAILs) |
| `S2-AER-PROVIDER-MODULE-STATUS-53.csv` | Academic entry status per provider for the 53-provider worklist (#2988 item 3, COORD #2995), in S2-Reader's column layout; plus 2 sprint providers outside the 53. Offline evidence only, no live read |
| `cgpa-delta-test.mts`, `S2-AER-CGPA-DELTA-TEST-OUTPUT.txt` | Staged addition to the global rule `aer.minimum_patterns` so "CGPA" wording (Nepal NEB Grade XII) reads as a GPA minimum: 10/10 against the Pilot reader at `7ea1ef1` with the fixture rules; existing readings unchanged. Not set live |
| `nepal-band-ladder-test.mts`, `S2-AER-NEPAL-BAND-LADDER-TEST-OUTPUT.txt` | Nepal band ladder (PC #3042, #3056): ATAR 70/75/80 to NEB Grade XII CGPA 3.0/3.3/3.5 read as three separate rows by the Pilot table reader at `7ea1ef1`, no cross-band leakage; an unset `value_scale` defaults to points, so a CGPA mapping must declare `gpa`. Synthetic structure, no page text. 7/7 |
| `au-source-cases-test.mts`, `S2-AER-AU-SOURCE-CASES-OUTPUT.json` | PC #3201 source cases against the existing AER configuration (Pilot `7ea1ef1`): Wollongong discipline-group columns collapse to one study level; bare printed scores (positional grades, GPA / 4) keep no unit; a "-" cell gives no row (never zero). Synthetic structure, no page text |
