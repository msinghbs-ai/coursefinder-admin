import test from 'node:test'
import assert from 'node:assert/strict'
import {verifyCycles} from './cycles.mjs'

// Disposable fixtures. Production requires a verifier backed by trusted keys.
const open=run=>({writer:'writer',reviewer:'reviewer',run})
const clock=i=>'2026-12-18T00:00:0'+i+'.000003Z'
function fixture(i) {
  const id='run'+i, key='U/fees/'+i
  const row={code:'C'+i,key,guard:'clear',target:42,before:null,canonical:42,website:42,zoho:42}
  const receipt={id:'r'+i,key,before:null,after:42,appliedAt:clock(i)}
  const scope={provider:'U',field:'fees',reader:'v1',expectedReader:'v1',gate:'g',expectedGate:'g',
    image:'b',expectedImage:'b',expectedKeys:[key],rows:[row],receipts:[receipt]}
  return {id,delivery:'release',since:clock(i-1),until:clock(i),completed:true,unattended:true,
    interventions:0,dbMs:10,costUsd:0,failures:0,selected:1,applied:1,scopes:[scope]}
}
const idle=i=>({...fixture(i),selected:0,applied:0,scopes:[]})
test('two receipt-backed cycles and an independent zero-action turn',()=>{
  const x=verifyCycles([fixture(1),idle(2),fixture(3)],open)
  assert.ok(x.ok)
  assert.equal(x.productive,2)
  assert.equal(x.zeroAction,1)
  assert.equal(x.cycles[0].scopes[0].counts.firstFills,1)
  assert.equal(verifyCycles([fixture(1),idle(2)],open).ok,false)
})
test('unverified and self-certified envelopes fail',()=>{
  for(const fn of [()=>{throw Error()},run=>({writer:'u',reviewer:'u',run}),run=>run])
    assert.equal(verifyCycles([fixture(1),fixture(2)],fn).ok,false)
})
for(const [name,mutate] of Object.entries({
  repeatedRun:r=>r.id='run1',overlap:r=>r.since=clock(0),failed:r=>r.failures=1,
  manual:r=>r.interventions=1,startedOnly:r=>r.completed=false,unknownSpend:r=>delete r.costUsd,
  missingDb:r=>r.dbMs=-1,otherRelease:r=>r.delivery='other',missingScope:r=>r.selected=2,
  duplicateLine:(r,s)=>s.receipts[0].id='r1',priorWindow:(r,s)=>s.receipts[0].appliedAt=r.since,
  imageDrift:(r,s)=>s.image='old',readerDrift:(r,s)=>s.reader='old',gateDrift:(r,s)=>s.gate='old',
  repeatFill:(r,s)=>s.expectedKeys[0]=s.rows[0].key=s.receipts[0].key='U/fees/1',
  missingReceipt:(r,s)=>s.receipts=[],staleZoho:(r,s)=>s.rows[0].zoho=null,
  staleWebsite:(r,s)=>s.rows[0].website=null
})) test('hold '+name,()=>{
  const r=fixture(2)
  mutate(r,r.scopes[0])
  const result=verifyCycles([fixture(1),r],open)
  assert.equal(result.ok,false)
  assert.equal(result.cycles[1].status,'hold')
})
