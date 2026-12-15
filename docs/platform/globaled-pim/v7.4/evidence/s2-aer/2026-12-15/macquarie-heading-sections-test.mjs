// S2-AER staged delta test: Macquarie aer.heading_sections (Decision M), run against the Pilot reader itself.
// Usage: copy coverage-sweep/{aer-table-map,entry,entry-html-table,entry-cells}.ts from Coursefinder-Pilot main into this folder, then
//   node --experimental-strip-types macquarie-heading-sections-test.mjs <path to S2-AER-MACQUARIE-DELTA.json>
// Fixture pages are synthetic: they are built only from the short lines already quoted in the S2-AER records (#2214, #2231); no stored page is used.
import { readFileSync } from "node:fs";
import { aerHeadingSectionRead, aerTableMappingProblem } from "./aer-table-map.ts";

const delta = JSON.parse(readFileSync(process.argv[2], "utf8"));

// The same conversion as security.aer_heading_section_mapping_v1 (migration 20261214010000), null fields dropped as jsonb_strip_nulls does.
function mappingFromRule(list) {
  const x = list.map((e, o) => ({ o, r: e.slice(0, e.indexOf("=")).trim().toLowerCase(), v: e.slice(e.indexOf("=") + 1).trim() }))
    .filter((e) => list[e.o].includes("="));
  const all = (r) => { const a = x.filter((e) => e.r === r).map((e) => e.v); return a.length ? a : undefined; };
  const first = (r) => x.find((e) => e.r === r)?.v;
  const kinds = [];
  for (const e of x.filter((e) => e.r.startsWith("kind:"))) {
    const k = kinds.find((k) => k.kind === e.r.slice(5));
    if (k) k.contains.push(e.v); else kinds.push({ kind: e.r.slice(5), contains: [e.v] });
  }
  const ml = first("max_lines");
  const strip = (o) => JSON.parse(JSON.stringify(o));
  return strip({ shape: "heading_section", audience: first("audience"), skip_text_contains: all("skip"),
    section: { start: all("start"), start_prefix: all("start_prefix"), stop: all("stop"), kinds,
      connectors: { or: all("or"), and: all("and") }, max_lines: ml && /^[0-9]+$/.test(ml) ? Number(ml) : ml } });
}

const mapping = mappingFromRule(delta.rule.value);
const results = [];
const check = (name, cond, detail) => results.push({ name, pass: !!cond, detail });

check("mapping equals the staged expected mapping", JSON.stringify(mapping) === JSON.stringify(delta.rule.expected_mapping), mapping);
check("mapping passes aerTableMappingProblem", aerTableMappingProblem(mapping) === null, aerTableMappingProblem(mapping));

for (const c of delta.tests) {
  const r = aerHeadingSectionRead(c.text, mapping);
  const rows = r.answer.rows.map((x) => ({ kind: x.kind, audience: x.audience, quote: x.quote, min_entry_score: x.min_entry_score }));
  const drops = r.dropped.map((d) => d.reason);
  const ok = JSON.stringify(rows) === JSON.stringify(c.expect.rows)
    && JSON.stringify(drops) === JSON.stringify(c.expect.dropped)
    && (c.expect.reason === undefined || r.reason === c.expect.reason);
  check(`${c.id} ${c.case}`, ok, { rows, dropped: drops, reason: r.reason });
}

const failed = results.filter((x) => !x.pass);
console.log(JSON.stringify({ reader: "aer-section-v1", passed: results.length - failed.length, failed: failed.length, results }, null, 2));
process.exit(failed.length ? 1 : 0);
