// Card fee year: rebuild catalogue.portal_course_search_v2 from its migrations in a disposable in-memory Postgres (PGlite),
// prove it is the recorded live body by checksum, then run its own fee expression beside portal.primary_fee_v1 on synthetic options.
import { PGlite } from '@electric-sql/pglite'
import fs from 'node:fs'
const M=(process.argv[2]||'.')+'/'
const rd=f=>fs.readFileSync(M+f,'utf8')
const db=new PGlite()
let fail=0; const ok=(n,c,x='')=>{ if(!c) fail++; console.log(`${c?'PASS':'FAIL'}  ${n}${x?'  '+x:''}`) }
await db.exec(`set check_function_bodies=off; create schema catalogue; create schema portal; create schema security;
 create function security.consumer_api_check_v1() returns jsonb language sql as $$select '{"functions":75,"relations":48,"drift":[]}'::jsonb$$;`)
const grab=(t,name)=>{const i=t.indexOf('create or replace function '+name); const m=/as (\$[a-z_]*\$)/i.exec(t.slice(i)); const s=i+m.index+m[0].length; const e=t.indexOf(m[1],s)+m[1].length; return t.slice(i,e)+';'}
const V2=`'catalogue.portal_course_search_v2(jsonb)'::regprocedure`
const md=async()=>(await db.query(`select md5(prosrc) h from pg_proc where oid=${V2}`)).rows[0].h
const edits=(f,keep)=>[...rd(f).matchAll(/do (\$[a-z_]*\$)[\s\S]*?\1;/g)].map(m=>m[0]).filter(keep)
await db.exec(grab(rd('20261210120000_cf247_s1511_portal_search_v2_restore_s1505.sql'),'catalogue.portal_course_search_v2'))
ok('s1511 body = checksum s1797 asserted live', await md()==='cc0e38d2bab02445ab35fd2ebd374cff', await md())
const isEdit=b=>b.includes(`pg_get_functiondef(${V2})`)&&b.includes('execute')
for (const b of edits('20261213237500_cf247_s1797_portal_search_exact_title_with_provider.sql',isEdit)) await db.exec(b)
for (const b of edits('20261213240000_cf247_s1800_portal_next_intake_provider_words_min_fee.sql',isEdit)) {
  const at=b.indexOf(`d := pg_get_functiondef(${V2})`)
  await db.exec(`do $m$\ndeclare d text; o text; n text;\nbegin\n  `+b.slice(at))   // only the part that edits search v2 (the other functions are not needed here)
}
ok('s1800 body = checksum s1845 asserted live', await md()==='28ed6e404349a1b1bdd211f6d8c91e55', await md())
for (const b of edits('20261213292000_cf247_s1845_portal_course_scholarships_career_label.sql',isEdit)) await db.exec(b)
ok('s1845 body = checksum recorded as built and live', await md()==='2a9799d347a2007c5a004040d0f959c5', await md())
const src=(await db.query(`select prosrc from pg_proc where oid=${V2}`)).rows[0].prosrc
ok('OBSERVED the body never mentions indicative_annual and never calls primary_fee_v1', !src.includes('indicative_annual')&&!/primary_fee_v1\s*\(/.test(src))
await db.exec(grab(rd('20261213076500_cf247_s1624_portal_latest_fee_year.sql'),'portal.primary_fee_v1'))
// the fee expression and the budget test exactly as they stand in the body, with the two variables they read
const a=src.indexOf('(select case when v_fee_year is null then'), z=src.indexOf(' fee offset 0) f',a)
const expr=src.slice(a+'(select '.length,z)
const bs=src.indexOf("coalesce(v_budget, v_budget_min) is null or (f.fee is not null"); let dep=0,be=bs; for(;be<src.length;be++){const ch=src[be]; if(ch==='(')dep++; else if(ch===')')dep--; else if(ch===','&&dep===0)break}
const bl=src.slice(bs,be).replace(/--[^\n]*/g,'')
console.log('budget test in the body:',bl)
await db.exec(`create function portal.card(p_options jsonb,p_amount numeric,p_cur text,v_fee_year int,v_mel_year int) returns jsonb language plpgsql as $x$
 declare v_budget_cur text:=null; r jsonb; begin
 select ${expr} into r from (select p_options provider_tuition_options,p_amount provider_annual_tuition_amount,p_cur provider_annual_tuition_currency) d; return r; end $x$;
 create function portal.budget_ok(fee jsonb,v_budget numeric,v_budget_min numeric,v_budget_cur text) returns boolean language plpgsql as $x$
 begin return (select ${bl} from (select fee) f); end $x$;`)
const o=(year,basis,amount)=>({fee_year:year,basis,amount:String(amount),currency:'AUD',last_verified_at:'2026-12-01'})
const run=async(opts,amt,fy=null)=>{const r=(await db.query('select portal.card($1,$2,$3,$4,2026) c, portal.primary_fee_v1($1,$2,$3) d',[JSON.stringify(opts),amt,'AUD',fy])).rows[0];return r}
console.log('\nCard (search v2) against Course details (primary_fee_v1), Melbourne year 2026')
const show=r=>`card ${r.c?.amount}/${r.c?.year} ${r.c?.basis} | details ${r.d?.amount}/${r.d?.year} ${r.d?.basis}`
let r=await run([o(2027,'indicative_annual',42565)],42565)
ok('C1 DEFECT reproduced: one indicative 2027 fee, the card loses the year', r.c.year===null&&r.d.year===2027, show(r))
r=await run([o(2026,'annual',40000),o(2027,'annual',42000)],42000)
ok('C2 DEFECT reproduced: exact 2026 and 2027 fees, the card shows the older amount', r.c.year===2026&&r.d.year===2027, show(r))
r=await run([o(2026,'annual',40000),o(2027,'indicative_annual',42000)],42000)
ok('C3 DEFECT reproduced: exact 2026 with indicative 2027, the card shows 2026', r.c.year===2026&&r.d.year===2027, show(r))
r=await run([o(2027,'annual',45600)],45600)
ok('C4 healthy control: one exact 2027 fee agrees', r.c.year===2027&&r.d.year===2027, show(r))
r=await run([],39000)
ok('C5 healthy control: an amount with no option stays "year not stated" on both', r.c.year===null&&r.d.year===null, show(r))
r=await run([o(2027,'total_indicative',120000)],null)
ok('C6 healthy control: a whole-course total is never a yearly fee on either', r.c===null&&r.d===null)
r=await run([o(2027,'indicative_annual',42565)],42565,2027)
ok('C7 DEFECT reproduced: a search for the 2027 fee finds none for an indicative 2027 fee', r.c===null, 'card fee null, so the course falls to "No 2027 fee published"')
console.log('\nTrap for the correction: the budget test')
const bud=async f=>(await db.query(`select portal.budget_ok($1,45000,null,'AUD') b`,[JSON.stringify(f)])).rows[0].b
ok('B1 today an indicative fee passes "under 45,000" (it is mislabelled annual)', await bud((await run([o(2027,'indicative_annual',42565)],42565)).c)===true)
ok('B2 REGRESSION RISK: with primary_fee_v1 dropped in alone, the same course fails the budget filter', await bud((await run([o(2027,'indicative_annual',42565)],42565)).d)===false)
// the corrected pair: shared function for the fee, and the budget test accepting both yearly bases
const fixedBl=bl.replaceAll(`f.fee->>'basis' = 'annual'`,`f.fee->>'basis' in ('annual', 'indicative_annual')`)
await db.exec(`create function portal.budget_fix(fee jsonb,v_budget numeric,v_budget_min numeric,v_budget_cur text) returns boolean language plpgsql as $x$ begin return (select ${fixedBl} from (select fee) f); end $x$;`)
const fx=async f=>(await db.query(`select portal.budget_fix($1,45000,null,'AUD') b`,[JSON.stringify(f)])).rows[0].b
ok('B3 corrected pair: the indicative fee passes under 45,000', await fx((await run([o(2027,'indicative_annual',42565)],42565)).d)===true)
ok('B4 corrected pair: an indicative fee over the budget still fails', await fx((await run([o(2027,'indicative_annual',52000)],52000)).d)===false)
ok('B5 corrected pair: a course whose 2027 fee is over budget no longer passes on its 2026 fee', await fx((await run([o(2026,'annual',44000),o(2027,'annual',47000)],47000)).d)===false && await bud((await run([o(2026,'annual',44000),o(2027,'annual',47000)],47000)).c)===true)
console.log(`\n${fail?fail+' FAILED':'all expectations met'}`); process.exit(fail?1:0)
