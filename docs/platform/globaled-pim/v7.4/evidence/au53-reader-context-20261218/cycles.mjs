// MAINT-07 offline acceptance. No dispatch, signing, mutation or retries.
// openVerified(envelope) is the trusted adapter to existing signatures and
// independent qualification. It must authenticate BOTH the run and its exact
// expected scope/targets, returning {writer, reviewer, run} with verified
// principals, or throw. Never take these identities from an unsigned payload.
// Feed the complete ordered ledger for one delivery, including no-action turns.
// Each scope supplies a verifyBulk manifest, normalised snapshots and applied
// receipt lines. The adapter checks key membership and consumer revisions.
// since/until/appliedAt are UTC ISO timestamps (exclusive start, inclusive end).
import {verifyBulk} from './bulk.mjs'
import {isDeepStrictEqual as same} from 'node:util'

const named = s => typeof s==='string' && !!s.trim() && s===s.trim()
const metric = n => Number.isFinite(n) && n>=0
function time(t) {
  const m = typeof t==='string' && /^(\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d)(?:\.(\d{1,6}))?Z$/.exec(t)
  if (!m || !Number.isFinite(Date.parse(t)) || new Date(t).toISOString().slice(0,19)!==m[1])
    throw Error('invalid_timestamp')
  return m[1]+'.'+(m[2]||'').padEnd(6,'0')
}

export function verifyCycles(envelopes,openVerified) {
  if (!Array.isArray(envelopes) || typeof openVerified!=='function')
    throw TypeError('Expected ordered envelopes and a trusted verifier')
  const runs=new Set(), lines=new Set(), prior=new Map(), cycles=[], issues=[]
  let previousEnd, delivery, productive=0, zeroAction=0
  for (const [index, envelope] of envelopes.entries()) {
    const errors=new Set(), scopes=[], keys=new Set()
    const fail=reason=>errors.add(reason)
    let run
    try {
      const signed=openVerified(envelope)
      if (![signed?.writer,signed?.reviewer].every(named) || signed.writer===signed.reviewer)
        throw Error('unverified')
      run=signed.run
    } catch { fail('unverified') }
    try {
      if (!run || !named(run.id) || !named(run.delivery) || !Array.isArray(run.scopes))
        throw Error('missing_run')
      if (runs.has(run.id)) fail('duplicate_run')
      runs.add(run.id)
      delivery ??= run.delivery
      if (delivery!==run.delivery) fail('different_delivery')
      const start=time(run.since), end=time(run.until)
      if (start>=end || (previousEnd && previousEnd>start)) fail('overlap_or_out_of_order')
      previousEnd=end
      if (run.completed!==true || run.unattended!==true || run.interventions!==0) fail('not_unattended_completion')
      if (!metric(run.dbMs) || !metric(run.costUsd)) fail('metrics_missing')
      if (run.failures!==0) fail('failed_or_unknown')
      let published=0
      for (const s of run.scopes) {
        const {provider,field,image,reader,gate}=s
        if (![provider,field,image,reader,gate].every(named) || image!==s.expectedImage ||
            reader!==s.expectedReader || gate!==s.expectedGate) fail('version_mismatch')
        const result=verifyBulk({...s,since:run.since,until:run.until})
        for (const key of s.expectedKeys) {
          if (keys.has(key)) fail('overlapping_scope')
          keys.add(key)
        }
        for (const row of s.rows) {
          const old=prior.get(row.key)
          if (old && (provider!==old.provider || field!==old.field || !same(old.value,row.before)))
            fail('discontinuous_baseline')
          prior.set(row.key,{provider,field,value:row.canonical})
        }
        for (const r of s.receipts) {
          if (lines.has(r.id)) fail('duplicate_receipt')
          lines.add(r.id)
          const at=time(r.appliedAt)
          if (at<=start || at>end) fail('outside_window')
        }
        if (!result.ok || result.counts.published!==s.receipts.length) fail('reconciliation_failed')
        scopes.push({provider,field,image,reader,gate,counts:result.counts,issues:result.issues})
        published+=result.counts.published
      }
      if (run.selected!==keys.size || run.applied!==published) fail('totals_mismatch')
      if (!errors.size) {
        if (published>0) productive++
        else zeroAction++
      }
    } catch { if (!errors.size) fail('invalid_evidence') }
    for (const reason of errors) issues.push({index,reason})
    cycles.push({id:run?.id,since:run?.since,until:run?.until,dbMs:run?.dbMs,costUsd:run?.costUsd,
      failures:run?.failures,scopes,status:errors.size?'hold':run.applied?'productive':'zero_action'})
  }
  return {ok:productive>=2 && issues.length===0,productive,zeroAction,cycles,issues}
}
