/* Disposable read-contract evidence, not a Pilot edit or live test.
 * Run: node --test identity-diagnostic-fence.test.mjs (Node ESM).
 * Exact source files in ./source from Pilot main 8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec.
 * Owner population: Admin #2958, merge 76aca57e21e7834fc2c6faa23d5cdeba97f6ba83;
 * see owner's 05:10 wake. Aggregates only, no per-key export available to this lane.
 */
import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
import {identity} from './source/admissionDiagnostics.js';
const pins={
  stage:['20261217130000_cf247_s1954_engine_admission_stage_trace.sql','a6a498619f1125a06b6220f9c7f128d5134b8d16'],
  diagnose:['20261217140000_cf247_s1955_engine_admission_decision_consolidation.sql','a906fe52f7a501740503ffafc4e34b967bcab407'],
  settle:['20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql','380ec33824e4db6bacbdb6532b6b0cecc6326a58'],
  trace:['20261217040000_cf247_s1950_ui_admission_diagnostics_cohort.sql','0b6a8d105e82b20b773eee267479b1f6eb9b5d37'],
  ui:['AdmissionDiagnosticsView.jsx','a06c5f7c927cc8169a69d0e1b68262b7e6d52da5'],
  helper:['admissionDiagnostics.js','aa3685f25d21ef306af4b56a69cfb197399887ba']
};
const src=Object.fromEntries(Object.entries(pins).map(([k,[name,sha]])=>{
  const b=readFileSync(new URL('./source/'+name,import.meta.url));
  assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),sha);
  return [k,b.toString()];
}));
const actual={queueKeys:511,pages:194,groups:91,proof:{other:356,binding:154,domestic:1,own:0,absent:0},
  link:{sharedIncludingOwn:291,ownOnly:112,notLinkedToOwn:87,otherOnly:21},
  otherEvidenceEntity:17};
const sum=x=>Object.values(x).reduce((a,b)=>a+b,0);
test('owner actual counts reconcile but not their joint membership',()=>{
  assert.equal(sum(actual.proof),actual.queueKeys);
  assert.equal(sum(actual.link),actual.queueKeys);
  assert.equal(actual.proof.binding+actual.proof.domestic,155);
  const overlapMin=Math.max(0,actual.proof.other+actual.link.sharedIncludingOwn-actual.queueKeys);
  const overlapMax=Math.min(actual.proof.other,actual.link.sharedIncludingOwn);
  assert.deepEqual([overlapMin,overlapMax],[136,291]);
  assert.equal(actual.proof.other-overlapMax,65);
  // 65 at least are outside the reported shared-including-own group. Not an exact link/proof join.
});
test('s1956 classifies NULL as another course before preserving the proof reason',()=>{
  assert.match(src.settle,/when cur\.n is null then 'absent'\s+when cur\.n > 1 then 'ambiguous'\s+when i\.course_id is not null and cur\.c is distinct from i\.course_id then 'other_course'\s+when cur\.r is not null/);
  assert.match(src.settle,/settle_detail = jsonb_build_object\('match', 'none', 'writer', v_writer, 'current_row', k\.now_row/);
  assert.match(src.settle,/\(x->>'e'\)::uuid = i\.evidence_id and \(x->>'n'\)::bigint = i\.ordinal/);
});
test('s1955 exact diagnosis fixes the s1954 display cap but repeats NULL conflation and chooses one duplicate',()=>{
  const d=src.diagnose.split('create or replace function security.admission_item_diagnose_v1')[1].split('revoke all on function security.admission_item_diagnose_v1')[0];
  assert.match(d,/v_mine := \(select x from jsonb_array_elements\(v_all\) x where \(x->>'row'\)::bigint = i\.ordinal limit 1\)/);
  assert.match(d,/elsif v_mine->>'course' is distinct from v_code then\s+v_verdict := 'writer_row_for_other_course'/);
  assert.match(d,/elsif v_mine->>'reason' is not null then/);
  assert.match(d,/'writer_row_for_ordinal', v_mine/);
  assert.match(d,/'as_of', now\(\)/);
  // Do not resurrect the old truncation bug: exact row comes from v_all, not capped v_proofs.
  assert.match(d,/v_proofs := .*jsonb_array_elements\(v_all\) with ordinality/);
});
test('s1954 cohort also counts NULL dispositions as own_other_course, separate from current proof',()=>{
  assert.match(src.stage,/dd\.row_number = s\.ordinal and dd\.course_id is distinct from s\.course_id\) as own_other_course/);
  assert.match(src.stage,/when k\.own_other_course > 0 and k\.own_same_course = 0 then 'identity'/);
  assert.match(src.stage,/when k\.own_other_course > 0 and k\.own_same_course = 0 then 'this row was decided for another course:/);
  assert.match(src.stage,/where jb\.provider_id = s\.provider_id and jb\.job_id = s\.job_id and jb\.field = s\.field and jb\.reporting_year = s\.reporting_year/);
  assert.match(src.stage,/order by b\.created_at desc limit 20/);
});
test('existing trace drops NULL codes yet includes NULL decision event; actual UI helper confuses absent identity with absent decision',()=>{
  assert.match(src.trace,/d\.course_id = v_item\.course_id as same_course/);
  assert.match(src.trace,/jsonb_agg\(distinct d\.resolved_code\) from disp d where d\.resolved_code is not null/);
  assert.match(src.trace,/'stage', 'decision', 'at', d\.decided_at, 'resolved_code', d\.resolved_code, 'same_course', d\.same_course, 'reason', d\.reason/);
  assert.match(src.ui,/\(s\.resolved_codes\|\|\[\]\)\.length\?\(s\.resolved_codes\|\|\[\]\)\.join\(', '\):'no decision yet'/);
  const held={queued_code:'A',unresolved:false,resolved_codes:[]};
  // The actual helper cannot distinguish a returned NULL-course decision from no retained recent decision.
  assert.equal(identity(held),'no decision');
  assert.equal(identity({...held,resolved_codes:['B']}),'differs');
  assert.equal(identity({...held,resolved_codes:['A']}),'same');
  assert.equal(identity({...held,resolved_codes:['A','B']}),'shared');
  assert.equal(identity({...held,unresolved:true}),'unresolved');
});
// Local materialisations of the relevant source predicates only (not executing SQL).
const distinct=(a,b)=>a!==b; // defined inputs here: strings or null, SQL IS DISTINCT FROM
function settleLabel(queue,rows){
  if(!rows.length)return 'absent';
  if(rows.length>1)return 'ambiguous';
  const cur=rows[0];
  if(queue!==null&&distinct(cur.course,queue))return 'other_course';
  return cur.reason??'eligible';
}
function diagnoseLabel(queue,rows,prior=null){
  if(!rows.length)return 'row_absent';
  const mine=rows[0];
  if(distinct(mine.course,queue))return 'writer_row_for_other_course';
  if(prior)return prior;
  return mine.reason?'row_held_now_by_its_evidence':'row_eligible_not_yet_decided';
}
const proof=(course,reason=null)=>({course,reason});
test('NULL binding and domestic causes collapse alongside genuine different-course in both source predicates',()=>{
  for(const a of [proof('B'),proof(null,'OFFICIAL_COURSE_BINDING_MISSING'),proof(null,'DOMESTIC_VIEW_SELECTED')]){
    assert.equal(settleLabel('A',[a]),'other_course');
    assert.equal(diagnoseLabel('A',[a]),'writer_row_for_other_course');
  }
  assert.equal(settleLabel('A',[proof('A','TARGET_YEAR_UNPROVED')]),'TARGET_YEAR_UNPROVED');
  assert.equal(diagnoseLabel('A',[proof('A','TARGET_YEAR_UNPROVED')]),'row_held_now_by_its_evidence');
});
test('duplicate ordinal: settle stays ambiguous while diagnose picks first, so presentation must not claim a unique resolved course',()=>{
  const rows=[proof('A'),proof('B')];
  assert.equal(settleLabel('A',rows),'ambiguous');
  assert.equal(diagnoseLabel('A',rows),'row_eligible_not_yet_decided');
  assert.equal(diagnoseLabel('A',[...rows].reverse()),'writer_row_for_other_course');
  assert.equal(settleLabel('A',[proof('A'),proof('A')]),'ambiguous');
});
// Proposed read-only display envelope, no mutation, no routing decision by DataOps.
// Exact full identity required; historical label stays untouched, current proof is a separate observation.
const pin={queueId:'fixture-q',provider:'fixture-p',job:'fixture-j',evidence:'fixture-e',ordinal:2,field:'intakes',year:2027,release:'fixture-r'};
const current=(rows,opts={})=>({pin,asOf:'2026-12-16T05:10:00+11:00',complete:true,rows,...opts});
const key={pin,course:'A',recordedAt:'2026-12-16T03:50:00+11:00',recordedReason:'NO_WRITER_DECISION',recordedLabel:'other_course'};
const identityKeys=Object.keys(pin);
function proposed(key,obs){
  const out={historicalReason:key.recordedReason,historicalLabel:key.recordedLabel,measuredAt:obs?.asOf??null,observed:'unknown'};
  if(!obs?.complete||!Array.isArray(obs.rows)||!identityKeys.every(k=>key.pin[k]!=null&&obs.pin?.[k]===key.pin[k])||
      !Number.isFinite(Date.parse(key.recordedAt))||!Number.isFinite(Date.parse(obs.asOf))||Date.parse(obs.asOf)<Date.parse(key.recordedAt))return out;
  if(!obs.rows.length)return {...out,observed:'row_absent_now'};
  if(obs.rows.length>1)return {...out,observed:'ambiguous_exact_row'};
  const {course,reason}=obs.rows[0];
  if(course===undefined)return out; // missing signal, not explicit NULL
  if(key.course==null)return {...out,observed:'queued_course_unresolved'};
  if(course===null){
    if(reason==='OFFICIAL_COURSE_BINDING_MISSING')return {...out,observed:'binding_missing'};
    if(reason==='DOMESTIC_VIEW_SELECTED')return {...out,observed:'domestic_view_held'};
    return {...out,observed:'proof_course_unresolved'};
  }
  if(course!==key.course)return {...out,observed:'other_course'};
  if(reason)return {...out,observed:'own_course_held'};
  return {...out,observed:'own_course_no_recorded_hold'};
}
test('typed presentation separates missing binding, domestic, unclassified NULL, another course, own held and eligible sibling',()=>{
  const cases=[[proof(null,'OFFICIAL_COURSE_BINDING_MISSING'),'binding_missing'],[proof(null,'DOMESTIC_VIEW_SELECTED'),'domestic_view_held'],
    [proof(null),'proof_course_unresolved'],[proof('B'),'other_course'],[proof('A','TARGET_YEAR_UNPROVED'),'own_course_held'],[proof('A'),'own_course_no_recorded_hold']];
  for(const [r,expected] of cases){
    const v=proposed(key,current([r]));
    assert.equal(v.observed,expected);assert.equal(v.historicalReason,'NO_WRITER_DECISION');assert.equal(v.historicalLabel,'other_course');
    assert.equal(v.measuredAt,'2026-12-16T05:10:00+11:00');
    assert.equal('admitted' in v,false);assert.equal('retry' in v,false);
  }
});
test('exact current row absent, duplicated, unresolved queue, missing course signal and historical proof clocks stay separate',()=>{
  assert.equal(proposed(key,current([])).observed,'row_absent_now');
  assert.equal(proposed(key,current([proof('A'),proof('B')])).observed,'ambiguous_exact_row');
  assert.equal(proposed({...key,course:null},current([proof('B')])).observed,'queued_course_unresolved');
  assert.equal(proposed(key,current([{reason:'OFFICIAL_COURSE_BINDING_MISSING'}])).observed,'unknown');
  assert.equal(proposed(key,current([proof(null)],{complete:false})).observed,'unknown');
  assert.equal(proposed(key,current([proof('A')],{asOf:'2026-12-16T02:10:00+11:00'})).observed,'unknown');
  for(const k of identityKeys)assert.equal(proposed(key,current([proof('A')],{pin:{...pin,[k]:'different'}})).observed,'unknown');
});
function traceDisplay(scope,timeline,completeRecent){
  if(scope.unresolved)return 'queued_course_unresolved';
  const dec=timeline.filter(e=>e.stage==='decision');
  const unresolved=dec.filter(e=>e.resolved_code==null&&e.same_course==null);
  if(unresolved.length&&scope.resolved_codes.length)return 'mixed_resolved_and_unbound_decisions';
  if(unresolved.length)return 'decision_has_no_resolved_course';
  if(scope.resolved_codes.length)return identity(scope);
  return completeRecent?'no_decision_in_measured_window':'decision_unknown';
}
test('actual trace vocabulary and proposal keep null decision, mixed history, missing recent evidence separate',()=>{
  const s={queued_code:'A',resolved_codes:[],unresolved:false};
  const nullDecision={stage:'decision',resolved_code:null,same_course:null,reason:'OFFICIAL_COURSE_BINDING_MISSING'};
  assert.equal(traceDisplay(s,[nullDecision],true),'decision_has_no_resolved_course');
  assert.equal(traceDisplay({...s,resolved_codes:['A']},[nullDecision,{stage:'decision',resolved_code:'A',same_course:true}],true),'mixed_resolved_and_unbound_decisions');
  assert.equal(traceDisplay(s,[],false),'decision_unknown');
  assert.equal(traceDisplay(s,[],true),'no_decision_in_measured_window');
});
test('owner observations at two clocks are not a correction of historic events or a receipt ledger',()=>{
  const a=proposed(key,current([proof(null,'OFFICIAL_COURSE_BINDING_MISSING')]));
  const b=proposed(key,current([proof('B')],{asOf:'2026-12-16T05:12:00+11:00'}));
  assert.equal(a.historicalLabel,b.historicalLabel);
  assert.notEqual(a.observed,b.observed);
  assert.notEqual(a.measuredAt,b.measuredAt);
  // No evidence of a retained row, admission or loss from these mock observations.
});
