import {test} from 'node:test';
import assert from 'node:assert/strict';
// Disposable specification, NOT a Pilot or live-function implementation.
// A reservation, existence of a function and enabled execution are independent.
const protectedReason = x => !x.fresh || !x.fenceMatches ? 'STALE_OR_UNPROVED_INPUT' :
  !x.active || !x.eligible ? 'INELIGIBLE_REGISTRATION' :
  x.locked ? 'MANUAL_LOCK' : x.validLink ? 'VALID_LINK' :
  x.humanException ? 'HUMAN_EXCEPTION' : x.paused ? 'PROVIDER_PAUSED' :
  x.otherOwner ? 'OTHER_OWNER' : x.kind === 'conjoint' ? 'CONJOINT_OUT_OF_SCOPE' : null;
const proposal = (x, route) => {
  const guard = protectedReason(x);
  if (guard) return {action:'NONE', reason:guard};
  if (x.scope === 'E1' && x.kind === 'no_page' && x.outcome === 'confirmed_auto') {
    const reason = {queued:'SEARCH_PENDING',found:'CANDIDATE_IDENTITY_REQUIRED',blank:'SEARCH_STATE_UNKNOWN'}[x.search];
    if (reason) return {action:'RECONCILE_AUTO_NO_PAGE', reason};
  }
  if (x.scope === 'E2' && !x.enrolled && x.search === 'blank' && !x.outcome) {
    if (!route.defined) return {action:'NONE',reason:'ROUTE_UNKNOWN'};
    if (!route.authorised || !route.driversEnabled || !route.admissionEnabled) return {action:'NONE',reason:'ROUTE_DORMANT'};
    return {action:'PROPOSE_ENROLMENT',reason:'ELIGIBLE_MISSING_REGISTRATION'};
  }
  if (x.search === 'queued') return {action:'NONE',reason:'ALREADY_ENROLLED'};
  return {action:'NONE',reason:'NO_CONFLICT'};
};
const classifyStall = (x, route) => {
  if (x.search !== 'queued') return 'NOT_QUEUED';
  if (!route.driversEnabled) return 'DISPATCH_DISABLED';
  if (!x.attemptObserved) return 'DEQUEUE_OR_ATTEMPT_UNPROVED';
  if (x.refusedBudget) return 'BUDGET_REFUSAL';
  if (x.robotsBlocked) return 'ROBOTS_HOLD';
  if (x.recipeMissing) return 'CONFIG_RECIPE_MISSING';
  if (x.hostRejected) return 'HOST_SCOPE_HOLD';
  if (x.candidateReturned) return 'CANDIDATE_PROOF_REQUIRED';
  return 'ATTEMPT_OUTCOME_UNKNOWN';
};
const base={scope:'E1',kind:'no_page',outcome:'confirmed_auto',fresh:true,fenceMatches:true,active:true,eligible:true,enrolled:true};
const dormant={defined:true,authorised:false,driversEnabled:false,admissionEnabled:false};
const hypothetical={defined:true,authorised:true,driversEnabled:true,admissionEnabled:true};
const E1=[["queued",417],["found",64],["blank",3]].flatMap(([search,n])=>Array.from({length:n},(_,i)=>({...base,key:`${search}-${i}`,search})));
const E2=Array.from({length:9},(_,i)=>({...base,key:`missing-${i}`,scope:'E2',search:'blank',outcome:null,enrolled:false}));
const B7=Array.from({length:835},(_,i)=>({key:`b7-${i}`,search:'queued'}));
test('484 exact owned E1 cases remain potential reconciliations, not links or enrolments; dormant route unchanged',()=>{
  const o=E1.map(x=>proposal(x,dormant));
  assert.equal(o.length,484);assert.equal(o.filter(x=>x.action==='RECONCILE_AUTO_NO_PAGE').length,484);
  assert.equal(o.filter(x=>x.reason==='SEARCH_PENDING').length,417);assert.equal(o.filter(x=>x.reason==='CANDIDATE_IDENTITY_REQUIRED').length,64);assert.equal(o.filter(x=>x.reason==='SEARCH_STATE_UNKNOWN').length,3);
  assert.ok(o.every(x=>!('binding' in x)&&!('enqueue' in x)));
});
test('excluded recovery course, human confirmations, valid links, churn, scope and protection remain unchanged',()=>{
  const x={...base,search:'queued'};
  for(const g of [{otherOwner:true},{humanException:true},{locked:true},{validLink:true},{paused:true},{fresh:false},{fenceMatches:false},{active:false},{eligible:false},{kind:'conjoint'}])assert.equal(proposal({...x,...g},dormant).action,'NONE');
  assert.equal(proposal({...x,search:'none'},dormant).action,'NONE');
});
test('9 E2 keys do not enrol into retired/dormant route even if defined; hypothetical activation gate separate',()=>{
  assert.deepEqual(E2.map(x=>proposal(x,dormant)),Array.from({length:9},()=>({action:'NONE',reason:'ROUTE_DORMANT'})));
  assert.equal(E2.filter(x=>proposal(x,hypothetical).action==='PROPOSE_ENROLMENT').length,9);
  assert.equal(E2.filter(x=>proposal({...x,enrolled:true,search:'queued'},hypothetical).action!=='NONE').length,0);
  assert.equal(E2.filter(x=>proposal(x,{...hypothetical,admissionEnabled:false}).action!=='NONE').length,0);
});
test('835 queued history rows: global dispatch unavailable now, historical cause still unproved',()=>{
  assert.equal(B7.filter(x=>classifyStall(x,dormant)==='DISPATCH_DISABLED').length,835);
  assert.equal(B7.filter(x=>classifyStall(x,hypothetical)==='DEQUEUE_OR_ATTEMPT_UNPROVED').length,835);
});
test('attributed first failure requires observed attempt; recipe, host, robots, budget and proof distinguished',()=>{
  const x={search:'queued',attemptObserved:true};
  for (const [flag,reason] of Object.entries({refusedBudget:'BUDGET_REFUSAL',robotsBlocked:'ROBOTS_HOLD',recipeMissing:'CONFIG_RECIPE_MISSING',hostRejected:'HOST_SCOPE_HOLD',candidateReturned:'CANDIDATE_PROOF_REQUIRED'})) {
    assert.equal(classifyStall({...x,[flag]:true},hypothetical),reason);
    assert.equal(classifyStall({...x,[flag]:true,attemptObserved:false},hypothetical),'DEQUEUE_OR_ATTEMPT_UNPROVED');
  }
  assert.equal(classifyStall(x,hypothetical),'ATTEMPT_OUTCOME_UNKNOWN');
});
