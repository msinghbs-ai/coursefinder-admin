import { test } from 'node:test';
import assert from 'node:assert/strict';
// Offline interface proposal only; not production code or a database rehearsal.
// Input must be a current, source-backed snapshot, revalidated under the existing write fence.
function reconcile(x) {
  const next = {...x};
  if (!x.fresh || !x.active || !x.eligible || x.locked || x.validLink || x.confirmedException || x.paused || x.otherOwner) return next;
  if (x.scope === 'E1' && x.kind === 'no_page' && x.outcome === 'confirmed_auto' && ['queued','found','blank'].includes(x.search)) {
    next.outcome = 'reopened';
    next.disposition = ({queued:'SEARCH_PENDING',found:'CANDIDATE_IDENTITY_REQUIRED',blank:'SEARCH_STATE_UNKNOWN'})[x.search];
  }
  if (x.scope === 'E2' && x.search === 'blank' && !x.outcome && !x.enrolled && x.currentRouteConfirmed) {
    next.enrolled = true; next.search = 'queued'; next.disposition = 'ENROLLED';
  }
  return next;
}
const base = {fresh:true,active:true,eligible:true,kind:'no_page',outcome:'confirmed_auto',enrolled:true,scope:'E1'};
const rows = [['queued',417],['found',64],['blank',3]].flatMap(([search,n])=>Array.from({length:n},(_,i)=>({...base,key:`${search}-${i}`,search})));
const enrol = Array.from({length:9},(_,i)=>({...base,key:`registration-${i}`,scope:'E2',search:'blank',outcome:null,enrolled:false,currentRouteConfirmed:true}));
const controls = Array.from({length:52},(_,i)=>({...base,key:`consistent-${i}`,search:'none'}));
const confirmed = Array.from({length:38},(_,i)=>({...base,key:`human-${i}`,search:'queued',outcome:'confirmed',confirmedException:true}));
const protectedCases = ['locked','validLink','confirmedException','paused','otherOwner'].map(k=>({...base,key:k,search:'found',[k]:true}));
protectedCases.push({...base,key:'stale',search:'found',fresh:false},{...base,key:'inactive',search:'queued',active:false},{...base,key:'conjoint',search:'found',kind:'conjoint'},{...enrol[0],key:'route-unconfirmed',currentRouteConfirmed:false});
function changed(before,after) { return before.filter((r,i)=>JSON.stringify(r)!==JSON.stringify(after[i])).length; }
test('E1 fixture: 484 reconciled, 64 candidates not bindings, blank stays explicit',()=>{const a=rows.map(reconcile);assert.equal(changed(rows,a),484);assert.equal(a.filter(r=>r.disposition==='CANDIDATE_IDENTITY_REQUIRED').length,64);assert.equal(a.filter(r=>r.disposition==='SEARCH_PENDING').length,417);assert.equal(a.filter(r=>r.disposition==='SEARCH_STATE_UNKNOWN').length,3);assert.equal(a.filter(r=>r.validLink).length,0);assert.deepEqual(a.map(reconcile),a)});
test('E2 fixture: nine eligible absent keys enrol once; no requeue',()=>{const a=enrol.map(reconcile);assert.equal(changed(enrol,a),9);assert.equal(a.filter(r=>r.enrolled&&r.search==='queued').length,9);assert.deepEqual(a.map(reconcile),a)});
test('controls: preserve 52 consistent automatic, 38 human and nine extra protection cases',()=>{const a=[...controls,...confirmed,...protectedCases];assert.deepEqual(a.map(reconcile),a)});
test('a found page is never bound even with positive evidence; admission stays with D74',()=>{const x={...base,search:'found',identityProven:true};assert.equal(reconcile(x).validLink,undefined)});
