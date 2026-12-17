import test from 'node:test'
import assert from 'node:assert/strict'
import layout from './english-layout.json' with {type:'json'}
import {readBands,compareBands} from './english-tab.mjs'
const line='IELTS Academic English: Minimum score of 7.0 overall (writing 7.0; speaking 6.5; reading 6.5; listening 6.5)'
const read=s=>readBands(s,layout)
const expected={overall:7,writing:7,speaking:6.5,reading:6.5,listening:6.5}
const binding={authorised:true,exactCourse:true,audienceProved:true,currentEdition:true,conditionCleared:true,
  guard:'clear',applyState:'none',courseId:'a',courseIds:['a']}
const compare=x=>compareBands({binding,expected,reads:[read(line)],retained:null,...x})
test('both labels, asymmetric writing score and named band order',()=>{
 for(const s of [line,line.replace('English:','English test:'),line.replace('writing 7.0; speaking 6.5','speaking 6.5; writing 7.0')])
   assert.deepEqual(read(s).candidate,expected)
})
test('no invented scores, conditional tails, duplicates or silent rounding',()=>{
 for(const s of ['IELTS -',line.replace('reading','speaking'),line.replace('; listening 6.5',''),
  line.replace('writing 7.0','writing 7.3'),line.replace('7.0 overall','0 overall'),
  line+' if eligible',line+'\n'+line.replace('7.0 overall','8 overall')])assert.ok(read(s).hold)
})
test('only missing components can progress',()=>{
 assert.equal(compare({}).kind,'first_fill')
 assert.equal(compare({retained:expected}).kind,'equal')
 assert.deepEqual(compare({retained:{...expected,listening:null}}).missing,['listening'])
 assert.equal(compare({retained:{...expected,overall:6}}).hold,'existing_conflict')
 assert.equal(compare({retained:{overall:7}}).hold,'unknown_existing')
 assert.ok(compare({reads:[read(line),read(line.replace('writing 7.0','writing 6.5'))]}).hold)
})
test('shared and uncertain inputs fail independently of score matches',()=>{
 for(const delta of [{courseIds:['a','b']},{courseIds:['b']},{exactCourse:false},{audienceProved:false},
   {currentEdition:false},{conditionCleared:false},{guard:'locked'},{applyState:'unknown'}])
   assert.equal(compare({binding:{...binding,...delta}}).hold,'binding')
})
