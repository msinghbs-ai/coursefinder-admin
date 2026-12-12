import test from 'node:test';
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {grid,checkBinding,compare,profile} from './audit.mjs';
const names=['B Arts','Business School B Commerce \u2610','Business School B Economics \u2610'];
const cells=['92',...Array(34).fill('5')];
const base={...profile,rows:3};
function sample(rows=names) {
  const body=['Undergraduate entry requirements for 2027',base.notice,'','','','',base.heading,
    ...rows.map(n=>n+' '+cells.join(' ')),base.end].join('\n');
  const p={...base,bodySHA:createHash('sha256').update(body).digest('hex')};
  const g={source_url:p.source,id:p.artifact,sha256:p.sha256,reader_version:p.reader,truncated:'false',body};
  return {p,g};
}
const {p,g}=sample();
const rows=grid(g,p);
const b=p.bindings[1];
const c={...b,provider_id:p.provider,printed:b.code,status:'bound',source:'fixture',official:'fixture',
  course_evidence:'fixture',course_sha:'2'.repeat(64),level:'Bachelor',covered:false};
test('an exact named programme yields indicative evidence only',()=>{
  const result=checkBinding(b,[c],rows,p);
  assert.equal(result.state,'INDICATIVE_REVIEW');
  assert.equal(result.indicative,92);
  assert.equal(result.authority,'NONE');
  assert.equal(result.has_marker,true);
  assert.ok(!('min_grade' in result));
  assert.equal(checkBinding(b,[{...c,covered:true}],rows,p).state,'COVERED_CONTROL');
});
test('duplicate title, mismatched CRICOS, wrong programme, cross-provider and redirect stop resolution',()=>{
  for(const candidates of [[c,{...c,code:'OTHER'}],[{...c,printed:'OTHER'}],[{...c,program:'OTHER'}],
    [{...c,provider_id:'OTHER'}],[{...c,official:'OTHER'}],[{...c,title:'Bachelor of Commerce/Bachelor of Arts'}]])
    assert.equal(checkBinding(b,candidates,rows,p).state,'IDENTITY_HOLD');
});
test('drift in year, source, hash, body, qualification order or truncation stops the read',()=>{
  for(const x of [{...g,body:g.body+'\n'},{...g,sha256:'other'},{...g,truncated:'true'},{...g,source_url:'elsewhere'}])
    assert.throws(()=>grid(x,p));
  assert.throws(()=>grid(g,{...p,year:2026}));
  assert.throws(()=>grid(g,{...p,heading:'different order'}));
  assert.throws(()=>grid(g,{...p,columns:p.columns.slice(1)}));
});
test('duplicates and unknown legacy columns cannot silently pass',()=>{
  const d=sample([names[0],names[1],names[1]]);
  assert.throws(()=>grid(d.g,d.p));
  const prior=rows.map(x=>({course_label:x.label,scores:{IB:5}}));
  prior[1]={course_label:'School B Commerce',scores:{IB:'5..0'}};
  assert.equal(compare(prior,rows,p).issues.length,1);
  prior[1].scores={unknown:5};
  assert.equal(compare(prior,rows,p).issues.length,1);
  assert.throws(()=>compare(prior.slice(0,2),rows,p));
});

test('a missing score fails even when every course is present',()=>{
  const base=rows.map(x=>({course_label:x.label,scores:{IB:5}}));
  assert.equal(compare(base,rows,p,3).equal,3);
  base[0].scores={};
  assert.throws(()=>compare(base,rows,p,3),/cell count/);
});
