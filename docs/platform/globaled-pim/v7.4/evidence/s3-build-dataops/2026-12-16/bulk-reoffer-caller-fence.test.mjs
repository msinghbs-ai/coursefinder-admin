// S3-Build-DataOps offline; not a SQL runner, deployment or live query.
// Pin the eight readonly Pilot-main migration files listed in sources below, in sibling source/.
// node --test bulk-reoffer-caller-fence.test.mjs
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import test from 'node:test';
import assert from 'node:assert/strict';

const pins = [
 ['20261215160000_cf247_s1906_bulk_admission_route.sql','f2e8a02ae551ceb6519aaa3b8af3721beb466a92'],
 ['20261215170000_cf247_s1907_scheduler_second_lane.sql','7700a5c4789145ab567b99f0dcf88fcf22db961a'],
 ['20261216130000_cf247_s1927_bulk_reoffer_feelist_header_reader_watch.sql','7c084ecd2574cc7d52e57970db61cb9ed4708818'],
 ['20261216233000_cf247_s1943_engine_admit_what_is_missing.sql','1de71adc2cc8f3518cb1cd993765ee85f64f1d48'],
 ['20261217000000_cf247_s1944_engine_proof_to_admission.sql','43b7102428888f396e231b2f39f5332bd822a0de'],
 ['20261214170000_cf247_pr_j_prove_in_container.sql','b62d171910e11c5aa574c93e0515e5c848ead354'],
 ['20261214190000_cf247_pr_j2_dated_fields_in_container.sql','c37f26745e3b834e23c8b043059f0dc286ac5371'],
 ['20261217040000_cf247_s1950_ui_admission_diagnostics_cohort.sql','0b6a8d105e82b20b773eee267479b1f6eb9b5d37']
];
const src = pins.map(([file,sha])=>{
 const buf=readFileSync(new URL('./source/'+file,import.meta.url));
 assert.equal(createHash('sha1').update('blob '+buf.length+'\0').update(buf).digest('hex'),sha,file);
 return buf.toString();
});
const [bulk,lane,reoffer,priority,backoff,proof,eq,trace] = src;
const md5=s=>createHash('md5').update(s).digest('hex');
let body=reoffer.split('create or replace function security.bulk_admit_tick_v1()')[1].split('as $function$')[1].split('$function$;')[0];
const oldBody=body;
function edits(sql,start,end) {
 const slice=sql.split(start)[1].split(end)[0];
 for(const m of slice.matchAll(/v_old := \$e\$([\s\S]*?)\$e\$; v_new := \$e\$([\s\S]*?)\$e\$;/g)){
   assert.equal(body.split(m[1]).length-1,1);
   body=body.replace(m[1],m[2]);
 }
}
edits(priority,'-- 5. bulk admission:','-- 6. course page cycle:');
const midBody=body;
edits(backoff,'-- 6. bulk re-offer:','-- 7. platform health:');
const reofferActor='bulk-admit tick (offered again)', newActor='bulk-admit tick';
// Source models only: actual thresholds/settings, full key lineage and caller logs must be provided by owner.
function proofGate({setting='container',readings=1,covered=1,shas=1,rules='r',current='r',clean=true}={}){
 if(setting!=='container')return 'setting_db';
 if(!readings)return 'no_readings';
 if(covered!==readings||shas!==1)return 'not_covered';
 if(rules!==current)return 'rules_changed';
 if(!clean)return 'equivalence_not_clean';
 return 'candidates';
}
function cleanEquivalent(rows,{field='english',build='old',rules='r',minimum=20,scope='rules_sha'}={}){
 const q=rows.filter(x=>x.field===field&&x.build===build&&(scope==='build'||x.rules===rules));
 return new Set(q.map(x=>x.job)).size>=minimum&&q.every(x=>x.equal)&&
   (scope!=='build'||q.some(x=>x.rules===rules&&x.equal));
}
function eligible(rows,{now=100,recheck=30,limit=400}={}){
 return rows.filter(x=>x.offered==null&&(x.checked==null||x.checked<now-recheck))
  .sort((a,b)=>Number(b.lacks)-Number(a.lacks)||(a.checked??a.skipped)-(b.checked??b.skipped)||a.id-b.id).slice(0,Math.max(0,limit));
}
function reofferTick(rows,options={}){
 const now=options.now??100;
 if(options.on===false||options.lock===false)return {events:[],rows};
 const picked=new Set(eligible(rows,options).map(x=>x.id));
 const events=[];
 const result=rows.map(x=>{
   if(!picked.has(x.id)||x.year!==2027)return x;
   const open=proofGate(x.gate)==='candidates';
   if(open)events.push({id:x.id,by:reofferActor,decision:x.decision});
   return {...x,checked:now,offered:open?now:null};
 });
 return {events,rows:result};
}
const row=(id,extra={})=>({id,year:2027,lacks:true,offered:null,checked:null,skipped:0,gate:{},decision:'held',...extra});
// This is a reporting contract: the recorded by identifies the compiled path, not the actual invocation.
function attribute({by,runId,gateTransition}){
 return {path:by===reofferActor?'skipped_reoffer':by===newActor?'new_watermark':'unknown',
    invocation:runId??null,whyGateOpened:gateTransition??null};
}
function totals(events){
 return {decisions:events.length,writeRows:events.filter(e=>e.decision==='admitted').length,
  same:events.filter(e=>e.decision==='same').length,held:events.filter(e=>e.decision==='held').length};
}
test('01 exact source bytes and sequential body guard checks; no SQL',()=>{
 assert.equal(md5(oldBody),'c114d20f58e43fd470c6569965ada3cd');
 assert.equal(md5(midBody),'4385287e7597ef3381538afc6b79fc87');
 assert.equal(md5(body),'8f9dd88ca650d290a5ff73ae2034f326');
 assert.ok(priority.includes(md5(oldBody))&&backoff.includes(md5(midBody)));
});
test('02 catalogue minute, lane B target and appended fast path',()=>{
 assert.ok(bulk.includes("'bulk-admit', null, 'select security.bulk_admit_tick_v1()'"));
 assert.ok(bulk.includes("'* * * * *', 'B', 4, true, 'live'"));
 assert.ok(lane.includes("cron.schedule('rollup-scheduler-b', '* * * * *'"));
 assert.ok(backoff.includes("select security.bulk_admit_tick_v1() || security.admit_ready_tick_v1()"));
});
test('03 exact by string is in re-offer path not new watermark; bk trace uses stored by',()=>{
 assert.ok(body.includes("security.bulk_admit_v1(v_re_rows, '"+reofferActor+"')"));
 assert.ok(body.includes("security.bulk_admit_v1(v_rows, '"+newActor+"')"));
 assert.ok(trace.includes("'writer', v_bulk.\"by\""));
 assert.ok(trace.includes("where v_bulk.outcome = 'admitted'"));
 assert.ok(bulk.includes("select v_key, p_by, (o->>'candidate_id')::bigint"));
});
test('04 existing owner screenshot bk:5470 label proves path, not invocation ID or why gate opened',()=>{
 assert.deepEqual(attribute({by:reofferActor}),{path:'skipped_reoffer',invocation:null,whyGateOpened:null});
 assert.equal(attribute({by:newActor}).path,'new_watermark');
 assert.equal(attribute({by:'offered again'}).path,'unknown');
});
test('05 source gate: settings, coverage, rules and clean equivalence all required',()=>{
 for(const s of ["return 'setting_db'","return 'no_readings'","return 'not_covered'","return 'rules_changed'","return 'equivalence_not_clean'","return 'candidates'"])assert.ok(proof.includes(s));
 assert.deepEqual([proofGate({setting:'db'}),proofGate({readings:0}),proofGate({covered:0}),proofGate({shas:2}),proofGate({current:'other'}),proofGate({clean:false}),proofGate()],
 ['setting_db','no_readings','not_covered','not_covered','rules_changed','equivalence_not_clean','candidates']);
});
test('06 prior build can qualify under job-build equivalence; newer deployment not cause proof',()=>{
 assert.ok(proof.includes("security.d74_proof_equivalence_clean_v1(p_field, k->>'reader_build', cur)"));
 assert.ok(eq.includes("where x.field = p_field and x.reader_build = p_build"));
 const old=[...Array(20)].map((_,i)=>({job:i,field:'english',build:'old',rules:'r',equal:true}));
 assert.equal(cleanEquivalent(old),true);
 assert.equal(cleanEquivalent(old,{build:'new'}),false);
 assert.equal(cleanEquivalent(old.slice(0,19)),false);
 assert.equal(cleanEquivalent(old.map((x,i)=>({...x,equal:i!==0}))),false);
});
test('07 global build scope still requires same-rule positive; rules scope requires distinct jobs',()=>{
 const other=[...Array(20)].map((_,i)=>({job:i,field:'english',build:'old',rules:'other',equal:true}));
 assert.equal(cleanEquivalent(other,{scope:'build'}),false);
 assert.equal(cleanEquivalent([...other,{...other[0],job:21,rules:'r'}],{scope:'build'}),true);
 assert.equal(cleanEquivalent([...other,{...other[0],job:21,rules:'r'}]),false);
 assert.equal(cleanEquivalent(Array(20).fill({...other[0],rules:'r'})),false);
});
test('08 disabled/busy tick no events; no start from deployment timestamp',()=>{
 assert.ok(body.includes("if security.pipeline_num_v1('bulk_admit.enabled', 1) < 1"));
 assert.ok(body.includes("pg_try_advisory_xact_lock(hashtext('bulk-admit-tick'))"));
 assert.equal(reofferTick([row(1)],{on:false}).events.length,0);
 assert.equal(reofferTick([row(1)],{lock:false}).events.length,0);
});
test('09 missing-field priority is order not filter; already-filled permitted if capacity exists',()=>{
 assert.ok(body.includes('false) desc,  -- CF-247 s1943: missing-field first'));
 assert.deepEqual(eligible([row(1,{lacks:false}),row(2)],{limit:1}).map(r=>r.id),[2]);
 assert.deepEqual(eligible([row(1,{lacks:false}),row(2)],{limit:2}).map(r=>r.id),[2,1]);
});
test('10 last-checked backoff strict; longest unchecked then key',()=>{
 assert.ok(body.includes("s.last_checked_at < now() - make_interval"));
 assert.ok(body.includes("coalesce(s.last_checked_at, s.skipped_at), s.candidate_id"));
 assert.deepEqual(eligible([row(1,{checked:70}),row(2,{checked:69}),row(3,{checked:10}),row(4,{offered:40})]).map(r=>r.id),[3,2]);
});
test('11 source gate shut records check; later opens, records one re-offer only',()=>{
 let a=reofferTick([row(1,{gate:{clean:false}})],{now:100});
 assert.equal(a.events.length,0);assert.equal(a.rows[0].checked,100);
 a.rows[0].gate.clean=true;
 assert.equal(reofferTick(a.rows,{now:130}).events.length,0);
 a=reofferTick(a.rows,{now:131});
 assert.equal(a.events[0].by,reofferActor);
 assert.equal(reofferTick(a.rows,{now:180}).events.length,0);
});
test('12 same value and different held value are decisions not writes; proof holds stay first',()=>{
 assert.ok(bulk.includes("if jsonb_array_length(x->'reasons') > 0"));
 assert.ok(bulk.includes("jsonb_build_object('outcome', 'same')"));
 assert.ok(bulk.includes("jsonb_build_array('BULK_DIFFERENT_VALUE')"));
 const r=reofferTick([row(1,{lacks:false,decision:'same'}),row(2,{decision:'held'})]);
 assert.deepEqual(totals(r.events),{decisions:2,writeRows:0,same:1,held:1});
});
test('13 closed-hour owner arithmetic, no inference unique candidates/first fills',()=>{
 const reasons=[93,57,28,10,5,1];
 assert.equal(reasons.reduce((a,b)=>a+b,0),194);
 assert.equal(194+27,221);
 assert.equal(221-197,24);
 assert.equal(221+2,223);
 assert.equal(221+12,233);
 assert.equal(233-223,10); // fee proof-vs-judgement count; link receipts non-admissions separately
});
