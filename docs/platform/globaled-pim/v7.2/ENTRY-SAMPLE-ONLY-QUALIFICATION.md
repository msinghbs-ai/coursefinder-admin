# Entry module sample_only qualification (Pilot PR F, E-1)

- **Approved by name:** Platform Admin, 10 Dec 2026 15:28 AEDT (RULE 0), relayed in COORD-20261210-1530-APPROVED-E1E3. The sample rules were added at 15:29 (COORD-20261210-1535-SAMPLES).
- **Owner:** S2-Build.
- **Status:** built and rehearsed (migration `20261214150000`, rolled-back rehearsal run 48472844379).

## Problem

An entry module qualifies only by comparison with that university's reviewed, admitted entry receipts (`pipeline.current_module_comparison_cases`).

- `public.svc_module_compare_submit_v1` refuses a university with none ("No reviewed baseline receipts").
- `security.engine_module_qualify_v1` then has no cases to count.
- On 10 Dec 2026 only one university had reviewed entry cases. COORD counted 31 refusals at 15 universities, and the largest entry gaps can never qualify.
- Fees (C89) and intakes (C81) already have a sample_only route.

## Change (generic engine; no catalogue value in code)

### 1. Submit

When the module is entry and the university has no reviewed cases, `svc_module_compare_submit_v1` submits a sample of the university's own stored entry pages, chosen by `security.entry_sample_pages_v1`.

- The job is labelled `e4s-entry-<job>`.
- Everything else is the existing entry path: route, per-evidence table mapping, signed queue and manifest.
- Universities with reviewed cases are unchanged.

### 2. The sample (Platform Admin rules, 15:29)

`security.entry_sample_pages_v1(provider, version)`:

- **Candidates:** the university's own stored entry pages (`pipeline.entry_matrix_sources`, stored HTML).
- **Recorded exceptions are never sampled.** A page is left out when its course is:
  - not offered (an inactive course, or a raised Layer 4 `not_offered` item);
  - the subject of a raised Layer 4 item for entry (`entry` or `entry_requirements`);
  - recorded as absent on its page for entry (`not_on_this_page`, `explicitly_not_stated` or `not_published_for_year`).
- **Pages that failed before are not sampled again.** A page that failed entry on the same mapping version (no proven row in an earlier sample_only result) is left out, unless its stored copy has changed (a new sha).
- **Stratified by study level:**
  - `mapping.sample_provider_level_share` (new G2 setting, 0 to 1, default 0.5) of the sample goes to provider-level pages, meaning pages bound to no single course;
  - the rest is split across study levels (`ref.study_levels`) in proportion to the university's active courses;
  - within each level, the pages the version names come first (`entry.provider_matrix.sources`, `entry.fixture(s)`, `entry.mappings_by_evidence`), then a stable hash order;
  - any slot left is filled in the same order.
- **Size:** at most `mapping.qualify_sample_pages`.
- **Make-up recorded:** the sample's make-up (pages available, named, level mix, exclusions by reason) is returned and recorded in the qualification result as `sample_make_up`.

### 3. Judgement

`security.engine_entry_sample_qualify_v1(provider, version, job)` judges the job's own rows on each sampled page. A row counts only if it comes from that page's own result in the job: fenced, on its stored bytes, and by the job's build.

- **Table rows (`entry_tables_v1`, proven tables):**
  - the minimum grade must be printed in the row's quote;
  - the minimum grade and the qualification must each be printed on the page's stored text (the latest `page_text_v1` reading on the same bytes; GOLD2);
  - a course row counts only when its name is the exact title of exactly one active course of the university.
- **Course policies (`page_text_v1`, `entry.policy_rules`):** these need a literal line of the named section (`engine_entry_passage_v1`), and only for the university's own active courses.
- **Passes when all of these hold:**
  - at least `mapping.qualify_min_ok_rows` rows are proven;
  - none contradicts an admitted value of the same country, qualification and level;
  - the sample has at least the smaller of `mapping.qualify_sample_pages` and the pages available.
- **Recorded:** the result goes to `pipeline.module_comparison_results` with baseline `sample_only` and a per-page record (`page_results`: evidence, sha, rows, proven), which rule 2 of the sample reads next time. A passing draft is saved as `qualified` by the existing path.

### 4. What does not change

- A pass qualifies a mapping version only. Nothing is admitted here: every value still goes through D74 and the write validator.
- Switch-on stays with the existing autoswitch.
- A passing qualification never switches anything on by itself.

## Configuration still needed for most universities

Most entry mapping versions on 10 Dec carry no `entry.table_mapping` or `entry.mappings_by_evidence`. Submit then still refuses with "Entry version lacks a reviewed table mapping for a sample". That is a configuration gap per university (a table mapping row on the mapping), not engine work.

## Guards

- `tests/uat/cf-247-entry-sample-only-contract.spec.mjs` (4 tests) checks:
  - approval and guarded edits;
  - the submit sample path;
  - the judgement proof rules, and that the judgement writes nothing;
  - the sample rules, the stratification setting and the recorded make-up.
- Central guards: G2 `s32`, G3 `s57`, housekeeping `s42`, pre-flight `s980`.
