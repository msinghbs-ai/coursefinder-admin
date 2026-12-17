import test from 'node:test'
import assert from 'node:assert/strict'
import {planPass,planWindow,compareField} from './passes.mjs'
import {recogniseTemplate} from './templates.mjs'
import {proposeRepair} from './repair.mjs'
import {createHash} from 'node:crypto'
const key={provider:'mel',key:'offering',module:'fees',year:2027}
const scope={...key,role:'course',view:'international'}
const source={...scope,id:'page',hash:'hash',approved:true,roleAllowed:true}
const active={...scope,version:30,digest:'active'}
const one={...scope,guard:'clear',applyState:'none',authorised:true,dependency:'dep',
  active,source,history:[],gate:'gate',image:'image',actualImage:'image',code:'045532M'}
const schedule={...key,scope:'6',format:'pdf',code:one.code,currency:'AUD',period:'semester'}
const central={request:{...schedule,applyState:'none',exceptionsCleared:true,authorised:true},
  rows:[{...schedule,id:'pdf',hash:'hash2',locator:'6a',approved:true,audience:'international',
    audienceProved:true,amount:13000}]}
const advance=(x,outcome='no_match')=>({...x,history:[...x.history,{...planPass(x),outcome}]})
test('course then approved schedule, unchanged alternate never reread',()=>{
 const x={...one,central}
 const y=advance(x),z=advance(y)
 assert.equal(planPass(x).pass,1)
 assert.equal(planPass(y).source.amount,13000)
 assert.equal(planPass(y).pass,2)
 assert.equal(planPass(z).action,'hold')
 assert.equal(planPass(advance(y,'candidate')).action,'verify_existing_candidate')
 assert.equal(planPass({...z,central:null}).reason,'stale_alternate')
 assert.equal(planPass({...y,central:{...central,request:{...central.request,applyState:'unknown'}}}).reason,'reconcile_receipt')
})
test('real module chain with synthetic labels ends at independent shadow review',()=>{
 const template=recogniseTemplate({...scope,text:'Tuition fees'}).fingerprint
 const slot='fee_label',panel='p'
 const context={...active,scope:{...scope,template,slot,audience:scope.view},image:one.image,
   gate:one.gate,panel,rules:['Annual'],supported:['Tuition fees']}
 const cases=['Tuition fees 1','Tuition fees 2','Domestic 3'].map((text,i)=>({
   scope:context.scope,panel,text,id:String(i),reviewer:'coord',split:['train','validation','negative'][i],
   sha256:createHash('sha256').update(text).digest('hex'),expected:i<2?[text]:[]}))
 const {draft}=proposeRepair({active:context,current:context,cases,author:'build',
   read:(text,rules)=>rules.some(r=>text.startsWith(r))?[text]:[]})
 assert.ok(draft)
 const x={...one,central,template,slot,panel,draft}
 const z=advance(advance(x))
 assert.equal(planPass(z).pass,3)
 assert.equal(planPass(z).action,'shadow_only')
 assert.equal(planPass(advance(z,'candidate')).reason,'shadow_review')
 assert.equal(planPass({...z,panel:'changed'}).action,'hold')
 assert.equal(planPass(advance({...x,central:null})).action,'shadow_only')
})
test('no full-cohort invalidation from hash rollout',()=>{
 assert.equal(compareField(null,'new',true),'baseline_only')
 assert.equal(compareField(null,'new',false),'changed')
 assert.equal(compareField(null,'new'),'await_comparable_evidence')
 const old=planPass(one).identity
 assert.equal(planPass({...one,previous:old}).reason,'unchanged')
 assert.equal(planPass({...one,previous:old,dependency:'different'}).pass,1)
 assert.equal(planPass({...one,legacy:true}).action,'hold')
 assert.equal(planPass({...advance(one),gate:'different'}).reason,'stale_history')
})
test('bounded window isolates repeated, malformed, protected and uncertain items',()=>{
 const fixture=i=>({...one,key:String(i),source:{...source,key:String(i)}})
 const window=[one,one,{...fixture(2),applyState:'lost'},{...fixture(3),locked:true},
   {...fixture(4),actualImage:'stale'},null,fixture(5)]
 assert.throws(()=>planWindow(window,6))
 const r=planWindow(window,7)
 assert.deepEqual(r.map(x=>x.reason||x.action),['duplicate_key','duplicate_key','reconcile_receipt',
   'protected','image_mismatch','reconcile_receipt','read_stored'])
})
test('unrelated provider, hash reuse and denied roles never cause another pass',()=>{
 for (const change of [{provider:'other'},{hash:'hash'},{approved:false},{roleAllowed:false},{year:2026}])
   assert.equal(planPass({...advance(one),alternates:[{...source,id:'new',hash:'different',...change}]}).action,'hold')
})

test('legacy digest present, unchanged or unknown, must not enqueue a read',()=>{
 for(const flags of [{legacy:true},{previousSchema:'prior'}]) {
   const x={...one,...flags,previous:'old'}
   assert.equal(planPass(x).reason,'await_comparable_evidence')
   assert.equal(planPass({...x,legacyEqual:true}).reason,'baseline_only')
   assert.equal(planPass({...x,legacyEqual:false}).action,'read_stored')
 }
})
test('alternate must retain explicit scope and clear source-level restrictions',()=>{
 const alt={...source,id:'other',hash:'other'}
 const run=change=>planPass({...advance(one),alternates:[{...alt,...change}]})
 assert.equal(run({}).pass,2)
 for(const change of [{view:'domestic'},{view:undefined},{conditional:true},{held:true},{locked:true},
  {audience:'domestic'},{exception:true},{applyState:'unknown'},{guard:'held'},{role:'central'}])
   assert.equal(run(change).action,'hold')
})
