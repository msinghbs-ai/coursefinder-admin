import { readFileSync } from "node:fs";
import { aerTableMapRead } from "./cs/supabase/functions/coverage-sweep/aer-table-map.ts";
const html = readFileSync("uwa.html", "utf8"); const url = "https://www.uwa.edu.au/x";
for (let i = 0; i < 45; i++) {
  const r: any = aerTableMapRead(html, url, { shape: "band_ladder", table: { index: i }, country: { from: "fixed", code: "IE" }, band_header: "ATAR", value_header: "Aggregate", value_scale: "points" } as any, [], []);
  const q = (r.answer.rows[0]?.quote || r.dropped[0]?.quote || "");
  if (/Aggregate/.test(q)) console.log(i, "rows", r.answer.rows.length, "dropped", r.dropped.length, [...new Set(r.dropped.map((d: any) => d.reason))].join(","), "|", q);
}
