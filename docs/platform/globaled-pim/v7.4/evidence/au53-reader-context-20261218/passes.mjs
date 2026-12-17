// Offline adapter for the existing controller. No queue, write or retry side effects.
// One record per provider, field, year and immutable offering key. Call on the
// existing bounded selection. Supply only independently checked snapshots.
// dependency is the digest of relevant bindings and scope, never a global clock.
// history contains committed outcomes for this cycle. Caller owns CAS, receipts,
// item signatures and the pass budget across workers. Never reset it on a tick.
import {digest} from './maintenance.mjs'
import {selectCentral} from './central.mjs'
const named=s=>typeof s==='string' && !!s.trim()
const hold=reason=>({action:'hold',reason})
const scope=['provider','module','key','year']
const exact=(x,y)=>scope.every(k=>x[k]===y?.[k])

// Lazy migration. Compare the old projection only when already handling this
// key. Absence of a new hash alone must not invalidate the population.
export function compareField(previous,current,legacyEqual) {
  if (!named(current)) return 'missing_context'
  if (named(previous)) return previous===current?'unchanged':'changed'
  if (legacyEqual===true) return 'baseline_only'
  if (legacyEqual===false) return 'changed'
  return 'await_comparable_evidence'
}

export function planPass(x) {
  if (x?.applyState!=='none' || x.uncertainWrite) return hold('reconcile_receipt')
  if (x.guard!=='clear' || x.authorised!==true || x.protected || x.conflict || x.retained ||
      x.locked || x.paused || x.conditional || x.exception) return hold('protected')
  const {active:a,image,actualImage,dependency,gate,history:h}=x
  if (![x.provider,x.module,x.key,x.role,x.view,dependency,gate,image,a?.digest].every(named) ||
      !Number.isSafeInteger(a.version) || a.version<1 || a.provider!==x.provider ||
      a.module!==x.module || a.view!==x.view || !Number.isInteger(x.year) || x.year<1000 || x.year>9999)
    return hold('unknown_context')
  if (image!==actualImage) return hold('image_mismatch')
  const sources=[x.source,...(x.alternates??[]).filter(s=>s?.role!=='central')]
  // PC-09: a source serves only the exact view asked for, and never a conditional, locked, held or exception source
  const allowed=s=>exact(x,s) && (s.role==='central' || s.view===x.view) &&  // a central candidate proved its audience in selectCentral
    s.approved===true && s.roleAllowed===true &&
    [s.id,s.hash,s.role].every(named) && !s.protected && !s.conflict && !s.conditional && !s.locked &&
    !s.held && !s.exception && !s.retained
  if (!allowed(x.source) || x.source.role!==x.role) return hold('source_scope')
  if (!Array.isArray(h) || h.length>3) return hold('unknown_history')
  const identity=digest(['field-v1',...scope.map(k=>x[k]),a.version,a.digest,x.view,
    x.role,dependency,gate,image,x.source.id,x.source.hash])
  // PC-09: a legacy digest is from the older schema and is never compared with the new identity; its tagged comparison decides
  if (x.legacy===true && !h.length) {
    const result=compareField(null,identity,x.legacyEqual)
    if (result!=='changed') return {action:'hold',reason:result,identity}
  }
  const read=s=>({action:'read_stored',identity,source:s,
    fingerprint:digest([identity,s.role,s.id,s.hash,s.scope??null,s.locator??null])})
  const first=read(x.source)
  if (!h.length) {
    if (x.previous===identity) return hold('unchanged')
    return {...first,pass:1}
  }
  if (h.some((r,i)=>r?.identity!==identity || r.pass!==i+1 || !named(r.fingerprint)) ||
      h[0].fingerprint!==first.fingerprint) return hold('stale_history')
  if (h.some(r=>r.action==='shadow_only')) return hold('shadow_review')
  if (h.some(r=>r.action!=='read_stored') || h.length>2) return hold('invalid_history')
  if (h.length===1 && h[0].outcome==='candidate') return {action:'verify_existing_candidate',identity,
    fingerprint:h.at(-1).fingerprint}
  if (!['no_match','missing_field'].includes(h[0].outcome)) return hold('review_outcome')
  if (x.central) {
    const {request,rows}=x.central
    if (!exact(x,request) || !named(x.code) || x.code!==request.code) return hold('central_scope')
    const result=selectCentral(request,rows)
    if (request.pinned) sources.length=1
    if (result.candidate) sources.push(result.candidate)
    else if (result.hold!=='no_qualified_source') return hold(result.hold)
  }
  const pick=sources.slice(1).filter(s=>allowed(s) && s.hash!==x.source.hash)
    .map(read)[0]
  if (h.length===1 && pick) return {...pick,pass:2}
  if (h.length===2 && (!pick || h[1].fingerprint!==pick.fingerprint)) return hold('stale_alternate')
  if (h.length===2 && h[1].outcome==='candidate') return {action:'verify_existing_candidate',identity,fingerprint:h[1].fingerprint}
  if (h.length===2 && !['no_match','missing_field'].includes(h[1].outcome)) return hold('review_outcome')
  const d=x.draft
  if (!d || d.mode!=='shadow_only' || d.parentVersion!==a.version || d.parentDigest!==a.digest ||
      d.gate!==gate || d.image!==image || !named(d.digest) || !named(x.template) ||
      d.scope?.provider!==x.provider || d.scope.module!==x.module || d.scope.year!==x.year ||
      d.scope.role!==x.role || d.scope.template!==x.template || d.scope.audience!==x.view ||
      !named(x.slot) || d.scope.slot!==x.slot || d.panel!==x.panel || !named(x.panel))
    return hold('no_qualified_draft')
  const fingerprint=digest([identity,d.digest,'shadow'])
  if (h.some(r=>r.fingerprint===fingerprint)) return hold('unchanged')
  return {action:'shadow_only',identity,source:x.source,pass:h.length+1,fingerprint,draftDigest:d.digest}
}

// Caller selects a fair window using existing continuation, never load all gaps.
// Duplicate identities in one window are ambiguous. Stop both and keep siblings.
export function planWindow(items,limit) {
  if (!Array.isArray(items) || !Number.isSafeInteger(limit) || limit<1 || items.length>limit)
    throw new RangeError('Bound the existing selection before calling')
  const ids=items.map(x=>JSON.stringify(scope.map(k=>x?.[k])))
  const seen=new Set(), doubles=new Set()
  for (const id of ids) { if(seen.has(id)) doubles.add(id); seen.add(id) }
  return items.map((x,i)=>{
    try {return doubles.has(ids[i])?hold('duplicate_key'):planPass(x)}
    catch {return hold('invalid_item')}
  })
}
