# v7.2 close: reader gaps and self-recovery

**Status:** In release (Pilot #2169). Live read-back is added to CURRENT-STATE.md when it is merged and deployed.
**Approval (Rule 0.1):** "v7.2 close: reader gaps and self-recovery", approved by name, in writing, by the Platform Admin on 10 Dec 2026 07:52 AEDT ("build today").
**Kind:** generic engine work (UI and engine, Rule 0.1). No university, address, course code, word list, pattern, amount, year or phrase is written into the code or the migrations (Rule 0.5 and 0.7). Every number is a setting (G2). Each university's use is configuration: reader rules, mapping versions, fee list registrations and reason rows.

## The eight items

| # | Gap | What changes | Configuration it needs |
|---|---|---|---|
| 1 | The calendar recorder read a date only as "1 Mar", "Mar 1" or "1/3/2027", and a year only from the quote, a markdown heading or the page title. A calendar printing "1-Mar" under "Academic Year 2027" was refused "prints no day and month". | Reader rule `intakes.calendar_date_forms` (named forms: `day_month`, `month_day`, `day_month_year_slash`, `day_hyphen_month`, `day_month_year_dot`, `year_month_day`; no value = today's first three). Reader rule `intakes.calendar_year_heading_patterns` (regular expressions naming `{year}`): a whole line of the stored text that matches proves the year (`year_basis` `year_heading`), after the quote and a markdown heading, before the title. | Per university: the forms it prints, and its heading line wording. |
| 2 | A D74 refusal `INTERNATIONAL_VIEW_UNPROVED` or `DOMESTIC_VIEW_SELECTED` could only be closed, sent to Layer 4, re-found or re-read from the same copy. Nothing captured the declared international view. | `pipeline.gap_reason_actions.view_action` = `recapture_declared_view`: the gap decider first re-captures the course page through the university's declared view (page_view `query`; `data_path` with no `{any}`; `intl_url` with a suffix that is not a fragment; or any view that declares steps, item 8), on its own host, then the reason's own action applies. Capped per university; once an address in the retry window. The stored page gets `page_text_v1` and `fields_v1` reads, so D74 judges it with the rest. | COORD sets `view_action` on the two reason rows (below). |
| 3 | The verified fee-list apply needed "$" before each row's amount. Some lists print the currency once, in the amount column header, and bare amounts in the cells (for example "55,100"). | `fee_schedule_registrations.amount_header_quote` (with `bare_amounts`), set through `security.fee_schedule_registration_amount_header_set_v1` (logged, reversible). The reader (fee-schedule-etl v0.9.17) proves the header printed on the same stored document (one line, or wrapped over up to three) and sends it with each row. The apply reads a bare amount, standing alone, only when every row carries that same header, it equals the declared one, and it names the currency by reader rule `fees.schedule_currency_header_patterns` (and no code from `fees.foreign_currency_codes`). Every other D-4 proof is unchanged; the header goes into each receipt. | Per list: the header, the currency header rule, and an amount cell rule that reads bare cells. |
| 4 | The $0 direct read of an on-demand capture accepted only HTML, so a university's own JSON data address came back `DIRECT_NOT_READABLE` and fell to Firecrawl at a credit a page. | ondemand-crawl v1.12.0: the direct read (with or without a cookie) keeps a page served as HTML, JSON or plain text, stored as text. robots.txt and the challenge check are unchanged. | None. |
| 5 | A reader rule was global or for one university. A rule true for every university of one country had to be global (Rule 0.7). | `pipeline.reader_rules_country` (scope "country", ISO alpha-2). Precedence: the university's own value, its mapping's rules block, its country's value, the global value. Set through `security.reader_rule_set_v2` (and `public.admin_reader_rule_set_v2` on Configuration › Rules, which shows country values and offers the live country list). Re-judgement keys include country rows (an empty part until one exists, so nothing is re-judged until a country value is set). The entry minimum rules are read for each university: container entry-table jobs are grouped by rule set; coverage-sweep reads each university's values and reads its items in groups. | The `aer.minimum_patterns` rank line moves from the global value to the AU value (done after deploy by the rule route; recorded in CURRENT-STATE). |
| 6 | D74 proved an annual fee basis only from the fee quote's own words. Where the page prints the basis beside the table (the reader's period quote), every row was held `FEE_BASIS_UNPROVED`. | `security.d74_fee_proofs_v2`: or the reader's period quote carries the basis words (`fees.basis_patterns`) and is printed on the same stored page. The period read must still be an allowed period; other proofs unchanged. | None. |
| 7 | "The newest copy" of a page could be any evidence type (an extraction input, a scholarship page, a domestic copy). | `security.page_copy_rank_v1`: the copy of the type the readers read (settings `pages.course_copy_types` = source_snapshot, `pages.course_copy_mimes` = text/html) first, then one holding the international view (its fields reading says so, or its address carries the declared view), then the newest. Used by the page re-find (one candidate per page: a page and its declared query view are one), the link-matches-store check and the gap decider's stored copy. | None (settings hold today's values). |
| 8 | Some sites show the international or next-year view only after a click (a year menu, a fees tab, an audience switch kept in browser storage). | Mapping `page_view.actions`: Firecrawl steps `click {selector[, all]}`, `wait {milliseconds | selector}`, `scroll {direction}`. Nothing is typed, pressed or submitted, so no sign-in is used and no challenge is passed. Checked by `security.page_view_actions_check_v1` and the mapping check; carried by `security.ondemand_page_capture_v3` to ondemand-crawl, which sends them with one Firecrawl scrape after robots.txt; a challenge page is refused. | Per university: a mapping version declaring its steps (selectors from its stored page). |

## COORD addition to item 3 (same writer path, 10 Dec)

`public.svc_fee_schedule_apply`, which the verified fee-list apply calls, failed with 42702 "column reference r.* is ambiguous": its loop variable `r record` and the table alias `r` of its registration read clash, so no `schedule_verified` write had ever succeeded (seen live on CSU `csu_intl_2027_oncampus`: source qualified 41/41, 5 new fees refused). The registration read's alias is renamed (`fr`); nothing else changes (migration `110200`, md5 `8f8efc0e` checked first; the read-back runs the writer past that read inside a savepoint).

Not in this pull request: fee lists whose rows print the CRICOS code and the amount on separate lines (NIDA, AFTRS). The reader pairs a code and an amount within one table row; pairing across lines needs a new row-layout rule key and reader code in fee-schedule-etl (`parseRows`), with its own proof that a pair is never mis-joined. That is a separate engine change for approval by name.

## COORD additions (ii) to (v), 10 Dec (same paths, inside the approved scope)

| # | Gap | What changes | Where |
|---|---|---|---|
| ii | The page re-find returned `already_proven` before reading the university's reader rule `all.course_page_preference`, so a preferred page that also proves the course never replaced a proven binding (JCU about 91, VU, Adelaide, VU Sydney). | A proven binding (not a person's) of a university with a preference value is checked against it: when the rule chooses one page that proves the course, the binding moves to it, with the re-find's own log and receipt; when it chooses none, or no page is proven, the binding stands (`already_proven`, as before). No Layer 4 item is raised for a proven binding. | `110400`; `course_page_refind_v1` |
| iii | The fees qualifier row rule required `fees.basis_patterns` even for a per-period fee; the fee list's source agreement compared only fees of the same period family. | The row rule proves a period outside the annual family by `fees.period_patterns` (`security.d74_fee_period_proved_v1`, as D74). The agreement also accepts an annual admitted fee equal (within 1) to the list's per-period fee times the registration's `periods_per_year`; for the check only, fees stay as printed. | `110200`; `mapping_sample_row_rule_v2` (6d5b4803), `fee_schedule_source_register_v1` (481db74d) |
| v | `intakes.year_sources` could not name `mapping_year_context`, which `fees.year_sources` can. | The key accepts it, and `d74_intake_proofs_v1` passes its reader job to `d74_year_source_v2` (the job carries the mapping's year_context). The global value (`quote`) is unchanged: configuration per university. | `110000`; `d74_intake_proofs_v1` (203e6f7c) |

| B | The qualifier row rule proved the fee year with `d74_year_source_v1` (no reader job), so `mapping_year_context` never counted (ANU fees v10: 3 OK, 16 year unproved; SAE the same). | `d74_year_source_v2` with the sample's reader job: the same year proof as D74. | `110200`; `mapping_sample_row_rule_v2` |
| pref-year | `all.course_page_preference` could not prefer the current-year handbook page without a year in the rule (Canberra, 22 courses). | A pattern may name `{year}`, set to the reporting year (as year_context). | `110400`; `course_page_refind_v1` |
| D74 | The fees and English admission tick was starved: in the hour before 09:20 AEDT it made 4 fee batches and 8 English batches (43 intake batches), each run about 58 s. A batch judges its whole reader job (`d74_course_pages_v1`, about 130 ms a page), and each page read its stored text twice through the per-job view `reader_job_item_results` (17 to 49 ms a lookup; the readings table answers in 1 to 4 ms). | `d74_course_pages_v1` reads the stored text from `reader_job_results` (the same reading; the fenced lookup keeps its item test): rolled back on a 369-page job, 48.8 s to 29.5 s. The tick's time budget is the setting `d74.fields_tick_seconds` (today's 15 s), and each field may batch up to `d74.field_jobs_per_tick` jobs a tick (candidates 10 to 20 in the rehearsal probe). The rest of the gain is configuration: each 40-row batch re-judges the whole job, so a job of 350 pages takes about 9 calls; `d74.field_rows_per_batch` at about 400 (with `d74.field_readbacks_per_batch` raised to match) makes it one. Scoping a batch to its own rows would change the cross-page conflict check, so it is not done. | `110300`; `d74_course_pages_v1`, `d74_fields_tick_v1`, `d74_field_candidates_v1` |

Left out (would put the release at risk today; each needs its own approval by name):
- **(iv) Week-grid calendars** ("MON 22 Semester 1 begins" under a month heading): the recorder would need to find the quote's position in the stored text and read the month from the nearest heading line above it (a new date form and a month heading rule key). Position-aware reading of the stored text is new recorder logic with its own risk of a wrong month; not built.
- **Fee lists printing the CRICOS code and the amount on separate lines** (NIDA, AFTRS): a new row layout in the fee-list reader (`parseRows`) with a proof that a pair is never mis-joined; not built.

## Migrations (Pilot)

| File | Item | Replaces (md5 checked first) |
|---|---|---|
| `20261214110000_cf247_v72close_calendar_date_forms.sql` | 1 | `calendar_decision_record_v1` (4aef317e), `reader_rule_check_v1` (c56a98b2) |
| `20261214110100_cf247_v72close_reader_rules_country_scope.sql` | 5 | `reader_rule_v1` (16b28b2c), `reader_rule_in_mapping_v1` (fd02508c), `admin_reader_rules_v1` (bbdcf4cf), `d74_judgement_key_v1` (6c818beb), `d74_job_inputs_key_v1` (5ddafe66), `aer_section_sweep_v1` (2b3489ef), `aer_container_submit_v1` (66565bcf) |
| `20261214110200_cf247_v72close_fee_list_bare_amounts.sql` | 3 (and the COORD addition) | `svc_fee_schedule_apply_verified_v1` (627c0b60), `svc_fee_schedule_registrations_v2` (d56fa23f), `svc_fee_schedule_apply` (8f8efc0e) |
| `20261214110300_cf247_v72close_fee_basis_period_quote.sql` | 6 | `d74_fee_proofs_v2` (935a361e) |
| `20261214110400_cf247_v72close_keep_right_copy.sql` | 7 | `course_page_refind_v1` (2125f50c), `course_page_link_matches_store_v1` (635c8b13) |
| `20261214110500_cf247_v72close_declared_view_recapture.sql` | 2, 8 (and the gap decider's item 5 and 7 edits) | `gap_decide_v1` (994ed3ff), `gap_controller_tick_v1` (fc81543c), `ondemand_page_capture_v2` (91b7fcdf), `svc_ondemand_crawl_page_v1` (4a19dd0a), `uni_adapter_mapping_check_v1` (057af6d1) |

Two choices forced by the deploy: the deploy refuses `alter table ... drop` (drops go to the Platform Admin as a paste file), so widening the check constraints of `gap_reason_actions.action` and `reader_rules.scope` was not possible in a migration. Item 2 is a new column `view_action` beside `action`, and item 5 is a new table `reader_rules_country` beside `reader_rules`. Nothing is dropped or deleted; no rule, registration or reason row is changed by a migration.

Edge functions: ondemand-crawl v1.12.0 (items 4, 8), fee-schedule-etl v0.9.17 (item 3), coverage-sweep (item 5: `entry-rules.ts`, line count of `index.ts` unchanged). The reader container is not changed, so no Cloudflare reader deploy is needed for this pull request. UI: Configuration › Rules (new Admin): a "Countries with their own value" column, "Set for one country" (control `rules.set.country`). UI map unchanged.

D74 note: items 5 and 6 change `security.d74_*` bodies, so the D74 build key changes and D74 judges each university's reader jobs once again after deploy.

## New settings (Settings › Pipeline settings)

| Key | Default | Range | Used by |
|---|---|---|---|
| `gap.recapture_view_daily_per_provider` | 20 captures | 0 to 1,000 (0 stops) | `declared_view_capture_v1` |
| `gap.recapture_view_retry_hours` | 168 hours | 1 to 2,160 | `declared_view_capture_due_v1` (gap decider) |
| `gap.recapture_view_read` | `direct_first` | `direct_first` or `firecrawl` | `declared_view_capture_v1` |
| `ondemand.view_actions_max` | 8 steps | 1 to 20 | `page_view_actions_check_v1` |
| `ondemand.view_action_wait_max_ms` | 10,000 ms | 0 to 60,000 | `page_view_actions_check_v1` |
| `pages.course_copy_types` | `["source_snapshot"]` | list | `page_copy_rank_v1` |
| `pages.course_copy_mimes` | `["text/html"]` | list | `page_copy_rank_v1` |

## New reader rule keys (registered with no value)

| Key | Kind | Used by |
|---|---|---|
| `intakes.calendar_date_forms` | enum_list | `calendar_decision_record_v1` |
| `intakes.calendar_year_heading_patterns` | regex_list, each naming `{year}` | `calendar_decision_record_v1` |
| `fees.schedule_currency_header_patterns` | regex_list | `svc_fee_schedule_apply_verified_v1` |

## Configuration for COORD (after deploy)

**Reason rows (item 2):**
`update pipeline.gap_reason_actions set view_action = 'recapture_declared_view', updated_at = now(), note = note || ' | v7.2 close item 2: re-capture through the declared view first' where reason in ('INTERNATIONAL_VIEW_UNPROVED', 'DOMESTIC_VIEW_SELECTED');`

**La Trobe (item 1; provider `4f86e09a-557c-4544-a0a3-3eb5dc8468a9`; evidence `f68dbfc1`, 2027 academic calendar PDF):**
1. `select security.reader_rule_set_v2('provider', '4f86e09a-557c-4544-a0a3-3eb5dc8468a9', null, 'intakes', 'calendar_date_forms', '["day_month", "month_day", "day_month_year_slash", "day_hyphen_month"]', '<reason>');`
2. `select security.reader_rule_set_v2('provider', '4f86e09a-557c-4544-a0a3-3eb5dc8468a9', null, 'intakes', 'calendar_year_heading_patterns', '["academic year {year}"]', '<reason>');`
3. The calendar is a week grid: "1-Mar W10 7-Mar Semester 1 starts" (week start, week number, week end). Quote the week's start and give the full row as `period_quote`, so the start is read and the period is proven: `[{"period": "semester 1", "date": "2027-03-01", "quote": "1-Mar W10 7-Mar", "period_quote": "1-Mar W10 7-Mar Semester 1 starts"}, {"period": "semester 2", "date": "2027-07-12", "quote": "12-Jul W29 18-Jul", "period_quote": "12-Jul W29 18-Jul Semester 2 starts"}]` for `security.calendar_decision_record_v1(<provider>, 2027, '<calendar address>', <quotes>, <reason>, <approved by>)` (a Platform Admin calendar approval). The address is not yet an intake-calendar source of the provider; the recorder registers it when a stored own page links it (gold1-fix item 8), otherwise it is added as a source first.

**USyd (items 3 and 6; provider `68022bdf-43e8-44b3-ac14-e9eed9f71e83`; list `usyd_intl_ug_admission_guide_2027`):**
1. Currency header rule: `select security.reader_rule_set_v2('provider', '68022bdf-43e8-44b3-ac14-e9eed9f71e83', null, 'fees', 'schedule_currency_header_patterns', '["\\((?:\\$|S)?AUD\\)"]', '<reason>');` (the stored text prints "(SAUD)" for "($AUD)").
2. Amount cells: a provider value of `fees.schedule_amount_cell_patterns` that reads a bare cell, for example `["^(?:A|AU|AUD)?\\s?\\$?\\s?(\\d{1,3}(?:,\\d{3})+)$"]` (the global value requires "$").
3. Header: `select security.fee_schedule_registration_amount_header_set_v1('usyd_intl_ug_admission_guide_2027', '2027 indicative Year 1 tuition fee (SAUD)/1.0 EFTSL', '<reason>');` (printed on stored copy `68792ce7`, sha-256 `ffcb17c0…`).
4. Run the list's preview first: it reports `amount_header` (null when the header is not found on the document) and `year_context`. The year and audience proof is unchanged; if the guide prints no line with the year, "international", tuition or fees and a period word, the apply is still refused `FEE_SCHEDULE_YEAR_OR_AUDIENCE_UNPROVED`.
5. Item 6 needs no configuration: of USyd's 234 courses held `FEE_BASIS_UNPROVED`, 116 carry the period quote "indicative annual tuition fee", printed on the page; D74 re-judges them after deploy. The other 118 are "indicative total tuition fee" (period `total`, not an allowed period) and stay held, correctly.

**Bond (item 8; provider `739948f6-6338-4ee9-8d0c-a8c8e953c29d`):** its mappings declare `page_view` `none`. A new mapping version declares the year menu steps on its fees view, for example `"page_view": {"type": "click", "selector": "<year menu control>", "actions": [{"type": "click", "selector": "<year menu control>"}, {"type": "click", "selector": "<the year's menu item>"}, {"type": "wait", "milliseconds": 1500}]}`. The selectors come from Bond's own stored page markup; none is written here. The capture is then `security.ondemand_page_capture_v3(<provider>, '<page address>', '<reason>', 'claude_session', 'firecrawl', null, <actions>)`, or the declared-view re-capture of item 2 for its course pages. The same shape serves UNSW's year tabs and USyd's audience switch (a click on the switch in place of browser storage).

## Checks

- Each live body md5-checked first, each edit point found exactly once, read-back inside each migration.
- Rolled-back rehearsals: run 48407422368 (all six), 48409108954 (110000 and 110100 after wording edits).
- Local: the eight item specs (`cf-247-v72close-item1` to `item8`, each with its `// Guards:` line), 278 affected specs and the guards s32, s42, s57, s120, s553, s557, s811, s930, s980 and s1700 (1,594 tests) pass; builds pass; UI map unchanged; test register regenerated (mirrored here).

## Exceptions (10 Dec)

Decided by COORD on 10 Dec 2026 11:50 AEDT (COORD-20261210-1150-BUILD-ANS, batch E of COORD-028). Under GOLD1 and GOLD2 these are gaps, not engine work. D11 and D13 (no page year means no value) and "never convert a fee period" stay as they are. This is the repository copy of section 1c, "Decisions, exceptions and design: 10 Dec 2026", of the "StudySearch v7.2 flow" artifact, which COORD maintains.

- **University of Melbourne:**
  - Fees: the fee list is registered and applied (14 written on 10 Dec).
  - Intakes: a gap until a page year is proven. That can now come through `intakes.year_sources` and `mapping_year_context`, where the URL, data feed or handbook path carries the year. `calendar.default_intakes` is not used.
- **Edith Cowan University:**
  - Fees: a gap until an official 2027 international fee schedule is found on ecu.edu.au.
  - Intakes: already held (149).
- **The University of Notre Dame Australia:**
  - Fees: a gap. The discipline-rate list has no course CRICOS code, and binding a course to a discipline would be inference.
  - Calendar: its own-host 2027 academic calendar PDF is stored (evidence `4d909235`, 8 Dec) and already registered as an intake calendar fact source (`0f5f10f5`, status read).
- **Excelsia:** intakes mapping v3 is active from 10 Dec.
- **AUCD:** fees and intakes are set by the colleges, not the university's own site, so both are a gap.
- **Auckland University of Technology:** fees are a gap, because per-credit-point rates are never converted.
