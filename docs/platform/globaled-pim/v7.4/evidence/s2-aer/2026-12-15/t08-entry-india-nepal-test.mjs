// S2-AER T08 (PC-V74-PARALLEL-01 v7.4.1): India and Nepal entry policy through the existing deterministic HTML table reader.
// Runs Pilot's own entryHtmlTableRead (entry-html-table.ts -> entry-cells.ts entryCellRead) with the AER minimum rules from Pilot's
// tests/fixtures/aer-minimum-rules.mjs (the values COORD sets as global reader rules; the live rows are not read here).
// Needs entry-html-table.ts, entry-cells.ts, entry.ts and aer-minimum-rules.mjs from Coursefinder-Pilot main beside it.
// Run: node --experimental-strip-types t08-entry-india-nepal-test.mjs   (synthetic pages only; no stored page, SQL or network)
import "./aer-minimum-rules.mjs";
import { entryHtmlTableRead } from "./entry-html-table.ts";
const refs = [["IN", "IND", "India"], ["NP", "NPL", "Nepal"], ["LK", "LKA", "Sri Lanka"], ["BD", "BGD", "Bangladesh"], ["PK", "PAK", "Pakistan"], ["AU", "AUS", "Australia"]]
  .map(([a2, a3, name]) => ({ a2, a3, name, official: null }));
const page = (head, rows) => `<html><body><h1>Undergraduate entry requirements for international students</h1><table><thead><tr>${head.map((h) => `<th>${h}</th>`).join("")}</tr></thead><tbody>${rows.map((r) => `<tr>${r.map((c) => `<td>${c}</td>`).join("")}</tr>`).join("")}</tbody></table></body></html>`;
const read = (html) => entryHtmlTableRead(html, refs, [], {}, { providerCountry: "AU" });
const results = [];
const t = (id, kase, ok, detail, finding = null) => results.push({ id, case: kase, result: ok === null ? "BLOCKED" : ok ? "PASS" : "FAIL", finding, detail });

const A = read(page(["Country", "Qualification", "Undergraduate"], [
  ["India", "CBSE / CISCE Class XII", "Overall average of 65%"], ["", "State Board Higher Secondary Certificate", "Overall average of 70%"],
  ["Nepal", "NEB Grade 12", "GPA of 2.8 out of 4"], ["Sri Lanka", "GCE A Levels", "minimum of 8 points"],
  ["Bangladesh", "Higher Secondary Certificate", "Contact the admissions team"], ["Pakistan", "HSSC", "Not applicable"]]));
const row = (r, c, q) => r.answer.rows.find((x) => x.country_code === c && (!q || x.qualification_name === q));
let x = row(A, "IN", "CBSE / CISCE Class XII");
t("T08-a", "India CBSE/CISCE Class XII 65%: country, qualification, scale, value", x && x.min_value === 65 && x.grade_scale === "percentage", x && [x.country_code, x.qualification_name, x.min_value, x.grade_scale]);
x = row(A, "IN", "State Board Higher Secondary Certificate");
t("T08-b", "India state board under a blank (carried) label 70%", x && x.min_value === 70 && x.grade_scale === "percentage", x && [x.country_code, x.qualification_name, x.min_value]);
x = row(A, "NP");
t("T08-c", "Nepal NEB Grade 12 GPA 2.8 out of 4: country, scale, value", x && x.min_value === 2.8 && x.grade_scale === "gpa", x && [x.country_code, x.qualification_name, x.min_value, x.grade_scale, x.min_grade]);
t("T08-c2", "Nepal scale denominator (out of 4) kept as a field", x && ("out_of" in x || "out_of" in (x.conditions || {})), x && Object.keys(x),
  "F2: the reader computes out_of (entryCellMinimum) but the row drops it; catalogue.provider_entry_matrix has no denominator column, so 4 survives only in min_grade text");
x = row(A, "BD");
t("T08-d", "Unprinted threshold ('Contact the admissions team') gives no number", x && x.min_value === null && x.grade_scale === "none", x && [x.qualification_name, x.min_value, x.grade_scale]);
x = row(A, "PK");
t("T08-e", "'Not applicable' in a qualification+requirement table is dropped as no_minimum_published", !x && A.dropped.some((d) => d.reason === "no_minimum_published" && d.country === "PK"),
  x ? [x.qualification_name, x.min_value] : A.dropped, "F1: with a qualification column the cell is 'HSSC: Not applicable', which misses the not-applicable test, so a row 'HSSC: Not applicable' with no minimum is proposed");

const B = read(page(["Qualification", "Undergraduate"], [["Indian School Certificate (ISC)", "Overall average of 65%"], ["All India Senior School Certificate (CBSE)", "Overall average of 65%"],
  ["Nepalese Higher Secondary Education Board", "GPA of 2.8 out of 4"], ["Sri Lankan GCE A Levels", "minimum of 8 points"], ["Pakistani HSSC", "Overall average of 60%"]]));
t("T08-f", "Board-named rows map to IN and NP by the board's own words", ["IN", "IN", "NP", "LK", "PK"].join() === B.answer.rows.map((r) => r.country_code).join(), B.answer.rows.map((r) => [r.country_code, r.qualification_name]));

const C = read(page(["Country", "Qualification", "Undergraduate"], [["Nepal", "Indian CBSE Class XII completed in Nepal", "Overall average of 65%"], ["India", "CBSE Class XII", "Overall average of 60%"],
  ["Sri Lanka", "GCE A Levels", "minimum of 8 points"], ["Bangladesh", "HSC", "GPA of 4.0 out of 5"], ["Pakistan", "HSSC", "Overall average of 60%"]]));
const np = C.answer.rows.find((r) => /completed in Nepal/.test(r.qualification_name)), inr = C.answer.rows.find((r) => r.qualification_name === "CBSE Class XII");
t("T08-g", "No cross-country leakage: an Indian board taken in Nepal stays NP; India's 60 never appears on a Nepal row", np?.country_code === "NP" && np.min_value === 65 && inr?.country_code === "IN" && inr.min_value === 60
  && !C.answer.rows.some((r) => r.country_code === "NP" && r.min_value === 60), C.answer.rows.map((r) => [r.country_code, r.qualification_name, r.min_value]));

const D = read(page(["Country", "Undergraduate"], [["India", "Overall average of 65%"], ["Nepal", "GPA of 2.8 out of 4"], ["Sri Lanka", "minimum of 8 points"], ["Bangladesh", "Not applicable"], ["Pakistan", "Overall average of 60%"]]));
t("T08-h", "Country-only table: 'Not applicable' dropped; India and Nepal values read", D.dropped.some((d) => d.reason === "no_minimum_published" && d.country === "BD") && D.answer.rows.find((r) => r.country_code === "IN")?.min_value === 65,
  D.answer.rows.map((r) => [r.country_code, r.qualification_name, r.min_value]));
t("T08-h2", "Country-only table rows carry a qualification name", D.answer.rows.every((r) => r.qualification_name), D.answer.rows.map((r) => JSON.stringify(r.qualification_name)),
  "F3: qualification_name is '' for every row; public.svc_entry_matrix_record then drops each as missing_quote_or_qualification (a lost row, never a wrong value)");

t("T08-i", "Audience proven per row (international vs domestic)", null, "not a reader output",
  "F4: neither the reader row nor svc_entry_matrix_record's insert sets audience; catalogue.provider_entry_matrix.audience defaults to 'international'. Audience is proven only by which page is registered as the source. Needs a disposable copy to test a domestic-page control (SQL stage)");

const failed = results.filter((r) => r.result === "FAIL").length, blocked = results.filter((r) => r.result === "BLOCKED").length;
console.log(JSON.stringify({ case: "T08", reader: "html-table-v1", pass: results.length - failed - blocked, fail: failed, blocked, results }, null, 1));
