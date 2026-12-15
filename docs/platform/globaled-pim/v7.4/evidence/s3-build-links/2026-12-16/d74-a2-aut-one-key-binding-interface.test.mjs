import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import path from 'node:path'

// Records-only S3-Build-Links interface rehearsal for S2-Link A2 row 4b.
// PC #2543 HOLD; S2-Link 16 Dec 03:33 AEDT; S1-Build is the named
// integration operator, not this lane. No SQL execution, live call, route
// change or reactivation. The full SHA256 was NOT in the mailbox; fixture
// digest below is explicitly synthetic, not a real content hash.
// Source snapshot: Pilot main 8c01f29b6f4d2e7b5fcbc75a8c1d83712d63f5ec.
const read = (root, file, fallback, blob) => {
  const bytes=readFileSync(root ? path.join(root,file) : new URL(fallback,import.meta.url))
  assert.equal(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex'),blob)
  return bytes.toString('utf8')
}
const writer=read(process.env.PILOT_MAIN_ROOT,
  'supabase/migrations/20261215040000_cf247_v72_unifinder_link_writer.sql',
  './source/v72-link-writer.sql','6e283ce2fa50d0c28b780f10e163f7b45419bcad')
const slot1=read(process.env.PILOT_MAIN_ROOT,
  'supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql',
  './source/s1959-slot1-current-main.sql','82ccd60a072dae96900bf24e49771305a79d3164')
const manifest=read(process.env.ADMIN_MAIN_ROOT,
  'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/S2-LINK-EXPORT-REQUEST-KEYS-0700.csv',
  './source/link-0700-keys-1069.csv','3e8ce6e90bc43d1821d2e570b71247c8a98470dd')
const body=name=>{
  const b=writer.indexOf('CREATE OR REPLACE FUNCTION security.'+name+'(')
  assert.ok(b>=0,name)
  return writer.slice(b,writer.indexOf('$function$;',b))
}
const proof=body('d74_link_proofs_v1'),batch=body('d74_link_batch_v1'),tick=body('d74_links_tick_v1')
const A2={course:'51dbffd5-5c42-4a7f-b149-c62449622ebb',cricos:'054670D',
  evidence:'24872000-013a-4005-b8ad-3ecaf46bb9b9',url:'https://aut.edu.au/course/BMIN20/'}
const FIXTURE_DIGEST='88f4c743'+'0'.repeat(49)+'a764a24'
const FIXTURE_KEY={...A2,sha256:FIXTURE_DIGEST}
const other={...FIXTURE_KEY,course:'00000000-0000-4000-8000-000000000001'}
const newer={...FIXTURE_KEY,evidence:'00000000-0000-4000-8000-000000000002',sha256:'a'.repeat(64)}
const same=(a,b)=>!!a&&!!b&&['course','evidence','url','sha256'].every(k=>a[k]===b[k])
const priorities=['read_page','rebind','no_link','course_url']
// Models just the pre-proof course order and latest-address replacement.
// Neither one is a full D74 execution or a proposed production change.
const pick=(rows,limit)=>[...rows].sort((a,b)=>Number(b.readable)-Number(a.readable)||
  priorities.indexOf(a.kind)-priorities.indexOf(b.kind)||a.course.localeCompare(b.course)).slice(0,limit)
const sameAddressLatest=(rows,url)=>rows.filter(r=>r.url===url&&r.readable).sort((a,b)=>b.seq-a.seq)[0]

// Strict decision interface for this requested one-key operation, independent
// of generic GOLD2 and independently named module configuration saves.
// PASS here only means an evidence pack could go for owner review; it is
// not an executable command, production approval, or release of the HOLD.
const preflight=(p)=>{
  if(!p.postRetirementRegistered||!p.routeConsumed||p.route!=='d74-official-links') return 'HOLD_ROUTE'
  if(!p.exactKeySelector||p.exactKeySelector.providerOnly||!p.exactKeySelector.atomicKeyGuard||
      !same(p.exactKeySelector.key,p.expected)) return 'HOLD_EXACT_KEY_SCOPE'
  if(!p.expected||p.expected.course!==A2.course||p.expected.url!==A2.url||p.expected.evidence!==A2.evidence||
     !/^[a-f0-9]{64}$/.test(p.expected.sha256)||!p.fullDigestVerified||!same(p.d74Proof,p.expected)) return 'HOLD_EXACT_PROOF'
  if(p.d74Proof.reason!=='ROW_VERIFIED'||!['no_link','read_page'].includes(p.d74Proof.kind)||
     p.d74Proof.basis!=='cricos_code'||p.d74Proof.codes?.length!==1||p.d74Proof.codes[0]!==A2.cricos||
     !p.declaredOwnHost||!p.hasTitle) return 'HOLD_IDENTITY'
  if(p.lockClear!==true||p.pauseClear!==true||p.activeCourse!==true||p.activeLinkAbsent!==true||
     p.layer4Clear!==true||p.retirementClear!==true) return 'HOLD_PROTECTION'
  if(p.owner!=='S1-Build'||!p.coordinatorAccepted||!p.programmeControlHoldReleased) return 'HOLD_AUTHORITY'
  return 'OWNER_REVIEW_ONLY'
}
const good={expected:FIXTURE_KEY,route:'d74-official-links',postRetirementRegistered:true,routeConsumed:true,
  exactKeySelector:{providerOnly:false,atomicKeyGuard:true,key:FIXTURE_KEY},
  fullDigestVerified:true,d74Proof:{...FIXTURE_KEY,reason:'ROW_VERIFIED',kind:'no_link',basis:'cricos_code',codes:[A2.cricos]},
  declaredOwnHost:true,hasTitle:true,lockClear:true,pauseClear:true,activeCourse:true,activeLinkAbsent:true,
  layer4Clear:true,retirementClear:true,owner:'S1-Build',coordinatorAccepted:true,programmeControlHoldReleased:true}
// The post-action acceptance interface does not conflate a link with a
// course_url fill, a proof, readback, consumer availability or fresh fields.
const consumerMatch=(a)=>!!a&&a.course===A2.course&&a.url===A2.url
const result=(r)=>{
  if(!same(r.receipt,FIXTURE_KEY)||!['no_link','read_page'].includes(r.receipt.kind)||r.receipt.action!=='official_course_link_insert'||
    r.receipt.state!=='ADMITTED'||!r.receipt.receiptId||!r.receipt.batchId||!r.receipt.linkId) return 'NO_VERIFIED_LINK_GAIN'
  if(!same(r.canonical,FIXTURE_KEY)||r.canonical.linkId!==r.receipt.linkId||r.canonical.status!=='active'||
     r.canonical.receiptId!==r.receipt.receiptId||r.canonical.readback!=='verified') return 'AWAIT_CANONICAL_READBACK'
  if(!consumerMatch(r.website)||!consumerMatch(r.zoho)) return 'LINK_VERIFIED_CONSUMERS_UNPROVED'
  if(!same(r.fields,FIXTURE_KEY)||r.fields.consumed!==true||r.fields.readAt<=r.canonical.readAt||
     !r.fields.readId||r.fields.readId===r.previousReaderId) return 'LINK_VERIFIED_FRESH_FIELDS_UNPROVED'
  return 'LINK_AND_FRESH_FIELDS_VERIFIED_NOT_FIELD_ADMISSION'
}
const accepted={receipt:{...FIXTURE_KEY,kind:'no_link',action:'official_course_link_insert',state:'ADMITTED',
   receiptId:'r1',batchId:'b1',linkId:'l1'},canonical:{...FIXTURE_KEY,linkId:'l1',status:'active',receiptId:'r1',readback:'verified',readAt:10},
   website:{course:A2.course,url:A2.url},zoho:{course:A2.course,url:A2.url},fields:{...FIXTURE_KEY,consumed:true,readId:'new',readAt:11},previousReaderId:'old'}

test('A2 is the single named course in the 1069-key owner request, not an additional proposal',()=>{
  const rows=manifest.trim().split(/\r?\n/).filter(s=>s.startsWith(A2.course+','))
  assert.deepEqual(rows,[A2.course+',054670D,Australian University of Theology,A2,AUT HOLD: route facts'])
})
test('source: the registered tick invokes a provider/year/limit writer, without a course/evidence argument',()=>{
  assert.match(writer,/values \('d74-official-links', 'select security\.d74_links_tick_v1\(\)'/)
  assert.match(tick,/security\.d74_link_batch_v1\(w\.id, v_year, security\.pipeline_num_v1\('d74\.link_rows_per_batch', 100\)::integer\)/)
  assert.match(batch,/d74_link_batch_v1\(p_provider uuid, p_year integer, p_limit integer\)/)
  assert.match(batch,/for item in select \* from security\.d74_link_proofs_v1\(p_provider, p_year, p_limit\) loop/)
  assert.match(proof,/c\.provider_id = p_provider and c\.lifecycle_status = 'active'/)
  assert.match(proof,/order by z\.t desc, z\.k, z\.course_id limit greatest/)
})
test('counterexample: provider limit=1 does not mean A2: earlier work, then tie-break by course',()=>{
  const aut={...FIXTURE_KEY,kind:'no_link',readable:true}
  assert.equal(pick([aut,{...other,kind:'read_page',readable:true}],1)[0].course,other.course)
  assert.equal(pick([aut,{...other,kind:'no_link',readable:true}],1)[0].course,other.course)
  assert.equal(pick([aut,{...other,kind:'read_page',readable:false}],1)[0].course,A2.course)
})
test('counterexample: the proof can choose a newer same-address reading, not the requested evidence bytes',()=>{
  assert.match(proof,/coalesce\(b\.id, w\.evidence_id\) evidence_id/)
  assert.match(proof,/e2\.source_url = e\.source_url and e2\.storage_path is not null/)
  assert.match(proof,/order by e2\.captured_at desc nulls last, e2\.id limit 1/)
  const chosen=sameAddressLatest([{...FIXTURE_KEY,seq:1,readable:true},{...newer,seq:2,readable:true}],A2.url)
  assert.equal(same(chosen,FIXTURE_KEY),false)
  assert.equal(preflight({...good,d74Proof:{...good.d74Proof,...chosen}}),'HOLD_EXACT_PROOF')
})
test('S1959 module save evidence is not the official-link admission route or A2 proof',()=>{
  assert.doesNotMatch(slot1,/d74_link_batch_v1|d74_link_proofs_v1|d74_link_rules_v1/)
  assert.equal(preflight({...good,routeConsumed:false,fieldModuleIsolation:true}),'HOLD_ROUTE')
  assert.equal(preflight({...good,route:'official_link_admit_v1'}),'HOLD_ROUTE')
  assert.equal(preflight({...good,route:'feed_link_admit_v1'}),'HOLD_ROUTE')
  assert.equal(preflight({...good,postRetirementRegistered:false}),'HOLD_ROUTE')
})
test('exact key selection, digest, live proof and identity cannot be inferred from route registration',()=>{
  for(const selector of [undefined,{providerOnly:true,key:FIXTURE_KEY,atomicKeyGuard:true},
    {providerOnly:false,key:FIXTURE_KEY,atomicKeyGuard:false},{providerOnly:false,key:other,atomicKeyGuard:true}])
    assert.equal(preflight({...good,exactKeySelector:selector}),'HOLD_EXACT_KEY_SCOPE')
  assert.equal(preflight({...good,fullDigestVerified:false}),'HOLD_EXACT_PROOF')
  assert.equal(preflight({...good,d74Proof:{...good.d74Proof,sha256:'88f4c743…a764a24'}}),'HOLD_EXACT_PROOF')
  for(const d of [{reason:'PAGE_TEXT_NOT_READ'},{kind:'course_url'},{basis:'exact_title'},{codes:[A2.cricos,'OTHER']},{codes:[]}])
    assert.equal(preflight({...good,d74Proof:{...good.d74Proof,...d}}),'HOLD_IDENTITY')
  assert.equal(preflight({...good,declaredOwnHost:false}),'HOLD_IDENTITY')
  assert.equal(preflight({...good,hasTitle:false}),'HOLD_IDENTITY')
})
test('each lock, pause, lifecycle, link, L4 and retirement gate fails closed; owner release remains separate',()=>{
  for(const k of ['lockClear','pauseClear','activeCourse','activeLinkAbsent','layer4Clear','retirementClear']) {
    assert.equal(preflight({...good,[k]:false}),'HOLD_PROTECTION')
    assert.equal(preflight({...good,[k]:undefined}),'HOLD_PROTECTION')
  }
  for(const d of [{owner:'S3-Build-Links'},{coordinatorAccepted:false},{programmeControlHoldReleased:false}])
    assert.equal(preflight({...good,...d}),'HOLD_AUTHORITY')
  assert.equal(preflight(good),'OWNER_REVIEW_ONLY')
  assert.equal(preflight({...good,d74Proof:{...good.d74Proof,kind:'read_page'}}),'OWNER_REVIEW_ONLY')
})
test('source: insertion, admitted disposition, readback and field-only fallback are distinct',()=>{
  assert.match(batch,/'official_course_link_insert'/)
  assert.match(batch,/on conflict \(course_id, link_type, url\) do nothing/)
  assert.match(batch,/v_disp := 'LINK_HELD'/)
  assert.match(batch,/case item\.kind when 'course_url' then 3 when 'rebind' then 4 else 1 end/)
  assert.match(batch,/then 'awaiting_readback' else 'done' end/)
  assert.match(batch,/'BOUND_COPY_NOT_MOVED'/)
  assert.match(batch,/security\.gdam_publish_v1/)
  assert.doesNotMatch(batch,/d74_(fee|intake|entry)_batch_v1\(/)
})
test('proof, duplicate, held, course_url-only or wrong key receipt is not a verified new link',()=>{
  for(const receipt of [undefined,{...accepted.receipt,kind:'course_url'},{...accepted.receipt,state:'LINK_HELD'},
    {...accepted.receipt,action:'official_course_link_rebind'},{...accepted.receipt,...other},{...accepted.receipt,receiptId:null}])
    assert.equal(result({...accepted,receipt}),'NO_VERIFIED_LINK_GAIN')
  assert.equal(result({...accepted,canonical:{...accepted.canonical,readback:'awaiting_readback'}}),'AWAIT_CANONICAL_READBACK')
})
test('canonical gain, consumers and a fresh fields read require separate, matching evidence',()=>{
  assert.equal(result({...accepted,zoho:other}),'LINK_VERIFIED_CONSUMERS_UNPROVED')
  for(const fields of [undefined,{...accepted.fields,...newer},{...accepted.fields,readAt:10},
    {...accepted.fields,consumed:false},{...accepted.fields,readId:'old'}])
    assert.equal(result({...accepted,fields}),'LINK_VERIFIED_FRESH_FIELDS_UNPROVED')
  assert.equal(result(accepted),'LINK_AND_FRESH_FIELDS_VERIFIED_NOT_FIELD_ADMISSION')
  assert.equal(result({...accepted,receipt:{...accepted.receipt,kind:'read_page'}}),'LINK_AND_FRESH_FIELDS_VERIFIED_NOT_FIELD_ADMISSION')
})
