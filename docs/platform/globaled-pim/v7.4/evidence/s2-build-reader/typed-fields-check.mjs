// Programme Control's field independence cases (Admin #3045) on the reader and the gate: real reader, real typed records, made-up pages. Run: node typed-fields-check.mjs <checkout with typed-direct-proof-v4.patch> <folder with @electric-sql/pglite>
import fs from 'node:fs'; import path from 'node:path'; import { createHash } from 'node:crypto'; import { pathToFileURL, fileURLToPath } from 'node:url'
const root = pathToFileURL(path.resolve(process.argv[2]) + '/').href, here = path.dirname(fileURLToPath(import.meta.url)), { PGlite } = await import(pathToFileURL(path.resolve(process.argv[3]) + '/node_modules/@electric-sql/pglite/dist/index.js').href)
const od = await import(root + 'supabase/functions/coverage-sweep/ondemand.ts'), tc = await import(root + 'supabase/functions/coverage-sweep/typed-candidates.ts'), db = new PGlite(), J = JSON.stringify
for (const f of ['typed-gate.sql', 'typed-fields.sql']) await db.exec(fs.readFileSync(path.join(here, f), 'utf8'))
const M = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: '(?:Tuition|Total) fee {year}: A[$]([0-9,]+)', intakes: [{ kind: 'dated', re: '(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})' }] } }
const R = { audience_patterns: ['international=international students', 'domestic=domestic students'], fee_role_patterns: ['tuition=tuition fee', 'total=total fee'], date_role_patterns: ['commencement=classes start', 'event=open day'], currency_patterns: ['AUD=A[$]'] }
const url = 'https://uni.invalid/courses/x', hash = (h) => createHash('sha256').update(h).digest('hex'), pg = (b) => `<html><body><h1>Synthetic Course</h1><h2>International students</h2>${b}</body></html>`
const read = (h) => { const t = od.prepareText(h), f = od.readFields(t, M, 2027, url, h); return { ok: true, ...f, typed_candidates: tc.typedCandidates(f, M, { provider_id: 'p1', evidence_id: 'e1', source_sha256: hash(h), url, evidence_role: 'course_page', mapping_id: 'm1', mapping_version: 1, mapping_digest: 'd1', reader_build: 'b1', target_year: 2027 }, R, { text: t, raw: h }) } }
const live = (h, o = {}) => ({ provider_id: 'p1', evidence_id: 'e1', sha256: hash(h), url, mapping_id: 'm1', mapping_version: 1, mapping_digest: 'd1', reader_build: 'b1', target_year: 2027, stops: [], ...o })
const ask = async (o, l) => Object.fromEntries((await db.query('select * from typed_fields_v1($1::jsonb, $2::jsonb, $3)', [J(o), J(l), ['fees', 'intakes']])).rows.map((r) => [r.field, [r.outcome, r.go.join(','), [...r.reasons, ...r.held.map((h) => `${h.value}:${h.reasons.join('+')}`)].join(' ')]]))
const FEE = '<p>Tuition fee 2027: A$42,000</p>', START = '<p>Classes start 1 March 2027</p>', EVENT = '<p>Open day 21 January 2027</p>', TOTAL = '<p>Total fee 2027: A$126,000</p>'
let bad = 0, n = 0; const is = (name, got, want) => { n++; const ok = J(got) === J(want); bad += !ok; console.log(ok ? 'ok   ' : 'WRONG', name, ok ? '' : J(got)) }
const go = async (b, o) => ask(read(pg(b)), live(pg(b), o)), F = ['admit', '42000', ''], I = ['admit', '2027-03-01', '']
is('fee, no intake: the fee goes on, the intake is a recorded gap', await go(FEE), { fees: F, intakes: ['no_candidate', '', 'intake_no_match'] })
is('fee and an event date: same fee, the event is held once', await go(FEE + EVENT), { fees: F, intakes: ['held', '', '2027-01-21:not_direct_proof+record_held'] })
is('intake, no fee: the intake goes on, the fee is a recorded gap', await go(START), { fees: ['no_candidate', '', 'fee_no_match'], intakes: I })
is('intake, only a total fee: the intake goes on, no annual fee is made', await go(START + TOTAL), { fees: ['held', '', '126000:not_direct_proof+record_held'], intakes: I })
is('both', await go(FEE + START), { fees: F, intakes: I }); is('both, with an event beside the start: the start still goes on', (await go(FEE + START + EVENT)).intakes, ['admit', '2027-03-01', '2027-01-21:not_direct_proof+record_held'])
const a = pg(FEE), b = pg(FEE + START); is('replay: the same answer twice', await ask(read(a), live(a)), await ask(read(a), live(a)))
is('new evidence adds the start: the fee answer is unchanged, the intake moves from gap to go', await ask(read(b), live(b)), { fees: F, intakes: I })
for (const s of ['paused', 'withdrawn', 'locked']) is(`${s}: neither field may go on, and the gap still shows`, await go(FEE, { stops: [s] }), { fees: ['held', '', `42000:live_${s}`], intakes: ['no_candidate', '', `intake_no_match live_${s}`] })
is('the shared identity does not hold (another provider)', Object.values(await go(FEE + START, { provider_id: 'p2' })).map((x) => x[0]), ['held', 'held'])
is('nothing on the page', await go('<p>Welcome</p>'), { fees: ['no_candidate', '', 'fee_no_match'], intakes: ['no_candidate', '', 'intake_no_match'] })
for (const [k, o] of [['a failed read', { ok: false, error: 'BAD_JSON' }], ['an empty result', {}], ['an older result with no fee status', { ok: true, intakes: 'x' }]]) is(`${k}: not read, never "none on the page"`, await ask(o, live(a)), { fees: ['not_read', '', 'result_does_not_say'], intakes: ['not_read', '', 'result_does_not_say'] })
const gate = (await db.query('select * from typed_gate_v1($1::jsonb, $2::jsonb)', [J(read(a)), J(live(a))])).rows.map((r) => r.field); is('why this is needed: the value gate alone returns no row for the missing intake', gate, ['fees'])
console.log(`${n - bad} of ${n}`); process.exitCode = bad ? 1 : 0
