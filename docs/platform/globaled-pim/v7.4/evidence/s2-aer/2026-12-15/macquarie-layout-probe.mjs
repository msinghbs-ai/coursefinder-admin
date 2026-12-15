// S2-AER layout probe: synthetic HTML layouts run through Pilot readPageText (page-text.ts, as the aer_section_read route prepares text) then aerHeadingSectionRead.
// Needs page-text.ts, ondemand.ts, page-meta.ts and the four AER reader files from Coursefinder-Pilot main beside it. Run: node --experimental-strip-types macquarie-layout-probe.mjs
import { readPageText } from "./page-text.ts";
import { aerHeadingSectionRead } from "./aer-table-map.ts";
const m = {"shape":"heading_section","audience":"international","section":{"start":["Academic requirements"],"stop":["How is the international selection rank calculated","English language requirements"],"kinds":[{"kind":"minimum_grade","contains":["International selection rank"]}],"connectors":{},"max_lines":3}};
const wrap = (b) => `<!doctype html><html><head><title>Bachelor of Arts | Macquarie University</title></head><body><main><h1>Bachelor of Arts</h1><p>Study a broad range of subjects.</p>${b}</main></body></html>`;
const cases = {
  L1_h3_p: `<h3>Academic requirements</h3><p>International selection rank: 70</p><h3>English language requirements</h3><p>IELTS 6.5</p>`,
  L2_h3_spans: `<h3>Academic requirements</h3><div><span>International selection rank</span><span>70</span></div><h3>English language requirements</h3>`,
  L3_dl: `<h3>Academic requirements</h3><dl><dt>International selection rank</dt><dd>70</dd></dl><h3>English language requirements</h3>`,
  L4_inline_div: `<div>Academic requirements</div><div>International selection rank: <strong>70</strong></div><div>English language requirements</div>`,
  L5_heading_inline: `<p><strong>Academic requirements</strong> International selection rank: 70</p><h3>English language requirements</h3>`,
  L6_table: `<h3>Academic requirements</h3><table><tr><td>International selection rank</td><td>70</td></tr></table><h3>English language requirements</h3>`,
};
const out = {};
for (const [k, html] of Object.entries(cases)) {
  const t = readPageText(wrap(html), "https://www.mq.edu.au/study/find-a-course/courses/bachelor-of-arts").text;
  const r = aerHeadingSectionRead(t, m);
  out[k] = { lines: t.split(/\n+/).filter(Boolean).slice(0, 8), rows: r.answer.rows.map((x) => x.quote), dropped: r.dropped.map((d) => d.reason + ":" + d.quote), reason: r.reason };
}
console.log(JSON.stringify(out, null, 1));
