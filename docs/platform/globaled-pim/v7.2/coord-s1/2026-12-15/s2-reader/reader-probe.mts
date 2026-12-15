// S2-Reader local synthetic probe (PC-AU-S2-20261215-S2-READER). Local only: no network, no production data, no writes.
// Drives the shared reader supabase/functions/coverage-sweep/ondemand.ts (copied unchanged into ./lib; the container copies the same file at build).
// Every page and mapping below is synthetic. No university name, address, amount or period phrase from the catalogue is used.
import { readFields, prepareText } from "./lib/ondemand.ts"

const Y = 2027
const M: any = {
  patterns: {
    fee: "International[^\\n]{0,80}?{year}[^\\n]{0,40}?A?\\$\\s?([0-9][0-9,]+)",
    intakes: [{ kind: "dated", re: "Start(?:s|ing)?:?\\s+(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})(?:\\s*\\((?<campus>[A-Za-z ]+)\\))?" }],
  },
  page_view: { marker: "international" },
}
const wrap = (b: string) => `<html><body><h1>Synthetic Course A</h1>${b}</body></html>`
const run = (name: string, raw: string, m: any = M, expect: (r: any) => boolean) => {
  const t0 = performance.now()
  let r: any, err: string | null = null
  try { r = readFields(prepareText(raw), m, Y, null, raw) } catch (e) { err = String((e as Error).message).slice(0, 120) }
  const ms = Math.round(performance.now() - t0)
  const ok = !err && expect(r)
  console.log(JSON.stringify({ case: name, ok, ms, err, fee_status: r?.fee_status, fee: r?.fee?.amount ?? null, intl: r?.international_view,
    intake_status: r?.intake_status, intakes: (Array.isArray(r?.intakes) ? r.intakes : []).map((x: any) => `${x.period}|${x.campus}|${x.date}`) }))
  return ok
}
const rows = (r: any) => (Array.isArray(r?.intakes) ? r.intakes : [])
const res: boolean[] = []

// 1 positive
res.push(run("P1 positive: intl 2027 fee and dated start", wrap(`<p>International students 2027 annual fee A$42,000</p><p>Starts 1 March 2027 (City)</p>`), M,
  (r) => r.fee_status === "read" && r.fee?.amount === 42000 && rows(r).length === 1))
// 2 near miss: previous year only
res.push(run("N1 near-miss: 2026 values only", wrap(`<p>International students 2026 annual fee A$40,000</p><p>Starts 2 March 2026</p>`), M,
  (r) => r.fee === null && rows(r).length === 0))
// 3 negative: domestic only
res.push(run("N2 negative: domestic CSP fee only", wrap(`<p>Domestic Commonwealth supported (CSP) 2027 fee A$9,000</p>`), M,
  (r) => r.fee === null))
// 4 range never one value
res.push(run("N3 range refused", wrap(`<p>International 2027 fee A$30,000 - $35,000</p>`), M, (r) => r.fee === null && r.fee_status === "fee_range"))
// 5 malformed markup
res.push(run("M1 malformed HTML, NULs, unclosed tags", `<html><body><div><p>International 2027 fee A$31,500<div><table><tr><td>Starts 8 March 2027\u0000<td>(x</table`, M,
  (r) => r.fee?.amount === 31500))
// 6 oversized page, value near the end
const filler = "<p>" + "Lorem ipsum dolor sit amet. ".repeat(180000) + "</p>"  // ~5 MB
res.push(run("O1 oversized ~5MB, fee after the view window", wrap(filler + `<p>International 2027 fee A$44,000</p><p>Starts 1 March 2027</p>`), M,
  (r) => r.fee?.amount === 44000 && rows(r).length === 1))
// 7 sibling isolation: a bad mapping on one page must not change the next page's result (pure reader; cache shared across calls)
const bad: any = { ...M, patterns: { fee: "International[{year}", intakes: [{ kind: "dated", re: "(?<day>[" }] } }
res.push(run("S1 sibling with invalid pattern", wrap(`<p>International 2027 fee A$42,000</p>`), bad, (r) => r.fee_status === "bad_pattern"))
res.push(run("S2 next sibling unaffected", wrap(`<p>International students 2027 annual fee A$42,000</p><p>Starts 1 March 2027 (City)</p>`), M,
  (r) => r.fee?.amount === 42000 && rows(r).length === 1))
// 8 duplicates: the same start printed twice, plus a second campus
res.push(run("D1 duplicate starts de-duplicated, campuses kept", wrap(`<p>International 2027 fee A$42,000</p><p>Starts 1 March 2027 (City)</p><p>Starts 1 March 2027 (City)</p><p>Starts 1 March 2027 (Coast)</p>`), M,
  (r) => rows(r).length === 2))
// 9 stale mapping: pattern without {year} is refused (C32)
const stale: any = { ...M, patterns: { fee: "International[^\\n]{0,80}?2026[^\\n]{0,40}?A?\\$\\s?([0-9][0-9,]+)", intakes: [] } }
res.push(run("T1 stale mapping, year written in, refused", wrap(`<p>International 2026 fee A$40,000</p>`), stale, (r) => r.fee === null))
// 10 calendar collision: month kind with two periods starting the same month -> period kept, no date (Rule B)
const cal: any = { ...M, patterns: { ...M.patterns, intakes: [{ kind: "month", re: "Intake:?\\s+(?<month>[A-Z][a-z]+)" }] },
  year_context: [{ source: "text", re: "for ({year}) entry" }],
  calendar: { year: Y, periods: { "Period A": `${Y}-03-01`, "Period B": `${Y}-03-15` }, months: { March: ["Period A", "Period B"], July: "Period C" } } }
res.push(run("C1 calendar collision: two periods in March, no date", wrap(`<p>Information for 2027 entry</p><p>International 2027 fee A$42,000</p><p>Intake: March</p>`), cal,
  (r) => rows(r).length === 1 && rows(r)[0].date === null))
res.push(run("C2 calendar year mismatch: no date", wrap(`<p>Information for 2027 entry</p><p>International 2027 fee A$42,000</p><p>Intake: July</p>`),
  { ...cal, calendar: { ...cal.calendar, year: 2026 } }, (r) => rows(r).every((x: any) => x.date === null)))
// 11 application / closing date must not become a start
res.push(run("A1 application closing date is not a start", wrap(`<p>International 2027 fee A$42,000</p><p>Applications close 30 November 2026 for 1 March 2027</p>`), M,
  (r) => rows(r).length === 0))

console.log(`SUMMARY pass ${res.filter(Boolean).length}/${res.length}`)
