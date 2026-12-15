import { test } from 'node:test'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import path from 'node:path'

// S3-Build-Links / PC-V74-PARALLEL-01: source-anchored interface rehearsal.
// Read-only snapshots at Pilot main c0267ba15, slot 1 183a7af81 and
// Admin main 8ca7fa6b (S2-Link's existing scorer). No SQL, network,
// real course, new recipe, change to existing code or proposed runtime policy.
// The narrow T03 proposal contract is NOT automatically the GOLD2 writer policy.
const read = (root, file, fallback, blob) => {
  const bytes = readFileSync(root ? path.join(root, file) : new URL(fallback, import.meta.url))
  const actual = createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex')
  assert.equal(actual, blob, 'pinned repository blob drift: '+file)
  return bytes.toString('utf8')
}
const writer = read(process.env.PILOT_MAIN_ROOT,
  'supabase/migrations/20261215040000_cf247_v72_unifinder_link_writer.sql',
  './source/v72-link-writer.sql','6e283ce2fa50d0c28b780f10e163f7b45419bcad')
const slot1 = read(process.env.PILOT_SLOT1_ROOT,
  'supabase/migrations/20261217170300_cf247_s1959_v74_reader_admission_alignment.sql',
  './source/s1959-slot1-183a7af81.sql','8aafc416eaca28e9ed3d9dd7b6fb404de29a5dff')
const scorer = read(process.env.ADMIN_MAIN_ROOT,
  'docs/platform/globaled-pim/v7.2/coord-s1/2026-12-15/s2-link/score_rebind.py',
  './source/score_rebind.py','d157a107e24e79f5d7f994ad5baa8097e56df182')
const body = name => {
  const begin=writer.indexOf('CREATE OR REPLACE FUNCTION security.'+name+'(')
  assert.ok(begin>=0, name)
  return writer.slice(begin,writer.indexOf('$function$;',begin))
}
const rules=body('d74_link_rules_v1'), refusal=body('d74_link_page_refusal_v1'),
  proof=body('d74_link_proofs_v1'), batch=body('d74_link_batch_v1'),tick=body('d74_links_tick_v1')

// Model only the direct view-list union and the query test, not regex evaluation
// or other reader-rule resolvers. A separately declared explicit rule is a control.
const sourceViews=(versions,ptrs,provider)=>new Set(versions.filter(v=>
  v.provider===provider && v.type==='query' && v.query &&
  (['active','qualified'].includes(v.state)||ptrs.some(p=>p.provider===provider&&p.version===v.version))
).map(v=>v.query.toLowerCase()))
const pointerViews=(versions,ptrs,provider)=>new Set(versions.filter(v=>
  v.provider===provider && v.type==='query' && v.query &&
  ptrs.some(p=>p.provider===provider&&p.version===v.version)
).map(v=>v.query.toLowerCase()))
const queryAllowed=(q,views,independent={})=>!q||!!independent.pref||
  !!independent.urlPattern||!!independent.linkView||views.has(q.toLowerCase())
const versions=[
  {provider:'p',version:1,state:'active',type:'query',query:'view=permitted'},
  {provider:'p',version:2,state:'qualified',type:'query',query:'view=trial'},
  {provider:'p',version:3,state:'active',type:'query',query:'view=old'},
  {provider:'p',version:4,state:'draft',type:'query',query:'view=draft'},
  {provider:'other',version:1,state:'qualified',type:'query',query:'view=foreign'}
]
const ptrs=[{provider:'p',module:'fees',version:1}]

test('source: official-link query-view list has a direct qualified/active-state union outside slot 1 dispatch edit',()=>{
  assert.match(rules,/from pipeline\.uni_adapter_mapping_versions v/)
  assert.match(rules,/v\.state in \('active', 'qualified'\)/)
  assert.match(rules,/or exists \(select 1 from pipeline\.mapping_module_state s where s\.provider_id = v\.provider_id and s\.active_version = v\.version\)/)
  assert.match(refusal,/p_rules->'views'/)
  assert.match(slot1,/and exists \(select 1 from pipeline\.mapping_module_state s where s\.provider_id = m\.provider_id and s\.active_version = m\.version\)  -- s1959: active only/)
  assert.match(slot1,/public\.svc_ondemand_submit_v1/)
  assert.doesNotMatch(slot1,/d74_link_rules_v1|d74_link_page_refusal_v1|d74_link_proofs_v1|d74_link_batch_v1/)
})

test('counterexample: qualified-only and stale active-state version allow a query despite active-pointer isolation',()=>{
  const current=sourceViews(versions,ptrs,'p'), pointer=pointerViews(versions,ptrs,'p')
  assert.deepEqual([...current],['view=permitted','view=trial','view=old'])
  assert.deepEqual([...pointer],['view=permitted'])
  for (const q of ['view=trial','view=old']) {
    assert.equal(queryAllowed(q,current),true)
    assert.equal(queryAllowed(q,pointer),false)
  }
  for (const q of ['view=draft','view=foreign']) assert.equal(queryAllowed(q,current),false)
  assert.equal(queryAllowed('VIEW=PERMITTED',pointer),true)
})

test('query guard must preserve independently declared routes; multiple active field pointers need an owner decision',()=>{
  assert.match(refusal,/and not v_pref_hit/)
  assert.match(refusal,/p_rules->'query'/)
  assert.match(refusal,/course_link_international_view_v1/)
  const pointer=pointerViews(versions,ptrs,'p')
  for (const independent of [{pref:true},{urlPattern:true},{linkView:true}]) {
    assert.equal(queryAllowed('view=trial',pointer,independent),true)
  }
  assert.equal(queryAllowed('',pointer),true)
  const split=[...ptrs,{provider:'p',module:'intakes',version:2}]
  assert.deepEqual([...pointerViews(versions,split,'p')],['view=permitted','view=trial'])
  // A one-pointer rule is not sufficient to choose the shared official-link view.
  // Do not prescribe a precedence among modules; retain explicit owner policy.
})

// Abstraction of CRICOS/unique-title clauses only; all other page/proof checks
// are assumed clean. Unknown code is absent from the provider's active-code map,
// NOT the same thing as known foreign/shared code.
const basis=({codes,courseCodes=['OWN'],known={OWN:'course',SIB:'sibling',AMB:null},
  exactTitle=false,partialTitle=false,adapter=false,max=3})=>{
  if (new Set(codes).size>max) return 'LINK_NOT_COURSE_PAGE'
  const foreign=codes.some(c=>Object.hasOwn(known,c)&&known[c]!=='course')
  if (foreign) return 'IDENTITY_UNPROVED'
  if (codes.some(c=>courseCodes.includes(c))) return 'cricos_code'
  if (adapter) return 'adapter_code'
  if (exactTitle) return 'exact_title'
  if (partialTitle) return 'LAYER4_PARTIAL_TITLE'
  return 'IDENTITY_UNPROVED'
}
const exactProposal=(codes,expected='OWN')=>codes.length===1&&codes[0]===expected

test('source: active-provider code ownership, GOLD2 fallback and page code cap differ from strict T03 proposal',()=>{
  assert.match(proof,/c\.provider_id = p_provider and c\.lifecycle_status = 'active'/)
  assert.match(proof,/code_owner as materialized/)
  assert.match(proof,/join code_owner o on o\.code = pc where o\.course_id is distinct from a\.course_id/)
  assert.match(proof,/then 'adapter_code'/)
  assert.match(proof,/then 'exact_title'/)
  assert.match(proof,/then 'LAYER4_PARTIAL_TITLE'/)
  assert.match(refusal,/coalesce\(p_codes, 0\) > coalesce\(\(p_rules->>'max_codes'\)::integer, 0\)/)
  assert.match(rules,/pipeline_num_v1\('d74.link_max_codes_on_page', 3\)/)
  assert.match(scorer,/str\(page\.get\('n_codes'\)\)!='1'/)
})

test('known active sibling/shared code blocks every basis; no-code exact-title is a different governed basis',()=>{
  assert.equal(basis({codes:['OWN']}),'cricos_code')
  assert.equal(exactProposal(['OWN']),true)
  for(const codes of [['SIB'],['OWN','SIB'],['AMB'],['OWN','AMB']])
    assert.equal(basis({codes,exactTitle:true,adapter:true,partialTitle:true}),'IDENTITY_UNPROVED')
  assert.equal(basis({codes:[],exactTitle:true}),'exact_title')
  assert.equal(exactProposal([]),false)
  assert.equal(basis({codes:[],partialTitle:true}),'LAYER4_PARTIAL_TITLE')
})

test('counterexample: unknown/retired code omitted from active ownership map is not an explicit conflicting code',()=>{
  // Synthetic unknown code: do not assert an exact-title mismatch exists in T03.
  for (const code of ['UNMAPPED','RETIRED']) {
    assert.equal(basis({codes:[code],exactTitle:true}),'exact_title')
    assert.equal(basis({codes:['OWN',code]}),'cricos_code')
    assert.equal(exactProposal([code]),false)
    assert.equal(exactProposal(['OWN',code]),false)
  }
  assert.equal(basis({codes:['OWN','U1','U2','U3']}),'LINK_NOT_COURSE_PAGE')
  assert.equal(basis({codes:['OWN','U1','U2']}),'cricos_code')
  assert.equal(exactProposal(['OWN','U1','U2']),false)
  // This is a policy boundary/conditional source finding. Other proof gates,
  // title uniqueness, provider mapping, observed code count and page-of-record
  // may refuse any actual candidate. Do not change GOLD2 by implication.
})

test('source: scheduled provider selection and batch-level protections are distinct',()=>{
  assert.match(tick,/security\.engine_pick_ok_v1\(pr\.id\)/)
  assert.match(batch,/security\.d74_write_stop_v1\(p_provider, 'official_link', p_year\)/)
  assert.doesNotMatch(batch,/engine_pick_ok_v1\(p_provider\)/)
  assert.match(proof,/m\.field in \('official_url', 'course_url'\)/)
  assert.match(batch,/where c\.id = item\.course_id and nullif/)
  const selected=(paused)=>!paused
  assert.equal(selected(true),false)
  assert.equal(selected(false),true)
  // This proves no batch-local copy of the selector predicate, not that
  // a direct caller can bypass a deployed trigger or that any write occurred.
})

test('receipt categories: rebind, new link, course_url fill, and identical replay are noninterchangeable',()=>{
  assert.match(batch,/'official_course_link_rebind'/)
  assert.match(batch,/'official_course_link_insert'/)
  assert.match(batch,/'table', 'catalogue\.courses', 'field', 'course_url'/)
  assert.match(batch,/on conflict \(course_id, link_type, url\) do nothing/)
  assert.match(batch,/v_lrow\.evidence_id is not distinct from item\.evidence_id/)
  const ledger=[
    {course:'c1',action:'rebind',id:'r1'},
    {course:'c2',action:'insert',id:'r2'},
    {course:'c2',action:'course_url',id:'r3'},
    {course:'c2',action:'insert',id:'r2'}, // replay of an existing receipt
  ]
  const distinct=[...new Map(ledger.map(x=>[x.id,x])).values()]
  assert.equal(ledger.length,4)
  assert.equal(distinct.length,3)
  assert.equal(new Set(distinct.filter(x=>x.action==='insert').map(x=>x.course)).size,1)
  assert.equal(new Set(distinct.filter(x=>x.action==='rebind').map(x=>x.course)).size,1)
  assert.equal(new Set(distinct.map(x=>x.course)).size,2)
  // No retention or consumer proof supplied. Even the single insertion
  // must not be counted as a retained first-field gain or feedback closure.
})
