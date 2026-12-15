// Tests for typed-settings-v2.sql with the platform's own reader-rule tables and functions (read from the checkout's migrations), then the whole way: rule rows -> settings -> reader -> typed-gate-v2.sql.
// Run: node typed-settings-v2-check.mjs <checkout with typed-direct-proof.patch> <folder with @electric-sql/pglite>
import fs from 'node:fs'; import path from 'node:path'; import { createHash } from 'node:crypto'; import { pathToFileURL, fileURLToPath } from 'node:url'
const root = path.resolve(process.argv[2]), here = path.dirname(fileURLToPath(import.meta.url)), url = (p) => pathToFileURL(p).href
const { PGlite } = await import(url(path.resolve(process.argv[3]) + '/node_modules/@electric-sql/pglite/dist/index.js'))
const od = await import(url(root + '/supabase/functions/coverage-sweep/ondemand.ts')), tc = await import(url(root + '/supabase/functions/coverage-sweep/typed-candidates.ts'))
const mig = (n) => fs.readFileSync(`${root}/supabase/migrations/${n}`, 'utf8'), s1801 = mig('20261213241000_cf247_s1801_reader_rules.sql')
const table = (s, n) => { const i = s.indexOf(`create table if not exists ${n} (`); return s.slice(i, s.indexOf('\n);', i) + 3) }
const fn = (s, n) => { const i = s.indexOf(`create or replace function ${n}(`); return s.slice(i, s.indexOf('$function$;', i) + 11) }
const db = new PGlite(), one = async (q, a) => Object.values((await db.query(q, a)).rows[0])[0], J = JSON.stringify
await db.exec(`create schema pipeline; create schema security; create schema catalogue; create schema auth;
  create table catalogue.providers (id uuid primary key); create table catalogue.campuses (id uuid, provider_id uuid, status text);
  create table pipeline.admin_control_events (area text, action text, target text, detail jsonb, actor uuid);
  create table pipeline.platform_toolset_settings (toolset_key text, key text, value jsonb, reason text, updated_by uuid, updated_at timestamptz);
  create function auth.uid() returns uuid language sql as 'select null::uuid'; create function security.current_role_rank() returns int language sql as 'select 0';
  create table maps (provider uuid, module text, mapping jsonb);
  create function security.d74_active_mapping_v1(uuid, text) returns jsonb language sql stable as 'select mapping from public.maps where provider = $1 and module = $2';`)
for (const t of ['pipeline.reader_rule_keys', 'pipeline.reader_rules']) await db.exec(table(s1801, t))
for (const f of ['security.reader_rule_v1', 'security.reader_rule_check_v1', 'security.reader_rule_apply_v1', 'security.reader_rule_set_v1']) await db.exec(fn(s1801, f))
const P = '00000000-0000-4000-8000-000000000001', Q = '00000000-0000-4000-8000-000000000002'; await db.query('insert into catalogue.providers values ($1), ($2)', [P, Q])
await db.exec(`insert into pipeline.reader_rule_keys (field, rule_key, label, help, value_kind, min_items, unit, used_by, change_ref) values ('fees', 'basis_patterns', 'x', 'x', 'regex_list', 1, 'x', 'x', 'x'), ('fees', 'period_patterns', 'x', 'x', 'text_list', 0, 'x', 'x', 'x');
  insert into pipeline.reader_rules (scope, field, rule_key, value, reason) values ('global', 'fees', 'basis_patterns', '["annual", "per[[:space:]]+year"]', 'as s1801'), ('global', 'fees', 'period_patterns', '["semester=per[[:space:]]+semester"]', 'x')`)
let bad = 0, n = 0; const is = (name, ok, got) => { n++; bad += !ok; console.log(ok ? 'ok   ' : 'WRONG', name, ok ? '' : J(got)) }
const save = async (f, k, v, p = P) => { try { await db.query("select security.reader_rule_set_v1('provider', $1, $2, $3, $4::jsonb, 'test row')", [p, f, k, v === null ? null : J(v)]); return 'saved' } catch (e) { return e.message } }
const L = { all: { audience_patterns: ['international=international students', 'domestic=domestic students'] }, fees: { fee_role_patterns: ['tuition=tuition fee'], currency_patterns: ['AUD=A[$]'] }, intakes: { date_role_patterns: ['commencement=classes start', 'application=applications close', 'event=open day'] } }
const rows = Object.entries(L).flatMap(([f, o]) => Object.entries(o).map(([k, v]) => [f, k, v]))
for (const [f, k, v] of rows) { const r = await save(f, k, v); is(`today ${f}.${k} cannot be saved`, /^unknown reader rule/.test(r), r) }
for (const f of ['typed-gate-v2.sql', 'typed-settings-v2.sql']) await db.exec(fs.readFileSync(path.join(here, f), 'utf8'))
const M = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: 'Tuition fee {year}: A[$]([0-9,]+)', intakes: [{ kind: 'dated', re: '(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})' }] } }
const ask = (o = {}) => one('select typed_settings_v1($1, $2, $3, $4::jsonb, $5::jsonb, $6, $7)', [o.p ?? P, 'id' in o ? o.id : 'm1', 4, J(o.stored ?? M), J(o.sent ?? M), o.role ?? 'course_page', 'on' in o ? o.on : true])
const says = async (name, want, o) => { const r = await ask(o); is(name, r.ready === (want === true) && (want === true ? !!r.settings : r.settings === null && J(r.reasons) === J(want)), r) }
await says('no list saved: not ready, and it says which', ['audience_patterns has no entry', 'currency_patterns has no entry', 'date_role_patterns has no entry', 'fee_role_patterns has no entry'])
for (const [f, k, v] of rows) { const r = await save(f, k, v); is(`with the key rows ${f}.${k} is saved`, r === 'saved', r) }
await says('all four lists: ready', true); await says('another university is not switched on by it', ['audience_patterns has no entry', 'currency_patterns has no entry', 'date_role_patterns has no entry', 'fee_role_patterns has no entry'], { p: Q })
await says('the mapping sent differs from the stored one', ['the mapping sent is not the stored version'], { sent: { ...M, extra: 1 } }); await says('no mapping id', ["the mapping or the page's role is not named"], { id: null })
for (const [name, f, k, v, why] of [['an entry with no name', 'all', 'audience_patterns', ['international=international students', 'domestic students'], ['audience_patterns entry is not name=words: domestic students']],
  ['an entry with no words', 'all', 'audience_patterns', ['international=international students', 'domestic='], ['audience_patterns entry is not name=words: domestic=']], ['no international entry', 'all', 'audience_patterns', ['domestic=domestic students'], ['audience_patterns does not name international']],
  ['no tuition entry', 'fees', 'fee_role_patterns', ['deposit=deposit'], ['fee_role_patterns does not name tuition']], ['\\b in place of \\y', 'intakes', 'date_role_patterns', ['commencement=\\bclasses start'], ['date_role_patterns uses \\b, which is not a word edge here (use \\y): commencement=\\bclasses start']]]) {
  const s = await save(f, k, v); is(`the save itself accepts ${name}`, s === 'saved', s); await says(`${name}: not ready`, why); await save(f, k, L[f][k]) }
is('a broken expression is refused when saved', /not a valid regular expression/.test(await save('all', 'audience_patterns', ['international=(international'])))
await says('ready again after the good list is saved back', true)
await save('fees', 'currency_patterns', null); await db.query('insert into maps values ($1, $2, $3::jsonb)', [P, 'fees', J({ rules: { fees: L.fees } })]); await says('a list held in the active mapping counts (GOLD1)', true)
// S3-Release-QA (#3036): shared lists never switch a university on
for (const on of [false, null]) await says(`every list is right but the switch is ${on}`, ['this university and field are not switched on'], { on })
await save('fees', 'currency_patterns', null); await db.query('delete from maps')
for (const [f, k, v] of rows) await db.query("select security.reader_rule_set_v1('global', null, $1, $2, $3::jsonb, 'test row')", [f, k, J(v)])
await says('four shared lists and nothing of its own: not ready, even when switched on', ["audience_patterns is a shared list, not the university's own", "no meaning list is the university's own"], { p: Q })
await says('its own audience and meaning lists with a shared currency list: ready', true)
is('it says where each list came from', J((await ask()).sources) === J({ currency_patterns: 'shared', audience_patterns: 'provider', fee_role_patterns: 'provider', date_role_patterns: 'provider' }) || Object.values((await ask()).sources).sort().join() === 'provider,provider,provider,shared', (await ask()).sources)
is('the fee basis words come from the two rules the D74 proof already uses', J((await ask()).settings.rules.period_patterns) === J(['annual=annual', 'annual=per[[:space:]]+year', 'semester=per[[:space:]]+semester']), (await ask()).settings.rules.period_patterns)
// the whole way
const t = (await ask()).settings, html = '<html><body><h1>Synthetic Course</h1><h2>International students</h2><p>Tuition fee 2027: A$42,000 per year</p><p>Classes start 1 March 2027</p><p>Applications close 21 January 2027</p><p>Open day 2 May 2027</p></body></html>'
const addr = 'https://uni.invalid/courses/x', sha = createHash('sha256').update(html).digest('hex'), text = od.prepareText(html), f = od.readFields(text, M, 2027, addr, html)
const out = { ok: true, ...f, typed_candidates: tc.typedCandidates(f, M, { ...t.context, provider_id: P, evidence_id: 'e1', reader_build: 'b1', url: addr, source_sha256: sha, target_year: 2027 }, t.rules, { text, raw: html }) }
const live = (m) => db.query('select value, ok, reasons from typed_gate_v1($1::jsonb, $2::jsonb || jsonb_build_object(\'mapping_digest\', encode(sha256(convert_to($3::jsonb::text, \'UTF8\')), \'hex\')))', [J(out), J({ provider_id: P, evidence_id: 'e1', sha256: sha, url: addr, mapping_id: 'm1', mapping_version: 4, reader_build: 'b1', target_year: 2027, stops: [], course_id: 'c1', bound_course_id: 'c1', evidence_role: 'course_page', audience: 'international', currency: 'AUD', fee_basis: 'annual', variant: null, campuses: [], unstated_campus: 'allow' }), J(m)]).then((r) => r.rows)
const yes = (await live(M)).filter((r) => r.ok).map((r) => r.value); is('rows to settings to reader to gate: the fee and the class start go on, nothing else', J(yes) === J(['42000', '2027-03-01']), yes)
const moved = await live({ ...M, fee: { period: 'total' } }); is('the stored mapping edited after the read: all held', moved.length === 4 && moved.every((r) => !r.ok && r.reasons.includes('pin_mapping_digest')), moved)
console.log(`${n - bad} of ${n}`); process.exitCode = bad ? 1 : 0
