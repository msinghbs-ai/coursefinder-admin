# UTas international fees for 2027

For Claude and the Engine team · 13 December 2026 AEDT · review only

University of Tasmania (`719403bc-6957-4d21-af69-2b3b102df578`) has provider mapping v18 and active fees module v18. Foundation Studies Program (Standard), CRICOS `0100808`, had no active 2027 international amount. Its [course page](https://www.utas.edu.au/courses/acad/courses/x0f-foundation-studies-program-standard) prints a 2027 international **indicative total of A$25,450** and a separate standard annual rate of A$0. Keep the total as printed. Never admit the zero, convert the total to annual or add a separate amenities fee.

## Result

The exact Pilot reader changed from `no_match` to `read` with amount 25450 and period `total` on the full 19,751-character prepared text. Its course code matched. **One new candidate, zero live admissions.** No capture, job, proposal save, activation or catalogue change was made. Qualification, proof, indicative-fee policy and admission remain with Engine.

| Stored cases | Before and after |
| --- | --- |
| 0100808 | No match → A$25,450 total |
| 000443F, 002059J, 002342F, 002346B | Annual amounts A$48,250, A$44,950, A$38,450 and A$38,950 and source quotes unchanged |
| 099192B, 095524G | Both readers find annual figures. The pages print 107736D and 089220G respectively. Exclude both at identity review. |

The controls use short stored excerpts with separate CRICOS lines. Eight synthetic variants also returned no fee, covering a prior year, domestic, range, zero, non-zero standard annual rate, scholarship, USD and a different label. The replay explicitly compares extracted codes with expected identities.

## Integration

1. Run `check.sql` read-only. It returned v18 with `ok=true` and no errors. Stop on drift or zero rows. Recheck the course still lacks an active 2027 international tuition figure.
2. Use `utas-fees.patch.json` to replace **only** `fee` and `patterns.fee` in the full current mapping, exactly as in the SQL. Retain all other pattern keys. The JSON is a partial patch. The baseline file is a test projection. Neither is a standalone mapping.
3. Retain the annual path. The extra match requires the international total label, year, whole AUD amount and adjacent zero-rate statement. The nearest explicit label assigns the period. Hold conflicting totals or any page with both a positive annual rate and this fallback until checked.
4. Use the existing Engine qualification and fees-only review path. Replay all bound UTas controls against the proposed full mapping, confirm periods, evidence quotes and course identity, then rehearse the existing proof path for `0100808` only. Require no annual regressions, new mismatches or collateral changes to other modules. Report any hold separately. Saving, activating and admitting remain separate operator decisions.

## Reproduce offline

From a Pilot checkout run the following command with Node 26.15.0 and the review directory path. The harness verifies Pilot git blob `5db2733651b3e43a40af940c298adca11d0a4588` before importing `readFields`.

```sh
node /path/to/au2027-fee/replay.mjs supabase/functions/coverage-sweep/ondemand.ts
```

For the full target replay append `--full` and stream the single JSON string returned by `prepared.sql` to standard input. Use the scalar alone, without a row wrapper. Keep full text internal. The query verifies the bound evidence ID, hash, build and untruncated prepared text. `cases.json` gives the evidence IDs, source hashes, builds, URLs and relevant lines. No raw page is bundled.
