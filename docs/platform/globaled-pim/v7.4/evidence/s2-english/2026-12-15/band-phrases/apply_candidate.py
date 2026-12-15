"""Suggested text of the band-phrase correction for S1-Build (Engine-EnglishBandPhrases). Edits a scratch copy only; every anchor must be found exactly once. Usage: apply_candidate.py COPY_ROOT"""
import sys, pathlib
R = pathlib.Path(sys.argv[1]) / 'supabase/functions/coverage-sweep'
def edit(f, pairs):
    t = (R / f).read_text()
    for a, b in pairs:
        if t.count(a) != 1: raise SystemExit(f'{f}: anchor found {t.count(a)} times: {a[:90]}')
        t = t.replace(a, b)
    (R / f).write_text(t)
edit('d74-proof.ts', [
 ('CNC = "(?:listening|reading|writing|speaking)"\n', '''CNC = "(?:listening|reading|writing|speaking)"
// Engine-EnglishBandPhrases: a value followed by "in <band>" belongs to the bands named there, never to every band
const NOT_SUBSET = "(?!\\\\s+(?:in|for)\\\\s+(?:the\\\\s+)?" + CNC + ")"
'''),
 ('let win = rest.substr(j, 400)\n', 'let win = rest.substr(j, 400)\n    const full = win\n'),
 ('    win = win.replace(/^[ ]+|[ ]+$/g, "")\n    let uniform', '''    // the same line after the cut, up to the next test: a band given its own score there is not covered by this block's every-band value
    let tail = full.split("\\n")[0].slice(win.length)
    if (endRx != null) { const tm = match(tail, endRx, false); if (tm) tail = tail.slice(0, tail.indexOf(tm[1])) }
    win = win.replace(/^[ ]+|[ ]+$/g, "")
    let uniform'''),
 ('(?:\\\\s+(?:score|at|of|minimum|at\\\\s+least))*\\\\s*:?)\\\\s*" + B, true)', '(?:\\\\s+(?:score|at|of|minimum|at\\\\s+least))*\\\\s*:?)\\\\s*" + B + NOT_SUBSET, true)'),
 ('    if (m) uniform = num(m[1])\n', '''    // the forms named by the reader rule english.every_band_patterns ({n} is the score); no row: the forms above only
    if (!m) for (const p of g.every || []) { m = match(win, p.split("{n}").join(B + NOT_SUBSET), true); if (m) break }
    if (m) uniform = num(m[1])
'''),
 ('''    for (const mm of matchAll(win, "\\\\m" + COMP + "\\\\s*(?:band|score|section)?''', '''    for (const mm of matchAll(win, B + "\\\\s+(?:in|for)\\\\s+(?:the\\\\s+)?" + COMP, true)) if (!(mm[2].toLowerCase() in vals)) vals[mm[2].toLowerCase()] = num(mm[1])
    if (conn != null) for (const mm of matchAll(win, "(?<![0-9]\\\\s)\\\\m(" + CNC + "(?:" + conn + CNC + ")+)\\\\s*(?:bands?|scores?|sections?)?\\\\s*(?:[:=-]|of|at\\\\s+least|minimum)?\\\\s*" + B + NOT_SUBSET, true)) {
      const last = mm.length - 1
      for (const c of matchAll(mm[1], COMP, true)) if (!(c[1].toLowerCase() in vals)) vals[c[1].toLowerCase()] = num(mm[last])
    }
    for (const mm of matchAll(win, "\\\\m" + COMP + "\\\\s*(?:band|score|section)?'''),
 ('(?:[:=-]|of|at\\\\s+least|minimum)?\\\\s*" + B, true)) {\n      if (!(mm[1]', '(?:[:=-]|of|at\\\\s+least|minimum)?\\\\s*" + B + NOT_SUBSET, true)) {\n      if (!(mm[1]'),
 ('    if (uniform != null) for (const k of', '''    // an every-band value fills a band only when the block gives no other band its own words: a band named with no score read for it holds the block
    // (all four named with one value is the every-band rule spelt out); a band scored on the same line after the block holds it too
    const named = new Set(matchAll(win, "\\\\m" + COMP + "\\\\M", true).map((x) => x[1].toLowerCase())), unread = [...named].filter((k) => !(k in vals))
    if (unread.length && !(named.size === 4 && Object.keys(vals).length === 0)) uniform = null
    if (test("\\\\m" + COMP + "[^0-9]{0,30}" + B + "|" + B + "\\\\s+(?:in|for)\\\\s+(?:the\\\\s+)?" + COMP, tail, true)) uniform = null
    if (uniform != null) for (const k of'''),
 ('''/^[0-9]([.][05])?$/.test(String(ie.lowest_band ?? ""))''', '''/^[0-9]([.][05])?$/.test(String(ie.lowest_band ?? ""))
      && !Object.values(ie.bands || {}).some((x) => Number(x) !== Number(ie.lowest_band))  // mixed bands are never written as the lowest one'''),
])
L = (R / 'ondemand.ts').read_text()
a = '      if (lowest !== null && !Number.isFinite(lowest)) lowest = null\n'
edit('ondemand.ts', [(a, '''      // Engine-EnglishBandPhrases: "no band below 6.5 in writing" is not a rule for every band; a band named with no score read for it leaves the lowest band unread
      const named = new Set([...win.matchAll(/\\b(listening|reading|writing|speaking)\\b/gi)].map((x) => x[1].toLowerCase()))
      if (nb && (/^\\s+(?:in|for)\\s+(?:the\\s+)?(?:listening|reading|writing|speaking)\\b/i.test(win.slice(nb.index + nb[0].length))
        || ([...named].some((k) => !(k in bands)) && !(named.size === 4 && vals.length === 0)))) lowest = null
''' + a)])
