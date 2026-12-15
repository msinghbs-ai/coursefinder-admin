// S2-Build-Reader, 15 Dec 2026: second held-out set, written after the correction in ondemand-amount-year-2.patch was finished.
// Run: node fee-year-layout-holdout-2.mjs <checkout> [seed]. Synthetic text only; loose patterns on purpose, so the counts are no live rate.
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
let z = Number(process.argv[3] ?? 101); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)]
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const row = (t, xs) => `<tr>${xs.map((x) => `<${t}>${x}</${t}>`).join('')}</tr>`, tab = (h, rs, cap = '') => `<table>${cap ? `<caption>${cap}</caption>` : ''}${row('th', h)}${rs.map((r) => row('td', r)).join('')}</table>`
const L = {
  cohortTba: (y, v, f) => tab(['Fee year', '2026', '2027'], [['International 2027 starters', f(v[2026]), 'TBA'], ['International 2026 starters', f(v[2026]), 'TBA']]),
  cohortBoth: (y, v, f) => tab(['International fee year', ...y], [['2027 intake', ...y.map((k) => f(v[k]))], ['2026 intake', ...y.map((k) => f(v[k]))]]),
  oldColumnIntakes: (y, v, f) => tab(['International fee', '2026'], [['February 2027', f(v[2026])], ['July 2027', f(v[2026])]]),
  entryHeading: (y, v, f) => `<h2>International 2027 entry</h2>` + tab(['Fees', '2026'], [['Annual', f(v[2026])]]),
  entryHeadingBoth: (y, v, f) => `<h2>International 2027 entry</h2>` + tab(['Fees', ...y], [['Annual', ...y.map((k) => f(v[k]))]]),
  periodRows: (y, v, f) => tab(['International', ...y], [['Semester 1', ...y.map((k) => f(v[k] / 2))], ['Semester 2', ...y.map((k) => f(v[k] / 2))], ['Year', ...y.map((k) => f(v[k]))]]),
  rangeColumns: (y, v, f) => tab(['International', ...y], [['Annual', ...y.map((k) => `${f(v[k])} to ${f(v[k] + 11000)}`)]]),
  fromYear: (y, v, f) => `<p>International fee ${f(v[2026])} per year, ${f(v[2027])} per year from 2027</p>`,
  untilYear: (y, v, f) => `<p>International fee ${f(v[2026])} until December 2026, then ${f(v[2027])}</p>`,
  twoTablesOneOld: (y, v, f) => tab(['Domestic', '2027'], [['Annual', f(9000)]]) + tab(['International', '2026'], [['Annual', f(v[2026])]]),
  dateRow: (y, v, f) => tab(['International', 'Starts', 'Fee'], y.map((k) => ['Semester 1', `1 March ${k}`, f(v[k])])),
  noteBetween: (y, v, f) => tab(['International', ...y], [['All figures are in Australian dollars', ...y.map(() => '')], ['Annual', ...y.map((k) => f(v[k]))]]),
}
const A = ['A?\\$\\s?([0-9][0-9,]+)', '([0-9]{2},?[0-9]{3})(?![0-9])', '(?:A?\\$|AUD )?\\s?(?<amount>[0-9]{2},[0-9]{3})']
const pats = (a) => { const y = a.includes('?<amount>') ? '(?<year>{year})' : '{year}'; return [`International[\\s\\S]{0,200}?${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,200}${y}[\\s\\S]{0,80}?${a}`, `${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,120}?${a}[\\s\\S]{0,60}?${y}`, `${a}[\\s\\S]{0,30}?${y}`, `${y}[\\s\\S]{0,80}${a}`] }
const tally = {}, ex = {}; let bad = 0
for (let i = 0; i < 24000; i++) {
  const b = pick([[2026, 2027], [2025, 2026, 2027], [2026, 2027, 2028]]), y = R(3) ? b : [...b].reverse(), c = pick(['A$', '$', 'AUD ', 'A$ ']), cents = R(6) === 0 ? '.00' : '', v = {}
  for (const k of [2025, 2026, 2027, 2028]) v[k] = 2 * (15000 + (k - 2020) * 450 + R(40) * 5 + (k % 10))
  const f = (x) => c + Math.floor(x / 1000) + ',' + String(Math.round(x) % 1000).padStart(3, '0') + cents
  const n = pick(Object.keys(L)), a = pick(A), pi = R(6), raw = P(L[n](y, v, f)), r = od.readFields(od.prepareText(raw), { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: pats(a)[pi] } }, 2027, null, raw)
  const g = r.fee?.amount ?? null, other = [2025, 2026, 2028].flatMap((k) => [v[k], v[k] / 2, v[k] + 11000]).includes(g), k = g === null ? 'none' : [v[2027], v[2027] / 2, v[2027] + 11000].includes(g) ? 'right' : other ? 'WRONG_YEAR' : 'other_figure'
  ;(tally[n] ??= { right: 0, none: 0, WRONG_YEAR: 0, other_figure: 0 })[k]++
  if (k === 'WRONG_YEAR') { bad++; (ex[`${n} p${pi} ${y.join('/')}`] ??= { n: 0, q: r.fee.quote, g }).n++ }
}
console.table(tally); console.log('wrong year:', bad); console.log(Object.entries(ex).sort((a, b) => b[1].n - a[1].n).slice(0, Number(process.argv[4] ?? 25)).map(([k, x]) => `${k} x${x.n} got ${x.g}: ${x.q}`).join('\n'))
