import { test } from 'node:test'
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {proposeRepair,reviewRepair} from './repair.mjs'
const hash = text=>createHash('sha256').update(text).digest('hex')
function fixture(){
  const scope={provider:'U',module:'intakes',slot:'deadline.due_phrases',role:'application',
    audience:'international',template:'form',year:2027}
  const active={scope,rules:['due'],supported:['close','- close'],version:4,digest:'old',gate:'g',image:'i',panel:'p'}
  const cases=['A due','B - close','C - close','D close'].map((text,i)=>({
    id:String(i),text,scope:{...scope},sha256:hash(text),expected:i===3?[]:[text[0]],
    reviewer:'qa',panel:'p',split:['validation','train','validation','negative'][i]
  }))
  return {author:'build',active,current:structuredClone(active),cases,
    read:(t,r)=>r.some(x=>t.includes(x))?[t[0]]:[]}
}
test('one literal, independently corroborated, deterministic, no mutation',()=>{
 const x=fixture(), out=proposeRepair(x)
 assert.equal(out.draft.append,'- close')
 assert.deepEqual(out.draft.recovered,['1','2'])
 assert.deepEqual(out,proposeRepair(x))
 assert.deepEqual(x.active.rules,['due'])
})
for(const key of ['version','image','rules','gate','panel','supported','digest','scope'])
 test('stale '+key,()=>{const x=fixture();x.current[key]=null;assert.equal(proposeRepair(x).hold,'context_drift')})
for(const [name,mutate] of Object.entries({
 wrongProvider:x=>x.cases[1].scope.provider='other', unverified:x=>x.cases[1].reviewer='build',
 tamper:x=>x.cases[1].text+='!', missingControl:x=>x.cases.pop(),
 leak:x=>Object.assign(x.cases[2],{text:x.cases[1].text,sha256:x.cases[1].sha256}),
 broad:x=>x.active.supported=x.current.supported=['close'],
 pattern:x=>x.active.supported=x.current.supported=['.*close'],
 lostOld:x=>x.read=(t,r)=>r.length===1?fixture().read(t,r):t.startsWith('A')?[]:fixture().read(t,r),
 duplicate:x=>x.read=()=>['a','a'], fault:x=>x.read=()=>{throw Error()},
 extra:x=>x.read=(t,r)=>r.length>1?[t[0],'other']:fixture().read(t,r),
})) test('hold '+name,()=>{const x=fixture();mutate(x);assert.equal(proposeRepair(x).draft,null)})
test('rollback recommendation only for exact deployed change',()=>{
 const {draft}=proposeRepair(fixture())
 const release={approved:true,draftDigest:draft.digest,previousDigest:'old',digest:'next'}
 const live={scope:draft.scope,digest:'next',gate:'g',image:'i'}
 const pair={draft,release,live,regression:true}
 assert.equal(reviewRepair(pair).recommendation,'restore_previous_approved')
 assert.equal(reviewRepair({...pair,regression:false}).recommendation,'continue_monitoring')
 live.digest='newer'
 assert.equal(reviewRepair(pair).recommendation,'hold')
})

test('prior rows require stable ordinal, exact labelled before and after',()=>{
 const x=fixture()
 const c=x.cases[0]
 c.expectedBefore=['A']
 c.expected=['A','B']
 const read=x.read
 x.read=(t,r)=>t===c.text && r.length>1?['A','B']:read(t,r)
 assert.deepEqual(proposeRepair(x).draft.recovered,['1','2'])
 c.expectedBefore=['B']
 assert.equal(proposeRepair(x).hold,'baseline_conflict')
 c.expectedBefore=['A']
 x.read=(t,r)=>t===c.text && r.length>1?['B','A']:read(t,r)
 assert.equal(proposeRepair(x).hold,'regression_or_incomplete')
})
