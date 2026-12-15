// S2-Scholarship: page-reader tests on the Pilot's own coverage-sweep/scholarship.ts. Synthetic wording only.
// node --experimental-strip-types reader-tests.mts <pilot-checkout> > results-reader.csv
const m = await import(process.argv[2] + '/supabase/functions/coverage-sweep/scholarship.ts')
const q = (s: unknown) => '"' + String(s).replace(/"/g, '""') + '"'
const rows: [string, string, string, string, string, string][] = []
const t = (id: string, kind: string, req: string, what: string, exp: unknown, act: unknown) => rows.push([id, kind, req, what, JSON.stringify(exp), JSON.stringify(act)])
const yr = (s: string) => m.studyStart(s)?.label ?? null
const has = (s: string, ys: string[]) => { const l = String(yr(s) ?? ''); return ys.filter((y) => l.includes(y)) }
const lv = (n: string, s: string) => m.scholarshipLevels(n, s)
t('R01', 'positive', 'control', 'One start stated', ['2027'], has('For students commencing in Semester 1, 2027.', ['2026', '2027']))
t('R02', 'positive', 'REQ-5', '"commencing study in 2026 or 2027": both years kept', ['2026', '2027'], has('For students commencing study in 2026 or 2027.', ['2026', '2027']))
t('R03', 'positive', 'REQ-5', 'Two named periods in two years: both kept', ['2026', '2027'], has('Open to students commencing in Semester 2, 2026 or Semester 1, 2027.', ['2026', '2027']))
t('R04', 'positive', 'REQ-5', 'A range of starts: both ends kept', ['2026', '2027'], has('The scholarship is for students starting between January 2026 and December 2027.', ['2026', '2027']))
t('R05', 'negative', 'REQ-5', 'A later round mentioned in another sentence is not a start of this award', ['2026'], has('Available to students commencing in 2026. A 2027 round will be announced.', ['2026', '2027']))
t('R06', 'positive', 'REQ-5', '"For the 2027 intake": the year before the word is read', ['2027'], has('This scholarship is for the 2027 intake.', ['2026', '2027']))
t('R07', 'negative', 'REQ-5', 'An application closing year is never a study start', null, yr('Applications close 30 November 2026.'))
t('R08', 'negative', 'REQ-2', 'PhD award that also asks for a master by coursework: research only', ['research'], lv('Smith Award in Medicine', 'Eligibility: open to PhD applicants. You must have a Master by coursework or a graduate diploma with a research component.'))
t('R09', 'negative', 'REQ-2', 'PhD in the award name: research only', ['research'], lv('Smith PhD Scholarship in Medicine', 'Eligibility: full-time international PhD applicants who have a graduate diploma or honours.'))
t('R10', 'positive', 'REQ-2', 'An award open to both coursework and research keeps both', ['postgraduate_coursework', 'research'], lv('Excellence Award', 'Eligibility: students commencing a postgraduate coursework degree or a PhD.'))
t('R11', 'negative', 'REQ-3', 'Bachelor Honours award, postgraduates mentioned as not covered: undergraduate only', ['undergraduate'], lv('Honours Scholarship', 'Eligibility: students entering the Bachelor Honours year. Postgraduate students are supported by other awards.'))
t('R12', 'positive', 'control', 'Both levels stated as eligible', ['postgraduate_coursework', 'undergraduate'], lv('International Scholarship', 'Eligibility: open to undergraduate and postgraduate coursework students.'))
t('R13', 'observed', 'REQ-1', '"all new international students": the level list is empty, so the award links to nothing', 'scope: provider wide', lv('International Merit Award', 'Eligibility: available to all new international students who receive an offer.'))
t('R14', 'positive', 'control', 'A percentage of tuition', { type: 'percentage', percentage: 25 }, (({ type, percentage }) => ({ type, percentage }))(m.scholarshipValue('The scholarship provides a 25% reduction in tuition fees.')))
t('R15', 'positive', 'control', 'A fixed amount', { type: 'fixed_amount', amount: 10000 }, (({ type, amount }) => ({ type, amount }))(m.scholarshipValue('A one-off award of $10,000 paid in the first year.')))
t('R16', 'negative', 'control', 'Previous-study marks are not the award', { type: 'percentage', percentage: 20 }, (({ type, percentage }) => ({ type, percentage }))(m.scholarshipValue('Students with a WAM of 65% receive a 20% reduction in tuition fees.') || {}))
t('R17', 'negative', 'control', 'Living costs are not the award', null, m.scholarshipValue('Living costs are about $29,710 a year.'))
console.log('id,kind,requirement,what,expected,actual,result')
for (const [id, kind, req, what, e, a] of rows) console.log([id, kind, req, q(what), q(e), q(a), kind === 'observed' ? 'OBSERVED' : e === a ? 'PASS' : 'FAIL'].join(','))
