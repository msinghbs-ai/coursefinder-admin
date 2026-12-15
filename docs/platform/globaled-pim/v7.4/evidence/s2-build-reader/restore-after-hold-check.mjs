// S2-Build-Reader, 16 Dec 2026. What configuration can and cannot restore once ondemand-year-below.patch is in. Synthetic text, invented patterns. Run: node restore-after-hold-check.mjs <checkout>
import { pathToFileURL } from 'node:url'
const d = process.argv[2] + '/supabase/functions/coverage-sweep/', od = await import(pathToFileURL(d + 'ondemand.ts').href), { feeChecks } = await import(pathToFileURL(d + 'd74-proof.ts').href)
const P = (b) => `<html><body><h1>Synthetic course guide</h1><p>International students</p>${b}</body></html>`
const A = 'International[\\s\\S]{0,120}?A\\$\\s?([0-9,]+)'
const PAT = { 'year in the match': A + '[\\s\\S]{0,60}?{year}', 'same line only': A + '[^\\n]{0,60}?{year}', 'year in a lookahead': A + '(?=[\\s\\S]{0,60}?{year})' }
const PAGES = { 'good: "Indicative 2027" on the next line': P('<p>Annual fee A$42,000</p><p>Indicative 2027</p>'), 'good: same line': P('<p>Annual fee A$42,000 (indicative, 2027)</p>'), 'bad: notice "2027 fees will be published later"': P('<p>Annual fee A$31,600</p><p>Fees for 2027 will be published later</p>') }
const snap = (src, dis) => ({ fees: { year_sources: src, allowed_periods: ['annual'], amount_forms: ['{whole}'], aud_rx: 'A\\$', basis_rx: 'annual', year_disclaimer_patterns: dis } })
const DIS = ['\\yfees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+yet|will\\s+be)\\y']
for (const [pn, fee] of Object.entries(PAT)) for (const [n, raw] of Object.entries(PAGES)) {
  const m = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee } }, t = od.prepareText(raw), f = od.readFields(t, m, 2027, null, raw)
  const ok = (src, dis) => { if (!f.fee) return '-'; const c = feeChecks(f, t, null, 2027, snap(src, dis)).checks; return c.target_year && !c.year_disclaimer ? 'PASS' : 'refused' }
  console.log(`${pn} | ${n} | reader ${f.fee ? f.fee.amount + ' as ' + f.fee.year : 'held ' + f.fee_status} | engine readFee ${od.readFee(t, m, 2027)?.amount ?? null} | proof, year from quote ${ok(['quote'], [])} | + disclaimer ${ok(['quote'], DIS)}`)
}
