// S2-AER 16 Dec 2026: Nepal band ladder (PC #3042, #3056 item 3). ATAR 70/75/80 -> NEB Grade XII CGPA 3.0/3.3/3.5, each band separate.
// Synthetic table with the derived structure only (no page text). Run from a Pilot checkout root: node --experimental-strip-types <this file>
import "./tests/fixtures/aer-minimum-rules.mjs";
import { aerTableMapRead } from "./supabase/functions/coverage-sweep/aer-table-map.ts";
const refs = [{ a2: "NP", a3: "NPL", name: "Nepal", official: null }, { a2: "IN", a3: "IND", name: "India", official: null }];
const html = `<h1>NEB Grade XII</h1><table><tr><th>ATAR</th><th>CGPA</th></tr>
<tr><td>70</td><td>3.0</td></tr><tr><td>75</td><td>3.3</td></tr><tr><td>80</td><td>3.5</td></tr><tr><td>85</td><td>n/a</td></tr></table>`;
const base = { shape: "band_ladder", country: { from: "fixed", code: "NP" }, band_header: "ATAR", value_header: "CGPA", audience: "international" } as any;
let pass = 0, fail = 0; const ok = (name: string, c: boolean, got: unknown) => { c ? pass++ : fail++; console.log(c ? "PASS" : "FAIL", name, JSON.stringify(got)); };
const a = aerTableMapRead(html, "https://example.invalid/nepal", { ...base, value_scale: "gpa" }, refs);
const rows = a.answer.rows.map((r: any) => ({ band: r.benchmark_band, v: r.min_value, s: r.grade_scale, cc: r.country_code, q: r.qualification_name }));
ok("three bands, one row each", rows.length === 3, rows);
for (const [band, v] of [["70", 3], ["75", 3.3], ["80", 3.5]] as const) {
  const hit = rows.filter((r: any) => r.band === band);
  ok(`band ${band} -> CGPA ${v} only (no cross-band leakage)`, hit.length === 1 && hit[0].v === v && hit[0].s === "gpa" && hit[0].cc === "NP", hit);
}
ok("n/a band dropped as no_minimum_published", a.dropped.some((d: any) => d.reason === "no_minimum_published"), a.dropped);
ok("qualification is the page h1 (NEB Grade XII)", rows.every((r: any) => r.q === "NEB Grade XII"), rows.map((r: any) => r.q));
// negative: value_scale left unset -> the reader defaults to points (a CGPA must declare value_scale gpa)
const b = aerTableMapRead(html, "https://example.invalid/nepal", base, refs);
ok("unset value_scale defaults to points (mapping must declare gpa)", b.answer.rows.every((r: any) => r.grade_scale === "points"), b.answer.rows.map((r: any) => r.grade_scale));
console.log(JSON.stringify({ pass, fail }));
