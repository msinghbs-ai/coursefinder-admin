#!/usr/bin/env node
// Disposable synthetic fixture only; no DB, API, network, credentials or production paths.
// Guards: PC-V74-PARALLEL-01 / Engine-V74-CoverageDiagnostics; F-OPS.07.
import assert from 'node:assert/strict';
import {performance} from 'node:perf_hooks';
const fields=['link','fee','intake'];
const key=r=>JSON.stringify([r.course,r.field,r.year]);
const stable=v=>JSON.stringify(v);
const uniq=a=>Array.isArray(a)?[...new Set(a)].sort():null;
function reconcile(expected,observations){
  const ids=new Map(), byKey=new Map(), courses=new Map();
  let duplicateRows=0, conflictingKeys=0, unexpectedRows=0;
  for(const e of expected){
    const k=key(e);
    if(ids.has(k)) throw Error('duplicate cohort key');
    ids.set(k,e);
    const ck=JSON.stringify([e.course,e.year]);
    if(!courses.has(ck))courses.set(ck,[]);
    courses.get(ck).push(k);
  }
  for(const r of observations){
    const k=key(r);
    if(!ids.has(k)){unexpectedRows++;continue;}
    const clean={before:uniq(r.before),after:uniq(r.after),stop:r.stop??null,receipt:r.receipt??null};
    const bucket=byKey.get(k)??new Map(), id=stable(clean);
    if(bucket.has(id))duplicateRows++;
    bucket.set(id,clean);byKey.set(k,bucket);
  }
  const rows=[];
  for(const [k,e] of ids){
    const bucket=byKey.get(k);
    const r=bucket?.size===1?[...bucket.values()][0]:null;
    if(bucket?.size>1)conflictingKeys++;
    let disposition='unknown', before=null,after=null;
    if(r && r.before!==null && r.after!==null){
      before=r.before.length>0;after=r.after.length>0;
      const changed=r.after.some(x=>!r.before.includes(x));
      if(!before && after) disposition=r.receipt?'retained_first_field':'unknown';
      else if(before && !after) disposition='loss';
      else if(before && after && changed && e.field==='intake' && r.before.every(x=>r.after.includes(x))) disposition='extra_date';
      else if(before && after && changed) disposition='correction';
      else if(before && after && r.receipt) disposition='refresh';
      else if(before && after) disposition='already_present';
      else disposition=['missing_source','unavailable_view','failed_reader','held_candidate','no_writer_offer','proved_absent'].includes(r.stop)?r.stop:'unknown';
    }
    rows.push({...e,before,after,disposition});
  }
  const byDisposition={};const rowIndex=new Map(rows.map(r=>[key(r),r]));
  for(const r of rows)byDisposition[r.disposition]=(byDisposition[r.disposition]??0)+1;
  let newlyComplete=0, lostComplete=0, completeUnknown=0, completeBefore=0,completeAfter=0;
  for(const ks of courses.values()){
    // Never call a course complete if a required key is missing or incomparable.
    const rs=ks.map(k=>rowIndex.get(k));
    if(rs.length!==fields.length||new Set(rs.map(r=>r.field)).size!==fields.length||rs.some(r=>!fields.includes(r.field)||r.before===null||r.after===null)){completeUnknown++;continue;}
    const before=rs.every(r=>r.before),after=rs.every(r=>r.after);
    completeBefore+=Number(before);completeAfter+=Number(after);
    newlyComplete+=Number(!before&&after);lostComplete+=Number(before&&!after);
  }
  return {expectedKeys:ids.size,observedKeys:byKey.size,duplicateRows,conflictingKeys,unexpectedRows,byDisposition,courseDenominator:courses.size,completeBefore,completeAfter,newlyComplete,lostComplete,completeUnknown};
}
const year=2027;
const cohort=Array.from({length:11},(_,i)=>fields.map(field=>({course:'test-'+(i+1),field,year}))).flat();
const observations=cohort.map(e=>({...e,before:['prior'],after:['prior']}));
const set=(course,field,change)=>Object.assign(observations.find(x=>x.course==='test-'+course&&x.field===field),change);
for(const [i,stop] of ['missing_source','unavailable_view','failed_reader','held_candidate','no_writer_offer','proved_absent'].entries())set(i+1,'fee',{before:[],after:[],stop});
set(7,'intake',{before:['2027-02-01'],after:['2027-02-01','2027-07-01'],receipt:'r7'});
set(8,'fee',{before:['amount'],after:['amount'],receipt:'r8'});
set(9,'fee',{before:[],after:['new'],receipt:'r9'});
set(10,'link',{before:['prior'],after:[],receipt:'r10'});
// conflict must not be resolved by input order; missing required row is unknown too.
const conflict={...observations.find(x=>x.course==='test-11'&&x.field==='intake'),after:[]};
observations.push({...observations.find(x=>x.course==='test-9'&&x.field==='fee')},conflict,{course:'outside',field:'fee',year,before:[],after:['outside']});
observations.splice(observations.findIndex(x=>x.course==='test-11'&&x.field==='fee'),1);
const result=reconcile(cohort,observations);
assert.equal(result.expectedKeys,33);assert.equal(result.observedKeys,32);assert.equal(result.duplicateRows,1);assert.equal(result.conflictingKeys,1);assert.equal(result.unexpectedRows,1);
for(const d of ['missing_source','unavailable_view','failed_reader','held_candidate','no_writer_offer','proved_absent','extra_date','refresh','retained_first_field','loss'])assert.equal(result.byDisposition[d],1,d);
assert.equal(result.byDisposition.unknown,2);assert.equal(result.newlyComplete,1);assert.equal(result.lostComplete,1);assert.equal(result.completeUnknown,1);assert.equal(result.courseDenominator,11);
assert.deepEqual(reconcile(cohort,observations.slice().reverse()),result);
assert.throws(()=>reconcile([...cohort,cohort[0]],observations),/duplicate cohort key/);
assert.equal(Object.values(result.byDisposition).reduce((a,b)=>a+b,0),result.expectedKeys);
const big=Array.from({length:12065},(_,i)=>fields.map(field=>({course:'synthetic-'+i,field,year}))).flat();
const bigObs=big.map(e=>({...e,before:['x'],after:['x']}));
const elapsed=[];for(let i=0;i<5;i++){const t=performance.now();const r=reconcile(big,bigObs);assert.equal(r.completeAfter,12065);elapsed.push(Math.round((performance.now()-t)*10)/10);}
console.log(JSON.stringify({fixture:'synthetic',result,regressionChecks:'PASS',benchmark:{keys:big.length,courses:12065,elapsedMs:elapsed,scope:'in-memory offline only; not a database query plan or production measurement'}},null,2));

