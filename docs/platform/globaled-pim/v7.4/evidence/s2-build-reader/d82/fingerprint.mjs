// What makes a container proof "rules_changed"? Real snapshot function, real container checks, invented pages.
import { compare, db, rule, RULES, snapshot, P, Y, d74Proof, W } from './equiv.mjs'; import { CASES } from './cases.mjs'
process.on('uncaughtException',e=>{console.error('ERR',e.message);process.exit(1)})
await db.exec(`insert into catalogue.courses(id,provider_id,lifecycle_status,duration_unit) values ('00000000-0000-0000-0000-0000000000c9','${P}','active','years')`)
const sha=async()=>(await db.query('select security.d74_rules_sha_v1($1,$2) s',[P,Y])).rows[0].s
import {migrations,fullDefs} from './live-bodies.mjs'; await db.exec(fullDefs(migrations(W+'/supabase/migrations'))['security.d74_rules_sha_v1'].at(-1).sql)
const rowsOf=(r)=>{ const o={}; for(const x of r) (o[x.field]??=[]).push(x.label+'|'+x.k+'|'+x.rb); return Object.fromEntries(Object.entries(o).map(([f,v])=>[f,JSON.stringify(v)])) }
const s0=await sha(), base=rowsOf(await compare(CASES)); let bad=0
const changes=[['a fee wording is added','fees','period_patterns',v=>[...v,'module=per[[:space:]]+module'],'fees'],['an intake date format is added','intakes','date_formats',v=>[...v,'FMMonth FMDD, YYYY'],'intakes'],['an English end name is added','english','ielts_block_end_names',v=>[...v,'OET'],'english'],['a duration unit word is added','all','duration_unit_words',v=>[...v,'weeks=weeks'],'duration']]
for(const [t,f,k,fn,own] of changes){ const v=RULES.find(r=>r[0]===f&&r[1]===k)[2]; await rule(f,k,fn(v)); const s1=await sha(), now=rowsOf(await compare(CASES)); const ch=Object.keys(base).filter(x=>base[x]!==now[x])
  console.log(`${t}: fingerprint ${s1===s0?'same':'CHANGED for all five fields'}; proof outcomes changed in: ${ch.join(', ')||'none'} (the rule belongs to ${own})`); if(s1===s0) bad++; await rule(f,k,v) }
console.log('rules put back: fingerprint same again',await sha()===s0)
await db.exec(`insert into pipeline.calendar_qualify_decisions values('${P}','approved',null,2028)`); console.log('a calendar is approved: fingerprint',await sha()===s0?'same':'CHANGED for all five fields'); await db.exec('truncate pipeline.calendar_qualify_decisions')
// the two sides take the year context from different places
const yA=[{source:'text',re:'{year} fees'}], yB=[{source:'text',re:'{year} courses'}]
await db.query(`insert into pipeline.uni_adapter_mapping_versions values($1,5,$2),($1,6,$3)`,[P,JSON.stringify({year_context:yA}),JSON.stringify({year_context:yB})]); await db.query(`insert into pipeline.mapping_module_state values($1,'fees',5),($1,'intakes',6)`,[P])
const job=async m=>(await db.query(`select security.d74_proof_snapshot_v1($1,$2,(select mapping->'year_context' from pipeline.uni_adapter_mapping_versions where version=$3))->>'rules_sha' s`,[P,Y,m])).rows[0].s
for(const m of [5,6]) console.log(`job read with mapping v${m} (active for ${m===5?'fees':'intakes'}): gate says`,await job(m)===await sha()?'candidates':'rules_changed, on a reading made this minute')
// patterns the container cannot translate
console.log('\npatterns the container does not translate, so the database proves the page:'); const s=await snapshot(), page='2027 annual tuition fee A$30,000', out={international_view:true,fee:{amount:'30000',period:'year',year:2027,quote:page}}
for(const [n,rx] of [['ordinary \\m…\\M words','\\m(annual)\\M'],['[[:space:]] class','annual[[:space:]]+tuition'],['***: director','***:annual'],['equivalence class','[[=a=]]nnual'],['\\Z end','annual\\Z'],['back reference','(a)nn\\1'],['look-ahead','annual(?=[[:space:]])']]) { const r=d74Proof(out,page,'https://u.invalid/c',{...s,fees:{...s.fees,basis_rx:rx}}).rows[0]; console.log('  ',n.padEnd(24),r.portable?'proved in the container':'NOT PORTABLE: '+r.why) }
