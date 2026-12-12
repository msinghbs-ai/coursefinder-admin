// Offline review only. Supply a local copy of Pilot's ondemand.ts as argv[2].
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { createHash } from 'node:crypto'
import { resolve } from 'node:path'
import { pathToFileURL } from 'node:url'
const src = resolve(process.argv[2] || 'supabase/functions/coverage-sweep/ondemand.ts')
const source = readFileSync(src)
const blob = createHash('sha1').update('blob ' + source.length + '\0').update(source).digest('hex')
assert.equal(blob, '5db2733651b3e43a40af940c298adca11d0a4588', 'review changes to Pilot before replay')
const { readFields } = await import(pathToFileURL(src))
const load = f => JSON.parse(readFileSync(new URL(f, import.meta.url), 'utf8'))
const base = load('utas-v18-baseline.json')
const delta = load('utas-fees.patch.json')
const next = {...base, fee:delta.fee, patterns:{...base.patterns,fee:delta.patterns.fee}}
const cases = load('cases.json')
const run = (body, m, x) => readFields(body, m, 2027, x.url, '')
function check(x, body) {
  const before = run(body, base, x)
  const after = run(body, next, x)
  assert.equal(after.fee_status, 'read', x.code)
  assert.equal(after.fee.amount, x.expected_amount)
  assert.equal(after.fee.year, 2027)
  assert.equal(after.fee_period, x.expected_period)
  assert.equal(after.international_view, true)
  assert.deepEqual(after.cricos_codes, [x.cricos_line.split(' ').at(-1)])
  assert.equal(after.cricos_codes.includes(x.code), x.identity_match)
  if (x.expected_period === 'total') assert.equal(before.fee_status, 'no_match')
  else {
    assert.equal(before.fee.amount, after.fee.amount)
    assert.equal(before.fee_period, after.fee_period)
    assert.equal(before.fee.quote, after.fee.quote)
  }
  console.log(x.code, before.fee_status, '->', after.fee_status, after.fee.amount, after.fee_period, x.identity_match?'code matched':'HOLD code mismatch')
}
for (const x of cases) check(x, x.cricos_line + '\n' + x.fee_excerpt)
const first = cases[0]
const invalid = [
  ['2027 Total', '2026 Total'], ['international students)', 'domestic students)'],
  ['$25,450', '$25,450 to $35,450'], ['$25,450', '$0'],
  ['$0 AUD', '$25,450 AUD'], ['Total Tuition Fee', 'Scholarship'],
  ['$25,450 AUD*', '$25,450 USD*'], ['Total Tuition Fee', 'Annual Tuition Fee']
]
for (const [from,to] of invalid) {
  const sample = first.fee_excerpt.replace(from, to)
  assert.notEqual(sample, first.fee_excerpt)
  assert.equal(run(sample, next, first).fee, null, to)
}
console.log(invalid.length, 'synthetic negatives refused')
if (process.argv.includes('--full')) {
  const text = JSON.parse(readFileSync(0, 'utf8').replace(/^\uFEFF/, ''))
  check(first, text)
  console.log('0100808 full prepared text passed')
}
