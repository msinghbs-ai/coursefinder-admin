// Disposable fixture only. Scope: PC-V74-PARALLEL-01, F-OPS.07.
// Input manifests from Pilot commit 438a601ff038dedd13c5c89ec81dfeb9eb614284,
// paths snapshots/20261215-{1312-run118,1316-run119,1320-run121}/manifest.json;
// save as <directory>.json adjacent to this test. main/ and draft/ contain exact
// src/ui-v1/StudySearchCoverage/{report.js,coverage.js,index.jsx} at
// c0267ba15d0729b2eb13433c994371510561968b and 7d0ff6fb2c5238d76302a5852d74fa41ec9f921a.
// No HTTP, no database, no screenshot interpretation. Node --test.
import {test} from 'node:test'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {readDashboard as main} from './main/report.js'
import {readDashboard as draft} from './draft/report.js'
const read = name => readFileSync(new URL(name,import.meta.url),'utf8')
const hash = name => {let x=read(name);return createHash('sha1').update('blob '+Buffer.byteLength(x)+'\0'+x).digest('hex')}
const manifests = [
 ['20261215-1312-run118.json','eacee91624d01dc66230ab164749d613a2e09774'],
 ['20261215-1316-run119.json','2a65f886a55ce8c1658402eebb0b8dcb066d698e'],
 ['20261215-1320-run121.json','a54be5537f803ea4d7c16b8e10798cc7b6958702']
]
const sources = [
 ['main/report.js','423478bf21247a72aa170669ba8596ff9cf60242'],
 ['main/coverage.js','c7b42bffb878441ab9db53469b4b93f15e1b38ba'],
 ['main/index.jsx','b1a80f099c2e58466750a62049a579f070deca66'],
 ['draft/report.js','226c0497952e41ed5acb19e77a14a040fcdedcbe'],
 ['draft/coverage.js','0df233f9d1fdd0bd3bd21ee448a4cb841c0d5efb'],
 ['draft/index.jsx','cce839d668b0448e18d18d78280ca83875802677']
]
for (const [path,sha] of [...manifests,...sources]) assert.equal(hash(path),sha)
const [initial,failed,recovery] = manifests.map(([path])=>JSON.parse(read(path)))
const failures = m=>m.screens.flatMap((s,i)=>s.console_errors.filter(x=>/status of 500/.test(x)).map(x=>({screen:i,route:s.route,action:s.action,error:x,endpoint:null,correlation:s.diag??null})))
test('actual run118 has one queues 500 and no coverage 500',()=>{
  assert.deepEqual(failures(initial).map(x=>[x.route,x.action]),[['platform-health','Queues']])
})
test('actual run119 has one 500 and two unclicked actions, not three failures or three attempts',()=>{
  assert.equal(failures(failed).length,1)
  assert.deepEqual(failed.screens.map(s=>s.clicked),[true,false,false])
  assert.equal(failed.screens[0].route,'coverage')
})
test('actual run121 recovery has all three clicked, no 500, and correct closed-hour label',()=>{
  assert.equal(failures(recovery).length,0)
  assert.ok(recovery.screens.every(s=>s.clicked))
  assert.equal(recovery.screens[1].action,'23:00 AEDT')
})
test('actual error has no endpoint, section, code, request ID, or server duration; capture clock is not commit clock',()=>{
  for(const x of [...failures(initial),...failures(failed)]){
    assert.equal(x.endpoint,null); assert.equal(x.correlation,null)
    assert.equal(x.error,'Failed to load resource: the server responded with a status of 500 ()')
  }
  assert.ok(Date.parse(initial.captured_at)<Date.parse(failed.captured_at))
  assert.ok(Date.parse(failed.captured_at)<Date.parse(recovery.captured_at))
  assert.equal(failed.screens[0].settle_ms,11135)
})
const at='2026-12-15T13:16:00.000Z'
function fixture(){
  const regions=[{iso:'AU',name:'Australia',currency:'AUD',tracked:true}]
  const cohorts=['dashboard','international'].map(scope=>({scope,country:'AU',yr:2027,courses:2,measured_at:at,report_rows:2,provider_id:'11111111-1111-1111-1111-111111111111'}))
  return {
    coverage:cohorts.map((r,i)=>({...r,kind:'university',display_name:'Fixture',cricos:'T01',complete:1,priority_complete:1,filled:[2,2,1,2,2,2,2],last_gaps:[0,0,1,0,0,0,0],core:[2,1,2],core_last:[0,1,0],matrix_signal:0,matrix_last:0,regions:i?null:regions})),
    readers:cohorts.map(r=>({...r,readers:Array(7).fill('Partial'),cycle_copies:2,fields_results:1,fee_rule:false,schedules:1,intake_rule:true,calendar_year:null,entry_sources:1})),
    activity:cohorts.map(r=>({...r,activity:[]}))
  }
}
const sections=['coverage','readers','activity']
function client(fault,code='HTTP500', calls=[]){
 const result=fixture()
 return {rpc(name,{p_section}){
   assert.equal(name,'admin_course_delivery_v1'); calls.push(p_section)
   return {async abortSignal(){return fault===p_section?{error:{code,message:'HTTP 500'}}:{data:result[p_section]}}}
 }}
}
const run=(fn,fault,code,calls,rank=6)=>fn(client(fault,code,calls),new AbortController().signal,rank)
test('actual main reporter has three equally plausible indistinguishable failed RPC sections',async()=>{
  for(const section of sections) await assert.rejects(run(main,section),e=>e.code==='HTTP500'&&e.message==='HTTP 500'&&!e.section)
  assert.match(read('main/index.jsx'),/Refresh incomplete\. Retry in a moment\./)
})
test('exact draft isolates readers 500 and keeps valid coverage and activity',async()=>{
  const r=await run(draft,'readers');assert.deepEqual(r.availability,{readers:false,activity:true});assert.equal(r.rows[0].courses,2)
})
test('exact draft isolates activity 500 and keeps valid coverage and readers, no activity claim',async()=>{
  const r=await run(draft,'activity');assert.deepEqual(r.availability,{readers:true,activity:false});assert.equal(r.times[2],null)
})
test('exact draft cannot recover authoritative coverage 500 even if both optional calls succeed',async()=>{
  await assert.rejects(run(draft,'coverage'),e=>e.code==='HTTP500')
})
test('exact draft preserves permission failure even if other calls succeed',async()=>{
  for(const section of sections)await assert.rejects(run(draft,section,'42501'),e=>e.denied===true)
})
test('lower rank does not request optional data; synthetic optional failing section irrelevant',async()=>{
  for(const fn of [main,draft]){
    const calls=[];const r=await run(fn,'readers','HTTP500',calls,3);assert.deepEqual(calls,['coverage']);assert.equal(r.operational,false)
  }
})
test('healthy main and draft return same authoritative coverage and no error',async()=>{
  const a=await run(main),b=await run(draft)
  assert.deepEqual(a.rows.map(r=>[r.provider_id,r.scope,r.courses,r.complete]),b.rows.map(r=>[r.provider_id,r.scope,r.courses,r.complete]))
})
test('draft still discards rejected optional section attribution, absent section error is unknown not root-cause proof',async()=>{
  const r=await run(draft,'activity');assert.equal(r.availability.activity,false)
  assert.equal(r.error,undefined);assert.equal(r.sectionErrors,undefined)
})
