// PC-V74-PARALLEL-01 / F-OPS.07: disposable exact-source reproduction and
// interface proposal, NOT a Pilot patch. No HTTP, no SQL, no real credentials.
// Inputs: exact src/ui-v1/StudySearchCoverage/{report.js,coverage.js,index.jsx}
// in main/ at c0267ba15d0729b2eb13433c994371510561968b and draft/ at
// 7d0ff6fb2c5238d76302a5852d74fa41ec9f921a. Node ESM, node --test.
import {test} from 'node:test'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {readDashboard as main} from './main/report.js'
import {readDashboard as draft} from './draft/report.js'
const pin = {
 'main/report.js':'423478bf21247a72aa170669ba8596ff9cf60242',
 'main/coverage.js':'c7b42bffb878441ab9db53469b4b93f15e1b38ba',
 'main/index.jsx':'b1a80f099c2e58466750a62049a579f070deca66',
 'draft/report.js':'226c0497952e41ed5acb19e77a14a040fcdedcbe',
 'draft/coverage.js':'0df233f9d1fdd0bd3bd21ee448a4cb841c0d5efb',
 'draft/index.jsx':'cce839d668b0448e18d18d78280ca83875802677'
}
const src=Object.fromEntries(Object.entries(pin).map(([path,sha])=>{
 const s=readFileSync(new URL(path,import.meta.url),'utf8')
 assert.equal(createHash('sha1').update('blob '+Buffer.byteLength(s)+'\0'+s).digest('hex'),sha)
 return [path,s]
}))
const sections=['coverage','readers','activity']
const recognized=['42501','PGRST301','PGRST303']
const at='2026-12-15T15:18:00.000Z'
function fixture(){
 const regions=[{iso:'AU',name:'Australia',currency:'AUD',tracked:true}]
 const keys=['dashboard','international'].map(scope=>({scope,country:'AU',yr:2027,courses:2,measured_at:at,report_rows:2,provider_id:'11111111-1111-1111-1111-111111111111'}))
 return {
  coverage:keys.map((r,i)=>({...r,kind:'university',display_name:'Synthetic',cricos:'T01',complete:1,priority_complete:1,filled:[2,2,1,2,2,2,2],last_gaps:[0,0,1,0,0,0,0],core:[2,1,2],core_last:[0,1,0],matrix_signal:0,matrix_last:0,regions:i?null:regions})),
  readers:keys.map(r=>({...r,readers:Array(7).fill('Partial'),cycle_copies:2,fields_results:1,fee_rule:false,schedules:1,intake_rule:true,calendar_year:null,entry_sources:1})),
  activity:keys.map(r=>({...r,activity:[]}))
 }
}
// Mocks exercise potential envelope shapes; not evidence that the installed client
// or live gateway currently produces any of them. Never read a raw response body.
function mock(fault, envelope, calls=[], normalise=x=>x){
 const f=fixture()
 return {rpc(name,{p_section}){
  assert.equal(name,'admin_course_delivery_v1');calls.push(p_section)
  return {async abortSignal(){
   return normalise(p_section===fault?envelope:{status:200,data:f[p_section],error:null})
  }}
 }}
}
const error=(status,code='')=>({status,data:null,error:{code,message:'Synthetic rejected request'}})
const run=(fn,section,envelope,rank=6,calls=[],normalise)=>fn(mock(section,envelope,calls,normalise),new AbortController().signal,rank)
const denied=e=>e.denied===true

// Proposed existing client adapter: explicit structured deny codes OR numeric HTTP
// 401/403; do not infer denial from text or treat generic 5xx/429 as authorization.
// Only the minimal safe code is handed to the existing denied path. No new request.
function permissionFence(response){
 if ([401,403].includes(response.status)||recognized.includes(response.error?.code))
  return {data:null,error:{code:'42501',message:'Access required'},status:response.status}
 return response
}

test('exact main and draft keep only error, losing outer status; UI treats typed denial separately from warning',()=>{
 for(const kind of ['main','draft']){
  assert.match(src[kind+'/report.js'],/const \{data, error\} = await client\.rpc/)
  assert.match(src[kind+'/report.js'],/if \(error\) throw error/)
  assert.match(src[kind+'/index.jsx'],/if \(error\?\.denied\) \{[\s\S]{0,100}setReport\(null\)/)
  assert.match(src[kind+'/index.jsx'],/else \{\s*setWarning\('Refresh incomplete/)
 }
})
test('exact main and draft recognize all existing deny codes, every requested section',async()=>{
 for(const fn of [main,draft])for(const s of sections)for(const code of recognized)
  await assert.rejects(run(fn,s,error(500,code)),denied)
})
test('exact draft accepts coverage/other optional section when readers has outer-only HTTP 401',async()=>{
 const r=await run(draft,'readers',error(401))
 assert.deepEqual(r.availability,{readers:false,activity:true})
 assert.equal(r.rows[0].courses,2)
})
test('exact draft accepts coverage/readers when activity has outer HTTP 403 and generic code',async()=>{
 const r=await run(draft,'activity',error(403,'GATEWAY_DENIED'))
 assert.deepEqual(r.availability,{readers:true,activity:false})
 assert.ok(r.rows[0].readers)
})
test('exact main/draft mandatory outer-only 401 or 403 is a generic rejection, not denial',async()=>{
 for(const fn of [main,draft])for(const status of [401,403])
  await assert.rejects(run(fn,'coverage',error(status)),e=>!e.denied&&e.code===''&&e.status===undefined)
})
test('exact main optional outer-only 403 also takes generic rejection path',async()=>{
 await assert.rejects(run(main,'activity',error(403)),e=>!e.denied&&e.status===undefined)
})
test('proposal explicit status denies all requested sections, including all five mock response shapes',async()=>{
 for(const fn of [main,draft])for(const s of sections)
  for(const e of [error(401),error(403),error(403,'GATEWAY_DENIED'),error(401,'PGRST302'),{status:403,data:fixture()[s],error:null}])
   await assert.rejects(run(fn,s,e,6,[],permissionFence),denied)
})
test('proposal recognizes structured code even when HTTP status is absent',async()=>{
 for(const code of recognized)await assert.rejects(run(draft,'readers',{data:null,error:{code}},6,[],permissionFence),denied)
})
test('proposal keeps generic timeout/429/500/503 optional failure unavailable rather than losing coverage',async()=>{
 for(const e of [error(429,'RATE_LIMIT'),error(500),error(503),error(500,'57014')]){
  const r=await run(draft,'activity',e,6,[],permissionFence)
  assert.deepEqual(r.availability,{readers:true,activity:false})
  assert.equal(r.times[2],null)
 }
})
test('proposal does not guess authorization from an error message or absent status',async()=>{
 const r=await run(draft,'readers',{data:null,error:{code:'UNKNOWN',message:'401 in untrusted text'}},6,[],permissionFence)
 assert.deepEqual(r.availability,{readers:false,activity:true})
})
test('proposal does not turn an authoritative 500 into success',async()=>{
 await assert.rejects(run(draft,'coverage',error(500),6,[],permissionFence),e=>!e.denied)
})
test('rank 3 requests only coverage and applies same status fence',async()=>{
 const calls=[]
 await assert.rejects(run(draft,'coverage',error(401),3,calls,permissionFence),denied)
 assert.deepEqual(calls,['coverage'])
})
test('healthy result unchanged and exact number of requests preserved',async()=>{
 const calls=[]
 const original=await run(draft,null,null), fenced=await run(draft,null,null,6,calls,permissionFence)
 assert.deepEqual(original,fenced)
 assert.deepEqual(calls,sections)
})
