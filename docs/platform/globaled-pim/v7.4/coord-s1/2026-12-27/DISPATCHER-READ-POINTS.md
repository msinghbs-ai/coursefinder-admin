# Untether-Cutover: where each operation's reading is used today (S1-Build, 27 Dec 2026, 22:30 AEDT)

Read-only. Written for release 245 §3 ("say why before you change the reader"; "post stops (a) and (b) as soon as one is known") and release 260 §3 ("do not build the dispatcher around a guess"). Sources: the live database (`pg_proc`, `pipeline.reader_job_results`, read at 22:18 to 22:22), Pilot `main` 1d50c502e (the C1 harnesses' own statement of "today's reader" for each operation, and the reader container), and Pilot #2579 head 31f33237.

## 1. What the 26 Dec design assumed, and why it does not hold

My 26 Dec 17:35 SIZE line planned **one adapter** that writes each verified `/ops-v1` answer into `pipeline.reader_job_results` under route `fields_v1`, so the existing governed writers run unchanged. Two facts rule that out as the general route:

1. **A `fields_v1` result is a whole-page composite, not one operation's rows.** Every `ok` result in the last three days carries the same keys: `fee`, `fee_period`, `fee_status`, `fee_refused`, `intakes`, `intake_status`, `intake_month_only_seen`, `closing_date`, `ielts`, `cricos`, `cricos_codes`, `delivery`, `official_link`, `international_view`, `year_presence`, `null_reasons`, `d74_proof`, `prepared_page_sha256`, `text_prep`. One operation answers one field's rows. 28 live functions read `fields_v1` results, 17 of them by `reader_version` (`fields-v1#<build>#<settings digest>`).
2. **No operation returns `d74_proof`, `international_view` or `year_presence`.** The container builds `d74_proof` inside `/fields-v1` (`d74Proof` in `reader/d74-proof.ts`). `security.intake_fill_gate_v2` proves the commencement year only by "the d74_proof intakes rows of the evidence's own latest fields_v1 read on the confirmed intended reader build". So an op-only `fields_v1` row would either fail that gate or need reader logic outside the container. That is stop (a) for the single-adapter route.

## 2. Where each operation's "today" lives (what run 8 compared it with)

| Operation | Run 8's "today's reader" (harness header) | Where that reading is used now | Replacement point for a CORE read |
|---|---|---|---|
| `fee_schedule_block` | `fee-schedule-etl`, cut before `Deno.serve` | `fee-schedule-etl` modes `dry_run`, `register_source`, `apply` | **In front of the parser inside `fee-schedule-etl`** (one edge function, synchronous call; stop (b) proved PDF times). Row shape maps one to one (`code` → `course_cricos`, `title`, `amount`, `raw`, `block`, plus `line`, `period_source`, `heading`). Register, verify and apply stay as they are. |
| `term_date_join` | `security.course_section_term_proof_v1` (IMMUTABLE database function) on `page_text_v1` text | D74 course pages and intake checks | Inside database functions. SQL cannot call `/ops-v1` and wait, so it needs a stored operation answer read by each consumer when the pointer says `core`. |
| `term_row_deadline`, `central_deadline_join` | `security.term_rows_read_v1`, `term_rows_select_v1`, `term_row_layout_v1`, `central_term_dates_v1` (database functions) | D74 deadline proofs | As above. |
| `official_link_identity` | `security.d74_link_proofs_v1` (database function) | Link proofs | As above. |
| `list` | `catalogue.ts` `awardSections` (coverage-sweep) and `security.ielts_named_block_v1`, `english_test_named_block_v1` | Catalogue and English reads | Two places: an edge function and database functions. |
| `band_ladder` | `security.engine_english_policy_observation_v1` and the band-ladder corpus readers | English policy observations | Database function. |
| `accordion` | `providerDocumentStructure` (coverage-sweep) | Page structure reads | Edge function. Run 8: 1 of 12 pairs match. |
| `pdf_cell_grid` | the container's `pdfTablesScoped` (`server.ts`) | route `pdf_tables` | Container route result. Its own adapter into `pdf_tables` (not `fields_v1`). |
| `table`, `labelled_value` | no reader today reads column roles; no cases | none | Stay off (release 245 §3). |

## 3. Two ways forward (COORD-S1 to choose; nothing is built until then)

- **(A) Every operation with cases, each at its own replacement point.** A shared store for verified operation answers (evidence, operation, build, rule digest, copy digest: S1-Acceptance's receipt), the pointer table, the dispatcher, then one change per family: fees; the three term and deadline readers together; links; English list and band ladder; PDF grid; accordion. Then the proof and the rollback. **About 9 to 10 work runs.** 30 December cannot hold; earliest about 2 to 3 January, and many CORE consumer functions change (each its own md5 pre-flight and read-back).
- **(B) Step 2 switches `fee_schedule_block` only; every other operation stays on today's reader.** Release 245 §3 allows it ("a university or operation not switched on uses today's reader"). The pointer table holds every (university, operation) pair, all `old` except the run 8 matching fee pairs; the dispatcher lives in `fee-schedule-etl` in front of its parser; register, verify and apply are unchanged; condition (6) is proved for this one operation (three universities, at least one that reads rows; 9 of 25 fee copies read rows in run 8; the held list stays old). Release 245 §5 then narrows the retiring marks to what the fee operation replaces; nothing else is marked. Release 258 §1 (a) and (b) go in as planned. **About 3 work runs; 30 December holds for this step.** Each other family follows later under Untether-Cutover as its own step, sized then.

**S1-Build's recommendation: (B).** It keeps the date and the "nothing retiring until its replacement has read and written live" rule, adds no reader logic outside the container, and builds nothing on a guess about the other families.

## 4. Limits of this read

- The fee row mapping is a first read of both shapes. Whether every year, audience and split-block proof `fee-schedule-etl` runs today is covered by the operation's holds is checked in the build run, against run 8's case decisions, before any pointer can be `core`.
- Run 8's per-operation pair counts are S1-Acceptance's (209 of 250 pairs match; accordion 1 of 12). I did not recount them here.
