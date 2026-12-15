// S2-Build-Reader, 16 Dec 2026. Generated pages for the date-role check in typed-candidates.ts (Pilot #2267). Synthetic text and invented patterns only.
// The intake pattern reads every date with a year, on purpose. Wrong = a closing, census, event or end date offered as a course start. Run: node typed-date-role-check.mjs <checkout> [seed] [show]
import { pathToFileURL } from 'node:url'; import path from 'node:path'
const d = pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/').href, od = await import(d + 'ondemand.ts'), tc = await import(d + 'typed-candidates.ts')
let z = Number(process.argv[3] ?? 801); const rnd = () => { z |= 0; z = z + 0x6D2B79F5 | 0; let t = Math.imul(z ^ z >>> 15, 1 | z); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 }, R = (n) => Math.floor(rnd() * n), pick = (a) => a[R(a.length)], mix = (a) => a.map((x) => [rnd(), x]).sort((p, q) => p[0] - q[0]).map((x) => x[1])
const RULES = { date_role_patterns: ['commencement=(?:classes|teaching|course|semester [12]|trimester [123])?[ ]?(?:starts?|commences?|start dates?)', 'application=applications?(?: (?:open|close|due))?', 'event=(?:upcoming )?events?|open day|register now', 'census=census', 'neutral=(?:key )?dates?', 'end=(?:classes|teaching|course)?[ ]?(?:ends?|finish(?:es)?|end dates?)'], currency_patterns: ['AUD=A[$]'], fee_role_patterns: ['tuition=tuition'] }
const CTX = { provider_id: 'p', evidence_id: 'e', source_sha256: 'a'.repeat(64), evidence_role: 'course_page', mapping_id: 'm', mapping_version: 1, mapping_digest: 'd', reader_build: 'b', target_year: 2027 }
const M = { page_view: { marker: 'International' }, patterns: { intakes: [{ kind: 'dated', re: '(?<day>\\d{1,2})\\s+(?<month>[A-Z][a-z]+)\\s+(?<year>{year})' }] } }
const MON = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'], W = { s: ['Classes start', 'Course starts', 'Start date', 'Teaching commences'], a: ['Applications close', 'Applications due', 'Application deadline'], e: ['Open day', 'Upcoming event', 'Register now'], c: ['Census date', 'Census'], f: ['Classes end', 'End date', 'Teaching finishes'] }
const w = (k) => pick(W[k]), p = (s) => `<p>${s}</p>`, row = (t, c) => `<tr>${c.map((x) => `<${t}>${x}</${t}>`).join('')}</tr>`, kinds = () => { const o = mix(['a', 'e', 'c', 'f']).slice(0, 1 + R(3)); return mix(['s', ...o]) }, sep = () => pick([': ', ' ', ' - '])
const L = {
  lines: (v) => kinds().map((k) => p(w(k) + sep() + v[k])).join(''), headings: (v) => kinds().map((k) => `<h3>${w(k)}</h3>` + p(v[k])).join(''), divs: (v) => kinds().map((k) => `<div>${w(k)}</div><div>${v[k]}</div>`).join(''), under: (v) => kinds().map((k) => p(v[k]) + p(w(k))).join(''),
  columns: (v) => { const c = kinds(); return `<table>${row('th', ['Period', ...c.map(w)])}${row('td', ['Semester 1', ...c.map((k) => v[k])])}</table>` }, rows: (v) => `<table>${row('th', ['Item', 'Date'])}${kinds().map((k) => row('td', [w(k), v[k]])).join('')}</table>`,
  oneLine: (v) => p(kinds().map((k) => w(k) + sep() + v[k]).join(pick([', ', '; ', '. ', ' | ']))), dateFirst: (v) => p(kinds().map((k) => v[k] + sep() + w(k)).join(pick([', ', '; ', ' | ']))), list: (v) => `<h3>Key dates</h3><ul>${kinds().map((k) => `<li>${v[k]} ${w(k)}</li>`).join('')}</ul>`,
  unnamedNext: (v) => p(`${w('s')} ${v.s}`) + p(v.e) + p('Campus tour'), unnamedUnderHeading: (v) => `<h3>${w('s')}</h3>` + p(v.s) + p(v.e + ' campus tour'), range: (v) => p(`${w('s')} ${v.s} to ${v.f}`), tableCaption: (v) => `<table><caption>${w('s')}s</caption>${row('th', ['Semester 1', 'Campus tour'])}${row('td', [v.s, v.e])}</table>`,
  startList: (v) => p(`${w('s')}: ${v.s}, ${v.s2}${pick([' and ', ', ', ' & '])}${v.s3}`),
  sentence: (v) => p(`Applications for courses starting ${v.s} are due ${v.a}.`), noYearOwn: (v) => p(`Semester 1 starts ${v.s}; census ${v.c.replace(/ 2027/, '')}; teaching ends ${v.f}`), multiStart: (v) => `<h3>${w('s')}</h3>` + p(v.s) + `<h3>${w('a')}</h3>` + p(v.a) + p(v.c),
}
const T = {}; let bad = 0, limit = 0
for (const [name, make] of Object.entries(L)) { const r = T[name] = { 'start candidate': 0, 'start held': 0, 'other held': 0, 'other as start': 0 }; let shown = 0
  for (let i = 0; i < 2000; i++) {
    const ds = new Set(); while (ds.size < 7) ds.add(`${1 + R(28)} ${pick(MON)} 2027`); const q = [...ds], v = { s: q[0], a: q[1], e: q[2], c: q[3], f: q[4], s2: q[5], s3: q[6] }, iso = (x) => { const [a, b] = x.split(' '); return `2027-${String(MON.indexOf(b) + 1).padStart(2, '0')}-${a.padStart(2, '0')}` }
    const raw = `<html><body><h1>Synthetic Course</h1><p>International students</p>${make(v)}</body></html>`, text = od.prepareText(raw)
    for (const c of tc.typedCandidates(od.readFields(text, M, 2027, null, raw), M, CTX, RULES, { text, raw }).filter((x) => x.field === 'intakes')) {
      const start = [v.s, ...(name === 'startList' ? [v.s2, v.s3] : [])].some((x) => c.value.date === iso(x)), cand = c.disposition === 'candidate'; r[start ? (cand ? 'start candidate' : 'start held') : cand ? 'other as start' : 'other held']++
      if (!start && cand) { if (name === 'unnamedUnderHeading') limit++; else bad++; if (process.argv[4] && shown++ < 2) console.log(name, c.value.date, c.value.date_role_basis, JSON.stringify(text.slice(40, 300))) }
    } } }
console.table(T); console.log('a date that is not a start, offered as one:', bad, '| known limit, a date the page itself lists under a start heading with words no rule names:', limit)
