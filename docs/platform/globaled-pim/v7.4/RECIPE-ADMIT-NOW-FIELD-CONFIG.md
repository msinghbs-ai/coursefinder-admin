# Recipe: field configuration for Admit now (v7.4.3)

COORD-S1, 20 Dec 2026. **Revised 20 Dec 2026 — Platform Admin direction: course-link and evidence foundation first.** For every chat preparing university configuration so **Admit now** fills links, fees and intakes. Read [MANDATE-V743.md](MANDATE-V743.md), [MANDATE-ONDEMAND-V743.md](MANDATE-ONDEMAND-V743.md), this recipe, and the linked current field profile before acting. GitHub is the durable instruction and decision record, not the operational execution route; do not rely on chat memory.

## Outcome and rules

The Platform Admin identifies the on-demand admission mechanism for the three basic fields as the resolved principal delivery blocker. The next priority is correct, current source coverage and configuration, not new engine development. Verify each actual run and its receipts; do not infer that every course or field is already admissible.

- **Course links are the foundation.** Resolve official course identity, international view, offering/variant, page family and current applicable evidence before interpreting dependent fields. Work whole-university cohorts, not isolated fixes. Prioritise missing, wrong, obsolete and unproven links and bindings, including already-populated links. Check the actual crawl/source register before declaring a source missing.
- A URL, a bound row, a recent capture, a linked evidence row or a prior admission alone is not proof of a correct and currently applicable source. Check the actual stored bytes/edition, role and identity; prefer the newest eligible verified copy, not merely the newest timestamp. A new capture of an old Handbook edition is still an old edition.
- Configuration only: UniScout source discovery and proof, UniFinder extraction and acceptance rules, reader mappings, fee schedules, calendars and page bindings through existing governed routes; UniRead in the container. No Pilot code, migrations, new PRs, custom engine, alternate writer, queue, schedule, database page parsing or broad paid captures.
- GOLD2: the university's own stored page/document; CRICOS first, then its own unique course code, then permitted exact unique title only when codes do not conflict. Never use title fallback to override a different printed CRICOS. Preserve audience, campus, delivery and offering applicability; ambiguous/partial identity goes to Layer 4.
- Course-link recovery is not a blanket hold on delivery. Release already-qualified independent exact keys through UniAdmit as soon as eligible, including a properly registered central document proving a course. Do not wait for every link, every field, profile or university to finish.
- No manual lock, Layer 4 or acceptance gate bypass; no fee-period conversion, no invented dates, and no conflating applications closing with commencements.
- Make configuration changes as drafts separately from active rules. COORD-S1 independently qualifies and activates through the existing route; an author never approves their own draft. If the configuration cannot express a case or the scoped existing route is unavailable, record exactly one blocker with evidence to COORD-S1 and continue other eligible work.
- No reliance on GitHub for production operations: existing Admin/API/container calls execute the work. GitHub retains the method, evidence and outcomes. Questions and results go to the existing COORD-S1 mailbox/outbox, not the Platform Admin.

## Step 1. Establish the university baseline and source inventory

Run `FIELD-PICTURE.sql` through the Supabase connector for the named provider(s). It is read-only; target year is next calendar year in Melbourne time and reader build is the intended reader. Reconcile active courses and exact IDs/offerings. Retain source counts, not only admission counts.

| Class | Meaning in the field picture | Next action |
|---|---|---|
| 1 | Catalogue value present for target year (link = URL non-null) | Check identity/freshness; a proved changed value can be replaced by Admit now. Presence is not independent verification. |
| 2 | Extracted on current reader, not admitted | UniAdmit promptly on eligible scope. |
| 3 | Extracted on older reader | Fresh container read and qualification when needed; UniAdmit. |
| 4 | A page is bound, but no extraction | Check page identity and current usable stored copies first (Step 2); only then compare field configuration (Step 3). |
| 5 | Linked evidence, no bound page | Verify identity and bind in Step 2. |
| 6 | No linked stored evidence | Reconcile existing source/crawl register and official sources, then capture only genuinely missing approved sources (Step 2). |

These are diagnostic classes, not proof of freshness, correct identity, valid fee year/audience, a current configuration, usable source quality, or consumer visibility. A historical absence does not carry to a changed copy. For links specifically, a non-null URL is counted as present even if wrong; verify its own identity and source separately. Do not infer that class 6 = zero means every required 2027 page, document or central source is stored.

Inventory the existing source registrations, course links/bindings, crawl/site-map returns and stored evidence by URL, role and content hash. For each university reconcile the official course directory and all known course/Handbook page families, international fee pages and programme fee lists, current academic calendar, relevant intake/offer exceptions, and other field sources as applicable. Record each role: current verified, stored stale/invalid, current stored but unread/unbound, not published, missing, or unknown/access blocked. Record the target edition, selected international view, URL, evidence ID, full hash, capture date, read status, and applicable course/offerings. A fee list per subject or unit of credit is not automatically a programme tuition list. No new tracker: use the existing field configuration register and outbox.

## Step 2. Course-link foundation and evidence readiness — UniScout first

1. Inspect UniScout's current provider/field verdict and existing profiles/discovery results; reconcile outstanding course directory and official source coverage. Inspect UniFinder's current run/draft status, and reuse already qualified rules. Use these existing modules/routes for source coverage and configuration, not a fresh alternative crawler or per-course hand-authored pipeline. The unscoped global runner is not a substitute for a provider-scoped request; if the current scoped route is unavailable, send the exact blocker to COORD-S1. Continue permitted deterministic stored evidence work and eligible admissions without waiting for global profile completion.
2. Across the entire active university, group missing, incorrect, obsolete, unproven course links and no/stale bindings. Compare the course's registry registration and official own course page, prefer CRICOS then configured unique own code; a page printing a different registration is a conflict. When no applicable own course page exists record the exact reason; never invent a replacement.
3. For bound or linked evidence, compare the bound/used evidence ID and edition with the other available stored copies of the same official URL and approved companion URLs. Check both timestamps and the printed edition, content hash, signed reader result on the same bytes, correct identity and audience. A newer eligible stored page may already exist even when the binding points to a 2026 copy; read/rebind through the existing authorised route, never directly update a table or blindly choose the newest. Confirm the binding and signed read afterwards.
4. Preview re-find before applying. The preview is bounded and covers non-proven links, not necessarily exactly the field-picture class 5 cohort. Record the actual preview population and outcomes; do not extrapolate. Apply only proved, eligible exact course bindings, preserve manual locks and conflicts:

```sql
select security.course_page_refind_report_v1('<provider id>');
select security.course_page_refind_v1('<course id>', '<chat, date, why>', false, '<chat name>'); -- preview
select security.course_page_refind_v1('<course id>', '<chat, date, why>', true, '<chat name>'); -- eligible only
```

If a proven binding does not move to a newer applicable stored copy, use the established guarded binding/refresh route or send COORD-S1 the exact older/newer evidence IDs and failed transition. Do not clear a healthy binding to force a read, and do not bind a generic, conflicting or outdated offering. For genuine missing or stale sources, use UniScout and existing permitted capture mechanisms. Central sources first when they cover many courses; capture only actual missing current own-site evidence within existing authority and caps, respecting robots.txt/challenge restrictions. No routine recrawl when a usable copy already exists.

```sql
select security.ondemand_page_capture_v3('<provider id>', '<url on the university site>', '<chat, date, why>', '<chat name>', 'page_text', null, null);
```

5. Run the permitted link-only Admit now scope for changed eligible links; re-read the canonical link, binding and consumers. Other already eligible fields can be admitted in parallel. Do not wait for unresolved siblings.

## Step 3. Configure fields on current evidence — UniFinder and UniRead

Work the largest *recoverable, evidenced* layout or rule cohort, across undergraduate, postgraduate, diploma and other applicable levels. First classify the real cause: no applicable source, old edition or older binding, missing signed read, wrong identity/audience, missing printed field, printed but missed, incorrectly interpreted/proved, proved but unwritten, or consumer lag. Class 4 alone must never be described as a reader failure without comparing the current eligible stored copy.

1. Read 3–5 representative current usable stored pages. Include previous accepted and negative examples where useful. Use the existing signed page-text result for the same evidence bytes, or ask the container for a stored read (no Firecrawl/AI; bounded container execution):

```sql
select r.output->>'text' from pipeline.reader_job_results r
 where r.evidence_id = '<evidence id>' and r.route = 'page_text_v1' and r.status = 'ok'
 order by r.recorded_at desc limit 1;
select public.svc_ondemand_submit_v1('<provider id>', 'page_text_v1', array['<evidence id>']::uuid[], p_reason => '<chat, date, why>');
```

2. If the value is not printed check the current applicable official companion documents and prove the relationship: exact CRICOS/own code/unique title, international audience, year, amount and original period or offered term/calendar and scope. Register a fee list only when its printed year, format, basis and course applicability are supported by the existing registration route `security.fee_schedule_register_v1(provider, url, fee_year, basis, fee_period, label, reason, state, format)`. Hold unsupported unit, range, programme variant or scope; no inferred annualisation. For intakes, course's own offered term + applicable approved calendar is permitted only under existing acceptance rules. Never use an arbitrary general calendar.
3. If the value is printed but missed, compare the existing `fields_v1` output (`output->'fee'`, `output->'intakes'`, `output->'d74_proof'`) and effective active mapping/reader rule and build with the same signed evidence. Use UniFinder to prepare both extraction and acceptance rule differences, reusing prior qualified templates. Name the precise failed selector, pattern, role, year, edition, identity, audience or period; don't invent a new engine item. Use current module pointers, not max(mapping version). Read permitted keys from `pipeline.reader_rule_keys`. A live rule setter (`security.reader_rule_set_v2`) is **not** a draft save, and must not be used as one; hand the exact key/value to COORD for independent qualification and authorised activation. Save mapping drafts through the existing draft route:

```sql
select x.version, x.mapping from pipeline.uni_adapter_mapping_versions x
 join pipeline.mapping_module_state s on s.provider_id = x.provider_id and s.active_version = x.version
 where x.provider_id = '<provider id>' and s.module = '<fees|intakes>';
select security.uni_adapter_mapping_save_v1('<provider id>', '<new mapping>'::jsonb, 'draft', null, '<chat, date, why>', '<evidence ids used>');
```

4. Compare old and proposed mapping on the same stored evidence in the container. Minimum five positive pages and one negative that must yield no candidate; include a conflicting identity/audience, outdated edition, irrelevant fee/term, and retained unaffected control where applicable. Preserve the exact expected typed amount, fee period, year, audience, course ID and date precision. Extraction matching alone is not acceptance: inspect all required proof checks, especially first-year vs annual basis, international view, quote-on-page, correct course identity, expiry/build and protected holds.

```sql
select public.svc_ondemand_submit_v1('<provider id>', 'fields_v1', array[<evidence ids>]::uuid[],
 p_mapping => jsonb_build_object('by_provider', jsonb_build_object('<provider id>', '<new mapping>'::jsonb)),
 p_reason => '<chat, date, why>');
```

Check the results for that actual job in `pipeline.reader_job_results`. A done job, correct extracted amount or screenshot is not a qualified rule. If a required proof check fails, correct the configuration or hold case; no activation or admission of the affected candidate. Record the exact expected/actual output and failed check.
5. Hand each test-supported draft to COORD-S1 promptly for independent qualification on the current build (`security.uni_adapter_mapping_qualify_v2`) and activation (`security.mapping_module_activate_service_v1`) through existing authorised controls. Include provider, field, active and proposed versions/rule key, evidence IDs/hashes, test job ID, controls, expected/actual values and the eligible and blocked cohort counts. Do not wait for the entire portfolio. Continue unaffected work.

6. **Keep only the latest proven version (Platform Admin, 20 Dec 2026 20:27).** List the older versions the new one replaces. When COORD-S1 switches the new version on, it retires every older version for that university in the same step (`security.uni_adapter_mapping_retire_v1`). An older version stays until the new one is proven and on.

## Step 4. Admit now — existing three-field route only

S3-UniAdmit normally runs the on-demand job. A configuration chat may run its own scoped test as allowed by the mandate. First admit eligible links when the source foundation changes, then fees and intakes on validated evidence; independent proved keys may be delivered immediately. The admission request itself is stored-only, uses the current active configuration and existing container reader, and must not trigger source capture, AI, engine changes or GitHub.

```sql
select public.ondemand_api_v1('ondemand-v1-uniadmit', 'admit_now',
 '{"universities":["<provider id>"],"fields":["links"]}'::jsonb);
select public.ondemand_api_v1('ondemand-v1-uniadmit', 'admit_now',
 '{"universities":["<provider id>"],"fields":["fees","intakes"]}'::jsonb);
select public.ondemand_api_v1('ondemand-v1-uniadmit', 'status', '{"request":"<request id>"}'::jsonb);
```

Retain the request IDs and per-field receipt counts: filled, replaced, unchanged, held by exact reason, failed. If a whole field is held NOT_BOUND_TO_BUILD, send one line to COORD to carry forward legitimate qualification or rerun it; never bypass. Verify the current canonical record, official page values and Website/Zoho read-back. Retake the field picture for the same scope and compare net retained gain. Count no draft, read, green job or capture as data admission, and do not mark unchanged or failed fields as done.

## Step 5. Report and durable memory

Post after each material result in the existing COORD-S1 mailbox and maintain the existing field configuration register. Include:
- Provider/courses, target year, timestamp/build and before/after field picture; verified correct links, stale/mismatched/unbound/missing and current signed evidence separately.
- Crawl/source inventory and central document readiness by role; specific missing/stale sources, eligibility, evidence references and UniScout/UniFinder status.
- Active/proposed rule/mapping, test job, expected/actual values, negative controls and failed proof checks; correct cohort size (not assumed potential yield).
- Admit now request IDs, receipts and retained per-field gain/replacements, Website/Zoho outcomes; actual use of approved capture/AI/container budget (or unknown shared spend).
- Remaining exact blockers, owner, retry condition, and next executable cohort. Reuse lessons and existing work; do not repeat unchanged tests or rely on prior chat memory.

### Worked lesson — UNSW, 20 Dec 2026

Platform Admin provided the current website for 068782C (Bachelor of Information Systems, programme 3979). Live canonical 2027 first-year amount AUD 59,500 was already admitted on 18 Dec from evidence `f513aee1-a5c2-492d-ba87-c6a37f763e65`, which prints AUD 191,000 estimated degree total separately. The identical course URL remained bound to evidence `9f91bd71-82fe-4228-a2a9-33a855811844` captured 13 Dec AEDT, which prints only 2026 first-year AUD 56,500 and degree total AUD 181,000. Do not mistake old binding for absent published 2027 fee. Preserve the printed fee basis.

Live class 4 freshness review found 213 courses with a newer stored HTML copy at the same bound URL (not 213 eligible admissions). Check current signed edition and identity before reading/rebinding. Two real missing-fee cases: 119744E newer evidence `fd8e1eb9-56d2-4a70-9341-aa6fd2e828f5` prints 2027 AUD 63,500 first year; 106117F `bcb4cf6d-5363-464e-a6c3-1798dbc091c4` prints AUD 62,500 first year. Their previous fields results had no fee. UNSW active mapping v23 required a trailing phrase that those source layouts omit. Candidate test-only job `53113284-5179-4e30-b920-66025c86b980` on confirmed build c769bd8e2940 returned all five expected amounts and no amount for the 2026 negative; however every positive proof had `basis_proved=false`. **Extraction passes; acceptance not qualified; no activation/write attributed to this test.** COORD must review first-year proof separately, preserving existing controls. Source pages for old records 097998B, 061293K and 000949B print other CRICOS codes and must not be reused for the old course merely because the label or title looks similar. The complete result belongs in the existing outbox.

## Picture on 20 Dec 2026 18:30 AEDT (six universities, target year 2027)

| University | Field | Admitted | 2 Extracted, not admitted | 3 Older reader | 4 Stored, not extracted | 5 Linked, not bound | 6 Nothing stored |
|---|---|---|---|---|---|---|---|
| UNSW Sydney | fees | 276 | 2 | 0 | 218 | 152 | 0 |
| UNSW Sydney | intakes | 442 | 3 | 1 | 51 | 151 | 0 |
| UNSW Sydney | links | 405 | 53 | 0 | 40 | 150 | 0 |
| The University of Sydney | fees | 320 | 3 | 4 | 70 | 252 | 0 |
| The University of Sydney | intakes | 343 | 0 | 0 | 54 | 252 | 0 |
| The University of Sydney | links | 324 | 50 | 0 | 1 | 274 | 0 |
| Monash University | fees | 328 | 0 | 1 | 161 | 47 | 0 |
| Monash University | intakes | 302 | 1 | 30 | 156 | 48 | 0 |
| Monash University | links | 341 | 55 | 0 | 94 | 47 | 0 |
| UTS | fees | 295 | 5 | 0 | 44 | 60 | 0 |
| UTS | intakes | 263 | 0 | 2 | 77 | 62 | 0 |
| UTS | links | 300 | 37 | 0 | 1 | 66 | 0 |
| RMIT University | fees | 382 | 0 | 0 | 27 | 98 | 0 |
| RMIT University | intakes | 266 | 36 | 4 | 103 | 98 | 0 |
| RMIT University | links | 109 | 282 | 0 | 18 | 98 | 0 |
| Adelaide University | fees | 202 | 3 | 0 | 43 | 251 | 0 |
| Adelaide University | intakes | 220 | 0 | 0 | 28 | 251 | 0 |
| Adelaide University | links | 243 | 6 | 0 | 1 | 249 | 0 |

**Historical interpretation (superseded by the revised steps above):**
- Class 2 for links at RMIT (282) is the quickest win: Admit now fills it.
- The largest gaps are class 4 (stored, reader finds nothing) and class 5 (stored, not bound). Most of them need configuration, not new captures.
- Class 6 is zero in this snapshot; this alone does not prove all current 2027 source editions, course links or required central documents exist. Verify the source inventory first.


## Lessons from the first live Admit now runs (20 Dec 2026)

From S3-UniAdmit (UNSW, Sydney, Monash, UTS, RMIT, Adelaide, CQU, CSU), S3-FieldConfig and S3-Build QA.

1. **Links move first and fast. Fees and intakes do not.** Across 8 universities there were 718 retained writes: 434 links filled, 265 replaced and 19 intake dates. No fees were written. The fee and intake gaps are evidence and configuration gaps, not engine faults.
2. **A whole field is held by `NOT_BOUND_TO_BUILD`** after a reader build change: UNSW fees v23 and RMIT fees v20. A carry-forward does not fix it when the rules were last checked on the previous year's pages. The rules need checking against current-year pages on the current build.
3. **`NOT_ACTIVE` fees** (CQU, CSU) mean the university has no fee rules switched on yet. Build them first (step 3).
4. **Don't trust the status total.** It counted rows examined, not writes (658 against 121 real writes). Release 81 fixes it. Until then, count the writer receipts.
5. **Check link replacements by kind of page:**
   - Sydney had 2 links filled with a 2025 archived handbook page.
   - Adelaide had 41 explicit 2027 `/int/` links replaced with generic degree addresses.
   - CSU had scholarship and careers articles bound to courses by CRICOS code.

   The link writer has no page-role check. Add a provider rule or binding hold so that articles, archives and other editions never bind, before running links for that university.
6. **A stored page is often an older edition.** For 213 UNSW class 4 courses a newer copy of the same address is stored. Re-bind to the newest copy of the same address before changing reader rules. Never reset a healthy or locked binding.
7. **Pages printing another course's CRICOS code** (UNSW 061293K, 097998B, 000949B) stay held. Never repair identity with a pattern.
8. **One pattern fix can unlock a group.** Removing one trailing condition from UNSW fees v23 read 63,500 and 62,500 correctly (test job 53113284-5179-4e30-b920-66025c86b980). Keep the printed first-year basis; never annualise.
9. **Central fee pages can be per credit or a programme total.** UNSW prints per unit of credit; AGSM prints programme totals. Never multiply, and match a programme total only by exact unique title and audience.
10. **`NOT_READ` or no run** means the university already had an open run. UTS had joined a stale scheduled run from 6 Dec; CQU showed `HELD:NO_READ_RESULT`. Report the request id to COORD-S1 and do not replay it.
11. **A request for chosen courses** writes links and intakes for those courses only. The fresh read still covers the whole university (UI-18).
