// S2-AER 16 Dec 2026: staged delta to the global rule aer.minimum_patterns (Nepal NEB "CGPA" wording). Offline test, no live setting.
// Run from a Pilot checkout root: node --experimental-strip-types <this file>
import { AER_MINIMUM_PATTERNS, AER_GRADE_SCALE_PATTERNS } from "./tests/fixtures/aer-minimum-rules.mjs";
import { entryMinimumsUse, entryCellMinimum } from "./supabase/functions/coverage-sweep/entry-cells.ts";
export const ADD = String.raw`gpa=\b(?:cumulative\s+grade\s+point\s+average\s*)?\(?C?GPA\)?\s*(?:of\s*)?(?:at least\s*)?(\d+(?:\.\d{1,2})?)`;
const cases: [string, string | null][] = [
  ["Cumulative Grade Point Average (CGPA) of 3.0", "gpa 3"],
  ["Grade XII with at least CGPA of 2.8", "gpa 2.8"],
  ["minimum CGPA 3.2 in NEB Grade XII", "gpa 3.2"],
  ["a GPA of 3.0", "gpa 3"],                    // unchanged
  ["an overall GPA of 60%", "percentage 60"],   // unchanged (WSU 089205G): printed % wins
  ["CGPA of 65%", "percentage 65"],             // printed % wins
  ["CGPA calculator", null],                    // no number, no row
  ["60%", "percentage 60"],                     // unchanged
  ["24 points", "points 24"],                   // unchanged
  ["NEB Grade XII", null],                      // a grade level is not a minimum
];
function run(patterns: string[]) {
  const refused = entryMinimumsUse(patterns, AER_GRADE_SCALE_PATTERNS);
  return { refused, got: cases.map(([t]) => { const m = entryCellMinimum(t); return m ? `${m.scale} ${m.value}` : null; }) };
}
const before = run(AER_MINIMUM_PATTERNS), after = run([...AER_MINIMUM_PATTERNS, ADD]);
let pass = 0, fail = 0;
cases.forEach(([t, want], i) => { const ok = after.got[i] === want; ok ? pass++ : fail++;
  console.log(ok ? "PASS" : "FAIL", JSON.stringify(t).padEnd(50), "before:", String(before.got[i]).padEnd(16), "after:", String(after.got[i]).padEnd(16), "want:", want); });
console.log(JSON.stringify({ refused_after: after.refused, pass, fail }));
