// Offline QA. Pipe {mapping,mapping_sha256,snapshot,copies:[...]} on stdin.
// No remote calls, saved pages, service writes or job submissions.
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import { resolve } from 'node:path'
import { pathToFileURL } from 'node:url'
const local = p => JSON.parse(readFileSync(new URL(p,import.meta.url),'utf8'))
async function pinned(name, sha) {
  const f=resolve(process.argv[2] || 'supabase/functions/coverage-sweep',name)
  const data=Buffer.from(readFileSync(f,'utf8').replace(/\r\n/g,'\n'))
  assert.equal(createHash('sha1').update('blob '+data.length+'\0').update(data).digest('hex'),sha)
  return import(pathToFileURL(f))
}
const {readFields}=await pinned('ondemand.ts','5db2733651b3e43a40af940c298adca11d0a4588')
const {feeChecks,printedIdentity}=await pinned('d74-proof.ts','4127d3fb279b560d1857a48c54e11eda9e565ed3')
const {mapping,mapping_sha256,snapshot,copies}=JSON.parse(readFileSync(0,'utf8'))
const rule=local('provider-rule.json'),patch=local('mapping.patch.json'),pins=local('validation.json')
assert.equal(mapping_sha256,pins.mapping_hash)
assert.equal(snapshot.rules_sha,pins.v12_snapshot)
assert.deepEqual(snapshot.fees.year_sources,['quote','mapping_year_context'])
assert.deepEqual(rule.p_value,['quote'])
const next={...mapping,fee:{...mapping.fee,...patch.fee},patterns:{...mapping.patterns,...patch.patterns}}
const proof={...snapshot,fees:{...snapshot.fees,year_sources:rule.p_value},rules_sha:pins.trial_rules}
const index=local('test-index.json')
assert.equal(copies.length,58)
assert.deepEqual([...new Set(copies.map(x=>x.id))].sort(),Object.keys(index).sort())
for(const x of copies){
  const e=index[x.id]
  assert.equal(x.content_hash,e.sha)
  assert.equal(x.evidence_sha256,e.sha)
  assert.equal(x.prepared_job,e.prepared_job)
  assert.equal(x.source_url,e.url)
  assert.equal(String(x.truncated),'false')
  const read=m=>readFields(x.prepared_text,m,2027,x.source_url,'')
  const a=read(mapping),b=read(next)
  assert.deepEqual(b,a)
  assert.equal(a.fee.amount,e.amount)
  assert.equal(printedIdentity(a,snapshot)?.code,e.code)
  const base=feeChecks(a,x.prepared_text,x.source_url,2027,snapshot)
  const trial=feeChecks(b,x.prepared_text,x.source_url,2027,proof)
  assert.equal(base.year_source,'mapping_year_context')
  assert.equal(base.checks.target_year,true)
  assert.equal(trial.year_source,null)
  assert.deepEqual(trial.checks,{...base.checks,target_year:false})
}
const row=copies.find(c=>index[c.id].code==='105478M' && index[c.id].amount===29640)
const fee=readFields(row.prepared_text,mapping,2027,row.source_url,'').fee
const checks=local('controls.json')
for(const c of checks.proof_only){
  const quote=(c.basis+' '+fee.quote).trim()
  const f={fee:{quote,year:c.year,amount:fee.amount},fee_period:'year',international_view:true}
  const got=feeChecks(f,'Start Date(s) February 2027\n'+quote,row.source_url,c.year,proof)
  assert.equal(got.checks.target_year,c.want,c.key)
}
const fragments={unmodified:fee.quote,
  injected_intake:fee.quote.replace('Annual Course','Start Date(s) February 2027 Annual Course'),
  domestic:fee.quote.replace('International Fees','Domestic Fees'),
  wrong_audience:fee.quote.replace('Annual Course','Domestic Fees Annual Course'),
  price_range:fee.quote+' - $39,000'}
for(const c of checks.reader_and_proof){
  const t='Start Date(s) February 2027\n'+fragments[c.key]
  const a=readFields(t,mapping,2027,row.source_url,''),b=readFields(t,next,2027,row.source_url,'')
  assert.equal(a.fee_status,c.base_status)
  assert.equal(b.fee_status,c.trial_status)
  assert.equal(feeChecks(a,t,row.source_url,2027,snapshot)?.checks.target_year??null,c.base_target)
  assert.equal(feeChecks(b,t,row.source_url,2027,proof)?.checks.target_year??null,c.trial_target)
}
console.log({copies:copies.length,before:58,after:0,controls:checks.proof_only.length+checks.reader_and_proof.length})
