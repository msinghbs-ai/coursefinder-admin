// S2-Reader regression for the stale literal-year proposal (PC-AU-S2-20261215-S2-READER). Local, synthetic, no production data.
// Usage: node --experimental-strip-types regression.mts <dir holding ondemand.ts and d74-proof.ts>  (a = Pilot ad8825b unchanged, b = proposal)
const dir = process.argv[2]
const { readFields, prepareText } = await import(`./${dir}/ondemand.ts`)
const { feeChecks, intakeChecks } = await import(`./${dir}/d74-proof.ts`)
const Y = 2027
const W = (b: string) => `<html><body><h1>Synthetic Course 2027 guide</h1>${b}</body></html>`
const FEE = (yr: string) => `International[^\\n]{0,80}?${yr}[^\\n]{0,40}?A?\\$\\s?([0-9][0-9,]+)`
const DATED = (yr: string, grp = false) => `Starts\\s+(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+${grp ? `(?<year>${yr})` : yr}`
const read = (raw: string, m: any) => readFields(prepareText(raw), { page_view: { marker: "international" }, ...m }, Y, null, raw)
const snap = (ys: string[], eds: number[] = []) => ({ fees: { year_sources: ys, allowed_periods: ["annual"], amount_forms: [] }, calendar_editions: eds }) as any
const cases: [string, "positive" | "negative", () => boolean][] = [
  ["R1 {year} fee pattern reads the 2027 fee", "positive", () => read(W(`<p>International 2027 fee A$42,000</p>`), { patterns: { fee: FEE("{year}") } }).fee?.amount === 42000],
  ["R2 literal-2027 fee pattern still reads", "positive", () => read(W(`<p>International 2027 fee A$42,000</p>`), { patterns: { fee: FEE("2027") } }).fee?.year === 2027],
  ["R3 {year} dated start with a year group", "positive", () => read(W(`<p>Starts 1 March 2027</p>`), { patterns: { intakes: [{ kind: "dated", re: DATED("{year}", true) }] } }).intakes[0]?.date === "2027-03-01"],
  ["R4 literal-2027 dated start, no year group", "positive", () => read(W(`<p>Starts 1 March 2027</p>`), { patterns: { intakes: [{ kind: "dated", re: DATED("2027") }] } }).intakes[0]?.date === "2027-03-01"],
  ["R5 {next_year} dated start, no year group, dated 2028", "positive", () => { const r = read(W(`<p>Starts 1 March 2028</p>`), { patterns: { intakes: [{ kind: "dated", re: DATED("{next_year}") }] } }).intakes[0]; return r?.date === "2028-03-01" && r?.year === 2028 }],
  ["R6 D74: a quote printing 2026 and 2027 proves 2027", "positive", () => { const raw = W(`<p>International 2026 fee A$40,000, 2027 fee A$42,000</p>`); const t = prepareText(raw); const f = readFields(t, { page_view: { marker: "international" }, patterns: { fee: "International[^\\n]{0,80}?{year} fee A?\\$\\s?([0-9][0-9,]+)" } }, Y, null, raw); return f.fee?.amount === 42000 && feeChecks(f, t, null, Y, snap(["quote"]))?.checks?.target_year === true }],
  ["N1 literal-2026 fee pattern refused", "negative", () => read(W(`<p>International 2026 fee A$40,000</p>`), { patterns: { fee: FEE("2026") } }).fee === null],
  ["N2 literal-2026 dated start gives no 2027 row", "negative", () => read(W(`<p>Starts 1 March 2026</p>`), { patterns: { intakes: [{ kind: "dated", re: DATED("2026") }] } }).intakes.length === 0],
  ["N3 D74 page_heading cannot prove a 2026-only quote", "negative", () => { const raw = W(`<p>International 2026 fee A$40,000</p>`); const t = prepareText(raw); const f = { fee: { amount: 40000, quote: "International 2026 fee A$40,000", year: 2027 }, international_view: true }; return feeChecks(f, t, null, Y, snap(["quote", "page_heading"]))?.checks?.target_year === false }],
  ["N4 D74 calendar_edition cannot prove a 2026-only quote", "negative", () => { const raw = W(`<p>International 2026 fee A$40,000</p>`); const t = prepareText(raw); const f = { fee: { amount: 40000, quote: "International 2026 fee A$40,000", year: 2027 }, international_view: true }; return feeChecks(f, t, null, Y, snap(["quote", "calendar_edition"], [2027]))?.checks?.target_year === false }],
  ["N5 {next_year}-only fee pattern is not labelled 2027", "negative", () => read(W(`<p>International 2028 fee A$45,000</p>`), { patterns: { fee: FEE("{next_year}") } }).fee === null],
  ["R7 D74: a start printed without a year, heading proves 2027", "positive", () => (intakeChecks({ international_view: true, intakes: [{ period: "1 March", campus: "", date: "2027-03-01", year: 2027, kind: "dated", quote: "Starts 1 March" }] }, "Synthetic Course 2027 guide\nStarts 1 March", null, Y, { intakes: { date_formats: ["FMDD FMMonth YYYY"], year_sources: ["quote", "page_heading"] } } as any) as any)?.rows?.[0]?.checks?.date_in_quote === true],
  ["N6 D74: a 2027 date from a quote printing 2026 is refused", "negative", () => (intakeChecks({ international_view: true, intakes: [{ period: "1 March", campus: "", date: "2027-03-01", year: 2027, kind: "dated", quote: "Starts 1 March 2026" }] }, "Synthetic Course 2027 guide\nStarts 1 March 2026", null, Y, { intakes: { date_formats: ["FMDD FMMonth YYYY"], year_sources: ["quote", "page_heading"] } } as any) as any)?.rows?.[0]?.checks?.date_in_quote === false],
]
let pass = 0
for (const [name, kind, fn] of cases) { let ok = false; try { ok = fn() } catch (e) { ok = false } if (ok) pass++; console.log(`${ok ? "PASS" : "FAIL"}\t${kind}\t${name}`) }
console.log(`SUMMARY ${dir}: ${pass}/${cases.length}`)
