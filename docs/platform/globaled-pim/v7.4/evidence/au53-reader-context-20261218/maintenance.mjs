// Offline acceptance helper for the existing dispatcher. No database, network or writes.
// Call with an independently scoped course/field/offering, using verified version identities.
import {createHash} from 'node:crypto'
export function digest(parts) {
  return createHash('sha256').update(JSON.stringify(parts)).digest('hex')
}
export function nextStep(x) {
  const hold = reason => ({action:'hold',reason})
  if (x.protected || x.conflict || !x.authorised) return hold('protected_or_conflict')
  if (x.retained) return hold('already_retained')
  if (!x.key || !x.module || !x.provider || !x.active?.version || !x.active?.digest ||
      !x.gate || !x.build || !x.dependencies) return hold('unknown_active_context')
  if (!x.source?.hash || !x.source?.id || x.source.approved!==true) return hold('missing_approved_evidence')
  const fp = digest([x.provider,x.module,x.key,x.active.version,x.active.digest,x.gate,
    x.build,x.source.id,x.source.hash,x.dependencies])
  if (x.uncertainWrite) return hold('reconcile_receipt')
  if (x.proof?.fingerprint===fp && x.proof.verified && x.proof.independent)
    return {action:'review_for_existing_writer',fingerprint:fp}
  if (x.read?.fingerprint===fp && x.read.signed && x.read.actualImage===x.build &&
      x.read.candidate) return {action:'verify_existing_candidate',fingerprint:fp}
  const seen = new Set(x.attempts || [])
  if (seen.size>=3) return hold('pass_budget_exhausted')
  if (!seen.has(fp)) return {action:'read_stored',fingerprint:fp,pass:seen.size+1}
  // A different approved source requires the exact same offering and an allowed field role.
  for (const alt of x.alternates || []) {
    if (alt.provider!==x.provider || alt.key!==x.key || alt.module!==x.module ||
        alt.approved!==true || !alt.hash || !alt.id || !alt.roleAllowed ||
        alt.hash===x.source.hash) continue
    const result=nextStep({...x,source:alt,alternates:[],proof:null,read:null})
    if (result.action==='read_stored') return {...result,sourceId:alt.id}
  }
  if (x.draft?.digest && x.draft.qualifiedForShadow && x.draft.parent===fp) {
    const fingerprint=digest([fp,x.draft.digest,'shadow'])
    if (!seen.has(fingerprint)) return {action:'shadow_only',fingerprint,pass:seen.size+1}
  }
  return hold('no_changed_input')
}

// Never build executable patterns from arbitrary source text.
// Learn just the missing supported phrase on independently labelled examples.
export function deadlineDraft(reader, cfg, cases, year) {
  const base=cfg.deadline?.due_phrases || []
  const scan=(text,phrases)=>reader(text,null,year,{...cfg,deadline:{...cfg.deadline,due_phrases:phrases}})
  const match=(r,c)=>r.fact.date===c.date && r.fact.intake_month===c.month &&
    r.fact.intake_year===year && r.checks.read_date && r.checks.quote_on_page && r.checks.date_in_quote
  const before=cases.map(c=>scan(c.text,base))
  const candidates=new Set()
  for (const [i,c] of cases.entries()) {
    if (!c.qualified || before[i].some(r=>match(r,c))) continue
    const phrase=c.text.match(/- applications? (?:close|due)\b/i)?.[0].toLowerCase()
    if (phrase && !base.includes(phrase)) candidates.add(phrase)
  }
  const proposed=[...base,...candidates]
  const after=cases.map(c=>scan(c.text,proposed))
  const hits=rows=>rows.filter((a,i)=>cases[i].qualified && a.some(r=>match(r,cases[i]))).length
  const unexpected=after.flatMap((a,i)=>a.filter(r=>!cases[i].qualified||!match(r,cases[i])).map(()=>cases[i].code))
  const losses=cases.filter((c,i)=>c.qualified && before[i].some(r=>match(r,c)) && !after[i].some(r=>match(r,c))).map(c=>c.code)
  const hasControls=cases.some(c=>!c.qualified)&&cases.some(c=>c.qualified)
  return {before:hits(before),after:hits(after),unexpected,losses,
    draft:hasControls && !unexpected.length && !losses.length && hits(after)>hits(before) ? proposed : null,
    mode:'shadow_only'}
}

// Group only inputs with identical interpretation. One container item has one mapping.
// Return job specifications for review, never a service payload.
export function partition(tasks,active) {
  const groups=new Map(), held=[],seen=new Set()
  for (const t of tasks) {
    const rules=active.filter(r=>r.provider===t.provider && r.module===t.module)
    const r=rules[0]
    if (!t.key||!t.provider||!t.module||!t.hash||!t.evidence||!t.gate||
        !t.image||!t.view||!t.year||!t.role||t.approved!==true||
        rules.length!==1||!r.version||!r.digest||!r.view||r.view!==t.view){
      held.push(t.key);continue
    }
    const spec={provider:t.provider,module:t.module,version:r.version,digest:r.digest,
      view:r.view,gate:t.gate,year:t.year,role:t.role,image:t.image}
    const fingerprint=digest(Object.values(spec))
    const item=digest([fingerprint,t.key,t.evidence,t.hash])
    if(seen.has(item)) continue
    seen.add(item)
    if(!groups.has(fingerprint))groups.set(fingerprint,{...spec,items:[]})
    groups.get(fingerprint).items.push({key:t.key,evidence:t.evidence,hash:t.hash,
      reuse:t.prior?.signed===true && t.prior.item===item && t.prior.actualImage===t.image,item})
  }
  return {groups:[...groups.values()],held}
}
