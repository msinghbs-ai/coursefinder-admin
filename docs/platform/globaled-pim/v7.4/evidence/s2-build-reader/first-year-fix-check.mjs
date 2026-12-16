// S2-Build-Reader, 16 Dec 2026. What separating first-year from annual does to the released functions (bodies from Pilot main). Made-up rows only.
// Run: node first-year-fix-check.mjs <pilot checkout>   (needs @electric-sql/pglite)
import fs from 'node:fs'; import path from 'node:path'; import { PGlite } from '@electric-sql/pglite'
const dir = path.join(process.argv[2], 'supabase/migrations'), def = {}
for (const f of fs.readdirSync(dir).filter((x) => /^2.*\.sql$/.test(x)).sort()) for (const m of fs.readFileSync(path.join(dir, f), 'utf8').matchAll(/create\s+(?:or\s+replace\s+)?function\s+([a-z_0-9]+\.[a-z_0-9]+)\s*\([^;]*?as\s+(\$[a-zA-Z_]*\$)[\s\S]*?\2/gi)) def[m[1].toLowerCase()] = m[0] + ';'
const db = new PGlite(), q = async (s) => (await db.query(s)).rows[0].r
await db.exec(`create schema security; create schema portal; create schema catalogue; create schema ref; create role anon; create role authenticated; create role service_role;
create table catalogue.courses(id uuid, study_level_id int); create table ref.study_levels(id int, code text); insert into ref.study_levels values (1,'bachelor'); insert into catalogue.courses values ('00000000-0000-0000-0000-000000000001',1);
create table public.rules(k text, v jsonb); insert into public.rules values ('period_patterns','["first_year=first[- ]year"]');
create function security.reader_rule_v1(p uuid,f text,k text,d jsonb) returns jsonb language sql stable as $$ select coalesce((select v from public.rules r where r.k=$3),$4) $$;
create function security.pipeline_num_v1(k text,d numeric) returns numeric language sql stable as $$ select d $$;
create function security.d74_fee_level_reason_v1(c uuid,a numeric) returns text language sql stable as $$ select 'OK'::text $$;`)
const load = async (n, edit = (x) => x) => { const s = edit(def[n]); if (edit.must && s === def[n]) throw new Error('not changed: ' + n); await db.exec(s.replace(/create\s+(or\s+replace\s+)?function/i, 'create or replace function')) }
for (const n of ['security.fee_annualise_v1', 'security.fee_basis_family_v1', 'security.d74_fee_period_proved_v1', 'security.d74_fee_level_reason_v2', 'portal.primary_fee_v1']) await load(n)
const C = `'00000000-0000-0000-0000-000000000001'::uuid`
const OPT = `jsonb_build_array(jsonb_build_object('amount','30000','currency','AUD','fee_year','2027','basis',security.fee_annualise_v1(30000,'first_year',null,3)->>'basis'))`
const see = async () => ({
  stored_basis: await q(`select security.fee_annualise_v1(30000,'first_year',null,3)->>'basis' r`),
  same_family_as_annual: await q(`select security.fee_basis_family_v1('first_year') = security.fee_basis_family_v1('annual') r`),
  level_check: await q(`select security.d74_fee_level_reason_v2(${C},30000,'first_year') r`),
  wording_proves_first_year: await q(`select security.d74_fee_period_proved_v1(${C},'first_year','2027 Indicative First-Year fee A$30,000',null) r`),
  portal_shows: await q(`select portal.primary_fee_v1(${OPT},null,'AUD') r`),
  portal_shows_with_summary_amount: await q(`select portal.primary_fee_v1(${OPT},30000,'AUD') r`) })
console.log('released      ', '\n' + Object.entries(await see()).map(([k, v]) => `  ${k}: ${JSON.stringify(v)}`).join('\n'))
const must = (f) => { f.must = true; return f }
await load('security.fee_annualise_v1', must((x) => x.replace(`case when v_period = 'first_year' then 'indicative_annual' else 'annual' end`, () => `case when v_period = 'first_year' then 'first_year' else 'annual' end`)))
await load('security.fee_basis_family_v1', must((x) => x.replace(/'indicative_annual', 'first_year',/, () => `'indicative_annual',`)))
console.log('two functions ', '\n' + Object.entries(await see()).map(([k, v]) => `  ${k}: ${JSON.stringify(v)}`).join('\n'))

// an annual reading whose words prove another period: today's rule for the annual family reads basis_patterns only
const proved = async (basisWords, quote) => ({ today: await q(`select '${quote}' ~* '\\m(${basisWords})\\M' r`), with_the_proposed_rule: await q(`select '${quote}' ~* '\\m(${basisWords})\\M' and not security.d74_fee_period_proved_v1(${C},'first_year','${quote}',null) r`) })
console.log('annual proved by "2027 Indicative First Year Fee A$30,000" (basis words include first year):', JSON.stringify(await proved('annual|first[ -]year', '2027 Indicative First Year Fee A$30,000')))
console.log('annual proved by "2027 annual fee A$30,000":', JSON.stringify(await proved('annual|first[ -]year', '2027 annual fee A$30,000')))
