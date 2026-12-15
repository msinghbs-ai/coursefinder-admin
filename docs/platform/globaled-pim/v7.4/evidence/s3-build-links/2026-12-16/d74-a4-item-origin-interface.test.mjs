import {test} from 'node:test'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import path from 'node:path'

// Review-only interface for the existing 07:00 owner export, not a new
// exporter, S2-Link scorer, live SQL/call, requeue or admission mechanism.
// Main and pending slot-1 source are deliberately distinguished.
const main=process.env.PILOT_MAIN_ROOT, slot=process.env.PILOT_SLOT1_ROOT, admin=process.env.ADMIN_MAIN_ROOT
const base='supabase/migrations/'
const req='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
function pinned(root,file,local,blob){
  const b=readFileSync(root?path.join(root,file):new URL('./source/'+local,import.meta.url))
  assert.equal(createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex'),blob,'source drift: '+file)
  return b.toString('utf8')
}
const a12=pinned(main,base+'20261214011400_cf247_pra_a12_reader_reuse_identical_reads.sql','a12-reuse.sql','9dc068b2a40df8bf95156654a4ea93f4d75acdbf')
const carry=pinned(main,base+'20261216140000_cf247_s1928_carry_forward_reused_results.sql','s1928-carry-forward.sql','4a2103132630cfdaa12c1f9c79b85bae06670e3f')
const fence=pinned(main,base+'20261213077000_cf247_s1618_reader_job_integrity.sql','s1618-job-integrity.sql','0ce53e8f7cd90ec79fe4cbda733fed58b4a2025f')
const jobs=pinned(main,base+'20261213040000_cf247_s1574_reader_container_jobs.sql','s1574-jobs.sql','33556fa26aa40ddd17a954f88fb8bc1173a95aee')
const declaration=pinned(slot,base+'20261217170300_cf247_s1959_v74_reader_admission_alignment.sql','s1959-slot1-fd9b3cc94.sql','82ccd60a072dae96900bf24e49771305a79d3164')
const request=pinned(admin,req+'S2-LINK-EXPORT-REQUESTS-FOR-0700.md','link-0700-request-corrected.md','eb745f95220d0e96c0223abef995a841f9e15f9f')
const keyText=pinned(admin,req+'S2-LINK-EXPORT-REQUEST-KEYS-0700.csv','link-0700-keys-corrected.csv','98536da814d0f1ccf0c38bdf181ebce9432544ac')

// Source assertions: one complete job may be made without dispatch or new
// read, and even a callback may link an existing result instead of writing it.
test('A12: the new done job and complete receipt can refer to a prior result; item-level origin and inputs are available',()=>{
  assert.match(a12,/evidence_sha256 text,\s*input_sha256 text not null[\s\S]*?reused_from_job uuid/)
  assert.match(a12,/pi\.input_sha256 = it\.input_sha and pi\.evidence_sha256 = it\.content_hash/)
  assert.match(a12,/r\.evidence_sha256 = it\.content_hash and r\.reader_build = v_build/)
  assert.match(a12,/r\.recorded_at >= now\(\) - v_days \* interval '1 day'/)
  assert.match(a12,/if v_pass = 1 then  -- PR-A A12: only fresh items are sent to the reader/)
  assert.match(a12,/v_n, v_n, 0, v_n,\s*'done', 'ondemand-submit'/)
  assert.match(a12,/'prior_version', 'reused', 'ok', 'result'/)
  assert.match(a12,/nullif\(v_inputs->\(d\.x::text\)->>'prior_job', ''\)::uuid/)
})
test('s1618: callback reuse, new and missing receipts are different; result keys identify materialised producer',()=>{
  assert.match(fence,/another job stored this identical read/)
  assert.match(fence,/v_label, 'new', coalesce\(x->>'status', 'failed'\), v_fenced/)
  assert.match(fence,/v_label, 'reused', coalesce\(x->>'status', 'failed'\), v_fenced/)
  assert.match(fence,/receipt in \('result', 'missing'\)/)
  assert.match(jobs,/job_id uuid not null references pipeline\.reader_jobs\(id\)/)
  assert.match(jobs,/primary key \(evidence_id, route, reader_version\)/)
})
test('s1928: covered qualification samples use item/result join and manifest, not new physical execution',()=>{
  assert.match(carry,/i1\.job_id, r1\.recorded_at/)
  assert.match(carry,/r1\.reader_version = i1\.result_reader_version/)
  assert.match(carry,/mf\.job_id = i1\.job_id/)
  assert.match(carry,/r1\.evidence_sha256 is not distinct from q0\.evidence_sha256/)
  assert.match(carry,/r1\.status = 'ok' and r1\.reader_build = v_build/)
  assert.match(carry,/v_same < v_n/)
  // No inference that the qualified version is the active writer, nor that
  // its sample was freshly read, nor that a canonical field was admitted.
})
test('pending slot 1: declaration deliberately retains D74 judgement key, not a fresh result receipt',()=>{
  const d=declaration.slice(declaration.indexOf('do $declare$'))
  assert.match(d,/where fn not in \(/)
  assert.match(d,/d74_job_mapping_active_v1\(p_provider uuid, p_job uuid, p_module text\)/)
  assert.match(d,/d74_build_declare_v1\('[^']*key kept', false\)/)
  assert.match(d,/if exists \(select from security\.d74_build_drift_v1\(\)\)/)
  assert.doesNotMatch(d,/d74_official_link_recheck|reader_job_results|reader_item_inputs/)
})
test('owner corrected the single key file, five A3 tags and three A1+A3 overlaps; agreed receipt origin can refine A4, not add another request',()=>{
  // First four columns do not contain quoted commas; reason may, so stop
  // at fourth separator. Source is pinned, no generic CSV scorer implied.
  const rows=keyText.trimEnd().split(/\r?\n/).slice(1).map(x=>x.split(',',4))
  assert.equal(rows.length,870)
  assert.equal(new Set(rows.map(r=>r[0])).size,870)
  const tag=(r,t)=>r[3].split(/\s+/).includes(t)
  assert.equal(rows.filter(r=>tag(r,'A1')).length,20)
  assert.deepEqual(rows.filter(r=>tag(r,'A3')).map(r=>r[1]).sort(),['019986G','107739A','117250K','117253G','119012H'])
  assert.equal(rows.filter(r=>tag(r,'A3')&&tag(r,'A1')).length,3)
  assert.match(request,/all link receipts since 09:26 on 15 Dec \(1,312\)/)
  assert.match(request,/reused prior output is marked as \*\*reuse\*\*/)
})

// Synthetic, strictly read-only classification oracle. Not a claim that the
// live exporter supports these fields or that A12 is the latest live body.
// It closes a gap in the 01:08 oracle: late wrapper timestamps can be later
// than a link receipt even when the actual read predates it.
const binding={receipt:'R1',course:'C1',provider:'P1',row:'L1',evidence:'E1',hash:'H1',at:20,field:'fees',year:2027,module:'M1'}
const manifest={job:'J1',provider:'P1',evidence:'E1',field:'fees',year:2027,module:'M1',input:'I1',build:'B1'}
const fresh={course:'C1',provider:'P1',evidence:'E1',hash:'H1',route:'fields_v1',field:'fees',year:2027,
  job:'J1',manifest:'J1',input:'I1',outcome:'new',reusedFrom:null,status:'ok',receipt:'result',fenced:true,version:'V1',
  originJob:'J1',originVersion:'V1',originEvidence:'E1',originHash:'H1',originInput:'I1',originBuild:'B1',originStatus:'ok',
  jobStart:21,jobFinish:24,originStart:21,originRecorded:23}
function classify(b,i,m){
  if(!i||!m) return 'UNKNOWN_ORIGIN'
  if(i.course!==b.course||i.provider!==b.provider||i.evidence!==b.evidence||i.hash!==b.hash||i.field!==b.field||i.year!==b.year) return 'WRONG_SUBJECT'
  if(i.job!==m.job||i.manifest!==m.job||m.provider!==b.provider||m.evidence!==b.evidence||m.field!==b.field||m.year!==b.year||m.module!==b.module||!m.input||i.input!==m.input) return 'MANIFEST_OR_MODULE_HOLD'
  if(i.route!=='fields_v1'||i.status!=='ok'||i.receipt!=='result'||i.fenced!==true) return 'RESULT_NOT_PROVED'
  if(!i.originJob||!i.originVersion||!i.originInput||!i.originBuild||!Object.hasOwn(i,'reusedFrom')||(i.reusedFrom!==null&&(typeof i.reusedFrom!=='string'||!i.reusedFrom))) return 'UNKNOWN_ORIGIN'
  if(i.originVersion!==i.version||i.originEvidence!==i.evidence||i.originHash!==i.hash||i.originInput!==i.input||i.originBuild!==m.build||i.originStatus!=='ok') return 'ORIGIN_INPUT_HOLD'
  if(![b.at,i.jobStart,i.jobFinish,i.originStart,i.originRecorded].every(Number.isFinite)||i.originStart>i.originRecorded||i.jobStart>i.jobFinish||i.originRecorded>i.jobFinish) return 'TIME_HOLD'
  if(i.outcome==='reused'){
    if(i.reusedFrom) return i.originJob===i.job||i.reusedFrom===i.job?'ORIGIN_CONTRADICTION':'SUBMIT_REUSE_NOT_FRESH'
    return i.originJob===i.job?'ORIGIN_CONTRADICTION':'RESULT_LINKED_NO_SUBMIT_ORIGIN_NOT_NEW_RESULT'
  }
  if(i.outcome!=='new'||i.reusedFrom!==null||i.job!==i.originJob) return 'ORIGIN_CONTRADICTION'
  if(i.originStart!==i.jobStart||i.originRecorded<i.jobStart) return 'TIME_HOLD'
  if(i.originStart<b.at) return 'EARLIER_OR_INFLIGHT_RESULT_NOT_FRESH'
  return 'FRESH_MATERIALISED_FIELDS_RESULT_NOT_ADMISSION'
}
test('fresh materialised origin vs later A12 wrapper: same current bytes, mapping and successful receipt do not establish a fresh read',()=>{
  assert.equal(classify(binding,fresh,manifest),'FRESH_MATERIALISED_FIELDS_RESULT_NOT_ADMISSION')
  const wrapper={...fresh,job:'J2',manifest:'J2',jobStart:25,jobFinish:25,outcome:'reused',reusedFrom:'J0',originJob:'J0',originStart:10,originRecorded:12}
  assert.equal(classify(binding,wrapper,{...manifest,job:'J2'}),'SUBMIT_REUSE_NOT_FRESH')
  assert.equal(classify(binding,{...wrapper,reusedFrom:null},{...manifest,job:'J2'}),'RESULT_LINKED_NO_SUBMIT_ORIGIN_NOT_NEW_RESULT')
  assert.equal(classify(binding,{...wrapper,reusedFrom:undefined},{...manifest,job:'J2'}),'UNKNOWN_ORIGIN')
  assert.equal(classify(binding,{...wrapper,originJob:null},{...manifest,job:'J2'}),'UNKNOWN_ORIGIN')
})
test('successful wrapper may point at reused predecessor which is not materialised origin; do not count either wrapper as a physical new result',()=>{
  const wrapper={...fresh,job:'J3',manifest:'J3',jobStart:33,jobFinish:33,outcome:'reused',reusedFrom:'J2',originJob:'J1',originStart:21,originRecorded:23}
  assert.equal(classify(binding,wrapper,{...manifest,job:'J3'}),'SUBMIT_REUSE_NOT_FRESH')
  assert.equal(classify({...binding,at:30},wrapper,{...manifest,job:'J3'}),'SUBMIT_REUSE_NOT_FRESH')
  assert.equal(classify(binding,{...wrapper,originVersion:'V0'},{...manifest,job:'J3'}),'ORIGIN_INPUT_HOLD')
  assert.equal(classify(binding,{...wrapper,originBuild:'OLD'},{...manifest,job:'J3'}),'ORIGIN_INPUT_HOLD')
})
test('wrong field/active module, unknown input pin, missing item, prior start, failed receipt all remain held',()=>{
  assert.equal(classify(binding,{...fresh,field:'intakes'},manifest),'WRONG_SUBJECT')
  assert.equal(classify(binding,fresh,{...manifest,module:'M0'}),'MANIFEST_OR_MODULE_HOLD')
  assert.equal(classify(binding,{...fresh,originInput:'I0'},manifest),'ORIGIN_INPUT_HOLD')
  assert.equal(classify(binding,{...fresh,receipt:'missing',fenced:null},manifest),'RESULT_NOT_PROVED')
  assert.equal(classify(binding,{...fresh,originStart:10,jobStart:10},manifest),'EARLIER_OR_INFLIGHT_RESULT_NOT_FRESH')
  assert.equal(classify(binding,{...fresh,originRecorded:25},manifest),'TIME_HOLD')
  assert.equal(classify(binding,undefined,manifest),'UNKNOWN_ORIGIN')
})
test('one origin reused by two wrapper receipts and two fields is not four distinct materialised container results',()=>{
  const originKey=i=>[i.originEvidence,i.route,i.originVersion,i.originJob].join('|')
  const same=[fresh,{...fresh,job:'J2',outcome:'reused',reusedFrom:'J1'}, {...fresh,job:'J3',field:'intakes',outcome:'reused',reusedFrom:'J2'}, {...fresh,job:'J4',field:'english',outcome:'reused',reusedFrom:'J1'}]
  assert.equal(new Set(same.map(originKey)).size,1)
  assert.equal(new Set(same.map(i=>[originKey(i),i.field].join('|'))).size,3)
  // Still separate field interpretations / canonical outcomes, no write
  // or admission credit and no aggregate count from this fixture.
})
