import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
let s = 7; const R = (n) => (s = (s * 1103515245 + 12345) % 2147483648) % n, pick = (a) => a[R(a.length)]
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const fmt = (v, c) => c + (v / 1000 | 0) + ',' + String(v % 1000).padStart(3, '0')
const amtPat = ['A?\\$\\s?([0-9][0-9,]+)', 'A?\\$?\\s?([0-9]{2},[0-9]{3})', 'A?\\$\\s?(?<amount>[0-9][0-9,]+)']
const pats = (a) => { const y = a.includes('?<amount>') ? '(?<year>{year})' : '{year}'; return [`International[\\s\\S]{0,200}?${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,200}${y}[\\s\\S]{0,80}?${a}`, `${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,200}?${a}[\\s\\S]{0,80}?${y}`, `${a}[\\s\\S]{0,30}?${y}`, `${y}[^$]{0,60}\\$[0-9,]+\\s+${a}`] }
const layouts = {
  columns: (ys, v, c) => `<table><tr><th>International fee</th>${ys.map((y) => `<th>${y}</th>`).join('')}</tr><tr><td>Annual</td>${ys.map((y) => `<td>${fmt(v[y], c)}</td>`).join('')}</tr></table>`,
  columnsNoted: (ys, v, c) => `<table><tr><th>International fee</th>${ys.map((y) => `<th>${y} fee</th>`).join('')}</tr><tr><td>Annual</td>${ys.map((y) => `<td>${fmt(v[y], c)} per year</td>`).join('')}</tr></table>`,
  rows: (ys, v, c) => `<table><tr><th>Year</th><th>International fee</th></tr>${ys.map((y) => `<tr><td>${y}</td><td>${fmt(v[y], c)}</td></tr>`).join('')}</table>`,
  rowsAfter: (ys, v, c) => `<table><tr><th>International fee</th><th>Year</th></tr>${ys.map((y) => `<tr><td>${fmt(v[y], c)}</td><td>${y}</td></tr>`).join('')}</table>`,
  list: (ys, v, c) => `<ul>${ys.map((y) => `<li>${y} International fee: ${fmt(v[y], c)}</li>`).join('')}</ul>`,
  after: (ys, v, c) => `<p>International fees ${ys.map((y) => `${fmt(v[y], c)} (${y})`).join(', ')}</p>`,
  afterFor: (ys, v, c) => `<p>International fees ${ys.map((y) => `${fmt(v[y], c)} for ${y}`).join('; ')}</p>`,
}
const tally = {}, ex = {}
for (let i = 0; i < 20000; i++) {
  const base = pick([[2026, 2027], [2025, 2026, 2027], [2026, 2027, 2028], [2027, 2028]]), ys = R(3) ? base : [...base].reverse(), c = pick(['A$', '$', 'AUD ']), v = {}
  ys.forEach((y, k) => { v[y] = 30000 + y % 100 * 100 + R(90) * 10 + k })
  const L = pick(Object.keys(layouts)), a = pick(amtPat), pi = R(6), fee = pats(a)[pi], raw = P(layouts[L](ys, v, c)), m = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee } }
  let r; try { r = od.readFields(od.prepareText(raw), m, 2027, null, raw) } catch (e) { r = { fee: null, err: String(e) } }
  const got = r.fee?.amount ?? null, k = got === null ? 'none' : got === v[2027] ? 'right' : 'WRONG'
  ;(tally[L] ??= { right: 0, none: 0, WRONG: 0 })[k]++
  if (k === 'WRONG') { const key = `${L} p${pi} ${ys.join('/')}`; (ex[key] ??= { n: 0, q: r.fee.quote, got }).n++ }
}
console.table(tally); console.log(Object.entries(ex).sort((a, b) => b[1].n - a[1].n).slice(0, 14).map(([k, x]) => `${k} x${x.n} got ${x.got}: ${x.q}`).join('\n'))
