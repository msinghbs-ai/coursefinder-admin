// S2-Build-Reader, 15 Dec 2026. Hand cases: S3-Release-QA 22:19 (QA1, QA2), ranges and rises, and controls. Synthetic. Run: node fee-year-hand-cases.mjs <absolute path to a checkout>
import { pathToFileURL } from 'node:url'
const od = await import(pathToFileURL(process.argv[2] + '/supabase/functions/coverage-sweep/ondemand.ts').href)
const P = (b) => `<html><body><h1>Synthetic course guide</h1><p>International students</p>${b}</body></html>`, A = 'A?\\$\\s?([0-9][0-9,]+)'
for (const [n, b, fee, want] of [
 ['QA1 cohort label, 2027 TBA', '<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>2027 commencing students</td><td>A$31,600</td><td>TBA</td></tr></table>', `{year}[\\s\\S]{0,60}?${A}`, null],
 ['QA2 intake label, 2027 TBA', '<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>Annual fee – 2027 intake</td><td>A$31,600</td><td>TBA</td></tr></table>', `Fee year[\\s\\S]{0,60}?{year}[\\s\\S]{0,60}?${A}`, null],
 ['one column 2026, 2027 intake label', '<table><tr><th>Fee</th><th>2026</th></tr><tr><td>Semester – 2027 intake</td><td>A$15,800</td></tr><tr><td>Annual – 2027 intake</td><td>A$31,600</td></tr></table>', `{year} intake ${A}`, null],
 ['range in AUD words', '<p>International 2027 fee AUD 18,150 to AUD 21,500</p>', 'International {year} fee AUD ([0-9,]+)', null],
 ['range with cents', '<p>International 2027 fee A$18,150.00 - A$21,500.00</p>', `International {year} fee ${A}`, null],
 ['rise', '<p>International fee for 2027 rises from A$35,602.00 to A$36,120.00</p>', `International fee for {year} rises from ${A}`, null],
 ['control: both columns', '<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>2027 commencing students</td><td>A$31,600</td><td>A$33,280</td></tr></table>', `{year} commencing students A\\$[0-9,]+ ${A}`, 33280],
 ['control: no label, second column', '<table><tr><th>Fee year</th><th>2026</th><th>2027</th></tr><tr><td>Annual</td><td>A$31,600</td><td>A$33,280</td></tr></table>', `{year} Annual A\\$[0-9,]+ ${A}`.replace(' Annual', '\\s+Annual'), 33280],
 ['control: one year', '<p>International 2027 fee A$33,280 per year</p>', `{year} fee ${A}`, 33280],
 ['control: sibling rows', '<p>2026 fee A$31,600</p><p>2027 fee A$33,280</p>', `{year} fee ${A}`, 33280],
 ['control: "toward"', '<p>International 2027 fee A$33,280 total 3 years</p>', `{year} fee ${A}`, 33280],
]) { const r = od.readFields(od.prepareText(P(b)), { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee } }, 2027, null, P(b)); const g = r.fee?.amount ?? null; console.log(g === want ? 'ok   ' : 'WRONG', n, '->', r.fee_status, g) }
