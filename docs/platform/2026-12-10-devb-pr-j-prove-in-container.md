# PR J: Prove in container, promote in DB (design note)

- **Lane:** S2-Dev-B.
- **Approval:** APPROVED BY NAME, Platform Admin, 10 Dec 2026 15:33 AEDT (RULE 0), relayed in COORD-20261210-1535-APPROVED-J. Priority 1 for S2-Dev-B, ahead of PR H.
- **Status:** design note only. No branch has been opened in Pilot. The build starts when S2 COORD has read this note and the questions in section 9 are answered.

## 1. What the approval asks for

1. The heavy D74 proof moves to the reader container at read time. The container uses the same rules D74 uses, read from the same settings and reader rules, with no rule copied into code. It covers:
   - the quote is on the stored copy;
   - the year source;
   - the basis and period;
   - identity, in GOLD2 order.
2. Proved candidates go to a holding table.
3. A database promoter, its own catalogued job (G1) with batch sizes as settings (G2), promotes in bulk with set-based SQL. It checks only what needs the live database, and it writes through the existing admitted-row paths.
4. Equivalence comes before switch-on. Run side by side, the admitted outcome (admit, hold, reason) must be identical, or every difference is listed. D74 stays the fallback.
5. Measures: candidates an hour, promotion time per 1,000 rows, and backlog drain time. Target: the 650-job backlog cleared in under an hour.
6. No change to the G3 consumer API or the manual locks. No catalogue values in code. Cron stays at or below 140.

## 2. Measured before design (live, 10 Dec 2026, 15:40 to 15:50 AEDT, read-only)

| Measure | Value |
|---|---|
| `d74-verified-fees-english` rollup runs in the last hour | 4 succeeded (average 43 s, longest 78 s); **35 deferred** by the rollup tick budget |
| Same hour, other D74 targets | intakes 21 run / 12 deferred; deadline and duration 3 run (average 57 s) / 36 deferred |
| Job judgements in the last hour | fees 6, English 22, intakes 114 |
| `fields_v1` jobs done in the 7-day look-back | 2,088 |
| One job's English proof (`d74_english_proofs_v2`), 20 pages | 2.2 s |
| One job's English proof, 31 pages | 4.5 s |
| `d74_course_pages_v1` for those jobs | 0.36 to 0.81 s |
| Per-page parts over 20 pages | IELTS named block 118 ms, quote on page 62 ms, year source 70 ms, domestic address 44 ms |

Two attempts at the same proof timed out at 100 s while the tick was running beside them. The same call took 2.2 s a few minutes later. So a proof call is slow when it contends with the tick for the same rows. A single proof call does not take long on its own.

Reading: the fees and English work is starved of tick time far more than any one proof is slow. When it does run, proof, write, read-back and validation share a 30 s slice. Moving the proof out of Postgres frees that slice for promotion. But the gain shows only if the promoter also gets regular tick time. Section 7 covers this.

**Configuration that can help today, before J** (S2 COORD's settings):
- give `d74-verified-fees-english` a higher rollup priority than `d74-verified-deadline-duration` (57 s a run);
- or shorten `d74.deadline_duration` work per tick.

## 3. Where each check runs

D74 today checks every fee and English row in `security.d74_fee_proofs_v2` and `security.d74_english_proofs_v2`. These run over `security.d74_course_pages_v1`, the job's pages with the page_text_v1 text and the identity. J splits those checks by what they need.

| Check (D74 reason code) | Needs | J runs it in |
|---|---|---|
| RETAINED_HASH_MISMATCH | the copy read and its sha | container (sha of the bytes it was given), then again in the promoter (the copy is still current) |
| DOMESTIC_VIEW_SELECTED | the address and the rule (all.domestic_url_patterns) | container |
| INTERNATIONAL_VIEW_UNPROVED | the reader's own output | container |
| TARGET_YEAR_UNPROVED / REPORTING_YEAR_PAGE_UNPROVED (year sources R5, year disclaimers, mapping year context) | page text, address and rules | container |
| QUOTE_NOT_ON_PAGE | page text (page_text_v1 text) | container: the container computes the same page_text_v1 text in-process (`readPageText`, already in the image) |
| AUD_VALUE_NOT_IN_QUOTE, FEE_BASIS_UNPROVED (R1 to R4, period patterns, period quote) | quote and rules | container |
| IELTS block, quote length, range, overall and minimum patterns, bands differ | page text and rules | container |
| Identity: printed CRICOS, then the university's own code in the address, then the official-link re-check identity | the provider's course register snapshot | container (claim and course id); promoter re-checks that it is still the one active course |
| OFFICIAL_COURSE_BINDING_MISSING | live course links | promoter |
| FIELD_ALREADY_FILLED, ROW_SUPERSEDES, FEE_BASIS_CONFLICT (on_filled) | live admitted rows | promoter |
| Fee level band (`d74_fee_level_reason_v2`) | live fees of the same level | promoter |
| CONFLICTING_VERIFIED_AMOUNTS, DUPLICATE_VERIFIED_FEE | all of the job's candidates | promoter |
| Manual locks, the governed fence, the golden-page hold, identity and source gates, the validator | live database | promoter, unchanged: through `native_fee_admit_v1` and the English writer, whose triggers apply them as today |

## 4. Container: the proof block

- **Rules snapshot.** `public.svc_ondemand_submit_v1` already puts a settings snapshot in each job manifest. For `fields_v1` it adds `settings.proof`, built by a new `security.d74_proof_snapshot_v1(provider, year)` from the database at submit time. The snapshot holds:
  - the reader-rule values D74 reads for fees and English (`security.reader_rule_v1`);
  - the d74.* settings the checks use;
  - the provider's identity register: active courses with their CRICOS codes, own codes and active official link addresses;
  - the shared hosts;
  - `rules_sha`, the sha-256 of the canonical snapshot.

  Nothing is typed into code. The container has no network, so the snapshot is the only way rules reach it.
- **Snapshot size.** A setting caps it (`d74.proof_snapshot_max_bytes`). A provider over the cap gets no proof block, and D74 judges its job as today.
- **Regular expressions.** The rules are PostgreSQL expressions, matched with `~*`. The container translates them with one fixed translator (`\y` to `\b`, `\m`/`\M`, POSIX classes, `(?i)`). An expression it cannot translate exactly gives `PROOF_NOT_PORTABLE` for that row. That row stays with D74, so a rule is never approximated.
- **Output.** fields_v1 adds `proof: [{field, value, quote, quote_start, quote_end, page_reason, year_proof, basis_proof, identity_proof, rules_sha}]` to its result.
  - `page_reason` uses D74's own reason codes for the checks in section 3. `ROW_PAGE_PROVED` means every container check passed.
  - The existing fields are unchanged, so every current consumer of fields_v1 reads the same result.
- **Specs.** Spec cases run the container's checks against the SQL ones on fixtures, for each reason code.

## 5. Holding table and capture

- **Table** `pipeline.d74_proved_candidates`. It has a table comment and a component register row.
  - Columns: id, provider_id, job_id, evidence_id, evidence_sha256, course_id, field, reporting_year, value jsonb, quote, quote_start, quote_end, page_reason, year_proof, basis_proof, identity_proof, reader_build, rules_sha, state, disposition, batch_id, created_at, promoted_at.
  - States: proved, promoted, held, stale.
  - Unique key: job, evidence, field and year.
- **Capture.** The rows are filled when `svc_reader_job_results_v1` stores a fields_v1 result that carries a proof block, using one set-based insert in the same transaction. The container still writes nothing itself.

## 6. Promoter

- **Same write path.** `d74_fee_batch_v1` and `d74_english_batch_v1` keep their write, receipt, disposition and read-back code. Their `proofs` source becomes either:
  - D74's proof function (today); or
  - a new set-based `security.d74_fee_proofs_from_candidates_v1` / `security.d74_english_proofs_from_candidates_v1`. These return the same columns from the candidates and run only the promoter checks in section 3.

  So publish, read-back and validation (`d74_validate_pending_v1`) are unchanged.
- **Job.** `security.d74_promote_tick_v1()` is a rollup target (`d74-promote`, catalogued, G1, no new cron row). Per tick it takes up to `d74.promote_jobs_per_tick` jobs and `d74.promote_rows_per_tick` rows, inside `d74.promote_tick_seconds`. These are new settings with label, range, unit and used_by.
- **Switch.** `d74.proof_source` takes `db` (default) or `container`. A batch uses candidates only when:
  - the switch is `container`; and
  - the equivalence report (section 7) is clean for the job's reader build and rules_sha.

  Otherwise it uses D74's own proof and records why.

## 7. Equivalence and measures

- **Comparison.** `security.d74_proof_compare_v1(job)` runs D74's proof function (read-only) and the candidates function on the same job. It writes one row per (evidence, field) to `pipeline.d74_proof_equivalence`: the D74 reason and value, the candidate reason and value, and whether they are equal.
- **Compare job.** A rollup target, `d74-proof-compare`, compares `d74.compare_jobs_per_tick` jobs a tick until `d74.equivalence_min_jobs` jobs for the current build and rules_sha are compared.
- **Report.** `security.d74_proof_equivalence_report_v1()` lists every difference. The switch is set only when it is empty. Every difference found is posted to S2 COORD before anything changes.
- **Measures**, from `security.d74_promote_measures_v1()`:
  - candidates an hour;
  - promotion time per 1,000 rows (from the promoter's own timing rows);
  - backlog: jobs in the look-back not yet judged on their current inputs, with a drain estimate at the measured rate.
- **Target check.** The 650-job target needs both of these:
  - the promoter is not deferred: its rollup priority is set at switch-on, S2 COORD's setting;
  - the proof no longer runs in the tick.

## 8. Guards

- Every operational value is a setting. Cron count is unchanged: two rollup targets are added, and no cron row.
- No G3 object is touched, and the manual locks are untouched.
- No university name, address, pattern or word list appears in code.
- Nothing is dropped or deleted.
- `// Guards:` on each spec; the test register is regenerated.
- Pre-flight, a rolled-back rehearsal (snapshot builds for 3 providers, the candidates function on 3 jobs, compare rows), then the `live-dry-run` label. Admin first, then Pilot, with automerge.

## 9. Questions before the build

1. **Scope of this release.** Fees and English first, since their tick is the one starved: 35 of 39 ticks deferred. Intakes (Rule B, calendars) and deadline and duration would follow as J-2, in the same lane under this approval, one release after J-1. Or does J-1 have to take all field routes?
2. **Release order.** S2-Build has F (recorded) and G, then I. J-1 needs a container deploy, and S2 COORD deploys it after merge. I will take the next slot after G unless S2 COORD orders otherwise.
3. **Identity.** D74 today proves identity by printed CRICOS, the official-link re-check and the course code in the address. It does not use exact title. J-1 mirrors D74 exactly, so that equivalence can hold. Adding exact title (GOLD2) is a separate decision.
