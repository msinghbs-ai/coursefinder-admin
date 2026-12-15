// S2-Build-Reader, 15 Dec 2026. Synthetic sentences in the recorded shape "an overall GPA of N%". Patterns are examples of configuration, not live rows.
// Run: node grade-percent-check.mjs <checkout>
import { pathToFileURL } from 'node:url'
const e = await import(pathToFileURL(process.argv[2] + '/supabase/functions/coverage-sweep/entry-cells.ts').href)
if (e.entryMinimumsUse) console.log('refused patterns:', e.entryMinimumsUse(['gpa=GPA of (\\d(?:\\.\\d+)?)', 'gpa=GPA of (\\d+(?:\\.\\d+)?)', 'percentage=(\\d{1,3}(?:\\.\\d+)?)\\s?%'], ['percentage=\\s?%', 'out_of=\\s*(?:/|out of)\\s*(\\d+(?:\\.\\d+)?)']))
for (const t of ['Completion with an overall GPA of 60% in best 4 core subjects', 'an overall GPA of 70% in best 4 subjects', 'GPA of 6 out of 7', 'GPA of 5.5/7', 'a minimum of 65%']) { const m = e.entryCellMinimum(t); console.log(t, '->', m && { grade: m.grade, value: m.value, scale: m.scale, out_of: m.out_of ?? null }) }
