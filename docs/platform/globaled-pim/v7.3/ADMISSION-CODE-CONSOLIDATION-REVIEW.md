# Data admission code: consolidation review

COORD-S1 · 14 Dec 2026 · written 18:48 AEDT · Platform Admin request 18:46 ("review the Pilot repo and file structure; reduce duplication, cross-reference and code liability").
Reviewed: Pilot `main` `d289a72ed` (git only; no SQL, no live read) and Programme Control's [ADMISSION-SOURCE-MAP.md](ADMISSION-SOURCE-MAP.md) (PC-V73-23).
**Records only. Nothing here approves, starts or changes engine work.** Each Pilot change below needs the Platform Admin's approval by name (Rule 0).

## 1. Summary

1. **The source map is a useful index, not a consolidation.** It points to 25 files. The admission code is wider than that:

   | What | Count |
   |---|---:|
   | Admission-related database functions defined in git | **184** |
   | Times those functions are defined | 223 |
   | Migrations that define them | **70** |
   | Migrations that change a live function by **editing its text in place** (`pg_get_functiondef` → `replace` → `execute`) | **94**, 45 since 1 Dec |
   | Function families with more than one version still defined (for example `_v1` and `_v2`) | 34, of which 11 are admission |

2. **The real problem is that git does not hold the code that runs.**
   - About half the recent engine changes edit the live function body by string replacement.
   - So no file in git shows the current admission code, and the map cannot either. The map says this itself ("not a live definition export").
   - Consolidating the 25 files on their own would tidy history while leaving that gap open.
3. **Do not rewrite or squash the applied migrations.**
   - `supabase/migrations/` (791 files), `migrations-archive/` (1,862), `migration-history/` (1,179) and `held/` (57) are the record of what production applied.
   - Rewriting them breaks that record and the guards built on it (s782 and others).
4. **Consolidate the current definition instead:**
   - one canonical, generated file per admission stage;
   - a drift check against live;
   - a rule that new changes replace whole functions from those files, never edit text in place.
   The repository already has most of the tooling for this (section 4).

## 2. What is scattered, and why it is a liability

| Liability | Evidence (Pilot main) | Effect |
|---|---|---|
| Live-only bodies | 94 text-edit migrations; the 10 Oct baseline (`supabase/live-capture/baseline`) was never folded in ("phase 4" not done) | Reviewers and lanes read old code. Today's ar:21863 question (row numbering) could only be answered by reading migrations in order. The F2 entry-row question earlier could not be answered from git at all |
| One stage spread over many files | Ready-queue tick defined in s1944, corrected in s1945, replaced in s1952 and again in s1954 (branch); `admission_cohort_v1` defined 6 times | Every fix copies or patches the last body; reviewers must replay the chain |
| Per-field writers built separately | Intakes s1730, fees and English s1731 then PRA-A4, links v72, descriptions v72, dates PRA-A7, entry s741 and s1776 | The same steps (take row, judge, record decision, receipt, read back) exist about seven times. A fix to one field does not reach the others (the six-key writer question is one example) |
| Superseded versions kept | 11 admission families with 2 or 3 versions (`d74_fee_proofs`, `d74_year_source`, `fee_readback`, `mdg_fee_scope` and others); 0 functions ever dropped (correct under the no-drop rule, but nothing has been retired by paste file either) | Two live paths for one job; callers can drift onto the old one |
| One 5,806-line worker file | `supabase/functions/coverage-sweep/index.ts` (74 files in the folder) | Reader, proof and orchestration mixed in one file |
| Helpers copied across edge functions | `rpc` in 50 functions, `sha` 37, `sha256Hex` 9, `auth` 12, `fetchT` 8, `authorize` 7 | Security and error handling fixed in one copy only |
| Tests per change, not per stage | 277 admission-related UAT specs; 55 per-change s19xx specs; tests are 3,144 files / 285k lines (code is about 210k) | G4 says a rule with a central guard is not re-asserted per change; admission has no central stage guard yet |
| Catalogue-specific code (outside admission, for the record) | 32 `layer1-ca-*` edge functions, one per Canadian college or province source | Conflicts with Rule 0 item 7 (no university-specific code); belongs in `layer1-declarative-runner` configuration |

Checked and clean: university names and domains in `coverage-sweep` appear only in comments, not as values (Rule 0 item 5).

## 3. Target structure (proposed)

```
supabase/
  migrations/                 unchanged: append-only deploy history
  schema/admission/           NEW: current definitions, one file per stage, generated from live
    MANIFEST.tsv              function, arguments, md5, stage, owner
    10-gap.sql                what is missing (admit_field_candidates and its helpers)
    20-proof.sql              proof claim, prove, ready, key scope, isolation
    30-ready-queue.sql        admit_ready_tick, row take, settlement
    40-writer-core.sql        shared writer steps (after phase 4)
    41-writer-intakes.sql … 46-writer-entry.sql   field rules only
    50-validator.sql
    60-trace.sql              observability, cohort, diagnose
  functions/coverage-sweep/   index.ts split by stage (reader/, proof/, orchestrate/); helpers in _shared/
tests/uat/admission/          one contract spec per stage, replacing the per-change specs
```

**Rules to hold it in place** (each a spec, under G4):
1. A migration that changes an admission function is a full `create or replace` of the body in `schema/admission/`, changed in the same PR. **No in-place text edits.** The md5 pre-check stays.
2. A drift check (scheduled, read-only) compares the live md5 of each manifest function with the file and raises a flag on any difference.
3. A superseded version is marked `retiring` in `pipeline.component_register` in the same change and dropped by paste file after `hygiene.retire_after_days` (existing housekeeping rule).
4. The source map becomes a generated view of `MANIFEST.tsv`, not a hand-kept list.

## 4. Existing tooling to reuse (no new infrastructure)

- **"Database function snapshot" workflow** (`.github/workflows/db-function-snapshot.yml`): reads live definitions by name pattern with `pg_get_functiondef`, writes files and an md5 manifest to a branch. It is read-only, and was used for the 22 website functions on 10 Oct.
- **"Database schema dump"** and **"DB baseline rebuild test"** workflows: rebuild check for phase 4 of production readiness.
- `supabase/live-capture/`: the existing place and format for live-captured definitions.
- **"Migration history sync"** and spec s782: keep history intact.

## 5. Phased plan, with approvals

| Phase | Change | Kind | Approval needed | Risk |
|---|---|---|---|---|
| 0 | Run the existing function snapshot for the admission name set (for example `^(d74_\|admit_\|admission_\|proof_\|pilot_write_validator\|c23_\|bulk_admit\|native_fee_admit\|fee_readback\|fee_identity)`) to a snapshot branch. Read only | Existing read-only workflow; no PR | Platform Admin to say who runs it (S1-Build as sole integrator recommended). It reads production through the management API, so it is not COORD-S1's to run | None to data. Also answers today's ar:21863 and F2 questions from real code |
| 1 | Add `supabase/schema/admission/` from the phase 0 export, the manifest, the drift check and the no-text-edit spec | Generic engine (Pilot PR) | **Named approval**, for example "Engine-AdmissionSourceCanonical" | Low: no function changes; files and guards only |
| 2 | Retire the 11 superseded admission versions once nothing calls them (component register now, paste-file drop after 14 days) | Engine housekeeping | Named approval; drops by paste file only | Low to medium: needs a caller check per function |
| 3 | Split `coverage-sweep/index.ts` by stage; move copied helpers (`rpc`, `sha256Hex`, `auth`) to `_shared/` | Generic engine | Named approval | Medium: edge deploys; byte-for-byte behaviour specs first |
| 4 | One shared writer core with per-field rules (take, judge, decide, record, receipt, read back) | Engine design change | Named approval **and a design note first** | Highest: touches every writer. Only after phases 1 to 3 |
| 5 | Replace per-change admission specs with one stage-contract spec per stage; retire the rest in the retirement log | Tests (G4) | With the phase it belongs to | Low |
| Separate | Fold the 32 `layer1-ca-*` functions into `layer1-declarative-runner` configuration | Layer 1 engine | Its own approval; not P0 | Medium |

## 6. Timing and ownership

- **S1-Build is sole integrator**, so one of these at a time, after s1954 has merged and its signed run is in. Do not interleave with P0 admission fixes.
- **Phase 0 can run now:** it is read-only and helps P0 diagnosis directly.
- **Programme Control:** keep the source map, but mark it "index only". Once phase 1 lands, regenerate it from `MANIFEST.tsv`.
- **COORD-S1:** after each phase, check the drift report and the manifest against live releases, and record the result in the register.

## 7. Decisions for the Platform Admin

1. **Phase 0:** who runs the function snapshot, and when. Recommended: S1-Build, now.
2. **Phase 1 named approval** ("Engine-AdmissionSourceCanonical"). Recommended after s1954's signed run.
3. **The rule "no in-place text edits of live functions" from phase 1 on.** Recommended: yes. It is the main source of code liability.
4. **Phase 4 (shared writer core):** design note first, then a separate decision.

## 8. Reconciliation with PC-V73-25 (added 18:51 AEDT)

Programme Control's audit (#2289) and the Platform Admin's decision for **Engine-AdmissionDecisionConsolidation** ("Approve implementation and governed deployment after parity tests") came in while this review was being written.

**Agreed:**
- Historical migrations stay intact; the change is a forward migration.
- The scope is narrow: one shared exact intake identity match, and "no matching decision" kept distinct from "earlier decision with a null reason".
- The eight decision-matching cases, parity tests, a rolled-back rehearsal, green main and a signed post-merge check.

**Two points to add within that scope (no new authority):**

1. **Take the bodies from live, not from the 25 files.**
   - Programme Control's counts (127 declarations, 5 repeated names) leave out in-place text edits, and its audit says so.
   - Across the whole repository, 94 migrations edit live functions in place.
   - The forward migration should therefore start from the live definition: the md5 pre-check as now, ideally with a phase 0 snapshot. It should write a **full `create or replace`**, not another in-place text edit, so the consolidated match exists in git as readable code.
2. **Record what is retired** in `pipeline.component_register` (`retiring`, `replaced_by`) in the same change. Drop it later by paste file only.

**Overlap to settle before S1-Build branches:**
- S1-Build's proposed **Engine-NoDecisionRequeue** (#2288) changes the same complete-pass branch of `admit_ready_tick_v1`:
  - it records the writer's own return (`NO_WRITER_DECISION`);
  - it keeps the key ready with a back-off.
- PC-V73-25 says "Do not auto-retry".
- Two pull requests on one function at the same time would collide.
- COORD-S1 recommends:
  - **record the writer's return inside the approved consolidation**, because it is the same "absent versus decided" distinction;
  - **decide the back-off requeue separately.**

**Not covered by the approval** (sections 3 to 5 stay separate decisions):
- canonical `schema/admission/` files and the drift check;
- retiring the 11 superseded versions;
- splitting `coverage-sweep/index.ts`;
- one shared writer core;
- test consolidation;
- the `layer1-ca-*` functions.
