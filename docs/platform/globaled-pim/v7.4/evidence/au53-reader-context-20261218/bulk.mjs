// Offline readback verifier. Never writes, retries or authorises an admission.
// since (exclusive), until (inclusive) and appliedAt are ISO timestamps with
// an explicit offset. Supply true writer application time, never recheck time.
// expectedKeys is an independent nonempty manifest of immutable keys. Each key
// identifies provider + course + offering/campus + year + field, e.g. one
// IELTS tuple, one fee including basis or one specific intake's closing date.
// rows: {key,code,guard:'clear'|'locked'|'held'|'uncertain',before,canonical,
//   website,zoho,target?}. Normalise the same field across all four snapshots.
// Use null for proven absence, omit a surface for unknown. Use finite scalars
// or flat objects of scalars, e.g. {overall:7,listening:6,...}. target is an
// optional independent expected final value for approved positive controls.
// receipts: scoped successful writes only, {id,key,appliedAt,before,after}.
// Use a stable receipt line ID if one receipt covers several target fields.
// Counts are per field key. Retention and paired publication are separate.
// The caller verifies source identities and receipt authenticity upstream.
import {isDeepStrictEqual as same} from 'node:util'

const named = s => typeof s === 'string' && !!s.trim()
const scalar = v => v === null || named(v) || typeof v === 'boolean' || Number.isFinite(v)
const tuple = v => v !== null && typeof v === 'object' && Object.getPrototypeOf(v) === Object.prototype
const valid = v => scalar(v) || (tuple(v) && Object.keys(v).length > 0 && Object.values(v).every(scalar))
const empty = v => v === null || (tuple(v) && Object.values(v).every(x => x === null))
function category(a,b) {
  if (empty(a)) return 'firstFills'
  if (tuple(a) && tuple(b) &&
      Object.entries(a).every(([k,v]) => v === null || (Object.hasOwn(b,k) && same(b[k],v))) &&
      Object.entries(b).some(([k,v]) => v !== null && (!Object.hasOwn(a,k) || a[k] === null))) return 'completions'
  return 'corrections'
}
function micros(t) {
  const m = typeof t === 'string' && /^(\d{4}-\d\d-\d\d)T([01]\d|2[0-3]):[0-5]\d:[0-5]\d(?:\.(\d{1,6}))?(?:Z|[+-](?:[01]\d|2[0-3]):[0-5]\d)$/.exec(t)
  if (!m || !Number.isFinite(Date.parse(t)) || new Date(m[1]).toISOString().slice(0,10) !== m[1]) return null
  return BigInt(Date.parse(t)) * 1000n + BigInt((m[3] || '').padEnd(6,'0').slice(3))
}
export function verifyBulk({since,until,expectedKeys,rows,receipts}) {
  const start = micros(since), end = micros(until)
  if (start === null || end === null || start >= end || !Array.isArray(expectedKeys) ||
      !expectedKeys.length || !expectedKeys.every(named) || !Array.isArray(rows) || !Array.isArray(receipts))
    throw new TypeError('Supply an ordered receipt window, manifest, readbacks and receipts')
  const issues = [], results = [], scopes = new Map(), ids = new Map()
  const counts = {firstFills:0,completions:0,corrections:0,published:0,unchanged:0,protected:0,failed:0}
  const fault = (key,reason) => {
    const s = scopes.get(key)
    if (s) s.errors.add(reason)
    else issues.push({key:key ?? null,reason})
  }
  for (const key of expectedKeys) {
    if (scopes.has(key)) fault(key,'duplicate_manifest_key')
    else scopes.set(key,{errors:new Set(),writes:[]})
  }
  for (const row of rows) {
    const s = scopes.get(row?.key)
    if (!s) fault(row?.key,'outside_manifest')
    else if (s.row) fault(row.key,'duplicate_readback')
    else s.row = row
  }
  for (const r of receipts) {
    const at = micros(r?.appliedAt)
    if (at === null || !named(r?.id)) { fault(r?.key,'invalid_receipt'); continue }
    if (at > end) continue
    const old = ids.get(r.id)
    if (old) {
      if (!same(old,r)) {
        fault(old.key,'conflicting_receipt')
        fault(r.key,'conflicting_receipt')
      }
      continue
    }
    ids.set(r.id,r)
    if (at <= start) continue
    const s = scopes.get(r.key)
    if (!s) fault(r.key,'unscoped_write')
    else s.writes.push(r)
  }
  for (const [key,{row:r,errors,writes}] of scopes) {
    let outcome = 'unchanged', published = false
    if (!r || !named(r.code) || !valid(r.before) || !valid(r.canonical)) errors.add('missing_or_invalid_readback')
    else {
      if (r.guard === 'uncertain') errors.add('reconcile_receipt')
      else if (['locked','held'].includes(r.guard)) {
        outcome = 'protected'
        if (writes.length || !same(r.before,r.canonical)) errors.add('protected_write')
      } else if (r.guard !== 'clear') errors.add('unknown_guard')
      // PC-09: every clear manifest key needs an independent target unless a write decides it
      else if (!Object.hasOwn(r,'target') && !writes.length && empty(r.canonical)) errors.add('target_required')
      if (Object.hasOwn(r,'target') && !same(r.target,r.canonical)) errors.add('target_mismatch')
      if (writes.length > 1) errors.add('multiple_applies')
      if (!writes.length && !same(r.before,r.canonical)) errors.add('missing_receipt')
      if (writes.length === 1) {
        const [w] = writes
        if (!same(r.before,w.before) || !same(r.canonical,w.after)) errors.add('receipt_mismatch')
        if (same(r.before,r.canonical)) errors.add('unchanged_replay_write')
        if (empty(r.canonical)) errors.add('withdrawal')
        // PC-09: a component held before and empty after is a loss, never a correction
        else if (tuple(r.before) && Object.entries(r.before).some(([k,v]) => v !== null && (!tuple(r.canonical) || r.canonical[k] === null || r.canonical[k] === undefined))) errors.add('component_lost')
        outcome = category(r.before,r.canonical)
      }
      if (!errors.size) counts[outcome]++
      for (const name of ['website','zoho']) {
        if (!valid(r[name])) errors.add(name+'_unverified')
        else if (!same(r.canonical,r[name])) errors.add(name+'_mismatch')
      }
      if (!errors.size && writes.length === 1) { counts.published++; published = true }
    }
    if (errors.size) counts.failed++
    const reasons = [...errors]
    issues.push(...reasons.map(reason=>({key,code:r?.code,reason})))
    results.push({key,code:r?.code,outcome:reasons.some(x=>!/^website_|^zoho_/.test(x))?'unverified':outcome,published,reasons})
  }
  return {ok:!issues.length,counts,results,issues}
}
