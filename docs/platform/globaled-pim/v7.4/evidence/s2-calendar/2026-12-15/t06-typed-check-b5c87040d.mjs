// S2-Calendar 16 Dec 03:0x: S2-Calendar's 11 T06 cases with the STAGED JSON rows (\y), through the real readFields() and typedCandidates()
// at Pilot #2267 head b5c87040d (fetched read-only; not merged). Adapted from S2-Build-Reader t06-typed-check.mjs (md5 7dda09da). N9 is the three-line
// page from #2854. The audience_patterns below are a TEST-ONLY rule so the audience check (#2880) does not mask the date roles; they are not part
// of S2-Calendar's staged rows (audience rows are S3-Build-Acquisition / S2-Build-Reader scope).
// Run: node t06-typed-check-b5c87040d.mjs <checkout at b5c87040d> S2-CALENDAR-CURTIN-DATE-ROLE-PATTERNS-STAGED.json
import { pathToFileURL } from 'node:url'; import { readFileSync } from 'node:fs'
const d = process.argv[2] + '/supabase/functions/coverage-sweep/', od = await import(pathToFileURL(d + 'ondemand.ts').href), tc = await import(pathToFileURL(d + 'typed-candidates.ts').href)
const rows = JSON.parse(readFileSync(process.argv[3], 'utf8')).date_role_patterns
const CASES = [
  ['P1', ['International students: Semester 1 starts 15 February 2027'], '2027-02-15', 'candidate', ''], ['P2', ['Study Period 4 commences 4 October 2027'], '2027-10-04', 'candidate', ''],
  ['N1', ['Upcoming events 28 January 2027 Information session'], '2027-01-28', 'hold', 'date_role_event'], ['N2', ['Applications close 1 March 2027'], '2027-03-01', 'hold', 'date_role_application'],
  ['N3', ['Applications close 15 February 2027'], '2027-02-15', 'hold', 'date_role_application'], ['N4', ['Orientation 8 February 2027'], '2027-02-08', 'hold', 'date_role_event'],
  ['N5', ['Census date 31 March 2027'], '2027-03-31', 'hold', 'date_role_census'], ['N6', ['Semester 1 starts and applications close 15 February 2027'], '2027-02-15', 'hold', 'date_role_ambiguous'],
  ['N7', ['15 February 2027'], '2027-02-15', 'hold', 'date_role_unproved'], ['N8', ['Semester 1 starts 1 March 2027'], '2027-03-01', 'candidate', ''],
  ['N9', ['Classes start 1 March 2027', '21 January 2027', 'Open day'], '2027-01-21', 'hold', null]]
const ctx = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a', evidence_role: 'r', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: 2027 }
const m = { page_view: { marker: 'International' }, patterns: { intakes: [{ kind: 'dated', re: '(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})' }] } }
let bad = 0
for (const [n, lines, date, want, why] of CASES) {
  const raw = `<html><body><h1>Synthetic Course</h1><p>International students</p>${lines.map((l) => `<p>${l}</p>`).join('')}</body></html>`, text = od.prepareText(raw)
  const cs = tc.typedCandidates(od.readFields(text, m, 2027, null, raw), m, ctx, { date_role_patterns: rows, audience_patterns: ['international=\\yinternational students?\\y', 'domestic=\\ydomestic students?\\y'] }, { text, raw })
  const c = cs.find((x) => x.value?.date === date)
  const ok = c && c.disposition === want && (why === null ? c.holds.length > 0 : c.holds.join() === why); bad += !ok
  console.log(ok ? 'ok  ' : 'DIFF', n, date, '->', c?.disposition, c?.holds.join() || '-')
}
console.log(`${CASES.length - bad}/${CASES.length}`)
