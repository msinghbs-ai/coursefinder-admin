// S2-Fee: the coverage-sweep ondemand_engine route reads with readFeeScoped/readFee and labels the row with the run's fee_year (index.ts 4775-4809).
// Run beside ondemand.ts from Pilot 42681a4b0e31af14c5a586dff857092ec2f71b3d (see UQC-FEE-YEAR-GROUP-TEST.mts); Node 22. Observed 15 Dec 2026: E1 readFields pattern_year_ambiguous vs readFee 40000; E2 readFields pattern_year_not_target vs readFee 40000.
// Invented text only. Compare readFields (s1959 F guarded) with readFee (engine route) on the same pattern and page.
import { readFields, readFee } from "./ondemand.ts"
const cases: [string, string, string, number][] = [
  ["E1 UQC-shaped both-year heading, no year group", String.raw`2026 and {year} tuition fees[\s\S]{0,400}?Tuition fees \$?([0-9][0-9,]+)`,
   "International students\n2026 and 2027 tuition fees\nSynthetic Program\nTuition fees $40,000 per year", 2027],
  ["E2 printed 2026 only (other-year pattern)", String.raw`International 2026 fee A?\$\s?([0-9][0-9,]+)`,
   "International 2026 fee A$40,000 annual; 2027 fee A$42,000 annual", 2027],
]
for (const [name, pat, text, year] of cases) {
  const m: any = { patterns: { fee: pat }, page_view: { type: "none" } }
  const f: any = readFields(text, m, year, null, "")
  const e: any = readFee(text, m, year)
  console.log(name, "| readFields:", f.fee_status, f.fee?.amount ?? null, "| readFee (engine):", e?.amount ?? null, "-> engine row fee_year", e ? year : null)
}
