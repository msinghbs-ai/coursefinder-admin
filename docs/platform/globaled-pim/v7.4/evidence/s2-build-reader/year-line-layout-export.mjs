// S2-Build-Reader, 16 Dec 2026. Export B facts, taken from the reader itself rather than judged by eye. Offline; reads files, writes one CSV row a page to the screen.
// Run: node year-line-layout-export.mjs <checkout of #2266 e745b5224 with ondemand-fee-year-line.patch> <folder of page files> [target year]
// A page file is JSON: { provider, cricos, evidence_id, sha256, html, mapping } (the stored page and the mapping in use). Keep those files out of any repository.
// held_now: the fee is not read at e745b5224. setting_reads_it: it is read once its own year line is named. year_line still needs a person: a notice is never named.
import { pathToFileURL } from 'node:url'; import path from 'node:path'; import fs from 'node:fs'
const od = await import(pathToFileURL(path.resolve(process.argv[2]) + '/supabase/functions/coverage-sweep/ondemand.ts').href), Y = Number(process.argv[4] ?? 2027)
const q = (v) => `"${String(v ?? '').replace(/"/g, '""')}"`, esc = (s) => s.replace(/[\\^$.*+?()[\]{}|]/g, '\\$&')
const FIG = /\$\s?[0-9][0-9, ]*|(?<![0-9])[0-9]{1,3}(?:[, ][0-9]{3})+(?![0-9])/g
console.log('provider,cricos,evidence_id,sha256,held_now,reason,year_line,lines_between,figures_in_fee_row,figure_after_year_line,setting_reads_it')
for (const file of fs.readdirSync(process.argv[3]).filter((f) => f.endsWith('.json')).sort()) {
  const d = JSON.parse(fs.readFileSync(path.join(process.argv[3], file), 'utf8')), m = d.mapping, t = od.prepareText(d.html)
  const read = (line) => { const f = od.readFields(t, { ...m, patterns: { ...m.patterns, ...(line ? { fee_year_line: line } : {}) } }, Y, null, d.html); return { a: f.fee?.amount ?? null, s: f.fee_status } }
  const now = read(null); let facts = ['', '', '', '', '']
  if (now.a === null && now.s === 'year_not_associated') {
    const r = new RegExp(od.yearize(m.patterns.fee, Y), 'id').exec(t), g = r?.indices?.groups?.amount ?? r?.indices?.[1]
    if (g) {
      const lines = t.slice(t.lastIndexOf('\n', g[0] - 1) + 1).split('\n'), k = lines.findIndex((l, i) => i > 0 && l.includes(String(Y)))
      if (k > 0) { const line = lines[k].trim(), got = read(esc(line).replaceAll(String(Y), '{year}')); facts = [line.slice(0, 300), k - 1, (lines[0].match(FIG) || []).length, lines.slice(k + 1, k + 41).some((l) => l.search(FIG) >= 0), got.a !== null] }
    }
  }
  console.log([d.provider, d.cricos, d.evidence_id, d.sha256, now.a === null, now.s, ...facts].map(q).join(','))
}
