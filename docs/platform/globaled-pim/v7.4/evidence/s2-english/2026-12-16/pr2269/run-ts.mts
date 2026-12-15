// usage: node run-ts.mts PILOT_ROOT settings.json cases.json MODE (today | A | AB)
import fs from 'node:fs'; import { pathToFileURL } from 'node:url'
const [root, sf, cf, mode] = process.argv.slice(2), f = `${root}/supabase/functions/coverage-sweep/`
const R = await import(pathToFileURL(f + 'ondemand.ts').href), P = await import(pathToFileURL(f + 'd74-proof.ts').href)
const st = JSON.parse(fs.readFileSync(sf, 'utf8')), alt = (x: string[]) => '(' + x.join('|') + ')'
const g = mode === 'today' ? st.today : st.A, block = { groups: g['english.ielts_band_group_patterns'], conn: alt(g['english.band_list_connectors']), every: mode === 'AB' ? st.B['english.every_band_patterns'] : [],
  skip_rx: alt(st.today['english.ielts_label_skip_patterns']), end_rx: '\\m(' + st.today['english.ielts_block_end_names'].join('|') + ')\\M' }
const snap = { ielts_block: block, english: { year_sources: ['not_required'], sources: ['course_page'], band_detail: 'per_band', quote_len: [8, 400], overall_range: [4, 9], tests_rx: '\\m(IELTS)\\M',
  overall_rx: '(overall[[:space:]]+(score[[:space:]]+)?(of[[:space:]]+)?{n}(?![.0-9])|(^|[^.0-9]){n}[[:space:]]+overall\\M)', minimum_rx: '(no[[:space:]]+band([[:space:]]+score)?[[:space:]]+below[[:space:]]+{n}(?![.0-9])|minimum[[:space:]]+(score[[:space:]]+)?(of[[:space:]]+)?{n}[[:space:]]+in[[:space:]]+each)' } } as any
const s = (v: any) => `${v.listening}/${v.reading}/${v.writing}/${v.speaking}`
for (const c of JSON.parse(fs.readFileSync(cf, 'utf8'))) {
  if (c.test !== 'IELTS') continue
  const b: any = P.ieltsNamedBlock(c.text, snap), e: any = P.englishChecks({ ielts: R.readIelts(c.text), international_view: true }, c.text, 'https://example.test/c', 2027, snap)
  const k = e?.checks, ok = e && !e.why && k.overall_proved && k.minimum_proved && k.band_range && !k.block_incomplete && !k.excluded
  console.log(JSON.stringify({ id: c.id, block: b?.complete ? s(b) : 'hold', written: ok ? s(e.components) : 'hold', via: e?.source ?? null, ...(e?.why ? { why: e.why } : {}) }))
}
