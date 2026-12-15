// Guards: PC-V74-PARALLEL-01, F-OPS.07. Disposable fixture, not Pilot source.
// Supply exact pinned CoverageTelemetryView.jsx next to this file. Synthetic data only.
import test from 'node:test'
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
const source = readFileSync(new URL('./CoverageTelemetryView.jsx', import.meta.url), 'utf8')
const blob = createHash('sha1').update('blob '+Buffer.byteLength(source)+'\0'+source).digest('hex')
assert.equal(blob,'0b3eae2da0d215ea69de707613f35e7ebc0d4e4b')
const code = source.slice(source.indexOf('export const DOMAIN_ORDER='),source.indexOf('const signed=')).replaceAll('export ','')
const fromReport = new Function(code+';return fromReport')()
const expression=source.match(/const fb=fromReport\(r.data\);setD\((country\?\{.*?\}:fb)\)/)?.[1]
assert.ok(expression)
const existing=(r,country)=>new Function('fb','country','return '+expression)(fromReport(r),country)
const report={snapshot_date:'2026-12-15',countries:['AA','BB'],cells:[
  {country_code:'AA',fields:[{field:'fee',total:10,filled:8}]},
  {country_code:'BB',fields:[{field:'fee',total:90,filled:9}]}
]}
const proposed=(r,country)=>{
  if(!r || !Array.isArray(r.cells) || !r.snapshot_date) return {status:'unavailable'}
  const cells=country?r.cells.filter(c=>c.country_code===country):r.cells
  const data=fromReport({...r,cells})
  return {status:cells.length?'available':'scope_unavailable',data,
     displayedCountries:country?[country]:data.countries,source:'fallback',clockPrecision:'day',scope:country||'all'}
}
test('existing all-country legitimate control still sums 17/100',()=>{
  assert.deepEqual(existing(report,'').fields.map(f=>[f.filled,f.total]),[[17,100]])
})
test('existing selected AA grid reports 8/10 but field card incorrectly retains 17/100',()=>{
  const actual=existing(report,'AA')
  assert.deepEqual(actual.grid.map(g=>[g.country,g.filled,g.total]),[['AA',8,10]])
  assert.deepEqual(actual.fields.map(f=>[f.filled,f.total]),[[17,100]])
})
test('existing absent scope mislabeled via global cards while selected grid is empty',()=>{
  const actual=existing(report,'CC')
  assert.equal(actual.grid.length,0)
  assert.equal(actual.fields[0].total,100)
})
test('proposal filters source cells before aggregation; AA and BB both exact',()=>{
  for(const [c,filled,total] of [['AA',8,10],['BB',9,90]]){
    const x=proposed(report,c)
    assert.deepEqual(x.data.fields.map(f=>[f.filled,f.total]),[[filled,total]])
    assert.deepEqual(x.displayedCountries,[c])
    assert.equal(x.clockPrecision,'day')
  }
})
test('proposal preserves all-country control and keeps no-recorded-scope distinct from zero',()=>{
  assert.equal(proposed(report,'').data.fields[0].total,100)
  assert.equal(proposed(report,'CC').status,'scope_unavailable')
  assert.equal(proposed({snapshot_date:'2026-12-15'},'AA').status,'unavailable')
})
test('same denominator and count can hide removal/replacement; exact stable membership needed',()=>{
  const before=[{id:'a',complete:true},{id:'b',complete:false}]
  const after=[{id:'a',complete:true},{id:'c',complete:false}]
  assert.equal(before.length,after.length)
  assert.equal(before.filter(x=>x.complete).length,after.filter(x=>x.complete).length)
  assert.notDeepEqual(before.map(x=>x.id).sort(),after.map(x=>x.id).sort())
})
test('owner-reported clocks and denominators: excess arithmetic only, no retirement attribution',()=>{
  assert.equal(36297-35480,817)
  assert.equal(36182-35480,702)
  assert.equal(817-702,115)
  // Data source clocks differ and no stable membership is included. Arithmetic != cohort proof.
})

// Queues & yield error-path fixture. Supply the pinned IntegrationQueue.jsx too.
const queue = readFileSync(new URL('./IntegrationQueue.jsx', import.meta.url), 'utf8')
assert.equal(createHash('sha1').update('blob '+Buffer.byteLength(queue)+'\0'+queue).digest('hex'),'f160433ca3fcb8f986c4b450a10242f83dd266a6')
const callback=queue.match(/\.then\(\(\{data,error\}\)=>\{(if\(!live\)return;if\(error\)\{onError\?\.\(plainError\(error\)\);setY\(\{lanes:\[\]\}\)\}else setY\(data\|\|\{lanes:\[\]\}\))\}\)/)?.[1]
assert.ok(callback)
const resolveYield=({data,error})=>{
  let view, notice
  new Function('live','data','error','onError','plainError','setY',callback)(true,data,error,e=>{notice=e},e=>e.code,v=>{view=v})
  return {view,notice}
}
test('yield transport failure resolves state to identical empty lanes as a successful empty read',()=>{
  const err=resolveYield({error:{code:'57014'}}), ok=resolveYield({data:{lanes:[]}})
  assert.deepEqual(err.view,ok.view)
  assert.equal(err.notice,'57014')
  assert.equal(ok.notice,undefined)
})
test('yield null response also becomes empty lanes, so no lane data must not be counted as zero',()=>{
  assert.deepEqual(resolveYield({data:null}).view,{lanes:[]})
})
test('valid yield control keeps lane and window without inventing counts',()=>{
  const data={window_hours:24,lanes:[{lane:'fixture',stages:{published:null,read_completely:5}}]}
  assert.deepEqual(resolveYield({data}).view,data)
})
