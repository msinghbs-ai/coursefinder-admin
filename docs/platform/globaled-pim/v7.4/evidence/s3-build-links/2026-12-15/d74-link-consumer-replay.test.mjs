import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
// Source-anchored disposable assertions and a deliberately simple interleaving model.
// NOT PostgreSQL execution, production replay or canonical admission evidence.
// Reproduce with read-only worktrees: PILOT_MAIN_ROOT=c0267ba15... checkout path;
// PILOT_LINKS_ROOT=8262870ac... checkout path. No network or database invocation.
const read = (root, repoPath, localPath) => fs.readFileSync(root ? path.join(root, repoPath) : new URL(localPath, import.meta.url), 'utf8');
const main=process.env.PILOT_MAIN_ROOT, links=process.env.PILOT_LINKS_ROOT;
const migration=read(links,'supabase/migrations/20261217170400_cf247_v74_link_state_reconciliation.sql','./review/supabase/migrations/20261217170400_cf247_v74_link_state_reconciliation.sql');
const writer=read(main,'supabase/migrations/20261215040000_cf247_v72_unifinder_link_writer.sql','./source/v72-link-writer.sql');
const planner=read(main,'supabase/migrations/20261213190000_cf247_s1771_plan_official_links.sql','./source/plan-official-links.sql');
const baseline=read(main,'supabase/live-capture/baseline/schema.sql','./source/baseline.sql');
const body = (s,from,to) => s.split(from)[1].split(to)[0];
const proofs = body(writer,'CREATE OR REPLACE FUNCTION security.d74_link_proofs_v1','CREATE OR REPLACE FUNCTION security.page_text_ensure_v1');
const work = body(proofs,'work_all as (','work_res as materialized');
const tick = body(writer,'CREATE OR REPLACE FUNCTION security.d74_links_tick_v1','-- G1: a catalogued rollup target');
const reconcile = body(migration,'create or replace function security.v74_link_state_reconcile_v1','revoke all on function security.v74_link_state_reconcile_v1');
const proposal = body(baseline,'CREATE OR REPLACE FUNCTION "security"."no_page_propose_v1"()','ALTER FUNCTION "security"."no_page_propose_v1"');
const patch=body(migration,'do $proposal$','end $proposal$;');

test('D74 consumer enumerates evidence-bearing work and does not consume course_link_search or no-page reopen by itself',()=>{
 assert.match(tick,/r := security\.d74_link_batch_v1\(w\.id/);
 assert.match(writer,/for item in select \* from security\.d74_link_proofs_v1/);
 assert.match(work,/OFFICIAL_COURSE_BINDING_MISSING/);
 assert.match(work,/select 'no_link', co\.id, g\.evidence_id/);
 assert.match(work,/select 'no_link', co\.id, e\.id/);
 assert.match(work,/select 'no_link', co\.id, pc\.evidence_id/);
 assert.doesNotMatch(work,/course_link_search|course_no_page/);
 assert.match(planner,/catalogue\.course_links l join catalogue\.courses c/);
 assert.match(planner,/coverage_course_pages g join pipeline\.evidence_artifacts e/);
 assert.doesNotMatch(planner,/course_link_search|course_no_page/);
 // A missing link without applicable stored evidence has no work row here; the sibling with a
 // current copy enters proof, not admission. A queue row or reopening isn't evidence.
 const keys=[{id:'missing',active:true,noPage:'reopened',legacy:'queued',evidence:false},{id:'healthy',active:true,evidence:true},{id:'retired',active:false,evidence:true}];
 const offer=xs=>xs.filter(x=>x.active&&x.evidence).map(x=>x.id);
 assert.deepEqual(offer(keys),['healthy']);
});
test('E1 reason-code order distinguishes busy and stale; valid peer remains independently runnable',()=>{
 assert.match(reconcile,/for update skip locked/);
 assert.match(reconcile,/NO_CURRENT_ROW_OR_BUSY/);
 assert.match(reconcile,/for share nowait/);
 assert.match(reconcile,/exception when lock_not_available then\s+return 'CURRENT_ROW_BUSY'/);
 assert.match(reconcile,/STALE_NO_PAGE_REVISION/);
 assert.match(reconcile,/STALE_SEARCH_REVISION/);
 assert.match(reconcile,/CURRENT_PROTECTION_OR_CHANGED_INPUT/);
 const settle=x=>x.busy?'NO_CURRENT_ROW_OR_BUSY':x.staleNoPage?'STALE_NO_PAGE_REVISION':x.searchBusy?'CURRENT_ROW_BUSY':x.staleSearch?'STALE_SEARCH_REVISION':x.changedProtection?'CURRENT_PROTECTION_OR_CHANGED_INPUT':'SEARCH_PENDING';
 const sample=[{busy:true},{staleNoPage:true},{searchBusy:true},{staleSearch:true},{changedProtection:true},{}];
 assert.deepEqual(sample.map(settle),['NO_CURRENT_ROW_OR_BUSY','STALE_NO_PAGE_REVISION','CURRENT_ROW_BUSY','STALE_SEARCH_REVISION','CURRENT_PROTECTION_OR_CHANGED_INPUT','SEARCH_PENDING']);
});
test('concurrency counterexample: automatic proposal selects protected controls only at temp snapshot, not final trusted upsert',()=>{
 // prove the changed guard evaluates in the temp selection and the existing final branch
 // selects only frozen _np_cand rows, with no renewed lock/terminal-search predicate.
 assert.match(proposal,/create temp table _np_cand on commit drop as/);
 assert.match(patch,/pipeline\.manual_locks/);
 assert.match(patch,/s\.state = 'none'/);
 const final = body(proposal,"elsif exists (select 1 from pipeline.no_page_trust t where t.provider_id = r.provider_id and t.kind = 'no_page' and t.state = 'trusted') then",'end if;');
 assert.match(final,/from _np_cand x where x\.provider_id = r\.provider_id and not x\.conj/);
 assert.match(final,/where pipeline\.course_no_page\.state = 'reopened'/);
 assert.doesNotMatch(final,/manual_locks|mdg_entity_mutex|course_link_search|course_held_v1|lifecycle_status/);
 const snapshot=[{id:'locked-later',eligible:true},{id:'search-changed',eligible:true},{id:'healthy',eligible:true}].filter(x=>x.eligible);
 const current={ 'locked-later':{lock:true,search:'none'},'search-changed':{lock:false,search:'found'},healthy:{lock:false,search:'none'} };
 // The existing snapshot-only guard offers all 3 after another transaction changes the state.
 const legacy=snapshot.map(x=>x.id);
 const expected=snapshot.filter(x=>!current[x.id].lock&&current[x.id].search==='none').map(x=>x.id);
 assert.deepEqual(legacy,['locked-later','search-changed','healthy']);
 assert.deepEqual(expected,['healthy']);
});
test('legacy enqueue uses per-invocation LIMIT, not a cross-call day reservation; dormant route must stay off',()=>{
 assert.match(migration,/limit greatest\(0, security\.pipeline_num_v1\('search\.daily_picked_cap', 100\)::int\)/);
 assert.match(migration,/not exists \(select from pipeline\.course_link_search q where q\.course_id = c\.id\)/);
 assert.match(migration,/on conflict \(course_id\) do nothing/);
 const keys=['a','b','c','d','e'];const inserted=new Set();
 const attempt=active=>{if(!active)return 0; const batch=keys.filter(x=>!inserted.has(x)).slice(0,2);for(const n of batch)inserted.add(n);return batch.length;};
 assert.deepEqual([attempt(false),attempt(false),inserted.size],[0,0,0]);
 assert.deepEqual([attempt(true),attempt(true),inserted.size],[2,2,4]);
 // This proves a call bound, not a shared two-per-day ceiling; actual cap semantics need owner confirmation.
});
