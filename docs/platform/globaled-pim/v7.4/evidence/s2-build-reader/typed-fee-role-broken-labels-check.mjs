// S2-Build-Reader, 16 Dec 2026. Generated pages for the fee-purpose check in typed-candidates.ts (Pilot #2267). Synthetic text and invented patterns only.
// A loose fee pattern is used on purpose, so the reader returns deposits and domestic prices. Run: node typed-fee-role-check.mjs <checkout> [seed]
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const d = pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/').href, od = await import(d + 'ondemand.ts'), tc = await import(d + 'typed-candidates.ts')
let z = Number(process.argv[3] ?? 701); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)], mix = (a) => a.map((x) => [rnd(), x]).sort((p, q) => p[0] - q[0]).map((x) => x[1])
const RULES = { audience_patterns: ['international=international', 'domestic=domestic|commonwealth supported'], fee_role_patterns: ['tuition=international|tuition', 'domestic=domestic|commonwealth supported', 'deposit=deposits?', 'other=amenities|health cover|application fee'], currency_patterns: ['AUD=A[$]|AUD'], date_role_patterns: ['commencement=starts?'] }
const CTX = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a'.repeat(64), evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: 2027 }
const M = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: '(?:International students|\\n)[\\s\\S]{0,160}?A\\$\\s?([0-9,]+)[\\s\\S]{0,60}?{year}' } }, M2 = { ...M, patterns: { fee: '{year}[\\s\\S]{0,160}?A\\$\\s?([0-9,]+)' } }
const row = (t, c) => `<tr>${c.map((x) => `<${t}>${x}</${t}>`).join('')}</tr>`, tab = (h, rs) => `<table>${row('th', h)}${rs.map((r) => row('td', r)).join('')}</table>`, p = (s) => `<p>${s}</p>`
const W = { i: () => pick(['International', 'International fee', 'International tuition', 'Tuition fee (international)']), d: () => pick(['Domestic', 'Domestic full fee', 'Commonwealth supported']), k: () => pick(['Deposit', 'Deposit payable', 'Minimum deposit']), o: () => pick(['Student amenities', 'Health cover', 'Application fee']) }
const L = {
  lines: (v) => mix(['i', 'd', 'k', 'o']).map((x) => p(`${W[x]()} 2027: ${v[x]}`)).join(''), headings: (v) => mix(['i', 'd', 'k']).map((x) => `<h3>${W[x]()}</h3>` + p(`2027: ${v[x]}`)).join(''),
  roleColumns: (v) => { const c = mix(['i', 'd', 'k']); return tab(['Year', ...c.map((x) => W[x]())], [['2027', ...c.map((x) => v[x])]]) }, yearColumns: (v) => tab(['Fee', '2026', '2027'], mix(['i', 'd', 'k']).map((x) => [W[x](), v.old, v[x]])),
  oneLine: (v) => p('2027 ' + mix(['i', 'd', 'k']).map((x) => `${W[x]()} ${v[x]}`).join(pick([', ', '; ', ' ']))), amountFirst: (v) => p('2027 ' + mix(['i', 'd', 'k']).map((x) => `${v[x]} ${W[x]()}`).join(pick([', ', '; ']))),
  labelUnder: (v) => mix(['i', 'd', 'k']).map((x) => p(v[x]) + p(`${W[x]()} 2027`)).join(''), cells: (v) => mix(['i', 'd', 'k']).map((x) => `<div>${W[x]()}</div><div>2027</div><div>${v[x]}</div>`).join(''), unnamed: (v) => p(`2027: ${v.k}`) + p(`${W.i()} 2027: ${v.i}`),
}
// the words are configuration: a bare "international" also matches a page's opening line ("International students"), so an amount with no label under it passes
const LOOSE = RULES.fee_role_patterns, NAMED = ['tuition=tuition|international (?:fee|tuition)', ...LOOSE.slice(1)]
for (const [set, list] of [['tuition = "international" or "tuition"', LOOSE], ['tuition = "tuition" or "international fee"', NAMED]]) {
RULES.fee_role_patterns = list; console.log(set)
const brk = (h) => h.replace(/>([^<>]*[A-Za-z] [A-Za-z][^<>]*)</g, (m, t) => R(2) ? m : '>' + (() => { const at = [...t.matchAll(/(?<=[A-Za-z]) (?=[A-Za-z])/g)].map((x) => x.index).filter((k) => !/[0-9] *$/.test(t.slice(0, k).replace(/[A-Za-z]+$/, ''))); if (!at.length) return t; const k = at[R(at.length)]; return t.slice(0, k) + '<br>' + t.slice(k + 1) })() + '<')
const T = {}; let bad = 0
for (const [name, make] of Object.entries(L)) { const r = T[name] = { 'tuition candidate': 0, 'tuition held': 0, 'other held': 0, 'other as candidate': 0, 'not read': 0 }
  for (let i = 0; i < 3000; i++) {
    const a = 20000 + R(200) * 100, n = { i: a, d: a - 4000 - R(50) * 100, k: 5000 + R(40) * 100, o: 1100 + R(90), old: a - 300 }, v = Object.fromEntries(Object.entries(n).map(([k, x]) => [k, 'A$' + x.toLocaleString('en-AU')]))
    const raw = brk(`<html><body><h1>Synthetic Course</h1><p>International students</p>${make(v)}</body></html>`), text = od.prepareText(raw), m = R(2) ? M : M2, c = tc.typedCandidates(od.readFields(text, m, 2027, null, raw), m, CTX, RULES, { text, raw }).find((x) => x.field === 'fees' && x.value.amount)
    const ok = c && Number(c.value.amount) === n.i; r[!c ? 'not read' : c.disposition === 'candidate' ? (ok ? 'tuition candidate' : 'other as candidate') : ok ? 'tuition held' : 'other held']++
    if (c && !ok && c.disposition === 'candidate' && ++bad && process.argv[4]) console.log(name, c.value.amount, JSON.stringify(text.slice(40, 330)))
  } }
console.table(T); console.log('deposit, domestic or other amount offered as a candidate:', bad)
}
