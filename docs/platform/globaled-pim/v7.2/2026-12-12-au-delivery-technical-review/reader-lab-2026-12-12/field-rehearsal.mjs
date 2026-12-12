// Admin QA only. No API, database, engine change, network or credential.
// Use Node 24+ from Pilot root. With no argument runs synthetic cases.
// Optional stdin is one private JSON object as described in the review.
// Pin the actual reader source before comparison. Never run a writer from these results.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {pathToFileURL} from 'node:url'
import {resolve} from 'node:path'
const loadReader = name => import(pathToFileURL(resolve('supabase/functions/coverage-sweep',name+'.ts')))
const {readIntakesV2} = await loadReader('ondemand')
const {aerHeadingSectionRead} = await loadReader('aer-table-map')
const config = JSON.parse(readFileSync(new URL('reader-deltas.json',import.meta.url),'utf8'))
const {melbourne:mel,sydney:syd} = config
const expand = (m,c) => ({...m,
  patterns:{...m.patterns,intakes:[...m.patterns.intakes,...c.append['patterns.intakes']]},
  year_context:[...m.year_context,...c.append.year_context]})
const normal = str => str.replace(/\s+/g,' ').trim()
const keys = rows => rows.map(x=>JSON.stringify([x.period,x.year,x.date,x.campus,x.kind,normal(x.quote)])).sort()
const compare = (a,b) => JSON.stringify(keys(a))===JSON.stringify(keys(b))
const read = (t,m,u) => readIntakesV2(t,m,mel.base.year,u)
// CORE_BEGIN
function replay(pages,base) {
  const next=expand(base,mel), candidates=[], counts={}
  const mark = k => {counts[k]=(counts[k]||0)+1}
  const seen = new Set()
  for (const p of pages) {
    if(seen.has(p.ev)||p.cut!=='false'||!p.h||!p.txt||!Array.isArray(p.original)) throw Error('Invalid fixture '+p.ev)
    seen.add(p.ev)
    const before=read(p.txt,base,p.url), after=read(p.txt,next,p.url)
    if(before.status!==p.outcome||!compare(before.rows,p.original)) throw Error('Baseline drift '+p.ev)
    if(p.intl!=='true'||!p.txt.includes(base.page_view.marker)) {
      if(after.rows.length) throw Error('Wrong audience match '+p.ev)
      mark('wrong_view');continue
    }
    if(p.outcome==='read') {
      if(!compare(after.rows,p.original)) throw Error('Positive regression '+p.ev)
      mark('retained_positive');continue
    }
    const block=p.txt.split(/UPCOMING INTAKES AND KEY DATES/i)[1]?.split(/\nHow to apply/i)[0]||''
    if(!block) throw Error('Profile changed '+p.ev)
    if(after.rows.length) {
      if(/no mid-year|exclud|except for|specialisations|not available|not offered|no scheduled|suspended|withdrawn/i.test(block)) throw Error('Scope exception '+p.ev)
      if(!/CRICOS code:\s*(?:[0-9]{6}[A-Z]|[0-9]{7})\b/i.test(p.txt)) throw Error('Needs identity '+p.ev)
      if(!/^https:\/\/study\.unimelb\.edu\.au\/find\/courses\/[^/]+\/[^/]+\/how-to-apply\/?(?:[?#]|$)/i.test(p.url)) throw Error('Unexpected URL family '+p.ev)
      mark('candidate_pages')
      for(const r of after.rows) {
        if(!r.date||r.year!==mel.base.year||!r.date.startsWith(r.year+'-')||!r.quote.includes(String(r.year))||
          !normal(block).includes(normal(r.quote))||!Number.isFinite(Date.parse(r.date))||
          new Date(r.date).toISOString().slice(0,10)!==r.date) throw Error('Insufficient date proof '+p.ev)
        if(r.kind==='month'&& !new RegExp('\\b'+new Date(r.date).toLocaleString('en-AU',{month:'long',timeZone:'UTC'})+'\\b','i').test(r.quote)) throw Error('Month mismatch')
        mark(r.kind)
        candidates.push({ev:p.ev,sha:p.h,period:r.period,kind:r.kind,quote:r.quote,dt:r.date})
      }
    } else if(/no scheduled dates or intakes/i.test(block)) mark('no_scheduled_now')
    else if(/2028 intake/i.test(block)) mark('other_edition')
    else if(/study period begins/i.test(block)) mark('other_identity_or_mode')
    else if(/specialisations/i.test(block)) mark('scope_exception')
    else mark('need_explicit_period_year')
  }
  return {counts,candidates}
}
// CORE_END
function sydney(p,expect) {
  if(p.id!==expect.evidence||p.content_hash!==expect.hash) throw Error('Unexpected evidence')
  if(!/International students,\s*2027 entry/i.test(p.txt)) return {hold:'audience'}
  if(!p.txt.match(/CRICOS:\s*([0-9]{6}[A-Z]|[0-9]{7})\b/i)?.[1] || p.txt.match(/CRICOS:\s*([0-9]{6}[A-Z]|[0-9]{7})\b/i)[1]!==expect.cricos) return {hold:'identity'}
  const a=aerHeadingSectionRead(p.txt,syd.parsed)
  return {rows:a.answer.rows,reason:a.reason}
}
const base={patterns:{intakes:[]},year_context:[],calendar:{year:2027,months:{March:'semester 1',July:'semester 2'},periods:{'semester 1':'2027-03-01','semester 2':'2027-07-26'}}}
const proposed=expand(base,mel)
const tests=[
  ['2027 Start Year (March intake) applications due 2 January 2027',['2027-03-01']],
  ['Mid-Year 2027 (July intake) - applications close 31 May 2027',['2027-07-26']],
  ['Start-year intake study period begins 22 February 2027',['2027-02-22']],
  ['Start-year intake application close date 1 February 2027',[]],
  ['Start year (March intake) applications due 2 January 2027',[]],
  ['Mid-year 2027 (July intake) applications due 31 May 2027\nPlease note that there is no mid-year entry for the following specialisations',[]],
  ['Start-year 2027 (February intake) applications due 2 January 2027',[]],
  ['Start-year 2027 (July intake) applications close 31 May 2027',[]],
  ['No Mid-year 2027 (July intake) applications due 31 May 2027',[]],
  ['Start year (February 2028 intake) due date announced 8 March 2027',[]],
  ['2028 Mid Year (July intake) applications due 31 May 2027',[]],
  ['Term 1 intake study period begins 18 January 2027',[]],
  ['2027 Mid Year (July intake) applications due\n2027 Mid Year (July intake) applications due',['2027-07-26']]
]
for(const [txt,ds] of tests) assert.deepEqual(read(txt,proposed).rows.map(r=>r.date),ds)
console.log('Synthetic date checks',tests.length)
if(process.argv.includes('--stdin')){
  const f=JSON.parse(readFileSync(0,'utf8'))
  if(!f.melbourne&&!f.sydney) throw Error('No fixtures')
  if(f.melbourne) {
    const {m,pages,base_hash}=f.melbourne
    assert.equal(base_hash,mel.base.mapping_jsonb_text_sha256)
    assert.equal(pages.length,144)
    const z=replay(pages,m)
    assert.equal(z.counts.retained_positive,39)
    assert.equal(z.counts.wrong_view,30)
    assert.equal(z.counts.candidate_pages,19)
    assert.equal(z.candidates.length,25)
    console.log('Melbourne',z.counts)
    if(process.argv.includes('--private-results')) console.log(JSON.stringify(z.candidates))
  }
  if(f.sydney) {
    const pos=sydney(f.sydney.find(p=>p.id===syd.positive.evidence),syd.positive)
    const neg=sydney(f.sydney.find(p=>p.id===syd.negative.evidence),syd.negative)
    assert.equal(neg.hold,'identity')
    assert.equal(pos.rows.length,1)
    assert.equal(pos.rows[0].kind,'prior_qualification')
    assert.match(pos.rows[0].quote,/should have a bachelor's degree or higher/)
    assert.doesNotMatch(pos.rows[0].quote,/diploma|English language/i)
    console.log('Sydney: one prior qualification and one identity hold')
  }
}
