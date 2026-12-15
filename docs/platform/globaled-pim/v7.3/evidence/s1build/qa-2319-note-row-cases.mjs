import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
const P = (b) => `<html><body><h1>Synthetic course guide</h1><p>International students</p>${b}</body></html>`
const C1 = String.raw`{year} commencing students A?\$\s?([0-9,]+)`, C2 = String.raw`Fee year[\s\S]{0,100}?{year}[\s\S]{0,100}?A?\$\s?([0-9,]+)`
const C = [
 ['N1 2026 column, money note, 2027 cohort row', P('<table><tr><th>Fee year</th><th>2026</th></tr><tr><td colspan="2">All figures in Australian dollars</td></tr><tr><td>2027 commencing students</td><td>A$31,600</td></tr></table>'), C1, null],
 ['N2 2026 column, per-year note, 2027 intake row', P('<table><tr><th>Fee year</th><th>2026</th></tr><tr><td colspan="2">Fees shown per year</td></tr><tr><td>Annual fee – 2027 intake</td><td>A$31,600</td></tr></table>'), C2, null],
 ['H1 2027 column, note, 2027 cohort row', P('<table><tr><th>Fee year</th><th>2027</th></tr><tr><td colspan="2">All figures in Australian dollars</td></tr><tr><td>2027 commencing students</td><td>A$33,280</td></tr></table>'), C1, 33280],
 ['H2 2027 heading, note, annual tuition paragraph', P('<h2>Fee year 2027</h2><p>Fees shown per year</p><p>Annual fee – 2027 intake A$33,280</p>'), C2, 33280],
 ['H3 two year-labelled rows, target second', P('<table><tr><td>2026 commencing students</td><td>A$31,600</td></tr><tr><td>2027 commencing students</td><td>A$33,280</td></tr></table>'), C1, 33280],
 ['H4 2026 page heading far above, notes, 2027 row', P('<h2>Updated 2026</h2><p>Course overview</p><p>Entry and fees</p><p>2027 commencing students A$33,280</p>'), C1, 33280],
]
let ok = 0
for (const [n, raw, pat, want] of C) {
  const t = od.prepareText(raw)
  const f = od.readFields(t, { patterns: { fee: pat }, page_view: { marker: 'International' }, fee: { period: 'annual' } }, 2027, null, raw)
  const e = od.readFee(t, { patterns: { fee: pat }, page_view: { type: 'none' } }, 2027)
  const s = od.readFeeScoped ? od.readFeeScoped(raw, t, { patterns: { fee: pat }, page_view: { marker: 'International' } }, 2027) : undefined
  const got = f.fee?.amount ?? null, eng = e?.amount ?? null, sc = s === undefined ? 'n/a' : (s?.amount ?? s?.fee?.amount ?? null)
  const pass = got === want && eng === want && (sc === 'n/a' || sc === want)
  if (pass) ok++; console.log(pass ? 'PASS' : 'FAIL', n, '| readFields', f.fee_status, got, '| readFee', eng, '| scoped', sc)
}
console.log(`SUMMARY ${ok}/${C.length}`)
