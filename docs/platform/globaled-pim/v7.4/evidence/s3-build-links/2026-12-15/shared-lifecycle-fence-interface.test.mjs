import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import {createHash} from 'node:crypto';

// PC-V74-PARALLEL-01 / R8, interface review only, responding to S2-L1 #2703.
// Run on the read-only Pilot checkout at c0267ba15d0729b2eb13433c994371510561968b
// using PILOT_MAIN_ROOT, or local copies below. Historical schema is NOT live.
// No SQL execution, migration, shared helper implementation, API or data change.
// Models represent specific source predicates and possible contract choices,
// not authority to change any policy. S1/COORD own selection-fences decision.
const root=process.env.PILOT_MAIN_ROOT;
const read=(p,f)=>fs.readFileSync(root?path.join(root,p):new URL(f,import.meta.url),'utf8');
const baseline=read('supabase/live-capture/baseline/schema.sql','./source/baseline.sql');
const picker=read('supabase/migrations/20261119100000_cf247_s666_lazy_pick_time_budget.sql','./source/s666-link-picker.sql');
const s1394=read('supabase/migrations/20261201234500_cf247_s1394_search_probe_first.sql','./source/s1394-link-picker.sql');
const cycle=read('supabase/migrations/20261215150000_cf247_s1905_course_page_cycle.sql','./source/s1905-course-page-cycle.sql');
const admit=read('supabase/migrations/20261216233000_cf247_s1943_engine_admit_what_is_missing.sql','./source/s1943-admit-missing.sql');
const vet=read('supabase/migrations/20261216150000_cf247_s1929_capture_vet_before_read.sql','./source/s1929-capture-vet.sql');
const scout=read('supabase/migrations/20261216040000_cf247_s1918_cycle_uniscout_runs_follow_template.sql','./source/s1918-cycle-uniscout.sql');
const md5=s=>createHash('md5').update(s).digest('hex');
const cut=(s,a,b)=>{const i=s.indexOf(a);assert.notEqual(i,-1,a);const j=s.indexOf(b,i);assert.notEqual(j,-1,b);return s.slice(i,j);};
const sec=name=>cut(baseline,'CREATE OR REPLACE FUNCTION "security"."'+name+'"','ALTER FUNCTION "security"."'+name+'"');
const pub=name=>cut(baseline,'CREATE OR REPLACE FUNCTION "public"."'+name+'"','ALTER FUNCTION "public"."'+name+'"');
const gate=sec('search_stop_gate_v1'),enqueue=sec('course_link_search_enqueue_v1');
const pageNeeded=sec('course_page_needed_search_rule_v1');
const spend=pub('svc_fc_spend'),block=sec('link_search_block_v1');
const od3=cut(admit,'create or replace function security.admit_course_lacks_v1','$f$;');
const courses={active:{provider:'p',life:'active',intl:true},unknown:{provider:'p',life:'active',intl:null},domestic:{provider:'p',life:'active',intl:false},retired:{provider:'p',life:'inactive',intl:true},other:{provider:'different',life:'active',intl:true}};
const row=(id,extra={})=>({id,provider:'p',search:'queued',needed:'search_requested',reason:'[rule l4-page-needed-search-v1]',stopped:false,person:false,hold:false,none:false,rejected:false,...extra});
// AST-free acceptance oracle for the existing call interface. Provider-only
// null course is valid; a supplied missing key is not the same as no key.
// Strings are review reasons only; no new reason enum or API is proposed.
function oldGate(r){
 if(r.stopped&&!r.person)return 'search_stopped';
 if(r.id!==null&&r.hold)return 'remediation_hold';
 if(r.id!==null&&r.none)return 'no_page_by_provider';
 if(r.id!==null&&r.rejected)return 'course_stopped';
 return null;
}
function identityHold(r,cs=courses){
 if(r.id===null)return null;
 const c=cs[r.id];
 if(!c||c.provider!==r.provider)return 'identity_not_proved';
 return c.life==='active'?null:'course_inactive';
}
function guardedLinkGate(r,cs=courses){return identityHold(r,cs)??oldGate(r);}
function broadGate(r,cs=courses){const c=cs[r.id];return !c||c.life!=='active'||c.intl!==true?'course_inactive':oldGate(r);}
const intlCycle=(r,cs=courses)=>r.id!==null&&identityHold(r,cs)===null&&cs[r.id].intl===true;
function backEdge(r,stop){
 if(r.needed==='search_requested'&&r.reason.startsWith('[rule l4-page-needed-search-v1]')&&(['none','error'].includes(r.search)||(r.search==='queued'&&stop!==null)))
  return {...r,needed:'open',returnedBecause:['none','error'].includes(r.search)?'no_page':stop};
 return {...r};
}
function lifecycleSafeBack(r,cs=courses){
 return identityHold(r,cs)!==null?{...r}:backEdge(r,guardedLinkGate(r,cs));
}
test('pinned source: audience eligibility differs between link search and OD3/cycle seed',()=>{
 assert.equal(md5(baseline),'40cf02f4e8f5a6c2cb53bf351c55eccc');
 assert.equal(md5(picker),'bcb8b92dd4b992f5f9dabec70e0b72cd');
 assert.equal(md5(cycle),'9ca8b6d659f7d7f5711833a3a0013ff0');
 assert.equal(md5(admit),'73468165fedd1e32bbfde763ae578f9f');
 assert.equal(md5(vet),'94b46c10095c51d997eced8a19bbf9a3');
 assert.equal(md5(scout),'0084537d8588cc5e70b2799149483c0d');
 assert.match(enqueue,/where c.lifecycle_status = 'active'/);
 assert.doesNotMatch(enqueue,/open_to_international/);
 assert.doesNotMatch(gate,/open_to_international|lifecycle_status/);
 assert.equal(md5(s1394),'c59e6df30f14b09dc33860bfafbbe8cb');
 const linkPicker=cut(picker,'CREATE OR REPLACE FUNCTION public.svc_course_link_search_next(p_limit integer)','$function$;');
 const patch=s1394.match(/select pg_temp\.s1394_patch\('public\.svc_course_link_search_next\(integer\)',\s*\$o\$([\s\S]*?)\$o\$,\s*\$n\$([\s\S]*?)\$n\$\);/);
 assert.ok(patch);assert.equal(linkPicker.split(patch[1]).length-1,1);
 assert.doesNotMatch(linkPicker.replace(patch[1],patch[2]),/open_to_international|lifecycle_status/);
 assert.match(cycle,/where c2.lifecycle_status = 'active' and c2.open_to_international/);
 assert.match(od3,/c.lifecycle_status = 'active' and c.open_to_international is true/);
 const c=cut(baseline,'CREATE TABLE IF NOT EXISTS "catalogue"."courses"','ALTER TABLE "catalogue"."courses"');
 assert.match(c,/"open_to_international" boolean,/);
});
test('provider-only gate calls are not missing-course claims; preserve existing stop/bypass contract',()=>{
 assert.match(gate,/"p_course" "uuid" DEFAULT NULL/);
 assert.match(spend,/security\.search_stop_gate_v1\(p_provider_id\) = 'search_stopped'/);
 assert.match(block,/security\.search_stop_gate_v1\(p_provider, null, null, v_person\) = 'search_stopped'/);
 for(const stopped of [false,true])for(const person of [false,true]){
  const r=row(null,{stopped,person});
  assert.equal(guardedLinkGate(r),oldGate(r));
  // A naked shared OD3 predicate (without the null-course scope check)
  // produces the wrong reason, and callers compare specifically to search_stopped.
  assert.equal(broadGate(r),'course_inactive');
 }
 assert.equal(guardedLinkGate(row(null,{stopped:true})),'search_stopped');
});
test('using OD3 audience in the generic link gate is a policy delta, not a lifecycle-only refactor',()=>{
 for(const id of ['unknown','domestic']){
  const r=row(id);
  assert.equal(oldGate(r),null);assert.equal(guardedLinkGate(r),null);
  assert.equal(broadGate(r),'course_inactive'); // active is mislabelled
  assert.equal(intlCycle(r),false); // intended existing international-only cycle
 }
 assert.equal(intlCycle(row('active')),true);
 // None of the null/false audience controls is authorisation for paid work.
});
test('non-null missing and wrong-provider keys are distinct from provider-only input; person bypass preserves existing non-lifecycle holds',()=>{
 assert.equal(guardedLinkGate(row('missing')),'identity_not_proved');
 assert.equal(guardedLinkGate(row('other')),'identity_not_proved');
 assert.equal(guardedLinkGate(row('retired',{stopped:true,person:true})),'course_inactive');
 assert.equal(guardedLinkGate(row('active',{stopped:true,person:true})),null);
 for(const [flag,why] of [['hold','remediation_hold'],['none','no_page_by_provider'],['rejected','course_stopped']])
  assert.equal(guardedLinkGate(row('active',{person:true,[flag]:true})),why);
});
test('source back edge: non-null gate reason returns rule-requested work to open before lifecycle-filtered forward selection',()=>{
 const back=cut(pageNeeded,'with back as (','get diagnostics v_back');
 const forward=cut(pageNeeded,'for w in','loop');
 assert.match(back,/n.state = 'search_requested'/);
 assert.match(back,/s.state = 'queued' and security\.search_stop_gate_v1\(n.provider_id, n.course_id\) is not null/);
 assert.match(back,/set state = 'open'/);
 assert.doesNotMatch(back,/lifecycle_status/);
 assert.match(forward,/c.lifecycle_status = 'active'/);
});
test('counterexample: adding course_inactive to shared gate alone can reopen a retained retired Layer 4 work item',()=>{
 const r=row('retired');
 assert.equal(backEdge(r,oldGate(r)).needed,'search_requested');
 const bad=backEdge(r,guardedLinkGate(r));
 assert.equal(bad.needed,'open');assert.equal(bad.returnedBecause,'course_inactive');
 assert.deepEqual(lifecycleSafeBack(r),r);
 // Terminal no-page/error back edges are independent of gate; keep inactive
 // item/history unchanged. Actual disposition belongs to Layer 4, not Links.
 for(const search of ['none','error']){
  const retired=row('retired',{search});
  assert.equal(backEdge(retired,guardedLinkGate(retired)).needed,'open');
  assert.deepEqual(lifecycleSafeBack(retired),retired);
  assert.equal(lifecycleSafeBack(row('active',{search})).needed,'open');
 }
 const active=row('active',{hold:true});
 assert.equal(lifecycleSafeBack(active).needed,'open');
 assert.equal(lifecycleSafeBack(active).returnedBecause,'remediation_hold');
 // Reactivation returns the same item to the existing rules, no manual requeue.
 const reactivated={...courses,retired:{...courses.retired,life:'active'}};
 assert.equal(lifecycleSafeBack({...r,hold:true},reactivated).needed,'open');
});
test('cycle: retained rows also feed provider rank and provider-level UniScout, not only refind/capture',()=>{
 const roster=cut(cycle,'-- the order of universities:','-- 1. re-point');
 assert.match(roster,/from pipeline.course_page_cycle_state t left join pipeline.d74_intake_priority/);
 assert.match(roster,/count\(\*\) desc/);
 assert.doesNotMatch(roster,/lifecycle_status|open_to_international/);
 const launch=cut(cycle,'-- 2. UniScout','-- 3. capture');
 assert.match(launch,/select o.provider_id from unnest\(v_prov, v_rk, v_open\)/);
 assert.match(launch,/security.university_run_start_v1/);
 assert.match(scout,/security\.workflow_attach_v1/);
 // Model just the course-cycle-derived provider list, not independently
 // authorised provider-level workflow. A gate on *two* later row picks would
 // leave a provider appearing solely through its stale cycle row.
 const cs={...courses,sole:{provider:'stale',life:'inactive',intl:true}};
 const rows=[row('sole',{provider:'stale'}),row('active')];
 assert.deepEqual([...new Set(rows.map(r=>r.provider))],['stale','p']);
 assert.deepEqual([...new Set(rows.filter(r=>intlCycle(r,cs)).map(r=>r.provider))],['p']);
});
test('cycle: prior candidate/evidence can enter read/vet stages after new refind and capture are fenced',()=>{
 const cand=cut(cycle,'-- the page text of captured candidates','-- 2. UniScout');
 assert.match(cand,/from pipeline.course_page_cycle_state t/);
 assert.match(cand,/t.candidate_crawls is not null/);
 assert.match(cand,/security\.page_text_ensure_v1/);
 assert.doesNotMatch(cand,/lifecycle_status|open_to_international/);
 const vetLoop=cut(vet,'for vt in','exit when clock_timestamp() >= v_cut;');
 assert.match(vetLoop,/t.evidence_id is not null and t.read_at is null and t.vet_reason is null/);
 assert.doesNotMatch(vetLoop,/lifecycle_status|open_to_international/);
 assert.match(vet,/security\.field_check_apply_v1/);
 assert.match(vet,/public\.svc_ondemand_submit_v1/);
 // Synthetic historical candidate and stored evidence were obtained BEFORE
 // retirement. A two-selection-only fix is not proof of downstream exclusion.
 const rs=[row('retired',{priorEvidence:'e-old',readAt:null}),row('active',{priorEvidence:'e-good',readAt:null})];
 const awaiting=rs.filter(r=>r.priorEvidence&&r.readAt===null);
 assert.deepEqual(awaiting.map(r=>r.id),['retired','active']);
 assert.deepEqual(awaiting.filter(r=>intlCycle(r)).map(r=>r.id),['active']);
 // No evidence deleted, no actual read job or ledger event emitted.
 assert.equal(rs[0].priorEvidence,'e-old');
});
