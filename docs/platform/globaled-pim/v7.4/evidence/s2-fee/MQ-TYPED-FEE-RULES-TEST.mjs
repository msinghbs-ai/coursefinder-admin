// S2-Fee: proposed Macquarie fee rule lists for typed-candidate-v1, tested on SYNTHETIC pages only (invented text in the shape of the derived label
// recorded by S1-Build 13 Dec 17:53: "International Fee-paying Estimated annual fee AUD $..."). No stored page is copied. Run: node --experimental-strip-types <this> <pilot checkout>
import { pathToFileURL } from 'node:url'
const dir = process.argv[2] + '/supabase/functions/coverage-sweep/'
const od = await import(pathToFileURL(dir + 'ondemand.ts').href), tc = await import(pathToFileURL(dir + 'typed-candidates.ts').href)
export const RULES = {
  audience_patterns: [
    'international=international(?: fee[- ]paying)?(?: (?:students?|applicants?))?',
    'domestic=domestic(?: (?:full )?fee[- ]paying)?(?: (?:students?|applicants?))?|commonwealth[- ]supported(?: places?)?|australian citizens?',
  ],
  fee_role_patterns: [
    'tuition=estimated annual fees?|(?:annual|estimated|indicative) tuition fees?',
    'total=estimated total (?:course )?fees?|total (?:course )?fees?',
    'domestic=(?:estimated annual )?student contributions?|commonwealth[- ]supported',
    'levy=student services and amenities fee|ssaf',
    'deposit=deposits?',
    'neutral=fees?|amount|cost',
  ],
  currency_patterns: ['AUD=AUD|A[$]'],
}
const YEAR = 2027, CTX = { provider_id: 'p', course_id: 'c', evidence_id: 'e', source_sha256: 'a'.repeat(64), evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: YEAR }
const M = { page_view: { marker: 'International' }, fee: { period: 'annual' } }
const page = (b) => `<html><body><h1>Master of Synthetic Studies</h1><h2>Fees ${YEAR}</h2>${b}</body></html>`
const read = (amount, quote, over = {}) => ({ international_view: true, intakes: [], fee_status: 'read', fee: { amount, quote, year: YEAR, year_basis: 'heading', year_quote: `Fees ${YEAR}`, period: 'annual', ...over } })
const run = (html, amount, quote, rules = RULES, over) => tc.typedCandidates(read(amount, quote, over), M, CTX, rules, { text: od.prepareText(html), raw: html })[0]
const INTL = '<p>International Fee-paying</p><p>Estimated annual fee AUD $43,300</p>'
const DOM = '<p>Domestic Commonwealth supported</p><p>Estimated annual student contribution AUD $9,100</p>'
const cases = [
  // [name, html, amount, quote, expected holds, rules]
  ['P1 control: international annual fee, own label lines', page(DOM + INTL), 43300, 'Estimated annual fee AUD $43,300', []],
  ['P2 control: label and amount on one line', page('<p>International Fee-paying Estimated annual fee AUD $43,300</p>' + DOM), 43300, 'International Fee-paying Estimated annual fee AUD $43,300', []],
  ['P3 control: international table, header names the audience', page('<table><tr><th>International Fee-paying</th><th>Amount</th></tr><tr><td>Estimated annual fee</td><td>AUD $43,300</td></tr></table>'), 43300, 'Estimated annual fee AUD $43,300', []],
  ['P4 control: international label as a marked-up heading', page(DOM.replace('<p>Domestic Commonwealth supported</p>','<h3>Domestic Commonwealth supported</h3>') + '<h3>International Fee-paying</h3><p>Estimated annual fee AUD $43,300</p>'), 43300, 'Estimated annual fee AUD $43,300', []],
  ['L1 known limit, fails closed: the same table under a plain domestic label line', page(DOM + '<table><tr><th>International Fee-paying</th><th>Amount</th></tr><tr><td>Estimated annual fee</td><td>AUD $43,300</td></tr></table>'), 43300, 'Estimated annual fee AUD $43,300', ['audience_ambiguous']],
  ['N1 domestic contribution read as the fee', page(DOM + INTL), 9100, 'Estimated annual student contribution AUD $9,100', ['audience_domestic', 'fee_role_domestic']],
  ['N2 domestic full-fee price with the same words', page('<p>Domestic Full fee-paying</p><p>Estimated annual fee AUD $38,000</p>' + INTL), 38000, 'Estimated annual fee AUD $38,000', ['audience_domestic']],
  ['N3 total course fee', page('<p>International Fee-paying</p><p>Estimated total fee AUD $86,600</p><p>Estimated annual fee AUD $43,300</p>'), 86600, 'Estimated total fee AUD $86,600', ['fee_role_total']],
  ['N4 amenities fee', page(INTL + '<p>Student services and amenities fee AUD $366</p>'), 366, 'Student services and amenities fee AUD $366', ['fee_role_levy']],
  ['N5 deposit', page('<p>International Fee-paying</p><p>Deposit AUD $10,000</p>'), 10000, 'Deposit AUD $10,000', ['fee_role_deposit']],
  ['N6 quote without a currency', page(DOM + INTL), 43300, '$43,300', ['currency_unproved']],
  ['N7 other currency (AUD is the only currency named, so anything else is unproved)', page('<p>International Fee-paying</p><p>Estimated annual fee USD $29,000</p>'), 29000, 'Estimated annual fee USD $29,000', ['currency_unproved']],
  ['N8 no fee role list (rule missing)', page(DOM + INTL), 43300, 'Estimated annual fee AUD $43,300', ['fee_role_rule_missing'], { ...RULES, fee_role_patterns: [] }],
  ['N9 bare international as the tuition word would pass a domestic amount', page('<table><tr><th>Fee</th><th>Domestic</th><th>International</th></tr><tr><td>Annual 2027</td><td>AUD $9,100</td><td>AUD $43,300</td></tr></table>'), 9100, 'AUD $9,100', ['audience_domestic', 'fee_role_unproved']],
  ['N10 2026 amount', page(DOM + INTL), 43300, 'Estimated annual fee AUD $43,300', ['observed_year_not_target'], RULES, { year: 2026, year_quote: 'Fees 2026' }],
]
let pass = 0
for (const [name, html, amount, quote, want, rules = RULES, over] of cases) {
  const r = run(html, amount, quote, rules, over), ok = JSON.stringify(r.holds) === JSON.stringify(want)
  if (ok) pass++
  console.log(`${ok ? 'PASS' : 'FAIL'} | ${name} | holds ${JSON.stringify(r.holds)} | want ${JSON.stringify(want)} | role ${r.value.fee_role}/${r.value.fee_role_basis} | currency ${r.value.currency} | ${r.disposition} | proof ${r.proof ? `${r.proof.audience}/${r.proof.role}/direct=${r.proof.direct}` : 'n/a'}`)
}
console.log(`${pass}/${cases.length}`)
