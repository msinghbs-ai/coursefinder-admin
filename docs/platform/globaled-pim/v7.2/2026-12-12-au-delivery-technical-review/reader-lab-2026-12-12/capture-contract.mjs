// WP2 design test only. No HTTP client, secret, credentials or writes.
// Inputs represent decisions already made by the authorised route.
// Do not send 'trace', 'fieldKeys' or 'source' to the vendor.
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
const sort = o => Array.isArray(o)?o.map(sort):o&&typeof o==='object'
  ?Object.fromEntries(Object.keys(o).sort().map(k=>[k,sort(o[k])])):o
const digest = o => createHash('sha256').update(JSON.stringify(sort(o))).digest('hex')
function plan(s,obligations) {
  const keys=[...new Set(obligations.map(x=>x.key))].sort()
  if(!s.authorised||!keys.length||!s.identityOK||!s.audience||!s.provider||!s.recipeRevision)
    return {action:'HOLD_SCOPE'}
  if(obligations.some(x=>!x.key||x.provider!==s.provider||x.sourceId!==s.id||x.audience!==s.audience))
    return {action:'SPLIT_SOURCE'}
  const u=new URL(s.url)
  if(u.protocol!=='https:'||u.host!==s.qualifiedHost||u.username||u.password||u.hash||
     !s.qualifiedTemplate||!s.approvedQuery||!s.qualifiedActions) return {action:'HOLD_RECIPE'}
  // Keep query values only when already allowed by the official URL/view policy.
  const formats=[...new Set(obligations.flatMap(f=>f.formats))].sort()
  if(!formats.length||formats.some(f=>!['rawHtml','markdown','html'].includes(f)))
    return {action:'SEPARATE_DOCUMENT_OR_UNSUPPORTED'}
  const source={provider:s.provider,url:u.href,role:s.role,audience:s.audience,template:s.template,
    recipeRevision:s.recipeRevision,actions:s.actions||[],location:s.location,onlyMainContent:false}
  const view=digest(source), trace={view,fieldKeys:keys}
  if(s.pendingCreditOrCall) return {action:'RECONCILE_PRIOR_ATTEMPT',trace}
  if(s.responseAwaitingStorage) return {action:'RETRY_STORAGE_ONLY',trace}
  const stored=s.stored
  if(stored?.view===view && stored.hashOK && stored.usable && !s.refreshDue &&
    formats.every(f=>stored.formats.includes(f))) return {action:'READ_STORED',trace,evidence:stored.evidence}
  if(s.sourceExhausted&&!s.newSourceRevision) return {action:'ADVANCE_SOURCE',trace}
  if(!s.qualifiedAcquisitionReason||!s.budgetReserved||!s.attemptReceipt)
    return {action:'HOLD_DISPATCH',trace}
  const timeout=s.clientTimeoutMs-s.responseHeadroomMs
  if(!Number.isInteger(timeout)||timeout<=0||s.responseHeadroomMs<=0||!Number.isInteger(s.cacheWindowMs)||s.cacheWindowMs<0)
    return {action:'HOLD_TIMING',trace}
  const body={url:u.href,formats,onlyMainContent:false,location:s.location,
    maxAge:s.needsOrigin?0:s.cacheWindowMs,timeout,...(source.actions.length?{actions:source.actions}:{})}
  return {action:'CANDIDATE_ONLY',trace:{...trace,attempt:s.attemptReceipt,payloadDigest:digest(body)},body}
}
// Example domains, settings and options are fixture inputs, never programme defaults.
const src={id:'page-1',authorised:true,provider:'P',identityOK:true,audience:'intl',role:'course',
  template:'course-v2',recipeRevision:'rev-3',qualifiedTemplate:true,qualifiedHost:'example.invalid',
  url:'https://example.invalid/course/demo/',approvedQuery:true,qualifiedActions:true,
  location:{country:'AU',languages:['en-AU']},budgetReserved:true,qualifiedAcquisitionReason:true,
  attemptReceipt:'fixture-1',clientTimeoutMs:45000,responseHeadroomMs:5000,needsOrigin:true,cacheWindowMs:3600000}
const x={key:'fee-1',provider:'P',sourceId:'page-1',audience:'intl',formats:['rawHtml']}
const y={...x,key:'entry-1'}
const a=plan(src,[x,y])
assert.equal(a.body.maxAge,0)
assert.equal(a.body.timeout,40000)
assert.deepEqual(a.body.formats,['rawHtml'])
assert.deepEqual(a.trace.fieldKeys,['entry-1','fee-1'])
assert.deepEqual(Object.keys(a.body).sort(),['formats','location','maxAge','onlyMainContent','timeout','url'])
assert.equal(a.trace.payloadDigest,plan(src,[x]).trace.payloadDigest)
const stored={view:a.trace.view,evidence:'e-1',hashOK:true,usable:true,formats:['rawHtml']}
assert.equal(plan({...src,stored},[x,y]).action,'READ_STORED')
assert.equal(plan({...src,stored,refreshDue:true},[x]).action,'CANDIDATE_ONLY')
assert.equal(plan({...src,stored,recipeRevision:'rev-4'},[x]).action,'CANDIDATE_ONLY')
assert.equal(plan({...src,needsOrigin:false},[x]).body.maxAge,3600000)
assert.equal(plan({...src,qualifiedHost:'other.invalid'},[x]).action,'HOLD_RECIPE')
assert.equal(plan({...src,qualifiedActions:false},[x]).action,'HOLD_RECIPE')
assert.equal(plan(src,[x,{...y,sourceId:'central'}]).action,'SPLIT_SOURCE')
assert.equal(plan({...src,budgetReserved:false},[x]).action,'HOLD_DISPATCH')
assert.equal(plan({...src,pendingCreditOrCall:true},[x]).action,'RECONCILE_PRIOR_ATTEMPT')
assert.equal(plan({...src,responseAwaitingStorage:true},[x]).action,'RETRY_STORAGE_ONLY')
assert.equal(plan({...src,sourceExhausted:true},[x]).action,'ADVANCE_SOURCE')
assert.equal(plan(src,[{...x,formats:['json']}]).action,'SEPARATE_DOCUMENT_OR_UNSUPPORTED')
console.log('18 contract assertions passed. One simulated request for two keys. No traffic.')
console.log(JSON.stringify(a,null,2))
