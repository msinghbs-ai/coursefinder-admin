// Test of typed-report-only.sql on real reader output of made-up pages. Run: node typed-report-only-check.mjs <checkout of Pilot #2271> <folder with @electric-sql/pglite>
import fs from 'node:fs'; import path from 'node:path'; import { pathToFileURL, fileURLToPath } from 'node:url'
const u = (p) => pathToFileURL(path.resolve(p)).href, { PGlite } = await import(u(process.argv[3] + '/node_modules/@electric-sql/pglite/dist/index.js')), q = await import(u(process.argv[2] + '/tests/fixtures/s1966/qa-cases.mjs'))
const db = new PGlite(), J = '10000000-0000-0000-0000-000000000001', I = '<h2>International students</h2>'
await db.exec('create schema pipeline; create table pipeline.reader_job_item_results (job_id uuid, evidence_id int, route text, status text, output jsonb)')
const bodies = [I + q.F + q.S, I + q.F, I + '<p>Indicative</p>' + q.F, I + '<p>Indicative guide</p>' + q.F + q.S, '<p>International students</p>' + q.F, '<h2>Domestic students</h2>' + q.F + q.S, I + '<p>Open day 2 May 2027</p>']
let k = 0; const put = (status, output) => db.query('insert into pipeline.reader_job_item_results values ($1, $2, $3, $4, $5::jsonb)', [J, ++k, 'fields_v1', status, JSON.stringify(output)])
for (const b of bodies) await put('ok', { typed_candidates: q.read(b) }); await put('ok', { fee: null }); await put('failed', null)
const before = JSON.stringify((await db.query('select * from pipeline.reader_job_item_results')).rows), rows = (await db.query(fs.readFileSync(path.join(path.dirname(fileURLToPath(import.meta.url)), 'typed-report-only.sql'), 'utf8').replace('00000000-0000-0000-0000-000000000000', J))).rows
for (const r of rows) console.log([r.part, r.item, r.count, r.pages ?? ''].join(' | '))
const get = (p, i) => Number(rows.find((r) => r.part === p && r.item === i)?.count ?? 0), want = [['1 pages', 'read', 9], ['1 pages', 'read without a typed list', 2], ['2 values: fees', 'direct proof', 2], ['2 values: fees', 'report only', 3], ['2 values: fees', 'held', 0], ['2 values: intakes', 'direct proof', 1], ['2 values: intakes', 'report only', 1], ['2 values: intakes', 'held', 2], ['6 word: fees', 'indicative', 2], ['6 word: fees', 'guide', 0]]
const bad = want.filter(([p, i, n]) => get(p, i) !== n), same = before === JSON.stringify((await db.query('select * from pipeline.reader_job_item_results')).rows)
console.log(bad.length || !same ? 'WRONG ' + JSON.stringify(bad) : `all ${want.length} counts as expected; nothing changed`); process.exitCode = bad.length || !same ? 1 : 0
