import assert from 'node:assert/strict'
import {partition,nextStep,deadlineDraft} from './maintenance.mjs'
import fs from 'node:fs'
import {scopedDeadlineRows} from './reader.mts'
const board=fs.readFileSync(new URL('./AU53-context.csv',import.meta.url),'utf8').trim().split(/\r?\n/).slice(1)
assert.equal(new Set(board.map(l=>l.split(',')[0])).size,53)
let pairs=0
for (const line of board) {
 const [provider,f,i]=line.split(',')
 const active=[], tasks=[]
 for (const [module,version] of [['fees',f],['intakes',i]]) {
  if(version) active.push({provider,module,version,digest:'fixture-'+version,view:module})
  tasks.push({provider,module,view:module,key:provider+'-course',gate:'fixture',image:'v1',approved:true,
    year:2027,role:'official',evidence:'page',hash:'hash'})
 }
 const {groups,held}=partition([...tasks,...tasks.filter(t=>active.some(a=>a.module===t.module))],active)
 assert.equal(groups.length,active.length)
 assert.equal(held.length,2-active.length)
 for(const g of groups){
   assert.equal(g.version,g.module==='fees'?f:i)
   assert.equal(g.items.length,1)
   const prior={item:g.items[0].item,signed:true,actualImage:'v1'}
   const t=tasks.find(t=>t.module===g.module)
   const replay=change=>partition([{...t,prior,...change}],active).groups[0].items[0].reuse
   assert.ok(replay({}))
   for(const edit of [{gate:'g2'},{hash:'h2'},{image:'v2'},{key:'other'},{year:2028},{prior:{...prior,signed:false}}])assert.equal(replay(edit),false)
   assert.equal(partition([{...t,view:'wrong'}],active).groups.length,0)
   assert.equal(partition([t],[...active,...active]).groups.length,0)
   pairs++
 }
}
assert.equal(pairs,78)
const cfg={intakes:{date_formats:['FMDD FMMonth YYYY']},deadline:{due_phrases:['applications? due']}}
const cases=[
 {text:'Mid-Year 2027 (July intake) - applications close 31 May 2027',qualified:true,month:7,date:'2027-05-31'},
 {text:'Start-year (March 2027 intake) applications due 2 January 2027',qualified:true,month:3,date:'2027-01-02'},
 ...['Start year 2027 (February intake) applications close 2 January 2027','Mid-Year (July intake) - applications close 31 May 2027','Mid-Year 2027 (July intake) domestic - applications close 31 May 2027','Mid-Year 2027 (July 2026 intake) - applications close 31 May 2027','Applications close 31 May 2027'].map(text=>({text,qualified:false}))
]
const result=deadlineDraft(scopedDeadlineRows,cfg,cases,2027)
assert.equal(result.before,1);assert.equal(result.after,2)
assert.deepEqual(result.draft,['applications? due','- applications close'])
assert.equal(deadlineDraft(scopedDeadlineRows,cfg,cases.slice(0,2),2027).draft,null)
const x={key:'course:2027:offering',provider:'p',module:'fees',active:{version:4,digest:'r'},gate:'g',build:'b',dependencies:'d',source:{id:'source',hash:'h',approved:true},authorised:true}
const a=nextStep(x)
assert.equal(a.pass,1)
assert.equal(nextStep({...x,read:{signed:true,fingerprint:a.fingerprint,candidate:true,actualImage:'b'}}).action,'verify_existing_candidate')
assert.equal(nextStep({...x,protected:true}).action,'hold')
assert.equal(nextStep({...x,uncertainWrite:true}).reason,'reconcile_receipt')
assert.equal(nextStep({...x,attempts:[a.fingerprint]}).action,'hold')
const alt={provider:'p',key:x.key,module:'fees',approved:true,roleAllowed:true,id:'central',hash:'h2'}
const second=nextStep({...x,attempts:[a.fingerprint],alternates:[alt]})
assert.equal(second.pass,2)
assert.equal(nextStep({...x,attempts:[a.fingerprint],alternates:[{...alt,key:'wrong'}]}).action,'hold')
const third=nextStep({...x,attempts:[a.fingerprint,second.fingerprint],draft:{digest:'draft',parent:a.fingerprint,qualifiedForShadow:true}})
assert.equal(third.action,'shadow_only');assert.equal(third.pass,3)
assert.equal(nextStep({...x,attempts:[a.fingerprint,second.fingerprint,third.fingerprint]}).reason,'pass_budget_exhausted')
console.log('PASS: 53 providers, 78 active fee/intake contexts, 28 held contexts, deadline and recovery controls')
