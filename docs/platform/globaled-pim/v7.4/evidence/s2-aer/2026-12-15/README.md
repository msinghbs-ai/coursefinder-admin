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
