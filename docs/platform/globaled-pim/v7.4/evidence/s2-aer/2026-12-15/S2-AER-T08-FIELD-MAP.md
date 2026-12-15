# T08 field map: India and Nepal entry policy (S2-AER, PC-V74-PARALLEL-01 v7.4.1)

Base: Pilot main `c0267ba`, baseline DDL `supabase/live-capture/baseline/schema.sql` plus later migrations (last `svc_entry_matrix_record` change: s1833, an exact one-expression replacement). **Repository observations, not a live schema certification.** Live definitions were not read (no SQL).

## Compact block

~~~text
User outcome | an international applicant from India or Nepal sees the university's own minimum, with its qualification, scale and audience; never another country's value; never a guessed threshold
Base SHA and migration head | Pilot c0267ba (s1961); owner S2-AER (evidence); readers S2-Build-Reader; writer/record S1-Build
UI control -> request -> RPC -> table -> read-back | AER source (pipeline.entry_matrix_sources) -> reader container entry-tables-v1 or coverage-sweep -> entryHtmlTableRead / entryCellRead -> public.svc_entry_matrix_record(p_run_id uuid, p_result jsonb, p_cost numeric, p_error text) -> catalogue.provider_entry_matrix (status proposed) -> Layer 4 entry_matrix_first_run / entry_matrix_change -> active -> entry_resolve_v3 (Website v3, Zoho v3)
Per field (catalogue.provider_entry_matrix) | country_id uuid NOT NULL (ref.countries by iso_alpha2) | country_code text NOT NULL | qualification_name text NOT NULL | min_grade text | min_value numeric | grade_scale text CHECK in (percentage, points, aggregate, gpa, letter, rank, none) | CHECK value_needs_scale (min_value null or scale not none) | audience text NOT NULL DEFAULT 'international' CHECK in (international, domestic, all) | quote text 1..300 NOT NULL | status default 'proposed'
Per operation | record: unknown country -> dropped unknown_country; confidence below setting -> low_confidence; empty quote or qualification -> missing_quote_or_qualification; value without scale -> value_without_scale; insert does not set audience
Configuration | aer.minimum_patterns and aer.grade_scale_patterns (global reader rules; values per Pilot tests/fixtures/aer-minimum-rules.mjs; live rows not read)
Reproduction | t08-entry-india-nepal-test.mjs (synthetic pages, Pilot reader functions): 7 PASS, 3 FAIL, 1 BLOCKED
~~~

## Results

| ID | Case | Result | Finding |
|---|---|---|---|
| T08-a | India CBSE/CISCE Class XII 65% | PASS | |
| T08-b | India state board under a carried label 70% | PASS | |
| T08-c | Nepal NEB Grade 12, GPA 2.8 | PASS | |
| T08-c2 | Nepal "out of 4" kept as a field | **FAIL** | **F2** |
| T08-d | "Contact the admissions team": no number | PASS | |
| T08-e | "Not applicable" with a qualification column dropped | **FAIL** | **F1** |
| T08-f | Board names (Indian, Nepalese) map to IN, NP | PASS | |
| T08-g | No cross-country leakage (Indian board taken in Nepal stays NP) | PASS | |
| T08-h | Country-only table: "Not applicable" dropped, values read | PASS | |
| T08-h2 | Country-only table rows carry a qualification | **FAIL** | **F3** |
| T08-i | Audience proven per row | **BLOCKED** | **F4** |

## Findings (first failed stage, owner)

- **F1, reader (S2-Build-Reader):** in `entryCellRead` the not-applicable test runs on the whole cell. With a qualification column the cell is "HSSC: Not applicable", so it becomes a proposed row with qualification "HSSC: Not applicable" and no minimum, instead of `no_minimum_published`. No wrong number, but a misleading row reaches Layer 4.
- **F2, reader and schema (S2-Build-Reader, S1-Build):** `entryCellMinimum` computes `out_of` (Nepal GPA out of 4), but the row omits it and `catalogue.provider_entry_matrix` has no denominator column. The scale's range survives only inside `min_grade` text. Not fixable by configuration; any change is a schema decision (change control).
- **F3, record (S1-Build):** a country-only table gives `qualification_name` ''; `svc_entry_matrix_record` drops every such row as `missing_quote_or_qualification`. A lost row, never a wrong value.
- **F4, record and audience (S1-Build):** neither the reader nor the record insert sets `audience`; the column defaults to `international`. Audience is proven only by which page is registered as the source. A domestic-page control needs a disposable copy (SQL stage).
- **F5, engine code (S2-Build-Reader / S1-Build), outside T08's pass list but against v7.4.1 rule 1, Rule 0 item 7 and T20:** `entry-html-table.ts` lines 270 and 287 branch on `opt.providerCountry === 'NZ' || 'CA'` (country literals in generic engine code; AU is excluded by a literal).

## Part 2 (19:47 AEDT): consumer read, traced from source (not executed)

Sources: `security.entry_resolve_v1(uuid,text)` (baseline DDL line 73019; frozen v2, md5 guarded in s1000) and `security.entry_resolve_v3(uuid,text)` (s1000, `20261123100000`), used by Website v3 and Zoho v3. No later migration redefines either in the repository; the live bodies were not read. Results here are **SOURCE** (read from code), not runs.

| ID | Case | Result | Basis |
|---|---|---|---|
| T08-j | Matrix rows are served only for the asked country | **SOURCE-PASS** | steps 2 to 4 filter `m.country_code = v_cc` exactly; invalid or unknown codes raise `INVALID_INPUT` |
| T08-k | Matrix rows are served only to the right audience | **SOURCE-FAIL (F6)** | steps 2 to 4 have **no** `m.audience` filter (course rows do filter `international` or `all`) |
| T08-l | A course-level "International selection rank: 70" row is served as a published minimum | **SOURCE-FAIL (G1)** | v3 returns course rows only where v1 is step 5, with `case_by_case = min_grade is null and min_entry_score is null`; the heading-section reader leaves both null, so the outcome is `case_by_case` although the quote prints 70 |
| T08-m | Nepal's "out of 4" reaches consumers | **SOURCE-PASS (text only)** | consumers get `min_grade` text and `scale`, not `min_value`; "GPA of 2.8 out of 4" is served as printed. **F2 is lower severity**: a structured denominator is still absent |
| T08-n | A course row with no country applies to every country | **SOURCE-PASS (by design)** | `country_id is null or iso_alpha2 = v_cc`; Decision M rows (no country) would serve India and Nepal alike, which is right for a rank that applies to all international applicants |
| T08-o | A qualification-first ("All countries") row reaches consumers | **SOURCE: not served** | `catalogue.provider_qualification_requirements` is "not read by the consumer API" (its table comment); no leakage, no serving |

**F6, consumer (S1-Build):** `entry_resolve_v1` steps 2 to 4 do not filter `provider_entry_matrix.audience`. With F4 (the record never sets audience; default `international`), a matrix row's audience is neither proven nor checked on the way out. v1 is frozen (G3); any fix belongs in v3, under change control.

**G1 consequence (S2-Build-Reader):** without `min_entry_score` (or `min_grade`), Decision M's rows would reach Website v3 and Zoho v3 as **case by case**, not as a published minimum. Decision M still adds the quote and evidence; G1 decides whether the consumer shows the number as a minimum.

## Part 3 (21:06 AEDT): consumer precedence for the feedback fix

| ID | Case | Result | Basis |
|---|---|---|---|
| T08-p | Adding a provider India/Nepal minimum keeps the course's own academic rows visible to India/Nepal applicants | **SOURCE-FAIL (F7)** | `entry_resolve_v1` returns at the first step with rows: step 4 (provider minimum for the country and level) comes before step 5; `entry_resolve_v3` serves the course's own `minimum_grade`, `prior_qualification` and `subject_prerequisite` rows **only when v1 is step 5** |

**F7, consumer precedence (S1-Build, Programme Control):** 18 of the 55 feedback cases say "course requirement lines shown, but no India/Nepal country table" (UNE 6, CQU 4, Monash 3, RMIT 2, UQ 1, Sydney 1, UTS 1). Closing them with an active provider India/Nepal matrix row moves those courses from step 5 to step 4, and Website v3 and Zoho v3 then stop showing the course's own lines (for example subject prerequisites) to India and Nepal applicants. Decide whether v3 should serve both before any such row is approved. v1 is frozen (G3); a change would be in v3, under change control.
