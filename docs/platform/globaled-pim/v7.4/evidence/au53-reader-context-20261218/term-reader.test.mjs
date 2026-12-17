import test from 'node:test'
import assert from 'node:assert/strict'
import {extractTerm,shadowTerm} from './term-reader.mjs'
import cfg from './term-layout.json' with {type:'json'}
const term='Semester 1'
const line='Semester 1 2027: 1st December 2026 (11:55pm Australian Eastern Daylight Time)'
const text='Application deadline\n'+line
const run=s=>extractTerm(s,cfg,term,2027)
function fixture(){
 const target={id:'i',course:'c',provider:'p',label:'February',year:2027,term,start:'2027-02-22',
   deadline:null,expected:'2026-12-01',guard:'clear',exceptionsCleared:true}
 const source={id:'s',provider:'p',course:'c',verified:true,audience:'international',edition:2027}
 const calendar={id:'cal',independent:true,verified:true,provider:'p',term,year:2027,start:target.start,
   approvedAlias:'February',audience:'international'}
 return {text,cfg,term,year:2027,source,target,calendar,asOf:'2026-11-01',siblings:[{...target,active:true}]}
}
test('ordinal and heading scope',()=>{
 assert.equal(run(text).row.deadline,'2026-12-01')
 assert.equal(run(text+'\nAcceptance deadline\n'+line.replace('1st','2nd')).row.deadline,'2026-12-01')
 assert.equal(run(text+'\n'+line).row.deadline,'2026-12-01')
 assert.equal(shadowTerm(fixture()).row.intakeId,'i')
})
for(const [reason,x] of Object.entries({
 domestic:'Domestic students\n'+text,tail:text+' for domestic applicants',conflict:text+'\n'+line.replace('1st','2nd'),
 wrongEdition:text.replace('2026','2024'),badOrdinal:text.replace('1st','1th'),
 invalidDate:text.replace('1st December','30th February'),otherYear:text.replace('2027','2028'),
 otherHeading:'Acceptance deadline\n'+line,empty:'Application deadline',late:text+' (late round)',
 condition:text+'\nConditional on additional assessment'
}))test('reject '+reason,()=>assert.ok(run(x).hold))
test('independent calendar, audience, exact match and controls',()=>{
 for(const change of [x=>delete x.calendar,x=>x.calendar.independent=false,x=>x.calendar.id=x.source.id,
   x=>x.calendar.approvedAlias='July',x=>x.source.audience=null,x=>x.target.guard='locked',
   x=>x.source.edition=2026,x=>x.siblings.push({...x.siblings[0],id:'i2'}),x=>x.siblings=[],
   x=>x.target.deadline=x.target.expected,x=>x.asOf='2026-12-18',x=>x.target.expected='2026-12-03']){
    const x=fixture();change(x);assert.ok(shadowTerm(x).hold)
 }
})
test('inline date exact term and start, early marker needs independent proof',()=>{
 const x=fixture()
 x.term=x.target.term=x.target.label='Trimester 2'
 x.siblings[0].start=x.target.start='2027-06-21'
 x.target.expected='2027-06-11';delete x.calendar
 x.text='Intake Trimester 2 Application Closing Date 11 June 2027 Trimester Start Date 21 June 2027'
 assert.equal(shadowTerm(x).row.deadline,x.target.expected)
 assert.equal(shadowTerm({...x,text:x.text.replace('21 June','22 June')}).hold,'term_or_start')
 x.text=x.text.replace('2027 Trimester','2027* Trimester')
 assert.equal(shadowTerm(x).hold,'footnote')
 x.source.earlyClosingVerified=true
 assert.ok(shadowTerm(x).row.early)
})
