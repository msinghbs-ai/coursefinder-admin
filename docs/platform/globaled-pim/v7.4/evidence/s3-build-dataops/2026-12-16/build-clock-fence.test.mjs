// Disposable Admin-only diagnostic proposal. No database, network, or live reads.
// Reproduce with node --test build-clock-fence.test.mjs
// Read pinned Pilot 7ea1ef132fb59456d228d785c00e7ba1871fbefa:
// supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql
// blob 82ccd60a072dae96900bf24e49771305a79d3164.
// Model selected predicates only; not Postgres, not a caller, not QA or admission proof.
import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
const source = readFileSync(new URL('./source/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql', import.meta.url));
const sql = source.toString();
const blob = createHash('sha1').update('blob '+source.length+'\0').update(source).digest('hex');
const route = 'fields_v1', old = 'old-build', fresh = 'new-build';
const key = {provider:'p', module:'intakes', target:2, digest:'d2', year:2027, evidence:'e', hash:'h'};
const job = (override={}) => ({id:'j',route,slot:'1',build:old,done:1,reused:0,created:100,
  state:'done',year:2027,provider:'p',version:2,digest:'d2', evidence:'e',hash:'h',ok:true,...override});
// SQL selector has no tie-breaker after created_at. Proposal treats distinct-build ties
// as indeterminate rather than presenting either as authoritative.
function selected(jobs) {
  const possible = jobs.filter(j => j.route===route && j.slot!=null && j.slot!=='-' &&
    j.build!=null && j.build!=='unknown' && j.done>j.reused);
  if (!possible.length) return {build:null, at:null, status:'unknown'};
  const at=Math.max(...possible.map(j=>j.created));
  const last=possible.filter(j=>j.created===at);
  const builds=[...new Set(last.map(j=>j.build))];
  return {build:builds.length===1?builds[0]:null,at,
    status:builds.length===1?'selected':'ambiguous_tie'};
}
function covered(k,jobs,selection=selected(jobs)) {
  if (k.hash==null) return null;
  const matching=jobs.filter(j=>j.route===route && j.year===k.year && j.provider===k.provider &&
    Number.isInteger(j.version) && (j.version===k.target || (j.digest!=null && k.digest!=null && j.digest===k.digest)) &&
    j.evidence===k.evidence && j.hash===k.hash);
  if (matching.some(j=>j.state==='done' && j.ok && selection.build!=null && j.build===selection.build)) return 'done';
  if (matching.some(j=>['open','running'].includes(j.state))) return 'in_flight';
  return null;
}
const ready={state:'ready',reason:null,covered:null,evidence:true,job:true,mappingOK:false,module:'intakes',
  pointer:true,active:true,enginePick:true,writeStop:false,lastAttempt:0,now:100,retry:10};
function candidate(i) {
  return i.evidence && i.job &&
    (['ready','judged'].includes(i.state) || (i.state==='held' && (i.reason==='REPREPARE_PENDING' ||
      (['MAPPING_STALE_SUPERSEDED','MAPPING_STALE_REPREPARED'].includes(i.reason) && i.covered==='in_flight')))) &&
    i.mappingOK===false && i.module!=null && i.pointer && i.active && i.enginePick && !i.writeStop &&
    i.lastAttempt < i.now-i.retry;
}
// v_final counts rows touched by in-flight recheck, including still in flight.
function rechecked(list) {
  return {rowsTouched:list.filter(x=>x==='done'||x==='in_flight').length,
    finalDone:list.filter(x=>x==='done').length};
}
// Proposed telemetry only: preserve historical status, selector clock and observed result clock.
function report(recorded, k, jobs, observed, item) {
  const sel=selected(jobs);
  return {recordedCoverage:recorded,currentSelector:sel,observedBuild:observed.build,
    observedFirstResultAt:observed.firstResultAt,
    currentCoverage:sel.status==='ambiguous_tie'?'unknown':covered(k,jobs,sel),
    staleMappingCandidate:candidate(item),
    buildAgreement:sel.status==='selected'&&observed.build!=null?sel.build===observed.build:null,
    newCanonicalGain:null};
}
test('01 exact SQL blob and independent source anchors',()=>{
  assert.equal(blob,'82ccd60a072dae96900bf24e49771305a79d3164');
  for (const s of ["b.route = 'fields_v1' and b.slot <> '-'", "nullif(b.reader_build, 'unknown') is not null",
    'b.items_done > b.items_reused','order by b.created_at desc limit 1',"r.status = 'ok'",
    "i.settle_detail->>'covered' = 'in_flight'",'where not jm.ok and jm.module is not null',
    "e.content_hash is not null","m.fee_year = p_year","get diagnostics v_final = row_count",
    "case when r.covered = 'done' then jsonb_build_object('covered', 'done', 'covered_done_at', now())",
    "and security.d74_write_stop_v1(i.provider_id, i.field, i.reporting_year) is null",
    "and security.engine_pick_ok_v1(i.provider_id)"]) assert.ok(sql.includes(s),s);
});
test('02 actual result on selected current build covers exact stored page',()=>{
  assert.equal(covered(key,[job({build:fresh})]),'done');
});
test('03 later result time is not latest job creation time (global route)',()=>{
  const a=job({created:100,build:fresh,resultAt:130});
  const b=job({created:110,build:old,resultAt:120,evidence:'other',provider:'other'});
  assert.equal(selected([a,b]).build,old);
  assert.equal(covered(key,[a,b]),null);
  assert.equal(covered(key,[job(),b,a]),'done'); // old exact result still creditable by selector
});
test('04 reuse-only, unknown, wrong route, sentinel slot cannot select build',()=>{
  assert.equal(selected([job(),job({created:200,build:fresh,done:5,reused:5}),
    job({created:201,build:'unknown'}),job({created:202,build:fresh,route:'other'}),
    job({created:203,build:fresh,slot:'-'}),job({created:204,build:null})]).build,old);
});
test('05 new actual job selects fresh; old done cannot cover',()=>{
  assert.equal(covered(key,[job(),job({created:200,build:fresh,evidence:'other'})]),null);
});
test('06 no known result build means no completed coverage',()=>{
  assert.equal(covered(key,[job({done:0,reused:0})]),null);
  assert.equal(covered(key,[job({build:'unknown',state:'open',done:0})]),'in_flight');
});
test('07 older build in flight is still in flight; current done takes precedence',()=>{
  const j=job({state:'running',done:0});
  assert.equal(covered(key,[j,job({created:200,build:fresh,evidence:'other'})]),'in_flight');
  assert.equal(covered(key,[j,job({created:200,build:fresh})]),'done');
});
test('08 wrong provider/year/hash/evidence/route refused; unpinned refused',()=>{
  for(const fields of [{provider:'q'},{year:2026},{hash:'other'},{evidence:'other'},{route:'other'}])
    assert.equal(covered(key,[job(fields)]),null);
  assert.equal(covered({...key,hash:null},[job({hash:null})]),null);
});
test('09 same version or same known module digest; NULL never equals NULL',()=>{
  assert.equal(covered(key,[job({digest:null})]),'done');
  assert.equal(covered(key,[job({version:1,digest:'d2'})]),'done');
  assert.equal(covered(key,[job({version:1,digest:'d1'})]),null);
  assert.equal(covered({...key,digest:null},[job({version:1,digest:null})]),null);
});
test('10 failed/stopped/refused/no OK result never completed coverage',()=>{
  for(const fields of [{state:'failed'},{state:'stopped'},{state:'refused'},{ok:false}])
    assert.equal(covered(key,[job(fields)]),null);
});
test('11 distinct-build creation tie has no reporting certainty',()=>{
  const jobs=[job(),job({build:fresh})];
  assert.equal(selected(jobs).status,'ambiguous_tie');
  assert.equal(report('done',key,jobs,{build:fresh,firstResultAt:150},ready).currentCoverage,'unknown');
  assert.equal(selected([job(),job({id:'j2'})]).build,old);
});
test('12 final held old done is not reopened by A3 src predicate alone',()=>{
  assert.equal(candidate({...ready,state:'held',reason:'MAPPING_STALE_SUPERSEDED',covered:'done'}),false);
  assert.equal(candidate({...ready,state:'held',reason:'MAPPING_STALE_REPREPARED',covered:'done'}),false);
  assert.equal(candidate({...ready,state:'held',reason:'MAPPING_STALE_SUPERSEDED',covered:'in_flight'}),true);
  assert.equal(candidate({...ready,state:'held',reason:'REPREPARE_PENDING'}),true);
});
test('13 new stale-mapping key may be selected; build change alone does not satisfy not jm.ok',()=>{
  assert.equal(candidate(ready),true);
  assert.equal(candidate({...ready,state:'judged'}),true);
  assert.equal(candidate({...ready,mappingOK:true}),false);
});
test('14 guard paused/retired, write stop, no pointer, strict retry boundary',()=>{
  for(const fields of [{enginePick:false},{active:false},{writeStop:true},{pointer:false},{module:null},
    {evidence:false},{job:false},{lastAttempt:90},{lastAttempt:91}])
    assert.equal(candidate({...ready,...fields}),false);
  assert.equal(candidate({...ready,lastAttempt:89}),true);
});
test('15 recheck-touched count is not final completed count',()=>{
  assert.deepEqual(rechecked(['done','in_flight','in_flight',null]),{rowsTouched:3,finalDone:1});
});
test('16 release/result clock and selector clock separately; no admission inference',()=>{
  const r=report('done',key,[job(),job({build:fresh,created:90,resultAt:130,evidence:'other'})],
    {build:fresh,firstResultAt:130},{...ready,state:'held',reason:'MAPPING_STALE_SUPERSEDED',covered:'done'});
  assert.equal(r.currentSelector.build,old);
  assert.equal(r.currentSelector.at,100);
  assert.equal(r.observedFirstResultAt,130);
  assert.equal(r.buildAgreement,false);
  assert.equal(r.staleMappingCandidate,false);
  assert.equal(r.recordedCoverage,'done');
  assert.equal(r.newCanonicalGain,null);
});
