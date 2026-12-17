// Container-side shadow join for D74. Inputs MUST be independently validated by
// the caller: active versions, source hashes, applicant section, target panel,
// applicable programme exceptions, lock/replay state and same offering identity.
// No URL inference, fuzzy term matching, clock reads, queueing or writing.
// Resolve manifest hash prefixes upstream to unique full digests. Dates are ISO
// calendar days in the provider's timezone. Split combined labels only when
// explicitly evidenced on the course (provide terms as an array).
import {selectCentral} from './central.mjs'
const full=s=>typeof s==='string' && /^[a-f0-9]{64}$/.test(s)
const validDate=s=>typeof s==='string' && /^\d{4}-\d{2}-\d{2}$/.test(s) &&
  Number.isFinite(Date.parse(s)) && new Date(s).toISOString().slice(0,10)===s
const hold=reason=>({hold:reason,candidate:null})
export function joinDeadline({target:t,course:c,live,calendar,asOf}={}) {
  if (!t || !c || !live || !Array.isArray(calendar) || !validDate(asOf) ||
      !validDate(t.deadline) || !validDate(t.start) || t.deadline>=t.start ||
      !full(t.courseHash) || !full(t.calendarHash) || !t.courseEvidence || !t.calendarEvidence ||
      t.courseEvidence===t.calendarEvidence || !t.courseId || !t.key ||
      t.qualified!==true || t.exceptionsCleared!==true) return hold('incomplete_target')
  if (live.status!=='active' || live.guard!=='clear' || live.applyState!=='none' ||
      live.deadline!==null || live.authorised!==true) return hold('ineligible')
  if (!['provider','courseId','key','code','year','start'].every(k=>t[k]===live[k] && c[k]===t[k]) ||
      c.audience!=='international' || c.verified!==true || c.id!==t.courseEvidence ||
      c.hash!==t.courseHash || c.conditional || c.exception || c.conflict ||
      !Array.isArray(c.terms) || !Array.isArray(t.terms) || !t.terms.length ||
      t.terms.length!==c.terms.length || new Set(t.terms).size!==t.terms.length ||
      !t.terms.every(term=>c.terms.includes(term))) return hold('course_proof_mismatch')
  const proofs=[]
  for (const term of t.terms) {
    const r=selectCentral({provider:t.provider,module:'deadlines',year:t.year,code:t.code,
      key:t.key,scope:t.scope,format:t.format,term,courseStart:t.start,coursePageVerified:true,
      pinned:{id:t.calendarEvidence,hash:t.calendarHash},authorised:true,
      exceptionsCleared:true,applyState:'none'},calendar)
    if (r.hold) return hold(r.hold)
    if (r.candidate.close!==t.deadline) return hold('target_mismatch')
    proofs.push(r.candidate)
  }
  const past=t.deadline<asOf
  if (past && live.expiredDisplayVerified!==true) return hold('expired_display_unverified')
  return {hold:null,candidate:{mode:'verify_only',provider:t.provider,key:t.key,courseId:t.courseId,
    code:t.code,start:t.start,deadline:t.deadline,past,courseEvidence:c.id,courseHash:c.hash,proofs}}
}
