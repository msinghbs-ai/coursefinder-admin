// S2-Reader minimal reproduction (PC-V74-PARALLEL-01): reader identity read vs capture vet own-code check on the same synthetic page.
// Vet emulation of security.uniscout_own_code_kind_v1 (Pilot migration 20261216090000): the code as a whole word (\m..\M, case ignored) in the page text.
import { readCricosCodes, prepareText } from "./ondemand.ts"
const code = "082266F"
const vet = (text: string) => new RegExp(`(^|[^A-Za-z0-9_])${code}([^A-Za-z0-9_]|$)`, "i").test(text)
const m: any = {}
const cases: [string, string][] = [
  ["code printed in body text", `<html><body><h1>Master of X</h1><p>CRICOS code: ${code}</p></body></html>`],
  ["code only in a meta tag", `<html><head><meta name="cricos" content="${code}"></head><body><h1>Master of X</h1><p>Fees and intakes</p></body></html>`],
  ["code only in JSON-LD", `<html><head><script type="application/ld+json">{"@type":"Course","courseCode":"${code}"}</script></head><body><h1>Master of X</h1></body></html>`],
  ["code only in an attribute", `<html><body><h1>Master of X</h1><div data-cricos="${code}">Apply</div></body></html>`],
]
for (const [name, raw] of cases) {
  const text = prepareText(raw)
  const reader = readCricosCodes(raw, text, m).includes(code)
  console.log(JSON.stringify({ case: name, reader_identity: reader, vet_own_code_on_text: vet(text), vet_on_raw_html: vet(raw), disagree: reader !== vet(text) }))
}
