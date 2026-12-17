// Node 24. Use local copies of the pinned Pilot readers as reader.mts and ond.mts.
import fs from 'node:fs'
import assert from 'node:assert/strict'
import {nextStep,deadlineDraft} from './maintenance.mjs'
import {scopedDeadlineRows} from './reader.mts'
import {readFields} from './ond.mts'
const input=f=>JSON.parse(fs.readFileSync(f,'utf8'))
const {pages,maps}=input('feecases.json')
const {au,ms,sample,observations,lines}=input('au.json')
const page8=input('pages8.json')
assert.equal(new Set(au.map(x=>x.code)).size,53)
assert.equal(new Set(au.map(x=>x.id)).size,53)
const csv=['cricos,fees_version,intakes_version,view_diff,samples,page_text,field_results,fee_version_review,intake_version_review,observed_view_refusals,action']
for (const x of au) {
 const cfg=ms.filter(r=>r.code===x.code)
 const f=cfg.find(r=>r.module==='fees'),i=cfg.find(r=>r.module==='intakes')
 const ids=new Set(sample.filter(r=>r.code===x.code).map(r=>r.eid))
 const obs=observations.filter(r=>r.p===x.id&&ids.has(r.eid))
 const missing=['fees','intakes'].filter(m=>!cfg.some(r=>r.module===m&&r.v===x.pointers?.[m]))
 const diff=f&&i&&f.view_hash!==i.view_hash
 const review=m=>!m?'NA':obs.filter(r=>r.v&&Number(r.v)!==m.v).length
 const action=[...missing.map(m=>'check_scope_'+m),...(diff?['split_view_context']:[]),
   ...(f&&i&&f.v!==i.v?['pin_each_module']:[]),...(!obs.length?['need_sample']:[])].join('|')||'verify_digest_before_reuse'
 csv.push([x.code,f?.v,i?.v,diff?'yes':f&&i?'no':'NA',ids.size,lines.filter(l=>ids.has(l.e)).length,obs.length,
   review(f),review(i),obs.filter(o=>o.fee_status==='not_international_view').length,action].join(','))
}
fs.writeFileSync('AU53-context.csv',csv.join('\n')+'\n')
const mel=au.find(x=>x.code==='00116K')
const f=maps.find(m=>m.version===mel.pointers.fees),i=maps.find(m=>m.version===mel.pointers.intakes)
for(const p of pages) {
 const bad=readFields(p.t,i,2027,p.u), good=readFields(p.t,f,2027,p.u)
 assert.equal(bad.fee_status,'not_international_view')
 assert.equal(good.international_view,true)
 assert.equal(good.fee_status,'read')
 assert.equal(good.fee.amount,p.e.startsWith('18c26436')?50720:33376)
 const domestic=readFields(p.t.replace(/showing fees for international students/gi,'showing fees for domestic students'),f,2027,p.u)
 assert.equal(domestic.international_view,false)
}
const cfg={intakes:{date_formats:mel.fm},deadline:{due_phrases:mel.due,audience_markers:mel.audience||[]}}
const cases=fs.readFileSync('mel.csv','utf8').trim().split(/\r?\n/).slice(1).map(s=>{
 const a=s.split(',')
 return {code:a[0],month:Number(a[3].slice(5,7)),date:a[5],qualified:a[6]==='QUALIFIED',e:a[7],hash:a[8],text:a.slice(9).join(',')}
})
const d=deadlineDraft(scopedDeadlineRows,cfg,cases,2027)
console.log(d)
assert.equal(d.before,58);assert.equal(d.after,66);assert.deepEqual(d.unexpected,[])
assert.deepEqual(d.draft,['applications? due','- applications close'])
const shadow={...cfg,deadline:{...cfg.deadline,due_phrases:d.draft}}
const run=(t,c)=>scopedDeadlineRows(t,null,2027,c)
assert.equal(page8.length,8)
assert.equal(new Set(page8.map(p=>p.e)).size,8)
for(const p of page8) {
 const hits=cases.filter(x=>x.qualified&&x.e===p.e&&x.hash===p.h)
 assert.ok(hits.length)
 const a=run(p.t,cfg),b=run(p.t,shadow)
 const key=r=>JSON.stringify([r.fact.intake_year,r.fact.intake_month,r.fact.date])
 const extra=b.filter(r=>!a.some(t=>key(t)===key(r)))
 assert.ok(a.every(x=>b.some(y=>y.ordinal===x.ordinal&&key(x)===key(y))))
 const broad=run(p.t,{...cfg,deadline:{due_phrases:[...mel.due,'applications close']}})
 assert.equal(broad.length,2)
 assert.equal(broad.filter(x=>x.fact.intake_month===2).length,1)
 assert.equal(b.length,1)
 assert.equal(extra.length,1)
 assert.ok(extra.every(r=>hits.some(c=>c.month===r.fact.intake_month&&c.date===r.fact.date&&r.fact.intake_year===2027)&&Object.values(r.checks).every(Boolean)))
}
for(const t of ['Start year 2027 (February intake) applications close 2 January 2027','Mid-Year (July intake) - applications close 31 May 2027','Mid-Year 2027 (July intake) domestic - applications close 31 May 2027','Mid-Year 2027 (July 2026 intake) - applications close 31 May 2027','Mid-Year (July intake) applications close 31 May 2027','Mid-Year 2027 (July intake) domestic applications close 31 May 2027','Mid-Year 2027 (July 2026 intake) applications close 31 May 2027','Applications close 31 May 2027'])assert.equal(run(t,shadow).length,0)
const x={key:'course:2027:offering',provider:'p',module:'fees',active:{version:4,digest:'r'},gate:'g',build:'b',dependencies:'d',source:{id:'source',hash:'h',approved:true},authorised:true}
const a=nextStep(x)
assert.equal(a.pass,1)
assert.equal(nextStep({...x,read:{signed:true,fingerprint:a.fingerprint,candidate:true,actualImage:'b'}}).action,'verify_existing_candidate')
assert.equal(nextStep({...x,protected:true}).action,'hold')
assert.equal(nextStep({...x,uncertainWrite:true}).reason,'reconcile_receipt')
assert.equal(nextStep({...x,attempts:[a.fingerprint]}).action,'hold')
const alt={provider:'p',key:x.key,module:'fees',approved:true,roleAllowed:true,id:'central',hash:'h2'}
const second=nextStep({...x,attempts:[a.fingerprint],alternates:[alt]})
assert.equal(second.pass,2)
assert.equal(nextStep({...x,attempts:[a.fingerprint],alternates:[{...alt,key:'wrong'}]}).action,'hold')
const third=nextStep({...x,attempts:[a.fingerprint,second.fingerprint],draft:{digest:'draft',parent:a.fingerprint,qualifiedForShadow:true}})
assert.equal(third.action,'shadow_only');assert.equal(third.pass,3)
assert.equal(nextStep({...x,attempts:[a.fingerprint,second.fingerprint,third.fingerprint]}).reason,'pass_budget_exhausted')
console.log('PASS')
