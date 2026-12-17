import test from 'node:test'
import assert from 'node:assert/strict'
import {joinDeadline} from './deadline-join.mjs'
const identity={provider:'p',key:'intake',courseId:'course',code:'code',year:2027,start:'2027-02-02'}
const terms=['semester','trimester']
const scope={scope:'calendar',format:'html'}
const target={...identity,...scope,terms,deadline:'2026-12-12',courseEvidence:'own',courseHash:'a'.repeat(64),
  calendarEvidence:'dates',calendarHash:'b'.repeat(64),qualified:true,exceptionsCleared:true}
const course={...identity,terms,verified:true,audience:'international',id:'own',hash:target.courseHash}
const live={...identity,guard:'clear',authorised:true,status:'active',applyState:'none',deadline:null,expiredDisplayVerified:true}
const calendar=terms.map(term=>({...scope,provider:'p',module:'deadlines',year:2027,audience:'international',
  audienceProved:true,shared:true,approved:true,id:'dates',hash:target.calendarHash,term,locator:term,
  start:identity.start,close:target.deadline}))
const run=x=>joinDeadline({course,live,target,calendar,asOf:'2026-12-13',...x})
test('combined term has two proofs but only one output',()=>{
 const r=run({}).candidate
 assert.equal(r.proofs.length,2)
 assert.equal(r.past,true)
 assert.equal(run({asOf:target.deadline}).candidate.past,false)
 assert.equal(run({live:{...live,expiredDisplayVerified:false}}).hold,'expired_display_unverified')
})
test('no partial, conflicting or cross-offering join',()=>{
 for (const x of [{calendar:calendar.slice(1)},{calendar:[calendar[0],{...calendar[1],close:'2026-12-11'}]},
   {course:{...course,key:'other'}},{course:{...course,terms:[terms[0]]}},{course:{...course,audience:'domestic'}},
   {target:{...target,courseHash:'a'.repeat(16)}},{course:{...course,conditional:true}},
   {live:{...live,guard:'locked'}},{live:{...live,status:'withdrawn'}},{live:{...live,deadline:'2026-12-01'}},
   {live:{...live,applyState:'pending'}},{calendar:[...calendar,{...calendar[1],hash:'c'.repeat(64)}]}])
   assert.ok(run(x).hold)
})
