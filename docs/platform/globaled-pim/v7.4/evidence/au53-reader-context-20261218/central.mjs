// Offline fallback for the existing stored-evidence reader. Never calls a writer.
// request.key is the exact offering/field key. scope identifies the approved
// registration/table or calendar revision. Resolve exclusions from the effective
// provider rules, including conditional intakes, before setting exceptionsCleared.
// applyState comes from the existing receipt ledger. pinned is {id,hash} or null.
// Fee scope uses the printed period and currency. A shared deadline requires the
// exact term and full start on the independently verified international course page.
// Rows are typed, pre-extracted sources. approved covers the active scope and
// independent provenance (including year, source host, hash and actual media type).
// locator is the printed row reference. No content parsing, conversion or admission.
// Tests show the full request/row shape. Recheck the returned source through D74.

const filled = s => typeof s === 'string' && s.trim() !== '' && s === s.trim()
const iso = s => filled(s) && /^\d{4}-\d{2}-\d{2}$/.test(s) &&
  Number.isFinite(Date.parse(s)) && new Date(s).toISOString().slice(0,10) === s
const stop = hold => ({candidate:null,hold})
const blocked = x => x.protected || x.conflict || x.exception || x.conditional || x.held
const byRef = (a,b) => a.ref < b.ref ? -1 : a.ref > b.ref ? 1 : 0

export function selectCentral(request, rows) {
  const q = request ?? {}
  if (q.uncertainWrite || q.applyState !== 'none') return stop('reconcile_receipt')
  if (q.retained || blocked(q) || q.authorised !== true || q.exceptionsCleared !== true)
    return stop('protected_or_exception')
  const fee = q.module === 'fees', deadline = q.module === 'deadlines'
  if (![q.provider,q.key,q.code,q.scope].every(filled) ||
      !['fees','intakes','deadlines'].includes(q.module) ||
      !Number.isInteger(q.year) || q.year < 1000 || q.year > 9999 ||
      !['pdf','html'].includes(q.format) || !Array.isArray(rows))
    return stop('incomplete_scope')
  if (q.pinned != null && !(filled(q.pinned.id) && filled(q.pinned.hash)))
    return stop('invalid_pin')
  if (fee && (!['annual','first_year','semester'].includes(q.period) ||
      !filled(q.currency) || !/^[A-Z]{3}$/.test(q.currency))) return stop('fee_basis')
  if (!fee && !filled(q.term)) return stop('term_unproved')
  const target = date => iso(date) && date.startsWith(q.year + '-')
  if (deadline && (q.coursePageVerified !== true || !target(q.courseStart)))
    return stop('course_start_unproved')

  const matches = []
  const versions = new Map()
  for (const r of rows) {
    if (!r || r.approved !== true || r.provider !== q.provider || r.scope !== q.scope ||
        r.module !== q.module || r.year !== q.year || r.audience !== 'international' ||
        r.format !== q.format || r.audienceProved !== true ||
        ![r.id,r.hash,r.locator].every(filled)) continue
    // Only a deadline can inherit a shared term. An intake must explicitly
    // name the offering. A listed fee need not have a bound course URL.
    if (fee) {
      if (r.shared === true || r.code !== q.code || r.period !== q.period || r.currency !== q.currency) continue
    } else {
      if (r.term !== q.term) continue
      if (deadline && r.shared === true) {
        if (r.code != null || r.key != null) continue
      } else if (r.shared === true || r.code !== q.code || r.key !== q.key) continue
    }
    if (r.key != null && r.key !== q.key) continue
    if (blocked(r)) return stop('protected_or_exception')
    if (versions.has(r.id) && versions.get(r.id) !== r.hash) return stop('conflicting_evidence')
    versions.set(r.id,r.hash)
    if (fee && !(Number.isFinite(r.amount) && r.amount > 0)) return stop('invalid_amount')
    if (!fee && !target(r.start)) return stop('invalid_start')
    if (deadline && (!iso(r.close) || r.close > r.start || r.start !== q.courseStart))
      return stop('deadline_start_mismatch')
    const value = fee ? r.amount : deadline ? r.close : r.start
    matches.push({ref:JSON.stringify([r.id,r.hash,r.locator]),r,value})
  }
  if (new Set(matches.map(m=>m.value)).size > 1) return stop('conflicting_values')
  // Never switch a pinned gap, even if an equivalent source is available.
  const best = matches.sort(byRef).find(({r})=>q.pinned == null ||
    (r.id === q.pinned.id && r.hash === q.pinned.hash))
  if (!best) return stop(q.pinned != null ? 'pinned_source_unavailable' : 'no_qualified_source')
  const {id,hash,locator} = best.r
  return {hold:null,candidate:{
    provider:q.provider,key:q.key,module:q.module,code:q.code,year:q.year,scope:q.scope,
    id,hash,locator,format:q.format,approved:true,roleAllowed:true,role:'central',
    ...(fee ? {amount:best.value,period:q.period,currency:q.currency}
      : {term:q.term,start:best.r.start,...(deadline ? {close:best.value} : {})})
  }}
}
