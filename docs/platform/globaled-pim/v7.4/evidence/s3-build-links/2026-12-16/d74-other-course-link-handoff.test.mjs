import {test} from 'node:test'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import path from 'node:path'

// S3-Build-Links: offline interface to S2-Link/S1-Build, not a writer change.
// S1 #2949: 511 other_course / NO_STRUCTURED_INTAKE_ROWS; exact-URL sample
// of 60 = 44 shared, 4 reported rebound, 5 unlinked, 7 key-course only.
// The 60 actual keys, effective equivalence, proof source and link revisions
// were not supplied here. All example identities and URLs are synthetic.
// No SQL execution, invalidation, requeue, new reader job or production action.
const root=process.env.PILOT_MAIN_ROOT
const read=(name,local,blob)=>{
  const bytes=readFileSync(root?path.join(root,'supabase/migrations',name):new URL('./source/'+local,import.meta.url))
  assert.equal(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex'),blob)
  return bytes.toString('utf8')
}
const s1956=read('20261217150000_cf247_s1956_engine_admission_single_queue_rc1.sql','s1956-single-queue.sql','380ec33824e4db6bacbdb6532b6b0cecc6326a58')
const s1957=read('20261217160000_cf247_s1957_engine_admission_completion.sql','s1957-admission-completion.sql','2553ce60d1dbdc6ae46767bbe5eba977bf2faddf')
const slot1=read('20261217170300_cf247_s1959_v74_reader_admission_alignment.sql','s1959-slot1-current-main.sql','82ccd60a072dae96900bf24e49771305a79d3164')
const j2=read('20261214190000_cf247_pr_j2_dated_fields_in_container.sql','d74-pr-j2-current-main.sql','c37f26745e3b834e23c8b043059f0dc286ac5371')
const equivalentSource=read('20261214090100_cf247_reader_fix_course_data_address.sql','d74-same-course-page-v2.sql','f3d4c18c991b9a2544223b08af5a73f4eda6e026')
const cut=(s,a,b)=>{const i=s.indexOf(a);assert.ok(i>=0,a);const j=s.indexOf(b,i+a.length);assert.ok(j>i,b);return s.slice(i,j)}
const settle=cut(s1956,'create or replace function security.admit_no_decision_settle_v1','revoke all on function security.admit_no_decision_settle_v1')
const actualRows=cut(s1957,'create or replace function security.admit_intake_writer_rows_v1','create or replace function security.admit_key_missing_v1')
const identity=cut(j2,'create or replace function security.d74_candidate_rows_pages_v1','revoke all on function security.d74_candidate_rows_pages_v1')
const eq=cut(equivalentSource,'create or replace function security.d74_same_course_page_v2','revoke all on function security.d74_same_course_page_v2')

const K={course:'course-A',provider:'provider-P',evidence:'stored-E',hash:'a'.repeat(64),
  job:'field-job-1',ordinal:4,year:2027,field:'intakes',url:'https://uni.example.invalid/course/a'}
const B={...K,course:'course-B'}
const proofRow=(key,reason=null)=>({...key,reason})
// Existing settle CASE after successful writer pass, ignoring prior judgement,
// timeout and error branches. s1957 changes proof source not this match key.
const nowRow=(key,rows)=>{
  const slice=rows.filter(r=>r.evidence===key.evidence&&r.ordinal===key.ordinal)
  if(!slice.length)return 'absent'
  if(slice.length>1)return 'ambiguous'
  if(key.course&&slice[0].course!==key.course)return 'other_course'
  return slice[0].reason??'eligible'
}
const settlement=(reason,offers=1,cap=3)=>
  ['eligible','unmeasured'].includes(reason)&&offers<cap?'NO_WRITER_DECISION_RETRY':
  ['eligible','unmeasured'].includes(reason)?'NO_WRITER_DECISION_AFTER_RETRIES':
  reason==='absent'?'NO_WRITER_ROW':'NO_WRITER_DECISION'

// Only demonstrate selected equivalences present in v2 source (not a full SQL
// implementation). Real equivalence must be returned by the owner under
// effective mapping and proof-source pins; it gives no admission authority.
const equ=(link,source,{query=[],ignoreYear=false,dataPath=false}={})=>{
  if(link===source)return true
  const a=new URL(link),b=new URL(source)
  const host=u=>u.hostname.toLowerCase().replace(/^www\./,'')
  const trim=u=>u.pathname.toLowerCase().replace(/\/+$/,'')
  const canon=u=>ignoreYear?trim(u).replace(/\/20[0-9]{2}$/,''):trim(u)
  const pairs=(u,remove)=>u.search.slice(1).toLowerCase().split('&').filter(x=>x&&!remove.includes(x)).sort().join('&')
  if(host(a)!==host(b))return false
  if(canon(a)===canon(b)&&pairs(a,[])===pairs(b,query))return true
  if(dataPath&&host(b)==='uni.example.invalid'){
    // Exactly one synthetic declared template: /data/{year}/intl/{slug}
    const slug=canon(a).split('/').pop()
    return /^\/data\/20[0-9]{2}\/intl\/[^/]+$/.test(trim(b))&&trim(b).split('/').pop()===slug
  }
  return false
}
const link=(course,url=K.url,more={})=>({course,url,provider:K.provider,active:true,
  equivalent:true,linkId:'link-'+course,evidence:K.evidence,hash:K.hash,...more})
const current={key:K,courseChecked:true,sourceKnown:true,proofSource:'candidates',proof:proofRow(B),
  proofPinsMatch:true,linkInventoryComplete:true,protectionsClear:true,
  linkEquivalenceKnown:true,ownerHistoryKnown:true,priorTargetBinding:true,
  links:[link(K.course),link(B.course)]}
// Reporting oracle; outputs indicate which owner needs to review, never mutate.
// A missing exact URL or a different-course proof alone cannot retire a link,
// infer a rebind, or repoint an old queue key. Preserve all held keys/history.
const route=x=>{
  if(!x.courseChecked||!x.sourceKnown||!x.proofPinsMatch||!x.proof||
     x.proof.course==null||!['candidates','mixed','checkpoint','db'].includes(x.proofSource)||
     !['provider','evidence','hash','job','ordinal','year','field','url'].every(k=>x.proof[k]===x.key[k]))return 'HOLD_PROOF_SOURCE_OR_IDENTITY'
  if(!x.linkInventoryComplete||!x.linkEquivalenceKnown||!Array.isArray(x.links)||
     x.links.some(l=>l.active&&l.provider===x.key.provider&&typeof l.equivalent!=='boolean'))return 'HOLD_LINK_EQUIVALENCE_UNKNOWN'
  if(!x.protectionsClear)return 'HOLD_PROTECTION'
  const candidates=x.links.filter(l=>l.active&&l.provider===x.key.provider&&l.equivalent===true)
  const target=candidates.some(l=>l.course===x.key.course)
  const other=candidates.some(l=>l.course!==x.key.course)
  if(target&&other)return 'SHARED_PAGE_WRITER_DESIGN_HOLD'
  if(target)return x.proof.course===x.key.course?'SAME_COURSE_REVIEW_NO_GAIN':'TARGET_BOUND_WRITER_IDENTITY_HOLD'
  if(!x.ownerHistoryKnown)return 'BINDING_HISTORY_UNKNOWN_HOLD'
  if(x.priorTargetBinding===true)return 'STALE_BINDING_OWNER_REVIEW_INVALIDATE_NOT_RETRY'
  return other?'OTHER_COURSE_BINDING_OWNER_REVIEW':'NO_EQUIVALENT_BINDING_OWNER_REVIEW'
}

test('reported sample arithmetic only: categories partition 60, full 511 split not known',()=>{
  assert.equal(44+4+5+7,60)
  assert.equal(511-60,451)
  // Do not project category percentages/counts to the unsampled keys.
})
test('source: s1957 current writer proof route, not always direct DB proof',()=>{
  assert.match(settle,/from security\.d74_intake_proofs_v1\(p_provider, p_job, p_year\) p/)
  assert.match(s1957,/from security\.admit_intake_writer_rows_v1\(p_provider, p_job, p_year\) p  -- s1957/)
  for(const fn of ['d74_intake_proofs_from_candidates_v1','d74_container_pages_v1','d74_proof_rows_intakes_v1','d74_intake_proofs_v1'])assert.ok(actualRows.includes(fn))
  assert.match(actualRows,/where v\.evidence_id = any \(cp\)/)
  assert.match(actualRows,/where not \(v\.evidence_id = any \(cp\)\)/)
  assert.doesNotMatch(slot1,/admit_no_decision_settle_v1|admit_intake_writer_rows_v1/)
})
test('source: existing course is not reassigned by queue course resolution; terminal other_course not retry',()=>{
  assert.match(s1956,/i\.course_id is null and not i\.course_checked/)
  assert.match(settle,/when cur\.n > 1 then 'ambiguous'/)
  assert.match(settle,/when i\.course_id is not null and cur\.c is distinct from i\.course_id then 'other_course'/)
  assert.match(settle,/where \(x->>'e'\)::uuid = i\.evidence_id and \(x->>'n'\)::bigint = i\.ordinal/)
  assert.equal(settlement(nowRow(K,[proofRow(B)])),'NO_WRITER_DECISION')
  assert.equal(settlement(nowRow(K,[])),'NO_WRITER_ROW')
  assert.equal(settlement(nowRow(K,[proofRow(K)])),'NO_WRITER_DECISION_RETRY')
  const wave=cut(slot1,'-- s1959 E: a key held NO_WRITER_ROW','select v_woken')
  assert.match(wave,/i\.reason = 'NO_WRITER_ROW'/)
  assert.doesNotMatch(wave,/NO_WRITER_DECISION/)
})
test('counterexample for prospective writer fan-out: two courses with same evidence/ordinal become ambiguous in existing settlement',()=>{
  const rows=[proofRow(K),proofRow(B)]
  assert.equal(nowRow(K,rows),'ambiguous')
  assert.equal(nowRow(B,rows),'ambiguous')
  assert.equal(settlement(nowRow(K,rows)),'NO_WRITER_DECISION')
  // Even two occurrences of the same course are ambiguous; deduplicating
  // distinct course IDs or changing the key requires writer-owner design.
  assert.equal(nowRow(K,[proofRow(K),proofRow(K)]),'ambiguous')
  assert.equal(nowRow(K,[proofRow(K),proofRow({...B,ordinal:5})]),'eligible')
})
test('source: candidate link binding is own-host/equivalent, unique course identity precedes binding',()=>{
  assert.match(identity,/identity\.course_id/)
  assert.match(identity,/l\.course_id = identity\.course_id/)
  assert.match(identity,/l\.status = 'active'/)
  assert.match(identity,/security\.d74_same_course_page_v1\(p_provider, l\.url, e\.source_url\)/)
  assert.match(identity,/having count\(distinct course_id\) = 1/)
  assert.match(eq,/security\.provider_page_host_v1\(p_provider, p_source\) = 'own'/)
  assert.match(eq,/yr\.y = 'ignored'/)
  assert.match(eq,/views\.t = 'data_path'/)
  assert.match(eq,/page_view_data_path_rx_v1/)
  assert.match(equivalentSource,/create or replace function security\.d74_same_course_page_v1[\s\S]*?select security\.d74_same_course_page_v2\(p_provider, p_link, p_source\)/)
})
test('exact URL diagnostic false negatives: query view, year path, data address; wrong host/slug stay negative',()=>{
  const A=K.url
  const query=A+'?audience=intl',edition=A+'/2027',data='https://uni.example.invalid/data/2027/intl/a'
  assert.notEqual(A,query)
  assert.equal(equ(A,query,{query:['audience=intl']}),true)
  assert.equal(equ(A,query),false)
  assert.equal(equ(A,edition,{ignoreYear:true}),true)
  assert.equal(equ(A,edition),false)
  assert.equal(equ(A,data,{dataPath:true}),true)
  assert.equal(equ(A,data),false)
  assert.equal(equ(A,'https://other.example.invalid/data/2027/intl/a',{dataPath:true}),false)
  assert.equal(equ(A,'https://uni.example.invalid/data/2027/intl/b',{dataPath:true}),false)
})
test('shared page with exact links does not prove the same intake row belongs to both courses',()=>{
  assert.equal(route(current),'SHARED_PAGE_WRITER_DESIGN_HOLD')
  assert.equal(route({...current,proof:proofRow(K)}),'SHARED_PAGE_WRITER_DESIGN_HOLD')
  assert.equal(route({...current,links:[link(K.course)]}),'TARGET_BOUND_WRITER_IDENTITY_HOLD')
})
test('exact-address miss with equivalent target binding remains identity question, not stale-link invalidation',()=>{
  assert.equal(route({...current,links:[link(K.course,K.url+'?audience=intl')]}),'TARGET_BOUND_WRITER_IDENTITY_HOLD')
  assert.equal(route({...current,linkEquivalenceKnown:false,links:[]}),'HOLD_LINK_EQUIVALENCE_UNKNOWN')
})
test('loss of binding needs prior/current identity history; no evidence of history is not a rebind',()=>{
  const x={...current,links:[link(B.course)]}
  assert.equal(route(x),'STALE_BINDING_OWNER_REVIEW_INVALIDATE_NOT_RETRY')
  assert.equal(route({...x,ownerHistoryKnown:false}),'BINDING_HISTORY_UNKNOWN_HOLD')
  assert.equal(route({...x,priorTargetBinding:false}),'OTHER_COURSE_BINDING_OWNER_REVIEW')
  assert.equal(route({...x,priorTargetBinding:false,links:[]}),'NO_EQUIVALENT_BINDING_OWNER_REVIEW')
  assert.equal(route({...x,links:[link(K.course,K.url,{active:false}),link(B.course)]}),'STALE_BINDING_OWNER_REVIEW_INVALIDATE_NOT_RETRY')
})
test('pin mismatch, missing proof source, incomplete link inventory, protected or foreign rows cannot authorise action',()=>{
  for(const d of [{courseChecked:false},{proofPinsMatch:false},{sourceKnown:false},{proofSource:'unknown'},{proofSource:undefined},{proof:proofRow({...B,ordinal:5})},{proof:proofRow({...B,hash:'b'.repeat(64)})},{proof:null}])
    assert.equal(route({...current,...d}),'HOLD_PROOF_SOURCE_OR_IDENTITY')
  assert.equal(route({...current,linkInventoryComplete:false}),'HOLD_LINK_EQUIVALENCE_UNKNOWN')
  assert.equal(route({...current,links:[link(K.course,K.url,{equivalent:undefined})]}),'HOLD_LINK_EQUIVALENCE_UNKNOWN')
  assert.equal(route({...current,protectionsClear:false}),'HOLD_PROTECTION')
  assert.equal(route({...current,links:[link(K.course,K.url,{provider:'foreign'})],priorTargetBinding:false}),'NO_EQUIVALENT_BINDING_OWNER_REVIEW')
  const before=structuredClone(current)
  assert.equal(route(current),route(current))
  assert.deepEqual(current,before)
})
