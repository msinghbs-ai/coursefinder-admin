// S2-Scholarship: does the page reader keep a mark needed to KEEP an award apart from a mark needed to WIN it? Pilot's own scholarship.ts; synthetic wording.
// node --experimental-strip-types mark-tests.mts <pilot-checkout>
const m = await import(process.argv[2] + '/supabase/functions/coverage-sweep/scholarship.ts')
const q = (s: unknown) => '"' + String(s).replace(/"/g, '""') + '"'
const min = (s: string) => m.scholarshipCriteria('Eligibility: ' + s).filter((c: any) => c.type === 'academic_minimum').map((c: any) => `${c.value_text} ${c.value_number}`).join('; ') || '(none)'
const T: [string, string, string, string][] = [
  ['M01', 'win', 'You must have a GPA of at least 5.0 out of 7 in your previous study.', 'GPA 5'],
  ['M02', 'keep', 'You must maintain a weighted average mark of 65 to keep the scholarship.', '(none)'],
  ['M03', 'keep', 'Recipients need a WAM of 80 in their first year to receive a 30% discount in second year.', '(none)'],
  ['M04', 'keep', 'The scholarship continues if your WAM is at least 70 each semester.', '(none)'],
  ['M05', 'both', 'You must have an average mark of 75 to be considered. Recipients must maintain a WAM of 65.', 'WAM 75'],
  ['M06', 'keep first', 'Recipients must maintain a WAM of 65. To be considered you must have an average mark of 75.', 'WAM 75'],
  ['M07', 'no mark', 'Open to international students commencing in 2027.', '(none)'],
]
console.log('id,kind,wording,expected,actual,result')
for (const [id, k, s, e] of T) { const a = min(s); console.log([id, k, q(s), q(e), q(a), a === e ? 'PASS' : 'FAIL'].join(',')) }
