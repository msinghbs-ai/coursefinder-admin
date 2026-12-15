// S2-Build-Reader, 16 Dec 2026: attack on S2-Fee's proposed Macquarie lists (MQ-TYPED-FEE-RULES-PROPOSAL.md). Made-up pages only. Run: node mq-attack.mjs <checkout with typed-direct-proof.patch>
import { pathToFileURL } from 'node:url'
const dir = pathToFileURL(process.argv[2] + '/supabase/functions/coverage-sweep/').href, od = await import(dir + 'ondemand.ts'), tc = await import(dir + 'typed-candidates.ts')
const proposed = { audience_patterns: ['international=international(?: fee[- ]paying)?(?: (?:students?|applicants?))?', 'domestic=domestic(?: (?:full )?fee[- ]paying)?(?: (?:students?|applicants?))?|commonwealth[- ]supported(?: places?)?|australian citizens?'],
  fee_role_patterns: ['tuition=estimated annual fees?|(?:annual|estimated|indicative) tuition fees?', 'total=estimated total (?:course )?fees?|total (?:course )?fees?', 'domestic=(?:estimated annual )?student contributions?|commonwealth[- ]supported', 'levy=student services and amenities fee|ssaf', 'deposit=deposits?', 'neutral=fees?|amount|cost'], currency_patterns: ['AUD=AUD|A[$]'] }
const suggested = { ...proposed, audience_patterns: ['international=international(?: fee[- ]paying(?: (?:students?|applicants?))?| (?:students?|applicants?))', 'domestic=domestic|commonwealth[- ]supported(?: places?)?|australian|new zealand|permanent residents?|local students?'], currency_patterns: ['AUD=\\yAUD|\\yA[$]'] }
const Y = 2027, C = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a'.repeat(64), evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: Y }, M = { page_view: { marker: 'International' }, fee: { period: 'annual' } }
const read = (html, amount, quote, rules) => tc.typedCandidates({ international_view: true, intakes: [], fee_status: 'read', fee: { amount, quote, year: Y, year_basis: 'heading', year_quote: `Fees ${Y}`, period: 'annual' } }, M, C, rules, { text: od.prepareText(html), raw: html })[0]
const pg = (title, b) => `<html><body>${title}${b}</body></html>`, H = `<h2>Fees ${Y}</h2>`, q = (c) => `Estimated annual fee ${c}`
const T = [
  ['right  international label as a heading', pg('<h1>Master of Data Science</h1>', H + `<h3>International Fee-paying</h3><p>${q('AUD $43,300')}</p>`), 43300, q('AUD $43,300'), true],
  ['right  label and amount on one line', pg('<h1>Master of Data Science</h1>', H + `<p>International Fee-paying ${q('AUD $43,300')}</p>`), 43300, 'International Fee-paying ' + q('AUD $43,300'), true],
  ['right  same, course title has "International"', pg('<h1>Master of International Business</h1>', H + `<h3>International Fee-paying</h3><p>${q('AUD $43,300')}</p>`), 43300, q('AUD $43,300'), true],
  ...['Master of International Relations', 'Bachelor of International Business'].flatMap((t) => [
    [`wrong  no audience named, title "${t}"`, pg(`<h1>${t}</h1>`, `<p>${q('AUD $38,000')}</p>`), 38000, q('AUD $38,000'), false],
    [`wrong  "Australian and New Zealand students" price, title "${t}"`, pg(`<h1>${t}</h1>`, `<p>Australian and New Zealand students</p><p>${q('AUD $38,000')}</p>`), 38000, q('AUD $38,000'), false],
    [`wrong  same label as a heading, title "${t}"`, pg(`<h1>${t}</h1>`, `<h3>Australian and New Zealand students</h3><p>${q('AUD $38,000')}</p>`), 38000, q('AUD $38,000'), false]]),
  ['wrong  heading "International rankings" over a price', pg('<h1>Master of Data Science</h1>', `<h3>International rankings</h3><p>${q('AUD $38,000')}</p>`), 38000, q('AUD $38,000'), false],
  ['wrong  Canadian dollars, CA$', pg('<h1>Master of Data Science</h1>', H + `<h3>International Fee-paying</h3><p>${q('CA$29,000')}</p>`), 29000, q('CA$29,000'), false],
  ['wrong  US dollars, USA$', pg('<h1>Master of Data Science</h1>', H + `<h3>International Fee-paying</h3><p>${q('USA$29,000')}</p>`), 29000, q('USA$29,000'), false],
]
let bad = 0; for (const [n, h, a, quote, good] of T) { const s = [proposed, suggested].map((r) => { const x = read(h, a, quote, r); return x.proof.direct ? 'DIRECT' : x.disposition === 'candidate' ? `report only (${x.proof.audience})` : 'held ' + x.holds.join('+') }); bad += (s[1] === 'DIRECT') !== good; console.log(`${n} | ${s[0]} | ${s[1]}`) }
console.log(bad ? `suggested lists: ${bad} not as wanted` : 'suggested lists: every case as wanted'); process.exitCode = bad ? 1 : 0
