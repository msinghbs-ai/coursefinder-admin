// Offline, synchronous. Never install a rule or interpret extracted text as code.
// input.active and input.current are independent trusted snapshots taken before
// evaluation and at review. Caller verifies saved mapping, gate, panel and image
// digests, approved role and principal identities against the existing register.
// rules = an existing ordered phrase list. supported = independently authorised
// literal additions for this one slot. No other setting is patched.
// Each case has scope, id, text, sha256 of that text, expected (ordered unique
// semantic keys including ordinal, basis, year and offering), reviewer and split.
// supply a pure read(text, phrases) closure over the actual pinned reader. Return
// every key, including unexpected matches. Throw if any proof check fails.
// Recheck current before use. Review still requires the existing independent gate.
import { createHash } from 'node:crypto'
const hash = s => createHash('sha256').update(s).digest('hex')
const nonempty = s => typeof s === 'string' && s.trim().length > 0
const list = a => Array.isArray(a) && a.every(nonempty) && new Set(a).size === a.length
const equal = (a,b) => JSON.stringify(a) === JSON.stringify(b)
const stop = hold => ({draft:null,hold})
const fields = ['provider','module','slot','role','audience','template','year']
const scopeOf = s => fields.map(k=>s?.[k])
const scopeOK = s => fields.every(k=>k==='year' ? Number.isSafeInteger(s?.year) && s.year>=2000 : nonempty(s?.[k]))
function identity(s) {
  return [scopeOf(s?.scope),s?.version,s?.digest,s?.gate,s?.image,s?.panel,s?.rules,s?.supported]
}
export function proposeRepair(input={}) {
  const {active:a,current,cases,read,author}=input ?? {}
  if (!scopeOK(a?.scope) || !Number.isSafeInteger(a.version) || a.version<1 ||
      ![a.digest,a.gate,a.image,a.panel,author].every(nonempty) || !list(a.rules) ||
      !list(a.supported) || !a.supported.length || !Array.isArray(cases) ||
      typeof read!=='function') return stop('missing_context')
  if (!equal(identity(a),identity(current))) return stop('context_drift')
  if (a.supported.some(s=>s!==s.trim() || !/^[\p{L}\p{N} ,:'’–-]{1,96}$/u.test(s)))
    return stop('unsupported_literal')
  const ids=new Set(), partitions=new Map()
  for (const c of cases) {
    if (!equal(scopeOf(c?.scope),scopeOf(a.scope)) || !nonempty(c?.id) ||
        ids.has(c.id) || !nonempty(c.text) || hash(c.text)!==c.sha256 ||
        !nonempty(c.reviewer) || c.reviewer===author || c.panel!==a.panel ||
        !list(c.expected) || (c.expectedBefore!==undefined && !list(c.expectedBefore)) || !['train','validation','negative'].includes(c.split) ||
        (c.split==='negative')!==(c.expected.length===0)) return stop('invalid_panel')
    ids.add(c.id)
    if (partitions.has(c.sha256) && partitions.get(c.sha256)!==c.split) return stop('split_leak')
    partitions.set(c.sha256,c.split)
  }
  if (new Set(partitions.values()).size!==3) return stop('missing_controls')
  const run = rules=>cases.map(c=>{
    const keys=read(c.text,[...rules])
    if (!list(keys)) throw new Error('ambiguous reader output')
    return [...keys]
  })
  try {
    const before=run(a.rules)
    // Some pages already yield rows. Preserve their original order and ordinals.
    // With a labelled baseline require an exact match. Older panels constrain
    // every prior key to an ordered subset of the labelled final output.
    for (const [i,keys] of before.entries()) {
      const c=cases[i]
      if (c.expectedBefore!==undefined && !equal(keys,c.expectedBefore)) return stop('baseline_conflict')
      let position=-1
      for (const key of keys) {
        position=c.expected.indexOf(key,position+1)
        if (position===-1) return stop('baseline_conflict')
      }
    }
    const missed=cases.filter((c,i)=>c.expected.length && !before[i].length)
    if (!missed.length) return stop('unchanged')
    if (!['train','validation'].every(split=>missed.some(c=>c.split===split)))
      return stop('unconfirmed_gain')
    // Prefer the narrowest supported literal. Validation may veto, never tune.
    const train=missed.filter(c=>c.split==='train')
    const literal=a.supported.filter(s=>!a.rules.includes(s) &&
      train.every(c=>c.text.toLowerCase().includes(s.toLowerCase())))
      .sort((x,y)=>y.length-x.length || (x<y?-1:1))[0]
    if (!literal) return stop('no_supported_literal')
    const after=run([...a.rules,literal])
    if (after.some((keys,i)=>!equal(keys,cases[i].expected))) return stop('regression_or_incomplete')
    if (!equal(identity(a),identity(current))) return stop('context_drift')
    const panel=cases.map((c,i)=>[c.id,c.sha256,before[i],c.expected,c.split,c.reviewer])
    const digest=hash(JSON.stringify([identity(a),literal,panel]))
    return {hold:null,draft:{mode:'shadow_only',scope:{...a.scope},append:literal,
      parentVersion:a.version,parentDigest:a.digest,gate:a.gate,image:a.image,panel:a.panel,
      digest,recovered:missed.map(c=>c.id)}}
  } catch { return stop('reader_error') }
}

// Independent post-activation replay. Only recommend restoration if the live
// revision is still the exact approved child of the prior approved version.
// Inputs come from the release ledger and independently paired before/after tests.
export function reviewRepair({draft,release,live,regression}={}) {
  if (!nonempty(draft?.digest) || !nonempty(draft.parentDigest) ||
      !scopeOK(draft.scope) || !equal(scopeOf(live?.scope),scopeOf(draft.scope)) ||
      release?.approved!==true || release.draftDigest!==draft.digest ||
      release.previousDigest!==draft.parentDigest || !nonempty(release.digest) ||
      release.digest!==live.digest || release.digest===draft.parentDigest ||
      live.gate!==draft.gate || live.image!==draft.image ||
      typeof regression!=='boolean') return {recommendation:'hold'}
  return regression ? {recommendation:'restore_previous_approved',digest:draft.parentDigest} :
    {recommendation:'continue_monitoring'}
}
