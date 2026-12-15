import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import {createHash} from 'node:crypto';
// PC-V74-PARALLEL-01, slot 2: review-only source + disposable model.
// No SQL execution, connections, real IDs, paid requests or Pilot change.
// Use PILOT_MAIN_ROOT at c0267ba15d0729b2eb13433c994371510561968b.
// Fallbacks are exact read-only s666/s1394 snapshots, worker link_search excerpt and schema.
const root=process.env.PILOT_MAIN_ROOT;
const read=(p,f)=>fs.readFileSync(root?path.join(root,p):new URL(f,import.meta.url),'utf8');
const s666=read('supabase/migrations/20261119100000_cf247_s666_lazy_pick_time_budget.sql','./source/s666-link-picker.sql');
const s1394=read('supabase/migrations/20261201234500_cf247_s1394_search_probe_first.sql','./source/s1394-link-picker.sql');
const worker=read('supabase/functions/coverage-sweep/index.ts','./source/link-search-worker-excerpt.ts');
const baseline=read('supabase/live-capture/baseline/schema.sql','./source/baseline.sql');
const md5=s=>createHash('md5').update(s).digest('hex');
const slice=(s,a,b)=>{const i=s.indexOf(a);assert.notEqual(i,-1);const end=s.indexOf(b,i);assert.notEqual(end,-1);return s.slice(i,end);};
function replaceOnce(s,old,next){assert.equal(s.split(old).length-1,1,'anchor must occur exactly once');return s.replace(old,next);}
const body=slice(s666,'CREATE OR REPLACE FUNCTION public.svc_course_link_search_next(p_limit integer)','$function$;');
const patch=s1394.match(/select pg_temp\.s1394_patch\('public\.svc_course_link_search_next\(integer\)',\s*\$o\$([\s\S]*?)\$o\$,\s*\$n\$([\s\S]*?)\$n\$\);/);
assert.ok(patch);
const current=replaceOnce(body,patch[1],patch[2]);
const early="where s.state = 'queued'\n       and (case when v_pass = 1";
const late="where s.state = 'queued' and s.course_id = any (v_ids)\n       for update of s skip locked";
const sameActive="c.lifecycle_status = 'active' and c.provider_id = s.provider_id";
// Draft anchor rehearsal only. Use actual body checksum from S1 before any migration.
// This is not an executable migration, new driver, register-specific rule or approved revision.
function pickGuardText(s){
 const a=replaceOnce(s,early,"where s.state = 'queued' and "+sameActive+"\n       and (case when v_pass = 1");
 return replaceOnce(a,late,"where s.state = 'queued' and s.course_id = any (v_ids)\n       and "+sameActive+"\n       for update of s skip locked");
}
const queued=(id,extra={})=>({id,provider:'p',state:'queued',pass:'scheduled',gate:true,...extra});
const course=(extra={})=>({provider:'p',lifecycle:'active',...extra});
function eligible(q,c){return c?.lifecycle==='active'&&c.provider===q.provider;}
function select(rows,courses,pass,limit,filter=true){return rows.filter(q=>q.state==='queued'&&q.pass===pass&&q.gate&&(!filter||eligible(q,courses[q.id]))).slice(0,limit);}
function claim(selected,rows,courses,recheck=true){
 const claims=[];
 for(const q of selected){
  const now=rows.find(x=>x.id===q.id);
  if(now?.state!=='queued'||now.busy||(recheck&&!eligible(now,courses[q.id])))continue;
  now.state='sent';claims.push(q.id);
 }
 return claims;
}
test('source reconstruction: s1394 exact anchor, both current picker stages omit lifecycle',()=>{
 // Pin the complete repository inputs, not the live function. The old baseline is NOT the current picker.
 assert.equal(md5(s666),'bcb8b92dd4b992f5f9dabec70e0b72cd');
 assert.equal(md5(s1394),'c59e6df30f14b09dc33860bfafbbe8cb');
 assert.match(current,/search\.unproven_per_run/);
 assert.match(current,/for v_pass in 1 \.\. 2 loop/);
 assert.match(current,/security\.search_stop_gate_v1\(v_r.provider_id, v_r.course_id, v_stopped\)/);
 assert.match(current,/for update of s skip locked/);
 assert.doesNotMatch(current,/lifecycle_status/);
 assert.equal(current.split(early).length-1,1);
 assert.equal(current.split(late).length-1,1);
 const courses=slice(baseline,'CREATE TABLE IF NOT EXISTS "catalogue"."courses"','ALTER TABLE "catalogue"."courses"');
 assert.match(courses,/"lifecycle_status" "text" DEFAULT 'active'::"text" NOT NULL/);
 const gate=slice(baseline,'CREATE OR REPLACE FUNCTION "security"."search_stop_gate_v1"','ALTER FUNCTION "security"."search_stop_gate_v1"');
 assert.doesNotMatch(gate,/lifecycle_status/);
});
test('proposed text guard: before ordering and final queue claim; no other path changes; fail closed on anchor drift',()=>{
 const next=pickGuardText(current);
 assert.equal(next.split(sameActive).length-1,2);
 assert.ok(next.indexOf(sameActive)<next.indexOf('order by (s.requested_at is null)'));
 assert.ok(next.lastIndexOf(sameActive)<next.indexOf('for update of s skip locked'));
 assert.equal(next.replaceAll(' and '+sameActive+'\n       and (case','\n       and (case').replace('\n       and '+sameActive+'\n       for update','\n       for update'),current);
 for(const a of [early,late]){
  assert.throws(()=>pickGuardText(current.replace(a,'missing')),/anchor must occur exactly once/);
  assert.throws(()=>pickGuardText(current+a),/anchor must occur exactly once/);
 }
});
test('inactive, unexpected, missing and cross-provider identities yield the slot to the healthy sibling in both passes',()=>{
 for(const pass of ['on-demand','scheduled']){
  const rows=[queued('retired',{pass,requested:true}),queued('unknown',{pass}),queued('missing',{pass}),queued('wrongProvider',{pass}),queued('good',{pass}),queued('later',{pass})];
  const c={retired:course({lifecycle:'inactive'}),unknown:course({lifecycle:'unknown'}),wrongProvider:course({provider:'other'}),good:course(),later:course()};
  assert.deepEqual(select(rows,c,pass,1,false).map(x=>x.id),['retired']);
  assert.deepEqual(select(rows,c,pass,1).map(x=>x.id),['good']);
  assert.deepEqual(claim(select(rows,c,pass,1),rows,c),['good']);
  assert.equal(rows[0].state,'queued');
 }
});
test('human request/Layer4 or same code requeue does not override lifecycle; reactivated key follows existing gates',()=>{
 const rows=[queued('manual',{requested:true}),queued('requeue'),queued('still-held',{gate:false})];
 const c={manual:course({lifecycle:'inactive'}),requeue:course({lifecycle:'inactive'}),'still-held':course()};
 assert.deepEqual(select(rows,c,'scheduled',10),[]);
 c.manual.lifecycle='active'; // model authoritative register-derived lifecycle change, not automatic restoration
 assert.deepEqual(claim(select(rows,c,'scheduled',10),rows,c),['manual']);
 assert.deepEqual(claim(select(rows,c,'scheduled',10),rows,c),[]);
 assert.equal(rows[1].state,'queued');
 assert.equal(rows[2].state,'queued');
});
test('retirement after early selection: second check refuses changed course while healthy sibling claims once',()=>{
 const rows=[queued('retire-mid'),queued('good'),queued('busy',{busy:true})];
 const c={'retire-mid':course(),good:course(),busy:course()};
 const batch=select(rows,c,'scheduled',3); c['retire-mid'].lifecycle='inactive';
 const oldRows=structuredClone(rows);
 assert.deepEqual(claim(batch,oldRows,c,false),['retire-mid','good']);
 assert.deepEqual(claim(batch,rows,c),['good']);
 assert.deepEqual(claim(batch,rows,c),[]);
 assert.equal(rows[0].state,'queued');
});
test('conditional post-RPC gap: both shared and individual worker spend use provider/query, no current-course recheck',()=>{
 const a=worker.indexOf('if (mode === "link_search") {'); assert.notEqual(a,-1);
 // local fallback contains only the mode body, full worktree includes its next mode.
 const b=worker.indexOf('// 1 Oct 2026 (Decision 205)',a);
 const w=worker.slice(a,b===-1?undefined:b);
 assert.match(w,/await rpc\("svc_course_link_search_next"/);
 assert.match(w,/linkSearchGroups\(items\)/);
 assert.match(w,/useFcWhy\("course_link_search", g0.provider_id, g.query\)/);
 assert.match(w,/useFcWhy\("course_link_search", it.provider_id, it.query\)/);
 assert.match(w,/fcx.search\(\{ query: g.query/);
 assert.match(w,/fcx.search\(\{ query: it.query/);
 assert.doesNotMatch(w,/lifecycle_status|course_inactive/);
 const spend=worker.slice(worker.indexOf('const useFcWhy =')).split('    const useFc =')[0].split('    if (mode === "link_search") {')[0];
 assert.match(spend,/rpc\("svc_fc_spend", \{ p_units: units, p_purpose: purpose, p_provider_id: providerId, p_url: url \}\)/);
 assert.doesNotMatch(spend,/p_course_id|lifecycle_status/);
 // A final picker guard still cannot revoke a returned RPC payload.
 const rows=[queued('old-return'),queued('healthy')],c={'old-return':course(),healthy:course()};
 const sent=claim(select(rows,c,'scheduled',2),rows,c); c['old-return'].lifecycle='inactive';
 assert.deepEqual(sent,['old-return','healthy']);
 assert.deepEqual(sent.filter(id=>eligible(rows.find(q=>q.id===id),c[id])),['healthy']);
 // Shared groups must be assessed per member: all-retired group must not spend;
 // mixed group retains the valid sibling but cannot record to the retired member.
 const group=sent.filter(id=>eligible(rows.find(q=>q.id===id),c[id]));
 assert.deepEqual(group,['healthy']);
 c.healthy.lifecycle='inactive';assert.deepEqual(sent.filter(id=>eligible(rows.find(q=>q.id===id),c[id])),[]);
 // No code here proves that a separate deployed budget/record route cannot reject the stale payload.
 // Existing S1-Build owner must establish actual spend/record gates and retirement ordering.
});
test('final claim snapshot is not an inter-transaction retirement fence',()=>{
 const proposed=pickGuardText(current);
 assert.match(proposed,/for update of s skip locked/);
 assert.doesNotMatch(proposed,/for (?:share|update) of c\b/);
 // Model another transaction retiring after the statement's current snapshot.
 const rows=[queued('racy'),queued('control')];
 const c={racy:course(),control:course()};
 const seen=structuredClone(c);
 const batch=select(rows,c,'scheduled',2);
 c.racy.lifecycle='inactive';
 assert.deepEqual(claim(batch,rows,seen),['racy','control']);
 assert.deepEqual(batch.filter(q=>eligible(q,c[q.id])).map(x=>x.id),['control']);
 // The candidate anchors reduce exposure, but S1/QA must prove correct lock ordering
 // against actual register retirement and the subsequent external request boundary.
});
