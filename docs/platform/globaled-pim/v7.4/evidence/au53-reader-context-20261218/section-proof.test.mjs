import test from 'node:test'
import assert from 'node:assert/strict'
import {sectionProof} from './section-proof.mjs'
import layout from './section-layout.json' with {type:'json'}
const target={code:'010101A',terms:['Semester 2'],start:'2027-08-16'}
const term='Semester 2 — 16 Aug 2027'
const card=[layout.open+'Example campus.',layout.table+' (Example)',term,layout.stop[0],layout.identity,target.code,layout.close].join('\n')
const run=(s,x=target)=>sectionProof(s,layout,x)
test('literal scope, no provider branches, exact printed rows and stable ordinal',()=>{
 assert.equal(run(card).proof.rows[0].line,3)
 assert.equal(run(card.replace(term,'Midyear — 21 Jun 2027\n'+term)).proof.rows[0].line,4)
 assert.equal(run(card.replace(term,term+'\n'+term)).proof.rows.length,1)
 assert.ok(run(card+'\n'+layout.open+'Example campus.').proof)
 assert.ok(run(card.replace(term,term+'\nTrimester 3 — 16 Aug 2027'),{...target,terms:['Semester 2','Trimester 3']}).proof)
})
test('no cross-section, conflicting, wrong year, truncated or conditional proofs',()=>{
 for(const text of [card.replace(layout.open,'Domestic'),card.replace(term,'Semester 1 — 22 Feb 2027'),
   term+'\n'+card.replace(term,'Semester 1 — 22 Feb 2027'),card.replace(term,term+'\nSemester 2 — 23 Aug 2027'),
   card.replace('2027','2026'),card.replace(layout.close,''),card.replace(target.code,'010101B'),
   card.replace(term,term+'\nNote: only applicable to a pathway'),card+'\n'+card,
   card.replace(term,term+'\nUnknown row'),card.replace(term,'Midyear — 16 Aug 2027')])
   assert.ok(run(text).hold)
 assert.ok(run(card,{...target,terms:['Semester 2','Trimester 3']}).hold)
})
