// Disposable tests of the actual candidate helper extracted from JSX. No service calls or role claims.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {test} from 'node:test'
import {performance} from 'node:perf_hooks'
const source=readFileSync(new URL('./AdmissionDiagnosticsView.jsx',import.meta.url),'utf8')
const helpers=source.slice(source.indexOf('const listArgs='),source.indexOf('export default function AdmissionDiagnostics'))
const {listArgs,validateList,collectAttempts}=new Function(helpers+'\nreturn {listArgs,validateList,collectAttempts}')()
const w={from:'2026-12-07T01:00:00Z',until:'2026-12-14T01:00:00Z'}
const filters={course:'Q1',field:'intakes',writer:'any'}
const row=(trace,at='2026-12-14T00:00:00Z',extra={})=>({trace,at,field:'intakes',writer:'fast',queued_code:'Q1',...extra})
const a=row('ar:3'),b=row('ar:2'),c=row('ar:1','2026-12-13T23:00:00Z')
const page=(rows,total=3,limit=2,win=w)=>({view:'list',...win,total,limit,rows})
const shown=page([a,b]);const valid=[shown,page([c])]
async function perform(pages,displayed=shown,applied=filters){const requests=[];let i=0;const out=await collectAttempts(async args=>{requests.push(args);assert.ok(i<pages.length,'unexpected read');return pages[i++]},applied,w,displayed);return{out,requests}}
test('valid sibling and replay: same three trace IDs, same fixed query and exact cursor, no offset',async()=>{for(let i=0;i<2;i++){const {out,requests}=await perform(valid);assert.deepEqual(out,[a,b,c]);assert.deepEqual(requests[1],{view:'list',...filters,...w,after_at:b.at,after_trace:b.trace,limit:200})}})
test('draft field cannot replace applied course during paging or exports (source wiring and arguments)',async()=>{assert.match(source,/value=\{courseDraft\} disabled=\{busy\} onChange=\{e=>setCourseDraft/);assert.match(source,/const \{offset,\.\.\.filters\}=f,all=await collectAttempts/);assert.match(source,/const n=\{\.\.\.f,offset:i\*page\}/);assert.equal((await perform(valid)).requests[0].course,'Q1');assert.equal(listArgs({...filters,offset:12},w,null,2).offset,undefined)})
test('repeated page or duplicate within page fails closed',async()=>{await assert.rejects(perform([shown,shown]),/Repeated|excess/);await assert.rejects(perform([page([a,a]),page([c])]),/Repeated/);assert.throws(()=>validateList(page([a,b]),w,3,b,filters),/Repeated/)})
test('early empty and short page fail closed',async()=>{await assert.rejects(perform([shown,page([])]),/ended/);await assert.rejects(perform([page([a]),page([b,c])]),/ended/)})
test('changed count and changed window fail closed',async()=>{await assert.rejects(perform([shown,page([c],2)]),/window changed/);await assert.rejects(perform([shown,page([c],3,2,{...w,until:'2026-12-14T01:10:00Z'})]),/window changed/)})
test('malformed, out-of-window and excessive count/limit rows fail closed',async()=>{for(const row2 of [row('ar:1','bad'),row('ar:1','2026-12-15T00:00:00Z'),row('','2026-12-13T23:00:00Z')])await assert.rejects(perform([shown,page([row2])]),/invalid/);await assert.rejects(perform([shown,page([c,row('ar:0')])]),/excess/);await assert.rejects(perform([page([a,b],3,201)]),/invalid/)})
test('foreign course or field rejected; valid same-course fixture remains accepted',async()=>{await assert.rejects(perform([shown,page([row('ar:1',c.at,{queued_code:'Q2'})])]),/outside/);await assert.rejects(perform([shown,page([row('ar:1',c.at,{field:'fees'})])]),/outside/);assert.equal((await perform(valid)).out.length,3)})
test('equal-count swap affecting displayed trace rejected; unseen swap remains unknown',async()=>{const replacement=row('ar:0',c.at);await assert.rejects(perform([page([a,replacement]),page([c])]),/Displayed/);const out=await perform([shown,page([replacement])]);assert.deepEqual(out.out,[a,b,replacement]);assert.match(source,/membership_verified:false/);assert.match(source,/membership can change while reading/)})
test('zero is valid only for a valid empty response; missing total is not zero',async()=>{assert.deepEqual((await perform([page([],0)],page([],0))).out,[]);await assert.rejects(perform([page([],undefined)],{...shown,total:undefined}),/invalid/);assert.throws(()=>validateList({...shown,rows:null},w,3,null,filters),/invalid/)})
test('denied read propagates and never returns partial export',async()=>{let n=0;await assert.rejects(collectAttempts(async()=>{if(++n===1)return shown;throw Object.assign(Error('denied'),{code:'42501'})},filters,w,shown),{code:'42501'});assert.match(source,/setList\(null\);setWin\(null\);setCohort\(null\);setTrace\(''\);if\(e\?\.code==='42501'/)})
test('44,777 mock rows: bounded unique output, no service timing',async()=>{const n=44777,all=Array.from({length:n},(_,i)=>row('ar:'+String(n-i).padStart(5,'0')));let calls=0;const start=performance.now();const out=await collectAttempts(async()=>page(all.slice(calls*200,++calls*200),n,200),filters,w,page(all.slice(0,50),n,50));assert.equal(out.length,n);assert.equal(calls,224);console.log('fixture only:',Math.round(performance.now()-start),'ms,',calls,'mock pages')})
