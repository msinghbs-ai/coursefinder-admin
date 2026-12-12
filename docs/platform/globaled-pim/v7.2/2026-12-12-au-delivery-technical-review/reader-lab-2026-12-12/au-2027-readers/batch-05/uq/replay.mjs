// Offline QA against the pinned Pilot proof reader. No remote calls or writes.
import assert from 'node:assert/strict'
import { createHash } from 'node:crypto'
import { readFileSync } from 'node:fs'
import { resolve } from 'node:path'
import { pathToFileURL } from 'node:url'

const local = name => JSON.parse(readFileSync(new URL(name, import.meta.url), 'utf8'))
const sha1Blob = data => createHash('sha1').update(`blob ${data.length}\0`).update(data).digest('hex')
const pinnedPath = resolve(process.argv[2] || 'supabase/functions/coverage-sweep', 'd74-proof.ts')
const pinnedBytes = Buffer.from(readFileSync(pinnedPath, 'utf8').replace(/\r\n/g, '\n'))
assert.equal(sha1Blob(pinnedBytes), '4127d3fb279b560d1857a48c54e11eda9e565ed3')
const { feeChecks, pgRegex } = await import(pathToFileURL(pinnedPath))

const snapshot = local('snapshot.json')
const rule = local('provider-rule.json')
const fixtures = local('fixtures.json')
const currentPattern = snapshot.fees.year_disclaimer_patterns[0]
const trialPattern = rule.p_value[0]
const trial = {
  ...snapshot,
  rules_sha: 'd45efb15850d87c163ed2d861755275215cf908575aad6e536542f381dfece24',
  fees: { ...snapshot.fees, year_disclaimer_patterns: rule.p_value }
}

for (const row of fixtures.positive) {
  const page = `Fee information for 2027 is not yet available. Fee information displayed elsewhere may be for another edition.\n${row.quote}`
  const fields = { international_view: true, fee: { year: 2027, amount: row.amount, period: 'year', quote: row.quote } }
  const before = feeChecks(fields, page, 'https://study.uq.edu.au/study-options/programs/control', 2027, snapshot)
  const after = feeChecks(fields, page, 'https://study.uq.edu.au/study-options/programs/control', 2027, trial)
  assert.equal(before.portable, true, row.code)
  assert.equal(after.portable, true, row.code)
  assert.equal(before.checks.year_disclaimer, true, row.code)
  assert.equal(after.checks.year_disclaimer, false, row.code)
  assert.deepEqual(after.checks, { ...before.checks, year_disclaimer: false }, row.code)
  assert.deepEqual(
    { amount: after.amount, quote: after.quote, period: after.period, year_source: after.year_source },
    { amount: before.amount, quote: before.quote, period: before.period, year_source: before.year_source },
    row.code
  )
}

for (const row of fixtures.negative) {
  const oldRx = pgRegex(currentPattern.replaceAll('{year}', '2027'), true)
  const trialRx = pgRegex(trialPattern.replaceAll('{year}', '2027'), true)
  assert.equal(oldRx?.test(row.page), true, row.code)
  assert.equal(trialRx?.test(row.page), true, row.code)
}

console.log(JSON.stringify({
  pinned_reader_blob: '4127d3fb279b560d1857a48c54e11eda9e565ed3',
  positives: fixtures.positive.length,
  negatives: fixtures.negative.length,
  changed_check: 'year_disclaimer true -> false',
  other_fee_checks_changed: 0,
  admissions: 0
}, null, 2))
