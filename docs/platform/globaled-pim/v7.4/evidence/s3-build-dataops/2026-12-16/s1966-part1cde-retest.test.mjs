// PC-V74-PARALLEL-01; #2271 exact head d9ca9840152187a9c170b39562685eea5ac6a36f.
// Pure Node offline. Actual typed reader fixture + selected source predicate model;
// NOT execution of SQL, writer, database, live exports, or independent release QA.
// Copy pinned paths from the exact head or unchanged previous sources.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import { createHash } from 'node:crypto';
import { CASES, buildSql } from './tests/fixtures/s1966/outcome-cases.mjs';
const pins = {
  'supabase/migrations/20261217171600_cf247_s1966_typed_candidate_admission_part1.sql':'cb0c9f0c36380e465cec845c8d652acc06df169b',
  'tests/fixtures/s1966/outcome-cases.mjs':'dfb3c023bd706d5110d527d7186ed02d2954f192',
  'tests/fixtures/s1966/typed-outcomes-test.sql':'91e8134086414573261ba5a82e8918fa1eeb9d1e',
  'tests/uat/cf-247-s1966-typed-candidate-admission-contract.spec.mjs':'1b1cafcc74c41b5c08947773cdc8f1b865b98444',
  'supabase/functions/coverage-sweep/ondemand.ts':'e91360b35dec9383b5a553e7eef928fe64962736',
  'supabase/functions/coverage-sweep/typed-candidates.ts':'f6eee581f6a7e74489fdcf4586a40128ca07fbbf',
  'supabase/functions/coverage-sweep/d74-proof.ts':'0079b9e0706e05449f81919a4e3ad26862724665',
  'supabase/functions/coverage-sweep/ondemand-calendar.ts':'d1bb086733cbb35e544f69a3532b725d1ea8fa38',
  'tests/fixtures/s1966/qa-cases.mjs':'0b00f884526d07ba41292e02cb3588751aaf8c40',
  'tests/uat/cf-247-v74-reader-typed-candidates-contract.spec.mjs':'c52a30450250554b584d95280ca1664fd651d6ad',
  'source/typed-report-only.sql':'ba28ddf59f0d7b3ebc61374a0b055b1d882efcde'
};
const here = f => fs.readFileSync(new URL(f, import.meta.url));
const files = Object.fromEntries(Object.keys(pins).map(f=>[f,here(f)]));
const mig = files[Object.keys(pins)[0]].toString();
const body = n => mig.slice(mig.indexOf('create or replace function security.'+n+'('),mig.indexOf('revoke all on function security.'+n+'('));
const report = files['source/typed-report-only.sql'].toString();
test('11 exact Git object hashes, branch and prior Admin report draft bytes',()=>{
  for(const [p,sha] of Object.entries(pins)){
    const b=files[p]; assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),sha,p);
  }
});
test('actual synthetic reader regenerates exact 49-case owner SQL text, NOT executing it',()=>{
  assert.equal(CASES.length,49); assert.equal(buildSql(),files['tests/fixtures/s1966/typed-outcomes-test.sql'].toString());
});
test('part 1c/d/e source anchors: job and variant join, exact ordinal payload, typed list presence, orphan held, campus arrays and accepted roles/bases',()=>{
  const job=body('typed_job_outcomes_v1'),field=body('typed_fields_v1'),g=body('typed_gate_v1');
  for(const k of ["'evidence_id' = w.e","'provider_id' = w.p","'course_id' = w.c","'target_year' = w.y"])assert.ok(job.includes(k));
  assert.ok(field.includes("jsonb_build_object('ordinal', g.ordinal, 'value', g.value, 'write_only', g.write_only)"));
  assert.ok(field.includes("not p.typed")); assert.ok(field.includes("'record_without_value'"));
  assert.match(field,/union all select a\.n::text/); assert.match(g,/jsonb_typeof\(o.x#>'\{value,campuses\}'\) = 'array'/);
  assert.ok(g.includes("'evidence_role_not_accepted'"));assert.ok(g.includes("'fee_basis_not_accepted'"));
});
const F=['fees','intakes'];
const clone=x=>structuredClone(x);
const truth=x=>x===true;
const ob=x=>x!==null&&typeof x==='object'&&!Array.isArray(x);
const arr=x=>Array.isArray(x)?x:[];
const s=x=>x===undefined||x===null?null:typeof x==='object'?JSON.stringify(x):String(x);
const neq=(a,b)=>s(a)!==s(b);
const empty=x=>s(x)===null||s(x)==='';
const eqarray=(x,y)=>Array.isArray(x)&&JSON.stringify(x)===JSON.stringify(y);
const stop=l=>Array.isArray(l?.stops)?l.stops.map(x=>'live_'+s(x)).sort():['live_stops_unknown'];
const gatePins=[['provider',['identity','provider_id'],'provider_id'],['evidence',['evidence','evidence_id'],'evidence_id'],
 ['source_hash',['evidence','source_sha256'],'sha256'],['address',['evidence','url'],'url'],['mapping',['mapping','id'],'mapping_id'],
 ['mapping_version',['mapping','version'],'mapping_version'],['mapping_digest',['mapping','digest'],'mapping_digest'],['reader_build',['reader','build'],'reader_build'],
 ['evidence_role',['evidence','role'],'evidence_role'],['audience',['audience'],'audience'],['target_year',['target_year'],'target_year'],
 ['observed_year',['observed_year','value'],'target_year']];
const get=(x,path)=>path.reduce((a,k)=>a?.[k],x);
// Selected exact SELECT logic, not a database engine. Mirrors the ordinary JSON
// shapes in the owner fixture; malformed database operator semantics not emulated.
function gate(output={},live={}){
  output=output??{};live=live??{};
  const vals=[...(ob(output.fee)?[{f:'fees',n:1,v:s(output.fee.amount),i:output.fee}]:[]),
    ...arr(output.intakes).map((x,i)=>({f:'intakes',n:i+1,v:s(x?.date),i:x}))];
  const rec=arr(output.typed_candidates).filter(ob);
  const query=(live.url??'').split('?')[1]?.split('#')[0]??'', seen=new Map();
  for(const pair of query.split('&').filter(Boolean)){const k=pair.split('=')[0].toLowerCase();if(!seen.has(k))seen.set(k,new Set());seen.get(k).add(pair);}
  return vals.map(({f,n,v,i})=>{
    const matches=rec.filter(r=>s(r.field)===f&&s(r.ordinal)===String(n)), c=matches.length,x=matches[0]??{},w=[];
    if(!Array.isArray(output.typed_candidates))w.push('typed_result_absent');else if(c===0)w.push('record_absent');else if(c>1)w.push('record_repeated');
    if(c===1){
      if(neq(x.v,'typed-candidate-v1'))w.push('record_version');
      if(!truth(x.proof?.direct))w.push('not_direct_proof');
      if(!eqarray(x.holds,[])||!eqarray(x.missing,[])||neq(x.disposition,'candidate'))w.push('record_held');
      if(v===null||neq(x.value?.[f==='fees'?'amount':'date'],v))w.push('value_differs');
    }
    if(!truth(output.ok))w.push('result_not_ok');
    if(neq(f==='fees'?output.fee_status:output.intake_status,'read'))w.push('field_not_read');
    if([...seen.values()].some(v=>v.size>1))w.push('address_contradicts_itself');
    if(!arr(live.evidence_roles).includes(live.evidence_role))w.push('evidence_role_not_accepted');
    if(f==='fees'&&!arr(live.fee_bases).includes(live.fee_basis))w.push('fee_basis_not_accepted');
    if(c===1){
      if(neq(x.audience,'international'))w.push('audience_not_international');
      if(!['own','heading','view'].includes(x.proof?.audience))w.push('audience_proof_not_direct');
      if(!['line','column','official_calendar'].includes(x.proof?.role))w.push('role_proof_not_direct');
      if(!eqarray(x.proof?.words,[]))w.push('words_left_over');
    }
    if(empty(live.course_id)||neq(live.bound_course_id,live.course_id))w.push('course_not_bound');
    if(c===1&&!empty(x.identity?.course_id)&&neq(x.identity.course_id,live.course_id))w.push('course_differs');
    if(!Object.hasOwn(live,'variant')||s(live.variant)!==null)w.push('variant_not_proved');
    if(c===1&&f==='fees'){
      if(neq(x.value?.fee_role,'tuition'))w.push('fee_role_not_tuition');
      if(empty(live.currency)||neq(x.value?.currency,live.currency))w.push('currency_differs');
      if(empty(live.fee_basis)||neq(x.value?.basis,live.fee_basis)||neq(output.fee?.period??output.fee_period,live.fee_basis))w.push('basis_differs');
    }
    if(c===1&&f==='intakes'){
      if(neq(x.value?.date_role,'commencement'))w.push('date_role_not_commencement');
      if(neq(x.value?.kind,i?.kind)||neq(x.value?.period,i?.period))w.push('period_differs');
      const scope=x.value?.campus_scope,campuses=arr(x.value?.campuses);
      if(scope==='unstated'?(neq(live.unstated_campus,'allow')||String(i?.campus??'').trim()!==''):
          !['in_scope','printed'].includes(scope)||!campuses.length||!campuses.every(k=>arr(live.campuses).includes(k))|| (String(i?.campus??'').trim()!==''&&!campuses.some(k=>String(k).trim()!==''&&String(i.campus).toLowerCase().includes(String(k).trim().toLowerCase()))))w.push('campus_not_proved');
    }
    if(c===1)for(const [name,path,key] of gatePins)if(empty(live[key])||neq(get(x,path),live[key]))w.push('pin_'+name);
    w.push(...stop(live));
    const permitted=w.length===0;
    const write_only=permitted?(f==='fees'?{course_id:live.course_id,amount:x.value.amount,currency:x.value.currency,basis:x.value.basis,year:x.target_year,audience:x.audience,evidence_id:x.evidence.evidence_id}:
      {course_id:live.course_id,date:x.value.date,period:x.value.period,campuses:x.value.campuses,year:x.target_year,audience:x.audience,evidence_id:x.evidence.evidence_id}):null;
    return {field:f,ordinal:n,value:v,ok:permitted,reasons:w,write_only};
  });
}
function fieldModel(output,live,field){
  output=output??{};live=live??{};
  const g=gate(output,live).filter(x=>x.field===field),refused=arr(output.typed_candidates).filter(x=>ob(x)&&x.field===field&&!g.some(y=>String(y.ordinal)===s(x.ordinal)));
  const st=output.ok===true?(s(field==='fees'?output.fee_status:output.intake_status)||null):null;
  const typed=Array.isArray(output.typed_candidates);
  const damaged=arr(output.typed_candidates).some(x=>!ob(x)||!F.includes(x.field)||!(/^[1-9][0-9]*$/.test(s(x.ordinal)??'')));
  const go=g.filter(x=>x.ok).map(({ordinal,value,write_only})=>({ordinal,value,write_only}));
  const held=[...g.filter(x=>!x.ok).map(({ordinal,value,reasons})=>({ordinal,value,reasons})),
    ...refused.map(x=>({ordinal:x.ordinal??null,value:null,reasons:arr(x.holds).length?arr(x.holds):['record_without_value']}))];
  const outcome=go.length?'admit':held.length?'held':st===null||!typed||damaged||['no_fee_pattern','no_intake_pattern','bad_pattern','read'].includes(st)?'not_read':st==='no_match'?'no_candidate':'held';
  const reasons=[...(st===null?['result_does_not_say']:st!=='read'?[(field==='fees'?'fee_':'intake_')+st]:!go.length&&!held.length?['read_without_a_value']:[]),...(st!==null&&!typed?['typed_result_absent']:[]),...(typed&&damaged?['typed_record_damaged']:[]),...(!go.length?stop(live):[])];
  return {field,outcome,go,held,reasons};
}
function jobModel(intended,results,live){
  const want=new Map();
  for(const i of arr(intended))for(const f of (arr(i?.fields).length?i.fields:[null])){
    const key=[s(i?.job_id),s(i?.evidence_id),s(i?.variant),s(i?.provider_id),s(i?.course_id),s(i?.target_year),s(f)];
    want.set(JSON.stringify(key),key);
  }
  return [...want.values()].map(([j,e,v,p,c,y,f])=>{
    const key={job_id:j,variant:v,evidence_id:e,provider_id:p,course_id:c,target_year:y,field:f};
    const rs=arr(results).filter(r=>j!==null&&e!==null&&s(r.job_id)===j&&s(r.evidence_id)===e),ls=arr(live).filter(r=>s(r.variant)===v&&[e,p,c,y].every((val,k)=>val!==null&&s(r[['evidence_id','provider_id','course_id','target_year'][k]])===val));
    const why=[j,e,p,c,y].includes(null)?'target_not_named':f===null?'fields_not_named':!F.includes(f)?'field_not_typed':!rs.length?'no_callback':rs.length>1?'several_results':rs[0].status!=='ok'?'callback_'+(s(rs[0].status)||'without_status'):!ls.length?'live_absent':ls.length>1?'live_ambiguous':null;
    if(why)return {...key,outcome:['live_absent','live_ambiguous'].includes(why)?'held':'not_read',go:[],held:[],reasons:[why]};
    return {...key,...fieldModel(rs[0].output,ls[0],f)};
  });
}
const intent=[{job_id:'j1',evidence_id:'e1',provider_id:'p1',course_id:'c1',target_year:2027,fields:F}];
const BASE=CASES[0][1],run=(a=BASE,i=intent)=>jobModel(i,a.results,a.live);
test('49 actual owner reader cases, 98 selected-model field outcomes and all named reason expectations',()=>{
  for(const [name,a,fee,intake,why] of CASES){
    const got=run(a);assert.deepEqual(got.map(r=>r.outcome),[fee,intake],name);
    if(why)assert.ok(got.some(r=>JSON.stringify([r.reasons,r.held]).includes(why)),name+' '+why);
  }
});
test('prior provider/course/year counterexamples now hold, only exact target may go',()=>{
  const targets=[intent[0],{...intent[0],provider_id:'p2'},{...intent[0],course_id:'c2'},{...intent[0],target_year:2028}];
  const out=run(BASE,targets);assert.equal(out.length,8);assert.deepEqual(out.map(x=>x.outcome),['admit','admit',...Array(6).fill('held')]);
  assert.ok(out.slice(2).every(x=>x.go.length===0&&x.reasons.includes('live_absent')));
});
test('prior old/untyped absent list and orphan are split from genuinely empty no_match',()=>{
  const a=clone(BASE),o=a.results[0].output;o.fee=null;o.fee_status='no_match';
  assert.equal(run(a)[0].outcome,'held');assert.ok(run(a)[0].held[0].reasons.includes('record_without_value'));
  o.typed_candidates=o.typed_candidates.filter(r=>r.field!=='fees');
  assert.equal(run(a)[0].outcome,'no_candidate');
  for(const x of [undefined,null,{}]){o.typed_candidates=x;assert.equal(run(a)[0].outcome,'not_read');assert.ok(run(a)[0].reasons.includes('typed_result_absent'));}
});
test('prior sibling refusal retained with valid intake, and twin same-date periods have distinct write_only and ordinal',()=>{
  const a=clone(BASE),o=a.results[0].output,t=o.typed_candidates.find(r=>r.field==='intakes');
  o.typed_candidates.push({...t,ordinal:2,holds:['synthetic_refusal']});
  const r=run(a)[1];assert.equal(r.outcome,'admit');assert.deepEqual(r.held[0].reasons,['synthetic_refusal']);
  o.typed_candidates.pop();o.intakes=[{...o.intakes[0],period:'Term 1'},{...o.intakes[0],period:'Term 2'}];
  o.typed_candidates=o.typed_candidates.filter(r=>r.field!=='intakes').concat([1,2].map(n=>({...t,ordinal:n,value:{...t.value,period:'Term '+n}})));
  const g=run(a)[1].go;assert.deepEqual(g.map(x=>[x.ordinal,x.value,x.write_only.period]),[[1,'2027-03-01','Term 1'],[2,'2027-03-01','Term 2']]);
});
test('corrected malformed-member: absence becomes not_read; partial good value retains damage',()=>{
  const a=clone(BASE),o=a.results[0].output;o.fee=null;o.fee_status='no_match';
  o.typed_candidates=[];assert.equal(run(a)[0].outcome,'no_candidate');
  for(const bad of [null,42,'invalid',{}, {field:'unknown',ordinal:1}]){
    o.typed_candidates=[bad];assert.equal(run(a)[0].outcome,'not_read');
    assert.ok(run(a)[0].reasons.includes('typed_record_damaged'));
  }
  const b=clone(BASE);b.results[0].output.typed_candidates.push(null);
  const out=run(b);assert.ok(out.every(r=>r.outcome==='admit'&&r.reasons.includes('typed_record_damaged')));
  // A good ordinal isn't a clean entire field: preserve malformed source member separately.
});
test('corrected missing fields: one gap per distinct target; invalid target retained',()=>{
  for(const fields of [undefined,null,{},[], 'fees']){
    const out=run(BASE,[{...intent[0],fields}]);
    assert.equal(out.length,1);assert.equal(out[0].outcome,'not_read');assert.deepEqual(out[0].reasons,['fields_not_named']);
  }
  assert.deepEqual(run(BASE,[null])[0].reasons,['target_not_named']);
  // Remaining caller pre-validation: a non-array produces zero rows, duplicates collapse.
  assert.equal(run(BASE,{}).length,0);
  assert.equal(run(BASE,[null,null]).length,1);
  assert.equal(run(BASE,[intent[0],intent[0]]).length,2);
});
test('corrected job and state fence: foreign job cannot answer, named variant never goes',()=>{
  const j={...intent[0],fields:['fees']};
  const a=clone(BASE);a.live.push({...a.live[0],variant:'tab:domestic'});
  const out=run(a,[j,{...j,job_id:'j2'},{...j,variant:'tab:domestic'}]);
  assert.deepEqual(out.map(r=>r.outcome),['admit','not_read','held']);
  assert.ok(out[1].reasons.includes('no_callback'));assert.ok(out[2].held[0].reasons.includes('variant_not_proved'));
  const job=body('typed_job_outcomes_v1');
  assert.ok(job.includes("q.x->>'job_id' = w.j"));assert.ok(job.includes("q.x->>'variant' is not distinct from w.v"));
  // Same-job retry/callback uniqueness is a caller invariant, not proved by this pure helper.
  assert.ok(!job.includes('attempt_id'));
  assert.equal(run(BASE,[{...j,attempt_id:'a1'},{...j,attempt_id:'a2'}]).length,1);
});
test('corrected plainly contradictory campus; residual substring alias overacceptance',()=>{
  const a=clone(BASE),o=a.results[0].output;
  const t=o.typed_candidates.find(x=>x.field==='intakes');t.value.campus_scope='printed';t.value.campuses=['North'];
  o.intakes[0].campus='South';assert.equal(run(a)[1].outcome,'held');
  for(const raw of ['North Campus','Northwest','Northbridge','South (not North)']){
    o.intakes[0].campus=raw;assert.equal(run(a)[1].outcome,'admit',raw);
  }
  assert.ok(body('typed_gate_v1').includes("strpos(lower(o.i->>'campus'), lower(btrim(k))) > 0"));
  // Not observed reader or deployed writer failure. Exact approved alias and negative
  // tests required at gate/caller before a write can be authorised.
});
test('old report-only census remains unrelated to intended fields, gate, receipts, retention and both consumers',()=>{
  assert.ok(!report.includes('requested_fields'));assert.ok(!report.includes('typed_job_outcomes_v1'));
  const a=clone(BASE);a.results.push({job_id:'j1',evidence_id:'e2',status:'failed',output:null});
  const i=[...intent,{...intent[0],evidence_id:'e2'},{...intent[0],evidence_id:'e3'}];
  const direct=a.results.filter(r=>r.status==='ok').flatMap(r=>arr(r.output.typed_candidates)).filter(r=>r.proof.direct);
  const out=run(a,i);
  assert.equal(direct.length,2);assert.equal(out.length,6);assert.equal(out.filter(r=>r.outcome==='admit').length,2);assert.equal(out.filter(r=>r.outcome==='not_read').length,4);
});
