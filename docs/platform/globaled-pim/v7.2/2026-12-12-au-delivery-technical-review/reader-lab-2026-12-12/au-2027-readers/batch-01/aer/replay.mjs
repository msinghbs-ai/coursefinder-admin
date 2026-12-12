// Offline only. From this folder, use Node 24+ and an unmodified checkout of the pinned Pilot commit.
// node replay.mjs /path/to/supabase/functions/coverage-sweep/aer-table-map.ts /path/to/private-page-export.json
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {pathToFileURL} from 'node:url'
import {resolve} from 'node:path'
import {createHash} from 'node:crypto'
const [src,file]=process.argv.slice(2)
assert(src && file,'Specify the pinned Pilot reader and the local page export')
const {aerHeadingSectionRead:read,aerTableMappingProblem:problem}=await import(pathToFileURL(resolve(src)))
const load=f=>JSON.parse(readFileSync(f,'utf8').replace(/^\uFEFF/,''))
const meta=load('manifest.json'),rules=load('drafts.json'),exported=load(file)
const inputs=new Map(exported.map(x=>[x.cid,x]))
assert.equal(inputs.size,exported.length)
assert.equal(inputs.size,meta.length)
const hash=s=>createHash('sha256').update(s).digest('hex')
const counts={},results=[]
for (const r of rules){
 const m=r.mapping
 assert.equal(r.baseline,null)
 assert.equal(problem(m),null)
 assert.equal(r.arguments.p_provider,meta.find(x=>x.pid===r.arguments.p_provider)?.pid)
 const title=m.section.start[0],stop=m.section.stop[0],trigger=m.section.kinds[0].contains[0]
 const phrases=[title,trigger,stop]
 const valid=read(phrases.join('\n'),m).answer.rows
 assert.equal(valid.length,1)
 assert.equal(read([trigger,stop].join('\n'),m).answer.rows.length,0)
 assert.equal(read([title,stop,trigger].join('\n'),m).answer.rows.length,0)
 assert.equal(read([title,'IELTS '+trigger,stop].join('\n'),m).answer.rows.length,0)
 assert.equal(read([title,trigger,trigger,stop].join('\n'),m).answer.rows.length,1)
 const excess=read([title,...Array(m.section.max_lines+1).fill('No such evidence'),trigger,stop].join('\n'),m)
 assert.equal(excess.answer.rows.length,0)
 assert(excess.dropped.some(x=>x.reason==='over_row_limit'))
 counts[r.name]={tested:0,sectionHits:0,editionReview:0,yearUnproved:0,otherHolds:0,noMatch:0,reviewLines:0}
}
for(const item of meta){
 const x=inputs.get(item.cid)
 assert.equal(x.pid,item.pid)
 assert.equal(x.eid,item.evidence_id)
 assert.equal(typeof x.body,'string')
 assert.equal(hash(x.body),item.text_sha256)
 const rule=rules.find(r=>r.arguments.p_provider===x.pid)
 const m=rule.mapping
 const result=read(x.body,m)
 const lines=x.body.split(/\n+/).map(l=>l.replace(/\s+/g,' ').trim()).filter(Boolean)
 const rows=result.answer.rows
 assert(rows.every(y=>lines.some(t=>t.includes(y.quote))))
 assert(rows.every(y=>y.min_grade==null && y.min_entry_score==null))
 const clipped=rows.some(y=>!lines.includes(y.quote))
 const over=result.dropped.some(y=>y.reason==='over_row_limit')
 const risk=rows.some(y=>/\b(?:domestic|IELTS|TOEFL|not eligible|exempt|indigenous)\b/i.test(y.quote))
 const edition=/\bHandbook 2027\b/i.test(lines[0]) || lines.some(x=>/^International students,? 2027 entry$/i.test(x)) || lines.some(x=>/^Overview \(2027\)$/i.test(x))
 // The screen below classifies this review sample only. It is not a live reader or an admission gate.
 const status=item.fail||item.own!=='cricos'?'VIEW_OR_IDENTITY_HOLD':
   !rows.length?'NO_LINE':clipped||over||risk?'CONTEXT_HOLD':!item.has2027?'NO_2027_MARKER':
   edition?'CHECK_EDITION_AND_PATHWAY':'YEAR_UNPROVED'
 const stats=counts[rule.name]
 stats.tested++
 if(rows.length)stats.sectionHits++
 if(status==='CHECK_EDITION_AND_PATHWAY'){stats.editionReview++;stats.reviewLines+=rows.length}
 else if(status==='YEAR_UNPROVED')stats.yearUnproved++
 else if(status==='NO_LINE')stats.noMatch++
 else stats.otherHolds++
 results.push({code:item.code,cid:x.cid,status,lines:rows.length,clipped,over,risk,
  digest:hash(JSON.stringify(rows.map(y=>[y.kind,y.quote,y.pathway,y.joined_by])))})
}
console.log(JSON.stringify({counts,results},null,2))
