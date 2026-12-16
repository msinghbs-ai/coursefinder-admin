// PC-V74-PARALLEL-01 / Engine-V74-CoverageDiagnostics / FE5 diagnostic proposal.
// Offline selected-source predicates + synthetic provenance reconciliation.
// No SQL execution, network, Pilot modification, operational query, or write.
// Run: node --test fee-basis-origin-diagnostic.test.mjs
// Input source files from Pilot main 7ea1ef132fb59456d228d785c00e7ba1871fbefa:
// annualise.sql = supabase/migrations/20261214011100_cf247_pra_a4_a5_a11_fees_year_basis_skip.sql
// s1946.sql = supabase/migrations/20261217020000_cf247_s1946_ui_coverage_completeness.sql
// s1947.sql = supabase/migrations/20261217030000_cf247_s1947_engine_admission_observability.sql
// s1956.sql = supabase/migrations/20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql
// d74-proof.ts = supabase/functions/coverage-sweep/d74-proof.ts
// s1962.sql = supabase/migrations/20261217170900_cf247_s1962_card_fee_year_parity.sql
// at Pilot #2268 head 50854bd3eaa3634c81698d1300f8c499b6a71256.
// owner-excerpts.txt = lines 113-122, 9148-9160, 9570 (inclusive) concatenated
// with final newline from S1-BUILD-TO-COORD-S1.md at Admin
// 2b9b63a8a9e760a97ce177193ac5db18804a8063, full blob a352d84310b40baa80d0fb59fca3095f9d351000.
// These are owner reports, not newly observed live records.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {test} from 'node:test';
import assert from 'node:assert/strict';
const pins={
  'annualise.sql':'8e7d6ff80224047f24a763e68146c848ef103569',
  's1946.sql':'282ba8a76056824033392abf6a042962c4fb8271',
  's1947.sql':'233ddbb9ba7a963851950f6eb7ec2a3b8f7f7d8e',
  's1956.sql':'380ec33824e4db6bacbdb6532b6b0cecc6326a58',
  's1962.sql':'d292fa23e96fbb0987347db30bf39b90207b7f7e',
  'd74-proof.ts':'0079b9e0706e05449f81919a4e3ad26862724665'
};
const read=n=>fs.readFileSync(new URL(n,import.meta.url));
const files=Object.fromEntries(Object.keys(pins).map(n=>[n,read(n).toString()]));
const compact=s=>s.replace(/\s+/g,' ');
const excerpts=read('owner-excerpts.txt').toString();
test('exact six Pilot source blobs and owner excerpt digest',()=>{
  for(const [n,sha] of Object.entries(pins)){const b=read(n);assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),sha,n);}
  assert.equal(createHash('sha256').update(excerpts).digest('hex'),'fbcbcca4ccf0d2c10f9d3df510164692e25e2b7dd21ac6c11f5d56614505a5a6');
});
test('source anchors: annualise and proof family conflate first_year; single queue parks new first_year',()=>{
  for(const x of ["case when v_period = 'first_year' then 'indicative_annual' else 'annual' end","in ('annual', 'year', 'per_year', 'indicative_annual', 'first_year',"])assert.ok(files['annualise.sql'].includes(x));
  assert.ok(files['d74-proof.ts'].includes('"indicative_annual", "first_year"'));
  assert.ok(files['s1956.sql'].includes("v_ann->>'basis' is distinct from 'annual'"));
  assert.ok(files['s1956.sql'].includes("coalesce(r.held->0->>'basis', '') not in ('annual', 'indicative_annual')"));
  assert.ok(files['s1956.sql'].includes("(r.held->0->>'amount')::numeric = v_amt then v_same := v_same + 1"));
});
test('coverage presence and unchanged reasons do not test origin basis scope',()=>{
  assert.ok(compact(files['s1946.sql']).includes("x.fee_year=q.yr and x.amount>0 and x.currency_code=co.default_currency_code and x.basis is not null and x.evidence_id is not null) as priority_fee"));
  assert.ok(files['s1947.sql'].includes("('FIELD_ALREADY_FILLED', 'decision', 'unchanged'"));
  assert.ok(files['s1947.sql'].includes("('DUPLICATE_VERIFIED_FEE', 'decision', 'unchanged'"));
  assert.ok(files['s1956.sql'].includes("and security.admit_field_missing_v1(i.course_id, i.field, i.reporting_year)) gone"));
});
test('asked-year #2268 selection / budget uses projected annual basis and no origin discriminator',()=>{
  const m=compact(files['s1962.sql']);
  assert.ok(m.includes("where o->>'basis' in ('annual', 'indicative_annual', 'current indicative annual international tuition')"));
  assert.ok(m.includes("case when o->>'basis' = 'annual' then 0 else 1 end, (o->>'amount')::numeric limit 1"));
  assert.ok(m.includes("and f.fee->>'basis' in ('annual', 'indicative_annual')"));
  const newBody=m.split("v_new := $n$")[1].split("$n$;")[0];
  assert.ok(!newBody.includes('origin_period')); assert.ok(newBody.includes("'per_year'"));
});
// Model only the visible selection/presence predicates on normal synthetic shapes.
const annualFamily=new Set(['annual','year','per_year','indicative_annual','current indicative annual international tuition']);
const releasedBasis=x=>x==='first_year'?'indicative_annual':['annual','year'].includes(x)?'annual':['total','course'].includes(x)?'total':x;
const foldFee=r=>({presence:r.status==='active'&&r.year===2027,
  priority:r.status==='active'&&r.year===2027&&r.audience==='international'&&r.type==='provider_current_tuition'&&r.amount>0&&r.currency==='AUD'&&r.basis!=null&&r.evidence_id!=null});
const askYear=(opts,year=2027,budgetCurrency='AUD')=>opts.filter(r=>['annual','indicative_annual','current indicative annual international tuition'].includes(r.basis)&&r.year===year&&r.amount>0)
  .sort((a,b)=>(a.currency===budgetCurrency?0:1)-(b.currency===budgetCurrency?0:1)||
    (a.basis==='annual'?0:1)-(b.basis==='annual'?0:1)||a.amount-b.amount)[0]??null;
const budget=(opt,ceiling)=>!!opt&&['annual','indicative_annual','current indicative annual international tuition'].includes(opt.basis)&&opt.amount<=ceiling;
// This is a proposed read-only overlay, NOT a change to proof/writer.
// Key includes authoritative fee row, provider/course/field/year/audience, exact
// evidence/hash, job attempt and version. Names below describe schema, not live tables.
const candidate=(id,override={})=>({row_id:id,provider_id:'p',course_id:'c',field:'fees',year:2027,audience:'international',
  evidence_id:'e',source_hash:'h',job_id:'j',attempt:'1',mapping_version:'v1',mapping_digest:'d1',snapshot:'s1',
  status:'active',type:'provider_current_tuition',currency:'AUD',basis:'annual',amount:30000,...override});
const provenance=(r,period,extra={})=>({row_id:r.row_id,provider_id:r.provider_id,course_id:r.course_id,field:r.field,year:r.year,audience:r.audience,
  evidence_id:r.evidence_id,source_hash:r.source_hash,job_id:r.job_id,attempt:r.attempt,mapping_version:r.mapping_version,mapping_digest:r.mapping_digest,snapshot:r.snapshot,
  currency:r.currency,amount:r.amount,origin_period:period,basis_proved:true,...extra});
const keyFields=['row_id','provider_id','course_id','field','year','audience','evidence_id','source_hash','job_id','attempt','mapping_version','mapping_digest','snapshot','currency','amount'];
const exact=(r,p)=>keyFields.every(k=>r[k]!==null&&r[k]!==undefined&&r[k]!==''&&p[k]===r[k]);
const scopeKey=r=>JSON.stringify([r.provider_id,r.course_id,r.field,r.year,r.audience]);
function originStatus(r,proofs){
  if(r.status!=='active')return 'not_active';
  const same=proofs.filter(p=>exact(r,p));
  if(same.length!==1||same[0].basis_proved!==true||!same[0].origin_period)return same.length>1?'ambiguous_origin':'origin_unknown';
  const p=same[0].origin_period;
  if(p==='first_year')return r.basis==='first_year'?'scope_match':'first_year_basis_mismatch';
  if(annualFamily.has(p))return annualFamily.has(r.basis)?'scope_match':'other_basis_mismatch';
  if(['total','course','total_indicative'].includes(p))return ['total','total_indicative'].includes(r.basis)?'scope_match':'other_basis_mismatch';
  return r.basis===p?'scope_match':'other_basis_mismatch';
}
// Mapping risk input is independently derived by S1's existing semantic FE5 check.
// Never infer a row's origin from a mapping that is active today.
const mappingRisk=m=>['active','qualified'].includes(m.state)&&['year','annual'].includes(m.period)&&m.annualOwnsFirstYear===true;
function foldReport(maps,rows,proofs){
  const tags=maps.filter(mappingRisk).map(m=>JSON.stringify([m.provider_id,m.mapping_id,m.version]));
  const byId=new Map(); for(const r of rows){if(byId.has(r.row_id))throw new Error('duplicate canonical row id');byId.set(r.row_id,r);}
  const active=rows.filter(r=>r.status==='active'), findings=active.map(r=>({row:r,status:originStatus(r,proofs)}));
  const mismatches=findings.filter(x=>x.status==='first_year_basis_mismatch');
  return {mappingRiskVersions:new Set(tags).size,activeRows:active.length,firstYearMismatchRows:mismatches.length,
    firstYearMismatchFields:new Set(mismatches.map(x=>scopeKey(x.row))).size,
    originUnknownRows:findings.filter(x=>['origin_unknown','ambiguous_origin'].includes(x.status)).length,
    presenceFields:new Set(active.filter(r=>foldFee(r).priority).map(scopeKey)).size};
}
function qualityStatus(r,p,w,z,next){
  const origin=originStatus(r,p);
  if(origin!=='scope_match')return {origin,delivery:'not_accepted',newField:false};
  // A rendered current observation is tied to the canonical snapshot. Retention
  // is a distinct later owner cycle with the exact stable row identity and
  // same amount/basis, not the previous observation re-labelled as a cycle.
  const matches=x=>x&&exact(r,x)&&x.basis===r.basis&&x.observed===true&&Number.isFinite(x.observed_at);
  if(!matches(w)||!matches(z))return {origin,delivery:'unproved',newField:false};
  const retained=next&&next.observed===true&&next.basis===r.basis&&keyFields.filter(k=>k!=='snapshot').every(k=>r[k]===next[k])&&
    next.snapshot&&next.snapshot!==r.snapshot&&next.cycle_id&&next.cycle_id!==r.cycle_id&&Number.isFinite(next.observed_at)&&
    next.observed_at>Math.max(w.observed_at,z.observed_at);
  if(!retained)return {origin,delivery:'unproved',newField:false};
  return {origin,delivery:'proof_packet_complete',newField:false}; // not itself a first-fill decision
}
test('actual owner excerpts distinguish one UTS existing active annual row and four Curtin historical conflicts, never five confirmed active rows',()=>{
  const ids=excerpts.match(/Curtin \(([^)]+)\): the old rows carry basis `total`/)[1].split(', ');
  assert.deepEqual(ids,['074652G','018030B','014167F','107665C']);assert.ok(excerpts.includes('unverified'));
  assert.ok(excerpts.includes('UTS 084268K'));assert.ok(excerpts.includes('A$52,740, `basis = annual`'));
  assert.ok(excerpts.includes('no D74 proof exists for evidence `2637e576`'));
  assert.ok(excerpts.includes('active mapping versions 28 and 29 set `fee.period = first_year`'));
  assert.ok(excerpts.includes('They stay held, with no write shown.'));
});
test('FE5 mapping-only risk misses an older pilot row despite correct current first_year maps',()=>{
  const maps=[28,29].map(version=>({provider_id:'u',mapping_id:'m',version,state:'active',period:'first_year',annualOwnsFirstYear:false}));
  const uts=candidate('old',{provider_id:'u',amount:52740,basis:'annual'});
  assert.equal(maps.filter(mappingRisk).length,0);
  assert.equal(originStatus(uts,[]),'origin_unknown'); // no fabricated D74 proof
  // With owner-backed exact origin provided later, not contingent on current maps:
  assert.equal(originStatus(uts,[provenance(uts,'first_year')]),'first_year_basis_mismatch');
});
test('old and new first_year reading cannot be conflated with true recurring indicative_annual',()=>{
  const r=candidate('r',{basis:releasedBasis('first_year')});
  assert.equal(r.basis,'indicative_annual');
  assert.equal(originStatus(r,[provenance(r,'first_year')]),'first_year_basis_mismatch');
  assert.equal(originStatus(r,[provenance(r,'annual')]),'scope_match');
  assert.equal(originStatus(r,[]),'origin_unknown');
});
test('same printed 30k, different basis is a quality correction not new/course-field gain or unchanged acceptance',()=>{
  const r=candidate('r',{basis:'annual'});
  assert.equal(originStatus(r,[provenance(r,'first_year')]),'first_year_basis_mismatch');
  const result=qualityStatus(r,[provenance(r,'first_year')],null,null,null);
  assert.equal(result.delivery,'not_accepted');assert.equal(result.newField,false);
  assert.deepEqual(foldFee(r),foldFee({...r,basis:'first_year'}));
});
test('nonannual total legacy conflict also needs origin review, not automatic annual replacement',()=>{
  const r=candidate('r',{basis:'total'});
  assert.equal(originStatus(r,[provenance(r,'first_year')]),'first_year_basis_mismatch');
  assert.equal(originStatus(r,[provenance(r,'total')]),'scope_match');
  assert.equal(originStatus({...r,status:'unverified'},[provenance(r,'first_year')]),'not_active');
});
test('incomplete exact provenance, including same evidence shared course, wrong attempt/hash/revision, fails closed',()=>{
  const r=candidate('r'),p=provenance(r,'first_year');
  for(const k of keyFields){
    assert.equal(originStatus(r,[{...p,[k]:null}]),'origin_unknown',k);
    assert.equal(originStatus(r,[{...p,[k]:'foreign'}]),'origin_unknown',k);
  }
  assert.equal(originStatus(r,[{...p,basis_proved:false}]),'origin_unknown');
});
test('competing origin proofs remain ambiguous; exact row-id duplicates are rejected',()=>{
  const r=candidate('r'),p=provenance(r,'first_year');
  assert.equal(originStatus(r,[p,provenance(r,'annual')]),'ambiguous_origin');
  assert.throws(()=>foldReport([], [r,r], [p]),/duplicate canonical row id/);
});
test('FE5 measures separate mapping version, row, unique affected field and presence denominators',()=>{
  const maps=[{provider_id:'p',mapping_id:'m',version:'v1',state:'qualified',period:'year',annualOwnsFirstYear:true},
    {provider_id:'p',mapping_id:'m',version:'v2',state:'active',period:'annual',annualOwnsFirstYear:true},
    {provider_id:'p',mapping_id:'m',version:'v3',state:'active',period:'first_year',annualOwnsFirstYear:false}];
  const r=[candidate('r1'),candidate('r2',{basis:'indicative_annual'}),candidate('r3',{course_id:'c2',basis:'indicative_annual'}),candidate('r4',{course_id:'c3'}),candidate('r5',{course_id:'c4',status:'withdrawn'})];
  const p=[provenance(r[0],'first_year'),provenance(r[1],'first_year'),provenance(r[2],'annual'),provenance(r[4],'first_year')];
  assert.deepEqual(foldReport(maps,r,p),{mappingRiskVersions:2,activeRows:4,firstYearMismatchRows:2,firstYearMismatchFields:1,originUnknownRows:1,presenceFields:3});
});
test('mapping risk version alone has zero proven affected rows; withdrawn rows do not count',()=>{
  const m={provider_id:'p',mapping_id:'m',version:'v1',state:'qualified',period:'year',annualOwnsFirstYear:true};
  assert.deepEqual(foldReport([m],[],[]),{mappingRiskVersions:1,activeRows:0,firstYearMismatchRows:0,firstYearMismatchFields:0,originUnknownRows:0,presenceFields:0});
});
test('asked-year mixed indicative rows: lower first-year relabelled amount can take annual budget despite genuine recurring option above budget (synthetic conditional)',()=>{
  const first=candidate('first',{amount:30000,basis:'indicative_annual'}),annual=candidate('annual',{amount:50000,basis:'indicative_annual'});
  assert.equal(askYear([first,annual]).row_id,'first');
  assert.equal(budget(askYear([first,annual]),45000),true);
  assert.equal(originStatus(first,[provenance(first,'first_year')]),'first_year_basis_mismatch');
  assert.equal(originStatus(annual,[provenance(annual,'annual')]),'scope_match');
  // Correctly scoped first-year is excluded from recurring-year search, while true indicative annual remains.
  assert.equal(askYear([{...first,basis:'first_year'},annual]).row_id,'annual');
  assert.equal(budget(askYear([{...first,basis:'first_year'},annual]),45000),false);
});
test('true annual and first-year sibling preserve independent evidence and annual selection; no new gain inferred',()=>{
  const recurring=candidate('annual',{amount:50000,basis:'annual'}),first=candidate('first',{basis:'first_year'});
  assert.equal(askYear([first,recurring]).row_id,'annual');assert.equal(budget(askYear([first,recurring]),45000),false);
  assert.equal(originStatus(first,[provenance(first,'first_year')]),'scope_match');
  assert.equal(originStatus(recurring,[provenance(recurring,'year')]),'scope_match');
});
test('consumer projected amount equality does not establish observed basis, identity, retention or first fill',()=>{
  const r=candidate('r',{basis:'first_year',cycle_id:'cycle1'}),p=[provenance(r,'first_year')],v={...r,observed:true,observed_at:100};
  const next={...v,snapshot:'s2',cycle_id:'cycle2',observed_at:200};
  assert.equal(qualityStatus(r,p,{...v,basis:'annual'},v,next).delivery,'unproved');
  assert.equal(qualityStatus(r,p,{...v,observed:false},v,next).delivery,'unproved');
  assert.equal(qualityStatus(r,p,v,v,{...next,observed_at:99}).delivery,'unproved');
  assert.equal(qualityStatus(r,p,v,v,{...next,row_id:'wrong'}).delivery,'unproved');
  assert.equal(qualityStatus(r,p,v,v,v).delivery,'unproved');
  assert.equal(qualityStatus(r,p,v,v,null).delivery,'unproved');
  assert.deepEqual(qualityStatus(r,p,v,v,next),{origin:'scope_match',delivery:'proof_packet_complete',newField:false});
});
