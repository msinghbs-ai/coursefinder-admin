// Tests for typed-gate.sql, on real reader output and real typed records (synthetic pages). Run: node typed-gate-check.mjs <checkout with typed-direct-proof.patch> <folder with @electric-sql/pglite>
import fs from 'node:fs'; import path from 'node:path'; import { createHash } from 'node:crypto'; import { pathToFileURL, fileURLToPath } from 'node:url'
const root = pathToFileURL(path.resolve(process.argv[2]) + '/').href, { PGlite } = await import(pathToFileURL(path.resolve(process.argv[3]) + '/node_modules/@electric-sql/pglite/dist/index.js').href)
const od = await import(root + 'supabase/functions/coverage-sweep/ondemand.ts'), tc = await import(root + 'supabase/functions/coverage-sweep/typed-candidates.ts')
const db = new PGlite(); await db.exec(fs.readFileSync(path.join(path.dirname(fileURLToPath(import.meta.url)), 'typed-gate.sql'), 'utf8'))
const gate = async (o, l) => Object.fromEntries((await db.query('select * from typed_gate_v1($1::jsonb, $2::jsonb)', [JSON.stringify(o), JSON.stringify(l)])).rows.map((r) => [r.value ?? `${r.field}${r.ordinal}`, r.ok ? 'go on' : r.reasons.join(' ')]))
const M = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: 'Tuition fee {year}: A[$]([0-9,]+)', intakes: [{ kind: 'dated', re: '(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})' }] } }
const R = { audience_patterns: ['international=international students', 'domestic=domestic students'], fee_role_patterns: ['tuition=tuition fee'], date_role_patterns: ['commencement=classes start', 'application=applications close', 'event=open day'], currency_patterns: ['AUD=A[$]'] }
const html = '<html><body><h1>Synthetic Course</h1><h2>International students</h2><p>Tuition fee 2027: A$42,000</p><p>Classes start 1 March 2027</p><p>Classes start 5 July 2027</p><p>Applications close 21 January 2027</p><p>Open day 2 May 2027</p></body></html>'
const url = 'https://uni.invalid/courses/x?students=international&year=2027', sha = createHash('sha256').update(html).digest('hex'), text = od.prepareText(html)
const live = { provider_id: 'p1', evidence_id: 'e1', sha256: sha, url, mapping_id: 'm1', mapping_version: 4, mapping_digest: 'd4', reader_build: 'b1', target_year: 2027, stops: [] }
const ctx = { provider_id: 'p1', evidence_id: 'e1', source_sha256: sha, url, evidence_role: 'course_page', mapping_id: 'm1', mapping_version: 4, mapping_digest: 'd4', reader_build: 'b1', target_year: 2027 }
const read = (h = html, c = ctx) => { const t = od.prepareText(h), f = od.readFields(t, M, 2027, c.url, h); return { ...f, typed_candidates: tc.typedCandidates(f, M, c, R, { text: t, raw: h }) } }
const good = read(), edit = (fn) => { const o = structuredClone(good); fn(o); return o }, all = { 42000: 'go on', '2027-03-01': 'go on', '2027-07-05': 'go on', '2027-01-21': 'not_direct_proof record_held', '2027-05-02': 'not_direct_proof record_held' }
let bad = 0; const same = (n, got, want) => { const ok = JSON.stringify(got, Object.keys(got).sort()) === JSON.stringify(want, Object.keys(want).sort()); bad += !ok; console.log(ok ? 'ok   ' : 'WRONG', n, ok ? '' : JSON.stringify(got)) }
const every = (why) => Object.fromEntries(Object.keys(all).map((k) => [k, all[k] === 'go on' ? why : all[k] + ' ' + why]))
same('a good read: the fee and both starts go on; a closing date and an open day do not', await gate(good, live), all)
same('replay: the same read and the same live values give the same answer', await gate(structuredClone(good), live), all)
same('an older container: no typed list at all', await gate(edit((o) => delete o.typed_candidates), live), Object.fromEntries(Object.keys(all).map((k) => [k, 'typed_result_absent'])))
for (const [n, v] of [['null', null], ['an object', {}], ['text', 'x']]) same(`a malformed list: ${n}`, await gate(edit((o) => { o.typed_candidates = v }), live), Object.fromEntries(Object.keys(all).map((k) => [k, 'typed_result_absent'])))
same('one record lost: only its value is held', await gate(edit((o) => { o.typed_candidates = o.typed_candidates.filter((x) => x.value.date !== '2027-03-01') }), live), { ...all, '2027-03-01': 'record_absent' })
same('one record malformed: its sibling goes on', await gate(edit((o) => { o.typed_candidates = o.typed_candidates.map((x) => x.value.date === '2027-03-01' ? null : x) }), live), { ...all, '2027-03-01': 'record_absent' })
same('one record sent twice', await gate(edit((o) => o.typed_candidates.push(o.typed_candidates.find((x) => x.value.date === '2027-07-05'))), live), { ...all, '2027-07-05': 'record_repeated' })
same('a fee changed after the record was made', await gate(edit((o) => { o.fee.amount = 43000 }), live), { ...Object.fromEntries(Object.entries(all).filter(([k]) => k !== '42000')), 43000: 'value_differs' })
same('a record of another contract version', await gate(edit((o) => { for (const x of o.typed_candidates) if (x.field === 'fees') x.v = 'typed-candidate-v2' }), live), { ...all, 42000: 'record_version' })
same('a result that is not an object of fields: no decision at all, which the caller must treat as a hold', await gate([], live), {})
same('proof.direct sent as text, not true', await gate(edit((o) => { for (const x of o.typed_candidates) if (x.field === 'fees') x.proof.direct = 'true' }), live), { ...all, 42000: 'not_direct_proof' })
for (const [k, v, why] of [['mapping_version', 5, 'pin_mapping_version'], ['mapping_digest', 'd5', 'pin_mapping_digest'], ['reader_build', 'b2', 'pin_reader_build'], ['sha256', 'f'.repeat(64), 'pin_source_hash'], ['provider_id', 'p2', 'pin_provider'], ['evidence_id', 'e2', 'pin_evidence'],
  ['url', 'https://other.invalid/courses/x?students=international&year=2027', 'pin_address'], ['url', 'https://uni.invalid/courses/y?students=international&year=2027', 'pin_address'], ['mapping_id', '', 'pin_mapping']]) same(`live ${k} is now ${v || 'empty'}`, await gate(good, { ...live, [k]: v }), every(why))
for (const s of ['paused', 'inactive', 'withdrawn', 'locked']) same(`live stop: ${s}`, await gate(good, { ...live, stops: [s] }), every(`live_${s}`))
same('stops not supplied', await gate(good, (({ stops, ...l }) => l)(live)), every('live_stops_unknown'))
const two = 'https://uni.invalid/courses/x?location=dom&location=intl'; same('an address that contradicts itself', await gate(read(html, { ...ctx, url: two }), { ...live, url: two }), every('address_contradicts_itself'))
const next = await gate(good, { ...live, target_year: 2028 }); same('next year\'s run never takes this year\'s read', next, every('pin_observed_year pin_target_year'))
const dom = html.replace('International students', 'Domestic students').replace('<h1>', '<p>International</p><h1>'); same('a domestic page: the released reader offers no fee, and every date is held', await gate(read(dom), live), Object.fromEntries(Object.keys(all).filter((k) => k !== '42000').map((k) => [k, 'not_direct_proof record_held'])))
same('nothing read: nothing to decide', await gate({ ok: true, typed_candidates: [] }, live), {}); same('an empty result', await gate({}, live), {})
console.log(bad ? `${bad} wrong` : 'all as expected'); process.exitCode = bad ? 1 : 0
