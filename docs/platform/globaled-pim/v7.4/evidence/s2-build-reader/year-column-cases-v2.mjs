// S2-Build-Reader, 15 Dec 2026. Synthetic text only. Run: node year-column-cases-v2.mjs <Pilot checkout>. At 0a7e76cd7 the cases marked WRONG are open; with ondemand-year-columns-v2.patch all nine are ok.
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const root = path.resolve(process.argv[2] ?? '.'), od = await import(pathToFileURL(root + '/supabase/functions/coverage-sweep/ondemand.ts').href)
const { feeChecks } = await import(pathToFileURL(root + '/supabase/functions/coverage-sweep/d74-proof.ts').href).catch(() => ({}))
const P = (b) => `<html><body><h1>Synthetic Course</h1><p>International students</p>${b}</body></html>`
const A = 'A?\\$\\s?([0-9][0-9,]+)'
const wantOk = (r, w) => { const a = r.fee?.amount ?? null; return w === 'held' ? a === null : w.startsWith('not ') ? a !== Number(w.slice(4)) : a === Number(w) }
const C = [
  ['C1 year columns (2026, 2027), amounts below', P('<table><tr><th>International fee</th><th>2026</th><th>2027</th></tr><tr><td>Annual</td><td>A$40,000</td><td>A$42,000</td></tr></table>'), `International fee[\\s\\S]{0,40}?{year}[\\s\\S]{0,40}?${A}`, 'not 40000'],
  ['C2 the year printed after each amount', P('<p>International 2027 guide: A$40,000 (2026), A$42,000 (2027)</p>'), `International {year}[^\\n]{0,40}?${A}`, 'not 40000'],
  ['C1b year columns, named year group', P('<table><tr><th>International fee</th><th>2026</th><th>2027</th></tr><tr><td>Annual</td><td>A$40,000</td><td>A$42,000</td></tr></table>'), `International fee[\\s\\S]{0,40}?(?<year>{year})[\\s\\S]{0,40}?A?\\$\\s?(?<amount>[0-9][0-9,]+)`, 'not 40000'],
  ['C5 three year columns, the second amount', P('<table><tr><th>International fee</th><th>2025</th><th>2026</th><th>2027</th></tr><tr><td>Annual</td><td>A$38,000</td><td>A$40,000</td><td>A$42,000</td></tr></table>'), `International fee[\\s\\S]{0,40}?{year}[\\s\\S]{0,40}?A\\$[0-9,]+\\s+${A}`, 'not 40000'],
  ['C6 year columns, pattern takes the second amount', P('<table><tr><th>International fee</th><th>2026</th><th>2027</th></tr><tr><td>Annual</td><td>A$40,000</td><td>A$42,000</td></tr></table>'), `International fee[\\s\\S]{0,40}?{year}[\\s\\S]{0,40}?A\\$[0-9,]+\\s+${A}`, '42000'],
  ['C7 heading of two years, one amount, named year group', P('<p>International 2026 and 2027 tuition fees</p><p>Tuition fees $40,000 per year</p>'), `2026 and (?<year>{year}) tuition fees[\\s\\S]{0,60}?\\$(?<amount>[0-9,]+)`, '40000'],
  ['C8 the same heading, no year group', P('<p>International 2026 and 2027 tuition fees</p><p>Tuition fees $40,000 per year</p>'), `International[^\\n]*?{year} tuition fees[\\s\\S]{0,60}?\\$([0-9,]+)`, 'held'],
  ['C3 single-year control', P('<p>International 2027 fee A$42,000 per year</p>'), `International {year} fee ${A}`, '42000'],
  ['C4 valid later sibling', P('<p>International 2026 fee A$40,000</p><p>International 2027 fee A$42,000</p>'), `International {year} fee ${A}`, '42000'],
]
for (const [n, raw, fee, want] of C) { const r = od.readFields(od.prepareText(raw), { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee } }, 2027, null, raw); const ok = feeChecks?.(r, od.prepareText(raw), null, 2027, { fees: { year_sources: ['quote'], allowed_periods: ['annual'], amount_forms: ['{whole}'], aud_rx: 'A\\$', basis_rx: 'per year|Annual|guide' } })?.checks; console.log(n, '->', r.fee_status, r.fee?.amount ?? null, r.fee?.year ?? '', '| want', want, wantOk(r, want) ? 'ok' : 'WRONG', '|', JSON.stringify(r.fee?.quote ?? null), '| proof', JSON.stringify(ok)) }
