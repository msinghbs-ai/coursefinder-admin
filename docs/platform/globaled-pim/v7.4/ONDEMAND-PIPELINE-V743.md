# On-demand pipeline (v7.4.3)

S2-COORD, 21 Dec 2026 12:35 AEDT, at the Platform Admin's request (12:30): "have you recorded this mechanism into v7.4.3 folder in github? what should we call this? ondemand pipeline".

**The on-demand pipeline** is the sequence of v7.4.3 modules a configuration chat runs, for **one university at a time, given its name**, to take everything the platform holds about that university (the university itself, its courses with every course field, its academic entry requirements and its scholarships) from "not yet admitted" to either **admitted and visible on Website and Zoho** or **a recorded outcome** that says why there is no value. Admit now ([`MANDATE-ONDEMAND-V743.md`](MANDATE-ONDEMAND-V743.md)) is its admission stage.

**Revision 2, 21 Dec 2026 12:50 AEDT (Platform Admin, 12:43–12:44):** the configuration chat runs every stage to admission, qualifying and switching on its own version through gates (stage 7); COORD audits (§2a).

**Revision 3, 21 Dec 2026 13:20 AEDT (Platform Admin, 12:50):** "define ondemand pipeline in such a way that if a chat needs to run it on uni name, it should be able to complete uni/courses/aer/scholarship - all fields in the DB data admitted. it should use all modules of 7.4.3. intelligent enough to not get stalled on missing value on source and map it that way. and when run on different date it should purge the old evidence and data stored in storage to override the new fresh evidence. Keep the build development ongoing from lesson learnt from here." Added (and at 14:05, §1g solve ladder and §1h register marking): §0 (run on a university name), §1b (every area of a university and its route), §1c (missing values: outcomes, never a stall), §1d (a later run: fresh evidence replaces old), §1e (lessons into the build), §4c to §4e (the whole-university picture, a name to its id, did the run read), and the live position of each route on 21 Dec 13:00.

**Platform Admin, 21 Dec 2026 13:37: "approve what gets the data in."** Recorded in `coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md`: (1) a chat sets live reader rules for its claimed university itself, gated (§1f); (2) every configuration chat has its own lane key (§3); (3) engine blockers go straight to S2-Build (§1e); (4) Pilot PR names Engine-EvidenceRefresh, AdmitNow-Scholarships and AdmitNow-UniversityProfile are approved (§1e B2, B5, B7); (5) `read.skip_filled` off until B1 is live (a Platform Admin setting, §1d step 3).

It is binding with [`MANDATE-V743.md`](MANDATE-V743.md), the recipe's "Field expectations" ([`RECIPE-ADMIT-NOW-FIELD-CONFIG.md`](RECIPE-ADMIT-NOW-FIELD-CONFIG.md)) and [`MANDATE-UNIVERSITY-COMPLETION-V743.md`](MANDATE-UNIVERSITY-COMPLETION-V743.md). It introduces no engine, route, key name or schedule. Every call and query below was checked live on 21 Dec 2026 between 12:00 and 13:15 AEDT.

## 0. Run it on a university name

**Follow `MANDATE-ONDEMAND-V743.md` §0 (THE LOOP) step by step. It is the short version of this file and wins if they differ.**

0. **Start fresh, and look at one page first (Platform Admin, 21 Dec 2026 18:32: "for new uni just start with fresh scrapping").** Before any configuration: (a) capture a fresh copy of the university's course pages with a direct read (`ondemand_page_capture_v3(…, 'direct_first', null, null)`, $0; Firecrawl only where a direct read is refused); (b) open one live course page in the built-in browser and look at where each field really sits: the page's own course data (for example a JSON block with start dates and fees), hidden audience blocks, or text shown only after a click. Configure from what that shows. Then read the fresh copies with `fields_v1` **and** `page_text_v1` before qualifying: without page text every sample verdict is `no_page_text` and gate 3 fails (Western Sydney v37, 21 Dec). Check what each course is bound to: an old handbook year or a pathway page is an outcome or a rebind, not a reader problem. Never build a reader around a click until you have checked the value is not already in the page's markup or course data (Western Sydney, §7 second pass).
1. **Resolve the name to exactly one university.** Run the §4d query with the name. Take the row whose `canonical_name` equals the name the Platform Admin gave (case ignored). If no row is equal and more than one row matches, stop and ask which one; never take the largest. (Live: "western sydney" matches four providers: the university, its international college, Western Sydney College and UWS College.)
2. **Claim it** (completion mandate §2): one university until it is closed.
3. **Take the whole-university picture** (§4c) and the held checks (§4). They say, per area and field, how many courses are filled, settled without a value, open, or without any outcome yet.
4. **Work the areas in the §1b order.** Each area goes through stages 1 to 9 (§1). An area whose admission route is not built yet still goes through stages 1 to 7, so that the moment its route lands, stage 8 admits at once; record one `BLOCKER … no-route` line for it (§1c, §1e) and move to the next area. Never wait.
5. **Close** only when, for every area and field, **filled + settled outcomes = active courses** (§4c `open` and `no_outcome` both 0), or each remaining course group has one BLOCKER line with its owner (completion mandate §4). Gain 0 is never a close.
6. **Run it again on a later date** the same way. §1d says what replaces what.

## 1. The stages

`<p>` is the university's provider id. Calls are made from the chat's database connection (Supabase project `fxcwkweaxjtknorudmwp` only).

| # | Stage | Module and call | Run it when | Move on when |
|---|---|---|---|---|
| 1 | **Measure** | §4c whole-university picture; §4 held checks; `FIELD-PICTURE.sql` (classes per field); `READER-STATUS.sql` (reader per module); `UNIVERSITY-BOARD.sql` (board row) | at claim; after every switch-on and admission; at close | you know, per area and field: filled, settled, open (by outcome), no outcome |
| 2 | **Discover (UniScout, read)** | `security.uniscout_verdict_v1('<p>')`, `security.uniscout_field_verdict_v1('<p>', '<field>')`, `security.uniscout_view_candidate_v1('<p>')`, `security.uniscout_gate_v1('<p>')` | at claim | you know the course-page families, the international view (marker and click steps) and the shared pages (fee list, calendar, English policy, entry tables, scholarships listing, About page); the gate is null |
| 2a | **Discover again (UniScout on demand)** | `security.university_run_start_v1('<p>', '<chat, date, why>')` | only when the gate is not null, the course pages are unknown or the site changed; and on every later-date run (§1d). Once per university, never per course | the run has refreshed site maps, the fetch plan (every bound course address), sample, probe, University Profile and drafted mapping, and re-fetched the planned pages |
| 3 | **Capture (Firecrawl)** | `security.on_demand_open_v1('<chat>', '<why>', array['<p>']::uuid[], '<estimate>', null, null)`; per page `security.ondemand_page_capture_v3('<p>', '<own-site url>', '<why>', '<chat>', 'page_text', null, '<page_view steps or null>')` (check steps with `security.page_view_actions_check_v1`); last resort `security.ondemand_crawl_start_v1('<p>', '<why>', '<chat>')`; then `security.on_demand_close_v1('<id>')` | a page an area needs is not stored, is stored in the wrong view, or only as an older edition | every page the cohort needs is stored from the university's own host, in the right view and edition; credits recorded |
| 4 | **Bind (identity, GOLD2)** | `security.course_page_refind_report_v1('<p>')`; per course `security.course_page_refind_v1('<course>', '<why>', false, '<chat>')` (preview), then `true` (eligible only); test a page with `security.course_page_check_v1('<course>', '<url>', '<title>', '<identity>')` | after capture, before reading | each course is bound to its own page by its country's register code (CRICOS in Australia), then its own code, then its exact unique title ([full table](README.md#course-identity-in-every-country)); nothing printing another course's code is bound |
| 5 | **Read (reader container)** | `public.svc_ondemand_submit_v1('<p>', '<route>', array[<evidence>]::uuid[], p_mapping => <draft>, p_reason => '<why>')`; routes `fields_v1` (fees, intakes, English), `entry_tables_v1` (entry), `description_v1`, `calendar_v1`, `pdf_tables`, `page_text_v1`; results in `pipeline.reader_job_results` | to see what the current or draft configuration extracts and why it misses (`fee_status`, `intake_status`, `null_reasons`, `d74_proof`) | you can name the exact rule, view, year or identity that misses, **or** the page provably does not state the value (§1c) |
| 6 | **Configure (UniFinder's job)** | keys in `pipeline.reader_rule_keys`; one **cumulative** draft with `security.uni_adapter_mapping_save_v1('<p>', <mapping>, 'draft', null, '<why>', '<evidence>')`; central fee lists with `security.fee_schedule_register_v1(...)`; self-check each case with `security.mapping_case_verdict_v1('<p>', <version>, '<module>', '<job>', '<evidence>')` | after stage 5 | every case verdict matches: 5 positive, 1 must-be-empty, 1 conflict, 1 unchanged, each value in the "Field expectations" B format. **Must-be-empty cases are part of the configuration:** a page that does not state the value must come back empty with a `null_reasons` entry, so stage 8 records the outcome (§1c) |
| 7 | **Qualify and switch on (the chat, gated)** | (a) `security.uni_adapter_mapping_qualify_v2('<p>', <draft>, '<saved-version job>', '<chat>: <why>', '<baseline>')`, baseline `sample_only` (first write), `admitted_subset` or `admitted` (rows already admitted) or `pilot`; it saves a **new qualified version** (`saved.version`). (b) Per module, one call each: `security.mapping_module_activate_service_v1('<p>', '<module>', <saved.version>, '<chat>: <why>', 'coordination')`. (c) Retire with `security.uni_adapter_mapping_retire_v1('<p>', <v>, '<why>')` only versions no module points to and only your own. (d) Post `ACTIVATED` (§2a) | when stage 6 is proven and the hand-over is written (completion mandate §5) | **all gates in §1a hold**, `activated` is true, and the `ACTIVATED` line is merged. A refusal is a BLOCKER, never a reason to change thresholds or baseline until it passes |
| 7a | **Check which stored copy the read takes** | §4a query, with the job you qualified on | after switch-on, before stage 8 | each course is read from a copy in the declared view. A course read from a copy **not** in the declared view (for example the domestic view) is one BLOCKER line, class `engine`, owner S2-Build (release 104 §4). Do not re-capture or rebind to work round it |
| 8 | **Admit (read and write)** | after a switch-on: `public.ondemand_api_v1('<lane key>', 'preview', '{"universities":["<p>"]}'::jsonb)` then `'run'` with the same body, then `'status'` with `{"request":"<id>"}` every few minutes until `settled`. For values already extracted: `'admit_now'` with `{"universities":["<p>"],"fields":[...]}` (fields today: `links`, `fees`, `intakes`, `deadline`). **Then check the run's read step read pages (§4e).** A read of 0 pages after a switch-on is the read-skip fault (§1d step 3), not "nothing to do" | at once after stage 7a, without waiting for anyone | the request is settled with write receipts per field and its read step read the planned pages. Check `preview` first: `can_run` true, `open_run` null, $0 |
| 9 | **Verify and close** | (0) every held reason worked through the §1g ladder; every no-source course marked in the register (§1h); (a) §4 before and after; (b) §4b new receipts; (c) 3 receipts checked against the stored page quote; (d) Website v3 and Zoho v3 for those courses; (e) §4c again; (f) the §4f close report; the university record; `CLOSED` | after stage 8 settles | §0 step 5 holds. **Gain 0 is never a close:** go back to §4e, 7a and §4 reasons, and either fix by configuration (stage 6 again) or write one BLOCKER per remaining course group |

### 1a. The gates for stage 7 (all must hold; check them in the qualify result before the switch-on call)
1. `passed` is true and `saved.state` is `qualified`; `version_tested` is your draft; `saved.check.ok` is true.
2. For each module you switch on: `row_rule.<module>.ok` ≥ `min_ok_rows` and `row_rule.<module>.contradicting` = 0 (fees and intakes); for English and entry, the case results pass (`security.mapping_case_verdict_v1` for every case on the job).
3. Every must-be-empty page is in `pages_without_block` (or its case returns no candidate); every `sample[].verdict` is `ok` or `ok_calendar`.
4. The draft is cumulative from the switched-on version (`base_versions`), changes only the keys in your hand-over, and you switch on only the modules your hand-over names.
5. The switch-on call returns `activated: true`. It applies its own gates (confirmed reader build, case results or agreement ≥ `mapping.activate_min_agree` and coverage ≥ `mapping.activate_min_coverage`); a refusal is logged with its reason. Never call it again with another baseline, job or version to get a pass.

### 1b. Every area of a university, and its route (live 21 Dec 2026 13:00 AEDT)
Work them in this order. "Route today" is what admits on demand now; "Waits on" is the build item that completes the route (§1e).

| # | Area | Stored in | v7.4.3 modules | Route today | Waits on |
|---|---|---|---|---|---|
| 1 | **Courses offered** (which courses exist, CRICOS, level, duration) | `catalogue.courses`, `course_registrations` | National register (Layer 1); `layer1-departures-worker` is live | automatic from the register; nothing for a chat to admit | — |
| 2 | **Official link** | `courses.course_url`, `course_links` | UniScout, capture, bind, link proofs | `admit_now` field `links` | page-role rule per university (14 conflicts at Western Sydney) |
| 3 | **Fees** | `course_fees` | `fields_v1` with the fees module; central fee lists (`fee_schedule_register_v1`) | `run` and `admit_now` field `fees` | central fee lists in the container (#2390, release 103 §3); copy selection (104 §4) |
| 4 | **Intakes** | `course_intakes` | `fields_v1` with the intakes module; academic calendar (`calendar_v1`) | `run` and `admit_now` field `intakes` | **read after a switch-on (B1)**; copy selection (104 §4) |
| 5 | **Application deadline** | `course_intakes.application_deadline` | deadline proofs (database), central deadline tables | `admit_now` field `deadline` | moving to the container (Untether-Core C1) |
| 6 | **English** | `course_english_requirements` | `fields_v1` English; writer `security.d74_english_batch_v1` | none on demand (the automatic job was switched off 20 Dec 20:21) | **AdmitNow-Field-English** (approved); empty components read again (104 §2) |
| 7 | **Academic entry (AER)** | `course_entry_requirements`, `provider_entry_matrix`, `provider_entry_statements` | `entry_tables_v1`; AER v2 sources (`PDF_TABLE`, `HTML_TABLE`, `HTML_ACCORDION`); Layer 4 for expanded titles | none on demand (AER section read and outcome register switched off 20 Dec) | **AdmitNow-Field-AcademicEntry** (approved) |
| 8 | **Description** | `courses.description` | `description_v1`, `description_summary_v1` | none on demand (`d74-descriptions` off) | **AdmitNow-Field-Description** (approved) |
| 9 | **Duration** | `courses.duration_value`, `duration_unit` | register, then deadline-duration proofs | register (Western Sydney 306/306) | with AdmitNow-Field-Deadline |
| 10 | **Delivery mode** | `courses.delivery_mode` | `security.delivery_mode_read_v1` | none on demand | **AdmitNow-Field-DeliveryMode** (approved) |
| 11 | **Campus** | `course_campuses` | campus lists and aliases | none on demand | **AdmitNow-Field-Campus** (approved) |
| 12 | **Scholarships** | `scholarship.scholarships` | scholarship discovery → candidates → read → extraction (pinned model) → eligibility → publish; coverage `pipeline.scholarship_provider_coverage` | none on demand (discovery and read jobs off; settings on) | **AdmitNow-Scholarships** (approved 13:37) |
| 13 | **The university itself** (description, logo, international enrolment) | `catalogue.providers` | provider-description reader (pinned model, machine admission), registry profile | Provider Catalogue › Run now (a person); no lane-key route | **AdmitNow-UniversityProfile** (approved 13:37) |
| 14 | **Rankings** | `provider_rankings` | THE and ARWU readers, QS annual upload (standing rule) | per edition, not per university | a university with no row: check the edition's unmatched list (matching rule 1–4) |

For areas 6 to 13 the chat still does stages 1 to 7 now (capture, bind, read in the container, configure, qualify, switch on) and records one `no-route` BLOCKER per area. When COORD posts "route live" for that area, the chat runs stage 8 for it the same hour.

### 1c. Missing values: an outcome, never a stall
A course whose source does not state a value is **finished** for that field once the outcome is recorded from its own stored page. The platform's outcome register is `pipeline.course_field_absence` (classes in `pipeline.field_absence_classes`; per course `public.admin_course_field_outcomes_v1`). Never guess a value, copy one from another course, convert one, or set an outcome by hand (RULE 0 §8).

| Outcome class | Meaning | Settled? | What the chat does |
|---|---|---|---|
| `not_on_this_page` | the reader read the course's own stored page and it does not state the field | **yes** (verified negative for that copy) | nothing; re-opened by itself when a newer copy differs |
| `explicitly_not_stated` | the page says so (for example rolling applications, no closing date) | **yes** | nothing |
| `not_published_for_year` | the university's own list for the year does not name the course | **yes** | nothing |
| `not_applicable` | the field does not apply now (a deadline with no active intake; a campus for an online-only course) | **yes** | nothing |
| `on_other_stored_page` | another stored reading of the course holds a value | no | stage 4 (bind that page) and stage 5 |
| `identity_unresolved` | the page found is not proved to be this course's | no | stage 4 (GOLD2); a partial title goes to Layer 4 |
| `evidence_pending` | the page was asked for, or the read failed or was cut | no | stage 5; stage 3 if the page is not stored |
| `needs_source_discovery` | no stored page could be read for the field | no | stage 2a, then stage 3; if the university's own site does not publish it, one BLOCKER `source` |
| *(no row and no value)* | the field was never read for that course | no | stage 5; if the area has no route, one BLOCKER `no-route` |

How configuration makes missing values settle instead of stall: the reader returns an empty result **with a reason** when the course's section is present but carries no value (`null_reasons`), and a rule miss when it cannot find the section. So stage 6 always includes the must-be-empty cases, and §4c counts settled outcomes as done. Today the outcomes are recorded by the classifier (`security.field_absence_classify_v1`), which the gap controller called; the gap controller was switched off on 20 Dec, so **new outcomes are not being recorded on demand** until B3 (§1e). Until then, read the reason from the run's results (`null_reasons`, §4) and write it into the university record; do not write it into the register by hand.

### 1d. A later run: fresh evidence replaces old
When the pipeline is run again on another date, the newest copy of each source is the only one that counts, values are replaced from it, and old copies stop being used. What the platform does, and the gaps (§1e):

1. **Re-capture.** Stage 2a (`university_run_start_v1`) rebuilds the fetch plan from every bound course address, re-maps the site and re-fetches the planned pages; stage 3 re-captures central documents (fee list, calendar, entry tables, scholarships listing). An unchanged page keeps its copy (`evidence.reuse_unchanged_pages` = 1).
2. **The old copy stops being eligible.** A newer copy of the same address and view must replace the older one for reading and binding. **Gap B2:** copies are never closed today (30 days to 21 Dec: 150,189 new copies, 83 linked to the copy they replace, 0 given an end date), which is why reads still pick older and domestic copies (release 104 §4). Until B2, stage 7a catches it.
3. **Every page is read again on the current versions.** **Gap B1:** `security.read_needed_v1` skips a course page when the field has any value (for intakes, one dated row) and never looks at the reader version, so a switch-on or a new copy of an unchanged page is not read (Western Sydney 21 Dec 12:42: intakes v34 switched on, the run read 0 pages, 95 keys "unchanged"). Until B1 is live, the Platform Admin turns the setting `read.skip_filled` to `off` (Settings › Toolsets & limits, toolset `pipeline`; approved 13:37; the settings route needs the Platform Admin signed in), so every run reads every planned page; it goes back `on` when B1 is live.
4. **Values are replaced.** The writer replaces a changed value (receipt `replaced`) and keeps the earlier value in its history; previous-year rows are superseded (`security.course_previous_year_supersede_v1`); undated intakes of the year are retired (`security.intake_undated_retire_v1`). A value the new copy no longer states is withdrawn only through the governed withdrawal route (**gap B4**, release 100 §4), never deleted by hand.
5. **Old files are removed, safely.** A replaced copy's stored file is removed by the retention worker only after the value it backed has been replaced and `retention.evidence_min_age_days` has passed, and never while it backs a live value or an audit record (GOLD2: every live value points to its stored page). **Gap B5:** the retention worker is off, and its evidence rule only removes copies older than `retention.raw_hash_keep_years` (7 years). A chat never deletes evidence; a migration never drops or deletes (drops go to the Platform Admin as a paste file).

### 1e. Lessons into the build
- A BLOCKER of class `engine` or `no-route` is posted once, **straight to S2-Build** in `coord-s1/mailbox/LANES-TO-S2-BUILD.md` (format: `ENGINE · <lane> · <university> · <field> · <courses> · <what the engine does> · <evidence or job ids> · <release item if known> · <Melbourne time>`), with a copy line in the lane's outbox. S2-Build reads it every run; COORD folds it into the build order (`COORD-S1-TO-S1-BUILD.md`) within the hour, inside an approved Pilot PR name; a cause that needs a new name goes on the Platform Admin's daily list. When S2-Build's change is merged and read back, COORD posts "route live" or "fix live" to every lane, and the lanes run stage 8 for the universities it unblocks the same hour.
- Each lesson goes to `LESSONS-FIELD-CONFIG.md` as one line (date, university, field, what was learnt), and into this file when it changes a stage.
- **Build queue from this pipeline (release 105, 21 Dec 2026):**

| Item | What the engine must do (generic, no catalogue value) | Name |
|---|---|---|
| B1 | Read eligibility: a page is read again when the module's switched-on version or settings digest differs from the one its last read used, and a field counts as filled only when every printed part is held (intakes: every term dated; English: components) | Engine-ReaderGateMaintenance (with 104 §2) |
| B2 | When a new copy of an address is stored, the earlier copy of the same address and view is linked and closed for reading and binding; reads and bindings take only open copies, newest first | Engine-EvidenceRefresh (approved 13:37) |
| B3 | The on-demand run records, at its report step, the outcome of every unfilled course field it read (§1c classes) | Untether-Core (C1, run report) |
| B4 | Governed withdrawal of a value its newest copy no longer states (with receipt) | release 100 §4 (approved) |
| B5 | Retention removes the file of a closed copy once its value is replaced and the minimum age has passed; never one backing a live value or audit record; scheduled through the dispatcher | Engine-EvidenceRefresh (approved 13:37); switching the worker on is the Platform Admin's |
| B6 | Admit now and `run` cover English, academic entry, description, delivery mode and campus | AdmitNow-Field-English, -AcademicEntry, -Description, -DeliveryMode, -Campus (approved) |
| B7 | A lane-key on-demand route for one university's scholarships and for the university's own profile | AdmitNow-Scholarships, AdmitNow-UniversityProfile (approved 13:37) |

### 1g. Solve it, do not report it (Platform Admin, 21 Dec 2026 13:57–13:58)
"find the blocker, solve it and move on. whether is missing pages, unread extract values.. everything has to be done at chat, until there is no source … not you, chat need to fix it … make it independent end to end."

A blocker is a problem the chat solves in the same hour with the routes below, in this order. A `BLOCKER` line is written only when **every rung that applies has been tried and has failed**, and it names the rung and the refusal. Nobody else does this work for the chat: not COORD, not S3-UniAdmit.

| Rung | Problem it solves | Route (the chat's own database connection) | Done when |
|---|---|---|---|
| L1 Configuration | the reader misses a value the page prints; the wrong section, year, view or window | stages 5–7 (draft, cases, qualify, switch on); live rule §1f | the case verdicts and the §1a gates pass |
| L2 Evidence | the page is missing, old, in the wrong view (domestic instead of international) or cut | stage 2a UniScout on demand (not running: §5); stage 3 capture with the mapping's `page_view` steps (`security.ondemand_page_capture_v3`) | a copy from the university's own host, in the declared view and the target year, is stored |
| L3 Binding | the course is bound to no page, the wrong page or the wrong copy | `security.course_page_refind_v1('<course>', '<why>', false, '<lane>')` then `true`; `security.course_page_rebind_v1('<course>', '<url>', '<basis>', '<why>')`; test with `security.course_page_check_v1`. **Binding one chosen copy of the same address has no route yet** (release 107 P0-b, `course_page_bind_copy_v1`): post its ENGINE line once, keep the proved evidence pairs in the record, and run L4–L5 the hour S2-Build posts LIVE | `pipeline.coverage_course_pages` shows the course bound (`status = 'bound'`) to the copy in the declared view |
| L4 Read the right copy | the run reads another copy, or skips the page | `public.svc_ondemand_submit_v1('<p>', 'fields_v1', array[<the bound copies>]::uuid[], p_reason => '<lane>: <why>')` with the **switched-on** configuration (no `p_mapping`) | the job's results carry the value with `d74_proof` passing and `international_view` true |
| L5 Admit from that job | a value is read and proved but not written | fees: `security.reader_job_admit_fees_governed_v1('<job>', '<lane>')`; intakes: `security.reader_job_admit_intakes_governed_v1('<job>', '<lane>')`; other extracted values: `ondemand_api_v1(<key>, 'admit_now', …)` | write receipts (§4b) and the consumers show the value |
| L6 No source | the university's own site does not publish the value for that course (UniScout checked, the expected pages captured in the declared view and read) | the outcome from the read (§1c); then mirror it in the register (§1h) | the course and field carry a settled outcome and a register line |
| L7 Engine | a rung refuses for a reason configuration cannot change (RULE 0 §4) | one `ENGINE` line in `coord-s1/mailbox/LANES-TO-S2-BUILD.md` naming the rung, the call and the refusal | posted; the chat carries on with the next course group the same hour |

**Reports are for the record, not for the Platform Admin (Platform Admin 14:58: "why do i still have to hold hand of chats?").** The chat never asks the Platform Admin to open pages, verify in a browser, choose between sources or confirm a finding; it never lists outside websites as alternatives. Its reply ends with the footer only; detail goes into the university record, the register (§1h) and the ENGINE line. A rung that refuses is solved by the next rung or posted once to S2-Build; the chat then works the next course group or area in the same hour.

Rules: L3 to L5 work only on the course's own page proved by GOLD2 identity, and the writers keep every check (identity, international view, target year, quote on page, locks, Layer 4); a refusal from a writer is never retried with another copy to get a pass. Applied to Western Sydney's 14 domestic-copy courses: L2 (fresh international capture if none is newer), L3 (bind each course to its international copy), L4 (read those copies), L5 (admit from that job), then §4b.

### 1h. When there is no source: mark it in the register (Platform Admin, 13:57)
"until there is no source, then i need some marking or updating of courselink and aer file … so i'm not losing my mind of unavailable values at source."
- The register is the private Google Sheet "StudySearch AU 2027 — Course links and academic entry register" (never put its address in the repository, change its sharing or add duplicate tabs). The chat updates it itself through its Google Sheets connector:
  - **"<University> 2027" tab** (course links section): one row per course with CRICOS code, university course code, title, official link, and for each field with no value: `no source` and the outcome class (§1c), the address checked, the evidence id and the Melbourne date checked.
  - **"<University> entry 2027" tab** (academic entry, English): one row per course and country (India, Nepal, global where printed), status `admitted`, `held` (with reason) or `no source` (with the address checked, evidence id and date).
  - **"Field Configuration AU53" tab:** the university's row: status, next action, date and time.
- The sheet mirrors outcomes; it never sets one (RULE 0 §8). If the connector cannot write, the chat writes the same rows to `evidence/au-readers/<provider CRICOS>-links.csv` and `<provider CRICOS>-entry.csv` in this repository and lists the paths in its record; it does not hand the copying to anyone.
- A later run that finds a source turns the row into `admitted` the same way.

### 1f. Live reader rules (the chat, gated; Platform Admin 13:37)
A reader rule (`pipeline.reader_rules`) changes every course of a university at once, so it has its own gate.
1. **Scope:** `provider` scope for the university you have claimed only; keys from `pipeline.reader_rule_keys`. Never `global` or `country` scope (those stay with COORD and the Platform Admin).
2. **Before:** read the current value: `select field, rule_key, value from pipeline.reader_rules where provider_id = '<p>' and field = '<field>' and rule_key = '<key>' and retired_at is null;`. Choose 5 evidence ids that must pass and 1 that must stay refused, and record the guard's verdict on each (`security.course_page_check_v1` for link and page keys; a container read, stage 5, for reading keys).
3. **Set:** `select security.reader_rule_set_v2('provider', '<p>', null, '<field>', '<key>', '<value>'::jsonb, '<lane>: <why>; previous <value or none>');`
4. **After:** the same 6 verdicts again. If any of the 5 does not pass or the 1 is not refused, set the previous value back at once (or retire the rule if there was none) and post a BLOCKER.
5. **Post:** `RULE-SET · <university> · <field>.<key> · <value> · previous <value or none> · 5 pass / 1 refused after · <Melbourne time>`. COORD audits it within the hour (§2a) and sets the previous value back if the proof does not hold.

## 2. Who runs which stage
| Stage | Configuration chat (S3-FieldConfig, -EN, -AE, -2, …) | COORD | S3-UniAdmit |
|---|---|---|---|
| 0–6 | runs them | — | reads only |
| 7, 7a | qualifies and switches on its own version through the §1a gates; posts `ACTIVATED`. Sets live reader rules for its claimed university through §1f; posts `RULE-SET` | audits each `ACTIVATED` and `RULE-SET` within the hour (§2a) | — |
| 8 | runs it **with its own lane key** where one is issued | — | runs it for universities whose chat has no key |
| 9 | runs it, writes the record, closes | audits closures (with S3-Build QA) | — |
| §1e | posts engine and no-route BLOCKER lines **straight to S2-Build** (`coord-s1/mailbox/LANES-TO-S2-BUILD.md`) and a copy line in its own outbox | keeps the build order (integrator releases); posts "route live" | — |

**No relaying.** A configuration chat acts on its own findings and finishes the university itself, waiting on no one. Its outbox carries `ACTIVATED`, `RULE-SET`, `BLOCKER` (other than engine and no-route, which go to S2-Build), `CLOSED` and `HANDED-ON`; COORD reads them to audit, not to act for the chat.

### 2a. COORD's audit of a chat's switch-on
- The chat posts: `ACTIVATED · <university> · <module> v<new> (was v<old>) · qualify job <id> · rows ok <n> / contradicting 0 · empty pages <n>/<n> · <Melbourne time>`.
- In every hourly run COORD reads `pipeline.mapping_module_activations` (actor label `coordination`, reason starting with the lane name) and the version's qualification, and checks the §1a gates and the after-admission receipts.
- A switch-on that missed a gate, or whose admission wrote a wrong value, is switched back the same hour with `security.mapping_module_activate_service_v1('<p>', '<module>', <previous version>, 'COORD audit: <gate missed>', 'coordination')`, the values go through the governed withdrawal route, and the lane gets a notice. Two misses by one lane end its self-switch until the Platform Admin restores it.
- The same audit covers `RULE-SET` lines (§1f): COORD reads `pipeline.reader_rules` for the change, checks the 6 verdicts, and sets the previous value back if the proof does not hold.
- Platform Admin decisions 21 Dec 2026 12:44 and 13:37 AEDT: these replace "an author never qualifies, switches on or sets a live rule for its own work" for configuration chats working a claimed university through this pipeline, at provider scope. They do not cover global or country rules, platform settings, engine code, Pilot PRs, locks, Layer 4 or statuses set by hand.

## 3. Keys, spend and limits
- **Lane keys** (one per lane and API version; `pipeline.ondemand_api_actors`): `ondemand-v1-uniadmit` (S3-UniAdmit), `ondemand-v1-fieldconfig2` (S3-FIELDCONFIG-2), and, issued 21 Dec 2026 13:40 at the Platform Admin's approval, `ondemand-v1-fieldconfig` (S3-FieldConfig), `ondemand-v1-fieldconfig_en` (S3-FieldConfig-EN) and `ondemand-v1-fieldconfig_ae` (S3-FieldConfig-AE). Every configuration chat runs stage 8 itself. A lane key runs stored-only steps. A new lane key is issued only at the Platform Admin's request, with `security.ondemand_api_key_issue_v1('<lane>', '<Pipeline Operator account>')`, and checked with `security.api_usage_coverage_v1()`.
- **Spend:** stages 2a and 3 use Firecrawl and need no approval (D51, D52); the on-demand window records them. Stage 8 spends nothing. Areas 12 and 13 use a pinned AI model through their own routes; no other AI is used.
- **Never:** another host's page, robots.txt or a challenge page passed, a page printing another course's code bound, a guard loosened, a value guessed or copied, an outcome or status set by hand, evidence deleted, a lock or Layer 4 bypassed, code or a Pilot PR.

## 4. Held checks for one university (read only)
```sql
select b.field, coalesce(d.writer_reason, d.reason) why, count(*) checks, count(distinct d.course_id) courses
from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
where b.provider_id = '<p>' and b.created_at > now() - interval '24 hours' and d.receipt_id is null
group by 1, 2 order by 3 desc;
```

### 4a. Which stored copy the read takes (stage 7a)
`<job>` is the saved-version job the version was qualified on. It compares each tested copy with the copy the university's own reads used in the last 48 hours.
```sql
with t as (
  select r.evidence_id, e.source_url, e.captured_at
  from pipeline.reader_job_results r join pipeline.evidence_artifacts e on e.id = r.evidence_id
  where r.job_id = '<job>' and (r.output->>'international_view') = 'true'),
latest as (
  select distinct on (e.source_url) e.source_url, r.evidence_id, coalesce(r.output->>'international_view', 'null') intl, e.captured_at lc
  from pipeline.reader_job_results r join pipeline.evidence_artifacts e on e.id = r.evidence_id
  where e.source_url in (select source_url from t) and r.route = 'fields_v1' and r.recorded_at > now() - interval '48 hours' and r.job_id <> '<job>'
  order by e.source_url, r.recorded_at desc)
select case when l.evidence_id is null then 'not read' when l.evidence_id = t.evidence_id then 'same copy'
            when l.intl = 'true' then 'other copy, declared view' else 'other copy, NOT declared view' end how, count(*) courses
from t left join latest l using (source_url) group by 1 order by 2 desc;
```
`not read`, `same copy` and `other copy, declared view` go on to stage 8. `other copy, NOT declared view` is the BLOCKER in stage 7a.

### 4b. New receipts on the cohort (stage 9)
```sql
select b.field, count(*) receipts, count(distinct d.course_id) courses
from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
where b.provider_id = '<p>' and b.created_at > '<stage 8 start>' and d.receipt_id is not null
group by 1 order by 1;
```

### 4f. What a close reports (COORD-S1, 21 Dec 2026 15:30 AEDT, at S3-FIELDCONFIG-2's request of 14:31 and 14:45)
Every `CLOSED`, `HANDED-ON` and stage 9 result line states these, read live, never estimated:
1. **The exact difference, course by course.** For each field changed: the list of (course, value) keys before and after (for intakes, course and date), from the live catalogue rows, not only the §4 totals. **First fills** (a course that had no value) and **partial improvements** (another date or value on a course that already had one) are counted separately; only first fills move `FIELD-COVERAGE-ALL.sql`.
2. **Pages and credits.** Pages captured new, pages reused unchanged, and the Firecrawl credits actually charged, including child crawl credits, reconciled with the plan credit before and after the window (a window's own telemetry can under-count). Every window opened is closed.
3. **Identity and audience on the copy the writer used.** For each written value, the evidence id the receipt or job names, with its identity check (own CRICOS, then own code, then exact unique title) and its audience check (`international_view` on the newest signed reading) recorded as two separate results. A pass on another copy of the same address does not count.
4. **Direct governed writes read back.** A value written by a governed job writer (`reader_job_admit_*_governed_v1`) may not appear in §4b. Read back each admitted row id it returned (active, its job, its evidence, its quote) and check it on Website v3 and Zoho v3, as for §4b receipts.
5. **Negative outcomes after the code check.** An outcome of no value, not offered or another course is recorded only after the exact code check on that copy; a copy printing another course's code is never cited as the source of an outcome.

Build covers each step a chat had to do by hand to get here with a regression case in the item that removes it (for example the copy binding, release 107 P0-b).

### 4c. The whole-university picture (stage 1 and the close)
Per field: active courses, filled, settled outcomes (§1c), open outcomes, and no outcome yet. A field is done when `open` and `no_outcome` are both 0.
```sql
with p as (select '<p>'::uuid id),
y as (select extract(year from now() at time zone 'Australia/Melbourne')::int + 1 yr),
c as (select x.* from catalogue.courses x, p where x.provider_id = p.id and x.lifecycle_status = 'active'),
f as (
 select 'official link' field, count(*) filter (where c.course_url is not null) filled from c
 union all select 'fees', count(*) filter (where exists (select 1 from catalogue.course_fees z, y where z.course_id = c.id and z.status = 'active' and z.audience = 'international' and z.fee_year = y.yr)) from c
 union all select 'intakes (dated)', count(*) filter (where exists (select 1 from catalogue.course_intakes z, y where z.course_id = c.id and z.status = 'active' and z.intake_year = y.yr and z.start_date is not null)) from c
 union all select 'deadline', count(*) filter (where exists (select 1 from catalogue.course_intakes z, y where z.course_id = c.id and z.status = 'active' and z.intake_year = y.yr and z.application_deadline is not null)) from c
 union all select 'english', count(*) filter (where exists (select 1 from catalogue.course_english_requirements z where z.course_id = c.id and z.status = 'active')) from c
 union all select 'academic entry', count(*) filter (where exists (select 1 from catalogue.course_entry_requirements z where z.course_id = c.id and z.status = 'active')) from c
 union all select 'description', count(*) filter (where nullif(btrim(coalesce(c.description, '')), '') is not null) from c
 union all select 'duration', count(*) filter (where c.duration_value is not null) from c
 union all select 'delivery mode', count(*) filter (where c.delivery_mode is not null) from c
 union all select 'campus', count(*) filter (where exists (select 1 from catalogue.course_campuses z where z.course_id = c.id)) from c),
a as (select case a.field when 'official_url' then 'official link' when 'intakes' then 'intakes (dated)' when 'entry_requirements' then 'academic entry' else a.field end field,
   count(*) filter (where k.verified_negative or a.absence_class in ('not_published_for_year', 'not_applicable')) settled,
   count(*) filter (where not (k.verified_negative or a.absence_class in ('not_published_for_year', 'not_applicable'))) open
 from pipeline.course_field_absence a join pipeline.field_absence_classes k on k.code = a.absence_class join c on c.id = a.course_id
 where a.resolved_at is null group by 1)
select f.field, (select count(*) from c) courses, f.filled, coalesce(a.settled, 0) settled, coalesce(a.open, 0) open,
  greatest((select count(*) from c) - f.filled - coalesce(a.settled, 0) - coalesce(a.open, 0), 0) no_outcome
from f left join a using (field) order by 1;
```
University level and scholarships:
```sql
select p.canonical_name, (p.description is not null) description, (p.logo_url is not null) logo, p.enrols_international,
  s.discovery_status, s.candidates, s.candidates_admitted, s.scholarships_active, s.scholarships_published, s.layer4_open, s.next_action,
  (select count(*) from catalogue.provider_rankings r where r.provider_id = p.id) ranking_rows,
  (select count(*) from catalogue.provider_entry_matrix m where m.provider_id = p.id) entry_matrix_rows
from catalogue.providers p left join pipeline.scholarship_provider_coverage s on s.provider_id = p.id where p.id = '<p>';
```

### 4d. A university name to its id (§0 step 1)
```sql
select p.id, p.canonical_name, p.website, rc.iso_alpha2 country,
  (select count(*) from catalogue.courses c where c.provider_id = p.id and c.lifecycle_status = 'active') active_courses
from catalogue.providers p join ref.countries rc on rc.id = p.country_id
where p.lifecycle_status = 'active' and (p.canonical_name ilike '%<name>%' or p.display_name ilike '%<name>%' or p.short_name ilike '<name>'
  or exists (select 1 from catalogue.provider_aliases a where a.provider_id = p.id and a.alias ilike '%<name>%'))
order by active_courses desc;
```

### 4e. Did the run read anything (stage 8)
```sql
select s.step, s.n_in, s.n_out, s.detail->>'answer' answer
from pipeline.university_runs r join pipeline.university_run_steps s on s.run_id = r.id
where r.provider_id = '<p>' and not r.sandbox and r.started_at = (select max(started_at) from pipeline.university_runs where provider_id = '<p>' and not sandbox)
order by s.id;
```
A `read` step whose answer shows `"pages": 0` or no jobs right after a switch-on is gap B1: post the BLOCKER (owner S2-Build, release 105 B1) and name the Platform Admin lever in §1d step 3. It is not a close.

## 5. What is not available (21 Dec 2026 13:00)
- **Automatic producers are off** (20 Dec 20:11–20:24 AEDT): university workflow start, gap controller, course field reader, AER section read and outcome register, descriptions, deadline-duration, fees-English, link refresh. Admission happens only through this pipeline.
- **UniFinder** (the governed AI that proposes reader rules): `security.unifinder_lane_v1()` returns `UNIFINDER_MODEL_NOT_ROUTED`. Stage 6 is done by the chat. Turning it on is the Platform Admin's choice (a qualified, pinned model).
- **Chosen-course fees and intakes in stage 8:** paused until #2457 (release 100 §1) is live; whole-university requests only.
- **Central fee lists in the container:** wait for #2390 (release 103 §3).
- **Areas 6 to 13 in stage 8:** see §1b "Waits on".
- **Retention worker** (`retention-worker`, `evidence-storage-dedupe-daily`) is off; see §1d step 5.
- **Stage 2a, UniScout on demand (`security.university_run_start_v1`), does not run** (COORD live read, 21 Dec 2026 14:25 AEDT). It writes a run with no workflow template, which the dispatcher never claims: UNSW `0ebd5708` has stayed `planned` since 12:55 with 0 credits. An on-demand `run` for the same university supersedes it (UTS AE-75 run → `d969c099`, 12:24), and that run is stored-only (plan, read, admit; no fetch). Until S2-Build posts LIVE for release 107 §2: **do not start stage 2a.** Find pages with the stage 2 reads and the stage 4 refind previews, and capture them with stage 3 (`ondemand_page_capture_v3`, own host, declared view). Close any on-demand window opened only for a 2a run (0 credits). L2 in §1g means stage 3 until then.

## 6. Where it is used
- `S3-FieldConfig-Top5.md` §4 and §5 (S3-FIELDCONFIG-2's prompt) apply this pipeline to five universities.
- `MANDATE-UNIVERSITY-COMPLETION-V743.md` §2 (the unit of work) and §4a (capture) are stages 1–9 and 3.
- `MANDATE-ONDEMAND-V743.md` is stage 8.

## 7. Worked example: Western Sydney, 21 Dec 2026
1. **Hand-over** (#4197): draft v33 from switched-on v31, one key changed (`page_view.window_chars` 4000 → 13000, because the dates sat 6,413–12,236 characters into the international panel); saved-version job a915672e; 55 positive cases, 2 must-be-empty, 4 domestic controls.
2. **Qualify** (12:39): `uni_adapter_mapping_qualify_v2(…, 33, 'a915672e…', …, 'sample_only')` → passed; 20 sample pages; intakes `row_rule` ok 36 / contradicting 0; both must-be-empty pages in `pages_without_block`; saved as **v34**. (`active` is not a baseline value; the accepted ones are pilot, admitted, admitted_subset and sample_only.)
3. **Switch on** (12:39): `mapping_module_activate_service_v1(…, 'intakes', 34, …)` → activated, previous v31, build c769bd8e2940. Intakes only.
4. **Which copy** (12:40, §4a): of 56 tested pages, 2 read the same copy, 40 another international copy, 14 a domestic copy → BLOCKER engine, release 104 §4 (now also B2).
5. **Admit** (12:42, and again by 13:10): `run` started; **its read step started no read jobs**: 95 intake keys "unchanged", because the 55 courses each already had one dated row and the read skip does not look at the reader version (§4e) → B1.
6. **Whole-university picture** (13:05, §4c; 306 courses): campus 306 and duration 306 filled; English 295 filled, 4 settled, 6 open, 1 none; delivery mode 253 filled, 53 none; official link 257 filled, 25 open, 24 none; description 214 filled, 4 settled, 88 open; fees 179 filled, 126 open, 1 none; intakes 179 filled, 36 settled, 42 open, 49 none; academic entry 131 filled, 95 settled, 68 open, 12 none; deadline 0 filled, 160 settled, 146 open. University: no description, no logo; scholarships 27 active, 23 published, 2 in Layer 4.

Lessons: a hand-over that waits on someone else is a stall (revision 2); a switch-on that is not read is a stall (B1); an old copy that stays eligible is a wrong read (B2); a missing value without a recorded outcome looks like unfinished work for ever (§1c, B3).

### Western Sydney, second pass (COORD-S1, 21 Dec 2026 17:18–18:45, Platform Admin: "you perform this yourself")
1. **Fees:** ran the registered 2027 international fee lists on demand (`pipeline.svc_pilot_submit_nonce('fee-schedule-etl', {"mode":"dry_run"|"apply","schedule":"wsu_ug_2027"|"wsu_pg_2027","provider_id":…})`): 141 rows, 0 rejected, 135 fees re-verified, 107 older duplicates superseded, **0 new courses** (179 of 306). Of the 127 without a fee: 51 exit-only and 6 exchange or study abroad (no fee exists), 24 research degrees (HDR list prints several amounts per code; held), 46 coursework on neither list.
2. **Looked at one live page (built-in browser):** the course page carries its own course data in the markup (`intakeSessions`/`startDates`, `internationalFees`, `domesticFees`, `cricosCode`). **Start dates are one list for every student**; the Domestic/International toggle changes only fees and entry. The click every chat built since 3 Dec was never needed for intakes. Firecrawl click steps failed (500) or did not prove the view.
3. **Configuration, not engine:** draft v36 = v34 with `page_view.type = none` (start dates audience-neutral; no fee pattern on course pages). Read on 72 pages: 64 read, all `international_view` true. Qualified (sample_only): intakes ok 29, contradicting 0 → saved **v37**; switched on 18:13 (`mapping_module_activate_service_v1(…, 'intakes', 37, …, 'coordination')`, agreement 1, coverage 1).
4. **Admit on the bound pages** (the governed intake writer only takes pages bound in `coverage_course_pages`): read the bound copies on v37 (job 93a160c1, 47 bound pages read), then `reader_job_admit_intakes_governed_v1(job, 'COORD-S1')`: **4 new dates admitted, 92 unchanged**, both consumers refreshed (read-back showing 4).
5. **What the screen counted as missing:** 33 courses whose addresses now open landing pages (no longer advertised), 54 exit-only or exchange, 24 research degrees without a course page. These need recorded outcomes (B3), not values.
6. **Engine faults found (release 113):** a reader submission (e8b365df, 100 items) that never became a job blocks every later read of its 44 pages as "already queued"; the on-demand window close reports 0 Firecrawl units while credits were used.

Lessons: look at one live page before configuring (the value may already be in the page's own course data); a click that fails is a reason to look, not to retry; start a new university from a fresh direct read; read the bound copy, or the writer sees "no intake readings"; a coverage gap is often a course the university no longer advertises.
