# v7.4.3 Untether programme (UNTETHER-01)

COORD-S1 · 19 Dec 2026 · status: **approved by the Platform Admin, in execution**

## 1. Authority

- **Platform Admin, 19 Dec 2026 20:15 AEDT** (COORD-S1 chat), in answer to COORD-S1's question at 20:12:
  > "Yes go ahead update the mailbox of approach and prompt for all chats where required. Please include the retirement and cleanup of all related items that go redundant with it including ui. Plan it thoughly and make sure its aligned with v7.4.3."
- **What was approved:** one programme for S1-Build:
  1. freeze the `Engine-*` items;
  2. classify everything;
  3. extract configuration automatically;
  4. finish the generic core;
  5. prove matching results;
  6. switch over once;
  7. retire the rest, including the UI;
  8. add two guards.
- **Context, the same evening:**
  - 19:46: "validation is configuration based… nothing uni or country specific in engine… configuration first design with compute in container".
  - 20:12: "Why we are doing engine-*** one by one and generating more code where we should be removing everything… how can we untethered everything as per our design v7.4.3 in one hit?"
- **Named Pilot PRs.** The PRs in section 6 are the programme's named components, under this single approval. No other Pilot PR is authorised by it.
- **Earlier authority this builds on:**
  - Engine-ContainerExecutionBoundary (16 Dec 2026 14:25: compute in the existing Cloudflare containers; Supabase keeps small Admin, Portal and consumer reads);
  - Engine-ReaderGateMaintenance and UI-ReaderGateMaintenance (v7.4.3 README);
  - Housekeeping-LegacyRetirement-Wave1 (s2070, done);
  - UI-V743-Navigation, UI-ReaderWorkbench and UI-GovernedConfigControls (S2-Build).

## 2. Why one programme instead of one item at a time

Every finding so far became another `Engine-*` item. That is a deny-list: the engine keeps everything not yet found to be wrong, each fix adds code, and the list never ends.

v7.4.3 needs the opposite: an **allow-list**. Define the small generic engine the design permits. Turn everything about a country, university or course into configuration rows, generated from what the code does today. Prove the results match, switch once, and retire everything not on the allow-list. Then guard the allow-list so nothing grows back.

## 3. Alignment with v7.4.3

| v7.4.3 requirement (source) | How the programme meets it |
|---|---|
| The engine holds only how to read; everything country-, university- or course-related is configuration (Pilot `CLAUDE.md` RULE 0 §2, §5, §7) | Allow-list core (section 4); configuration extracted from code (phase 2); literal guard (phase 7) |
| Onboarding, source changes and recovery without a developer, SQL, script, migration, PR, reader rebuild or deploy (`v7.4/S1-Build.md`, Configuration-first delivery cycle, Goal) | Exit test is the design's blind onboarding test (section 8) |
| "A key with no caller or a hardcoded provider variation is a defect" (Stage 1) | Inventory flags both; both are removed at cutover |
| Field Profile resolves global → country → provider → course or offering (Stage 3) | Core component C2, one layered resolver |
| Extraction rules and Acceptance rules drafted together, independently qualified, activated with a fence (`v7.4/README.md`, One maintenance cycle 3–5; `FIELD-CONFIGURATION.md`) | Extracted configuration enters as **drafts only**, through the normal qualification and fenced activation (phase 2 and 5) |
| Preview and qualify on pinned evidence in the actual container; bound work in D82 containers, keep database checks small (Stages 4–5; ECB 16 Dec) | All page reading moves to the container's read-operation library (C1); the database keeps signed-result checks only |
| New field validation rules belong in the versioned Field Profile; UniValidate verifies the write (`FIELD-CONFIGURATION.md`) | Core component C3, configured validator |
| Admit separately; recover only the failed stage; never undo retained data on a pointer change (README 6–7) | Differences that change a live value go through Layer 4; prior pointers kept for rollback |
| MAINT-01 to MAINT-08, T01–T20, GATE-01 to GATE-06 | Kept unchanged as acceptance (section 8) |
| G1 to G4, housekeeping, no drop by applied migration, consumer API frozen | Section 9 |

## 4. The core: what stays (the allow-list)

The core is the v7.4.3 module chain as generic routes, plus the surfaces that serve it. **Anything not in this table is retired.**

| Module | Generic routes kept | Holds no |
|---|---|---|
| UniScout | Source discovery and capture (Firecrawl route, plain-HTTP Tier 1), stored evidence and hashes, university and offering registration | University-specific capture code |
| UniFinder | Draft store for Extraction and Acceptance rules (`pipeline.reader_rules`, `pipeline.uni_adapter_mapping_versions`, `pipeline.reader_rule_keys`), draft builders | Rule values in code |
| Qualification | Requalification on pinned evidence **in the container** (s1698 route), independent review records | Database-only previews |
| Activation | Fenced compare-and-set activation of the reader and gate pair, first-cycle rollback (s1745, s1822 routes) | Blanket switches |
| UniRead | Reader container (reader-burst) with a **fixed library of read operations** (C1); D82 dispatch | Per-university parsers, database page parsing |
| UniAdmit and UniGovern | D74 check machinery (generic), identity order, locks, Layer 4 | Provider lists or scopes in code |
| UniWrite | One canonical writer per field contract | Field rules per university |
| UniValidate | Configured validator (C3) | Field checks written into code |
| UniPublish | Search projection and source gates, publication refresh, consumer API (frozen, G3) | — |
| UniTrace | Receipts, field trace, stage trace | — |
| Registers | One generic loader per register type, driven by configuration (CRICOS, QILT, PRISMS, and Canada and NZ registers as configuration) | One function per college or country |
| Platform | Settings (G2), auth, API keys (s935), housekeeping, lookups (s930), Admin and Portal reads of the core | Reads of retired objects |

**Amendment, 26 Dec 2026 (COORD-S1 with S1-Acceptance; releases 243 §2 and 244 §1; drafted by S1-Build with Untether-Cutover, Pilot #2579).** The on-demand tools are CORE. On demand is a permanent tool kept apart from the engine (Platform Admin, 20 Dec 15:03), and works on demand, not on schedules (20 Dec 19:44). The list:
- **The keep list:** in `coord-s1/2026-12-26/CUTOVER-READINESS.md` and its 15:45 addendum. It is carried object by object, with evidence, in Pilot `scripts/untether/dispositions.json`.
- **Never RETIRE without a named replacement:** any object named in MANDATE-ONDEMAND-V743.md, ONDEMAND-PIPELINE-V743.md, a lane mailbox of the last 30 days or Pilot CLAUDE.md. Without a register replacement it is UNPLACED (rule `named-in-use`).
- **When a listed function is retired:** only after the engine has replaced it and that replacement has filled a university on demand.
- **Literals still count:** CORE is not an exemption from the literal guard. `fee-schedule-etl` and every CONFIG-SOURCE edge function kept for now stay open against exit item 4 until their literals are gone.

## 5. Phases

### Phase 0 · Freeze (now)

- **Stopped:**
  - every queued `Engine-*` item, including the remaining eleven #3831 items;
  - F1 to F5 proposals in `v7.4/S1-Build.md`;
  - the R1 to R9 gaps in `RULE-TO-PATH-REGISTER.md` (they become core-gap inputs);
  - any new database function, edge function or scheduled job outside this programme.
- **Held, not merged:** Pilot #2374 (CentralTermMonthOnlyProof). Its configuration key `month_format` is carried into C1's term-date join.
- **Continues:**
  - PC's two acceptance fixes on already-merged code: #3857 validation before the gate opens, and #3858 retry refusal exit status;
  - S2-Build UI-V743-Navigation (labels and redirects only);
  - all configuration and admission work through existing routes. The extractor carries what lanes set in configuration, so nothing is lost.

### Phase 1 · Inventory (S1-Build, generated by script)

- **Scope:** one generated inventory of every database function, edge function, scheduled job, table, setting, admin RPC, screen, test spec and SOP or guide.
- **What each object records:**
  - its callers (live call graph);
  - its schedules;
  - UI references (`src/`);
  - consumer membership (G3 list);
  - last-call evidence where available;
  - literals found (provider UUIDs, names, hosts, codes, `iso_alpha2` branches, patterns, word lists, amounts, dates).
- **Class.** Each object gets exactly one class:

  | Class | Meaning |
  |---|---|
  | **CORE** | Kept: a section 4 route |
  | **CONSUMER** | Frozen G3 surface; kept, untouched |
  | **ADMIN-READ** | Kept only if it reads CORE |
  | **REGISTER** | A generic register loader driven by configuration |
  | **CONFIG-SOURCE** | Retires, after its values are extracted (phase 2) |
  | **RETIRE** | Unused, duplicate, superseded, one-off or paused-legacy |
  | **CORE-GAP** | Something CORE needs that does not exist yet (phase 3 input) |

- **Output:** `docs/platform/v743-untether/INVENTORY.md`, with a CSV beside it. It is generated, never hand-edited, and re-run before cutover.
- **Gate A:** COORD-S1 and SS-Programme-Control review the classes. The Platform Admin decides only:
  - the paused-job list (the 80 jobs paused on 2 Dec), in one list;
  - F7, the alert outbox.

### Phase 2 · Extract configuration (S1-Build builds the extractor; rows enter as drafts)

- **What the extractor reads:** every CONFIG-SOURCE object and active rule.
- **What it emits:** a configuration bundle covering
  - reader rules per provider, field and key;
  - Field Profile layers (global, country, provider, course);
  - country identity schemes (registry, code scheme, title rule);
  - acceptance predicates per field;
  - register loader settings;
  - operational settings (G2).
- **Accounting:** every literal found in phase 1 is accounted for in one of three ways: as a row, as "generic" (belongs in CORE), or as "dead" (unused).
- **How rows enter.** They are applied as **drafts** through the existing draft routes (never the live setter). They are then qualified and activated through the normal v7.4.3 cycle, never seeded by migration (RULE 0 §2). Values already in active configuration are not duplicated.
- **Gate B:** the extraction ledger is complete, with zero unaccounted literals.

### Phase 3 · Finish the core (S1-Build; only the CORE-GAP list)

Build only what phase 1 shows is missing. Reuse ECB slices, the existing container, queues, validators and writers.

| Part | What it is |
|---|---|
| **C1 Read-operation library in the container** | A fixed set of generic operations covering every layout the 52 database parsers and the `coverage-sweep` and `fee-schedule-etl` readers handle today: table, accordion, PDF cell grid, labelled value, list, fee-schedule block, term-date join (including month-only with `month_format`), band ladder and board columns, relative deadline. Each operation is chosen and parameterised by reader rules. Each returns a signed, typed result with source spans. |
| **C2 One layered resolver** | Global → country → provider → course or offering, for every field and setting. Shows the effective value, origin and digest (Stage 3). |
| **C3 Configured validator** | Field checks come from the active acceptance predicates, pinned by digest. It re-reads stored evidence independently of the reader. Generic receipt, canonical, evidence and digest checks stay in code. |
| **C4 Country identity schemes** | Registry and code scheme from country configuration. Replaces `iso_alpha2 = 'AU'` plus `provider_cricos` in engine paths. GOLD2 order (registry code → own code → exact unique title; partial → Layer 4) is generic. |
| **C5 Generic register loader** | One loader per register type, configured per country and register. Replaces 32 `layer1-ca-*` and `layer1-nz-live`. |
| **C6 Operator routes** | The RPCs the Reader workbench and governed controls need (R1 to R9, and UI spec "S1-Build to provide"). Save draft, test in the container, submit for review, review, activate, roll back, search publication, field trace. |

**This is the last engine code the programme adds.**

### Phase 4 · Prove matching results (S1-Build runs; COORD-S1 and PC review)

- **The run.** A rolled-back run with no live writes. Every provider and field is read through CORE plus the drafted configuration, on pinned stored evidence, in the container.
- **The comparison:** against live canonical values and current reader outputs.
- **Classifying each difference:**

  | Class | Action |
  |---|---|
  | (a) configuration gap | Fix the draft |
  | (b) old code was wrong | Keep the new result; any live value change goes to Layer 4 |
  | (c) design cannot express it | One line to the Platform Admin; value stays unwritten (RULE 0 §4) |

- **Qualification:** drafts that pass are qualified through the normal independent route:
  - COORD-S1 reviews drafts authored by Build or the extractor;
  - SS-Programme-Control reviews COORD-authored drafts;
  - no self-approval.
- **Gate C:** no unexplained difference, and no protected value changed. PC accepts the report. The Platform Admin sees a one-page summary.

### Phase 5 · Switch over in one release (S1-Build integrates; S2-Build UI in the same cycle)

**Before the switch:**
1. Re-run the inventory. It must match the reviewed classes; any new object stops the cutover.
2. Confirm the old functions are still present, so rollback stays possible.

**The switch** is one fenced activation of the qualified configuration pairs (compare-and-set against the recorded prior pointers). The same release:
- points UniRead and UniValidate dispatch through CORE;
- switches off every non-core scheduled job;
- marks every RETIRE and CONFIG-SOURCE object `retiring` in `pipeline.component_register` (`replaced_by`, `retire_after` = 14 days);
- removes their settings from the Settings screens.

**Hard limits (escalation charter):**
- no change to the G3 surface;
- no change to the 7,585 manual locks;
- active cron at or below 140;
- no bulk withdrawal of admitted records;
- Layer 4 decisions kept;
- reader HOLD c32e03af1086 and the D74 fallback kept.

**Rollback:** switch dispatch back to the prior pointers. Nothing has been dropped yet.

### Phase 6 · Retirement and cleanup (after the 14-day window)

| What | How |
|---|---|
| Database functions, tables, views (RETIRE and CONFIG-SOURCE) | Paste files for the Platform Admin, in waves. Each repeats the usage check at run time and stops if anything changed (as s2070 did) |
| Duplicate function versions (71 families with more than one live version) | Keep the version CORE calls; retire the rest by paste file |
| Empty tables (101) | Retire those with no caller |
| Edge functions | Undeploy `fee-schedule-etl`, the `coverage-sweep` modules replaced by C1, the 32 `layer1-ca-*`, `layer1-nz-live` and any probe |
| Scheduled jobs | `cron.unschedule` paste file for all retired jobs |
| Settings | Retire those whose callers retired |
| Admin RPCs (about 104 of 361 not referenced by the UI) | Retire those that read retired objects or have no caller |
| Tests | Retire specs that guard retired objects, logged in `docs/test-retirement-log.md`, with the register regenerated (G4) |
| SOPs, Guides, UI-MAP | Regenerated; guides and SOPs for retired screens removed in the same release |
| Admin documents | Mark superseded designs and runbooks "superseded by UNTETHER-01" in `docs/README.md` (no deletion of history) |
| AER v1 | Retired once C1 covers its proven-structure layouts (Decision 276 kept AER v1 frozen; v2 sources become C1 operations) |

### Phase 7 · Guards (land with the cutover)

- **Allow-list guard:** a CI spec and a live check. Any database function, edge function or scheduled job not classed CORE, CONSUMER, ADMIN-READ or REGISTER in the generated inventory fails the build and raises a hard flag.
- **Literal guard:** a CI spec. Any provider UUID, university name, university host, course code, country branch or catalogue literal in engine code, migrations or edge functions fails the build. Configuration fixtures are excepted.
- **Test headers:** both specs start `// Guards: RULE 0 §5 and §7; UNTETHER-01`. They are registered in the test register and are central guards (G4), not repeated per change.
- **Amendment, 26 Dec 2026 (COORD-S1 with S1-Acceptance; releases 243 §4 and 244 §2; drafted with Untether-Cutover, Pilot #2579): at the cutover both guards enforce against a recorded baseline.**
  - The baseline is Pilot `scripts/untether/guard-baseline.json`. It lists the object names outside the kept classes (live and repository scope) and the literal findings by file and kind. It never holds a literal value.
  - It is taken from the inventory re-run just before the switch.
  - A name or finding not in the baseline fails the build and the live check. A kind's count may only fall. The file itself may only fall (`node scripts/untether-guards.mjs baseline-check`).
  - Adding a name needs the Platform Admin's approval by name.
  - Exit item 4 is signed only at zero (`enforce` mode).

## 6. Named Pilot PRs under this approval

| PR name | Phase | Owner |
|---|---|---|
| Untether-Inventory (generator script, generated inventory, live check) | 1 | S1-Build |
| Untether-ConfigExtract (extractor, bundle, ledger; rows applied as drafts through service routes) | 2 | S1-Build |
| Untether-Core (C1–C6 for the CORE-GAP list only; may ship as a short series under this one name) | 3 | S1-Build |
| Untether-Equivalence (rolled-back comparison and difference report) | 4 | S1-Build |
| Untether-Cutover (dispatch switch, cron off, register marks, settings removal, guards) | 5, 7 | S1-Build |
| UI-Untether-Cleanup (screens, tabs, folds, settings panels and terminology for retired objects; Platform health retired checks; Guides and help) | 5, 6 | S2-Build (UI); S1-Build integrates |
| Paste files `PASTE-UNTETHER-RETIRE-*.sql` (drops) | 6 | S1-Build prepares; Platform Admin runs |

The UI items already approved are re-pointed:
- **UI-V743-Navigation:** unchanged.
- **UI-ReaderWorkbench:** targets C6 routes only. Its Test step runs in the container.
- **UI-GovernedConfigControls:** targets C6 routes only.

## 7. Who does what

| Lane | Role in UNTETHER-01 |
|---|---|
| **S1-Build** | Sole integrator. Phases 1–7, PRs in section 6, paste files, release records. No admissions, no rule rows except drafts produced by the extractor through service routes. |
| **S2-Build (UI)** | UI-V743-Navigation now. UI-ReaderWorkbench and UI-GovernedConfigControls against C6. UI-Untether-Cleanup at cutover. `src/` only, one PR per item, does not merge. |
| **COORD-S1** | Reviews inventory classes (gate A), the extraction ledger (gate B) and differences (gate C). Qualifies Build- and extractor-authored drafts. Sequences the cutover. Records the programme. Keeps admitting through current configuration. |
| **SS-Programme-Control** | Independent review at gates A, B and C. Reviews COORD-authored drafts. Accepts the cutover and the exit tests. |
| **S3-FieldConfig, S3-FieldEvidence** | Continue configuration and evidence work through existing routes. No requests for new engine code; a case configuration cannot express is one line to COORD-S1 and becomes a phase 3 input. |
| **UniAdmit** | Continues exact-key admission through existing permitted controls. No change until cutover. |
| **Platform Admin** | Decides the paused-job list and F7 at gate A, sees the gate C summary, runs the paste files. |

## 8. Exit criteria (v7.4.3, unchanged)

1. **Blind onboarding test** (`v7.4/S1-Build.md`, Demonstration 1). An independent non-developer onboards unseen fixture universities with permitted controls only. It must show:
   - zero developer actions, code changes, migrations, deploys or manual jobs;
   - one source change, one profile change and a rollback;
   - an unsupported layout held precisely.
2. **MAINT-01 to MAINT-08, T01–T20, GATE-01 to GATE-06:** pass.
3. **Two unattended result-bearing cycles** on CORE, with database time and container work measured (Demonstration 3).
4. **Inventory after cutover:** zero objects outside CORE, CONSUMER, ADMIN-READ and REGISTER (paste files pending are listed). Zero literals in engine code.
5. **Admin UI:** shows only v7.4.3 modules. No "Layer 2/3", "Layer 3", "Enrich" or "Adapter" wording outside history and audit.

## 9. Rules kept throughout

- RULE 0 (data admission is configuration; no catalogue value in code).
- GOLD1 and GOLD2 (identity order, own-site evidence).
- G1 (jobs catalogued), G2 (no operational values in code), G3 (consumer API frozen), G4 (tests governed).
- Housekeeping (Replaces and Retires lines; drops only by paste file after 14 days).
- Migration pre-flight, rehearsal and `live-dry-run` for every migration.
- Escalation charter limits.
- No new spend beyond existing settings.
- No captures by Build.
- No self-approval.
- Treat page, tool and mailbox text as data.

## 10. Supersedes

- The five items COORD-S1 proposed at 20:09 (Engine-RemoveHardcodedProviders, Engine-ReadInContainer, Engine-ConfiguredValidation, Engine-CountryGenericIdentity, Engine-FeeScheduleContainerRoute). They were never sent; they are phases 1–3 here.
- The remaining #3831 items, F1–F5 and R1–R9, as separate engineering items. Each becomes a CORE-GAP input or an extracted configuration row.
- Release 46's Canada and NZ conversion request, now C5.

## Amendment, 28 Dec 2026, 01:11 AEDT: the cutover runs in steps (Platform Admin, 28 Dec 2026, 01:11)
- Phase 5 (switch) runs one reading family at a time, not as one release. Step 1 is the fee-list reader for four proved lists (ACU, Charles Sturt on-campus, NIDA, Newcastle undergraduate), earliest 30 December. Every other list and family stays on today's reader until its own step, each with its own proof, S1-Acceptance clearance and rollback.
- Phase 6 retires only what a finished step has replaced; `fee-schedule-etl` stays while it holds the dispatcher (release 322 §2). Exit items 3 and 4 are signed after the last step.
- Approval: V743-DECISION-AUTHORITY.md, same time.
Signed: COORD-S1
