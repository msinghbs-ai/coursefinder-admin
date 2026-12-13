// Local fixture test (no network, no database): the mapped band_ladder path of aer-table-map.ts at d9a35920ff on the stored UWA page.
import { readFileSync } from "node:fs";
import { aerTableMapRead, aerTableMappingProblem, aerTableMapCompleteness } from "./cs/supabase/functions/coverage-sweep/aer-table-map.ts";
const html = readFileSync("uwa.html", "utf8");
const url = "https://www.uwa.edu.au/study/how-to-apply/pathways-and-eligibility/international-admissions";  // the fixture's own page address
// country references: the reader only needs name -> code for the slug path; fixed codes are used here, so a minimal index suffices
const refs: any[] = [{ code: "IN", name: "India" }, { code: "CA", name: "Canada" }, { code: "FR", name: "France" }, { code: "CN", name: "China" }];
const cases: [string, any][] = [
  ["India, by header words", { shape: "band_ladder", table: { header_contains: ["All-India Senior School Certificate"] }, country: { from: "fixed", code: "IN" }, band_header: "ATAR", value_header: "Points", value_scale: "points", audience: "international" }],
  ["Canada, by header words", { shape: "band_ladder", table: { header_contains: ["Canadian High School"] }, country: { from: "fixed", code: "CA" }, band_header: "ATAR", value_header: "Points", value_scale: "points", audience: "international" }],
  ["China (three columns: score, percentage, ATAR)", { shape: "band_ladder", table: { header_contains: ["Gao Kao overall"] }, country: { from: "fixed", code: "CN" }, band_header: "ATAR", value_header: "Gao Kao overall", value_scale: "points", audience: "international" }],
  ["Kenya (KCSE), by header words", { shape: "band_ladder", table: { header_contains: ["KCSE Points"] }, country: { from: "fixed", code: "KE" }, band_header: "ATAR", value_header: "KCSE", value_scale: "points", audience: "international" }],
  ["Ireland (Aggregate table, by position 32)", { shape: "band_ladder", table: { index: 32 }, country: { from: "fixed", code: "IE" }, band_header: "ATAR", value_header: "Aggregate", value_scale: "points", audience: "international" }],
  ["Country from the page address (no fixed code)", { shape: "band_ladder", table: { header_contains: ["All-India Senior School Certificate"] }, country: { from: "url_slug" }, band_header: "ATAR", value_header: "Points", value_scale: "points", audience: "international" }],
];
for (const [name, m] of cases) {
  const problem = aerTableMappingProblem(m);
  const r: any = aerTableMapRead(html, url, m, refs, []);
  const c = aerTableMapCompleteness(r);
  const quotesOnPage = r.answer.rows.filter((x: any) => { const [a, b] = x.quote.split(" | ").map((p: string) => p.split(": ").slice(1).join(": ")); return a && b; }).length;
  console.log(`\n== ${name}\n mapping problem: ${problem ?? "none"} | rows ${r.answer.rows.length} | dropped ${r.dropped.length} (${[...new Set(r.dropped.map((d: any) => d.reason))].join(", ") || "-"}) | completeness ${c.status}${r.reason ? " | reason: " + r.reason : ""}`);
  for (const x of r.answer.rows.slice(0, 3)) console.log(`  ${x.country_code} band ${x.benchmark_band} min ${x.min_grade} course=${x.course_name} | quote "${x.quote}"`);
  if (r.dropped.length) console.log("  dropped e.g.", JSON.stringify(r.dropped[0]).slice(0, 160));
  console.log(`  rows with a two-part quote: ${quotesOnPage} of ${r.answer.rows.length}; qualification_name "${r.answer.rows[0]?.qualification_name ?? ""}"`);
}
