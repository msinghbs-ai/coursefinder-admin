import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import {createHash} from 'node:crypto';

// PC-V74-PARALLEL-01 / R8: review-only, no executable SQL, I/O to services,
// real keys, capture, spend, scheduling, or Pilot edit. This is an interface
// counterexample, NOT an implementation, schema proposal or live proof.
// Run with PILOT_MAIN_ROOT pinned at c0267ba15d0729b2eb13433c994371510561968b.
// Local fallback source copies/excerpts are for the offline rehearsal only.
const root=process.env.PILOT_MAIN_ROOT;
const read=(p,f)=>fs.readFileSync(root?path.join(root,p):new URL(f,import.meta.url),'utf8');
const baseline=read('supabase/live-capture/baseline/schema.sql','./source/baseline.sql');
const picker=read('supabase/migrations/20261119100000_cf247_s666_lazy_pick_time_budget.sql','./source/s666-link-picker.sql');
const worker=read('supabase/functions/coverage-sweep/index.ts','./source/link-search-worker-excerpt.ts');
const share=read('supabase/functions/coverage-sweep/link-share.ts','./source/link-share.ts');
const md5=s=>createHash('md5').update(s).digest('hex');
const cut=(s,a,b)=>{let i=s.indexOf(a);assert.notEqual(i,-1);let j=s.indexOf(b,i);assert.notEqual(j,-1);return s.slice(i,j);};
const rpcBody=name=>cut(baseline,'CREATE OR REPLACE FUNCTION "public"."'+name+'"','ALTER FUNCTION "public"."'+name+'"');
const recordBody=rpcBody('svc_course_link_search_record');
const cacheBody=rpcBody('svc_course_link_search_prior_v1');
const bindBody=cut(baseline,'CREATE OR REPLACE FUNCTION "security"."course_link_bind_v1"','ALTER FUNCTION "security"."course_link_bind_v1"');
const workerLink=cut(worker,'if (mode === "link_search") {','picked: items.length, searched, found, failed, ms: Date.now() - t0 });');
const key=q=>String(q||'').normalize('NFKC').toLowerCase().replace(/\s+/g,' ').trim();
const A='Course A site:example.invalid', B='Course B site:example.invalid';
const U='https://example.invalid/course-a', V='https://example.invalid/course-b';
const row=(extra={})=>({id:'c1',provider:'p1',stage:'title',life:'active',actualProvider:'p1',state:'queued',attempt:'old',query:A,sentAt:10,attempts:0,results:[U],answer:{key:key(A),originAttempt:'old',answeredAt:12,urls:[U]},bound:null,...extra});

// Repository snapshot model. The real RPC body and setting must be checked by
// S1-Build; model approximates successful URL selection only in a synthetic case.
function claim(r,attempt,query,at){Object.assign(r,{state:'sent',attempt,query,sentAt:at});return {id:r.id,provider:r.provider,attempt,query,stage:r.stage};}
function baselinePrior(r,q,now,hours=24){return key(r.query)===key(q)&&r.state!=='sent'&&Array.isArray(r.results)&&r.sentAt>=now-hours?r.results:undefined;}
function baselineResult(r,c,response){
 if(r.id!==c.id||r.state!=='sent')return 'not_sent';
 if(['time budget','credit budget'].includes(response.error)){r.state='queued';return 'requeued';}
 if(response.http!==200){r.attempts++;r.state='queued';r.results={http:response.http};return 'failed';}
 r.results=response.urls;r.state=response.urls.length?'found':'none';
 if(response.urls.length)r.bound=response.urls[0];return r.state;
}
// Proposed acceptance oracle: opaque current member claim + provider/stage/query
// scope, authoritative lifecycle, and answered-query provenance. Names are
// illustrative only. No recommendation to persist new columns or make a new RPC.
// A legitimate prior answer may originate from another exact-query member.
function current(r,c){
 return r.id===c.id&&r.state==='sent'&&r.life==='active'&&r.provider===r.actualProvider&&
 r.provider===c.provider&&r.attempt===c.attempt&&r.stage===c.stage&&key(r.query)===key(c.query);
}
function verifiedPrior(r,q,now,hours=24){
 const a=r.answer;
 return a&&a.originAttempt&&a.key===key(q)&&Array.isArray(a.urls)&&a.answeredAt<=now&&a.answeredAt>=now-hours?a:undefined;
}
function guardedResult(r,c,response){
 if(!current(r,c))return 'stale_or_ineligible';
 if(['time budget','credit budget'].includes(response.error)){r.state='queued';return 'requeued';}
 if(response.http!==200){r.attempts++;r.state='queued';return 'failed';}
 const answer=response.answer;
 if(!answer||!answer.originAttempt||answer.key!==key(c.query)||!Array.isArray(answer.urls))return 'unproven_answer';
 r.results=[...answer.urls];r.answer=answer;r.state=answer.urls.length?'found':'none';
 // Candidate is not a verified bind; even a bind does not imply admission.
 if(answer.urls.length&&response.bindAccepted)r.bound=answer.urls[0];
 return {candidate:r.state,bind:answer.urls.length?(response.bindAccepted?'bound':'not_bound'):'none',admission:'not_proved'};
}
const answer=(c,urls,at=20)=>({key:key(c.query),originAttempt:c.attempt,answeredAt:at,urls});
const ok=(c,urls,bindAccepted=true)=>({http:200,urls,answer:answer(c,urls),bindAccepted});

test('repository anchors: claim overwrites query and freshness but retains results; historical recorder/cache and worker omit attempt revision',()=>{
 assert.equal(md5(baseline),'40cf02f4e8f5a6c2cb53bf351c55eccc');
 assert.equal(md5(picker),'bcb8b92dd4b992f5f9dabec70e0b72cd');
 const upd=cut(picker,"update pipeline.course_link_search s set state = 'sent'","returning s.course_id, s.provider_id, s.stage, s.query");
 assert.match(upd,/sent_at = now\(\), req_id = null/);assert.match(upd,/query = case p.stage/);assert.doesNotMatch(upd,/results\s*=/);
 assert.match(recordBody,/where course_id = p_course_id and state = 'sent' for update/);
 assert.match(recordBody,/if p_error in \('time budget', 'credit budget'\) then\s+update pipeline.course_link_search set state = 'queued' where course_id = p_course_id/);
 assert.doesNotMatch(recordBody,/p_attempt|p_sent_at|p_query|lifecycle_status/);
 assert.match(cacheBody,/s.state <> 'sent' and jsonb_typeof\(s.results\) = 'array'/);
 assert.match(cacheBody,/s.sent_at >= now\(\) - make_interval/);
 assert.match(cacheBody,/select distinct on \(k\) k, s.results/);
 assert.match(share,/const key = linkQueryKey\(it.query\)/);
 assert.match(workerLink,/Array.isArray\(prior\[g.key\]\)/);
 const calls=[...workerLink.matchAll(/rpc\("svc_course_link_search_record", \{([^}]+)\}/g)].map(m=>m[1]);
 assert.equal(calls.length,4);
 for(const c of calls){assert.match(c,/p_course_id: it.course_id/);assert.doesNotMatch(c,/p_attempt|p_sent_at|p_query|p_provider_id/);}
});
test('changed query after no-cost refusal can relabel Q1 answer as Q2 in historical model',()=>{
 const r=row(),c=claim(r,'new',B,100);
 assert.equal(baselineResult(r,c,{http:0,error:'credit budget'}),'requeued');
 assert.equal(r.attempts,0);assert.deepEqual(baselinePrior(r,B,101),[U]);
 assert.equal(verifiedPrior(r,B,101),undefined);
 assert.equal(verifiedPrior(r,A,101),undefined); // genuine answer age, not refreshed claim time
});
test('even same-query prior answer cannot gain freshness from a time-budget requeue',()=>{
 const r=row(),c=claim(r,'new',A,100);
 baselineResult(r,c,{http:0,error:'time budget'});
 assert.deepEqual(baselinePrior(r,A,101),[U]);
 assert.equal(verifiedPrior(r,A,101),undefined);
 const valid=row({answer:{key:key(A),originAttempt:'answer-2',answeredAt:99,urls:[]}});
 assert.deepEqual(verifiedPrior(valid,'  COURSE A  SITE:example.invalid ',101).urls,[]);
 assert.equal(verifiedPrior(valid,B,101),undefined);
});
test('late successful callback for replaced claim would mutate latest sent row; proposed result fence holds it',()=>{
 const r=row(),old=claim(r,'a1',A,10),fresh=claim(r,'a2',B,30);
 const before=structuredClone(r);
 const bad=structuredClone(r);assert.equal(baselineResult(bad,old,ok(old,[U])),'found');assert.equal(bad.bound,U);
 assert.equal(guardedResult(r,old,ok(old,[U])),'stale_or_ineligible');assert.deepEqual(r,before);
 assert.deepEqual(guardedResult(r,fresh,ok(fresh,[V])),{candidate:'found',bind:'bound',admission:'not_proved'});
 assert.equal(r.bound,V);
 const after=structuredClone(r);assert.equal(guardedResult(r,fresh,ok(fresh,[V])),'stale_or_ineligible');assert.deepEqual(r,after);
});
test('stale failure and budget callbacks must not consume or requeue a newer claim',()=>{
 for(const failure of [{http:503,error:'unavailable'},{http:0,error:'credit budget'},{http:0,error:'time budget'}]){
  const r=row(),old=claim(r,'a1',A,10);claim(r,'a2',B,30);
  const before=structuredClone(r),bad=structuredClone(r);
  assert.ok(['failed','requeued'].includes(baselineResult(bad,old,failure)));
  assert.equal(guardedResult(r,old,failure),'stale_or_ineligible');assert.deepEqual(r,before);
 }
 const r=row(),fresh=claim(r,'a2',B,30);
 assert.equal(guardedResult(r,fresh,{http:0,error:'time budget'}),'requeued');assert.equal(r.attempts,0);
});
test('mixed shared group: same proven answer, current active member only; retired/cross-provider member unchanged',()=>{
 const good=row({id:'good'}),retired=row({id:'retired'}),wrong=row({id:'wrong'});
 const cg=claim(good,'g1',A,10),cr=claim(retired,'r1',A,10),cw=claim(wrong,'w1',A,10);
 retired.life='retired';wrong.actualProvider='p2';
 const rg=ok(cg,[U]),before=[structuredClone(retired),structuredClone(wrong)];
 assert.equal(guardedResult(retired,cr,rg),'stale_or_ineligible');
 assert.equal(guardedResult(wrong,cw,rg),'stale_or_ineligible');
 assert.deepEqual([retired,wrong],before);
 assert.deepEqual(guardedResult(good,cg,rg),{candidate:'found',bind:'bound',admission:'not_proved'});
 // Cross-member exact-query reuse is allowed; not a per-course-only cache.
 const sibling=row({id:'sibling'}),cs=claim(sibling,'s1',A,15);
 assert.equal(guardedResult(sibling,cs,rg).bind,'bound');
});
test('same member with mismatched response identity is held; proven no-result may be reused with zero new search',()=>{
 const r=row(),c=claim(r,'new',B,30),before=structuredClone(r);
 assert.equal(guardedResult(r,c,{http:200,answer:{key:key(A),originAttempt:'old',answeredAt:29,urls:[U]}}),'unproven_answer');
 assert.deepEqual(r,before);
 assert.deepEqual(guardedResult(r,c,{http:200,answer:{key:key(B),originAttempt:'other-member',answeredAt:29,urls:[]}}),{candidate:'none',bind:'none',admission:'not_proved'});
});
test('historical recorder found is not a bound or admitted receipt; protected bind remains unchanged',()=>{
 assert.match(recordBody,/perform security.course_link_bind_v1[\s\S]*?return 'found'/);
 assert.match(bindBody,/RETURNS "void"/);
 assert.match(bindBody,/where not security.page_refused_v1/);
 assert.match(bindBody,/where pipeline.coverage_course_pages.status <> 'bound' or pipeline.coverage_course_pages.basis in/);
 const r=row({bound:U}),c=claim(r,'a2',B,30);
 assert.deepEqual(guardedResult(r,c,ok(c,[V],false)),{candidate:'found',bind:'not_bound',admission:'not_proved'});
 assert.equal(r.bound,U);
});
