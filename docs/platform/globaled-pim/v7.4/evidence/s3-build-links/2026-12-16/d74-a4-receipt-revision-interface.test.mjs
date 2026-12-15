import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import path from 'node:path'

// S3-Build-Links: review-only acceptance interface for the existing S2-Link
// 07:00 export, widened in the 00:13 mailbox entry. No new exporter,
// scorer, queue, SQL, network, capture or live receipt query.
// Synthetic examples below are not actual admissions or live affected counts.
const read=(root,file,fallback,blob)=>{
  const bytes=readFileSync(root?path.join(root,file):new URL(fallback,import.meta.url))
  assert.equal(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex'),blob,'source drift '+file)
  return bytes.toString('utf8')
}
const root=process.env.PILOT_MAIN_ROOT,admin=process.env.ADMIN_MAIN_ROOT
const base='supabase/migrations/'
const reqBase='docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/'
const down=read(root,base+'20261213147500_cf247_s1737_d74_downstream_requests.sql','./source/d74-downstream.sql','e9481bcb17da0254dadf5b18f60d53d2bdd1ee50')
const j=read(root,base+'20261214170000_cf247_pr_j_prove_in_container.sql','./source/d74-pr-j.sql','b62d171910e11c5aa574c93e0515e5c848ead354')
const j2=read(root,base+'20261214190000_cf247_pr_j2_dated_fields_in_container.sql','./source/d74-pr-j2.sql','c37f26745e3b834e23c8b043059f0dc286ac5371')
const request=read(admin,reqBase+'S2-LINK-EXPORT-REQUESTS-FOR-0700.md','./source/link-0700-request.md','1cd0b62191b02a6db1b8c71b8e1fc18fea3db534')
const keysText=read(admin,reqBase+'S2-LINK-EXPORT-REQUEST-KEYS-0700.csv','./source/link-a4-request-keys-870.csv','fafd09460dccddf5f9e372dbecc3594fc4e99e7e')
// Small RFC4180 parser; no dependence on provider punctuation, CRLF, quoted comma.
function csv(s){
  const rows=[];let row=[],v='',q=false
  for(let i=0;i<s.length;i++){
    const c=s[i]
    if(q){if(c==='"'&&s[i+1]==='"'){v+='"';i++}else if(c==='"')q=false;else v+=c}
    else if(c==='"')q=true
    else if(c===','){row.push(v);v=''}
    else if(c==='\n'){row.push(v.replace(/\r$/,''));rows.push(row);row=[];v=''}
    else v+=c
  }
  assert.equal(q,false)
  if(row.length||v){row.push(v);rows.push(row)}
  const h=rows.shift()
  return rows.map(row=>Object.fromEntries(h.map((x,i)=>[x,row[i]])))
}
const keys=csv(keysText)
const t=(row,tag)=>row.items.split(/\s+/).includes(tag)
test('existing exact 870-course request is unique; A3 heading lists five keys, but only La Trobe two are tagged A3',()=>{
  assert.equal(keys.length,870)
  assert.equal(new Set(keys.map(k=>k.course_uuid)).size,870)
  assert.equal(keys.filter(k=>t(k,'A1')).length,20)
  assert.equal(keys.filter(k=>t(k,'B1')).length,811)
  assert.match(request,/CSU 117253G, 117250K, 107739A; La Trobe 019986G and 119012H/)
  const want=['117253G','117250K','107739A','019986G','119012H']
  const tagged=keys.filter(k=>t(k,'A3'))
  assert.deepEqual(tagged.map(k=>k.cricos).sort(),['019986G','119012H'])
  const explicit=keys.filter(k=>want.includes(k.cricos))
  assert.equal(explicit.length,5)
  assert.equal(new Set(explicit.map(k=>k.cricos)).size,5)
  assert.equal(explicit.filter(k=>t(k,'A1')&&!t(k,'A3')).length,3)
  // Owner can use the already listed explicit keys, not create duplicate UUIDs.
  assert.equal(keys.filter(k=>t(k,'A2'))[0].cricos,'054670D')
})

function fun(name){
  const start=down.indexOf('create function security.'+name+'(')
  assert.ok(start>=0,name)
  return down.slice(start,down.indexOf('$fn$;',start))
}
const revision=fun('d74_official_link_revision_v1'),enqueue=fun('d74_enqueue_official_link_recheck_v1'),
  ready=fun('d74_official_link_recheck_ready_v1'),settle=fun('d74_official_link_recheck_settle_v1'),
  fallback=fun('d74_official_link_recheck_identity_v1')
test('source: queued recheck is a prior done fields job, and its settlement may carry an arbitrary reason and no receipt',()=>{
  assert.match(revision,/p_link::text\|\|':'\|\|coalesce\(p_evidence::text,'none'\)/)
  assert.match(enqueue,/j\.state='done' and j\.route='fields_v1'/)
  assert.match(enqueue,/d\.course_id=c\.id or exists/)
  assert.match(ready,/q\.link_revision=security\.d74_official_link_revision_v1\(l\.id,l\.evidence_id\)/)
  assert.match(settle,/q\.link_revision=security\.d74_official_link_revision_v1\(l\.id,l\.evidence_id\)/)
  assert.match(settle,/reason=new\.reason,receipt_id=new\.receipt_id/)
  assert.doesNotMatch(settle,/new\.receipt_id is not null|new\.reason='ADMITTED'|new\.sha256/)
  // A historical row replay can be settled after current link changes and
  // be held/no-op. A completed queue row is not itself a new reader result.
})
test('source: current binding and stored-artifact result hash are separate; exact fallback has extra current-link hash condition',()=>{
  assert.match(fallback,/e\.id=l\.evidence_id and e\.source_url=p_url and e\.content_hash=p_sha/)
  for(const sql of [j,j2]){
    assert.match(sql,/security\.d74_same_course_page_v1\(p_provider, l\.url, e\.source_url\)/)
    assert.match(sql,/select course_id from printed_code union all/)
    assert.match(sql,/where not exists \(select from printed_code\)/)
    assert.match(sql,/evidence_sha256 is distinct from [a-z]\.content_hash/)
  }
  // In the ordinary printed-code path, these observed predicates alone
  // do not require the stored read's artifact ID to equal the current link
  // artifact. Other proof/active-module/owner guards may still refuse.
})
const rev=(l)=>l.id+':'+l.evidence
const qkey=(l)=>['job','fees','2027','old-evidence','row1',rev(l)].join('|')
test('source: A to B to exact A repeats the link revision, not a monotonic receipt generation',()=>{
  assert.match(enqueue,/prior\.link_revision/)
  assert.match(enqueue,/security\.d74_official_link_revision_v1\(l\.id,l\.evidence_id\)/)
  const a={id:'link-1',url:'https://example.invalid/c',evidence:'A'},b={...a,evidence:'B'}
  assert.notEqual(qkey(a),qkey(b))
  const seen=new Set([qkey(a),qkey(b)])
  assert.equal(seen.has(qkey({...a})),true)
  assert.equal(rev({...a,url:'https://example.invalid/other'}),rev(a))
  // Existing dedupe may be desirable on unchanged bytes; this is not
  // authority for a new attempt field. Confirm if reuse is still valid
  // against current mapping, proof and canonical field lineage.
})

// Receipt-interface oracle only, not an implementation or scorer. A reader
// result must have exact subject, link evidence and source hash, version
// identity as accepted by current owner policy, a matching manifest, and a
// known temporal relation. Existing unchanged evidence may qualify for
// reuse, but must be labelled separately, not a fresh read.
const inspect=(binding,read)=>{
  if(!binding||!read) return 'UNKNOWN'
  if(read.course!==binding.course||read.provider!==binding.provider||
    read.url!==binding.url||read.evidence!==binding.evidence||read.hash!==binding.hash) return 'WRONG_REVISION'
  if(!read.job||!read.manifest||!read.fenced||read.status!=='ok'||read.route!=='fields_v1') return 'NOT_VERIFIED_FIELDS_RESULT'
  if(read.mapping===undefined||binding.mapping===undefined||read.mapping!==binding.mapping) return 'MAPPING_NOT_PROVEN'
  if(read.started===undefined||read.finished===undefined||binding.at===undefined) return 'TIME_UNKNOWN'
  if(read.started<binding.at) return 'EXACT_PRIOR_READ_REUSE_REVIEW'
  if(read.finished<read.started) return 'TIME_UNKNOWN'
  return 'FRESH_EXACT_FIELDS_RESULT_NOT_ADMISSION'
}
const bind={course:'C',provider:'P',link:'L1',url:'https://example.invalid/c',evidence:'E2',hash:'H2',mapping:'M2',at:20}
const valid={course:'C',provider:'P',url:bind.url,evidence:'E2',hash:'H2',mapping:'M2',job:'J2',manifest:'MF2',
  route:'fields_v1',status:'ok',fenced:true,started:21,finished:23}
test('same-address receipt with new evidence needs exact new revision, not a yes/no recheck flag',()=>{
  assert.equal(inspect(bind,{...valid,evidence:'E1',hash:'H1'}),'WRONG_REVISION')
  assert.equal(inspect(bind,{...valid,evidence:'E1'}),'WRONG_REVISION')
  assert.equal(inspect(bind,{...valid,route:'page_text_v1'}),'NOT_VERIFIED_FIELDS_RESULT')
  assert.equal(inspect(bind,{...valid,mapping:'M1'}),'MAPPING_NOT_PROVEN')
  assert.equal(inspect(bind,valid),'FRESH_EXACT_FIELDS_RESULT_NOT_ADMISSION')
})
test('a late callback from an older job, exact prior bytes, or missing timestamps cannot be labelled a fresh read',()=>{
  assert.equal(inspect(bind,{...valid,started:10,finished:25}),'EXACT_PRIOR_READ_REUSE_REVIEW')
  assert.equal(inspect(bind,{...valid,started:undefined}),'TIME_UNKNOWN')
  assert.equal(inspect(bind,{...valid,manifest:undefined}),'NOT_VERIFIED_FIELDS_RESULT')
  assert.equal(inspect(bind,undefined),'UNKNOWN')
})
test('two successive rebinds and separate official link IDs cannot inherit a course-level fresh-read flag',()=>{
  const b2={...bind,evidence:'E3',hash:'H3',at:30}
  assert.equal(inspect(bind,valid),'FRESH_EXACT_FIELDS_RESULT_NOT_ADMISSION')
  assert.equal(inspect(b2,valid),'WRONG_REVISION')
  assert.equal(inspect({...bind,link:'L2',url:'https://example.invalid/other'},valid),'WRONG_REVISION')
  assert.equal(inspect(bind,{...valid,provider:'OTHER'}),'WRONG_REVISION')
  // Each link receipt must resolve against the current active official link
  // row and exact field input. Receipt cardinality is not coverage.
})
test('field dependencies: no automatic fresh-read demand on unrelated university-policy or manually protected fields',()=>{
  const affected=(field,previous)=>{
    if(field.locked) return 'PRESERVE_LOCK'
    if(!field.lineage) return 'LINEAGE_UNKNOWN'
    if(field.lineage.kind==='university_policy') return 'INDEPENDENT_SOURCE'
    if(field.lineage.kind==='course_page'&&field.lineage.evidence===previous) return 'OLD_BOUND_COPY_REVIEW'
    return 'UNRELATED_OR_UNKNOWN_SOURCE'
  }
  const fields=[
    {field:'fees',lineage:{kind:'course_page',evidence:'E1'}},
    {field:'intakes',locked:true,lineage:{kind:'course_page',evidence:'E1'}},
    {field:'english',lineage:{kind:'university_policy',evidence:'EP'}},
    {field:'academic_entry'},
  ]
  assert.deepEqual(fields.map(f=>affected(f,'E1')),['OLD_BOUND_COPY_REVIEW','PRESERVE_LOCK','INDEPENDENT_SOURCE','LINEAGE_UNKNOWN'])
  // No re-admission or deletion: owner must verify both consumers and exact
  // field retention. "Affected" only means review dependency.
})
