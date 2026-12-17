// Synthetic regression inputs, not live qualifications or admissions.
import test from 'node:test'
import assert from 'node:assert/strict'
import {selectCentral} from './central.mjs'

const gates = {applyState:'none',authorised:true,exceptionsCleared:true}
const proof = {approved:true,audience:'international',audienceProved:true}
const schedule = {provider:'00116K',module:'fees',scope:'Table 6',year:2027,
  format:'pdf',period:'semester',currency:'AUD'}
const request = {...schedule,...gates,key:'mel-a',code:'045532M'}
const fee = {...schedule,...proof,id:'pdf',hash:'sha',locator:'6a',code:'045532M',amount:13000}
const term = {provider:'uon',module:'deadlines',scope:'dates',year:2027,format:'html',term:'T1'}
const course = {...term,...gates,key:'uon-a',code:'fixture',coursePageVerified:true,courseStart:'2027-02-22'}
const date = {...term,...proof,shared:true,id:'html',hash:'sha',locator:'1',start:course.courseStart,close:'2026-12-01'}
const held = (q,rows) => {
  const result = selectCentral(q,rows)
  assert.equal(result.candidate,null)
  assert.ok(result.hold)
}

test('Study Abroad honours each listed code and printed semester basis',()=>{
  const rows=[fee,{...fee,code:'112852B',locator:'6b'}]
  for (const r of rows) {
    const q = {...request,code:r.code,key:r.code}
    const {candidate:c} = selectCentral(q,rows)
    assert.deepEqual([c.amount,c.period,c.currency,c.locator],[13000,'semester','AUD',r.locator])
  }
  held({...request,code:'069663B'},rows)
  for (const k of ['id','hash','locator','provider','year','scope','period','currency',
    'format','approved','amount','audienceProved','audience','code']) held(request,[{...fee,[k]:null}])
  for (const diff of [{format:'html'},{period:'annual'},{period:'first_year'},{year:2026},
    {audience:'domestic'},{code:'045532'},{key:'other'},{amount:-1}]) held(request,[{...fee,...diff}])
})

test('pins and lost applies cannot move to another source',()=>{
  held({...request,pinned:{id:'old',hash:'sha'}},[fee])
  held({...request,pinned:{id:'pdf',hash:'different'}},[fee])
  for (const applyState of ['refused','in_flight','unknown','applied',null]) held({...request,applyState},[fee])
  for (const k of ['protected','retained','uncertainWrite','exception','conflict']) held({...request,[k]:true},[fee])
})

test('stable choice for equivalent evidence, reject conflicts even with a pin',()=>{
  const other={...fee,id:'b'}
  assert.deepEqual(selectCentral(request,[fee,other]),selectCentral(request,[other,fee]))
  const pinned={...request,pinned:{id:fee.id,hash:fee.hash}}
  assert.equal(selectCentral(pinned,[other,fee]).candidate.id,fee.id)
  held(pinned,[fee,{...other,amount:14000}])
  held(request,[fee,{...fee,hash:'conflict'}])
})

test('shared Newcastle deadline requires exact international course start and clear exclusions',()=>{
  assert.equal(selectCentral(course,[date]).candidate.close,date.close)
  for (const diff of [{term:'T2'},{coursePageVerified:false},{conditional:true},{exceptionsCleared:false},
    {exception:'honours'},{exception:'named'},{courseStart:'2027-02-30'}]) held({...course,...diff},[date])
  for (const start of ['2027-01-18','2027-08-23'])
    held({...course,courseStart:start,exception:'excluded start'},[{...date,start}])
  for (const diff of [{term:'T2'},{start:'2027-02-23'},{close:'2027-02-30'},
    {close:'2027-02-24'},{shared:false},{code:'other'}]) held(course,[{...date,...diff}])
  held(course,[date,{...date,close:'2026-12-02'}])
})

test('a generic central calendar cannot create a new intake',()=>{
  const q={...course,module:'intakes'}
  const r={...date,module:'intakes'}
  held(q,[r])
  const exact={...r,shared:false,key:q.key,code:q.code}
  held(q,[{...exact,shared:true}])
  assert.equal(selectCentral(q,[exact]).candidate.start,exact.start)
  held(q,[exact,{...exact,start:'2027-03-01'}])
})
