// S2-Build-Reader, 15 Dec 2026: S2-Calendar's ten T06 lines (admin #2791) through the real readFields() and typedCandidates(). Synthetic lines.
// Run: node t06-typed-check.mjs <checkout with typed-candidates.ts>
import { pathToFileURL } from 'node:url'
const d = process.argv[2] + '/supabase/functions/coverage-sweep/', od = await import(pathToFileURL(d + 'ondemand.ts').href), tc = await import(pathToFileURL(d + 'typed-candidates.ts').href)
const R = (b) => [
  `commencement=${b}(?:semester|trimester|term|study period|teaching period)\\s*\\d+\\s+(?:starts?|commences?|begins?)${b}|${b}start dates?${b}|${b}commencement${b}`,
  `application=${b}applications?\\s+(?:open|close)s?${b}|${b}closing date${b}|${b}apply by${b}`,
  `event=${b}(?:upcoming\\s+)?events?${b}|${b}information session${b}|${b}open day${b}|${b}orientation${b}|${b}o-week${b}`, `census=${b}census${b}`]
const CASES = [
  ['P1 offer on the calendar date', 'International students: Semester 1 starts 15 February 2027', 'candidate', ''], ['P2 extra term', 'Study Period 4 commences 4 October 2027', 'candidate', ''],
  ['N1 event', 'Upcoming events 28 January 2027 Information session', 'hold', 'date_role_event'], ['N2 applications close', 'Applications close 1 March 2027', 'hold', 'date_role_application'],
  ['N3 applications close on a real start', 'Applications close 15 February 2027', 'hold', 'date_role_application'], ['N4 orientation', 'Orientation 8 February 2027', 'hold', 'date_role_event'],
  ['N5 census', 'Census date 31 March 2027', 'hold', 'date_role_census'], ['N6 two roles', 'Semester 1 starts and applications close 15 February 2027', 'hold', 'date_role_ambiguous'],
  ['N7 bare date', '15 February 2027', 'hold', 'date_role_unproved'], ['N8 start word, wrong date', 'Semester 1 starts 1 March 2027', 'candidate', '']]
const ctx = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a', evidence_role: 'r', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: 2027 }
const m = { page_view: { marker: 'International' }, patterns: { intakes: [{ kind: 'dated', re: '(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})' }] } }
for (const [label, b] of [['as staged, \\b', '\\b'], ['PostgreSQL word boundary, \\y', '\\y']]) {
  console.log('== ' + label); let bad = 0
  for (const [n, line, want, why] of CASES) {
    const raw = `<html><body><h1>Synthetic Course</h1><p>International students</p><p>${line}</p></body></html>`, text = od.prepareText(raw)
    const [c] = tc.typedCandidates(od.readFields(text, m, 2027, null, raw), m, ctx, { date_role_patterns: R(b) }, { text, raw })
    const ok = c && c.disposition === want && c.holds.join() === why; bad += !ok; console.log(ok ? 'ok   ' : 'DIFF ', n, '->', c?.disposition, c?.holds.join() || '-', c?.value.date)
  }
  console.log(`${CASES.length - bad}/${CASES.length}`)
}
