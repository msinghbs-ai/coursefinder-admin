// The two shapes on page HTML, through the shared page preparation: which of them can a real page give? usage: node page-check.mts PILOT_ROOT settings.json
import fs from 'node:fs'; import { pathToFileURL } from 'node:url'
const [root, sf] = process.argv.slice(2), f = `${root}/supabase/functions/coverage-sweep/`, st = JSON.parse(fs.readFileSync(sf, 'utf8')), alt = (x: string[]) => '(' + x.join('|') + ')'
const R = await import(pathToFileURL(f + 'ondemand.ts').href), P = await import(pathToFileURL(f + 'd74-proof.ts').href)
const snap = { ielts_block: { groups: st.A['english.ielts_band_group_patterns'], conn: alt(st.A['english.band_list_connectors']), every: st.B['english.every_band_patterns'], end_rx: '\\m(' + st.today['english.ielts_block_end_names'].join('|') + ')\\M' } } as any
for (const [n, h] of [['empty paragraph between, Unix line ends', '<li>IELTS Academic overall 7.0 with no sub-band below 6.0</li>\n\n<li></li><li>Writing 7.0</li>'], ['empty item between, Windows line ends', '<li>IELTS Academic overall 7.0 with no sub-band below 6.0</li>\r\n<li></li>\r\n<li>Writing 7.0</li>']]) {
  const t = R.prepareText(h), b: any = P.ieltsNamedBlock(t, snap); console.log(n, '|', JSON.stringify(t), '|', b?.complete ? `Writing read as ${b.writing}` : 'held')
}
