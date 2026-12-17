import test from 'node:test'
import assert from 'node:assert/strict'
import {recogniseTemplate} from './templates.mjs'

const scope={provider:'a',role:'course',view:'international',year:2027}
const read=(text,patch={})=>recogniseTemplate({...scope,text,...patch})
const sample='Degree A\nIntake\nMarch\nIELTS 6.5\nIndicative first-year fee AUD$50,720\nTotal course fee $100,000'

test('same layout across different course text, punctuation, row counts and values',()=>{
  const a=read(sample)
  const b=read('Degree B\r\n# Intake\r\nJuly\nIELTS 7\n First year fee: $9500\nTotal course fee $25000\nTotal course fee $30000')
  assert.equal(a.fingerprint,b.fingerprint)
  assert.deepEqual(a.fields,['intakes','ielts','fees'])
  assert.equal(a.mode,'hint_only')
  assert.ok(!JSON.stringify(a).includes('50,720'))
})
test('role, audience scope, year and provider remain isolated',()=>{
  for (const patch of [{role:'schedule'},{provider:'b'},{view:'domestic'},{year:2026}]) {
    const a=read(sample), b=read(sample,patch)
    assert.equal(a.family,b.family)
    assert.notEqual(a.fingerprint,b.fingerprint)
  }
})
test('application and event dates do not imply commencement',()=>{
  assert.deepEqual(read('Open day 21 January\nStart year 2027 (February intake) applications close 2 January 2027\nJuly intake applications due 31 May').fields,['deadlines'])
  assert.deepEqual(read('Term 1 intake application close date 4 January\nTerm 1 intake study period begins 18 January').fields,['deadlines','intakes'])
})
test('period and section order distinguish layouts',()=>{
  assert.equal(new Set(['Annual tuition fee','Tuition fee per semester','First year fee','Total course fee'].map(s=>read(s).fingerprint)).size,4)
  assert.notEqual(read('IELTS\nAcademic entry requirements').fingerprint,read('Academic entry requirements\nIELTS').fingerprint)
  assert.deepEqual(read('Academic entry requirements\nYou must hold a bachelor’s degree').fields,['entry'])
})
test('no shared fingerprint on insufficient input',()=>{
  for(const item of [read(sample,{provider:null}),read(sample,{year:'2027'}),read(''),read('Find a course\nFees & scholarships\nHow to apply'),read('x'.repeat(1_000_001)),recogniseTemplate(null)]) {
    assert.equal(item.fingerprint,null)
    assert.deepEqual(item.fields,[])
  }
})
test('a previous-year teaser above a dedicated fee panel does not split the layout',()=>{
  const fees='IELTS 7\nFees (showing fees for international students)\nIndicative first year fee $40000'
  assert.equal(read('2026 first year fee $38000\r\n'+fees).fingerprint,read(fees).fingerprint)
})
