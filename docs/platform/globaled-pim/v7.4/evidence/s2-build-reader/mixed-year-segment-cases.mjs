// S2-Build-Reader, 15 Dec 2026. Fixture for S1-Build (ondemand.ts / d74-proof.ts and the SQL twin stay S1-Build's; this file edits nothing in Pilot).
// Rule proposed: the amount's own segment runs from the figure printed before it to the figure printed after it, inside the quote. The fee is kept only
// when that segment prints exactly one year and it is the target. Two years, none, or another year: hold. A named group does not change this.
// A quote that prints no year at all is outside this rule: today's year sources (page heading and so on) decide.
// Synthetic text only. Run: node mixed-year-segment-cases.mjs
const YEAR = /(?<![0-9.,$])20[0-9]{2}(?![0-9]|,[0-9])/g
const FIGURE = /\$\s?[0-9][0-9, ]*[0-9](?:[.][0-9]{2})?|(?<![0-9])[0-9]{1,3}(?:,[0-9]{3})+(?:[.][0-9]{2})?|(?<![0-9])(?!20[0-9]{2}(?![0-9]))[0-9]{4,6}(?![0-9])/g
const value = (s) => Number(s.replace(/[^0-9.]/g, ""))
export function amountYear(quote, amount, target) {
  const figs = [...quote.matchAll(FIGURE)].map((m) => ({ v: value(m[0]), from: m.index, to: m.index + m[0].length }))
  const at = figs.map((f, i) => i).filter((i) => figs[i].v === amount)
  if (!at.length) return "hold:amount_not_in_quote"
  if (!(quote.match(YEAR) || []).length) return "other_source"  // the quote prints no year: the existing year sources decide, as today
  const read = (i) => { const s = quote.slice(i ? figs[i - 1].to : 0, figs[i].from) + " | " + quote.slice(figs[i].to, figs[i + 1]?.from ?? quote.length); return [...new Set((s.match(YEAR) || []).map(Number))] }
  const all = at.map(read)  // an amount printed twice must be proved at every place
  if (all.some((y) => y.length > 1)) return "hold:year_ambiguous"
  if (all.some((y) => !y.length)) return "hold:year_unproved"
  return all.every((y) => y[0] === target) ? "keep" : "hold:other_year"
}
export const CASES = [
  // [name, quote the pattern matched, amount the reader took, expected for target 2027]
  ["S2BR-11 wide pattern, {year} after the amount", "International 2026 fee A$40,000 annual; 2027 fee A$42,000", 40000, "hold:year_ambiguous"],
  ["QA 20:24 named amount and named year from two fees", "International 2026 fee A$40,000 annual; 2027 fee A$42,000 annual", 40000, "hold:year_ambiguous"],
  ["the valid sibling inside the same quote", "International 2026 fee A$40,000 annual; 2027 fee A$42,000 annual", 42000, "keep"],
  ["S2-Fee E1 one heading, two years", "2026 and 2027 tuition fees Synthetic Program Tuition fees $40,000", 40000, "hold:year_ambiguous"],
  ["S2-Fee E2 pattern prints 2026 only", "International 2026 fee A$40,000", 40000, "hold:other_year"],
  ["target only (control)", "International 2027 fee A$42,000 per year", 42000, "keep"],
  ["year after the amount (control)", "Annual fee A$42,000 (2027)", 42000, "keep"],
  ["year columns: no year beside the amount", "Year 2026 2027 Fee A$40,000 A$42,000", 42000, "hold:year_unproved"],
  ["years after each amount: cannot say which side", "A$40,000 (2026), A$42,000 (2027)", 42000, "hold:year_ambiguous"],
  ["deposit of another year beside the target fee", "2027 fee A$42,000, deposit A$5,000 for 2026", 42000, "keep"],
  ["a figure with no thousands mark", "2026 fee 40000 AUD, 2027 fee 42000 AUD", 42000, "keep"],
  ["no year in the quote (a page heading may still prove it elsewhere)", "International fee A$42,000 per year", 42000, "other_source"],
  ["same amount in both years", "2026 fee A$42,000; 2027 fee A$42,000", 42000, "hold:year_ambiguous"],
]
let bad = 0
for (const [name, quote, amount, want] of CASES) { const got = amountYear(quote, amount, 2027); if (got !== want) bad++; console.log(got === want ? "ok  " : "FAIL", name, "->", got, got === want ? "" : `(expected ${want})`) }
console.log(`${CASES.length - bad}/${CASES.length}`); process.exitCode = bad ? 1 : 0
