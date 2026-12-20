# Untether-Core C1: draft specs for the container read operations

- **Status:** DRAFT by S2-Build (UI and C1 builder), 20 Dec 2026.
- **Authority:** COORD-S1 UI-6 B and release 56 decision 4 (Platform Admin: "Yes, S2-Build builds C1").
- **Owners:** S3-Build (QA-Untether-Tests) owns the final specs and may adopt, change or replace these drafts. S1-Build reviews and integrates.
- **Code they cover:** `cloudflare/reader-burst/` only. No live write, capture or spend in any test.
- **Scope:** the nine C1 operations, in the order UI-6 B gives, plus one contract every operation shares.
- **How specs ship:** each operation lands as its own PR, "Untether-Core C1: <topic>", on branch `s2-build-untether-c1-<topic>`, opened after #2380 merges, with its spec file. Every spec starts with a `// Guards:` line (G4).

Rule keys named below are rows of `pipeline.reader_rule_keys` as on main today. **A key marked NEW is not registered yet.** It must be added through the existing key route (configuration, never a migration with values) before the operation that reads it can qualify.

---

## 0. The shared operation contract (spec `c1-00-operation-contract`)

```
// Guards: UNTETHER-01 C1 shared contract (COORD-S1 UI-6 B; programme §5 phase 3 C1); RULE 0 §5, §7
```

**Request** (POST `/op/<name>-v<n>`, internal port only):

```json
{ "job_id": "…", "op": "fee_schedule_block", "op_version": 1,
  "evidence": { "evidence_id": "…", "sha256": "…", "content_type": "application/pdf|text/html|text/markdown", "bytes_b64": "…" },
  "rules": { "field": "fees", "keys": { "<rule_key>": <value>, … } },
  "rule_digest": "sha256 of the canonical rules object" }
```

**Result** (signed):

```json
{ "ok": true, "op": "…", "op_version": 1, "code_sha": "<image code hash>",
  "evidence_sha256": "…", "rule_digest": "…",
  "result": { /* typed, per operation */ },
  "spans": [ { "id": "s1", "kind": "char|cell|bbox", "start": 0, "end": 0, "page": null, "row": null, "col": null, "text": "…" } ],
  "refusals": [ { "reason": "<ENUM>", "span": "s7" } ],
  "signature": "hmac-sha256 over the canonical JSON without this field" }
```

A refusal has the form `{ "ok": false, "reason": "<ENUM>" }`. The enum is:

| Reason | When |
|---|---|
| `EVIDENCE_HASH_MISMATCH` | The bytes do not hash to `evidence.sha256` |
| `RULE_DIGEST_MISMATCH` | The rules do not hash to `rule_digest` |
| `RULE_KEY_UNKNOWN` | The request names a key the operation does not read |
| `RULE_KEY_MISSING` | A key the operation needs is absent |
| `CONTENT_TYPE_UNSUPPORTED` | The operation cannot read this content type |
| `TOO_LARGE` | The decompression guard (`MAX_RAW`) is exceeded |
| `NO_MATCH` | Nothing on the page matches the rules |
| `AMBIGUOUS` | The rules match more than one way |

**Tests, for every operation:**

| ID | Test | Pass when |
|---|---|---|
| C0.1 | Determinism | The same request run twice gives byte-identical results, `signature` included |
| C0.2 | Spans are true | Every value in `result` points to at least one span. Re-slicing the evidence at that span (characters, cell or bounding box) gives exactly `span.text` |
| C0.3 | Signature | Verifies with the container key. Changing one byte of `result`, `spans` or `rule_digest` makes verification fail |
| C0.4 | Hashes are checked | A wrong `evidence.sha256` gives `EVIDENCE_HASH_MISMATCH`; a wrong `rule_digest` gives `RULE_DIGEST_MISMATCH`. Nothing is read |
| C0.5 | Keys are closed | An extra key gives `RULE_KEY_UNKNOWN`; a needed key that is absent gives `RULE_KEY_MISSING` |
| C0.6 | Keys are registered | Every key the operation reads appears in `pipeline.reader_rule_keys` (field, key), with the `value_kind` the operation expects. The spec reads the register through the existing admin read, never a table |
| C0.7 | Isolation | The operation makes no network call, writes no file outside its scratch space and reads no environment secret. Asserted by running with a fetch and filesystem trap that fails the test on use |
| C0.8 | No catalogue literal | A literal scan of the operation's source finds none of the inventory's literal kinds: provider UUIDs, institution names, hosts, course codes, `iso_alpha2` branches, patterns, word lists, amounts, dates, month names or period phrases. Every pattern or word list comes from `rules.keys` |
| C0.9 | Size guard | A gzip bomb is refused with `TOO_LARGE` before parsing (the `MAX_RAW` fixed safety value stays in code, marked `-- fixed:`) |
| C0.10 | Baseline comparison | On the pinned evidence set for the operation (§10), the operation's output equals the current parser's, or each difference is recorded in the comparison ledger with class (a), (b) or (c) (programme phase 4). The run is rolled back and writes nothing live |

The test harness keeps evidence fixtures as stored bytes with their SHA-256 under `cloudflare/reader-burst/test/fixtures/<op>/`. Each fixture is a pinned copy of an evidence row already stored. No new capture is made.

---

## 1. Fee-schedule block (`fee_schedule_block`, feeds C3 slice 1)

```
// Guards: UNTETHER-01 C1 op 1 fee-schedule block (COORD-S1 UI-6 B; release 54 C3 slice 1); v7.2 PR-A A5 (fees kept as printed); s2061 split block
```

- **Reads:** a stored fee schedule (PDF, HTML or Markdown capture).
- **Rule keys (field `fees`):**
  - `schedule_routes`, `schedule_block_heading_patterns`, `schedule_block_year_patterns`, `schedule_block_fee_patterns` and `schedule_block_end_patterns`;
  - `schedule_amount_cell_patterns`, `schedule_amount_range` and `schedule_currency_header_patterns`;
  - `schedule_document_audience_patterns`, `schedule_other_audience_patterns`, `schedule_exclude_title_patterns` and `schedule_only_min_rows`;
  - `fee_schedule_amount_header`, `period_patterns`, `allowed_periods`, `year_sources`, `currency_patterns` and `foreign_currency_codes`;
  - `all.course_code_patterns` and `all.cricos_code_patterns`.
- **Result:**

  ```json
  { "document_audience": { "line": "…", "span": "s1" } | null,
    "blocks": [ { "id": "b1", "heading": "…", "fee_year": 2027, "year_span": "s2", "audience": "international" } ],
    "rows": [ { "block": "b1", "codes": ["…"], "code_kind": "registry|own", "title_as_printed": "…",
                "amount": 41200, "currency": "AUD", "period_as_printed": "year|semester|trimester|term|session|course",
                "header_span": "s9", "row_span": "s10" } ],
    "rejected": [ { "row_span": "s11", "reason": "RANGE|CODES_DIFFER|OTHER_AUDIENCE|EXCLUDED_TITLE|NO_YEAR|FOREIGN_CURRENCY|BELOW_MIN_ROWS" } ] }
  ```

| ID | Case | Pass when |
|---|---|---|
| F1 | Per-period amount | An amount printed per semester, trimester, term or session is returned with that period **as printed**, never multiplied (A5; D78 and C44 superseded) |
| F2 | Year printed once | A list whose year and audience are printed once for the document gives every row that year and audience, with spans to the title or audience lines (s2061 split block) |
| F3 | Amount column header | A declared amount header printed on the document goes with each row (`header_span`, v7.2 close item 3) |
| F4 | Range | A row whose amount is a range is rejected with `RANGE`. No midpoint is ever computed |
| F5 | One code, two fees | A code that appears with differing amounts in the same block is rejected for every row of that code (`CODES_DIFFER`) |
| F6 | Other audience | A block matched by `schedule_other_audience_patterns` (for example domestic) gives no rows; its rows are `OTHER_AUDIENCE` |
| F7 | Excluded titles | A row matched by `schedule_exclude_title_patterns` is `EXCLUDED_TITLE` |
| F8 | No year | A block with no year from `year_sources` gives no rows (`NO_YEAR`). No year is inferred from the capture date |
| F9 | Foreign currency | An amount marked with a `foreign_currency_codes` code is `FOREIGN_CURRENCY` |
| F10 | Multi-code cell | A cell holding several codes keeps every code on the row (`codes` array) when all share the amount |
| F11 | Three formats | The same fixture schedule as PDF, HTML and Markdown gives equal `rows` (spans differ by kind) |

- **Baseline (C0.10):** `fee-schedule-etl` `parseRows`, `scheduleTableScope`, `tableBlockProvenance`, `retainedScheduleYearContext`, `splitBlockRead`, `applyChunks`, `htmlRows`, `markdownRows` and `pdfRows`, plus `coverage-sweep/fees.ts`.
- **Pinned set:** every fee schedule registered through `svc_fee_schedule_registrations_v2` that has a stored capture, using the capture's own SHA-256.

## 2. Term-date join (`term_date_join`), including month-only

```
// Guards: UNTETHER-01 C1 op 2 term-date join (COORD-S1 UI-6 B); Intake Rule B (Standing Authority Charter §4); Pilot #2374 month_format carried
```

- **Reads:** a stored academic calendar or central term page, and the course's printed intake periods (passed as input text with spans from an earlier operation).
- **Rule keys (field `intakes`):**
  - `central_term_layout`, `central_term_pages`, `term_row_layout`;
  - `calendar_date_forms`, `calendar_start_words`, `calendar_skip_words`, `calendar_year_heading_patterns`, `calendar_sources`;
  - `period_aliases`, `date_formats`, `year_sources` and `campus_aliases`;
  - `month_format` (**NEW**, from held Pilot #2374).
- **Result:**

  ```json
  { "terms": [ { "label_as_printed": "…", "alias": "T1", "year": 2027, "kind": "dated|month_only",
                 "start": "2027-02-22" | null, "start_month": "2027-02" | null, "campus": "…" | null, "span": "s3" } ],
    "joins": [ { "period_span": "s20", "term": 0, "rule": "alias|month" } ],
    "unjoined": [ { "period_span": "s21", "reason": "NO_TERM|AMBIGUOUS|MONTH_DIFFERS" } ] }
  ```

| ID | Case | Pass when |
|---|---|---|
| T1 | Dated term | The start date is read with its span, and the year comes from `year_sources` |
| T2 | Month-only | A month-only term (printed per `month_format`) gives `kind: month_only` and `start_month`, with **no day** (a day is never inferred from a month) |
| T3 | Rule B | A period stated with a month joins only a term whose start month equals it. Otherwise `MONTH_DIFFERS` |
| T4 | Aliases | "Trimester 1", "T1" and "Tri 1" join through `period_aliases` only. No alias is written in code |
| T5 | International inherits | A course page that does not say "international" still joins the university's international calendar when the calendar's source is the international one (Charter §4). The join records which calendar was used |
| T6 | Two candidates | Two terms equally matched give `AMBIGUOUS` and no join |
| T7 | Skip words | Rows matched by `calendar_skip_words` (for example census or exam rows) never become terms |

- **Baseline:** `coverage-sweep/calendar.ts`, `ondemand-calendar.ts` (`CALENDAR_V1`), `intake.ts`, `intake-offering.ts`, `security.central_term_dates_v1`, and #2374's month-only proof.

## 3. Table (`table`)

```
// Guards: UNTETHER-01 C1 op 3 table (COORD-S1 UI-6 B)
```

- **Reads:** HTML or Markdown tables.
- **Rule keys:** the calling field's table-layout keys (`intakes.course_section_layout`, `english.observation_table_headers`, `aer.heading_sections`). A generic header-role map is **NEW** (`all.table_column_roles`, `value_kind` `campus_map`-style map from header pattern to role).
- **Result:** `{ "tables": [ { "id", "header": [ { "text", "role", "span" } ], "rows": [ [ { "text", "span", "row", "col", "rowspan", "colspan" } ] ] } ], "chosen": "t2", "why": "header roles matched" }`

| ID | Case | Pass when |
|---|---|---|
| TB1 | Row and column spans | Merged cells keep their text in every covered cell, and the span records the source cell |
| TB2 | Choosing a table | Among several tables, the one whose header matches the role map is `chosen`. Two that match equally give `AMBIGUOUS` |
| TB3 | Header repeated mid-table | A repeated header row is not read as data |
| TB4 | Hidden cells | Cells hidden by markup (display none) are read from the stored copy the same as visible cells, and the span flags `hidden: true` |

- **Baseline:** `entry-html-table.ts` (`htmlTableGrid`, `entryHtmlTableRead`), `fee-schedule-etl/html-rows.ts` and `md-rows.ts`.

## 4. Accordion (`accordion`)

```
// Guards: UNTETHER-01 C1 op 4 accordion (COORD-S1 UI-6 B); AER v2 HTML_ACCORDION (Charter §1)
```

- **Rule keys:** `aer.heading_sections` and a generic section-heading list per field (**NEW** `all.section_heading_patterns`).
- **Result:** `{ "sections": [ { "heading", "heading_span", "body_text", "body_span", "level" } ], "matched": [ "sec3" ] }`

| ID | Case | Pass when |
|---|---|---|
| AC1 | Collapsed panels | Text in collapsed panels is returned with the same spans as expanded ones |
| AC2 | Nesting | A nested accordion keeps its parent heading (`level`) |
| AC3 | Heading match only | A section is `matched` only by the heading rules. Body words never select a section |

- **Baseline:** `entry-chunks.ts`, `provider-document-structure.ts` and `policy.ts`.

## 5. PDF cell grid (`pdf_cell_grid`)

```
// Guards: UNTETHER-01 C1 op 5 PDF cell grid (COORD-S1 UI-6 B); AER v2 PDF_TABLE (Charter §1); ruled-cells-v1
```

- **Settings, not rule keys (G2):** `entry.pdf_max_pages` and `entry.pdf_max_bytes`.
- **Rule keys:** the field's table layout, plus page scope (**NEW** `all.pdf_page_scope_patterns`; today's footer clipping is generic and stays in code).
- **Result:** `{ "pages": [ { "n", "tables": [ { "id", "cells": [ { "text", "row", "col", "bbox": [x0,y0,x1,y1], "span" } ] } ] } ], "method": "ruled-cells-v1" }`

| ID | Case | Pass when |
|---|---|---|
| PG1 | Ruled table | Cells and bounding boxes equal `pdf.ts` `pdfTables` on the pinned PDFs |
| PG2 | Running footer | A running footer is clipped (`clipRunningFooter`) and never becomes a row |
| PG3 | Table across pages | A table continuing on the next page keeps its columns when the header repeats or the column x-ranges align |
| PG4 | Page limit | Pages past `pdf_max_pages` are not read, and the result says how many were read |
| PG5 | Scanned page | A page with no text layer gives `NO_MATCH` for that page. No OCR is run |

- **Baseline:** `pdf.ts` (`pdfTablesScoped`, ruled-cells-v1), `entry-ruled-grid.ts`, `entry-pdf-columns.ts`, `entry-grid.ts` and `entry-pdf-scope.ts`, as already copied into the image.

## 6. Labelled value (`labelled_value`)

```
// Guards: UNTETHER-01 C1 op 6 labelled value (COORD-S1 UI-6 B)
```

- **Rule keys:**
  - `fees.autobuild_label_patterns`, `intakes.autobuild_label_patterns`;
  - `all.duration_patterns`, `all.duration_unit_words`, `all.delivery_patterns`, `all.delivery_mode_words`, `all.delivery_exclude_patterns`;
  - `fees.amount_forms` and `fees.basis_patterns`.
- **Result:** `{ "values": [ { "label_as_printed", "label_span", "value_as_printed", "value_span", "type": "amount|duration|mode|text", "typed": { … } } ] }`

| ID | Case | Pass when |
|---|---|---|
| LV1 | Label then value on the same line, on the next line, in a definition list, or in a two-cell row | All four give the same `typed` |
| LV2 | Several labels match | Several matching labels give each one. Choosing between them is the validator's job (C3), not the reader's |
| LV3 | Typed amounts | Amount forms parse only through `amount_forms`. A currency comes from `currency_patterns` or is left null; never assumed |
| LV4 | Durations | A duration keeps the printed unit and number. Conversion is the writer's job |

- **Baseline:** `ondemand.ts` (`readFields`), `typed-candidates.ts` and `extract.ts`.

## 7. List (`list`)

```
// Guards: UNTETHER-01 C1 op 7 list (COORD-S1 UI-6 B)
```

- **Rule keys:** `english.band_list_connectors` and a section-heading list (shared with op 4).
- **Result:** `{ "lists": [ { "heading", "heading_span", "items": [ { "text", "span", "level" } ] } ] }`

| ID | Case | Pass when |
|---|---|---|
| LI1 | Markup lists | Bulleted and numbered lists give the same items |
| LI2 | Inline list | An inline list joined by the configured connectors ("and", commas) gives one item per part |
| LI3 | Nesting | Nested items keep their level |

- **Baseline:** `catalogue.ts` and `central.ts` list reads.

## 8. Band ladder with board columns (`band_ladder`)

```
// Guards: UNTETHER-01 C1 op 8 band ladder and board columns (COORD-S1 UI-6 B); AER v1 frozen (Decision 276), v2 sources as C1 operations
```

- **Rule keys (field `english`):**
  - `tests`, `test_band_group_patterns`, `ielts_band_group_patterns`;
  - `overall_patterns`, `every_band_patterns`, `minimum_patterns`;
  - `band_detail`, `overall_range`, `pte_range`, `toefl_ibt_range`, `toefl_ibt_band_range`, `oet_range`;
  - `exclude_patterns` and `non_academic_patterns`.
- **Board columns (field `aer`):** `grade_scale_patterns` and `minimum_patterns`.
- **Result:** `{ "ladders": [ { "test", "overall", "bands": { "listening", "reading", "writing", "speaking" }, "every_band": null|6.0, "spans": { … } } ], "boards": [ { "board_as_printed", "column", "minimum_as_printed", "scale", "span" } ] }`

| ID | Case | Pass when |
|---|---|---|
| BL1 | "No band below" | "Overall 6.5, no band below 6.0" gives `every_band: 6.0`, with both spans |
| BL2 | Out-of-range value | A value outside the test's configured range is refused for that test, and the rest is kept |
| BL3 | Non-academic | A non-academic (General Training) row is excluded by `non_academic_patterns` |
| BL4 | Board columns | Each column is one board. A row gives one minimum per board, with its cell span, and a missing cell gives none |
| BL5 | Proven-structure only | A ladder written in running prose gives `NO_MATCH` from this operation. Prose is op 6 or 7's job |

- **Baseline:** `elr-band-reader.ts`, `elr-det-reader.ts`, `elr-central-reader.ts`, `entry-cells.ts`, `aer-table-map.ts` (AER v2 record sources) and `entry-grid.ts`.

## 9. Relative deadline (`relative_deadline`)

```
// Guards: UNTETHER-01 C1 op 9 relative deadline (COORD-S1 UI-6 B); Intake Rule B (never infer a day from a month)
```

- **Rule keys (field `intakes`):** `deadline`, `deadline_due_phrases` and `deadline_audience_markers`, plus the term result of op 2 as input.
- **Result:** `{ "deadlines": [ { "phrase_as_printed", "span", "anchor": { "term": 0 } | { "date": "…" }, "offset": { "n": 8, "unit": "week|day|month" }, "direction": "before|after", "audience": "international|domestic|any", "resolved": "2026-12-28" | null, "why_unresolved": "ANCHOR_MONTH_ONLY|NO_ANCHOR" | null } ] }`

| ID | Case | Pass when |
|---|---|---|
| RD1 | Dated anchor | "8 weeks before the start of Trimester 1" with a dated term gives a `resolved` date. The arithmetic is shown by its parts |
| RD2 | Month-only anchor | The same phrase with a month-only term leaves `resolved` null with `ANCHOR_MONTH_ONLY`. No day is ever chosen |
| RD3 | Audience | An international marker sets `audience`. A domestic-only deadline is returned as domestic, and the writer decides |
| RD4 | Absolute dates | An absolute date phrase is returned with `anchor.date` and no offset |

- **Baseline:** `calendar.ts` deadline handling, `extract.ts` and `d74-proof.ts` deadline checks. `fid-det-reader.ts` is retired and frozen, so it is compared but never preferred.

---

## 10. Pinned evidence and the comparison ledger (all operations)

- **Pinned set.** For each operation, the set is the stored evidence that the operation's baseline readers read in the last 30 days, taken from the reader receipts. It is pinned by evidence id and SHA-256 in `cloudflare/reader-burst/test/fixtures/<op>/manifest.json`. S1-Build's inventory names the 52 database parsers; each one is mapped to exactly one C1 operation in the manifest's `baseline` list, and an unmapped parser fails C0.10.
- **Ledger row:**

  `op, evidence_id, sha256, baseline_reader, baseline_output_digest, c1_output_digest, equal (bool), class (a|b|c|null), note`

- **Pass rule:** every row is either equal or classified.
  - A (b) row that would change a live value is listed for Layer 4. It is never written.
  - A (c) row is one line to the Platform Admin, and the value stays unwritten (RULE 0 §4).

## 11. NEW rule keys these drafts need (registered as configuration before qualification)

| Key | Kind | Read by |
|---|---|---|
| `intakes.month_format` | enum (from #2374) | op 2 |
| `all.table_column_roles` | map | op 3 |
| `all.section_heading_patterns` | pattern_list | ops 4 and 7 |
| `all.pdf_page_scope_patterns` | pattern_list | op 5 |

If the existing `value_kind` list cannot express the map kind, that is a RULE 0 §4 line to the Platform Admin, and op 3 waits.
