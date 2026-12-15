// S2-Build-Reader, 15 Dec 2026. Judges fee readings made by an older reader again as typed records, on the two synthetic layout tests.
// Run: node typed-year-recheck.mjs <checkout with typed-candidates.ts> <older checkout> <absolute path to fee-year-layout-fuzz.mjs or -2.mjs>
import fs from 'node:fs'
const [newRoot, oldRoot, file] = process.argv.slice(2)
let src = fs.readFileSync(file, 'utf8').replace(/console\.table[\s\S]*$/, '')
src = src.replace(/const od = await import\([^\n]*/, `const od = await import('file://${oldRoot}/supabase/functions/coverage-sweep/ondemand.ts'); const tc = await import('file://${newRoot}/supabase/functions/coverage-sweep/typed-candidates.ts'); const CTX = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a', evidence_role: 'r', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: 2027 }; const T = { right: 0, wrongHeld: 0, wrongCandidate: 0, rightHeld: 0 }; globalThis.judge = (r, raw, ok) => { if (!r.fee) return; const c = tc.typedCandidates(r, {}, CTX, { currency_patterns: ['AUD=.'] }, { text: od.prepareText(raw), raw }).find((x) => x.field === 'fees'); const k = c.disposition === 'candidate' ? (ok ? 'right' : 'wrongCandidate') : (ok ? 'rightHeld' : 'wrongHeld'); T[k]++ }`)
src = src.replace(/^const T = \(h, rows\)/m, 'const TT = (h, rows)').replace(/=> T\(/g, '=> TT(')
src = src.includes('const okv') || src.includes('okv =') ? src.replace(/;\(tally\[n\]/, ';judge(r, raw, k === "right" || k === "deposit");(tally[n]') : src.replace(/;\(tally\[L\]/, ';judge(r, raw, k === "right");(tally[L]')
src += '\nconsole.log(T)\n'; fs.writeFileSync('/tmp/typed-year-recheck-run.mjs', src)
process.argv[2] = newRoot; process.argv[3] = '12'; await import('/tmp/typed-year-recheck-run.mjs?' + file)
