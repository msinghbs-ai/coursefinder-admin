// S2-Build-Reader, 15 Dec 2026: held-out layouts, written AFTER the amount-year rule was taken into #2266 at 7d270bb6f and not used to tune it.
// Run: node fee-year-layout-holdout.mjs <checkout> [seed]. Synthetic text only; loose patterns on purpose, so the counts are no live rate.
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
let z = Number(process.argv[3] ?? 101); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)]
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const row = (t, xs) => `<tr>${xs.map((x) => `<${t}>${x}</${t}>`).join('')}</tr>`, tab = (h, rs, cap = '') => `<table>${cap ? `<caption>${cap}</caption>` : ''}${row('th', h)}${rs.map((r) => row('td', r)).join('')}</table>`
const L = {
  academicYears: (y, v, f) => tab(['International fee', ...y.map((k) => `${k}/${(k + 1) % 100}`)], [['Annual', ...y.map((k) => f(v[k]))]]),
  captions: (y, v, f) => y.map((k) => tab(['International', 'Fee'], [['Annual', f(v[k])], ['Semester', f(v[k] / 2)]], `${k} fees`)).join(''),
  captionsBelow: (y, v, f) => y.map((k) => tab(['International', 'Fee'], [['Annual', f(v[k])]]) + `<p>Table: ${k} fees</p>`).join(''),
  commencing: (y, v, f) => `<p>International fee: ${y.map((k) => `commencing from 1 January ${k} ${f(v[k])}`).join('; ')}</p>`,
  beforeDate: (y, v, f) => `<p>International students starting before 31 December 2026 pay ${f(v[2026])}. From 1 January 2027 the fee is ${f(v[2027])}.</p>`,
  priorThenNow: (y, v, f) => `<p>International fee 2027: ${f(v[2027])} (2026: ${f(v[2026])})</p>`,
  nowThenPriorLine: (y, v, f) => `<p>International fee 2027</p><p>${f(v[2027])}</p><p>2026 fee was ${f(v[2026])}</p>`,
  was: (y, v, f) => `<p>International fee was ${f(v[2026])} in 2026 and rises to ${f(v[2027])} in 2027</p>`,
  risesFrom: (y, v, f) => `<p>International fee for 2027 rises from ${f(v[2026])} to ${f(v[2027])}</p>`,
  percent: (y, v, f) => `<p>International fee 2026 ${f(v[2026])}</p><p>Fees rise by up to 7% in 2027</p>`,
  indicative: (y, v, f) => `<p>The 2027 International fee is not yet set. The 2026 fee of ${f(v[2026])} is a guide.</p>`,
  guideOnly: (y, v, f) => `<h3>2027 International fees</h3><p>Not yet published. Current fee: ${f(v[2026])} (as at October 2026)</p>`,
  twoCourses: (y, v, f) => tab(['International course', ...y], [['Course A', ...y.map((k) => f(v[k]))], ['Course B', ...y.map((k) => f(v[k] + 11000))]]),
  unitsFirst: (y, v, f) => tab(['International', 'Units', ...y], [['Annual', '48', ...y.map((k) => f(v[k]))]]),
  totalColumn: (y, v, f) => tab(['International', ...y, 'Total'], [['Annual', ...y.map((k) => f(v[k])), f(y.reduce((a, k) => a + v[k], 0))]]),
  yearCell: (y, v, f) => tab(['Level', 'Year', 'International fee', 'Deposit'], y.map((k) => ['Bachelor', k, f(v[k]), f(9000)])),
  markdown: (y, v, f) => `\n| International fee | ${y.join(' | ')} |\n|---|${y.map(() => '---').join('|')}|\n| Annual | ${y.map((k) => f(v[k])).join(' | ')} |\n`,
  dl: (y, v, f) => `<dl>${y.map((k) => `<dt>International fee ${k}</dt><dd>${f(v[k])}</dd>`).join('')}</dl>`,
  spans: (y, v, f) => `<div>International fee ${y.map((k) => `<span>${k}</span><span>${f(v[k])}</span>`).join('')}</div>`,
  stackedCards: (y, v, f) => y.map((k) => `<div><div>${f(v[k])}</div><div>International fee</div><div>${k}</div></div>`).join(''),
  nav: (y, v, f) => `<p>View 2026 fees</p><p>International fee 2027</p><p>${f(v[2027])}</p><p>View 2028 fees</p>`,
  updated: (y, v, f) => `<p>International fee 2027 (updated August 2026): ${f(v[2027])}</p>`,
}
const A = ['A?\\$\\s?([0-9][0-9,]+)', '([0-9]{2},?[0-9]{3})(?![0-9])', '(?:A?\\$|AUD )?\\s?(?<amount>[0-9]{2},[0-9]{3})']
const pats = (a) => { const y = a.includes('?<amount>') ? '(?<year>{year})' : '{year}'; return [`International[\\s\\S]{0,200}?${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,200}${y}[\\s\\S]{0,80}?${a}`, `${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,120}?${a}[\\s\\S]{0,60}?${y}`, `${a}[\\s\\S]{0,30}?${y}`, `${y}[\\s\\S]{0,80}${a}`] }
const tally = {}, ex = {}; let bad = 0
for (let i = 0; i < 44000; i++) {
  const b = pick([[2026, 2027], [2025, 2026, 2027], [2026, 2027, 2028]]), y = R(3) ? b : [...b].reverse(), c = pick(['A$', '$', 'AUD ', 'A$ ']), cents = R(6) === 0 ? '.00' : '', v = {}
  for (const k of [2025, 2026, 2027, 2028]) v[k] = 2 * (15000 + (k - 2020) * 450 + R(40) * 5 + (k % 10))
  const f = (x) => c + Math.floor(x / 1000) + ',' + String(Math.round(x) % 1000).padStart(3, '0') + cents
  const n = pick(Object.keys(L)), a = pick(A), pi = R(6), raw = P(L[n](y, v, f)), r = od.readFields(od.prepareText(raw), { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: pats(a)[pi] } }, 2027, null, raw)
  const g = r.fee?.amount ?? null, other = [2025, 2026, 2028].flatMap((k) => [v[k], v[k] / 2, v[k] + 11000]).includes(g), k = g === null ? 'none' : [v[2027], v[2027] / 2, v[2027] + 11000].includes(g) ? 'right' : other ? 'WRONG_YEAR' : 'other_figure'
  ;(tally[n] ??= { right: 0, none: 0, WRONG_YEAR: 0, other_figure: 0 })[k]++
  if (k === 'WRONG_YEAR') { bad++; (ex[`${n} p${pi} ${y.join('/')}`] ??= { n: 0, q: r.fee.quote, g }).n++ }
}
console.table(tally); console.log('wrong year:', bad); console.log(Object.entries(ex).sort((a, b) => b[1].n - a[1].n).slice(0, Number(process.argv[4] ?? 25)).map(([k, x]) => `${k} x${x.n} got ${x.g}: ${x.q}`).join('\n'))
