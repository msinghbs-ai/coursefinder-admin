# Recipe: field configuration for Admit now (v7.4.3)

COORD-S1, 20 Dec 2026. **Revised 20 Dec 2026 — Platform Admin direction: course-link and evidence foundation first.** For every chat preparing university configuration so **Admit now** fills links, fees and intakes. Read [MANDATE-V743.md](MANDATE-V743.md), [MANDATE-ONDEMAND-V743.md](MANDATE-ONDEMAND-V743.md), this recipe, and the linked current field profile before acting. GitHub is the durable instruction and decision record, not the operational execution route; do not rely on chat memory.

**The stages of this recipe, with every module call, are the on-demand pipeline: [`ONDEMAND-PIPELINE-V743.md`](ONDEMAND-PIPELINE-V743.md) (Platform Admin, 21 Dec 2026 12:30).**

## Outcome and rules

The Platform Admin identifies the on-demand admission mechanism for the three basic fields as the resolved principal delivery blocker. The next priority is correct, current source coverage and configuration, not new engine development. Verify each actual run and its receipts; do not infer that every course or field is already admissible.

- **Course links are the foundation.** Resolve official course identity, international view, offering/variant, page family and current applicable evidence before interpreting dependent fields. Work whole-university cohorts, not isolated fixes. Prioritise missing, wrong, obsolete and unproven links and bindings, including already-populated links. Check the actual crawl/source register before declaring a source missing.
- A URL, a bound row, a recent capture, a linked evidence row or a prior admission alone is not proof of a correct and currently applicable source. Check the actual stored bytes/edition, role and identity; prefer the newest eligible verified copy, not merely the newest timestamp. A new capture of an old Handbook edition is still an old edition.
- Configuration only: UniScout source discovery and proof, UniFinder extraction and acceptance rules, reader mappings, fee schedules, calendars and page bindings through existing governed routes; UniRead in the container. No Pilot code, migrations, new PRs, custom engine, alternate writer, queue, schedule, database page parsing or broad paid captures.
- GOLD2: the university's own stored page/document; the country's register code first (CRICOS in Australia), then its own unique course code, then permitted exact unique title only when codes do not conflict ([Course identity in every country](README.md#course-identity-in-every-country)). Never use title fallback to override a different printed CRICOS. Preserve audience, campus, delivery and offering applicability; ambiguous/partial identity goes to Layer 4.
- Course-link recovery is not a blanket hold on delivery. Release already-qualified independent exact keys through UniAdmit as soon as eligible, including a properly registered central document proving a course. Do not wait for every link, every field, profile or university to finish.
- No manual lock, Layer 4 or acceptance gate bypass; no fee-period conversion, no invented dates, and no conflating applications closing with commencements.
- Make configuration changes as drafts separately from active rules. A configuration chat working a claimed university through the on-demand pipeline qualifies and switches on its own version through the gated calls, and COORD audits each switch-on within the hour (Platform Admin, 21 Dec 2026 12:44; [`ONDEMAND-PIPELINE-V743.md`](ONDEMAND-PIPELINE-V743.md) stage 7, gates §1a, audit §2a). Live reader-rule values for the claimed university are set by the chat too, at provider scope, through the gate in the pipeline's §1f (Platform Admin, 21 Dec 2026 13:37); global and country rules stay with COORD. If the configuration cannot express a case or the scoped existing route is unavailable, record exactly one blocker with evidence to COORD-S1 and continue other eligible work.
- No reliance on GitHub for production operations: existing Admin/API/container calls execute the work. GitHub retains the method, evidence and outcomes. Questions and results go to the existing COORD-S1 mailbox/outbox, not the Platform Admin.

## Field expectations: mandate for every chat that configures, tests or admits (Platform Admin, 21 Dec 2026 10:04)

Platform Admin, 21 Dec 2026 09:54–10:04: "why we gave so little gain with ondemand uniadmit, where are we stuck? configuration first in extraction and validation … the chats are doing processing but not yielding anything … you need to update recipe with Fields expectation and mandate for field value and format expectation, so any chat won't digress."

**This section is binding.** Every S3-FieldConfig lane (main, -EN, -AE), S3-UniAdmit, S3-Build QA and COORD read it **first, on every start and restart**, before their own file. It wins over chat memory, older briefs and earlier mailbox entries. A draft whose output does not match its field's row in section B is not handed over; a write that does not match it is reported as a wrong write.

Why it exists (live read 21 Dec 2026 09:58, 53 AU universities, 11,384 active courses): of 4,833 courses without a 2027 fee, only **53** had an extracted value waiting to be admitted. **2,790** had a bound stored page on which the reader found nothing; **1,990** had stored evidence not bound to the course. 2,778 of the 4,833 sit at 36 universities whose fees reader is not on the current build. 552 pages print the fee **and** 2027 on the international page and the rule still misses them. 1,012 courses had a proved official link ready, 338 of them at 11 universities where Admit now links had never been run. Lanes spent the night on single-case repairs and on fields that cannot be admitted yet. The order in section A stops that.

### A. Order of work: yield first

Choose the next item by **how many courses it will admit soonest**, measured live with `FIELD-PICTURE.sql`, never by an interesting case or by gap size alone. Take them in this order, largest course count first within each step:

| Step | What | Who | Done when |
|---|---|---|---|
| 1 | **Already proved, not admitted** (field-picture class 2), above all official links | S3-UniAdmit (whole-university Admit now) | the run settles with receipts |
| 2 | **Reader not on the current build** (`READER-STATUS.sql`: "not switched on" or "older build") | S3-FieldConfig lane for that field: **one** draft reading current pages | the lane qualifies and switches it on through the pipeline's §1a gates and admits the university itself (or S3-UniAdmit, where the lane has no key); COORD audits |
| 3 | **Printed but missed**: the value and the target year are printed on the course's international page, the current-build read found nothing (`output->>'fee_status'` or `intake_status` is `no_match` / `no_fee_pattern`) | S3-FieldConfig: **one** draft per university covering every page of that layout | as step 2 |
| 4 | **Wrong page bound**: domestic view, older edition, archive or generic page, while the right copy is stored | S3-FieldConfig through the binding route (Step 2 below) | rebound and re-read on the current build |
| 5 | **Not on the course page**, or **the right page is not stored**: the value lives in a central document (fee list, calendar, English policy, entry table), or the stored copy is the wrong view or edition | S3-FieldConfig: **capture it** (completion mandate §4a: Firecrawl credit is free to use; the mapping and UniScout say what and how), then register or bind it | captured, registered or bound, read in the container, admitted |
| 6 | Single-course exceptions, conflicts, Layer 4 | the owning lane | never ahead of steps 1–5 |

Rules for every step:
1. **One draft per university and field covers the whole cohort** of the same layout. Repairing one course's test case is not a work item unless it is the last thing stopping that draft.
2. **Measure before and after** with `FIELD-PICTURE.sql` for the same university and field. Report gain in **courses admitted**, not cases, jobs or posts. A draft that moves no course is reported as "no gain" with the reason.
3. A field with **no Admit now route yet** (today: English, academic entry, deadline, description, delivery mode, campus) is prepared and handed over, but never ahead of a fees, intakes or links item the same lane can do. Check `S1-BUILD-TO-COORD-S1.md` for "AdmitNow field live".
4. A blocker is **one line** to COORD with the evidence id, then the next item in this order, in the same hour.

### B. Value and format per field

Target year = next calendar year in Melbourne. Audience = international unless a field row says otherwise. "Printed" means printed on the university's own stored page or registered document, and signed by the container (`fields_v1` `d74_proof`), never read by a chat or a database search.

| Field | Stored as | The value must be | It may come only from | The reader must sign | Never |
|---|---|---|---|---|---|
| **Official link** | `catalogue.courses.course_url` | The exact full address of the course's own page on the university's own host; its international view where the university has one; a query string kept when it selects that view | A bound stored page whose identity is the course's CRICOS code, then its own course code, then its exact unique title (GOLD2) | identity basis; page role = course page; written address equals the read evidence's address in full (s2105, s2108) | a search or listing page, subject page, article, archive, other edition, generic faculty or "find a course" page, a page printing another course's code, a routed fragment (`#/course/…`) unless a rule names it |
| **Fees** | `catalogue.course_fees`: `fee_type = provider_current_tuition`, `audience = international`, `fee_year` = target year, `currency_code` as printed (AUD), `amount` as printed, `basis` = the printed period | One tuition amount for this course and target year, in its printed currency and its printed period: `annual` (reader period `year`), `first_year`, `total`, `semester` or `session` | The course's own international page, or a registered fee list joined by exact identity | `quote_on_page`, `aud_value`, `target_year`, `international_view` true; `domestic_view`, `year_disclaimer` false; `period_allowed`, `basis_proved` true when declared | converting a period (semester × 2, credit × points, total ÷ years); a range, "from" price, indicative minimum, domestic or Commonwealth-supported amount, last year's fee, a scholarship-discounted amount, an estimated total cost of study used as tuition, a per-credit price used as a programme fee |
| **Intakes** | `catalogue.course_intakes`: `intake_year` = target year, `intake_label` = the printed term ("Semester 1", "February", "Term 3"), `start_date` | One row per printed commencement term of the target year. `start_date` is a full date only when the day is printed, or when the approved calendar row for that term joins (Rule B: stated month equals the calendar start month); otherwise no date | The course's own page commencement block, plus the university's approved (international) academic calendar | year only from the signed container match of **this course's** commencement block (release 97 §1); `international_view` true | a deadline, orientation, census, enrolment, fee or navigation year used as the start; a day inferred from a month; an arbitrary general calendar; another edition's year |
| **Application deadline** | `course_intakes.application_deadline` on the **same** intake row | The printed closing date for that intake | The course page next to that intake, or a central deadline table joined by term and year | quote on page (container-signed, release 94 §3(b)); the date's role is "closing" | an opening date, "apply early" advice, a scholarship or accommodation deadline, a date for another intake or pathway, a date reused as a start |
| **English** | `catalogue.course_english_requirements`: `english_test_id` (IELTS Academic, PTE Academic, TOEFL iBT, Cambridge C1 Advanced, Duolingo, OET, CELPIP), `overall_score`, `component_scores` {`listening`,`reading`,`writing`,`speaking`} | The overall score and each band **as printed**, for one test, in one requirement group, applying to this course. "No band less than X" fills every component with X only because it is printed | The course's own page, or the university's English policy with a band chosen by a **printed** selector (study level, exact title, faculty or school printed on the course's own page) | overall and minimum proved, `quote_on_page`, `international_view`, block complete | a band inferred from the overall; two tests merged; another level's band; a progression, graduate-outcome or "on completion" statement (Southern Cross 096807M, 21 Dec); overwriting a conflicting retained value |
| **Academic entry** | `catalogue.course_entry_requirements`: `kind`, `audience`, `country_id`, qualification, `min_value` with `min_entry_score_basis` / `grade_scale` as printed, `quote` | Course-level prerequisites and alternatives first, then the applicable minimum. India, Nepal and global qualifications are separate rows, each with its own printed scale | The course's own page; the university's entry tables by country (registered, read in the container) | signed `entry_tables_v1` rows (country, qualification, scale, minimum each signed) | a country given to a country-free qualification; a converted scale; a general minimum applied over a course override; an AER53 override dropped |
| **Description** | `catalogue.courses.description` | The course's own overview text, plain text, within the configured section boundaries | The course's own page | quote on page; bound course | navigation, banners, another course's text, text written by a model |
| **Duration** | `courses.duration_value` + `duration_unit` (`years`, `months`, `weeks`, `semesters`) | The printed full-time duration in its printed unit | The course's own page | quote on page | part-time duration as full-time; a converted unit; a range collapsed to one value |
| **Delivery mode** | `courses.delivery_mode`: `on_campus`, `online`, `blended`, `on_campus_and_online` | The mode printed for this offering for international students | The course's own page | quote on page; international view | "apply online" read as online delivery; a campus default copied to the course |
| **Campus** | `catalogue.course_campuses` (approved campus ids) | Each campus printed for this offering | The course's own page | quote on page; approved campus alias | the provider's postal address or a provider-wide campus list |

### C. What "done" means

A university's field is done only when all four hold: its reader is switched on and current; the latest Admit now run for it has settled with receipts; sampled values show the same on Website v3 and Zoho v3; and every remaining gap has a reason (not published, held in Layer 4, manually locked, or needs a source). A draft, a test job, a screenshot, a qualification or a mailbox post is **not** done.

### D. No digression

- Start from this section and `FIELD-PICTURE.sql`, not from memory or the last chat.
- Do not add rules, layers, approvals, names or questions for anything this section answers.
- Hand over a draft only with, for every positive, the expected value **in exactly the section B format**, and for every negative, "no candidate".
- **One university until it is closed** ([`MANDATE-UNIVERSITY-COMPLETION-V743.md`](MANDATE-UNIVERSITY-COMPLETION-V743.md), Platform Admin 21 Dec 2026 10:24). Section A orders the work **inside** the claimed university; the board orders the universities. Claim, finish every field of your lane, hand over one cumulative version, write the record, post CLOSED, then claim the next.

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
3. If the value is printed but missed, compare the existing `fields_v1` output (`output->'fee'`, `output->'intakes'`, `output->'d74_proof'`) and effective active mapping/reader rule and build with the same signed evidence. Use UniFinder to prepare both extraction and acceptance rule differences, reusing prior qualified templates. Name the precise failed selector, pattern, role, year, edition, identity, audience or period; don't invent a new engine item. Use current module pointers, not max(mapping version). Read permitted keys from `pipeline.reader_rule_keys`. A live rule setter (`security.reader_rule_set_v2`) is **not** a draft save, and must not be used as one; for a provider-scope rule use the gate in `ONDEMAND-PIPELINE-V743.md` §1f (Platform Admin 13:37); global and country rules go to COORD. Save mapping drafts through the existing draft route:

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
5. Qualify each test-supported draft yourself on the current build (`security.uni_adapter_mapping_qualify_v2`) and switch on each module whose gates hold (`security.mapping_module_activate_service_v1`, actor label `coordination`), then post one `ACTIVATED` line for COORD's audit (Platform Admin, 21 Dec 2026 12:44; [`ONDEMAND-PIPELINE-V743.md`](ONDEMAND-PIPELINE-V743.md) stage 7, gates §1a, audit §2a). Include provider, field, active and proposed versions/rule key, evidence IDs/hashes, test job ID, controls, expected/actual values and the eligible and blocked cohort counts. Do not wait for the entire portfolio. Continue unaffected work.

6. **Keep only the latest proven version (Platform Admin, 20 Dec 2026 20:27).** List the older versions the new one replaces. When COORD-S1 switches the new version on, it retires every older version for that university in the same step (`security.uni_adapter_mapping_retire_v1`). An older version stays until the new one is proven and on.
7. **Every version is cumulative and independent (Platform Admin, 21 Dec 2026 10:07: "only keep the current version, older version is not required when we have cumulative version. make sure all reader and config are cumulative and independent").**
   - **Cumulative:** a new version is the university's **whole** current configuration. Start from the switched-on version of every module (`pipeline.mapping_module_state`), never from the highest version number, an older draft or chat memory. Change only your own module's keys; copy every other key byte for byte. The new version must be able to serve every module of that university on its own.
   - **Independent:** a version never depends on another version, another university or a chat. Shared keys (`identity`, `page_view`, `patterns`, `calendar`, `discovery`, `url_pattern`, `year_context`, `windows`) are one set for the whole university. If your module needs a shared key changed, change it once in your version and prove **every** module that reads it, not only yours.
   - **At switch-on** the lane (COORD in its audit, or when the lane cannot) qualifies the new version for each module it serves, moves every module that passes to it, and retires every version no module uses any more, in the same step. The target is **one switched-on version per university**.
   - **Live 21 Dec 2026 10:14:** 788 older versions retired (used by no module, older than the newest switched-on version). 12 universities still read fees and intakes from different versions: Adelaide, Charles Sturt, Curtin, La Trobe, Murdoch, RMIT, Melbourne, Newcastle, UTS, Wollongong, UNSW, Victoria University. Each needs one consolidated cumulative version (FC-19).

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
11. **A request for chosen courses** writes links for those courses only. The fresh read still covers the whole university (UI-18). **Corrected 21 Dec 2026:** for fees (and therefore intakes, the same cycle) a chosen-course request wrote four other SAE courses (request 43204661, cycle e8314701). Until release 100 §1 is live, use whole-university requests for fees and intakes (UA-16).
