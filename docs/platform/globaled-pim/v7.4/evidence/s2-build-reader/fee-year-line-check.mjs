// S2-Build-Reader, 16 Dec 2026. Offline tests for the proposed mapping setting patterns.fee_year_line (ondemand-fee-year-line.patch on #2266 e745b5224).
// Synthetic text, invented patterns; no university, no live data. Run: node fee-year-line-check.mjs <checkout with the patch> [seed]
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
let z = Number(process.argv[3] ?? 501); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)]
const LINE = 'Indicative(?: annual)?(?: fee)?(?: for)? {year}', P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const FEE = ['International[\\s\\S]{0,200}?A?\\$\\s?([0-9,]+)[\\s\\S]{0,90}?{year}', 'Annual (?:tuition )?fee[\\s\\S]{0,40}?\\$\\s?([0-9,]+)[\\s\\S]{0,90}?{year}']
const read = (html, line, fee = FEE[0], end) => { const m = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee, ...(line ? { fee_year_line: line } : {}), ...(end ? { fee_block_end: end } : {}) } }, t = od.prepareText(html); const f = od.readFields(t, m, 2027, null, html); return f.fee?.amount ?? null }
const p = (...x) => P(x.map((s) => `<p>${s}</p>`).join('')), A = 'Annual fee A$42,000'
// [want with the setting, name, html, setting]
const HAND = [
  [42000, 'the named line', p(A, 'Indicative 2027'), LINE], [42000, 'one line between', p(A, 'Full-time study', 'Indicative 2027'), LINE], [42000, 'text after it', p(A, 'Indicative 2027', 'Fees are reviewed each year'), LINE],
  [null, 'no setting', p(A, 'Indicative 2027'), null], [null, 'setting without {year}', p(A, 'Indicative 2027'), 'Indicative 2027'], [null, 'bad pattern', p(A, 'Indicative 2027'), 'Indicative ({year}'],
  ...['.*{year}.*', '[^\\n]*{year}[^\\n]*', '[\\s\\S]*{year}[\\s\\S]*', '[\\w ]*{year}[\\w ]*', '[a-z ]*{year}[a-z ]*'].map((w) => [null, 'a wildcard line is not used: ' + w, p(A, 'Fees for 2027 will be published later'), w]),
  [null, 'a notice', p(A, 'Fees for 2027 will be published later'), LINE], [null, 'named words inside a notice', p(A, 'Indicative 2027 fees will be published later'), LINE], [null, 'notice, then named line', p(A, '2027 fees are not yet set', 'Indicative 2027'), LINE],
  [null, 'another year named', p(A, 'Indicative 2026', 'Fees for 2027 will be published later'), LINE], [null, 'the line heads the next amount', p(A, 'Indicative 2027', 'Annual fee A$44,000'), LINE],
  [null, 'next amount, a line later', p(A, 'Indicative 2027', 'Full-time study', 'A$44,000'), LINE], [null, 'too far down', p(A, 'Full-time study', 'On campus', 'Indicative 2027'), LINE], [null, 'two figures in the row', p('Annual fee A$40,000 A$42,000', 'Indicative 2027'), LINE],
  [null, 'the line heads an amount further down', p(A, 'Indicative 2027', 'Full-time study', 'On campus', 'Shown in dollars', 'A$44,000'), LINE], [42000, 'the same, with the fee block ended first', p(A, 'Indicative 2027', 'Full-time study', 'On campus', 'Other costs', 'A$44,000'), LINE, 'Other costs'],
  [null, 'a year heading above says 2026', p('2026 fees', A, 'Indicative 2027'), LINE], [null, 'named line, then another year', p(A, 'Indicative 2027', 'Published in 2026'), LINE],
]
let bad = 0
for (const [want, name, html, line, end] of HAND) { const got = read(html, line, FEE[0], end); if (got !== want) bad++; console.log(got === want ? 'ok   ' : 'WRONG', name, '->', got ?? 'held') }
// generated pages: truth is the amount whose year is 2027 on that page; null when the page gives none
const f = (n) => pick(['A$', '$', 'AUD $']) + n.toLocaleString('en-AU') + pick(['', '', '.00']), N = ['Full-time study', 'On campus', 'Fees are reviewed each year', 'Shown in Australian dollars'], Y = (y) => pick(['Indicative ', 'Indicative annual fee ', 'Indicative fee for ']) + y
const NOTE = ['Fees for 2027 will be published later', 'Indicative 2027 fees are not yet available', '2027 fees to be confirmed', 'Apply now for 2027', 'Intake: February 2027']
const L = {
  yearUnder: (a, b) => [[`Annual fee ${f(b)}`, ...(R(2) ? [pick(N)] : []), Y(2027), pick(N)], b], oldYearUnder: (a) => [[`Annual fee ${f(a)}`, Y(2026), pick(NOTE)], null], noteUnder: (a) => [[`Annual fee ${f(a)}`, ...(R(2) ? [pick(N)] : []), pick(NOTE), pick(N)], null],
  amountFirstPairs: (a, b) => [[`Annual fee ${f(a)}`, Y(2026), `Annual fee ${f(b)}`, Y(2027)], b], yearFirstPairs: (a, b) => [[Y(2026), `Annual fee ${f(a)}`, Y(2027), `Annual fee ${f(b)}`], b], pairsWithNotes: (a, b) => [[`Annual fee ${f(a)}`, pick(N), Y(2026), pick(N), `Annual fee ${f(b)}`, pick(N), Y(2027)], b],
  undatedThenHeaded: (a, b) => [[`Annual fee ${f(a)}`, ...(R(2) ? [pick(N)] : []), Y(2027), ...(R(2) ? [pick(N)] : []), `Annual fee ${f(b)}`], b], twoBare: (a, b) => [['Annual fee', f(a), f(b), Y(2027)], null], noteThenLine: (a) => [[`Annual fee ${f(a)}`, pick(NOTE.slice(0, 3)), Y(2027)], null], far: (a) => [[`Annual fee ${f(a)}`, pick(N), pick(N), pick(N), Y(2027)], null],
  headedFar: (a, b) => [[`Annual fee ${f(a)}`, Y(2027), pick(N), pick(N), ...(R(2) ? [pick(N)] : []), `Annual fee ${f(b)}`], b],
}
const T = {}
for (const [name, make] of Object.entries(L)) { const r = T[name] = { right: 0, held: 0, wrong: 0, 'right without setting': 0 }
  for (let i = 0; i < 2000; i++) { const a = 20000 + R(200) * 100, b = a + 100 + R(60) * 100, [lines, truth] = make(a, b), html = P(lines.map((s) => `<p>${s}</p>`).join('')), fee = pick(FEE), got = read(html, LINE, fee); r[got === null ? 'held' : got === truth ? 'right' : 'wrong']++; if (read(html, null, fee) === truth && truth !== null) r['right without setting']++ } }
console.table(T); console.log(bad, 'hand cases wrong; generated wrong:', Object.values(T).reduce((s, r) => s + r.wrong, 0))
