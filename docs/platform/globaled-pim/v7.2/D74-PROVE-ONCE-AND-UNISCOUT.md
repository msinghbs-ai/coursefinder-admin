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

**Live** (merged 19:08, deployed): head `20261215070000`; `security.d74_proof_key_v1` md5 1bf1f336; checkpoint f0680d31, ready dc8a33d3, claim 2a15ef85, prover 863d0b1b; none still reads the judgement key; no self-test object left. Repeat share measured at the next check-ins.

## PR 2: other English tests only where the page names one (CF-247 s1898)

Pilot migration `20261215080000`, spec `cf-247-s1898-english-tests-proof-only-named-contract`, Pilot PR #2196. Rehearsal (rolled back) run 48740952056, md5 2262349d: five recent English jobs went from 104 to 15, 47 to 12, 123 to 121, 260 to 2 and 16 to 2 English-test pages; the self-test (an IELTS-only sentence does not match the live patterns, a sentence naming PTE does) passed.

- `security.d74_other_test_mention_rx_v1(provider)`: one alternation of the provider's (else country, else global) English mention patterns of every test other than IELTS: every reader rule key `mention_patterns_<test>` of field english except IELTS's own (today PTE, TOEFL iBT, OET, Cambridge and CELPIP). A test added later as a key is included with no code change.
- `security.d74_proof_kind_pages_v1`: kind `english_tests` proves only the pages whose stored page text matches. An IELTS-only page gets one English proof; a page naming PTE gets both. With no patterns at all, every page is proved as before.
- Measured effect on the last 24 hours: 6,174 of 15,316 English pages kept for the other-test proof (about 60% fewer such proofs); none of the 7 pages with other-test rows is skipped.

## PR 3: the container proof as the single proof (CF-247 s1899)

Planned. Find why one English row differs (database `IELTS_COMPONENT_MINIMUM_UNPROVED`, container null) and make the container proof match the database rule; fix any other non-reason-only difference the same way; re-enable `d74-proof-compare` until `d74.equivalence_min_jobs` (20) jobs per field match with no difference on the current reader build and rules; then set `d74.proof_source = container` with the Platform Admin's reason. If equivalence is not clean, the switch stays `db` and the differences are reported.

## PR 4: runs read their fresh pages (lapse E25, CF-247 s1900)

Planned. The `university.standard` read stage reads the run's own fetched captures with `page_text_v1` and `fields_v1` as soon as the fetch stage ends, binding each to its course by the plan's `course_id`; a capture with no international marker (when the mapping declares one) is recorded `INTL_MARKER_MISSING` on the plan and not presented.

## PR 5: the UniScout stage (CF-247 s1901)

Planned. Stage kind `uniscout`, first in the `university.standard` template; a versioned University Profile (`pipeline.university_profiles`); mapping blocks drafted through `security.uni_adapter_mapping_save_v1`; site maps for `uniscout.map_paths`, a sample of `uniscout.sample_pages` course pages, a three-capture probe; the gate `uniscout.required` (default 1 for new universities, 0 for universities with an active qualified mapping). No AI unless a pinned, qualified model is named in settings; Firecrawl JSON extraction, if used, is a finder only and never feeds admission.

## Status

| PR | Spec | State |
|---|---|---|
| PR 1 proof key | s1897 | Live 19:08 (Pilot #2195) |
| PR 2 English tests gate | s1898 | Rehearsed; Pilot #2196 open |
| PR 3 container proof | s1899 | Not started |
| PR 4 fresh pages read | s1900 | Not started |
| PR 5 UniScout | s1901 | Not started |
