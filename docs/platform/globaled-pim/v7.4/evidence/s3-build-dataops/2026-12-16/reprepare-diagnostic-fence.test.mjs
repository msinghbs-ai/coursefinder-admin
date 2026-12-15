// PC-V74-PARALLEL-01 / F-OPS.07 — read-only, disposable source-backed model.
// Exact Pilot main after slot 1: 8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec.
// Copy each pinned migration from supabase/migrations/ and AdmissionDiagnosticsView.jsx
// from src/ui-v1/ into ./source/ and run node --test. No SQL, no service calls,
// no actual queue rows. Source assertions + JS model, not a DB execution or UI test.
import {test} from 'node:test'
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {readFileSync} from 'node:fs'

const pins={
  "20261217030000_cf247_s1947_engine_admission_observability.sql": "233ddbb9ba7a963851950f6eb7ec2a3b8f7f7d8e",
  "20261217040000_cf247_s1950_ui_admission_diagnostics_cohort.sql": "0b6a8d105e82b20b773eee267479b1f6eb9b5d37",
  "20261217050000_cf247_s1951_engine_validator_batch_bound.sql": "2b3d9cbe29c665a1158f91af01675c2db2c01cc1",
  "20261217060000_cf247_s1950_r2_admission_cohort_signals.sql": "2a1be2b7bbab8acd7c14bbc88ea706186fcd1037",
  "20261217070000_cf247_s1950_r3_admission_cohort_not_picked.sql": "b3be422b1fbfbb9e6983714b97321fa3a8e98242",
  "20261217080000_cf247_s1952_engine_intake_row_identity.sql": "542ab69919a4ccd0dd4a2b1d528869230c3450c6",
  "20261217090000_cf247_s1950_r4_admission_cohort_year_time.sql": "d4be181f889dac2a309b821b4efc2da1f5133e62",
  "20261217100000_cf247_s1953_engine_entry_row_persistence.sql": "0e689e583117f307b12d76fae133bc85e7dc48c5",
  "20261217110000_cf247_s1950_r5_admission_effects.sql": "4e50be732c63f08dc2c1a5a21ff66626defb9da5",
  "20261217120000_cf247_s1948_c6_admin_catalogue_read.sql": "ca96ec30d14e750bec3ca16b4f60cec40a26a36a",
  "20261217130000_cf247_s1954_engine_admission_stage_trace.sql": "a6a498619f1125a06b6220f9c7f128d5134b8d16",
  "20261217140000_cf247_s1955_engine_admission_decision_consolidation.sql": "a906fe52f7a501740503ffafc4e34b967bcab407",
  "20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql": "380ec33824e4db6bacbdb6532b6b0cecc6326a58",
  "20261217160000_cf247_s1957_engine_admission_completion.sql": "2553ce60d1dbdc6ae46767bbe5eba977bf2faddf",
  "20261217170100_cf247_s1960_cricos_retirement_async.sql": "34bbfd1fd4a17d13f15350cd13302edde0df992a",
  "20261217170200_cf247_s1961_search_refresh_sync_trigger.sql": "7597d93013b554d91dd335b4d28f49033318deaa",
  "20261217170300_cf247_s1959_v74_reader_admission_alignment.sql": "82ccd60a072dae96900bf24e49771305a79d3164",
  "AdmissionDiagnosticsView.jsx": "a06c5f7c927cc8169a69d0e1b68262b7e6d52da5"
}

const source=Object.fromEntries(Object.entries(pins).map(([name,sha])=>{
 const s=readFileSync(new URL('./source/'+name,import.meta.url),'utf8')
 assert.equal(createHash('sha1').update('blob '+Buffer.byteLength(s)+'\0'+s).digest('hex'),sha,name)
 return [name,s]
}))
const by=(marker)=>source[Object.keys(source).find(name=>name.includes(marker))]
const obs=by('s1947_'), diag=by('s1950_ui_'), cohort=by('s1954_'), alignment=by('s1959_')
const ui=source['AdmissionDiagnosticsView.jsx']
const reasons=['NO_ACTIVE_MAPPING','EVIDENCE_UNPINNED','MAPPING_STALE_SUPERSEDED',
 'REPREPARE_EXHAUSTED','MAPPING_STALE_REPREPARED','REPREPARE_PENDING',
 'COURSE_INACTIVE','REQUEUED_JUDGED_LEGACY']
const catalogue={}
for(const s of Object.values(source)){
 for(const block of s.matchAll(/insert into pipeline\.admission_reason_catalogue\s*\(reason, stage, class, owner, explanation, retry_condition\)\s*values([\s\S]*?)on conflict \(reason\)/gi)){
  for(const r of block[1].matchAll(/\('([^']+)',\s*'([^']+)',\s*'([^']+)',\s*'([^']+)'/g))
   catalogue[r[1]]={stage:r[2],class:r[3],owner:r[4]}
 }
}
// Mirror the relevant ordered CASE in s1954. Include existing receipt/proof/hold
// precedence, not an assertion of the complete live database state.
function currentCohort(k){
 const cls=catalogue[k.reason]?.class||'unclassified'
 if(k.receipts>0)return ['valid','recovered'].includes(k.validation)?'retained':'validation'
 if(!k.hasProof||k.state==='waiting_proof')return 'proof'
 if(cls==='unchanged')return 'unchanged'
 if(['policy_hold','evidence'].includes(cls))return 'hold'
 if(!k.course)return 'identity'
 if(['ready','claimed'].includes(k.state)&&k.offers===0)return 'offer_waiting'
 if(k.pageDecisions===0||k.ownDecisions===0)return 'offer'
 if(k.ownOtherCourse>0&&k.ownSameCourse===0)return 'identity'
 return 'decision'
}
// Disposable read-only interface suggestion: preserve reason, lineage state and clock.
// It must never give transition or retained-gain credit from a current queue label.
// Do not expose raw settle_detail, job request text, or raw page or error body.
function classify(k, asOf){
 if(!Number.isFinite(k.observedAt)||k.observedAt!==asOf)
  return {stage:'unknown_clock',gain:'unknown'}
 if(k.receipts>0)return {stage:'receipt_evidence_required',gain:'unknown'}
 if(k.reason==='COURSE_INACTIVE')return {stage:'lifecycle_excluded',gain:'none_from_transition'}
 if(k.paused===true)return {stage:'paused',gain:'none_from_transition'}
 if(k.reason==='NO_ACTIVE_MAPPING')return {stage:'mapping_pointer_missing',gain:'none_from_transition'}
 if(k.reason==='EVIDENCE_UNPINNED')return {stage:'evidence_unpinned',gain:'none_from_transition'}
 if(k.reason==='REPREPARE_EXHAUSTED')return {stage:'reprepare_exhausted',gain:'none_from_transition'}
 if(k.reason==='REPREPARE_PENDING'||k.retryRefused===true)return {stage:'reprepare_waiting_or_refused',gain:'none_from_transition'}
 if(['MAPPING_STALE_SUPERSEDED','MAPPING_STALE_REPREPARED'].includes(k.reason)){
  const stage=k.covered==='done'?'replacement_read_done':k.covered==='in_flight'?'replacement_read_in_flight':'replacement_read_unknown'
  return {stage,gain:'none_from_transition'}
 }
 if(k.reason==='REQUEUED_JUDGED_LEGACY')return {stage:'writer_requeued',gain:'none_from_transition'}
 return {stage:'existing_reason',gain:'unknown'}
}
const asOf=Date.parse('2026-12-15T15:54:00Z')
const row=(reason,extra={})=>({id:'k1',course:'c1',field:'fees',year:2027,state:'held',reason,
 hasProof:true,offers:0,pageDecisions:0,ownDecisions:0,ownOtherCourse:0,ownSameCourse:0,
 receipts:0,validation:null,observedAt:asOf,...extra})
function snapshot(rows){
 const map=new Map()
 for(const r of rows){
  if(!r.id||r.observedAt!==asOf||map.has(r.id))return {status:'unknown',keyCount:null,courseFields:null}
  map.set(r.id,r)
 }
 return {status:'valid',keyCount:map.size,courseFields:new Set(rows.map(r=>JSON.stringify([r.course,r.field,r.year]))).size,
  // Current snapshots alone cannot prove how many transitioned this hour.
  firstFills:null,retainedGains:null}
}

test('17 migrations from s1947 onward plus UI bytes pinned; latest cohort definition still s1954',()=>{
 const defs=Object.entries(source).filter(([name,s])=>name.endsWith('.sql')&&/create or replace function security\.admission_cohort_v1\(/i.test(s))
 assert.equal(defs.at(-1)[0],Object.keys(source).find(n=>n.includes('s1954_')))
 assert.equal(Object.keys(source).length,18)
 assert.match(obs,/create table if not exists pipeline\.admission_reason_catalogue/)
})
test('all eight emitted A3/D reason codes absent from checked catalogue inserts; known reason controls present',()=>{
 for(const code of reasons){
  assert.match(alignment,new RegExp("'"+code+"'"))
  assert.equal(catalogue[code],undefined,code)
 }
 assert.equal(catalogue.FIELD_ALREADY_FILLED.class,'unchanged')
 assert.equal(catalogue.FEE_BASIS_CONFLICT.class,'policy_hold')
 assert.equal(catalogue.NO_WRITER_ROW.class,'no_offer')
})
test('s1954 fallback unclassified + offer branch before stale mapping specific reason; actual UI shows raw reason, owner and fallback first_failed',()=>{
 assert.match(cohort,/coalesce\(rc\.class, 'unclassified'\)/)
 assert.match(cohort,/when k\.class in \('policy_hold', 'evidence'\) then 'hold'/)
 assert.match(cohort,/when k\.page_decisions = 0 then 'offer'/)
 assert.match(cohort,/when k\.page_decisions = 0 then 'writer made no decision for this page in the job''s recent batches'/)
 assert.doesNotMatch(cohort,/MAPPING_STALE_REPREPARED|REPREPARE_EXHAUSTED|REQUEUED_JUDGED_LEGACY/)
 assert.match(diag,/Reason not yet classified by the engine\./)
 assert.match(ui,/data-first-failed=\{w\.first_failed\}/)
 assert.match(ui,/t\.current\?\.reason/)
})
test('s1959 reports covered in_flight and done as re-prepared held keys, not receipts',()=>{
 assert.match(alignment,/select case when bool_or\(j\.state = 'done'\) then 'done' when bool_or\(j\.state in \('open', 'running'\)\) then 'in_flight'/)
 assert.match(alignment,/set state = 'held', reason = 'MAPPING_STALE_REPREPARED'/)
 assert.match(alignment,/'covered', k\.cov/)
 assert.match(alignment,/from k where k\.id = i\.id and k\.cov is not null/)
 assert.match(alignment,/'reprepared', v_held/)
 assert.match(alignment,/v_held := v_held \+ v_h/)
})
test('model: valid proof with mapping hold or re-prepared state falls into offer, not mapping or lifecycle stage',()=>{
 for(const code of reasons.filter(c=>c!=='REQUEUED_JUDGED_LEGACY'))assert.equal(currentCohort(row(code)),'offer',code)
})
test('model: existing unchanged and legitimate policy hold still classified; missing proof stays proof',()=>{
 assert.equal(currentCohort(row('FIELD_ALREADY_FILLED')),'unchanged')
 assert.equal(currentCohort(row('FEE_BASIS_CONFLICT')),'hold')
 assert.equal(currentCohort(row('NO_ACTIVE_MAPPING',{hasProof:false})),'proof')
})
test('current redacted cohort and trace do not expose reprepare covered state or attempt counter',()=>{
 const body=cohort.slice(cohort.indexOf("'rows', coalesce((select jsonb_agg(jsonb_build_object('trace', 'ar:' || id"))
 assert.ok(body.length>0)
 assert.doesNotMatch(body,/settle_detail|reprepare_attempts|reprepare_jobs|covered_done_at/)
 assert.match(diag,/'attempts', v_item\.offers/)
 assert.doesNotMatch(diag,/reprepare_attempts|covered_done_at/)
 assert.match(alignment,/'reprepare_attempts', coalesce\(\(i\.settle_detail->>'reprepare_attempts'\)::int, 0\) \+ 1/)
})
test('refusal leaves non-held state and reason unchanged; alone a reason cannot distinguish a refusal',()=>{
 assert.match(alignment,/reason = case when i\.state = 'held' then 'REPREPARE_PENDING' else i\.reason end/)
 assert.match(alignment,/'reprepare_refused_at', now\(\)/)
 const k=row('NO_ROW_OFFERED',{state:'judged',retryRefused:true})
 assert.equal(currentCohort(k),'offer')
 assert.equal(classify(k,asOf).stage,'reprepare_waiting_or_refused')
})
test('proposal distinguishes in-flight versus completed read from unknown covered state, no admission credit',()=>{
 for(const reason of ['MAPPING_STALE_REPREPARED','MAPPING_STALE_SUPERSEDED']){
  for(const [covered,stage] of [['in_flight','replacement_read_in_flight'],['done','replacement_read_done'],[null,'replacement_read_unknown']]){
   assert.deepEqual(classify(row(reason,{covered}),asOf),{stage,gain:'none_from_transition'})
  }
 }
})
test('s1959 D requeues historical judged state without resetting writer offers, so old decision is not a fresh offer',()=>{
 assert.match(alignment,/set state = 'ready', reason = 'REQUEUED_JUDGED_LEGACY', run_id = null, next_at = now\(\), updated_at = now\(\)/)
 const k=row('REQUEUED_JUDGED_LEGACY',{state:'ready',offers:3,pageDecisions:1,ownDecisions:1,ownSameCourse:1})
 assert.equal(currentCohort(k),'decision')
 assert.equal(classify(k,asOf).stage,'writer_requeued')
})
test('proposal separates holds, retry and pause; unknown is not zero',()=>{
 const cases=[['NO_ACTIVE_MAPPING','mapping_pointer_missing'],['EVIDENCE_UNPINNED','evidence_unpinned'],['REPREPARE_EXHAUSTED','reprepare_exhausted'],['REPREPARE_PENDING','reprepare_waiting_or_refused'],['COURSE_INACTIVE','lifecycle_excluded']]
 for(const [reason,stage] of cases)assert.equal(classify(row(reason),asOf).stage,stage)
 assert.equal(classify(row('MAPPING_STALE_REPREPARED',{paused:true}),asOf).stage,'paused')
 assert.deepEqual(classify(row('MAPPING_STALE_REPREPARED',{observedAt:asOf-1}),asOf),{stage:'unknown_clock',gain:'unknown'})
})
test('receipt-bearing key is routed to receipt proof, not classified as new coverage or erased by re-preparation label',()=>{
 const k=row('MAPPING_STALE_REPREPARED',{receipts:1,validation:'valid'})
 assert.equal(currentCohort(k),'retained')
 assert.deepEqual(classify(k,asOf),{stage:'receipt_evidence_required',gain:'unknown'})
})
test('26 synthetic queue keys can represent five course-field-year keys and zero proof of first fills',()=>{
 const rows=Array.from({length:26},(_,i)=>row('MAPPING_STALE_REPREPARED',{id:'k'+i,course:'c'+(i%5),covered:i%2?'done':'in_flight'}))
 assert.deepEqual(snapshot(rows),{status:'valid',keyCount:26,courseFields:5,firstFills:null,retainedGains:null})
 assert.ok(rows.every(k=>classify(k,asOf).gain==='none_from_transition'))
})
test('same key twice, absent clock, or mixed snapshot invalidates snapshot count instead of inflating it',()=>{
 const a=row('MAPPING_STALE_REPREPARED')
 for(const rows of [[a,a],[a,row('MAPPING_STALE_REPREPARED',{id:'k2',observedAt:null})],[a,row('MAPPING_STALE_REPREPARED',{id:'k2',observedAt:asOf+1})]])
  assert.deepEqual(snapshot(rows),{status:'unknown',keyCount:null,courseFields:null})
})
test('in-flight rechecks mutate updated_at; fixed old time-filter cannot be an immutable transition census',()=>{
 assert.match(alignment,/set updated_at = now\(\),\s*settle_detail = i\.settle_detail \|\| case when r\.covered = 'done'/)
 assert.match(cohort,/where i\.updated_at between v_from and v_until and i\.id > v_after/)
 // A synthetic key can move outside a frozen window without a new receipt.
 const inWindow=(t)=>t>=asOf-3600000&&t<=asOf
 assert.equal(inWindow(asOf-1),true);assert.equal(inWindow(asOf+1),false)
})
