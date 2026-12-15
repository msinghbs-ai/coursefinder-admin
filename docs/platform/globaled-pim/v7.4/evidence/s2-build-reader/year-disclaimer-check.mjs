// S2-Build-Reader, 16 Dec 2026. The "year below the amount" case guarded by the EXISTING reader rule fees.year_disclaimer_patterns (s1823), with no code change. Synthetic text.
// The two patterns are a proposal for configuration, not live rows. Run: node year-disclaimer-check.mjs <checkout of #2266 or #2267>
import { pathToFileURL } from 'node:url'
const d = process.argv[2] + '/supabase/functions/coverage-sweep/', od = await import(pathToFileURL(d + 'ondemand.ts').href), { feeChecks } = await import(pathToFileURL(d + 'd74-proof.ts').href)
export const RULES = [
  '\\yfees?\\y[^.\\n]{0,60}\\y{year}\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y',
  '\\y{year}\\y[^.\\n]{0,40}\\yfees?\\y[^.\\n]{0,60}\\y(?:not\\s+(?:yet\\s+)?(?:been\\s+)?(?:available|published|set|finali[sz]ed|confirmed|announced|released)|(?:will|to)\\s+be\\s+(?:published|released|announced|confirmed|advised|set|available|finali[sz]ed)|available\\s+(?:soon|later|shortly))\\y']
const P = (after) => `<html><body><h1>Synthetic course guide</h1><p>International students</p><table><tr><th>Fee</th><th>Annual tuition</th></tr><tr><td>Full year</td><td>A$31,600</td></tr></table><p>${after}</p></body></html>`
const m = { page_view: { marker: 'International' }, fee: { period: 'annual' }, patterns: { fee: 'International[\\s\\S]{0,120}?A?\\$\\s?([0-9,]+)[\\s\\S]{0,80}?{year}' } }
const snap = (rules) => ({ fees: { year_sources: ['quote'], allowed_periods: ['annual'], amount_forms: ['{whole}'], aud_rx: 'A\\$', basis_rx: 'annual', year_disclaimer_patterns: rules } })
const CASES = [['refuse', 'Fees for 2027 will be published later'], ['refuse', 'Indicative fees for 2027 are not yet available.'], ['refuse', '2027 tuition fees have not been set'], ['refuse', 'The fee for 2027 is to be confirmed'], ['refuse', '2027 fees available soon'],
  ['keep', 'Indicative 2027'], ['keep', 'This estimated 2027 fee is based on a full-time load'], ['keep', 'Applies to students starting in 2027'], ['keep', 'Fees for 2027. Fees increase each year and are not set for your whole course'], ['keep', 'Indicative annual fee for 2027. Scholarships will be published later'], ['keep', 'These are the 2027 fees, available to international students'],
  ['known miss', 'We will let you know the 2027 price in August'], ['known miss', 'Rates from 2027: see next year\'s guide']]
let bad = 0
for (const [want, line] of CASES) { const raw = P(line), t = od.prepareText(raw), f = od.readFields(t, m, 2027, null, raw), pass = (r) => { const c = feeChecks(f, t, null, 2027, snap(r)).checks; return c.target_year && !c.year_disclaimer }
  const now = pass([]), w = pass(RULES), ok = want === 'keep' ? w : want === 'refuse' ? !w : true; bad += !ok; console.log(ok ? (want === 'known miss' ? 'MISS ' : 'ok   ') : 'WRONG', want, '| today', now ? 'passes' : 'refused', '| with the rules', w ? 'passes' : 'refused', '|', line) }
console.log(bad ? bad + ' wrong' : 'no unexpected result')
