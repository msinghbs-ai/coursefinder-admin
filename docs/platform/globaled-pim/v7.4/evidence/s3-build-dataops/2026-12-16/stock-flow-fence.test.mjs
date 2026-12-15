/* Disposable source-review fixture, NOT release or live telemetry.
 * Run with Node 18+: node --test stock-flow-fence.test.mjs
 * Source files: exact blobs from Pilot main 8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec,
 * placed in ./source; no database/network access.
 * Observations: S1-Build Admin #2911, merge 81f13a42b92e1957ce2b0e962ec81c55514375db,
 * owner mailbox blob d47064eee5d220eced5fd94543691acd155a5b49.
 */
import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
const refs = {
  activity: ['20261217020000_cf247_s1946_ui_coverage_completeness.sql','282ba8a76056824033392abf6a042962c4fb8271'],
  diag: ['20261217040000_cf247_s1950_ui_admission_diagnostics_cohort.sql','0b6a8d105e82b20b773eee267479b1f6eb9b5d37'],
  single: ['20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql','380ec33824e4db6bacbdb6532b6b0cecc6326a58'],
  completion: ['20261217160000_cf247_s1957_engine_admission_completion.sql','2553ce60d1dbdc6ae46767bbe5eba977bf2faddf'],
  ui: ['AdmissionDiagnosticsView.jsx','a06c5f7c927cc8169a69d0e1b68262b7e6d52da5']
};
const source = Object.fromEntries(Object.entries(refs).map(([k,[name,sha]])=>{
  const b=readFileSync(new URL('./source/'+name,import.meta.url));
  assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),sha);
  return [k,b.toString()];
}));
const obs = {
  start: '2026-12-16T02:12:00+11:00', end: '2026-12-16T03:20:00+11:00',
  // Owner-reported observation minutes, not exact frozen snapshot clocks.
  rows: {
    NO_ROW_OFFERED:[4149,3117], NO_WRITER_DECISION:[6,501],
    ALREADY_HELD_TWO_REASONS:[17611,18202], REQUEUED_JUDGED_LEGACY:[0,149],
    NO_WRITER_ROW:[90,141], COURSE_INACTIVE:[0,50],
    APPROVED_CALENDAR_REQUIRED:[916,959], TARGET_YEAR_UNPROVED:[1103,1134],
    ADMITTED:[427,427]
  },
  activity: {checks:428,receipts:7,courseFields:5,proofHeld:12,
    feesChecks:48,feesReceipts:0,intakesChecks:380,intakesReceipts:7,
    unchanged:237,binding:128,evidence:44,conflict:12}
};
const keys=Object.keys(obs.rows);
const delta=Object.fromEntries(keys.map(k=>[k,obs.rows[k][1]-obs.rows[k][0]]));
const sum=xs=>xs.reduce((a,b)=>a+b,0);
test('owner-reported selected stock and hourly flows have distinct units',()=>{
  assert.equal(delta.NO_ROW_OFFERED,-1032);
  assert.equal(delta.NO_WRITER_DECISION,495);
  assert.equal(delta.ADMITTED,0);
  assert.equal(sum(Object.values(delta).filter(n=>n>0)),1410);
  assert.equal(sum(Object.values(delta)),378); // selected classes only
  const a=obs.activity;
  assert.equal(a.feesChecks+a.intakesChecks,a.checks);
  assert.equal(a.feesReceipts+a.intakesReceipts,a.receipts);
  assert.equal(a.unchanged+a.binding+a.evidence+a.conflict+a.receipts,a.checks);
  assert.equal(a.proofHeld,12); // fee proof-held; no inference to conflict dispositions
  assert.notEqual(a.receipts,a.courseFields);
});
test('source proves queue summary groups by state, but scope is not year/lifecycle/time filtered',()=>{
  const cls=source.diag.split("if v_view = 'summary' then")[1].split('), bulk as (')[0];
  assert.match(cls,/coalesce\(i.reason, upper\(i.state\)\) as reason, i.state/);
  assert.match(cls,/from pipeline\.admit_ready_items i/);
  assert.doesNotMatch(cls,/reporting_year|lifecycle_status|country_id|where i\.updated_at/);
  assert.match(source.diag,/'field', c.field, 'reason', c.reason, 'state', c.state/);
  assert.match(source.diag,/'as_of', now\(\)/);
});
test('UI omits state from the first 40 rows of concatenated fast and bulk classes',()=>{
  const visible=source.ui.split('classes.slice(0,40)')[1].split('</tbody>')[0];
  assert.ok(visible); assert.doesNotMatch(visible,/c\.state/);
  assert.match(source.diag,/order by c\.n desc\) from cls c/);
  assert.match(source.diag,/order by b\.n desc\) from bulk b/);
  const rows=[{reason:'ADMITTED',state:'held',count:3},{reason:'ADMITTED',state:'written',count:3}];
  assert.deepEqual(rows.map(({reason,count})=>({reason,count})),[{reason:'ADMITTED',count:3},{reason:'ADMITTED',count:3}]);
  assert.equal(Array.from({length:41},(_,i)=>i).slice(0,40).includes(40),false);
});
test('source permits held ADMITTED from an earlier judgement and removal from written stock',()=>{
  assert.match(source.single,/Never writes a value, a receipt or a judgement/);
  assert.match(source.single,/state = case when m\.gone then 'held' when m\.reason = 'FIELD_ALREADY_FILLED' then 'already_filled' else 'held' end/);
  assert.match(source.single,/reason = case when m\.gone then 'ADMITTED_VALUE_MISSING' else coalesce\(m\.reason/);
  assert.match(source.single,/settled_by = 'prior_judgement'/);
  assert.match(source.completion,/state = 'held', reason = 'RECEIPT_MISSING'/);
  assert.match(source.completion,/state = 'held', reason = 'ADMITTED_VALUE_REMOVED'/);
});
test('activity source is scoped event dispositions, distinct course IDs, first validation not latest',()=>{
  assert.match(source.activity,/d\.receipt_id is not null and d\.reason='ADMITTED' as wrote/);
  assert.match(source.activity,/b\.created_at as event_at/);
  assert.match(source.activity,/b\.reporting_year=q\.yr/);
  assert.match(source.activity,/c\.lifecycle_status='active' and p\.lifecycle_status='active'/);
  assert.match(source.activity,/order by o\.id asc limit 1/);
  assert.match(source.activity,/count\(distinct course_id\) filter\(where cat=0\)/);
});
const L='NO_ROW_OFFERED', N='NO_WRITER_DECISION', H='ALREADY_HELD_TWO_REASONS';
const others=Object.entries(delta).filter(([k,v])=>v>0&&k!==N&&k!==H);
const worldA=[[L,N,495],[L,H,537],['new',H,54],...others.map(([k,n])=>['new',k,n])];
const worldB=[[L,H,590],...others.map(([k,n])=>[L,k,n]),[L,'unreported',118],['new',N,495],['new',H,1]];
function project(flows){
  const d=Object.fromEntries(keys.map(k=>[k,0]));
  for(const [from,to,n] of flows){if(from in d)d[from]-=n;if(to in d)d[to]+=n;}
  return d;
}
test('counterexamples: identical visible net deltas, 495 vs zero actual legacy-to-no-decision transfers',()=>{
  assert.deepEqual(project(worldA),delta); assert.deepEqual(project(worldB),delta);
  assert.equal(sum(worldA.filter(([a,b])=>a===L&&b===N).map(x=>x[2])),495);
  assert.equal(sum(worldB.filter(([a,b])=>a===L&&b===N).map(x=>x[2])),0);
});
test('unchanged ADMITTED reason stock does not imply zero or seven retained values',()=>{
  assert.equal(427+0-0,427);
  assert.equal(427+7-7,427);
  // Both mathematical histories compatible; neither proves actual queue/receipt changes.
});
const scope={population:'AU-active-international',year:2027,field:'intakes',writer:'fast',release:'pinned'};
function compare(before,after){
  assert.ok(before.complete&&after.complete,'incomplete export');
  assert.equal(JSON.stringify(before.scope),JSON.stringify(after.scope),'scope mismatch');
  assert.ok(Number.isFinite(Date.parse(before.asOf))&&Date.parse(before.asOf)<Date.parse(after.asOf),'invalid clocks');
  const index=rows=>{const m=new Map();for(const r of rows){
    for(const k of ['queueId','providerId','courseId','field','year','evidenceId','reason','state'])
      assert.ok(r[k]!==undefined&&r[k]!==null&&r[k]!=='','missing '+k);
    assert.equal(r.field,before.scope.field,'field mismatch'); assert.equal(r.year,before.scope.year,'year mismatch');
    assert.ok(!m.has(r.queueId),'duplicate queue identity'); m.set(r.queueId,r);
  }return m;};
  const a=index(before.rows),b=index(after.rows); const moves=[],added=[],absent=[];
  for(const [id,r] of a){
    if(!b.has(id)){absent.push(id);continue;}
    const s=b.get(id);
    for(const k of ['providerId','courseId','field','year','evidenceId'])assert.equal(r[k],s[k],'changed identity '+k);
    if(r.reason!==s.reason||r.state!==s.state)moves.push([id,r.reason,r.state,s.reason,s.state]);
  }
  for(const id of b.keys())if(!a.has(id))added.push(id);
  return {moves,added,absent};
}
const row=(queueId,reason,state='held')=>({queueId,providerId:'fixture-p',courseId:'fixture-c',field:'intakes',year:2027,evidenceId:'fixture-e',reason,state});
const a={scope,complete:true,asOf:'2026-12-16T02:12:00+11:00',rows:[row('1',L),row('2','ADMITTED','written')]};
const b={scope,complete:true,asOf:'2026-12-16T03:20:00+11:00',rows:[row('1',N),row('3',N)]};
test('exact frozen scope/key join distinguishes transition, new key, absent key; not a receipt or loss claim',()=>{
  assert.deepEqual(compare(a,b),{moves:[['1',L,'held',N,'held']],added:['3'],absent:['2']});
});
test('key-join refuses incomplete, scope drift, duplicate, reversed clocks, identity changed or missing',()=>{
  assert.throws(()=>compare(a,{...b,complete:false}),/incomplete/);
  assert.throws(()=>compare(a,{...b,scope:{...scope,year:2028}}),/scope mismatch/);
  assert.throws(()=>compare(a,{...b,rows:[...b.rows,b.rows[0]]}),/duplicate/);
  assert.throws(()=>compare(b,a),/invalid clocks/);
  assert.throws(()=>compare(a,{...b,rows:[{...b.rows[0],evidenceId:'changed'}]}),/changed identity/);
  assert.throws(()=>compare(a,{...b,rows:[{...b.rows[0],evidenceId:null}]}),/missing evidenceId/);
});
