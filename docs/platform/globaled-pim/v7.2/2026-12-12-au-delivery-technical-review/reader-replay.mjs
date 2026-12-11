// Independent QA only. From Pilot root run node path/to/reader-replay.mjs (Node 24+).
// Optional private fixture: pass a local JSON path with {m: baseline mapping, s: [{ev,intl,outcome,snippets}]}.
// No database access, no real Firecrawl or HTTP request, no activation. Label matches are leads only.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {pathToFileURL} from 'node:url'
import {resolve} from 'node:path'
const src = 'supabase/functions/coverage-sweep/'
const {readIntakesV2} = await import(pathToFileURL(resolve(src+'ondemand.ts')))
const {fcClient} = await import(pathToFileURL(resolve(src+'firecrawl.ts')))
const oldFetch = globalThis.fetch
const sent = []
globalThis.fetch = async (_url, init) => {
  sent.push(JSON.parse(init.body))
  return Response.json({success:true,data:{rawHtml:'<p>synthetic</p>',metadata:{statusCode:200}}})
}
try {
  const client=fcClient({headers:{},log:async()=>{}})
  for (const fresh of [true,false]) {
    await client.scrape({url:'https://example.invalid/',formats:['rawHtml']},
      {use_case:'ondemand_page_capture',fresh},{timeoutMs:5000})
  }
  assert.equal(sent.length,2)
  assert.notEqual(sent[1].maxAge,0,'do not force freshness on ordinary reads')
  console.log('Resolved wire payloads, no profile',sent)
} finally {globalThis.fetch=oldFetch}

// Config delta candidate ONLY, for review against the exact stored international how-to-apply block.
// Explicit row-year only. The two additions must both be present. Never infer an intake year from a deadline.
// Hold if a page-year conflict, variant exclusion, provider/course/host/view mismatch or insufficient proof exists.
const re=String.raw`(?:^|\n)[ \t]*(?:{year}[ \t]+(?:Start|Mid)[ -]year|(?:Start|Mid)[ -]year[ \t]+{year})[ \t]*\((?<month>February|March|July)[ \t]+intake\)`
const ctx={source:'text',re:re.replace('(?<month>','(?:')}
const pat={kind:'month',re}
const sample={patterns:{intakes:[]},year_context:[],
  calendar:{year:2027,scope:'main_teaching',months:{March:'semester 1',July:'semester 2'},
    periods:{'semester 1':'2027-03-01','semester 2':'2027-07-26'}}}
function extend(m) {
  return {...m,patterns:{...m.patterns,intakes:[...m.patterns.intakes,pat]},year_context:[...m.year_context,ctx]}
}
const read=(s,m=extend(sample))=>readIntakesV2(s,m,2027).rows
const checks=[
  ['2027 Start Year (March intake)', ['2027-03-01']],
  ['Mid-Year 2027 (July intake)', ['2027-07-26']],
  ['Start-year 2027 (February intake)', [null]],
  ['Start year (February intake) applications due 2 January 2027', []],
  ['Start year (February 2028 intake) due date announced 8 March 2027', []],
  ['No Mid-year 2027 (July intake)', []],
  ['2027 Mid Year (July intake)\n2027 Mid Year (July intake)', ['2027-07-26']],
  ['2027 Start Year (March intake)\n2027 Mid Year (July intake)', ['2027-03-01','2027-07-26']]
]
for (const [s,ds] of checks) assert.deepEqual(read(s).map(r=>r.date),ds)
console.log('Synthetic extraction checks passed:',checks.length)
console.log('Candidate append only, not a full mapping',JSON.stringify({year_context:ctx,'patterns.intakes':pat}))
if (process.argv[2]) {
  const {m,s}=JSON.parse(readFileSync(process.argv[2],'utf8'))
  const misses=s.filter(x=>x.intl==='true'&&x.outcome==='no_match')
  const counts={pages:0,labels:0,undated:0}
  for (const x of misses) {
    const block=x.snippets.join('\n')
    const before=read(block,m), after=read(block,extend(m))
    const added=after.filter(r=>!before.some(b=>b.period===r.period&&b.year===r.year&&b.campus===r.campus))
    if(!added.length) continue
    counts.pages++
    counts.labels+=added.length
    counts.undated+=added.filter(r=>!r.date).length
    console.log(x.ev,added.map(r=>[r.period,r.date,r.year_basis]))
  }
  console.log('Partial text replay only, not eligible admissions',misses.length,counts)
}
// A red assertion on the baseline is the expected reproduction. The patched client must pass.
assert.equal(sent[0].maxAge,0,'Explicit freshness is lost when no format profile resolves')
