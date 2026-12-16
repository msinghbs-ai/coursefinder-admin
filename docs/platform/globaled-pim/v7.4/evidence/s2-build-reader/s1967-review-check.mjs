// S2-Build-Reader, 16 Dec 2026. Pilot #2272 (s1967) f3615091e: what a stored first-year fee does to the fee rows and readers the change does not touch.
// Function bodies are read from the checkout's migrations (and s1967's own edits are applied to them). Made-up rows only; no live data.
// Run: node s1967-review-check.mjs <checkout of #2272>      needs @electric-sql/pglite
import fs from 'node:fs'; import path from 'node:path'; import { PGlite } from '@electric-sql/pglite'
const W = process.argv[2], dir = path.join(W, 'supabase/migrations'), def = {}
for (const f of fs.readdirSync(dir).filter((x) => /^2.*\.sql$/.test(x)).sort()) for (const m of fs.readFileSync(path.join(dir, f), 'utf8').matchAll(/create\s+(?:or\s+replace\s+)?function\s+([a-z_0-9]+\.[a-z_0-9]+)\s*\([^;]*?as\s+(\$[a-zA-Z_]*\$)[\s\S]*?\2/gi)) def[m[1].toLowerCase()] = m[0] + ';'
const s67 = fs.readFileSync(path.join(dir, fs.readdirSync(dir).find((x) => x.includes('s1967'))), 'utf8')
const edited = (n) => { let b = def[n]; for (const [, sig, a, c] of s67.matchAll(/pg_temp\.edit\('([a-z0-9_.]+)\([^']*',\s*\$a\$([\s\S]*?)\$a\$,\s*\$b\$([\s\S]*?)\$b\$\)/g)) if (sig === n) { if (b.split(a).length !== 2) throw new Error('anchor ' + n); b = b.replace(a, () => c) } return b }
const orr = (s) => s.replace(/create\s+(or\s+replace\s+)?function/i, 'create or replace function')
const db = new PGlite(), C = '00000000-0000-0000-0000-000000000001'
await db.exec(`create schema security; create schema catalogue; create schema search; create schema portal;
create table catalogue.course_links(course_id uuid, link_type text, url text, status text, last_verified_at timestamptz);
create table catalogue.course_fees(id uuid default gen_random_uuid(), course_id uuid, fee_year int, amount numeric, currency_code text default 'AUD', basis text, campus_id uuid, load_basis text, evidence_id uuid, notes text,
  last_verified_at timestamptz, updated_at timestamptz default now(), status text default 'active', audience text default 'international', fee_type text default 'provider_current_tuition');
create table catalogue.course_intakes(course_id uuid, intake_year int, status text);
create function security.d74_reporting_year_v1() returns int language sql as 'select 2027'; create function search.refresh_course_enrichment_scoped_v1(uuid[], boolean) returns void language sql as 'select null::void';`)
await db.exec(orr(edited('security.fee_basis_family_v1'))); await db.exec(orr(edited('security.course_fee_selected_v1')))
const tg = `drop trigger if exists t on catalogue.course_fees; create trigger t after insert on catalogue.course_fees for each row execute function security.course_previous_year_supersede_tg_v1();`
const sup = def['security.course_previous_year_supersede_v1'], A = 'n.audience is not distinct from f.audience', n = sup.split(A).length - 1
const fixedSup = sup.split(A).join(`${A}\n                     and security.fee_basis_family_v1(n.basis) is not distinct from security.fee_basis_family_v1(f.basis)`)
const sel = edited('security.course_fee_selected_v1'), S = `and f.basis in ('annual', 'indicative_annual', 'first_year') and f.amount > 0;`
if (n !== 2 || sel.split(S).length !== 2) throw new Error('anchors ' + n)
const fixedSel = sel.replace(S, () => `and f.amount > 0 and (f.basis in ('annual', 'indicative_annual')\n       or f.basis = 'first_year' and not exists (select from catalogue.course_fees y where y.course_id = f.course_id and y.status = 'active' and y.fee_type = f.fee_type\n            and coalesce(y.audience, p_audience) = p_audience and y.basis in ('annual', 'indicative_annual') and y.amount > 0));`)
const see = async (t) => { console.log('\n' + t); let bad = 0
  for (const [name, rows, wantActive, wantSel] of [
    ['annual 2026, then first-year 2027 arrives', [[2026, 45000, 'annual'], [2027, 30000, 'first_year']], '2026 annual, 2027 first_year', '2026 annual'],
    ['annual 2026, then annual 2027 arrives (control)', [[2026, 45000, 'annual'], [2027, 46000, 'annual']], '2027 annual', '2027 annual'],
    ['first-year 2026, then first-year 2027 (control)', [[2026, 29000, 'first_year'], [2027, 30000, 'first_year']], '2027 first_year', '2027 first_year'],
    ['indicative annual and first-year, both 2027', [[2027, 45000, 'indicative_annual'], [2027, 30000, 'first_year']], '2027 first_year, 2027 indicative_annual', '2027 indicative_annual'],
    ['first-year 2026, then annual 2027 arrives', [[2026, 30000, 'first_year'], [2027, 45000, 'annual']], '2026 first_year, 2027 annual', '2027 annual'],
    ['first-year 2027 only', [[2027, 30000, 'first_year']], '2027 first_year', '2027 first_year']]) {
    await db.exec('truncate catalogue.course_fees'); for (const [y, a, b] of rows) await db.query('insert into catalogue.course_fees(course_id, fee_year, amount, basis) values ($1,$2,$3,$4)', [C, y, a, b])
    const act = (await db.query(`select string_agg(fee_year || ' ' || basis, ', ' order by fee_year, basis) r from catalogue.course_fees where status = 'active'`)).rows[0].r
    const s = (await db.query(`select security.course_fee_selected_v1('${C}', 'international', null) -> 'annual_tuition' r`)).rows[0].r, got = s ? `${s.year} ${s.basis}` : 'none', ok = act === wantActive && got === wantSel
    if (!ok) bad++; console.log(ok ? '  ok   ' : '  WRONG', name, '| still active:', act, '| Admin shows:', got) }
  return bad }
await db.exec(orr(sup)); await db.exec(orr(def['security.course_previous_year_supersede_tg_v1'])); await db.exec(tg)
const a = await see('#2272 as pushed'); await db.exec(orr(fixedSup)); await db.exec(orr(fixedSel)); const b = await see('with the two edits proposed')
console.log(`\nwrong: ${a} as pushed, ${b} with the edits`)
