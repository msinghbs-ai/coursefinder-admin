# D74 fixes (11 Dec 2026)

**Approval (RULE 0.1):** approved by name, in writing, by the Platform Admin on 11 Dec 2026 at 07:10 to 07:20 AEDT. Each of the four fixes below was approved by name.

**Where:** Pilot migration `20261215010000_cf247_d74_fixes_11dec.sql`, the reader container mirror `supabase/functions/coverage-sweep/d74-proof.ts`, and spec `cf-247-s1895-d74-fixes-11dec-contract`.

Every replaced function is md5-checked against its live body first. Each edit must be found the stated number of times, or the migration stops.

## 1. Fee-year dedupe

- **Before:** the Decision 132 rule (one current tuition per course) grouped active fees by course, audience, type and amount. It ignored the fee year. So a 2027 fee equal to the 2026 fee could be superseded by the 2026 row. 34 live 2027 rows on 32 courses were superseded this way.
- **Now:** `security.course_fee_dedupe_v1` compares fees within the same `fee_year`. A previous year's row is still superseded by its own rule (`security.course_previous_year_supersede_v1`, s1764).
- **Writer's reason kept:** `security.d74_fee_batch_v1` writes the fee writer's own outcome and reason to the new column `pipeline.d74_row_dispositions.writer_reason`. `NATIVE_FEE_ROW_REFUSED` no longer hides it.
- **Measured (11 Dec 07:45 AEDT):**
  - Every `NATIVE_FEE_ROW_REFUSED` since 9 Dec had the writer reason `GOLDEN_PAGE_HOLD`. The university's fees golden page was held by its canary (`security.mdg_write_fence_trg_v1`).
  - The dedupe was not the cause of any of these refusals. The fee-year fix clears 0 of the 89 overnight courses.
  - Since then the holds at James Cook (60 courses), ANU (2) and Sunshine Coast (1) have cleared, so those 63 courses can be admitted at their next judgement.
  - Sydney (26 courses) is still held. Its canary reads `not_international_view` (FIELD_DRIFT). That is a reader or mapping cause, not an engine one.

## 2. Full-stop band score

- **Before:** the band lookahead `(?![.0-9])` refused a score that ends a sentence, for example "... no band less than 6.0.".
- **Now:** the lookahead is `(?!\.?[0-9])` in:
  - `security.ielts_named_block_v2`;
  - `security.english_test_named_block_v1` (its old form already meant the same; both now use one form);
  - the container mirror `d74-proof.ts`.
- **Whole-word fix in the mirror:** the mirror also gains S2-DEV-B's whole-word fix (`\m` before "each" and "all"), which has been live in SQL since s1887.
- **Measured on stored page text** (overnight English refusals from 10 Dec 12:00 UTC):

  | Overnight refusal | Courses | Cleared by the full stop |
  |---|---|---|
  | `IELTS_BLOCK_INCOMPLETE` | 1,015 | 121 (La Trobe 116, UTas 3, Southern Cross 2) |
  | `IELTS_OVERALL_UNPROVED` | 193 | 5 (UTas 3, VU 2) |
  | `IELTS_COMPONENT_MINIMUM_UNPROVED` | 314 | 3 (VU 2, VU Sydney and Brisbane 1) |

## 3. D74 English proof judges on-demand reads

- **Cause:** an on-demand re-read stores a new capture of the same official course page. The English writers (`security.d74_english_batch_v1` and `security.d74_english_test_batch_v1`) required the evidence id of the bound coverage page. So every row was given `ELR_NATIVE_EVIDENCE_UNBOUND`. The job then had no pending row, returned `NO_STRUCTURED_IELTS_ROWS` and closed as complete.
- **Now:** the writers accept the proved capture (the same evidence id and sha256 that were proved) when its address is the course's bound, read coverage page.
- **Measured:**
  - The 22 live IELTS rows that repeat the overall score as every band are all now `ROW_SUPERSEDES` in the proof. Their capture binds.
  - Of the 588 overnight `ELR_NATIVE_EVIDENCE_UNBOUND` courses, 374 now bind.
  - Adelaide's 199 courses do not bind: the captured address is not the course's bound page address. That is a link or configuration cause.

## 4. Automatic rebind on requalification

- **Before:** `security.mdg_cycle_module_plan_v1` read only the mapping version's own qualification record. A passing requalification on a new reader build (`pipeline.mapping_module_qualifications`) never bound the active version. Every read was then refused with `NOT_BOUND_TO_BUILD`.
- **Now:** a passing module requalification of the active version on the named build binds that module to the build, if it was saved at or after the build's confirmation. It works module by module. No mapping is copied, and nothing is activated.
- **Measured:**
  - In a rolled-back test, an active version's intakes module moved from `NOT_BOUND_TO_BUILD` to runnable once a passing requalification on the confirmed build existed. A failing requalification left it unbound.
  - Live now on build `11945757b9bd`, no requalification has been saved since its confirmation, so 0 of the 50 unbound modules rebind yet. Each one rebinds as its requalification passes.

## Not changed

- No catalogue value (no university, URL, course, word list, pattern or amount).
- The consumer API (G3), manual locks and cron are not touched.
- No job or setting is added, and nothing is dropped or deleted.
- The 34 2027 fee rows superseded earlier are left as they are. This change does not rewrite them.

## Configuration causes listed, not changed

| Refusal | University | Courses | Likely cause |
|---|---|---|---|
| `IELTS_BLOCK_INCOMPLETE` | UTS | 228 | bands named in part |
| `IELTS_BLOCK_INCOMPLETE` | QUT | 176 | no named IELTS block in the text |
| `IELTS_BLOCK_INCOMPLETE` | Macquarie | 112 | no named IELTS block in the text |
| `IELTS_BLOCK_INCOMPLETE` | Flinders | 88 | no named IELTS block in the text |
| `IELTS_BLOCK_INCOMPLETE` | Southern Cross | 64 | no named IELTS block in the text |
| `IELTS_BLOCK_INCOMPLETE` | Griffith | 57 | no named IELTS block in the text |
| `IELTS_BLOCK_INCOMPLETE` | USQ | 48 | the block names the overall score only |
| `IELTS_COMPONENT_MINIMUM_UNPROVED` | UQ | 309 | no named block; `english.minimum_patterns` |
| `IELTS_OVERALL_UNPROVED` | Wollongong | 187 | no named block; `english.overall_patterns` |
| `INTERNATIONAL_VIEW_UNPROVED` | UTS | 179 | reader output `international_view` is not true |
| `INTERNATIONAL_VIEW_UNPROVED` | Swinburne | 15 | reader output `international_view` is not true |
| `INTERNATIONAL_VIEW_UNPROVED` | La Trobe | 9 | reader output `international_view` is not true |
| `INTERNATIONAL_VIEW_UNPROVED` | Griffith | 6 | reader output `international_view` is not true |
| `INTERNATIONAL_VIEW_UNPROVED` | Sydney, JCU, UWA | 1 each | reader output `international_view` is not true |
