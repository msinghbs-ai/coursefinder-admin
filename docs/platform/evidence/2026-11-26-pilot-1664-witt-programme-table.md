# Pilot #1664 (s1236 candidate, WITT programme-table scholarship extraction): kept as evidence

Closed without merging by S1-Build on 3 Dec 2026 (consolidated handover 21:10, Part A1). The PR was a held draft; its change and its reconstructed table fixtures are kept here so the work is not lost. Re-qualify against the exact stored HTML (evidence 0071e251-23a7-436d-b446-2ed042c2bdca) before any reuse.

## Description

Admin #1168. Narrow existing catalogue.ts labelSections shape guard for programme / scholarship value table. Existing labels switch and normal qualified reader/admission unchanged. Tests reconstructed from official WITT table shape, not stored raw source. Hold draft: S1-Build to confirm spec/ownership with other Scholarship owners; obtain exact stored HTML 0071e251-23a7-436d-b446-2ed042c2bdca, qualify actual reader and run targeted + governed CI before merging. Do not re-open request or alter spend/caps/consumer API. Lincoln tier and course mapping remains a separate shared normaliser defect.


## Change (unified diff)

```diff
diff --git a/supabase/functions/coverage-sweep/catalogue.ts b/supabase/functions/coverage-sweep/catalogue.ts
index 197d5da5e..b891ef20e 100644
--- a/supabase/functions/coverage-sweep/catalogue.ts
+++ b/supabase/functions/coverage-sweep/catalogue.ts
@@ -217,7 +217,62 @@ const pickUrl = (links: string[], baseUrl: string): string | null => {
   return null;
 };
 
+// Programme-specific scholarship tables: the source names the programme and its own benefit in adjacent cells.
+// Keep this in the existing label reader. The strict heading/header/shared-eligibility shape is required;
+// an arbitrary fees table, ambiguous duplicate title, unavailable award or pending qualification is not an award.
+function programmeTableSections(html: string): LabelSection[] {
+  const main = mainOf(html).replace(/<!--[\s\S]*?-->/g, " ").replace(/<(script|style|noscript|svg|template)\b[\s\S]*?<\/\1>/gi, " ");
+  const plain = (s: string) => decodeEntities(s.replace(/<[^>]*>/g, " ")).replace(/\s+/g, " ").trim();
+  const heading = /<h[1-4]\b[^>]*>\s*International Scholarships\s*<\/h[1-4]>/i.exec(main);
+  const details = /<h[2-5]\b[^>]*>\s*Scholarship details per programme\s*<\/h[2-5]>/i.exec(main);
+  const disclaimer = /<h[2-5]\b[^>]*>\s*Scholarship Disclaimer\s*<\/h[2-5]>/i.exec(main);
+  if (!heading || !details || !disclaimer || heading.index >= details.index || details.index >= disclaimer.index) return [];
+  const intro = plain(main.slice(heading.index + heading[0].length, details.index));
+  const after = main.slice(disclaimer.index + disclaimer[0].length);
+  const end = after.search(/<h[1-4]\b/i);
+  const terms = plain(end < 0 ? after : after.slice(0, end));
+  // These are source assertions, not fabricated defaults. Do not split a table without common international tuition eligibility.
+  if (intro.length > 1200 || terms.length > 3000 ||
+      !/\binternational students\b/i.test(intro) || !/\btuition fees\b/i.test(intro) ||
+      !/\bnew\b.{0,80}\binternational students\b/i.test(terms) ||
+      !/\b(?:eligible|offer)\b/i.test(terms) || !/\b20\d{2}\b/.test(terms)) return [];
+  const tableRegion = main.slice(details.index + details[0].length, disclaimer.index);
+  const tables = [...tableRegion.matchAll(/<table\b[^>]*>[\s\S]*?<\/table>/gi)];
+  const rowsOf = (table: string) => [...table.matchAll(/<tr\b[^>]*>([\s\S]*?)<\/tr>/gi)]
+    .map(row => [...row[1].matchAll(/<(th|td)\b[^>]*>([\s\S]*?)<\/\1>/gi)].map(cell => plain(cell[2])));
+  const candidates = tables.map(t => rowsOf(t[0])).filter(rows => rows.some(r => r.length === 2 &&
+    /^programme name$/i.test(r[0]) && /^scholarship$/i.test(r[1])));
+  if (candidates.length !== 1) return [];
+  const rows = candidates[0];
+  const at = rows.findIndex(r => r.length === 2 && /^programme name$/i.test(r[0]) && /^scholarship$/i.test(r[1]));
+  const byName = new Map<string, { title: string; amount: string; count: number }>();
+  for (const r of rows.slice(at + 1)) {
+    if (r.length !== 2 || !r[0] || !r[1]) continue; // category/header rows have no monetary value
+    const title = r[0], amount = r[1];
+    if (title.length < 8 || title.length > 180 || /\bpending\b|course page coming soon|subject to approval/i.test(title)) continue;
+    if (!/^(?:NZ\s*)?\$\s*[1-9]\d{0,2}(?:,\d{3})*(?:\.\d{2})?$|^NZD\s+[1-9]\d{0,2}(?:,\d{3})*(?:\.\d{2})?$/i.test(amount)) continue;
+    const identity = headingSlug(title);
+    if (!identity) continue;
+    const old = byName.get(identity);
+    if (old) { old.count++; continue } // even equal amounts cannot establish two distinct programme identities
+    byName.set(identity, { title, amount, count: 1 });
+  }
+  const out: LabelSection[] = [], used = new Set<string>();
+  for (const r of byName.values()) {
+    if (r.count !== 1) continue;
+    const name = r.title + " - International Scholarship";
+    const key = sectionKey(name, used);
+    // Ordinal keys are ambiguous when a table is reordered. Fail closed on slug truncation collisions.
+    if (key !== (HEADING_AWARD_PREFIX + headingSlug(name).toUpperCase()).slice(0, 56).replace(/-+$/, "")) return [];
+    out.push({ key, codes: [key], name, value_text: r.amount, url: null,
+      group: "International Scholarships", intro, body: ["Programme: " + r.title, "Scholarship: " + r.amount, terms] });
+  }
+  return out.length >= 2 ? out : [];
+}
+
 export function labelSections(html: string, baseUrl: string): LabelSection[] {
+  const programmeTable = programmeTableSections(html);
+  if (programmeTable.length) return programmeTable;
   const segs = segments(mainOf(html));
   type Cand = { i: number; rank: number; name: string };
   const cands: Cand[] = [];
diff --git a/tests/uat/cf-247-s1236-nz-programme-scholarship-table-contract.spec.mjs b/tests/uat/cf-247-s1236-nz-programme-scholarship-table-contract.spec.mjs
new file mode 100644
index 000000000..28ba5c8db
--- /dev/null
+++ b/tests/uat/cf-247-s1236-nz-programme-scholarship-table-contract.spec.mjs
@@ -0,0 +1,38 @@
+// Guards: Admin #1168 SCH-FU-04 / F-SCH — programme-specific scholarship row identity and benefit isolation, explicit international eligibility, ambiguous/unavailable row rejection and existing label-reader opt-in (synthetic regression, not stored-source acceptance).
+// Proposed s1236; Admin #1168. Synthetic HTML structure reconstructed from the official WITT page;
+// not the immutable stored capture. Controller must qualify against evidence 0071e251-23a7-436d-b446-2ed042c2bdca before release.
+import { test, expect } from '@playwright/test'
+import fs from 'node:fs'
+import { execFileSync } from 'node:child_process'
+const dir = fs.mkdtempSync('/tmp/s1236-')
+const out = dir + '/catalogue.mjs'
+execFileSync('node_modules/.bin/esbuild', ['supabase/functions/coverage-sweep/catalogue.ts', '--bundle', '--format=esm', '--outfile='+out, '--log-level=error'])
+const { awardSections, sectionHtml, sectionCode } = await import(out)
+const url = 'https://www.witt.ac.nz/international-students/international-scholarships'
+const fixture = (rows, terms='New full-fee paying international students with an offer for an eligible 2027 programme. Automatic tuition benefit; one year only.') =>
+  '<main><h1>International Scholarships</h1><p>Automatic awards for international students, applied to tuition fees.</p><h3>Scholarship details per programme</h3><table><tr><th><h3>Programme Name</h3></th><th><h3>Scholarship</h3></th></tr>'+rows+'</table><h3>Scholarship Disclaimer</h3><p>'+terms+'</p><h3>Need help?</h3><p>Unrelated navigation</p></main>'
+const row = (name, value) => '<tr><td>'+name+'</td><td>'+value+'</td></tr>'
+const good = row('New Zealand Certificate in Beauty Therapy','$1,500')+row('Bachelor of Applied Management','$2,500')
+test('s1236: table rows split using existing stable section keys; exact row and shared eligibility retained',()=>{
+  const page=fixture(good+row('Bachelor of Nursing','n/a')+row('Master of Professional Practice (Pending NZQA Approval)','$1,000')+row('Diploma in Cookery (Course page coming soon)','$1,000')+row('New Zealand Diploma in Arts and Design','$1,500')+row('New Zealand Diploma in Arts and Design','$1,500'))
+  const a=awardSections(page,url,{labels:true})
+  expect(a.map(x=>x.name)).toEqual(['New Zealand Certificate in Beauty Therapy - International Scholarship','Bachelor of Applied Management - International Scholarship'])
+  expect(a.map(x=>x.value_text)).toEqual(['$1,500','$2,500'])
+  expect(new Set(a.map(x=>x.key)).size).toBe(2)
+  for(const x of a){expect(x.url).toBeNull();expect(sectionCode(url+'#award-'+x.key.toLowerCase())).toBe(x.key)}
+  const first=sectionHtml(page,a[0].key,{labels:true})
+  expect(first).toContain('$1,500');expect(first).toContain('eligible 2027 programme')
+  expect(first).not.toContain('$2,500');expect(first).not.toContain('Bachelor of Nursing')
+  expect(first).not.toContain('Unrelated navigation')
+})
+test('s1236: no international eligibility, wrong header, or missing amount cannot invent a programme award',()=>{
+  for(const page of [
+    fixture(good,'Domestic students only.'),
+    fixture(good).replace('Programme Name','Tuition fee'),
+    fixture(row('New Zealand Certificate in Beauty Therapy','n/a')+row('Bachelor of Applied Management','contact us')),
+    fixture(good).replace('Scholarship Disclaimer','Fees'),
+  ])expect(awardSections(page,url,{labels:true}).filter(x=>x.name.endsWith(' - International Scholarship'))).toEqual([])
+})
+test('s1236: existing label gate off does not activate programme table fallback',()=>{
+  expect(awardSections(fixture(good),url).filter(x=>x.name.endsWith(' - International Scholarship'))).toEqual([])
+})
```
