// S2-Fee, 16 Dec 2026: QA #3079 seven context cases on S2-Fee v3 lists x 3 universities, reader patch v4. SYNTHETIC pages only. Run: node --experimental-strip-types <this> <checkout with v4> v3|ctx <folder of fee-*-v3.json/>. ctx adds list entries to show what configuration can and cannot hold.
import fs from 'node:fs'; import { pathToFileURL } from 'node:url'
const d = pathToFileURL(process.argv[2] + '/supabase/functions/coverage-sweep/').href, od = await import(d + 'ondemand.ts'), tc = await import(d + 'typed-candidates.ts')
const V = process.argv[4] ?? "./"
const Y = 2027, C = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a'.repeat(64), evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: Y }, M = { page_view: { marker: 'International' }, fee: { period: 'annual' } }
const run = (rules, html, amount, quote) => tc.typedCandidates({ international_view: true, intakes: [], fee_status: 'read', fee: { amount, quote, year: Y, year_basis: 'heading', year_quote: `Fees ${Y}`, period: 'annual' } }, M, C, rules, { text: od.prepareText(html), raw: html })[0]
const own = { macquarie: ['International Fee-paying', 'Estimated annual fee AUD $43,300', 43300], sydney: ['International students, 2027 entry', 'Indicative annual fee A$60,800', 60800], anu: ['International students', 'Annual indicative fee A$52,000', 52000] }
const ctx = { 'local residents (before)': (a, f) => `<h2>${a}</h2><p>The following figures apply only to local residents.</p><p>${f}</p>`,
  'example (before)': (a, f) => `<h2>${a}</h2><p>Example figures are not applicable to this course.</p><p>${f}</p>`,
  'superseded (after)': (a, f) => `<h2>${a}</h2><p>${f}</p><p>These values were superseded.</p>`,
  'hidden heading': (a, f) => `<h2 hidden>${a}</h2><p>${f}</p>`,
  'not available in 2027 (before)': (a, f) => `<h2>${a}</h2><p>Not available in 2027</p><p>${f}</p>`,
  'different course (before)': (a, f) => `<h2>${a}</h2><p>Only students taking a different course qualify.</p><p>${f}</p>`,
  'preceding course only (after)': (a, f) => `<h2>${a}</h2><p>${f}</p><p>For the preceding course only.</p>` }
const variant = process.argv[3] || 'v3'
for (const u of Object.keys(own)) { const L = JSON.parse(fs.readFileSync(V + `fee-${u}-v3.1.json`, 'utf8')); delete L.own; L.period_patterns = ['annual=annual|yearly|per year|a year']
  if (variant === 'ctx') L.audience_patterns = L.audience_patterns.map((x) => x.startsWith('domestic=') ? x + '|local residents?' : x)
  if (variant === 'ctx') L.fee_role_patterns = [...L.fee_role_patterns, 'context=example|superseded|not (?:applicable|available|offered)|different course|preceding course|only (?:to|for)']
  const [a, f, amt] = own[u]
  for (const [n, mk] of Object.entries(ctx)) { const r = run(L, `<html><body><h1>Course ${Y}</h1>${mk(a, f)}</body></html>`, amt, f); console.log(`${variant} | ${u} | ${n} | ${r.proof.direct ? 'DIRECT (unsafe)' : r.disposition === 'candidate' ? 'report only' : 'held ' + r.holds.join('+')}`) } }
