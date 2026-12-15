import fs from 'node:fs'; import { pathToFileURL } from 'node:url'
const [root, mode] = process.argv.slice(2), f = `${root}/supabase/functions/coverage-sweep/`
const R = await import(pathToFileURL(f + 'ondemand.ts').href), P = await import(pathToFileURL(f + 'd74-proof.ts').href)
const cfg = JSON.parse(fs.readFileSync('config-values.json', 'utf8')), alt = (x: string[]) => '(' + x.join('|') + ')'
const base = { groups: [cfg.A_settings_only['english.ielts_band_group_patterns'][0]], conn: alt(['\\s*,\\s*(?:and\\s+)?', '\\s+and\\s+']) } as any
if (mode !== 'today') { base.groups = cfg.A_settings_only['english.ielts_band_group_patterns']; base.conn = alt(cfg.A_settings_only['english.band_list_connectors']) }
if (mode === 'all') base.every = JSON.parse(fs.readFileSync('../../../../../v7.2/coord-s1/2026-12-15/s2-reader/every-band-patterns-staged.json', 'utf8'))['english.every_band_patterns']  // S2-Reader's set
const block = { ...base, skip_rx: alt(['Life Skills', 'UKVI General', 'General Training', 'One Skill', 'test', 'centre', 'preparation', 'course']), end_rx: '\\m(TOEFL|PTE|Pearson|Cambridge|Duolingo|OET|C1 Advanced|CAE)\\M' }
const snap = { ielts_block: block, english: { year_sources: ['not_required'], sources: ['course_page'], band_detail: 'per_band', quote_len: [8, 400], overall_range: [4, 9], tests_rx: '\\m(IELTS)\\M',
  overall_rx: '(overall[[:space:]]+(score[[:space:]]+)?(of[[:space:]]+)?{n}(?![.0-9])|(^|[^.0-9]){n}[[:space:]]+overall\\M)', minimum_rx: '(no[[:space:]]+band([[:space:]]+score)?[[:space:]]+below[[:space:]]+{n}(?![.0-9])|minimum[[:space:]]+(score[[:space:]]+)?(of[[:space:]]+)?{n}[[:space:]]+in[[:space:]]+each)' } } as any
for (const c of JSON.parse(fs.readFileSync('band-cases.json', 'utf8'))) {
  if (c.test !== 'IELTS') continue
  const b: any = P.ieltsNamedBlock(c.text, snap), e: any = P.englishChecks({ ielts: R.readIelts(c.text), international_view: true }, c.text, 'https://example.test/c', 2027, snap)
  const s = (v: any) => `${v.listening}/${v.reading}/${v.writing}/${v.speaking}`
  const k = e?.checks, ok = e && !e.why && k.overall_proved && k.minimum_proved && k.band_range && !k.block_incomplete && !k.excluded
  console.log(JSON.stringify({ id: c.id, block: b?.complete ? s(b) : 'hold', written: ok ? s(e.components) : 'hold', via: e?.source ?? null, why: e?.why }))
}
