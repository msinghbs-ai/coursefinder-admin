// S2-Fee, 16 Dec 2026 07:3x: typed fee rule lists v2 (Macquarie corrected after S2-Build-Reader's mq-attack.mjs; Sydney and ANU drafts). SYNTHETIC pages only;
// no stored page is copied. Run: node --experimental-strip-types <this> <checkout with typed-direct-proof-v2.patch>
import { pathToFileURL } from 'node:url'
const dir = pathToFileURL(process.argv[2] + '/supabase/functions/coverage-sweep/').href, od = await import(dir + 'ondemand.ts'), tc = await import(dir + 'typed-candidates.ts')
const AUD = ['AUD=\\yAUD|\\yA[$]']
const DOMESTIC = 'domestic=domestic|commonwealth[- ]supported(?: places?)?|australian(?: and new zealand)? (?:citizens?|students?|residents?)|new zealand (?:citizens?|students?)|permanent residents?|local students?'
export const LISTS = {
  macquarie: {
    audience_patterns: ['international=international (?:fee[- ]paying(?: (?:students?|applicants?))?|students?|applicants?)', DOMESTIC],
    fee_role_patterns: ['tuition=estimated annual fees?|(?:annual|estimated|indicative) tuition fees?', 'total=estimated total (?:course )?fees?|total (?:course )?fees?',
      'domestic=(?:estimated annual )?student contributions?|commonwealth[- ]supported', 'levy=student services and amenities fee|ssaf', 'deposit=deposits?', 'neutral=fees?|amount|cost'],
    currency_patterns: AUD,
  },
  sydney: {  // draft: written from QA's record that 077470M's quote calls the yearly fee indicative or approximate, and S2-Calendar's "International students, 2027 entry". Label not seen.
    audience_patterns: ['international=international (?:students?|applicants?)(?:,? 20[0-9]{2} entry)?', DOMESTIC],
    fee_role_patterns: ['tuition=(?:indicative|approximate|estimated)(?: (?:annual|yearly|first[- ]year))? (?:tuition )?fees?|(?:annual|yearly) tuition fees?', 'total=(?:indicative |approximate |estimated )?total (?:course )?fees?',
      'domestic=student contributions?|commonwealth[- ]supported', 'levy=student services and amenities fee|ssaf', 'deposit=deposits?', 'neutral=fees?|amount|cost'],
    currency_patterns: AUD,
  },
  anu: {  // draft: no ANU fee label is in shared evidence. Generic tuition words only; must be tested on derived facts from the stored page before any save.
    audience_patterns: ['international=international (?:students?|applicants?|fee[- ]paying)', DOMESTIC],
    fee_role_patterns: ['tuition=(?:annual|indicative|estimated)(?: (?:annual|indicative))? (?:tuition )?fees?', 'total=(?:indicative |estimated )?total (?:course |program )?fees?',
      'domestic=student contributions?|commonwealth[- ]supported', 'levy=student services and amenities fee|ssaf', 'deposit=deposits?', 'neutral=fees?|amount|cost'],
    currency_patterns: AUD,
  },
}
const Y = 2027, C = { provider_id: 'p', course_id: 'c', evidence_id: 'e', source_sha256: 'a'.repeat(64), evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: Y }
const M = { page_view: { marker: 'International' }, fee: { period: 'annual' } }
const run = (rules, html, amount, quote, over = {}) => tc.typedCandidates({ international_view: true, intakes: [], fee_status: 'read', fee: { amount, quote, year: Y, year_basis: 'heading', year_quote: `Fees ${Y}`, period: 'annual', ...over } }, M, C, rules, { text: od.prepareText(html), raw: html })[0]
const pg = (b, title = 'Master of Synthetic Studies') => `<html><body><h1>${title}</h1><h2>Fees ${Y}</h2>${b}</body></html>`
const out = (r) => r.proof?.direct ? 'DIRECT' : r.disposition === 'candidate' ? 'REPORT' : 'HELD:' + r.holds.join('+')
// [list, name, html, amount, quote, want: DIRECT | REPORT | HELD (any hold) | HELD:<exact holds>]
const mq = (l) => `<h3>International Fee-paying</h3><p>Estimated annual fee ${l}</p>`, DOM = '<p>Domestic Commonwealth supported</p><p>Estimated annual student contribution AUD $9,100</p>'
const T = [
  ['macquarie', 'P1 label as a heading', pg(DOM + mq('AUD $43,300')), 43300, 'Estimated annual fee AUD $43,300', 'DIRECT'],
  ['macquarie', 'P2 label and amount on one line', pg('<p>International Fee-paying Estimated annual fee AUD $43,300</p>'), 43300, 'International Fee-paying Estimated annual fee AUD $43,300', 'DIRECT'],
  ['macquarie', 'P3 plain label line above (report only)', pg(DOM + '<p>International Fee-paying</p><p>Estimated annual fee AUD $43,300</p>'), 43300, 'Estimated annual fee AUD $43,300', 'REPORT'],
  ['macquarie', 'P4 "Australian dollars" printed on the international line', pg('<p>International Fee-paying Estimated annual fee AUD $43,300 (Australian dollars)</p>'), 43300, 'International Fee-paying Estimated annual fee AUD $43,300', 'DIRECT'],
  ['macquarie', 'P5 title "Master of International Business", label as heading', pg(mq('AUD $43,300'), 'Master of International Business'), 43300, 'Estimated annual fee AUD $43,300', 'DIRECT'],
  ['macquarie', 'N1 domestic contribution', pg(DOM + mq('AUD $43,300')), 9100, 'Estimated annual student contribution AUD $9,100', 'HELD'],
  ['macquarie', 'N2 domestic full-fee price, same words', pg('<h3>Domestic Full fee-paying</h3><p>Estimated annual fee AUD $38,000</p>'), 38000, 'Estimated annual fee AUD $38,000', 'HELD'],
  ['macquarie', 'N3 "Australian and New Zealand students" heading', pg('<h3>Australian and New Zealand students</h3><p>Estimated annual fee AUD $38,000</p>', 'Master of International Relations'), 38000, 'Estimated annual fee AUD $38,000', 'HELD'],
  ['macquarie', 'N4 no audience on the page, title "Master of International Relations"', pg('<p>Estimated annual fee AUD $38,000</p>', 'Master of International Relations'), 38000, 'Estimated annual fee AUD $38,000', 'REPORT'],
  ['macquarie', 'N5 heading "International rankings" over a price', pg('<h3>International rankings</h3><p>Estimated annual fee AUD $38,000</p>'), 38000, 'Estimated annual fee AUD $38,000', 'REPORT'],
  ['macquarie', 'N6 total fee', pg('<h3>International Fee-paying</h3><p>Estimated total fee AUD $86,600</p><p>Estimated annual fee AUD $43,300</p>'), 86600, 'Estimated total fee AUD $86,600', 'HELD:fee_role_total'],
  ['macquarie', 'N7 amenities fee', pg(mq('AUD $43,300') + '<p>Student services and amenities fee AUD $366</p>'), 366, 'Student services and amenities fee AUD $366', 'HELD:fee_role_levy'],
  ['macquarie', 'N8 deposit', pg('<h3>International Fee-paying</h3><p>Deposit AUD $10,000</p>'), 10000, 'Deposit AUD $10,000', 'HELD:fee_role_deposit'],
  ['macquarie', 'N9 CA$', pg(mq('CA$29,000')), 29000, 'Estimated annual fee CA$29,000', 'HELD:currency_unproved'],
  ['macquarie', 'N10 USA$', pg(mq('USA$29,000')), 29000, 'Estimated annual fee USA$29,000', 'HELD:currency_unproved'],
  ['macquarie', 'N11 quote without currency', pg(mq('AUD $43,300')), 43300, '$43,300', 'HELD:currency_unproved'],
  ['macquarie', 'N12 2026 amount', pg(mq('AUD $43,300')), 43300, 'Estimated annual fee AUD $43,300', 'HELD:observed_year_not_target', { year: 2026, year_quote: 'Fees 2026' }],
  ['sydney', 'S1 international heading, indicative annual fee', pg('<h3>International students, 2027 entry</h3><p>Indicative annual fee A$60,800</p>'), 60800, 'Indicative annual fee A$60,800', 'DIRECT'],
  ['sydney', 'S2 approximate yearly fee on its own line with audience', pg('<p>International students: approximate yearly fee A$60,800</p>'), 60800, 'International students: approximate yearly fee A$60,800', 'DIRECT'],
  ['sydney', 'S3 domestic CSP under its own heading', pg('<h3>Domestic students</h3><p>Commonwealth supported student contribution A$16,992</p><h3>International students, 2027 entry</h3><p>Indicative annual fee A$60,800</p>'), 16992, 'Commonwealth supported student contribution A$16,992', 'HELD'],
  ['sydney', 'S4 indicative total course fee', pg('<h3>International students, 2027 entry</h3><p>Indicative total course fee A$121,600</p>'), 121600, 'Indicative total course fee A$121,600', 'HELD:fee_role_total'],
  ['anu', 'A1 international heading, indicative annual fee', pg('<h3>International students</h3><p>Annual indicative fee A$52,000</p>'), 52000, 'Annual indicative fee A$52,000', 'DIRECT'],
  ['anu', 'A2 domestic heading over the same words', pg('<h3>Domestic students</h3><p>Annual indicative fee A$41,000</p>'), 41000, 'Annual indicative fee A$41,000', 'HELD'],
]
let ok = 0
for (const [list, name, html, amount, quote, want, over] of T) {
  const got = out(run(LISTS[list], html, amount, quote, over)), pass = want === 'HELD' ? got.startsWith('HELD:') : got === want
  ok += pass; console.log(`${pass ? 'PASS' : 'FAIL'} | ${list} | ${name} | got ${got} | want ${want}`)
}
console.log(`${ok}/${T.length}`); process.exitCode = ok === T.length ? 0 : 1
