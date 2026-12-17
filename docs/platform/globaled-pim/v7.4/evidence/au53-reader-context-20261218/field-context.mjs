// PC-V743-AU53-03. Offline reference and regression tests for S1-Build.
// Run node field-context.mjs (Node 24). No service calls, writes or activation.
// Inputs are trusted snapshots from the SAME read. The caller must verify the
// mapping digest against the complete saved version before projecting reader rules.
// Never use these projections to sign a proof, establish identity or authorise admission.
const modules = ['fees','intakes']
const present = s => typeof s === 'string' && s.trim().length > 0

export function compileContexts(providers, versions) {
  const byCode = new Map(), byId = new Map()
  for (const p of providers) {
    byCode.set(p.code, (byCode.get(p.code) || 0) + 1)
    byId.set(p.id, (byId.get(p.id) || 0) + 1)
  }
  return providers.flatMap(p => modules.map(module => {
    const base = {provider:p.id, code:p.code, module}
    const hold = reason => ({...base,hold:reason})
    if (!present(p.id) || !present(p.code) || byCode.get(p.code)!==1 || byId.get(p.id)!==1)
      return hold('ambiguous_provider')
    const v = p.pointers?.[module]
    if (!Number.isSafeInteger(v) || v < 1) return hold('check_scope_or_central_source')
    const rows = versions.filter(r => r.code===p.code && r.module===module && r.v===v)
    if (rows.length!==1) return hold('missing_or_ambiguous_version')
    const r = rows[0]
    if (!present(r.digest) || !present(r.view_hash)) return hold('missing_digest')
    return {...base, version:v, digest:r.digest, view:r.view_hash}
  }))
}

// Pass exactly one requested module per item. Resolve before read and again
// against the actual manifest. Do not silently accept a different version.
// input.binding is the independently checked source scope, not a page assertion.
export function shadowRead(contexts, input, readFields) {
  const {provider,module,year,binding:b,snapshot:s,page:p} = input
  const hold = reason => ({mode:'shadow_only',hold:reason})
  if (!modules.includes(module)) return hold('unsupported_module')
  const matches = contexts.filter(c=>c.provider===provider && c.module===module)
  if (matches.length!==1 || matches[0].hold) return hold(matches.length===1 ? matches[0].hold : 'unknown_context')
  const c = matches[0]
  if (!Number.isSafeInteger(year) || year<1000 || year>9999 ||
      !present(input.key) || !present(p?.id) || !present(p?.hash) || !present(p?.url) ||
      !present(p?.text) || b?.approved!==true || b.provider!==provider ||
      b.key!==input.key || b.module!==module || b.year!==year ||
      b.id!==p.id || b.hash!==p.hash || b.url!==p.url) return hold('source_scope')
  if (s?.provider!==provider || s.module!==module || s.version!==c.version ||
      s.mapping?.version!==c.version || s.digest!==c.digest || s.view!==c.view)
    return hold('context_mismatch')
  try {
    const result = readFields(p.text,s.mapping,year,p.url,p.raw ?? '')
    if (result.international_view!==true) return hold('international_view_unproved')
    const base = {mode:'shadow_only',module,version:c.version,key:input.key,evidence:p.id}
    if (module==='fees') {
      if (result.fee_status!=='read') return hold(result.fee_status || 'no_fee')
      if (result.fee?.year!==year || !Number.isFinite(result.fee.amount) || result.fee.amount<=0)
        return hold('fee_unproved')
      // Period remains subject to independent printed-basis checks.
      return {...base,fee:result.fee,periodHint:result.fee_period}
    }
    if (result.intake_status!=='read') return hold(result.intake_status || 'no_intake')
    const rows = result.intakes.filter(r=>r.year===year && r.date?.startsWith(year+'-') &&
      /^\d{4}-\d{2}-\d{2}$/.test(r.date) && Number.isFinite(Date.parse(r.date)) &&
      new Date(r.date).toISOString().slice(0,10)===r.date && present(r.quote))
    return rows.length ? {...base,intakes:rows} : hold('no_dated_intake')
  } catch { return hold('reader_error') }
}

if (import.meta.main) {
  const {default:a} = await import('node:assert/strict')
  const p={id:'u',code:'c',pointers:{fees:30,intakes:56}}
  const f={code:'c',module:'fees',v:30,digest:'a',view_hash:'x'}
  const i={...f,module:'intakes',v:56,digest:'b',view_hash:'y'}
  const ctx=compileContexts([p],[f,i,{...f,v:99}])
  a.deepEqual(ctx.map(c=>c.version),[30,56])
  a.equal(compileContexts([p],[f,f,i])[0].hold,'missing_or_ambiguous_version')
  a.equal(compileContexts([p],[i])[1].version,56)
  a.ok(compileContexts([p,p],[f,i]).every(c=>c.hold))
  const page={id:'e',hash:'h',url:'https://example.invalid',text:'example'}
  const task=c=>{
    const scope={provider:c.provider,key:'k',module:c.module,year:2027}
    return {...scope,page,binding:{...scope,...page,approved:true},snapshot:{...c,mapping:{version:c.version}}}
  }
  const fee=task(ctx[0]), intake=task(ctx[1])
  const row={year:2027,date:'2027-03-01',quote:'Study begins 1 March 2027'}
  const read=()=>({international_view:true,fee_status:'read',fee:{year:2027,amount:42},
    intake_status:'read',intakes:[row,{...row,date:null},{...row,date:'2027-02-30'}]})
  const test=(t,fn=read)=>shadowRead(ctx,t,fn)
  a.equal(test({...fee,snapshot:intake.snapshot}).hold,'context_mismatch')
  for(const key of ['digest','view','provider','version','module'])
    a.equal(test({...fee,snapshot:{...fee.snapshot,[key]:null}}).hold,'context_mismatch')
  for(const key of ['hash','key','url','id','approved','year','module','provider'])
    a.equal(test({...fee,binding:{...fee.binding,[key]:null}}).hold,'source_scope')
  a.equal(test(fee,()=>({...read(),international_view:false})).hold,'international_view_unproved')
  a.equal(test(fee,()=>{throw Error()}).hold,'reader_error')
  a.deepEqual(test(intake).intakes,[row])
  a.equal(test(intake).fee,undefined)
  a.equal(test(fee).intakes,undefined)
  a.equal(test(fee).fee.amount,42)
  console.log('Field context regression checks passed')
}
