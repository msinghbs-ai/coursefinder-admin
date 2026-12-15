// PC-V74-PARALLEL-01 / #3045, #3053, #3056: disposable DataOps interface and
// source-backed counterexample model. No SQL runner, network, actual writer or data.
// node --test field-outcome-reconciliation.test.mjs
// DATAOPS_SOURCE_DIR=./source node --test field-outcome-reconciliation.test.mjs
// Source copies: Pilot 7ea1ef132fb59456d228d785c00e7ba1871fbefa;
// Admin ab52997b04e338afac9aed9bf2f8d219822de2ff (reader drafts, not integrated).
// This is diagnostic acceptance only, not a second writer, new ledger or migration.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { join } from 'node:path';
const pins = {
  's1902.sql':'ca92cdb7106c12552902239f7a351e8d8fabfa30',
  's1924.sql':'5011da154d9bc55660b12209765cd78dffd35206',
  'a10.sql':'6d7981c21c96587a05f50d766399d789cce4f76d',
  'ondemand.ts':'e91360b35dec9383b5a553e7eef928fe64962736',
  'typed-fields.sql':'f203f2c7aae608f2e7da433586120204d7a9fe3e',
  'typed-gate.sql':'48c2b7afecb048a8cf19d77c77371aeeb7b61ce8'
};
const srcDir = process.env.DATAOPS_SOURCE_DIR;
test('source pins and transition predicates (not installed runtime bodies)', {skip: !srcDir}, () => {
  const s = {};
  for (const [name,pin] of Object.entries(pins)) {
    const bytes=readFileSync(join(srcDir,name));
    assert.equal(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex'),pin,name);
    s[name]=bytes.toString();
  }
  assert.match(s['s1902.sql'], /when \(new\.route = 'fields_v1' and new\.status = 'ok'\)/);
  assert.match(s['s1924.sql'], /where v\.absent or \(v\.status is not null and v\.status <> 'read'\)/);
  assert.match(s['s1924.sql'], /latest\.absent or l\.outcome not in \('new', 'changed', 'same'\)/);
  assert.match(s['s1902.sql'], /case when g\.outcome = 'held' and cardinality\(g\.reasons\) > 0 then g\.reasons end/);
  assert.match(s['s1924.sql'], /b\.url = rd\.source_url and b\.status = 'bound'/);
  assert.match(s['typed-fields.sql'], /p_output->'ok' is not distinct from 'true'::jsonb/);
  assert.match(s['typed-fields.sql'], /when s\.y > 0 then 'admit' when s\.n > 0 then 'held' when s\.read then 'no_candidate' else 'not_read'/);
  assert.match(s['ondemand.ts'], /fees_absent: intl && \["no_match", "no_fee_pattern", "no_page_year"\]/);
  assert.match(s['a10.sql'], /v_status in \('no_fee_pattern', 'no_intake_pattern', 'bad_pattern'\)/);
  assert.match(s['a10.sql'], /v_status = 'no_match'/);
  assert.match(s['a10.sql'], /if p\.fingerprint is not distinct from d->>'fingerprint'/);
});
const fee='fees', intake='intakes', fields=[fee,intake];
const trial = (over={})=>({course:'fixture-A',provider:'fixture-P',year:2027,job:'J1',evidence:'E1',sha:'HASH1',
  mapping:'M1',rules:'R1',build:'B1',requested:[...fields],callback:'ok',route:'fields_v1',outputOK:true,
  exactIdentity:true,stops:[],statuses:{fees:'read',intakes:'no_match'},gate:{fees:[{key:'annual-AUD-2027',verdict:'go',value:30000}],intakes:[]},
  previous:{},receipts:[],next:{},consumers:{},...over});
// Source models of the known predicates only. In particular s1924 has no job
// requested-field parameter, no typed gate outcome input, and no non-ok trigger.
function oldLedger(a, f, absent=false, prior='none') {
  if(a.route!=='fields_v1'||a.callback!=='ok')return 'no_row';
  const status=a.statuses[f];
  if(!absent&&(status==null||status==='read'))return 'no_row';
  if(!absent&&['new','changed','same'].includes(prior))return 'touch_only';
  return absent?'absent_on_page':'held:READER_'+String(status).toUpperCase();
}
// Model draft's per-field outer classification; not a live execution of SQL.
function draftField(a,f){
  const vals=a.gate[f]||[];
  return vals.some(v=>v.verdict==='go')?'admit':vals.length?'held':
    a.outputOK===true&&String(a.statuses[f]??'')!==''?'no_candidate':'not_read';
}
const config = new Set(['no_fee_pattern','no_intake_pattern','bad_pattern','no_period']);
const view = new Set(['not_international_view','no_page_year','year_conflict','pattern_year_ambiguous','year_not_associated']);
const resultKey = (a,f)=>[a.provider,a.course,a.year,f].join('|');
const fingerprint=(a,f)=>[resultKey(a,f),a.evidence,a.sha,a.mapping,a.rules,a.build,a.policy??'typed-v1'].join('|');
// Proposed export reconciliation joins authoritative intent to outcomes, not vice
// versa. No guessed field on shared URLs, no inferred live result from gate.
function reconcile(a) {
  assert.ok(a.course&&a.provider&&a.year&&a.job,'owner intent key required');
  return [...new Set(a.requested)].map(f=>{
    assert.ok(fields.includes(f),'typed scope fees/intakes only');
    const key=resultKey(a,f), vals=a.gate[f]??[], status=a.statuses[f]??null;
    const base={key,field:f,job:a.job,input:fingerprint(a,f),status,
      prior:a.previous[f]??null,qualified:0,held:0,rejected:0,reason:null,route:null,trigger:null,
      receipts:[],retained:[],lost:[],authorisedRemoved:[],consumerMatched:[],parityUnknown:[],firstFills:0,extraRows:0,replay:0};
    // Protection is scoped to an affected field; do not invent a course-wide lock.
    const stops=(a.stops??[]).filter(s=>!s.field||s.field===f).map(s=>s.reason);
    if(!a.exactIdentity||stops.length){
      return {...base,state:'held',reason:!a.exactIdentity?'identity_unproved':stops.join(';'),
        route:'existing protection / Govern',trigger:'explicit authorised clearance; changed authoritative identity'};
    }
    if(a.callback!=='ok'||!a.outputOK||!(f in a.statuses)||!status)
      return {...base,state:'not_read',reason:a.callback!=='ok'?'callback_'+a.callback:'missing_read_status',
        route:'existing reader recovery',trigger:'bounded authorised retry or changed input; never a new job from this export'};
    if(!vals.length) {
      if(config.has(status))return {...base,state:'held',reason:status,route:'existing field configuration owner',trigger:'changed applicable mapping or rule digest'};
      if(view.has(status))return {...base,state:'held',reason:status,route:'existing acquisition / field owner',trigger:'changed correct view / source or rule digest'};
      if(status==='read')return {...base,state:'held',reason:'read_status_without_value',route:'existing S1 callback / proof diagnostics',trigger:'corrected output pin'};
      if(status==='no_match')return {...base,state:'missing',reason:'no_candidate_not_verified_absence',
        route:'existing gap controller / field owner',trigger:'new relevant stored evidence or rule version'};
      return {...base,state:'held',reason:status,route:'existing field owner',trigger:'changed applicable evidence or rules'};
    }
    const eligible=vals.filter(v=>v.verdict==='go'), held=vals.filter(v=>v.verdict==='held'), rejected=vals.filter(v=>v.verdict==='rejected');
    const match=eligible.map(v=>({v,rr:a.receipts.filter(r=>r.key===v.key&&r.field===f&&r.course===a.course&&r.year===a.year&&r.job===a.job&&r.value===v.value)}));
    // A receipt is not a gain, nor a retention or parity proof. Multiple keys
    // require their own exact row/revision, including mixed good/bad intakes.
    for(const {v,rr} of match){
      if(rr.length!==1){ if(rr.length>1)base.reason='duplicate_receipt'; continue; }
      const r=rr[0]; base.receipts.push(r.id);
      if(r.action==='same'){base.replay++;continue;}
      const n=a.next[r.id], c=a.consumers[r.id];
      if(!n||n.row!==r.row||n.value!==r.value||!n.afterReceipt)continue;
      if(n.active===false){
        if(n.authorisedRemoval===true&&n.removalReceipt&&
          (n.removalType==='withdrawal'||(n.removalType==='supersession'&&n.replacementRow&&n.replacementReceipt&&n.replacementRetained===true)))
          base.authorisedRemoved.push(r.id);
        else base.lost.push(r.id);
        continue;
      }
      if(n.active!==true)continue;
      base.retained.push(r.id);
      if(r.action==='insert'&&r.beforeFieldPresent===false){
        // Multiple valid dates from the same empty field yield one field gain.
        if(base.firstFills===0)base.firstFills=1;else base.extraRows++;
      }
      else if(r.action==='insert'&&r.beforeFieldPresent===true)base.extraRows++;
      if(c&&c.website?.row===r.row&&c.zoho?.row===r.row&&c.website?.revision===n.revision&&c.zoho?.revision===n.revision&&
        c.website?.value===r.value&&c.zoho?.value===r.value&&c.website?.observedAfter&&c.zoho?.observedAfter)base.consumerMatched.push(r.id);
      else base.parityUnknown.push(r.id);
    }
    const state=base.lost.length?'lost':base.reason==='duplicate_receipt'?'held':eligible.length?
      (base.receipts.length===eligible.length?(base.authorisedRemoved.length?'authorised_removed':base.retained.length+base.replay===eligible.length?'retained_or_same':'receipt_pending_validation'):'qualified_pending_receipt'):
      held.length?'held':'rejected';
    return {...base,state,qualified:eligible.length,held:held.length,rejected:rejected.length,
      reason:base.reason??([...held,...rejected].map(v=>v.reason).filter(Boolean).join(';')||null),
      route:base.lost.length?'existing UniValidate / writer owner':eligible.length?'existing writer / UniValidate / publish owners':'existing field proof / configuration owner',
      trigger:base.lost.length?'owner lineage and replacement evidence':eligible.length?'exact receipt, next-cycle readback and consumer pair; no retry of successful sibling':'changed applicable evidence/rules; no repeated rejected value'};
  });
}
// A movement, as distinct from a currently retained value, earns no credit until
// lineage and next-cycle row match. Consumer proof remains an additional gate.
const receipt=(a,f,key,value,over={})=>({id:'R-'+key,course:a.course,year:a.year,job:a.job,field:f,key,value,row:'ROW-'+key,action:'insert',beforeFieldPresent:false,...over});
const withReceipt=(a,f,key,value,over={})=>{
  const r=receipt(a,f,key,value,over), n={row:r.row,value,active:true,afterReceipt:true,revision:'V1'};
  return {...a,receipts:[...a.receipts,r],next:{...a.next,[r.id]:n},consumers:{...a.consumers,[r.id]:{
    website:{row:r.row,value,revision:'V1',observedAfter:true},zoho:{row:r.row,value,revision:'V1',observedAfter:true}}}};
};
const by=(a,f)=>reconcile(a).find(x=>x.field===f);
const v=(key,value,verdict='go',reason)=>({key,value,verdict,reason});
test('legacy ledger omits failed callback altogether; intent left join returns both not_read',()=>{
  const a=trial({callback:'failed',outputOK:false,statuses:{},gate:{}});
  assert.deepEqual(fields.map(f=>oldLedger(a,f)),['no_row','no_row']); assert.deepEqual(reconcile(a).map(x=>x.state),['not_read','not_read']);
});
test('ok callback with missing field status: no row in old ledger; typed not_read',()=>{
  const a=trial({statuses:{fees:'read'},gate:{fees:[]}});
  assert.equal(oldLedger(a,intake),'no_row');assert.equal(draftField(a,intake),'not_read');assert.equal(by(a,intake).state,'not_read');
});
test('old ledger input has no requested mask; unrequested sibling status must not be counted',()=>{
  const a=trial({requested:[fee]});
  assert.equal(oldLedger(a,intake),'held:READER_NO_MATCH'); assert.deepEqual(reconcile(a).map(x=>x.field),[fee]);
});
test('typed no_candidate with no pattern is held, not proven field absence',()=>{
  const a=trial({statuses:{fees:'no_fee_pattern',intakes:'no_match'},gate:{}});
  assert.equal(draftField(a,fee),'no_candidate');assert.equal(oldLedger(a,fee,true),'absent_on_page');
  assert.equal(by(a,fee).state,'held');assert.match(by(a,fee).route,/configuration/);
});
test('typed no_candidate on domestic view is held, not absent',()=>{
  const a=trial({statuses:{fees:'not_international_view',intakes:'no_match'},gate:{}});
  assert.equal(draftField(a,fee),'no_candidate');assert.equal(by(a,fee).state,'held');
});
test('gate hold after read has no s1924 row: preserve typed reason and route',()=>{
  const a=trial({gate:{fees:[v('annual-AUD-2027',30000,'held','TYPED_NOT_DIRECT_PROOF')],intakes:[]}});
  assert.equal(oldLedger(a,fee),'no_row');assert.equal(by(a,fee).reason,'TYPED_NOT_DIRECT_PROOF');
});
test('prior positive stock and later reader-held touch must not establish a successful current attempt',()=>{
  const a=trial({previous:{fees:30000},statuses:{fees:'no_period',intakes:'no_match'},gate:{}});
  assert.equal(oldLedger(a,fee,false,'same'),'touch_only');assert.equal(by(a,fee).prior,30000);assert.equal(by(a,fee).state,'held');
});
test('qualified fee + absent intake; receipt, retention and pair separate, no inferred date',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);
  assert.equal(by(a,fee).firstFills,1);assert.equal(by(a,fee).consumerMatched.length,1);
  assert.equal(by(a,intake).state,'missing');assert.equal(by(a,intake).receipts.length,0);
});
test('qualified fee + event date rejected; preserve previous valid intake',()=>{
  const a=withReceipt(trial({statuses:{fees:'read',intakes:'read'},gate:{fees:[v('annual-AUD-2027',30000)],intakes:[v('event','2027-01-21','rejected','date_role_event')]},previous:{intakes:'2027-02-22'}}),fee,'annual-AUD-2027',30000);
  assert.equal(by(a,fee).firstFills,1);assert.equal(by(a,intake).state,'rejected');assert.equal(by(a,intake).prior,'2027-02-22');
});
test('qualified intake + total-only fee for annual target',()=>{
  const a=withReceipt(trial({statuses:{fees:'read',intakes:'read'},gate:{fees:[v('total',60000,'rejected','not_annual')],intakes:[v('start','2027-02-22')]}}),intake,'start','2027-02-22');
  assert.equal(by(a,intake).firstFills,1);assert.equal(by(a,fee).state,'rejected');
});
test('qualified gate without receipt is pending, not admission',()=>{
  const a=trial();assert.equal(by(a,fee).state,'qualified_pending_receipt');assert.equal(by(a,fee).firstFills,0);
});
test('receipt alone is not next-cycle retained',()=>{
  const a=trial(); a.receipts=[receipt(a,fee,'annual-AUD-2027',30000)];
  assert.equal(by(a,fee).state,'receipt_pending_validation');assert.equal(by(a,fee).firstFills,0);
});
test('next-cycle inactive is lost, not missing or proven repair',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);
  a.next['R-annual-AUD-2027'].active=false;assert.equal(by(a,fee).state,'lost');assert.equal(by(a,fee).firstFills,0);
});
test('wrong canonical row prevents retention attribution',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);a.next['R-annual-AUD-2027'].row='another-row';assert.equal(by(a,fee).retained.length,0);
});
test('matching canonical row does not make stale Zoho revision parity',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);a.consumers['R-annual-AUD-2027'].zoho.revision='V0';
  assert.equal(by(a,fee).retained.length,1);assert.equal(by(a,fee).consumerMatched.length,0);assert.equal(by(a,fee).parityUnknown.length,1);
});
test('wrong course/year/job receipt cannot be borrowed',()=>{
  const a=trial();a.receipts=['course','year','job'].map(k=>receipt(a,fee,'annual-AUD-2027',30000,{[k]:'wrong'}));
  assert.equal(by(a,fee).receipts.length,0);
});
test('duplicate receipt for same intended value is held, not two gains',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);a.receipts.push({...a.receipts[0],id:'different'});
  assert.equal(by(a,fee).state,'held');assert.equal(by(a,fee).firstFills,0);
});
test('unchanged replay is same, then changed evidence can recover missing intake only',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);
  const replay=withReceipt(trial({job:'J2',previous:{fees:30000}}),fee,'annual-AUD-2027',30000,{action:'same',beforeFieldPresent:true});
  assert.equal(by(replay,fee).replay,1);assert.equal(by(replay,fee).firstFills,0);
  assert.equal(fingerprint(a,intake),fingerprint(replay,intake));
  const recover=withReceipt(trial({job:'J3',evidence:'E2',sha:'HASH2',requested:[intake],statuses:{intakes:'read'},gate:{intakes:[v('start','2027-02-22')]}}),intake,'start','2027-02-22');
  assert.notEqual(fingerprint(a,intake),fingerprint(recover,intake));assert.deepEqual(reconcile(recover).map(r=>r.field),[intake]);assert.equal(by(recover,intake).firstFills,1);
});
test('extra date for existing field is not first fill, mixed sibling failed date keeps rejection count',()=>{
  const a=withReceipt(trial({requested:[intake],statuses:{intakes:'read'},gate:{intakes:[v('start','2027-08-02'),v('event','2027-01-21','rejected','date_role_event')]}}),intake,'start','2027-08-02',{beforeFieldPresent:true});
  const x=by(a,intake);assert.equal(x.extraRows,1);assert.equal(x.firstFills,0);assert.equal(x.rejected,1);
});
test('shared identity, paused or withdrawn provider protect both; no success by empty result',()=>{
  for(const a of [trial({exactIdentity:false}),trial({stops:[{reason:'paused'}]}),trial({stops:[{reason:'withdrawn'}]})]){
    assert.deepEqual(reconcile(a).map(r=>r.state),['held','held']);assert.equal(reconcile(a).reduce((n,r)=>n+r.firstFills,0),0);
  }
});
test('field-scoped lock protects affected field only, not qualified fee',()=>{
  const a=withReceipt(trial({stops:[{field:intake,reason:'manual_lock'}]}),fee,'annual-AUD-2027',30000);
  assert.equal(by(a,intake).state,'held');assert.equal(by(a,fee).firstFills,1);
});
test('stored source, mapping/rules, reader build and applicable typed policy each change retry fingerprint',()=>{
  const a=trial();for(const [k,val] of Object.entries({sha:'HASH2',mapping:'M2',rules:'R2',build:'B2',policy:'typed-v2'}))assert.notEqual(fingerprint(a,fee),fingerprint({...a,[k]:val},fee));
  assert.equal(fingerprint(a,fee),fingerprint({...a,job:'unrelated-new-attempt'},fee));
});
test('same shared URL cannot substitute another exact course key; unknown identity stays held',()=>{
  const a=trial({exactIdentity:false});assert.equal(by(a,fee).state,'held');
  assert.notEqual(resultKey(a,fee),resultKey({...a,course:'fixture-B'},fee));
});
test('protected or non-applicable evidence cannot be retried by outcome reporting',()=>{
  const a=trial({stops:[{reason:'confirmed_non_applicable'}]});assert.equal(by(a,fee).state,'held');assert.match(by(a,fee).trigger,/explicit authorised clearance/);
});

test('two retained intake inserts on an initially empty field yield one first fill and one extra row',()=>{
  let a=trial({requested:[intake],statuses:{intakes:'read'},gate:{intakes:[v('first','2027-02-22'),v('second','2027-08-02')]}});
  a=withReceipt(a,intake,'first','2027-02-22');a=withReceipt(a,intake,'second','2027-08-02');
  const x=by(a,intake);assert.equal(x.receipts.length,2);assert.equal(x.firstFills,1);assert.equal(x.extraRows,1);
});
// Owner-export-derived historical negative, not a new read, replay or QA verdict.
// S1 #3066: all five receipts active, no replacement, latest validator matched
// persisted value; S2-Calendar #3047 says event role (not an intake).
const historicEvent=[
  ['041070B',216820,22,true],['102741C',206883,12,true],['103850A',208607,15,false],
  ['107667A',208273,14,false],['110823A',206933,13,false]
];
test('historic event validator matches do not prove date role or qualify a current gain',()=>{
  const rows=historicEvent.map(([course,receiptId,validations,monthOnly])=>({
    course,receiptId,validations,monthOnly,date:'2027-01-21',active:true,sourceRole:'event',replacement:null}));
  assert.equal(new Set(rows.map(r=>r.receiptId)).size,5);
  assert.equal(rows.reduce((n,r)=>n+r.validations,0),76);
  assert.equal(rows.filter(r=>r.active&&r.sourceRole==='event').length,5);
  assert.equal(rows.filter(r=>!r.monthOnly).length,3);
  assert.equal(rows.filter(r=>r.sourceRole==='commencement').length,0);
  assert.equal(rows.filter(r=>r.replacement!==null).length,0);
});

test('authorised, traced supersession is separate from unexplained loss; no gain for old receipt',()=>{
  const a=withReceipt(trial(),fee,'annual-AUD-2027',30000);const n=a.next['R-annual-AUD-2027'];
  Object.assign(n,{active:false,authorisedRemoval:true,removalType:'supersession',removalReceipt:'REM1',replacementRow:'NEW',replacementReceipt:'NEW-R',replacementRetained:true});
  const x=by(a,fee);assert.equal(x.state,'authorised_removed');assert.equal(x.lost.length,0);assert.equal(x.firstFills,0);
  n.replacementRetained=false;assert.equal(by(a,fee).state,'lost');
});
