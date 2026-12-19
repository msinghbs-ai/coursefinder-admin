# UI alignment with v7.4.3 and legacy retirement

COORD-S1 · 19 Dec 2026. Sources:
- signed-in Admin v2.17.0 (built-in browser), Pilot main `fa83bff6d`;
- live database: `component_register`, `cron.job`, deployed edge functions.

## 1. UI against the v7.4.3 design

The v7.4.3 flow has one path:

> UniScout → UniFinder (extraction and acceptance) → independent qualification → fenced activation → UniRead → UniAdmit/UniGovern → UniWrite → UniValidate → UniPublish → UniTrace

The Admin menu still follows the older layer model:

| v7.4.3 module | Where it is in the UI today | Misalignment |
|---|---|---|
| UniScout (sources, captures) | Layer 1 Register; Layer 2/3 › Course sources; Evidence | Split over three places; "Layer 1" means national registers only |
| UniFinder (extraction + acceptance rules) | Layer 2/3 › Adapter builder (role 5); visual builder only under Universities › Open; Reader & gate maintenance | No single editor; acceptance rules have no screen (R2, R3) |
| Independent qualification | No screen (R4) | Missing |
| Fenced activation | Reader & gate maintenance (cohort only); scopes have no screen (R5) | Partial |
| UniRead | Platform health / Scheduled jobs | Health front still shows the **retired** "Deterministic fee, intake and deadline reader: 6 of 11 failed" (seen 19 Dec 18:44 AEDT) |
| UniAdmit / UniGovern | Layer 4 Review; Human Edits & Periodic Audit | OK |
| UniWrite / UniValidate | Operations › Data delivery (inside Layer 2/3) | Buried under "Build & enrich" |
| UniPublish | Data delivery counts; search gates have no screen (R8) | Partial |
| UniTrace | Course detail › field outcomes | No per-key trace view |

**Terminology still on screen that v7.4.3 no longer uses.** Counted in `src/` (files containing the term):

| Term | Files | Problem |
|---|---|---|
| "Layer 2/3" | 33 | Layer 3 AI validation was retired 12 Oct 2026 (nav-map note) |
| "Layer 3" | 22 | Same |
| "Enrich" | 27 | Includes "Enrich fields" and "Enrichment plan", the old AI-enrichment model |
| "Adapter" | 34 | v7.4.3 calls it reader configuration (extraction + acceptance rules) |

None of the nine v7.4.3 module names appears in the UI. UniFinder appears in 3 files; the rest in none.

**Proposed menu (UI-V743-Navigation).** Labels only. Every old address redirects (as the nav already does for earlier moves), and generated UI-MAP and help text are updated in the same release.

| Group | Pages (existing screens, renamed or regrouped) |
|---|---|
| Catalogue | Courses · Providers · Provider contacts · Scholarships · Entry requirements · Rankings & statistics · Destination data · Reference data |
| Sources (UniScout) | Registers (was Layer 1) · University pages and captures (Course sources + Evidence) |
| Readers (UniFinder) | Reader workbench (new; absorbs Adapter builder, visual builder, Reader & gate maintenance, Mappings, Reader configs) · Qualification and activation |
| Admission (UniAdmit → UniPublish) | Layer 4 Review · Data delivery · Search publication · Field trace |
| Operations | Platform health (retired checks removed) · Scheduled jobs |
| Platform settings / Administration / Guides | unchanged |

## 2. Legacy inventory (live, 19 Dec)

| Kind | Status | Count | Still present | Past `retire_after` | Action |
|---|---|---|---|---|---|
| Cron jobs | `retiring` | 134 | 134 cron rows (**1 still active:** `provider-fee-ranges-refresh`, replaced by rollup-scheduler, retire_after 1 Dec) | 132 | Switch the active one off; unschedule all 134 by paste file |
| Cron jobs | inactive, not marked retiring/retired | 80 | 80 | — | Classify: retire or document |
| Cron total | | 237 (24 active, 213 inactive) | | | Target: only active jobs and their dispatchers |
| Functions | `retiring` | 46 | 39 exist | 37 | Drop by paste file after a usage check |
| Tables | `retiring` | 9 | 9 exist | 7 | Drop by paste file |
| Settings | `retiring` | 46 | — | 46 | Remove from Settings screens |
| Edge functions | `retiring` | 4 | 4 deployed: `layer1-ca-cna-programs`, `layer1-ca-confederation-programs`, `layer1-ca-loyalist-programs`, `toolset-runner` | 4 | Undeploy |
| Edge functions | not in repo | 1 | `fc-extract-trial-probe` deployed (verify_jwt on) | — | Undeploy (one-off probes are never left deployed) |
| Edge functions | university/country-specific | 32 `layer1-ca-*` in repo | — | — | **Decision:** RULE 0 §7 forbids university/country-specific engine code. Retire or fold into `layer1-declarative-runner` configuration |
| Health checks | stale (#3783 F6) | `fid-det`, `queue-watch`, `aer`, `dispatchers` | shown | — | Remove or mark retired |
| Alert outbox | 254 pending since 16 Dec (#3783 F7) | | | | Fix delivery or switch off |

**Scale of the database surface** (context for the cleanup):
- 4,256 functions in the platform schemas; 71 function families have more than one live version.
- 992 tables; 101 are empty.
- 361 public `admin_*` RPCs; about 257 are referenced by the UI.

## 3. Retirement rules for the waves
- Nothing is dropped by an applied migration. Drops go to the Platform Admin as paste files, after a usage check (Decision 260).
- G3 consumer functions stay (`website-api-v2`, `zoho-api-v2`, `wix-course-api`, `website-course-api`, `zoho-course-api`), even when old.
- Each wave updates the component register, UI-MAP, help text and test register in the same release.
