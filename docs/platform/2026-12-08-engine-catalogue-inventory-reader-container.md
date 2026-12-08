# Engine catalogue inventory: the reader container and its edge functions (S2-Build half)

CF-247, COORD-503 item 6, list-only under the Platform Admin's 21:41 rule ("stop creating PR"). Prepared by S2-Build, 8 Dec 2026, 22:00 AEDT, from Pilot `main` at that time. **Nothing here is built.** S1-Build's half (database functions) is `2026-12-08-reader-plugin-runner-design.md` §inventory (record only).

## Scope

The code that reads university pages today:

- **Reader container** (`cloudflare/reader-burst`; the Dockerfile copies these from `supabase/functions/coverage-sweep/`): `ondemand.ts`, `ondemand-calendar.ts`, `page-text.ts`, `pdf.ts`, `entry-pdf-scope.ts`, `entry.ts`, `entry-cells.ts`, `entry-html-table.ts`, `aer-table-map.ts`, `page-meta.ts`, `ondemand-description.ts` and the container's own `server.ts`.
- **Live edge functions that read pages:** `fee-schedule-etl`, `ondemand-crawl`, and the `coverage-sweep` modules they import (`extract.ts`, `provider-document-structure.ts`, `firecrawl.ts`, `untrusted.ts`).
- **Out of scope:** the other coverage-sweep modes. Their jobs are switched off and are being retired (see the COORD-494 paste file).

Scan result: 16 files, about 600 regular expressions and 10 fixed lists. Exactly one list names universities, the `fee-schedule-etl` host list (item 1). The rest are wording patterns. About two thirds of those are generic text and HTML machinery, which stays in the engine. The rest is listed below.

## How to read the table

- **Kind:**
  - **C, catalogue value:** wording or a value that differs between universities, countries or documents. It should be a block.
  - **D, duplicate:** the same vocabulary is already a database reader rule, but the container keeps its own copy, so there are two sources of truth.
  - **G, generic:** language or format machinery that is the same for every university (HTML tags, whitespace, number shapes, month names). It stays in the engine.
- **Target:** an existing `pipeline.reader_rule_keys` key where one exists, otherwise a proposed new key (*new*). Each would be seeded with today's value, so behaviour is unchanged on the day it moves.

## Findings

| # | Where | Kind | What is held in code today | Target block | Why it matters now |
|---|---|---|---|---|---|
| 1 | `fee-schedule-etl/index.ts:147` `HOSTS` | **C** | A fixed list of 14 university hosts allowed for fee schedules (Federation, WSU, CDU, CSU, RMIT, Swinburne, UOW, UQ, MQ, UWA, UNE, TAFE Qld, Deakin, TAFE NSW) | The qualified schedule sources (`fee_schedule_source_register_v1`) or the provider's official hosts. Data, not a list in code | Every new university needs a code change today. CQU, JCU, Macquarie and others have no qualified schedule source (S1-Build 15:50) |
| 2 | `fee-schedule-etl/index.ts:103` `FEE_CELL`, `:151` `MONEY` | **C** | AUD amount shapes; `(?:\.00)?` accepts only whole cents | *new* `fees.amount_patterns` (COORD-503 item 2), with `fees.aud_markers` | The same cents defect as D74 before s1861: a schedule printing "$34,432.50" is not read |
| 3 | `fee-schedule-etl/index.ts:101` `CODE_CELL`, `:150` `CRICOS` | **D** | CRICOS code as six digits and a letter only | `all.cricos_code_patterns` (exists, s1816) | Misses the seven-digit form, which that key already holds |
| 4 | `fee-schedule-etl/index.ts:134` `RANGE` | C | Fee range wording ("$x – $y", "to") | *new* `fees.range_patterns` | Ranges are refused today; a university printing "from" ranges needs a code change |
| 5 | `ondemand.ts:270` | **C** | Domestic fee wording near a price ("domestic", "commonwealth supported", "CSP") | *new* `fees.domestic_fee_patterns` (beside `all.domestic_view_patterns`) | Australian-only words. NZ and CA domestic wording would need code |
| 6 | `ondemand.ts:265`, `:40` | C | "international" as the only international-view word; "domestic" as the audience word | *new* `all.international_view_words` | The same Australian wording assumption |
| 7 | `ondemand.ts:315` and nearby | C | Delivery-mode words ("on campus", "face to face", online variants) | *new* `all.delivery_mode_patterns` | University wording varies ("in person", "blended") |
| 8 | `ondemand.ts:342` | C | Month-only intake wording ("start dates", "intakes", "commencing" + month without a year) | `intakes.period_aliases` (exists) plus *new* `intakes.month_only_patterns` | Rule B depends on it. Phrases such as "entry points" or "teaching periods" are missed |
| 9 | `ondemand.ts:174` `CRICOS_FORMS_SEED` | D | Fallback copy of the CRICOS forms | `all.cricos_code_patterns` (already read first; the seed is only a fallback) | Keep it only as the fallback when the read fails |
| 10 | `ondemand-calendar.ts:8` `NOT_A_START` | **D** | Calendar dates that are not a start (orientation, census, exam, break …) | `intakes.calendar_skip_words` (exists, s1824, database side) | Two lists: the database recorder and the container can disagree |
| 11 | `extract.ts:284` `NOT_INTAKE`, `:289` `EXCLUDED` | C | Words that make a month not an intake; "except", "not offered" wording | *new* `intakes.not_intake_patterns`, `intakes.exclusion_patterns` | Used by fields reading through ondemand-crawl |
| 12 | `extract.ts:315` `BAND`, `:317` `BAND_PRE`, `:321` `OTHER_TEST` | **D** | English band wording ("no band below", "in each band") and the other-test names | `english.minimum_patterns`, `english.tests` (exist, database side) | The container reads English with its own copy. The band-group defect (S1-Build, 042907J) lives on the database side; the two drift |
| 13 | `entry.ts:201` `ENGLISH_TEST` | D | English test names (to drop English rows from academic entry) | `english.tests` | Same list in a third place |
| 14 | `entry.ts:252`, `entry-html-table.ts:33` `EVERY_COUNTRY` | C | "All countries", "any country", "international qualifications" | *new* `aer.every_country_patterns` | Global qualification rows (s1803) depend on it |
| 15 | `aer-table-map.ts:56` `SKIP`, `:57` `CONTACT` | C | Empty-cell words (n/a, tba) and contact-us wording ("case by case", "assessed individually") | *new* `aer.empty_cell_words`, `aer.contact_patterns` | A university printing "on application" is not recognised |
| 16 | `aer-table-map.ts:66` `LABEL_MIN`, `:77` `LABELLED_SENTENCE` | C | "Label: Minimum …" shape (s1836, s1847b) | *new* `aer.label_minimum_patterns` | English-only wording ("minimum"); already opt-in by mapping key |
| 17 | `entry-pdf-scope.ts:14` `ENTRY_TITLE`, `:70` `ENTRY_SIGNAL`, `:71` `PROGRAMME_OR_FEE` | C | Words that mark an entry-requirements table in a PDF, and words that mark a fee or programme table | *new* `aer.pdf_entry_title_patterns`, `aer.pdf_entry_signal_words`, `aer.pdf_other_table_words` | CQU's header-less tables (COORD-503 item 5) are refused at this step |
| 18 | `entry-html-table.ts:29–32, 179–180` `LABEL_HEAD`, `QUAL_HEAD`, `LEVEL_WORDS`, `BLOCK_LEVEL`, `BLOCK_CUTOFF` | C (AER v1) | Table header vocabulary for the generic html-table-v1 reader | Retire with AER v1 (Decision 276: v1 frozen). Mapped universities use `aer-table-map` | Convert only if v1 stays in use |
| 19 | `entry.ts:92` `ENTRY_BAND_HEADER`, `:456` `FOOTNOTE_ROW`, `:526` `REQUIREMENT_COLUMN`, `:549` `SCALE_PRINTED` | C | Australian-standard band heading, footnote rows, requirement column words, printed-scale words | *new* `aer.band_header_patterns`, `aer.footnote_patterns`, `aer.requirement_column_words`, `aer.scale_words` | Matrix reading for non-Australian layouts needs code today |
| 20 | `ondemand-description.ts:52` `NOT_COURSE`, `:53` `CTA`, `:55` `REFUSED` | C | "Course not found" pages, calls to action, and topics a description must not carry (fees, visas, rankings …) | *new* `description.not_course_patterns`, `description.cta_patterns`, `description.refused_topic_patterns` | Policy wording: the Platform Admin may want to change it without a build |
| 21 | `extract.ts:356` `KEEP`, `:357` `DROP` | C | Link discovery: URL words that mark a course page, and paths to drop (news, staff, login …) | *new* `links.keep_patterns`, `links.drop_patterns` | The links writer (S2-Dev-B) and university site structures differ |
| 22 | `provider-document-structure.ts` (23 patterns) | C | Headings that split a provider's own document into sections (English table, fee schedule) | *new* `documents.section_heading_patterns` | Used by E3 (provider documents, USyd) |
| 23 | `ondemand-crawl/index.ts:102` `READ_ROUTES` | D | Default read order | `all.read_order` (exists, s1819; the constant is only the fallback) | Keep it only as the fallback |

## Generic machinery that stays in the engine (not blocks)

HTML block and tag patterns (`page-meta.ts` `BLOCK` and `TRAIL`, `entry-html-table.ts` `HEAD_TAGS`), proven-table line shapes (`entry-cells.ts` `LINE` and `SEG`), number shapes (`entry.ts` `BARE_NUMBER`, `NA_BAND`), PDF geometry (`pdf.ts`), English month names (`extract.ts` `MONTHS`), the untrusted-text fences (`untrusted.ts`), Firecrawl transport (`firecrawl.ts`), and the container's job and callback handling (`server.ts`). Language-neutral and the same for every university.

## Suggested order (when building is allowed again)

1. **Items 1 to 3:** `fee-schedule-etl` hosts, amounts and CRICOS. These directly block fee schedules at CQU, JCU, Macquarie and other universities, and close the cents defect in the schedule reader.
2. **Duplicates 10, 12 and 13:** make the container read the database reader rules (one source of truth). This needs a container-side `reader_rule_v1` read; the edge functions already use `public.svc_reader_rule_v1`.
3. **Item 17:** PDF entry scope (CQU header-less tables), together with COORD-503 item 5.
4. **Items 5 to 8:** course-page wording (domestic, international, delivery, month-only).
5. The rest by need. Item 18 is retired with AER v1 rather than converted.

## Method

- Named constants were taken from the files above, plus inline patterns that carry fee, intake, English, audience or delivery words.
- Lines were checked for university names, hosts, countries and qualification names. Only `fee-schedule-etl` names universities (item 1, one list).
- Existing keys were read from `pipeline.reader_rule_keys` (41 keys) at 21:50 AEDT.
- Line numbers are Pilot `main` at that time.
