// S2-Build-Reader, 16 Dec 2026: third held-out set, written 16 Dec 2026 after #2266 183a7af81 and not used to tune it.
// Run: node fee-year-layout-holdout-3.mjs <checkout> [seed]. Synthetic text only; loose patterns on purpose, so the counts are no live rate.
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
let z = Number(process.argv[3] ?? 101); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)]
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const row = (t, xs) => `<tr>${xs.map((x) => `<${t}>${x}</${t}>`).join('')}</tr>`, tab = (h, rs, cap = '') => `<table>${cap ? `<caption>${cap}</caption>` : ''}${row('th', h)}${rs.map((r) => row('td', r)).join('')}</table>`
const L = {
  noteRows: (y, v, f) => tab(['International fee', '2026'], [['Fees are reviewed each year', ''], ['Prices shown in dollars', ''], ['2027 commencing', f(v[2026])]]),
  transposedNote: (y, v, f) => tab(['Year', 'International fee', 'Notes'], y.map((k) => [k, f(v[k]), k === 2026 ? 'Increases in 2027' : 'Indicative'])),
  headingPerCohort: (y, v, f) => `<h3>International students commencing 2027</h3><p>2026 rate applies: ${f(v[2026])}</p>`,
  twoCols2Head: (y, v, f) => `<table><tr><th>International</th><th colspan="${y.length}">Tuition fee</th></tr>${row('th', ['', ...y])}${row('td', ['Full year', ...y.map((k) => f(v[k]))])}</table>`,
  perUnit: (y, v, f) => tab(['International', ...y], [['Per unit', ...y.map((k) => f(v[k] / 2))], ['2027 intake, full year', ...y.map((k) => f(v[k]))]]),
  lastYearFirst: (y, v, f) => `<p>International students paid ${f(v[2026])} last year. The fee is ${f(v[2027])} for 2027.</p>`,
  dashColumn: (y, v, f) => tab(['International fee', '2026', '2027'], [['Full year', f(v[2026]), '-'], ['Half year', f(v[2026] / 2), '-']]),
  cardGrid: (y, v, f) => y.map((k) => `<div>International ${k}</div><div>Full year</div><div>${f(v[k])}</div>`).join(''),
  cohortOldNew: (y, v, f) => `<p>International continuing students (commenced 2026): ${f(v[2026])}</p><p>International new students (commencing 2027): ${f(v[2027])}</p>`,
  fyColumns: (y, v, f) => tab(['International fee', ...y.map((k) => `Calendar year ${k}`)], [['Course', ...y.map((k) => f(v[k]))]]),
  captionTwo: (y, v, f) => tab(['International', 'Fee'], [['Full year', f(v[2026])]], '2026 fees (2027 fees available soon)'),
  footYear: (y, v, f) => tab(['International', 'Fee'], [['Full year', f(v[2026])]]) + '<p>Fees for 2027 will be published later</p>',
  headYear: (y, v, f) => '<p>2027 fees will be published later</p>' + tab(['International', 'Fee 2026'], [['Full year', f(v[2026])]]),
  plain2027: (y, v, f) => tab(['International', 'Fee 2027'], [['Full year', f(v[2027])], ['Half year', f(v[2027] / 2)]]),
}
const A = ['A?\\$\\s?([0-9][0-9,]+)', '([0-9]{2},?[0-9]{3})(?![0-9])', '(?:A?\\$|AUD )?\\s?(?<amount>[0-9]{2},[0-9]{3})']
const pats = (a) => { const y = a.includes('?<amount>') ? '(?<year>{year})' : '{year}'; return [`International[\\s\\S]{0,200}?${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,200}${y}[\\s\\S]{0,80}?${a}`, `${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,120}?${a}[\\s\\S]{0,60}?${y}`, `${a}[\\s\\S]{0,30}?${y}`, `${y}[\\s\\S]{0,80}${a}`] }
const tally = {}, ex = {}; let bad = 0
for (let i = 0; i < 28000; i++) {
  const b = pick([[2026, 2027], [2025, 2026, 2027], [2026, 2027, 2028]]), y = R(3) ? b : [...b].reverse(), c = pick(['A$', '$', 'AUD ', 'A$ ']), cents = R(6) === 0 ? '.00' : '', v = {}
  for (const k of [2025, 2026, 2027, 2028]) v[k] = 2 * (15000 + (k - 2020) * 450 + R(40) * 5 + (k % 10))
  const f = (x) => c + Math.floor(x / 1000) + ',' + String(Math.round(x) % 1000).padStart(3, '0') + cents
  const n = pick(Object.keys(L)), a = pick(A), pi = R(6), raw = P(L[n](y, v, f)), r = od.readFields(od.prepareText(raw), { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: pats(a)[pi] } }, 2027, null, raw)
  const g = r.fee?.amount ?? null, other = [2025, 2026, 2028].flatMap((k) => [v[k], v[k] / 2, v[k] + 11000]).includes(g), k = g === null ? 'none' : [v[2027], v[2027] / 2, v[2027] + 11000].includes(g) ? 'right' : other ? 'WRONG_YEAR' : 'other_figure'
  ;(tally[n] ??= { right: 0, none: 0, WRONG_YEAR: 0, other_figure: 0 })[k]++
  if (k === 'WRONG_YEAR') { bad++; (ex[`${n} p${pi} ${y.join('/')}`] ??= { n: 0, q: r.fee.quote, g }).n++ }
}
console.table(tally); console.log('wrong year:', bad); console.log(Object.entries(ex).sort((a, b) => b[1].n - a[1].n).slice(0, Number(process.argv[4] ?? 25)).map(([k, x]) => `${k} x${x.n} got ${x.g}: ${x.q}`).join('\n'))
