// Guards: PC-V74-PARALLEL-01, F-OPS.07. Disposable source-backed model; no SQL execution.
// Put pinned s1946.sql and s1954.sql beside this file. All row inputs synthetic.
// Source predicates are verified, then modelled in JS; not a claim about live rows.
import assert from 'node:assert/strict'
import test from 'node:test'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
function pinned(file,sha){
 const s=readFileSync(new URL(file,import.meta.url),'utf8')
 assert.equal(createHash('sha1').update('blob '+Buffer.byteLength(s)+'\0'+s).digest('hex'),sha)
 return s
}
const activity=pinned('./s1946.sql','282ba8a76056824033392abf6a042962c4fb8271')
const diagnostic=pinned('./s1954.sql','a6a498619f1125a06b6220f9c7f128d5134b8d16')
assert.match(activity,/b\.created_at as event_at,\s*d\.receipt_id is not null and d\.reason='ADMITTED' as wrote/)
assert.match(activity,/count\(\*\) filter\(where cat=0\),count\(distinct course_id\) filter\(where cat=0\)/)
assert.match(activity,/where o\.receipt_event_id=a\.receipt_id order by o\.id asc limit 1/)
assert.match(activity,/where co\.student_search_enabled and co\.course_ingestion_enabled[\s\S]{0,180}c\.lifecycle_status='active' and p\.lifecycle_status='active'/)
assert.match(diagnostic,/where w\.receipt_event_id = any\(coalesce\(s\.receipt_ids,[\s\S]{0,140}order by w\.id desc limit 1/)
assert.match(diagnostic,/when cardinality\(k\.receipts\) > 0 then 'retained'/)
assert.match(diagnostic,/b\.created_at >= v_from and not exists \(select from pipeline\.pilot_write_outcomes o where o\.receipt_event_id = d\.receipt_id\)/)
const from=Date.parse('2026-12-15T09:00:00Z'), until=from+3600000
const row=(id,extra={})=>({receipt:id,course:'c1',provider:'p1',field:'fees',year:2027,
 batchAt:from+60000,receiptAt:from+120000,reason:'ADMITTED',active:true,...extra})
const windowed=(n)=>n>=from&&n<until
function activityModel(rows){
 const w=rows.filter(r=>r.receipt!=null&&r.reason==='ADMITTED'&&r.active&&windowed(r.batchAt))
 return {writeDispositions:w.length,courseFields:new Set(w.map(r=>JSON.stringify([r.provider,r.course,r.field]))).size,
         distinctReceipts:new Set(w.map(r=>r.receipt)).size}
}
function diagnosticModel(ids,outcomes){
 const v=outcomes.filter(o=>ids.includes(o.receipt)).sort((a,b)=>b.id-a.id)[0]
 return !v||!['valid','recovered'].includes(v.state)?'validation':'retained'
}
function waitingModel(rows,outcomes){return rows.filter(r=>r.receipt!=null&&r.batchAt>=from&&!outcomes.some(o=>o.receipt===r.receipt)).length}
// Proposed owner-evidence contract: frozen exact receipt set and receipt clock, per-receipt latest validation at cutoff,
// never infer commit time/retained or publication from a receipt alone. This does not query or mutate any service.
function validateReceipt(r, observations, pause, expected){
 if(!r||r.receipt!==expected.receipt||r.course!==expected.course||r.field!==expected.field||
    r.year!==expected.year||!r.provider||!Number.isFinite(r.receiptAt)||!windowed(r.receiptAt))
   return {status:'unknown_or_mismatch',pause:'unknown',gain:'unknown'}
 const paused=pause?.provider===r.provider&&Number.isFinite(pause.from)&&r.receiptAt>=pause.from&&
    (pause.until==null||r.receiptAt<pause.until)
 const exact=observations.filter(o=>o.receipt===r.receipt&&o.course===r.course&&o.provider===r.provider&&
   o.field===r.field&&o.year===r.year&&Number.isFinite(o.at)&&o.at>=r.receiptAt&&o.at<=until)
 const v=exact.filter(o=>o.kind==='validation').sort((a,b)=>b.at-a.at)[0]
 const result={status:!v?'validation_unknown':['valid','recovered'].includes(v.state)?'validated_only':'validation_failed',pause:paused?'receipt_during_pause':'not_in_supplied_pause',gain:'unknown'}
 if(result.status!=='validated_only')return result
 const canonical=exact.filter(o=>o.kind==='canonical'&&o.at>=v.at).sort((a,b)=>b.at-a.at)[0]
 if(!canonical||canonical.afterPresent!==true||typeof canonical.beforePresent!=='boolean'||!canonical.rowRevision||
    canonical.changedByReceipt!==r.receipt||!canonical.cohortToken)return result
 result.status='canonical_retained_at_read'
 result.gain=canonical.beforePresent?'replacement_or_refresh':'newly_present'
 const later=exact.find(o=>o.kind==='canonical_next_cycle'&&o.at>canonical.at&&o.rowRevision===canonical.rowRevision&&o.afterPresent===true&&o.cohortToken===canonical.cohortToken)
 const consumers=['website_v3','zoho_v3'].every(name=>exact.some(o=>o.kind===name&&o.at>=canonical.at&&o.rowRevision===canonical.rowRevision&&o.state==='matches'))
 if(later&&consumers)result.status='retained_next_cycle_and_both_consumers'
 return result
}
const r1=row('r1'), r2=row('r2'), pause={provider:'paused',from:from-1000}
const expected={receipt:r1.receipt,course:r1.course,field:r1.field,year:r1.year}
const observed=(kind,extra={})=>({receipt:r1.receipt,course:r1.course,provider:r1.provider,field:r1.field,year:r1.year,kind,at:from+180000,...extra})
const valid=observed('validation',{state:'valid'})
const canonical=observed('canonical',{at:from+240000,afterPresent:true,beforePresent:false,rowRevision:'rev-A',changedByReceipt:'r1',cohortToken:'token-1'})
test('activity counts dispositions and distinct course-fields, not distinct receipt IDs',()=>assert.deepEqual(activityModel([r1,r1,r2]),{writeDispositions:3,courseFields:1,distinctReceipts:2}))
test('batch clock differs from receipt clock; a receipt in the hour can be omitted',()=>assert.equal(activityModel([row('r0',{batchAt:from-1})]).writeDispositions,0))
test('historical activity changes when current base membership changes',()=>assert.equal(activityModel([row('r0',{active:false})]).writeDispositions,0))
test('current cohort labels multiple receipts retained when only one is validated',()=>assert.equal(diagnosticModel(['r1','r2'],[{receipt:'r1',id:1,state:'valid'}]),'retained'))
test('current latest-any can mask invalid sibling via later valid outcome',()=>assert.equal(diagnosticModel(['r1','r2'],[{receipt:'r2',id:1,state:'invalid'},{receipt:'r1',id:2,state:'valid'}]),'retained'))
test('validator waiting count leaks later-batch dispositions past until',()=>assert.equal(waitingModel([row('r3',{batchAt:until+1})],[]),1))
test('validator waiting changes retrospectively when receipt validated after window',()=>assert.equal(waitingModel([r1],[{receipt:'r1',at:until+1}]),0))
test('later validation or another receipt cannot prove this receipt at cutoff',()=>assert.equal(validateReceipt(r1,[{...valid,at:until+1},{...valid,receipt:'other'}],pause,expected).status,'validation_unknown'))
test('matching validation alone is not canonical gain',()=>assert.deepEqual(validateReceipt(r1,[valid],pause,expected),{status:'validated_only',pause:'not_in_supplied_pause',gain:'unknown'}))
test('mismatched identity or absent provider remains unknown, not no breach',()=>{for(const bad of [{...r1,provider:null},{...r1,course:'other'},{...r1,receiptAt:until}])assert.equal(validateReceipt(bad,[],pause,expected).pause,'unknown')})
test('receipt clock with paused provider flags candidate breach for owner, even if validation pending',()=>assert.equal(validateReceipt({...r1,provider:'paused'},[],pause,expected).pause,'receipt_during_pause'))
test('previously present verified canonical row is refresh/replacement, not new presence',()=>assert.equal(validateReceipt(r1,[valid,{...canonical,beforePresent:true}],pause,expected).gain,'replacement_or_refresh'))
test('receipt-linked before/after canonical is new presence at read; both consumers and next cycle needed for acceptance',()=>{
 const proof=validateReceipt(r1,[valid,canonical],pause,expected)
 assert.equal(proof.gain,'newly_present');assert.equal(proof.status,'canonical_retained_at_read')
 const a=observed('website_v3',{at:from+300000,rowRevision:'rev-A',state:'matches'}), b=observed('zoho_v3',{at:from+300000,rowRevision:'rev-A',state:'matches'}), next=observed('canonical_next_cycle',{at:from+360000,rowRevision:'rev-A',afterPresent:true,cohortToken:'token-1'})
 assert.equal(validateReceipt(r1,[valid,canonical,a,b],pause,expected).status,'canonical_retained_at_read')
 assert.equal(validateReceipt(r1,[valid,canonical,a,b,next],pause,expected).status,'retained_next_cycle_and_both_consumers')
 assert.equal(validateReceipt(r1,[valid,canonical,a,{...b,rowRevision:'older'},next],pause,expected).status,'canonical_retained_at_read')
})
test('wrong receipt or absent prior cohort revision cannot certify gain',()=>{
 for(const bad of [{...canonical,changedByReceipt:'r2'},{...canonical,cohortToken:null}])
  assert.equal(validateReceipt(r1,[valid,bad],pause,expected).gain,'unknown')
})
