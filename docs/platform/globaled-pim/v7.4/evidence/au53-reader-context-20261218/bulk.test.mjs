import test from 'node:test'
import assert from 'node:assert/strict'
import {verifyBulk} from './bulk.mjs'

const since='2026-12-17T23:54:08+11:00', until='2026-12-18T00:18:00+11:00'
const row=(code,before,canonical,guard='clear')=>({key:'fixture/2027/'+code+'/S1/field',code,before,canonical,guard,website:canonical,zoho:canonical})
const applied=({key,before,canonical},i)=>({id:String(i),key,before,after:canonical,appliedAt:until})
const batch=rows=>({since,until,expectedKeys:rows.map(r=>r.key),rows,receipts:rows.filter(r=>r.guard==='clear').map(applied)})

test('440 synthetic Melbourne-style courses, first fills, basis corrections and sibling protection',()=>{
  const rows=Array.from({length:440},(_,i)=>i<57?row('M'+i,null,'2027-05-31'):
    i<72?row('M'+i,{amount:50720,basis:'annual'},{amount:50720,basis:'first_year'}):row('M'+i,null,null,'held'))
  for (const r of rows.slice(0,57)) r.target="2027-05-31"
  for (const r of rows.slice(57,72)) r.target={amount:50720,basis:"first_year"}
  const b=batch(rows)
  b.receipts.push({...b.receipts[0]})
  assert.deepEqual(verifyBulk(b).counts,{firstFills:57,completions:0,corrections:15,published:72,unchanged:0,protected:368,failed:0})
  rows[1].zoho=null
  rows[2].guard='locked'
  rows[3].guard='uncertain'
  delete rows[4].website
  const r=verifyBulk(b)
  assert.equal(r.ok,false)
  assert.equal(r.counts.firstFills,55)
  assert.equal(r.counts.published,68)
  assert.deepEqual(r.issues.map(x=>x.reason),['zoho_mismatch','protected_write','reconcile_receipt','website_unverified'])
})
test('Newcastle-style 158 completions, four exclusions, unchanged overall as a target',()=>{
  const target={overall:7,L:6,R:6,W:6,S:6}
  const rows=Array.from({length:158},(_,i)=>({...row('N'+i,{overall:7},target),target}))
  for(const code of ['106657M','079931D','102636D','088062C']) rows.push(row(code,null,null,'held'))
  const b=batch(rows), r=verifyBulk(b)
  assert.equal(r.ok,true)
  assert.equal(r.counts.completions,158)
  assert.equal(r.counts.firstFills,0)
  assert.equal(r.counts.protected,4)
  rows[0].canonical=rows[0].website=rows[0].zoho=b.receipts[0].after={...target,overall:6}
  b.receipts.push(applied(rows.at(-1),500))
  const bad=verifyBulk(b)
  assert.equal(bad.counts.completions,157)
  assert.ok(bad.issues.some(x=>x.code==='088062C'&&x.reason==='protected_write'))
  assert.ok(bad.issues.some(x=>x.reason==='target_mismatch'))
})
test('window uses receipt time, excludes old rechecks, detects unchanged replay',()=>{
  const b=batch([{...row('A',42,42),target:42}])
  b.receipts[0].appliedAt=since
  assert.equal(verifyBulk(b).counts.unchanged,1)
  b.receipts[0].appliedAt='2026-12-17T12:54:08.000001Z'
  assert.equal(verifyBulk(b).issues[0].reason,'unchanged_replay_write')
  b.receipts[0].appliedAt='2026-02-30T00:00:00Z'
  assert.equal(verifyBulk(b).issues[0].reason,'invalid_receipt')
})
test('missing and duplicate rows, receipt collision, replay with fresh id, unscoped apply',()=>{
  const b=batch(['A','B','C','D','E','F'].map(k=>({...row(k,null,1),target:1})))
  b.rows.pop()
  b.rows.push(b.rows[3])
  b.receipts[1].id=b.receipts[0].id
  b.receipts.push(applied(b.rows[2],20),applied(row('unknown',null,1),21))
  const r=verifyBulk(b)
  assert.equal(r.counts.published,1)
  assert.equal(r.counts.firstFills,1)
  for(const reason of ['missing_or_invalid_readback','duplicate_readback','conflicting_receipt','multiple_applies','unscoped_write'])
    assert.ok(r.issues.some(x=>x.reason===reason))
})
test('empty manifest and invalid window cannot pass',()=>{
  assert.throws(()=>verifyBulk(batch([])))
  assert.throws(()=>verifyBulk({...batch([row('A',null,1)]),since:until}))
})

test('clear keys require a positive target and lost components cannot count as corrections',()=>{
 const empty=row('a',null,null)
 const b=batch([empty])
 b.receipts=[]
 assert.deepEqual(verifyBulk(b).results[0].reasons,['target_required'])
 for(const after of [{overall:7},{overall:7,listening:null}]){
   const r=verifyBulk(batch([row('b',{overall:7,listening:7},after)]))
   assert.equal(r.counts.corrections,0)
   assert.equal(r.counts.published,0)
   assert.equal(r.losses.length,1)
   assert.deepEqual(r.results[0].reasons,['component_lost'])
 }
})
