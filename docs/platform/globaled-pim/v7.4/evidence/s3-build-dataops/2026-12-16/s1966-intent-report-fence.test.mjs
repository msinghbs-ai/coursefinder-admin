// PC-V74-PARALLEL-01 / DataOps #3078 / S1-Build #3093 / #2271 exact head.
// Pure Node tests; reads pinned local copies and regenerates synthetic reader
// fixture; models SELECT predicates only. Does not run SQL, touch Pilot, or use network.
// Run beside copied paths below: node --test s1966-intent-report-fence.test.mjs
import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import { createHash } from 'node:crypto';
import { CASES, buildSql } from './tests/fixtures/s1966/outcome-cases.mjs';

const pins = {
  'supabase/migrations/20261217171600_cf247_s1966_typed_candidate_admission_part1.sql':'9659e07aff4afac9a7cd1a37d5deb3b7f148fad6',
  'tests/fixtures/s1966/outcome-cases.mjs':'9049ffe8c9e62dba8479d31965c1c1eace060291',
  'tests/fixtures/s1966/typed-outcomes-test.sql':'bc4ea20ff9dbc6bbd7a4047783787e28113cc0f8',
  'tests/uat/cf-247-s1966-typed-candidate-admission-contract.spec.mjs':'57e287b8cbba9a1b42f94827c5fd59927ed462e0',
  'supabase/functions/coverage-sweep/ondemand.ts':'e91360b35dec9383b5a553e7eef928fe64962736',
  'supabase/functions/coverage-sweep/typed-candidates.ts':'a6cec6e91f318ee02dc51dbe1f14eee6005ee0a8',
  'supabase/functions/coverage-sweep/d74-proof.ts':'0079b9e0706e05449f81919a4e3ad26862724665',
  'supabase/functions/coverage-sweep/ondemand-calendar.ts':'d1bb086733cbb35e544f69a3532b725d1ea8fa38',
  'source/typed-report-only.sql':'ba28ddf59f0d7b3ebc61374a0b055b1d882efcde',
  'source/s1593.sql':'e0e095363cd77f5b0a13ba461f56a2cfb5f30ba6',
  'source/s1616.sql':'b271cccbd2d9729e7f4d5063535b2b1086734d05',
  'source/s1618.sql':'0ce53e8f7cd90ec79fe4cbda733fed58b4a2025f'
};
const here = f => fs.readFileSync(new URL(f, import.meta.url));
const files = Object.fromEntries(Object.keys(pins).map(f=>[f,here(f)]));
const mig = files[Object.keys(pins)[0]].toString();
const body = n => mig.slice(mig.indexOf('create or replace function security.'+n+'('),mig.indexOf('revoke all on function security.'+n+'('));
const report = files['source/typed-report-only.sql'].toString();
test('12 pinned Git object hashes, exact branch and Admin draft bytes',()=>{
  for(const [p,sha] of Object.entries(pins)){
    const b=files[p]; assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),sha,p);
  }
});
test('real synthetic reader regenerates the exact 28-case owner outcome SQL text, not execution',()=>{
  assert.equal(CASES.length,28); assert.equal(buildSql(),files['tests/fixtures/s1966/typed-outcomes-test.sql'].toString());
});
test('source anchors: dormant functions, intent left join, evidence-only identity, and scalar go',()=>{
  assert.match(mig,/Nothing calls them yet/);
  assert.match(mig,/requested_fields jsonb/);
  assert.match(body('typed_job_outcomes_v1'),/select distinct i\.x->>'evidence_id' e, i\.x->>'provider_id' p, f\.f/);
  assert.match(body('typed_job_outcomes_v1'),/on r\.x->>'evidence_id' = w\.e group by w\.e, w\.p, w\.f/);
  assert.match(body('typed_job_outcomes_v1'),/coalesce\(p_live->g\.e, '\{\}'::jsonb\)/);
  assert.match(body('typed_fields_v1'),/jsonb_agg\(g\.value order by g\.ordinal\) filter \(where g\.ok\)/);
  assert.match(body('typed_fields_v1'),/st in \('no_match'\) and rh is null then 'no_candidate'/);
  assert.match(body('typed_fields_v1'),/when s\.n > 0 then '\{\}'::text\[\]/);
  assert.match(body('typed_gate_v1'),/p_output->'ok' is distinct from 'true'::jsonb/);
  assert.match(body('typed_gate_v1'),/course_not_bound/);
  assert.match(body('typed_gate_v1'),/write_only jsonb/);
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
          !['in_scope','printed'].includes(scope)||!campuses.length||!campuses.every(k=>arr(live.campuses).includes(k)))w.push('campus_not_proved');
    }
    if(c===1)for(const [name,path,key] of gatePins)if(empty(live[key])||neq(get(x,path),live[key]))w.push('pin_'+name);
    w.push(...stop(live));
    const permitted=w.length===0;
    const write_only=permitted?(f==='fees'?{course_id:live.course_id,amount:x.value.amount,currency:x.value.currency,basis:x.value.basis,year:x.target_year,audience:x.audience,evidence_id:x.evidence.evidence_id}:
      {course_id:live.course_id,date:x.value.date,period:x.value.period,campuses:x.value.campuses,year:x.target_year,audience:x.audience,evidence_id:x.evidence.evidence_id}):null;
    return {field:f,ordinal:n,value:v,ok:permitted,reasons:w,write_only};
  });
}
function draftField(output,live,field){
  output=output??{}; live=live??{};
  const g=gate(output,live).filter(x=>x.field===field), refused=arr(output.typed_candidates).filter(x=>ob(x)&&x.field===field&&!g.some(y=>String(y.ordinal)===s(x.ordinal)));
  const rh=refused.flatMap(x=>arr(x.holds)), st=output.ok===true?(s(field==='fees'?output.fee_status:output.intake_status)||null):null;
  const how=st===null?'not_read':st==='no_match'&&!rh.length?'no_candidate':['no_fee_pattern','no_intake_pattern','bad_pattern'].includes(st)?'not_read':'held';
  const go=g.filter(x=>x.ok).map(x=>x.value),held=g.filter(x=>!x.ok).map(({ordinal,value,reasons})=>({ordinal,value,reasons}));
  const reasons=g.length?[]:st===null?['result_does_not_say',...stop(live)]:[(field==='fees'?'fee_':'intake_')+st,...new Set(rh),...stop(live)];
  return {field,outcome:go.length?'admit':g.length?'held':how,go,held,reasons};
}
const gap=(e,p,f,reason)=>({evidence_id:e,provider_id:p,field:f,outcome:'not_read',go:[],held:[],reasons:[reason]});
function draftJob(intended,results,live){
  const want=new Map();
  for(const i of arr(intended))for(const f of arr(i.fields)){const e=s(i.evidence_id),p=s(i.provider_id);want.set(JSON.stringify([e,p,s(f)]),[e,p,s(f)]);}
  return [...want.values()].map(([e,p,f])=>{
    const got=arr(results).filter(r=>e!==null&&s(r.evidence_id)===e),r=got[0];
    if(got.length!==1)return gap(e,p,f,got.length?'several_results':'no_callback');
    if(r.status!=='ok')return gap(e,p,f,'callback_'+(s(r.status)||'without_status'));
    if(!F.includes(f))return gap(e,p,f,'field_not_typed');
    return {evidence_id:e,provider_id:p,...draftField(r.output,live?.[e]??{},f)};
  });
}
const intent=[{evidence_id:'e1',provider_id:'p1',fields:F}];
const BASE=CASES[0][1];
test('all 28 exact owner cases: selected source predicate model matches all 56 outcomes and reason expectations',()=>{
  for(const [name,inputs,fees,intakes,why] of CASES){
    const got=draftJob(intent,inputs.results,inputs.live);
    assert.deepEqual(got.map(r=>r.outcome),[fees,intakes],name);
    if(why)assert.ok(got.some(r=>JSON.stringify(r.reasons).includes(why)||JSON.stringify(r.held).includes(why)),name+' reason '+why);
  }
});
test('actual independent sibling positive: one valid fee and one held event on exact reader output',()=>{
  const a=CASES.find(c=>c[0]==='fee and an event date')[1],got=draftJob(intent,a.results,a.live);
  assert.equal(got[0].outcome,'admit');assert.equal(got[1].outcome,'held');
  assert.ok(got[1].held[0].reasons.includes('date_role_not_commencement'));
});
test('multiple intended evidence items: callback missing, failed and foreign item left out',()=>{
  const items=[...intent,{evidence_id:'e2',provider_id:'p1',fields:F},{evidence_id:'e3',provider_id:'p1',fields:F}];
  const results=[...BASE.results,{evidence_id:'e2',status:'failed',output:null},{evidence_id:'foreign',status:'ok',output:BASE.results[0].output}];
  const got=draftJob(items,results,BASE.live);
  assert.deepEqual(got.map(x=>x.outcome),['admit','admit','not_read','not_read','not_read','not_read']);
  assert.deepEqual(got.slice(2).map(x=>x.reasons[0]),['callback_failed','callback_failed','no_callback','no_callback']);
});
// Caller/manifest adversarial vectors: conditional boundary risks, not observed production rows.
test('boundary counterexample: same evidence, wrong intended provider can inherit valid gate result',()=>{
  const got=draftJob([...intent,{evidence_id:'e1',provider_id:'p2',fields:['fees']}],BASE.results,BASE.live);
  const wrong=got.find(x=>x.provider_id==='p2');
  assert.equal(wrong.outcome,'admit'); assert.deepEqual(wrong.go,['42000']);
  // Proposed part2 guarantee: validate intent against authoritative manifest/live provider.
  assert.notEqual(wrong.provider_id,BASE.live.e1.provider_id);
});
test('boundary counterexample: requested course/year/variant are not keys even if passed in',()=>{
  const inputs=[{...intent[0],course_id:'c2',target_year:2028,variant:'tab:domestic',fields:['fees']}];
  const got=draftJob(inputs,BASE.results,BASE.live);
  assert.equal(got[0].outcome,'admit');assert.equal(gate(BASE.results[0].output,BASE.live.e1)[0].write_only.course_id,'c1');
  assert.notEqual(inputs[0].course_id,BASE.live.e1.course_id);
});
test('source existing C1 item is evidence ID/hash; C43 fences foreign evidence and missing callbacks; provider resolver may use uniquely bound provider',()=>{
  assert.match(files['source/s1593.sql'].toString(),/jsonb_build_object\('evidence_id', e\.id, 'sha256', e\.content_hash\)/);
  assert.match(files['source/s1618.sql'].toString(),/not \(v_items \? \(x->>'evidence_id'\)\)/);
  assert.match(files['source/s1618.sql'].toString(),/on conflict \(job_id, evidence_id\) do nothing/);
  assert.match(files['source/s1616.sql'].toString(),/having count\(distinct c\.provider_id\) = 1/);
  // Existing manifest does not itself pin target course per requested field.
});
test('counterexample: old untyped no_match, malformed typed list and true empty typed array are indistinguishable',()=>{
  const a=clone(BASE),o=a.results[0].output;
  o.fee=null;o.fee_status='no_match';o.typed_candidates=o.typed_candidates.filter(r=>r.field!=='fees');
  const good=draftJob(intent,a.results,a.live)[0];assert.equal(good.outcome,'no_candidate');
  for(const value of [undefined,null,{}]){
    o.typed_candidates=value;const row=draftJob(intent,a.results,a.live)[0];assert.equal(row.outcome,'no_candidate');assert.deepEqual(row.reasons,good.reasons);
  }
});
test('counterexample: orphan candidate with no fee object/no_match is classified no_candidate, not envelope conflict',()=>{
  const a=clone(BASE);a.results[0].output.fee=null;a.results[0].output.fee_status='no_match';
  assert.equal(a.results[0].output.typed_candidates[0].proof.direct,true);
  assert.equal(draftJob(intent,a.results,a.live)[0].outcome,'no_candidate');
});
test('counterexample: orphan held ordinal disappears beside a good intake; preserve per-value refusal separately',()=>{
  const a=clone(BASE),o=a.results[0].output,first=clone(o.typed_candidates.find(r=>r.field==='intakes'));
  o.typed_candidates.push({...first,ordinal:2,disposition:'hold',holds:['synthetic_refusal'],proof:{...first.proof,direct:false}});
  const row=draftJob(intent,a.results,a.live)[1];
  assert.equal(row.outcome,'admit');assert.equal(row.go.length,1);assert.deepEqual(row.held,[]);assert.deepEqual(row.reasons,[]);
  assert.ok(o.typed_candidates.some(x=>x.holds.includes('synthetic_refusal')));
});
test('boundary counterexample: aggregated go is scalar; equal-date distinct period records cannot be joined unambiguously by date',()=>{
  const a=clone(BASE),o=a.results[0].output,record=clone(o.typed_candidates.find(r=>r.field==='intakes'));
  const extra={...o.intakes[0],period:'Alternate session'};o.intakes.push(extra);
  o.typed_candidates.push({...record,ordinal:2,value:{...record.value,period:extra.period}});
  const g=gate(o,a.live.e1).filter(r=>r.field==='intakes');
  assert.equal(g.length,2);assert.ok(g.every(r=>r.ok));assert.notEqual(g[0].write_only.period,g[1].write_only.period);
  assert.deepEqual(draftJob(intent,a.results,a.live)[1].go,['2027-03-01','2027-03-01']);
  // Only ordinal + exact gate write_only, re-checked at writer, identifies each candidate.
});
// Report-only query source fragments. The count is a candidate census, not an
// intent denominator, actual gate verdict, or live evidence of good course data.
test('report census source pins: pages count callback rows irrespective of status; records only ok; no intent join',()=>{
  assert.match(report,/and r\.route = 'fields_v1' and r\.status = 'ok'/);
  assert.match(report,/select count\(\*\) n, count\(\*\) filter \(where jsonb_typeof\(r\.output->'typed_candidates'\) is distinct from 'array'\) untyped/);
  assert.match(report,/p->'direct' = 'true'::jsonb then 'direct proof'/);
  assert.ok(!report.includes('requested_fields'));assert.ok(!report.includes('typed_job_outcomes_v1'));
  assert.match(report,/having count\(distinct evidence_id\) >= 2/);
});
function reportModel(results) {
  const pages=results.filter(r=>r.route==='fields_v1'), records=pages.filter(r=>r.status==='ok').flatMap(r=>arr(r.output?.typed_candidates).filter(ob).map(c=>({e:r.evidence_id,c})));
  const direct=records.filter(r=>r.c.proof?.direct===true), reportOnly=records.filter(r=>r.c.proof?.direct!==true&&r.c.disposition==='candidate');
  const words=new Map();
  for(const r of reportOnly.filter(r=>r.c.proof?.direct===false&&['own','heading','view'].includes(r.c.proof?.audience)&&['line','column','official_calendar'].includes(r.c.proof?.role))){
    for(const word of new Set(arr(r.c.proof.words).map(w=>w.toLowerCase()))){const k=r.c.field+'|'+word;if(!words.has(k))words.set(k,new Set());words.get(k).add(r.e);}
  }
  return {callbackRows:pages.length,untyped:pages.filter(r=>!Array.isArray(r.output?.typed_candidates)).length,direct:direct.length,records:records.length,repeatedWords:[...words].filter(([,e])=>e.size>=2).map(([k])=>k)};
}
test('report denominator counterexample: 2/2 direct records vs 2/6 intended field outcomes, failed and missing are not read',()=>{
  const wants=[...intent,{evidence_id:'e2',provider_id:'p1',fields:F},{evidence_id:'e3',provider_id:'p1',fields:F}];
  const results=[{...BASE.results[0],route:'fields_v1'},{evidence_id:'e2',route:'fields_v1',status:'failed',output:null}];
  const r=reportModel(results),outcomes=draftJob(wants,results,BASE.live);
  assert.deepEqual(r,{callbackRows:2,untyped:1,direct:2,records:2,repeatedWords:[]});
  assert.equal(outcomes.length,6);assert.equal(outcomes.filter(x=>x.outcome==='not_read').length,4);
  assert.equal(outcomes.filter(x=>x.outcome==='admit').length,2);
});
test('report direct is not gate direct: ok callback with failed inner envelope still counts proof records',()=>{
  const a=clone(BASE);a.results[0].route='fields_v1';a.results[0].output.ok=false;
  assert.equal(reportModel(a.results).direct,2);
  assert.deepEqual(draftJob(intent,a.results,a.live).map(x=>x.outcome),['held','held']);
});
test('report repeated sentinel (basis) is not a neutral word or evidence of qualified fee',()=>{
  const a=clone(BASE.results[0]);a.route='fields_v1';const fee=a.output.typed_candidates[0];
  fee.proof.direct=false;fee.proof.words=['(basis)'];
  const second={...clone(a),evidence_id:'e2'};
  assert.deepEqual(reportModel([a,second]).repeatedWords,['fees|(basis)']);
  assert.equal(fee.disposition,'candidate');assert.equal(fee.proof.direct,false);
});
test('two same-callback copies are counted in report census but job outcome fails closed',()=>{
  const a={...BASE.results[0],route:'fields_v1'};
  assert.equal(reportModel([a,a]).direct,4);
  assert.deepEqual(draftJob(intent,[a,a],BASE.live).map(x=>x.reasons[0]),['several_results','several_results']);
});
