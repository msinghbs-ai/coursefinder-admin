import { PGlite } from '@electric-sql/pglite'; import fs from 'node:fs'; import { execSync } from 'node:child_process'
const sql = execSync('git -C <PILOT_CLONE> show origin/engine-v74-reader-admission-alignment:supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql').toString()
const fn = /create or replace function security\.d74_quote_other_year_only_v1[\s\S]*?\$function\$;/.exec(sql)[0]
const src = fs.readFileSync('<PATCHED_PILOT>/supabase/functions/coverage-sweep/d74-proof.ts', 'utf8')
const expr = /const otherYearOnly = (.+)/.exec(src)[1], intake = /if \((quote != null && \/.+)\) return false/.exec(src)[1]
const ts = new Function('quote', 'year', `return ${expr}`), ts2 = new Function('quote', 'year', `return ${intake}`)
const db = new PGlite(); await db.exec('create schema security;' + fn)
const bits = ['', ' ', '\n', ',', 'A', '$', '-', '/', '–', ' ', '1', '9', '２'], ys = ['2026', '2027', '2028', '1999', '2100', '20', '20265', '120270'], q = [null, '']
for (const y of ys) for (const a of bits) for (const b of bits) q.push(`fee${a}${y}${b}x`, `${a}${y}${b}`)
for (const a of ys) for (const b of ys) for (const s of bits) q.push(`${a}${s}${b}`, `${a}${s}${b} per year`)
let diff = 0, yes = 0
for (const year of [2027, 2028]) { const r = (await db.query('select i, security.d74_quote_other_year_only_v1(x,$2) v from unnest($1::text[]) with ordinality t(x,i) order by i', [q, year])).rows
  r.forEach((row, k) => { const t = ts(q[k], year), u = ts2(q[k], year); if (t) yes++; if (t !== row.v || u !== row.v) { if (diff++ < 5) console.log('DIFF', JSON.stringify(q[k]), year, 'ts', t, u, 'sql', row.v) } }) }
console.log((await db.query('select version()')).rows[0].version.slice(0, 20), 'cases', q.length * 2, 'refused', yes, 'differences', diff)
