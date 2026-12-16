// S2-AER 16 Dec 2026: PC #3201 item 2, test the existing AER configuration against PC's 64 public source cases (derived structure, no page text).
// Run from a Pilot checkout root: node --experimental-strip-types <this file>
import "./tests/fixtures/aer-minimum-rules.mjs";
import { aerTableMapRead } from "./supabase/functions/coverage-sweep/aer-table-map.ts";
import { entryCellMinimum } from "./supabase/functions/coverage-sweep/entry-cells.ts";
const refs = [{ a2: "IN", a3: "IND", name: "India", official: null }, { a2: "NP", a3: "NPL", name: "Nepal", official: null }];
const out: any = {};
// 1. Wollongong (00102E) shape: one row per qualification, one column per DISCIPLINE GROUP (not per study level).
const uow = `<table><tr><th>Qualification</th><th>Group 1</th><th>Group 2</th><th>Group 3</th></tr>
<tr><td>India CBSE AISSC</td><td>10.5</td><td>14</td><td>16</td></tr>
<tr><td>India CISCE ISC</td><td>77%</td><td>84%</td><td>88%</td></tr>
<tr><td>Nepal School Leaving Certificate</td><td>3.0</td><td>3.4</td><td>-</td></tr></table>`;
const m1: any = { shape: "label_by_level", table: { header_contains: ["Group 1"] }, label_column: 0, audience: "international",
  levels: [{ header_contains: "Group 1", study_level: "Bachelor" }, { header_contains: "Group 2", study_level: "Bachelor" }, { header_contains: "Group 3", study_level: "Bachelor" }] };
const r1 = aerTableMapRead(uow, "https://example.invalid/uow", m1, refs);
out.uow_rows = r1.answer.rows.map((r: any) => ({ cc: r.country_code, lvl: r.study_level, col: r.conditions?.column, grade: r.min_grade, v: r.min_value, s: r.grade_scale }));
out.uow_dropped = r1.dropped.map((d: any) => d.reason + " " + d.country);
out.uow_reason = r1.reason;
// 2. Bare cell values as printed in several sources (what the cell reader makes of each)
out.cells = Object.fromEntries(["10.5", "14", "77%", "3.4", "3.4/4", "2.6", "2.61", "8", "8/18", "25", "25 points", "6 aggregate points", "-"].map((c) => { const m = entryCellMinimum(c); return [c, m ? `${m.scale} ${m.value}${m.out_of ? " out_of " + m.out_of : ""}` : null]; }));
console.log(JSON.stringify(out, null, 1));
