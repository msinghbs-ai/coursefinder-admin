// S2-AER 16 Dec 2026 02:06 AEDT. Run from a Pilot checkout root (main c0267ba):
//   node --experimental-strip-types <this file>
// Reads Sydney-like cell texts (synthetic, no page text) with the Pilot cell reader and the global minimum rules fixture.
import "./tests/fixtures/aer-minimum-rules.mjs";
import { entryCellMinimum } from "./supabase/functions/coverage-sweep/entry-cells.ts";
const cases = ["90", "90%", "17", "Aggregate of 17", "aggregate 17", "Average of 90", "average of 90%", "90 (average of best four)", "Total of 17 points", "17 points", "Minimum 90"];
for (const c of cases) { const m = entryCellMinimum(c); console.log(JSON.stringify(c).padEnd(30), m ? `${m.scale} ${m.value} [${m.grade}]` : "null"); }
