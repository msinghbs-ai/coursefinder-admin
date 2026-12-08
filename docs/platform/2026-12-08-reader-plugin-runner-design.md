# Reader plugin runner: design v0.1 (CANCELLED, record only)

> **CANCELLED, 8 Dec 2026 19:53 AEDT (Platform Admin; COORD-20261208-496 and -497).** There is no more engine work for readers, plugins or adapters. University work is configuration only (GOLD1): mappings, reader rules, captures, page text, qualification and calendars. Nothing in this document is to be built. It is kept as a record only. Section 2 (the inventory) and section 6 (golden pages are empty) remain accurate as of 8 Dec 2026.

- **Owner:** S1-Build (database side and interpreter). S2-Build owns the container side.
- **Decision:** COORD-20261208-493 (Platform Admin, 8 Dec 2026, 19:43 and 20:05 AEDT): readers and adapters are untied from the engine.
- **Status:** draft for review. COORD reviews it within 24 hours (by 9 Dec 2026, 20:00 AEDT). Nothing is built until the review is done.
- **Freeze:** reader parsing is frozen while this is built. The held PRs are #2150, #2152, #2153, #2154 and #2156.

## 1. Purpose

A university's reading problem must not become a release. Today, reading a band list, a cents amount, a calendar phrase or a new English test means a migration or a container deploy, which happened about 30 times on 7 and 8 Dec. After this change:

- **Readers become data.** A reader is a versioned *plugin definition*: patterns, formats, words and table keys. It contains no code.
- **One interpreter runs them all.** A single generic interpreter runs every definition, in the database (the D74 proof functions) and in the reader container.
- **Plugins are handled like mappings.** A plugin is saved, qualified on golden pages, switched on and rolled back the way a mapping is, the same hour, with no PR, migration or deploy.
- **The engine keeps the row rules.** These are identity, year proof, basis, supersede, Layer 4, publish, read-back, autoswitch, carry-forward, health and the gap register.

## 2. What exists today (inventory, read live 8 Dec 2026, 19:55 AEDT)

### 2.1 Already data (the starting point)

`pipeline.reader_rule_keys` and `pipeline.reader_rules` (s1801) hold the reader's vocabularies as rules, globally or per provider. There are 41 keys, 43 global rows and 14 provider rows active. Examples:

- **Fees:** basis words, AUD markers, foreign currency codes, year disclaimers.
- **Intakes:** date formats, calendar start and skip words, period aliases, campus aliases.
- **English:** tests, ranges, overall and minimum wording, exclude wording.
- **All fields:** CRICOS forms, course code patterns.

These become the first plugin definitions with no change of meaning (section 7, phase 2).

### 2.2 Still code (what the freeze is about)

| Field | Hard-coded parsing (live functions) | What it reads |
|---|---|---|
| English | `ielts_named_block_v1`, `english_test_named_block_v1`, `engine_english_policy_observation_v1`, `d74_english_document_proofs_v1` (held, #2150) | Test blocks, band names, band lists ("Reading & Writing"), "in the X and Y" phrasing, document lines |
| Fees | The amount pattern in `d74_fee_proofs_v1`, `mapping_sample_row_rule_v2` and `svc_fee_schedule_apply_verified_v1` | Thousands separators, cents and trailing zeros (held, #2154 and #2156) |
| Intakes and calendar | `calendar_decision_record_v1`, `calendar_qualify_check_v1`, `d74_rule_b_v1`, `intake_period_text_v1`, `calendar_period_canonical_v1`, `enrich_parse_intake_periods_v1`, `intake_course_applicability_v1` | Period labels, date runs, "before start" wording (held, #2152) |
| Entry (AER) | `aer_decision_adapter_v1`, `aer_matrix_machine_exclusions_v1`, `aer_v2_title_names_course_v1`, `entry_course_title_key_v1`, `course_entry_variant_v1`, `engine_entry_column_v1`, `aer_entry_scope_statement_v1` | Title keys, table columns, statement kinds, row quotes |
| Identity | `entry_course_link_v1`, `english_title_key`, `english_level_key`, `course_link_norm_v1` | Title normalising, degree abbreviations |
| Container | `supabase/functions/coverage-sweep/*` (71 files): `extract.ts`, `entry*.ts`, `elr-*-reader.ts`, `aer-det-reader.ts`, `fid-det-reader.ts`, `scholarship.ts`, `sch-extract.ts`, `page-text.ts` and others | Page sections, tables, labels and values (S2-Build to confirm the list) |

About 60 database functions contain reader regular expressions. Not all of them are readers: some are engine checks (URL normalising, identity settle). Phase 1 sorts each function as **reader** (it moves into a definition) or **engine** (it stays). The list is published for COORD before anything moves.

### 2.3 What can be reused

- **Golden pages:** `pipeline.module_golden_pages` already has the right shape (provider, module, stored evidence and sha256, year, expected values). It is **empty today**, so building the golden set is real work (section 6).
- **Versioning and switching on:** `uni_adapter_mapping_versions` (589 versions, 51 active) and the D72 autoswitch with its first-cycle rollback check are the pattern to copy.
- **AER table mappings:** `pipeline.aer_table_mappings` is already a data-only table plugin (label_by_level, band_ladder). It becomes plugin kind `table`.

## 3. Engine and plugin boundary

| Engine (changed only by release) | Plugin (data, changed the same hour) |
|---|---|
| Capture, page text, storage, read order | What to read on a page: labels, patterns, sections, table keys |
| The interpreter itself (a fixed set of primitives) | Number, date, score and code formats |
| D74 row rules: identity (GOLD2), year proof, basis, supersede, Layer 4 | Period words, skip and start words, aliases, statement kinds |
| Publish, read-back, autoswitch, carry-forward, health, gap register | Which plugins a mapping uses, and per-university values |
| Correction route, Portal, consumer APIs (G3) | — |

**The test:** a plugin turns page text into a *reading* (values, each with its quote span). The engine decides whether that reading may be written. A plugin can never admit, supersede or hold a row by itself.

## 4. Data model

### 4.1 `pipeline.reader_plugins`

| Column | Meaning |
|---|---|
| `plugin_id` | Stable name, for example `english.ielts_block`, `fees.aud_amount`, `intakes.period_label` |
| `field` | fees, intakes, english, entry, calendar, identity or scholarships |
| `version` | 1, 2, 3, and so on. Never reused |
| `definition` | jsonb, validated against the definition schema (4.2) |
| `golden_page_ids` | The golden pages this version must pass |
| `state` | draft, qualified, active or retired. One active version per (field, plugin_id), enforced by a partial unique index |
| `qualification` | jsonb: the result per golden page, the sample check, the interpreter version |
| `reason`, `created_by`, `created_at`, `qualified_at`, `activated_at` | Audit |

Changes go only through the service functions in section 5. Every change is logged in `admin_control_events` (area `reader_plugins`). Rows are never deleted.

### 4.2 Definition schema (data only)

A definition is built from a **closed set of primitive kinds**. The interpreter knows each kind; a definition can only combine them.

| Kind | Example contents |
|---|---|
| `number_format` | thousands `[",", " "]`, decimal `"."`, cents `{trailing_zero: "optional"}` |
| `date_format` | `["DD Month YYYY", "D Mon", "DD/MM/YYYY"]`, year optional or required |
| `code_format` | CRICOS `^[0-9]{6}[0-9A-Z]$`, course code patterns |
| `label_value` | labels, value kind, the gap allowed between them (in words) |
| `band_list` | component names and aliases, separators `[",", "&", "and"]`, lead phrases `["in", "in the"]`, per-band or lowest-only |
| `range` | a score range per test (for example PTE 10 to 90) |
| `word_list` | skip words, start words, basis words, exclude words |
| `alias_map` | period aliases, campus names, degree abbreviations |
| `table` | column keys, header words, shape (`label_by_level`, `band_ladder`, `cell_grid`) |
| `statement` | statement kinds and their trigger words (for example pathway_not_offered) |
| `year_source` | quote, url_path, page_heading, calendar_edition, not_required |

**No executable code, ever.** The save step rejects any key or kind it does not know.

### 4.3 Portable patterns (one pattern, two dialects)

The database (PostgreSQL ARE) and the container (JavaScript) do not read regular expressions the same way. For example, `\b` is a word boundary in JavaScript but a backspace in PostgreSQL. So:

- Definitions use a **portable pattern subset**: literals, character classes, `?`, `*`, `+`, `{m,n}`, alternation and groups, plus named tokens such as `{wb}` (word boundary), `{n}` (a number in the plugin's number format) and `{date}`.
- Lookbehind, backreferences and dialect-only escapes are rejected at save.
- The interpreter compiles each token for its dialect (for example `{wb}` becomes `\y` in PostgreSQL and `\b` in JavaScript).
- A **conformance vector set** (input text, definition, expected reading) runs against both interpreters. The SQL side runs in the live dry run; the TypeScript side runs in CI. A plugin cannot qualify unless both give the same reading.

### 4.4 Mappings name plugins

A mapping version's `mapping` jsonb gets a `plugins` block, for example `{"english": ["english.ielts_block", "english.test_block"], "fees": ["fees.aud_amount"]}`. A mapping version may add per-university values, which are parameters only, as `reader_rules` provider rows are today.

## 5. Lifecycle (like mappings; no PR, migration or deploy)

| Step | Service | What it does |
|---|---|---|
| Save | `security.plugin_save_v1(field, plugin_id, definition, golden_page_ids, reason)` | Validates the schema and portable patterns, and stores a draft |
| Qualify | `security.plugin_qualify_v1(plugin_id, version)` | Runs both interpreters on every named golden page; the readings must equal the expected values. Then runs the sample check of every active mapping that names the plugin. Passing sets the state to qualified |
| Activate | autoswitch, or `security.plugin_activate_v1(plugin_id, version, reason)` | Makes the version active and the previous one retired, in one step. The first cycle is watched with the D72 rollback check |
| Roll back | `security.plugin_rollback_v1(plugin_id, reason)` | Puts the previous version back, logged |

Passing qualification never switches a plugin on by itself. Activation is its own step (an autoswitch slot or a person), as with mappings.

## 6. Golden pages (the hidden effort)

`module_golden_pages` is empty, and nothing qualifies without golden pages. Proposal:

1. **Seed from proven rows.** Use rows already admitted with stored evidence and a read-back, for example:
   - VU 080229E and 105376F (English per band, PTE, TOEFL and OET);
   - 042907J (the band-list defect page);
   - Swinburne 061755G (cents);
   - USyd's English document (the E3 lines);
   - Federation's pathway statements;
   - the 9 fee schedule universities of s1842.
2. **Expected values are reviewed.** A person approves each golden page's expected values once (Layer 4 style). After that the page is fixed by its sha256.
3. **Every held defect brings its page.** Each defect held under the freeze adds the page that shows it, so the fix is proven on that page.
4. **Target for the first plugin of each field:** at least 3 universities and at least 10 pages.

## 7. Build plan

| Phase | Work | Lane | Done when |
|---|---|---|---|
| 0 | This design reviewed by COORD | COORD | Review recorded |
| 1 | Sort the ~60 functions into reader and engine; COORD agrees the list | S1-Build | List published |
| 2 | Table, schema, save, qualify, activate and roll back; SQL interpreter for every primitive kind; `reader_rules` read through the active plugins (same values, same meaning) | S1-Build | Golden and conformance vectors pass; read-back identical |
| 3 | TypeScript interpreter in the container; conformance vectors run in CI | S2-Build | Both interpreters give equal readings |
| 4 | Move today's hard-coded readers into definitions, field by field, starting with English and fees | S1-Build and S2-Build | Output identical on the golden pages before and after |
| 5 | The held defects written as plugin versions: band lists (#2153), cents (#2154, #2156), calendar wording (#2152), English provider document (#2150) | S1-Build and S2-Build | Each qualifies on its golden page and is switched on |
| 6 | CI guard (section 8) | S1-Build | Guard spec in the register |
| 7 | Settings › Reader plugins screen: versions, golden results, activation, labels (G2) | S1-Admin-UI | Screen live, UI map regenerated |

Phase 4 is an *equivalence check on fixed pages*. It is not a shadow soak: each field switches over as soon as its golden pages are identical.

## 8. CI guard

`tests/uat/cf-247-sNNNN-reader-plugins-only-contract.spec.mjs` works like the G3 guard `s57`:

- A baseline file records the md5 of every function sorted as **reader** in phase 1, and of the container reader modules.
- A PR that changes any of them fails, unless the change is inside the interpreter (an allowlist of the interpreter functions and modules).
- A new function or module that uses regular expressions on page text must be listed as either interpreter or engine, with a `-- engine: <why>` line. Otherwise the build fails.

## 9. Decisions for COORD and the Platform Admin

| # | Question | Recommendation | Why |
|---|---|---|---|
| D1 | Should a mapping pin a plugin version, or follow the active one? | It names the plugin and binds the version it qualified with. A new plugin version is re-qualified on the golden pages of each mapping that uses it; a mapping whose pages fail keeps its earlier version | Keeps the qualification binding (as with reader builds), with no manual work per university |
| D2 | Do `reader_rules` stay beside plugins? | They fold into plugin definitions. `reader_rule_v1` keeps working and reads from the active plugin, so nothing that calls it changes | One place for every reader setting |
| D3 | Should there be one interpreter, or two (SQL and TypeScript)? | Two implementations of one primitive set, held equal by shared conformance vectors | D74 proofs run in the database and the readers in the container, and moving either one is a much larger change |
| D4 | Who approves golden page expected values? | The Platform Admin, or COORD as delegate, once per page | It is a human decision (Layer 4) and makes qualification meaningful |
| D5 | What happens to E5 (single-line row quote) and E4 (page text to course entry rows)? | E5 is parsing, so it is held and becomes a plugin. E4's routing of page text to entry rows is engine; its benchmark_band reading is a plugin | Follows the boundary in section 3 |
| D6 | Is #2151 (E8, re-read supersede rules) inside the freeze? | No: it changes only D74 supersede rules, which stay engine. It keeps its place in the gate | Not parsing |

## 10. Risks

- **The two dialects drift.** Mitigated by the portable subset and conformance vectors in both CI and the dry run.
- **There are not enough golden pages, so nothing can qualify.** Mitigated by seeding from proven rows (section 6) and the per-field target.
- **Phase 1 sorting is wrong, and a reader stays in code.** The CI guard baseline catches later changes; COORD reviews the list.
- **Some readers are tangled inside large engine functions** (for example `intake_dates_plan_v3`, 41 kB). These are split so that the reading part becomes a single interpreter call, one function per release, each with an md5 guard.
- **G3 is untouched:** no consumer object changes. **G2:** every new limit is a setting.
