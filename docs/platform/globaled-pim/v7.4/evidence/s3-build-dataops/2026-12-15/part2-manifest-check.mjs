// Guards: PC-V74-PARALLEL-01, Engine-V74-CoverageDiagnostics, F-OPS.07
// Offline proposal: no API, DB, credentials or live routes. Does not claim admission.
// Request namespaces are deliberate: fee:E1 and link:E1 are not interchangeable.
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
import {test} from 'node:test';
import {readFileSync} from 'node:fs';
import {pathToFileURL} from 'node:url';
const key = (id, field, year) => JSON.stringify([id,field,year]);
const hash = items => createHash('sha256').update(JSON.stringify([...items].sort())).digest('hex');
const keys = spec => spec.keys.map(id=>key(id,spec.field,spec.year));
const allowedStates = new Set(['present','absent_proved','held','unknown']);
const own = (object, prop) => Object.hasOwn(object,prop);
export function manifest(spec) {
  const k=keys(spec);
  if(new Set(k).size!==k.length) throw Error('duplicate request key');
  return {request:spec.request,field:spec.field,year:spec.year,count:k.length,sha256:hash(k)};
}
export function check(spec, envelope, pages) {
  const expected=manifest(spec), expectedKeys=new Set(keys(spec));
  const issues=[], seen=new Map(), bad=new Set();
  const scopeProps=['request','field','year','count','sha256'];
  const snapshotProps=['scope','sourceBuild','evidenceClock','snapshotId','windowFrom','windowUntil'];
  const invalidEnvelope=scopeProps.some(k=>envelope[k]!==expected[k]) ||
    snapshotProps.some(k=>typeof envelope[k]!=='string'||!envelope[k]) ||
    !Number.isFinite(Date.parse(envelope.evidenceClock)) ||
    !Number.isFinite(Date.parse(envelope.windowFrom)) ||
    !Number.isFinite(Date.parse(envelope.windowUntil)) ||
    Date.parse(envelope.windowFrom)>=Date.parse(envelope.windowUntil) ||
    Date.parse(envelope.evidenceClock)<Date.parse(envelope.windowUntil);
  if(invalidEnvelope) issues.push('invalid request or snapshot pin');
  let cursor=null, finished=false, duplicate=0, unexpected=0, badPage=0;
  const cursorSeen=new Set([null]);
  for(const p of pages) {
    // Any invalid page makes the export unfit; don't accept cross-snapshot records.
    const pageBad=finished||p.cursor!==cursor||scopeProps.concat(snapshotProps).some(k=>p[k]!==envelope[k])||
      !Array.isArray(p.rows)||p.rows.length>envelope.pageLimit||
      !own(p,'nextCursor')||!(p.nextCursor===null||typeof p.nextCursor==='string'&&p.nextCursor.length>0)||
      (p.nextCursor!==null&&cursorSeen.has(p.nextCursor));
    if(pageBad){badPage++;issues.push('page fence or cursor broken');break;}
    for(const row of p.rows) {
      const k=key(row.course,row.field,row.year);
      if(!expectedKeys.has(k)){unexpected++;continue;}
      if(seen.has(k)){duplicate++;bad.add(k);continue;}
      seen.set(k,row);
      // A negative/held status needs a reason; absence needs the exact evidence pin.
      if(!allowedStates.has(row.state)||typeof row.reason!=='string'||!row.reason||
        (row.state==='absent_proved'||row.state==='present')&&
        (typeof row.evidenceId!=='string'||!row.evidenceId||
        typeof row.evidenceSha256!=='string'||!/^[0-9a-f]{64}$/.test(row.evidenceSha256)))
        bad.add(k);
    }
    cursor=p.nextCursor; if(cursor===null) finished=true; else cursorSeen.add(cursor);
  }
  if(!finished)issues.push('terminal page missing');
  if(!Number.isInteger(envelope.pageLimit)||envelope.pageLimit<=0)issues.push('invalid page limit');
  const missing=[...expectedKeys].filter(k=>!seen.has(k)).length;
  const unknown=[...expectedKeys].filter(k=>!seen.has(k)||bad.has(k)||seen.get(k).state==='unknown').length;
  if(missing)issues.push('missing keys');
  if(duplicate)issues.push('duplicate keys');
  if(unexpected)issues.push('unexpected keys');
  if(bad.size)issues.push('unproved or duplicate rows');
  if(unknown)issues.push('unresolved keys');
  return {request:expected.request,expected:expected.count,observed:seen.size,missing,unknown,duplicate,unexpected,badPage,
    complete:issues.length===0,issues}; // complete means export shape/evidence reconciled, never canonical gain
}
const spec={request:'fee:E1',field:'fee',year:2027,keys:['synthetic-a','synthetic-b']};
const envelope={...manifest(spec),scope:'synthetic AU international',sourceBuild:'fixture',snapshotId:'fixture-snapshot',
  evidenceClock:'2026-12-15T06:05:00Z',windowFrom:'2026-12-15T05:00:00Z',windowUntil:'2026-12-15T06:00:00Z',pageLimit:1};
const row=(course,state='present')=>({course,field:'fee',year:2027,state,reason:'fixture',evidenceId:'fixture-evidence',evidenceSha256:'a'.repeat(64)});
const page=(cursor,nextCursor,rows)=>({...envelope,cursor,nextCursor,rows});
const pages=[page(null,'p2',[row('synthetic-a')]),page('p2',null,[row('synthetic-b','absent_proved')])];
test('two exact pinned pages; proof-backed absence is not unknown',()=>assert.equal(check(spec,envelope,pages).complete,true));
test('missing last page never completes',()=>{const r=check(spec,envelope,pages.slice(0,1));assert.equal(r.missing,1);assert.equal(r.unknown,1);assert.equal(r.complete,false)});
test('stale/mixed snapshot denied',()=>assert.equal(check(spec,envelope,[pages[0],{...pages[1],snapshotId:'other'}]).badPage,1));
test('same short E1 label from wrong namespace denied',()=>assert.equal(check(spec,{...envelope,request:'link:E1'},pages).complete,false));
test('cursor gap, repeat and post-terminal page rejected',()=>{for(const p of [[pages[0],{...pages[1],cursor:'p3'}],[{...pages[0],nextCursor:'p2'},{...pages[1],nextCursor:'p2'}],[...pages,pages[1]]])assert.equal(check(spec,envelope,p).complete,false)});
test('duplicate receipt/key does not inflate counts',()=>{const r=check(spec,envelope,[pages[0],page('p2',null,[row('synthetic-a')])]);assert.equal(r.duplicate,1);assert.equal(r.missing,1);assert.equal(r.complete,false)});
test('extra key is not accepted',()=>{const r=check(spec,envelope,[pages[0],page('p2',null,[row('outside')])]);assert.equal(r.unexpected,1);assert.equal(r.complete,false)});
test('absence without evidence is unknown',()=>{const r=check(spec,envelope,[pages[0],page('p2',null,[{...row('synthetic-b','absent_proved'),evidenceId:null}])]);assert.equal(r.unknown,1);assert.equal(r.complete,false)});
test('explicit unknown is unresolved even at full count',()=>{const r=check(spec,envelope,[pages[0],page('p2',null,[row('synthetic-b','unknown')])]);assert.equal(r.observed,2);assert.equal(r.unknown,1);assert.equal(r.complete,false)});
test('request changed or duplicate input fails',()=>{assert.throws(()=>manifest({...spec,keys:['synthetic-a','synthetic-a']}));assert.equal(check({...spec,keys:['synthetic-x','synthetic-y']},envelope,pages).complete,false)});
test('invalid evidence time or page limit fails',()=>{assert.equal(check(spec,{...envelope,evidenceClock:'2026-12-15T05:30:00Z'},pages).complete,false);assert.equal(check(spec,{...envelope,pageLimit:0},pages).complete,false)});
if(process.argv.includes('--manifest')){
  const input=JSON.parse(readFileSync(process.argv.at(-1),'utf8'));
  const all=new Set(input.flatMap(keys));
  console.log(JSON.stringify({version:1,sourceAdminHead:'055b513c8c92bcc5b96fd1a9bacaebb3a39a938c',keyAlgorithm:'sha256 UTF-8 JSON sorted strings of JSON [course UUID,field,year]; request is separately pinned',requests:input.map(s=>({...manifest(s),sourceBlobSha:s.sourceBlobSha})),requestMemberships:input.reduce((n,s)=>n+s.keys.length,0),distinctCourseFieldYear:all.size},null,2));
}
