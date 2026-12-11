# D74 prove once, and UniScout (lane S1-Build-Admission)

Lane: S1-Build-Admission (S1 channel, under COORD-S1). Times are AEDT.

## Approval

**APPROVED BY NAME (RULE 0.1):** Platform Admin, 11 Dec 2026 18:40 AEDT, in the COORD-S1 chat, answering "which changes do you approve?". The engine items approved by name:

| Item, as approved | What it covers | Pull requests |
|---|---|---|
| "Stop proving pages twice" | Use the reader container's proof once it matches the database on 20 jobs per field, and key proofs to what they depend on | PR 1 (s1897), PR 3 (s1899) |
| "Skip needless English proofs" | Prove other English tests only on pages that name one | PR 2 (s1898) |
| "Build UniScout into the platform" | A UniScout stage first in every university workflow, plus runs that read fresh pages themselves (lapse E25) | PR 4 (s1900), PR 5 (s1901) |

The fourth item (report jobs every 30 minutes) was a setting and was done by COORD-S1 at 18:45. The approval covers these Pilot pull requests only.

Not in this approval (not built): the reader taking English wording from reader rules, the international-view check reading the whole page, a fee pattern switching that check off, and more than one page view per provider.

Findings: the doc "UniScout and rapid on-demand admission" (COORD-S1, 11 Dec 2026, measured over the 24 hours to 18:20 AEDT).

## Measured before the work (live, re-checked 11 Dec 2026 18:41 AEDT)

| Figure | Value |
|---|---|
| Stored D74 page proofs in 24 hours | 366,868 |
| Proofs that repeated a page already proved for the same job and kind | 199,373 (54%), each under a different inputs key |
| Proofs of kind `english_tests` (PTE, TOEFL iBT, OET) | 91,286, giving 106 rows |
| English pages proved for other tests, and how many name one | 15,316 pages; 6,174 name another test; the 7 pages with rows all name one |
| `d74.proof_source` | `db` |
| Rollup target `d74-proof-compare` | off |
| `pipeline.d74_proved_candidates` | 12,703 rows |

## PR 1: a proof is keyed to what it depends on (CF-247 s1897)

Pilot migration `20261215070000`, spec `cf-247-s1897-d74-proof-key-scoped-contract`, Pilot PR #2195.

**Cause.** A stored page proof (`pipeline.d74_proof_checkpoints`) was keyed by `security.d74_job_inputs_key_v1`, the judgement key. It folds in `security.d74_build_key_v1()` (the md5 of every `security.d74_*` function and the validator) and every `d74.*` judgement setting, so any engine release or settings change threw away every waiting proof at every university.

**Change.** `security.d74_proof_key_v1(provider, kind, year)` keys the proof to what that kind's proof reads. Each part is found from the live code when the key is made, so it stays right as the code changes:

| Part | What it holds | Not included |
|---|---|---|
| Page | The copy's SHA-256, the job, the kind and the year (already in the checkpoint's primary key) | |
| Code | The md5 of the kind's prover and every function it calls, walked through `pg_proc` (11 Dec: fees 29 functions, English 28, English tests 27, intakes 28), plus the step that stores the rows | Every other `d74_*` function |
| Settings | The values of the settings that code reads (the literal keys of its `pipeline_num_v1` and `toolset_setting` calls; a key followed by `||` is a prefix, such as the fee level bands) | Every other `d74.*` setting |
| Reader rules | Active rules of the kind's field and `all` for this provider: its own provider rows, and the global and country rows it falls back to | Other fields, other providers, global rows its own rows replace, retired rows |
| Mapping and calendar | This provider's mapping state and calendar decisions, as before (the provers read both) | Other providers |

- The checkpoint, ready check, claim step and prover use it. Each kind has its own key. A claim, and a park, holds the field key `security.d74_proof_field_key_v1` (the md5 of its kinds' keys).
- Judgement keys are unchanged (`security.d74_job_inputs_key_v1` and its six other callers). The stored-proof lifetime `d74.proof_checkpoint_max_age_minutes` (120) is unchanged.
- No re-proof wave from the release: stored proofs valid under the old key when the migration starts are stored again under the new key, and open claims move to the new field key.
- Self-test, inside the migration and rolled back: a new non-proof `d74_*` function leaves every proof key unchanged (the judgement key changes); a provider fee rule changes only that provider's fee proof key (not its English key, not another provider's fee key); a provider intake rule leaves its fee key unchanged.

**Rehearsal** (rolled back, run 48740271656, migration md5 58ef5e8e): the dry run and self-test passed. Probe read-back: prover closures 29, 28, 28 and 27 functions; open claims 175, of which 174 moved to the new key; 21,577 fresh stored proofs under the new key; 9 of 20 recent (job, field) pairs ready. The carry-over takes under a second (each key is made once per provider, field and year).

**Expected effect:** repeat proofs from 54% to under 10% of page proofs.

**Live** (merged 19:08, deployed): head `20261215070000`; `security.d74_proof_key_v1` md5 1bf1f336; checkpoint f0680d31, ready dc8a33d3, claim 2a15ef85, prover 863d0b1b; none still reads the judgement key; no self-test object left. First read-back (19:15): every proof made since the deploy re-proves a page whose earlier proof was 3 to 17 hours old (past the 120-minute lifetime); none repeats a proof under the same key. The lifetime setting `d74.proof_checkpoint_max_age_minutes` is the remaining repeat source for jobs waiting over 2 hours; it is left with COORD-S1 (it guards live-state checks inside the proof).

## PR 2: other English tests only where the page names one (CF-247 s1898)

Pilot migration `20261215080000`, spec `cf-247-s1898-english-tests-proof-only-named-contract`, Pilot PR #2196. Live 19:20: `security.d74_proof_kind_pages_v1` md5 d31a419a, `security.d74_other_test_mention_rx_v1` cd9ac1b1. Rehearsal (rolled back) run 48740952056, md5 2262349d: five recent English jobs went from 104 to 15, 47 to 12, 123 to 121, 260 to 2 and 16 to 2 English-test pages; the self-test (an IELTS-only sentence does not match the live patterns, a sentence naming PTE does) passed.

- `security.d74_other_test_mention_rx_v1(provider)`: one alternation of the provider's (else country, else global) English mention patterns of every test other than IELTS: every reader rule key `mention_patterns_<test>` of field english except IELTS's own (today PTE, TOEFL iBT, OET, Cambridge and CELPIP). A test added later as a key is included with no code change.
- `security.d74_proof_kind_pages_v1`: kind `english_tests` proves only the pages whose stored page text matches. An IELTS-only page gets one English proof; a page naming PTE gets both. With no patterns at all, every page is proved as before.
- Measured effect on the last 24 hours: 6,174 of 15,316 English pages kept for the other-test proof (about 60% fewer such proofs); none of the 7 pages with other-test rows is skipped.

## PR 3: the container proof as the single proof (CF-247 s1899)

Pilot migration `20261215090000`, spec `cf-247-s1899-container-proof-safe-switch-contract`, Pilot PR #2197.

**Finding.** The one English row the 10 Dec comparison flagged (database `IELTS_COMPONENT_MINIMUM_UNPROVED`, container none, build 904a50366d00) is not a difference in proof logic:

- In that job the page's reading was reused from a reading made before readings carried a proof, so the container never proved the page.
- The job still counted as covered: `security.d74_job_rules_v1` counts only readings whose evidence is linked to the provider (`pipeline.evidence_provider_v1`); that page had no provider link, while D74 proves every page on the provider's own host (110 of 111 counted).
- With `d74.proof_source = container` such a page would have had no judgement at all.

The other 10 Dec differences predate the live reader build (d844fd813447, with the IELTS every-band fix). On the live build, run read-only:

| Field | Jobs | Rows | Differences |
|---|---|---|---|
| English | 34 | 385 | 0 |
| Fees (current rules) | 51 (21 universities) | 666 | 0 |

171 more fee jobs on the live build were read before their university's rules changed (for example Sydney's total-fee rules at 18:16). Their container proofs used the earlier rules, so they are not a fair comparison, and under scope `build` they would mark the build unclean for good.

**Change.**
1. `security.d74_job_rules_v1` counts every reading D74 proves for the provider (linked to it, or on its own host). A page the container did not prove makes the job not covered, so the job falls back to the database proof.
2. `security.d74_proof_compare_tick_v1` compares only jobs whose container proofs were made on the provider's current rules.
3. Rollup target `d74-proof-compare` is on again.

**The switch.** `d74.proof_source` stays `db` and `d74-promote` stays off until `security.d74_proof_equivalence_clean_v1` is true for fees and English on the live build (20 jobs each, no difference). Then both change by setting with the reason "Platform Admin 11 Dec 2026 18:40: Stop proving pages twice; equivalence clean on <n> jobs per field". Jobs the container did not cover still fall back to the database proof. If the report is not clean, the differences are reported and the switch stays `db`.

**Rehearsal** (rolled back, run 48742441991, md5 bf373b33): the flagged job now reads 110 covered of 111 (falls back to the database proof); one compare tick compared 4 job-fields on the live build and current rules, 0 differences.

**Live** (merged 19:33): head `20261215090000`; `security.d74_job_rules_v1` md5 3cfb9aa9, `security.d74_proof_compare_tick_v1` cb0089ea; `d74-proof-compare` on. Comparison on the live build and current rules (ticks run on demand, read-only):

| Field | Jobs | Rows | Universities | Differences |
|---|---|---|---|---|
| English | 26 | 161 | 7 | 0 |
| Fees | 20 | 307 | 5 | 0 |
| Intakes (rows) | 16 | 617 | 5 | 0 |

**Switch: waiting for the Platform Admin.** Setting `d74.proof_source = container` directly was refused by the lane session's safety check; it was not retried another way. The Platform Admin approves it in the chat, or sets it on Settings with the reason "Platform Admin 11 Dec 2026 18:40: Stop proving pages twice; equivalence clean on 20+ jobs per field (English 26, fees 20, 0 differences, build d844fd813447)". Each university also needs one equal job on its own current rules before its jobs use container proofs; intakes stay on the database proof until 20 jobs. `d74-promote` is not proposed (the batches read container proofs through the pick; promote would add a 60-second tick to a full scheduler).

## PR 4: runs read their fresh pages (lapse E25, CF-247 s1900)

Pilot migration `20261215100000`, spec `cf-247-s1900-runs-read-fresh-pages-contract`, Pilot PR #2198.

- **Lapse.** The read stage starts a controller cycle that reads each course's bound stored page (`pipeline.coverage_course_pages`); a run's own fresh captures are not bound there, so a whole-university run admitted nothing from them and lanes submitted `fields_v1` by hand.
- **Change.** Once the run's fresh captures have their page text and the marker check has run (both unchanged; a capture without the declared view's marker records `INTL_MARKER_MISSING` and is not presented), the run's fresh course captures with a course on the plan go to `fields_v1` through `public.svc_ondemand_submit_v1` (its skips for already queued or already filled pages apply), with the mapping the run captured with, the D74 reporting year and the run's build. Once per run; the bound-page cycle follows unchanged.
- **Binding.** Each page is its plan's course page. D74 binds it to that course through the course's own official link and its identity checks (GOLD2); no new identity path is added.
- **Rehearsal** (rolled back, run 48743227336, md5 60126596): one run in fetch had 334 fresh course captures to present; a finished run had 162 that were never read.
- **Live** (merged 19:47): head `20261215100000`; `security.workflow_stage_v1` md5 6e936fe3.

## PR 5: the UniScout stage (CF-247 s1901)

Pilot migration `20261215110000`, spec `cf-247-s1901-uniscout-stage-contract`, Pilot PR #2199.

**The University Profile** (`pipeline.university_profiles`): one versioned row per university and attempt, with the run, the mapping version it proved, and the profile:

| Part | What it holds |
|---|---|
| `course_pages` | Site-map addresses found; linked courses; linked courses found in the maps; the map paths that returned course pages |
| `international_view` | The declared view the probe used (the mapping's `page_view`) |
| `value_wording` | The mapping's year context and pattern names, and the provider's active reader rule keys |
| `shared_pages` | Map addresses by kind (English, entry, credit, scholarships, calendar, fees) from `uniscout.shared_page_patterns` |
| `exceptions` | Each failure with its reason (no website, no linked courses, no declared view, no buildable view, capture refused, no page text, marker missing, sections missing) |
| `probe` | Each probe page: stored, page text, marker, missing sections, passed |

**The stage** (engine kind `uniscout`, step plan, `security.uniscout_stage_v1`), one step per tick, deterministic (no AI, no JSON extraction):

1. Mapping: one site map per path in `uniscout.map_paths` on the registered website.
2. Sampling: `uniscout.sample_pages` linked course pages, one of each study level first.
3. Probing: the first `uniscout.probe_pages` captured fresh through the declared view, read with `page_text_v1`, checked for the marker and each expected section (the mapping's `page_view.sections`, else `uniscout.expected_sections`).
4. Passed or failed. A passed profile drafts `sources`, `discovery.include_paths` and a `uniscout` block through `security.uni_adapter_mapping_save_v1` as a draft; qualification and activation stay separate steps. A passed profile of the same mapping within `uniscout.profile_max_age_days` is reused.

**The gate** (`security.uniscout_gate_v1`): with `uniscout.required` = 1 a whole-university fetch does not start until the latest profile passed; a university with an active qualified mapping is held only when `uniscout.required_with_active_mapping` = 1 (default 0). The UniScout stage holds a failed probe where the gate applies; the fetch stage holds a run whose template has a UniScout stage and whose fetch has not started.

**Template** `university.standard` version 3: UniScout first, then the version 2 stages. New runs attach to v3.

**Settings** (Settings › Pipeline settings, section UniScout): `uniscout.map_paths`, `uniscout.sample_pages` (8), `uniscout.probe_pages` (3), `uniscout.required` (1), `uniscout.required_with_active_mapping` (0), `uniscout.profile_max_age_days` (30), `uniscout.shared_page_patterns`, `uniscout.expected_sections`, `uniscout.max_shared_urls` (10).

**Rehearsal** (rolled back, run 48748390807, md5 ec056645): template v3 stages as above; attach version 3; 9 settings; gate over active Australian universities: 42 open, 3 held. The handler also compiles on PostgreSQL 16.

**Live** (merged 20:01): head `20261215110000`; `security.uniscout_stage_v1` md5 e09586d9, `security.uniscout_gate_v1` 1918a471, `security.workflow_stage_v1` 0897d712.

## Status

| PR | Spec | State |
|---|---|---|
| PR 1 proof key | s1897 | Live 19:08 (Pilot #2195) |
| PR 2 English tests gate | s1898 | Live 19:20 (Pilot #2196) |
| PR 3 container proof | s1899 | Live 19:33 (Pilot #2197); switched to container 19:45 (Platform Admin approval 19:47, set by COORD-S1) |
| PR 4 fresh pages read | s1900 | Live 19:47 (Pilot #2198) |
| PR 5 UniScout | s1901 | Live 20:01 (Pilot #2199) |

## Measured effect (20:05)

| Change | Measured |
|---|---|
| PR 1 proof key | Since 19:08: 5,271 proofs; 0 repeat a page within its lifetime; 4,372 (83%) re-prove pages past the 120-minute lifetime on long-waiting jobs. The target (repeats under 10%) now depends on `d74.proof_checkpoint_max_age_minutes`, left with COORD-S1 because proof rows carry live-state reasons. |
| PR 2 English tests gate | Since 19:21: English-test proofs 367 against English 1,110 (about one to one before) |
| PR 3 container proof | Switched 19:45; first 8 minutes: 2 of 20 jobs on container proofs, 18 fall back as designed; 0 differences in 468 live-build comparison rows |

## Next in this lane (approved by name 11 Dec 2026 19:28 AEDT)

The engine role in the v7.2 flow section "Engine role: check the value, ask for proof, track what is missing" (field contracts, proof, relationships, gap requests to UniFinder), built as global capabilities driven by configuration, after PR 1 to PR 5.
