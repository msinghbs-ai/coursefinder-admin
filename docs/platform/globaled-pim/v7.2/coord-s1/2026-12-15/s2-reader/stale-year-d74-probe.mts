import { readFields, prepareText } from "./lib/ondemand.ts"
import { feeChecks } from "./lib/d74-proof.ts"
const m: any = { patterns: { fee: "International[^\\n]{0,80}?2026[^\\n]{0,40}?A?\\$\\s?([0-9][0-9,]+)" }, page_view: { marker: "international" } }
for (const [label, raw, ys, eds] of [
  ["quote only", `<h1>Course 2027 guide</h1><p>International 2026 fee A$40,000</p>`, ["quote"], []],
  ["page_heading", `<h1>Course 2027 guide</h1><p>International 2026 fee A$40,000</p>`, ["quote", "page_heading"], []],
  ["calendar_edition", `<h1>Course</h1><p>International 2026 fee A$40,000</p>`, ["quote", "calendar_edition"], [2027]],
] as any) {
  const text = prepareText(raw); const f: any = readFields(text, m, 2027, null, raw)
  const c: any = feeChecks(f, text, null, 2027, { fees: { year_sources: ys, allowed_periods: ["annual","year"], amount_forms: [] }, calendar_editions: eds } as any)
  console.log(label, JSON.stringify({ year_source: c?.year_source, target_year: c?.checks?.target_year ?? c?.target_year, portable: c?.portable, why: c?.why }))
}
