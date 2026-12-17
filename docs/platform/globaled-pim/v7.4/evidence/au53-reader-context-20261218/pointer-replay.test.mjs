// Scope fixtures are synthetic. No database queries or job submission.
import {test} from 'node:test'
import assert from 'node:assert/strict'
import {planPass} from './passes.mjs'
import {shadowRead} from './field-context.mjs'
const item=(provider,module,field=module)=>{
 const x={provider,module,key:provider+'/'+field+'/offering',year:2027,role:'course',view:'international'}
 return {...x,active:{provider,module,version:4,digest:'content',view:x.view},image:'build',actualImage:'build',
   history:[],applyState:'none',guard:'clear',authorised:true,dependency:'link',gate:'policy',
   source:{...x,id:'stored',hash:'sha',approved:true,roleAllowed:true}}
}
test('identical field content under a newer version never schedules another read',()=>{
 const x=item('p','fees')
 const previous=planPass(x).identity
 const moved={...x,previous,active:{...x.active,version:5}}
 assert.equal(planPass(moved).reason,'unchanged')
 for(const change of [{active:{...moved.active,digest:'revised'}},{dependency:'link2'},
     {source:{...x.source,hash:'new'}},{gate:'policy2'}])
   assert.equal(planPass({...moved,...change}).action,'read_stored')
})
test('legacy seeds require independent comparison even when old digest is populated',()=>{
 const x=item('p','intakes')
 for(const previous of ['untagged','a'.repeat(64),'field-v1:abc','field-v2:invalid']){
   assert.equal(planPass({...x,previous}).reason,'await_comparable_evidence')
   assert.equal(planPass({...x,previous,legacyEqual:true}).reason,'baseline_only')
   assert.equal(planPass({...x,previous,legacyEqual:false}).action,'read_stored')
 }
 assert.equal(planPass({...x,previous:planPass(x).identity,previousSchema:'field-v1'}).reason,'await_comparable_evidence')
})
test('version-only read suppression does not validate a stale manifest',()=>{
 const x=item('p','fees')
 const page={id:'page',hash:'sha',text:'body',url:'https://example.invalid'}
 const r=shadowRead([x.active],{...x,page,binding:{...x,...page,approved:true},
   snapshot:{...x.active,version:3,mapping:{version:3}}},()=>{throw Error('reader must not run')})
 assert.equal(r.hold,'context_mismatch')
})
test('53 providers, 10 fields, one semantic change: only that field rereads',()=>{
 const data=[]
 for(let n=0;n<53;n++)for(let j=0;j<10;j++){
   const x=item('p'+n,'module'+j%4,'field'+j)
   data.push({...x,previous:planPass(x).identity,active:{...x.active,version:5}})
 }
 assert.equal(new Set(data.map(x=>x.previous)).size,530)
 data[17].active.digest='changed'
 data[18].paused=true
 data[19].applyState='unknown'
 const results=data.map(planPass)
 assert.deepEqual(results.flatMap((r,i)=>r.action==='read_stored'?[i]:[]),[17])
 assert.equal(results[18].reason,'protected')
 assert.equal(results[19].reason,'reconcile_receipt')
})
