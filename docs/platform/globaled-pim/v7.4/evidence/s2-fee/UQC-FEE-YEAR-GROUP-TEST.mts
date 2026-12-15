// S2-Fee synthetic regression for the UQ College fee-year group (no university page text; invented wording and amounts)
// Run: git -C <Pilot clone> show 42681a4b0e31af14c5a586dff857092ec2f71b3d:supabase/functions/coverage-sweep/ondemand.ts > ondemand.ts; node --experimental-strip-types --no-warnings UQC-FEE-YEAR-GROUP-TEST.mts  (Node 22). Result 15 Dec 20:05 AEDT: 7/7.
import { readFields } from "./ondemand.ts"
const cur = String.raw`2026 and {year} tuition fees[\s\S]{0,400}?Tuition fees \$?([0-9][0-9,]+)`
const prop = String.raw`2026 and (?<year>{year}) tuition fees[\s\S]{0,400}?Tuition fees \$?(?<amount>[0-9][0-9,]+)`
const one = "International students\n2026 and 2027 tuition fees\nSynthetic Program\nTuition fees $40,000 per year"
const two = "International students\n2026 tuition fees\nTuition fees $38,000\n2027 tuition fees\nTuition fees $40,000"
const only26 = "International students\n2026 tuition fees\nSynthetic Program\nTuition fees $38,000"
const next = "International students\n2027 and 2028 tuition fees\nSynthetic Program\nTuition fees $41,000"
const groupNoAmount = String.raw`2026 and (?<year>{year}) tuition fees[\s\S]{0,400}?Tuition fees \$?([0-9][0-9,]+)`
const cases: [string, string, string, number, string, number | null][] = [
  ["C1 current pattern, both-year heading", cur, one, 2027, "pattern_year_ambiguous", null],
  ["C2 proposed, both-year heading, one amount", prop, one, 2027, "read", 40000],
  ["C3 proposed, separate 2026 and 2027 headings", prop, two, 2027, "no_match", null],
  ["C4 proposed, 2026-only heading", prop, only26, 2027, "no_match", null],
  ["C5 proposed, rollover to reporting year 2028", prop, one, 2028, "no_match", null],
  ["C6 year group without amount group", groupNoAmount, one, 2027, "no_match", null],
  ["C7 proposed, next cycle heading 2027 and 2028", prop, next, 2028, "no_match", null],
]
let pass = 0
for (const [name, pat, text, year, wantStatus, wantAmount] of cases) {
  const r: any = readFields(text, { patterns: { fee: pat }, page_view: { type: "none" } } as any, year, null, "")
  const got = r.fee_status ?? r.status?.fee ?? r.feeStatus
  const amt = r.fee?.amount ?? null, yr = r.fee?.year ?? null
  const ok = got === wantStatus && amt === wantAmount && (wantAmount == null || yr === year)
  if (ok) pass++
  console.log(ok ? "PASS" : "FAIL", name, JSON.stringify({ status: got, amount: amt, year: yr }))
}
console.log(`${pass}/${cases.length}`)
