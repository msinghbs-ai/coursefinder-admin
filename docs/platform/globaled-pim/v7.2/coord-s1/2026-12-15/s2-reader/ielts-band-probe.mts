// S2-Reader synthetic probe of the shared readIelts (Pilot main coverage-sweep/ondemand.ts, copied unchanged into ./lib).
// Local only: no network, no production data, no writes. Every sentence is a generic synthetic wording, no university text.
import { readIelts } from "./lib/ondemand.ts"
const cases: [string, string, number, number | null][] = [
  ["W1 no band below", "IELTS Academic overall 6.5 with no band below 6.0", 6.5, 6],
  ["W2 no band less than", "IELTS overall score of 6.5, no band less than 6", 6.5, 6],
  ["W3 minimum in each band", "IELTS 6.5 overall with a minimum 6.0 in each band", 6.5, 6],
  ["W4 sub-band", "IELTS Academic: overall 6.5; no sub-band below 6.0", 6.5, 6],
  ["W5 each sub-test", "IELTS overall 6.5 and at least 6 in each sub-test", 6.5, 6],
  ["W6 table row", "IELTS 6.5 6.0 6.0 6.0 6.0", 6.5, 6],
  ["W7 four named skills", "IELTS overall 7.0 (listening 6.5, reading 6.5, writing 7.0, speaking 6.5)", 7, 6.5],
  ["W8 all bands", "IELTS overall 6.5, with 6 in all bands", 6.5, 6],
  ["W9 each component", "IELTS: 6.5 overall, minimum of 6 in each component", 6.5, 6],
  ["W10 sub-scores", "IELTS overall 6.5 with sub-scores of no less than 6.0", 6.5, 6],
  ["W11 each skill", "IELTS (Academic) overall band 6.5 and 6.0 in each skill", 6.5, 6],
  ["W12 individual band", "IELTS overall 6.5 (no individual band below 6)", 6.5, 6],
  ["W13 sub-band score of", "IELTS overall 6.5 and a minimum sub-band score of 6.0", 6.5, 6],
  ["W14 overall only", "IELTS overall 6.5", 6.5, null],
  ["N1 PTE bands not IELTS", "IELTS overall 6.5. PTE Academic 58 with no band below 50", 6.5, null],
]
let pass = 0
for (const [name, text, o, lb] of cases) {
  const r = readIelts(text)
  const ok = r != null && r.overall === o && (r.lowest_band ?? null) === lb
  if (ok) pass++
  console.log(JSON.stringify({ case: name, ok, overall: r?.overall ?? null, lowest_band: r?.lowest_band ?? null, expected_lowest: lb }))
}
console.log(`RESULT ${pass}/${cases.length}`)

// Same wordings through the D74 proof mirror's named-block path (d74-proof.ts ieltsNamedBlock), with no provider band-group rules set
import { ieltsNamedBlock } from "./lib/d74-proof.ts"
let pass2 = 0
for (const [name, text, o, lb] of cases) {
  const b: any = ieltsNamedBlock(text, { ielts_block: {} } as any)
  const ok = lb === null ? !(b?.complete) : b?.complete === true && b.overall === o && b.lowest === lb
  if (ok) pass2++
  console.log(JSON.stringify({ path: "d74_block", case: name, ok, complete: b?.complete ?? null, reason: b?.reason ?? null, lowest: b?.lowest ?? null }))
}
console.log(`RESULT d74_block ${pass2}/${cases.length}`)
