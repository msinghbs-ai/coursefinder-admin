import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const C = [
 ['X1 cohort label, target column TBA', P('<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>2027 commencing students</td><td>A$31,600</td><td>TBA</td></tr></table>'), String.raw`{year} commencing students A?\$\s?([0-9,]+)`, null],
 ['X2 intake label, heading in match', P('<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>Annual fee – 2027 intake</td><td>A$31,600</td><td>Not yet set</td></tr></table>'), String.raw`Fee year[\s\S]{0,100}?{year}[\s\S]{0,100}?A?\$\s?([0-9,]+)`, null],
 ['K1 both columns, target second', P('<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>Annual fee</td><td>A$31,600</td><td>A$33,280</td></tr></table>'), String.raw`{year}[\s\S]{0,60}?Annual fee[\s\S]{0,40}?A?\$\s?[0-9,]+[\s\S]{0,10}?A?\$\s?([0-9,]+)`, 33280],
 ['K2 single-year explicit', P('<p>International 2027 fee A$33,280 per year</p>'), String.raw`International {year} fee A?\$\s?([0-9,]+)`, 33280],
 ['K3 valid later sibling', P('<p>International 2026 fee A$31,600</p><p>International 2027 fee A$33,280</p>'), String.raw`International {year} fee A?\$\s?([0-9,]+)`, 33280],
 ['K4 bracketed 2026 under 2027 guide', P('<p>International 2027 guide: A$31,600 (2026)</p>'), String.raw`International {year}[^\n]{0,40}?A?\$\s?([0-9,]+)`, null],
]
let ok = 0
for (const [n, raw, pat, want] of C) {
  const m = { patterns: { fee: pat }, page_view: { marker: 'international' } }
  const f = od.readFields(od.prepareText(raw), m, 2027, null, raw)
  const e = od.readFee(od.prepareText(raw), { patterns: { fee: pat }, page_view: { type: 'none' } }, 2027)
  const got = f.fee?.amount ?? null, eng = e?.amount ?? null
  const pass = got === want && (want === null ? eng === null : true)
  if (pass) ok++; console.log(pass ? 'PASS' : 'FAIL', n, '| readFields', f.fee_status, got, '| readFee', eng)
}
console.log(`SUMMARY ${ok}/${C.length}`)
