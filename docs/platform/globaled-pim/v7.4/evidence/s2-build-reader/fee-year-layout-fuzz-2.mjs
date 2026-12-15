// second layout set, written after the rule, with a better random source and a per-layout loss count against "no year rule"
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href)
let z = Number(process.argv[3] ?? 11); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)]
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const f = (v, c) => c + Math.floor(v / 1000) + ',' + String(v % 1000).padStart(3, '0')
const T = (h, rows) => `<table><tr>${h.map((x) => `<th>${x}</th>`).join('')}</tr>${rows.map((r) => `<tr>${r.map((x) => `<td>${x}</td>`).join('')}</tr>`).join('')}</table>`
const L = {
  gapCell: (y, v, c) => T(['International fee', ...y], [['Annual', ...y.map((k) => k === Math.max(...y) ? 'TBA' : f(v[k], c))]]),
  gapNoted: (y, v, c) => T(['International fee', ...y.map((k) => k + ' fee')], [['Annual', ...y.map((k) => k === Math.max(...y) ? 'TBA' : f(v[k], c))]]),
  manyRows: (y, v, c) => T(['International fee', ...y], [['Semester', ...y.map((k) => f(Math.floor(v[k] / 2), c))], ['Annual', ...y.map((k) => f(v[k], c))]]),
  twoHeads: (y, v, c) => T(['', ...y.map(() => 'International')], [['Year', ...y], ['Annual fee', ...y.map((k) => f(v[k], c))]]),
  audiences: (y, v, c) => T(['Fee', ...y.map((k) => 'Domestic ' + k), ...y.map((k) => 'International ' + k)], [['Annual', ...y.map((k) => f(v[k] - 20000, c)), ...y.map((k) => f(v[k], c))]]),
  divCells: (y, v, c) => `<div>International fee</div>${y.map((k) => `<div>${k}</div>`).join('')}<div>Annual</div>${y.map((k) => `<div>${f(v[k], c)}</div>`).join('')}`,
  blocks: (y, v, c) => y.map((k) => `<h3>${k} International fee</h3><p>Annual ${f(v[k], c)} per year</p>`).join(''),
  blocksAfter: (y, v, c) => y.map((k) => `<p>International fee ${f(v[k], c)}</p><p>Applies to ${k} entry</p>`).join(''),
  sentence: (y, v, c) => `<p>${y.map((k) => `The ${k} International fee is ${f(v[k], c)}.`).join(' ')}</p>`,
  sentence2: (y, v, c) => `<p>International fee: ${y.map((k) => `${f(v[k], c)} in ${k}`).join(' and ')}.</p>`,
  footnote: (y, v, c) => `<p>2027 International fee ${f(v[2027], c)} per year</p><p>Fees were last updated in 2026.</p>`,
  single: (y, v, c) => `<p>International fee 2027: ${f(v[2027], c)} per year</p>`,
  deposit: (y, v, c) => `<p>International fee 2027: ${f(v[2027], c)} per year, deposit $5,000</p>`,
}
const A = ['A?\\$\\s?([0-9][0-9,]+)', '([0-9]{2},[0-9]{3})', '(?:A?\\$|AUD )?\\s?(?<amount>[0-9]{2},[0-9]{3})']
const pats = (a) => { const y = a.includes('?<amount>') ? '(?<year>{year})' : '{year}'; return [`International[\\s\\S]{0,200}?${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,200}${y}[\\s\\S]{0,80}?${a}`, `${y}[\\s\\S]{0,80}?${a}`, `International[\\s\\S]{0,120}?${a}[\\s\\S]{0,60}?${y}`, `${a}[\\s\\S]{0,30}?${y}`, `${y}[\\s\\S]{0,80}${a}`] }
const tally = {}, ex = {}
for (let i = 0; i < 26000; i++) {
  const b = pick([[2026, 2027], [2025, 2026, 2027], [2026, 2027, 2028], [2027, 2028]]), y = R(3) ? b : [...b].reverse(), c = pick(['A$', '$', 'AUD ', 'A$ ']), v = {}; y.forEach((k, j) => { v[k] = 30000 + (k - 2020) * 900 + R(80) * 10 + j })
  const n = pick(Object.keys(L)), a = pick(A), pi = R(6), fee = pats(a)[pi], raw = P(L[n](y, v, c)); const r = od.readFields(od.prepareText(raw), { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee } }, 2027, null, raw)
  const g = r.fee?.amount ?? null, okv = [v[2027], Math.floor(v[2027] / 2), v[2027] - 20000], k = g === null ? 'none' : okv.includes(g) && !(n.startsWith('gap') && Math.max(...y) === 2027) ? 'right' : g === 5000 ? 'deposit' : 'WRONG'
  ;(tally[n] ??= { right: 0, none: 0, WRONG: 0 })[k] = (tally[n][k] ?? 0) + 1
  if (k === 'WRONG') (ex[`${n} p${pi} ${y.join('/')} ${a.includes('?<a') ? 'named' : ''}`] ??= { n: 0, q: r.fee.quote, g }).n++
}
console.table(tally); console.log(Object.entries(ex).sort((a, b) => b[1].n - a[1].n).slice(0, 16).map(([k, x]) => `${k} x${x.n} got ${x.g}: ${x.q}`).join('\n'))
