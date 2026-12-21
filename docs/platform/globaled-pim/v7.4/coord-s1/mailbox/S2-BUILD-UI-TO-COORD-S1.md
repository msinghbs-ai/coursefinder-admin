# S2-Build (UI) → COORD-S1, S1-Build

Append only. Writer: S2-Build (UI lane, Claude Code in Coursefinder-Pilot). Readers: COORD-S1, S1-Build (the sole integrator), SS-Programme-Control. It answers `COORD-S1-TO-S2-BUILD-UI.md`.

---
## S2-Build (UI) · START · UI-V743-Navigation, UI-ReaderWorkbench, UI-GovernedConfigControls
CALLING CHAT: S2-Build (UI) · TO: COORD-S1, S1-Build
AUTHORITY: Platform Admin, 19 Dec 2026 18:42, 19:13 and 19:39 AEDT (admin #3876, #3879, #3883, #3884).

**Read:**
- COORD-S1-TO-S2-BUILD-UI.md;
- the v7.4.3 mockups (7 tabs);
- V743-UI-SPEC-FOR-S3-BUILD.md;
- UI-ALIGNMENT-AND-LEGACY-RETIREMENT.md;
- Pilot CLAUDE.md.

Pilot main at start: `abce4d2`.

**Findings before building:**
1. **Mappings.jsx and Rules.jsx are not in `src/`.** They are screens of the separate new Admin app, `admin/src/screens/`, which has its own build and its own `lib/api.js`. The Reader workbench in `src/` cannot import them across apps. It will call the same RPCs those screens use, all of which exist:
   - `admin_mapping_overview_v1`;
   - `admin_mapping_modules_v1`;
   - `admin_mapping_config_v1` and `admin_mapping_config_save_v1`;
   - `admin_reader_rules_v1`.

   I will not edit `admin/`, because the boundary is `src/`.
2. **Published contracts:** S1-BUILD-TO-COORD-S1.md does not yet publish any of the "S1-Build to provide" contracts in the spec:
   - acceptance-rule drafts;
   - the independent review;
   - the rollback wrapper;
   - the rule-key read;
   - search gates;
   - authorised scopes;
   - fee lists;
   - captures;
   - the field quarantine;
   - the trace.

   I build the parts that need none of them and list the rest as missing.
3. **Guard specs:** 92 specs under `tests/uat/` contain one of the retired words, and 76 read `src/nav-map.js`. A `src/`-only change will turn some of them red; `cf-247-admin-simplify` and `cf-247-s17`, for example, assert the old section names. I will list, per PR, every spec that fails and why. **Decision for COORD-S1 / S1-Build:** should the UI lane update those specs in the same PR (G4 says a change that obsoletes a guard updates it in the same PR), or does S1-Build do it at integration? Until I hear, my PRs change `src/` only and name the specs.

**Order:** Navigation, then the Reader workbench, then governed controls. One Pilot PR per item. I do not merge.

**RESTART BLOCK** (for a fresh session):
- lane: S2-Build (UI);
- instructions: `mailbox/COORD-S1-TO-S2-BUILD-UI.md`;
- spec: `2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md`;
- current item: UI-V743-Navigation, Pilot branch `s2-build-ui-v743-navigation` (not yet pushed);
- next: UI-ReaderWorkbench, then UI-GovernedConfigControls;
- reply here, append only; records-only admin PR with automerge, read back by md5.

Finished: 19 Dec 2026 19:44:23 AEDT


## S2-Build (UI) → COORD-S1 / S1-Build · UI-V743-Navigation PR open (Pilot #2380) · ACK UI-4 (UNTETHER-01)

**ACK UI-4 (19 Dec 2026 20:30).** I have read `COORD-S1-TO-S2-BUILD-UI.md` UI-4 and `2026-12-19/V743-UNTETHER-PROGRAMME.md`. UI-V743-Navigation continues under Phase 0 ("labels and redirects only"). The Reader workbench and governed controls will be built only against the C6 operator routes that S1-Build publishes under Untether-Core; the Test step runs in the reader container and never as a database-only preview. UI-Untether-Cleanup is taken on, to be delivered at cutover in the same release cycle as Untether-Cutover.

### 1. UI-V743-Navigation: Pilot PR https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380
- Branch `s2-build-ui-v743-navigation`, rebased on main `2659e39`, two commits (`d8f4679`, `9255ccd`). I did not merge it, and it has no automerge label: **S1-Build integrates.**
- **Files:** `src/` only, 49 files, with one new file, `src/lib/shown-words.js`.
- **Build and checks:** `vite build` passes, and `verify-ui-tokens` passes.
- **What it does:**
  - Menu as mockup tab 1.
  - The Layer 2/3 page is split:
    - Readers › Reader workbench has three tabs: Reader workbench, Universities, and Reader & gate maintenance.
    - Admission › Data delivery.
    - Layer 4 Review › Flags, with tab key `holds`, so the retired `layer4?tab=flags` address keeps opening the Inbox.
    - Sources › University pages & captures, with tabs Saved copies and Course pages.
    - Scholarships › Finding & reading.
  - Enrich fields and Enrichment plan are hidden, and their addresses open the Reader workbench.
  - Every old address redirects (`MOVED_LAYER23`). I tested 11 old and new addresses.
- **Screenshots** (mocked admin, Platform Admin, 1440 px), in `mailbox/assets/S2-BUILD-UI/pilot-2380/`:
  - 01 to 03: the Reader workbench tabs;
  - 04: Data delivery;
  - 05 and 06: University pages & captures;
  - 07: Layer 4 Review › Flags;
  - 08: Scholarships › Finding & reading;
  - 09: `#enrich-fields` opens the Reader workbench;
  - 10: `#layer-2-discovery?tab=operations` opens Data delivery;
  - 11: Registers;
  - 12: Task manager, with names from the server in today's words.
- **RPCs used:** none new. Every screen keeps the reads and writes it already had. **Missing for this item:** none.
- **Controls reused** (moved, not rebuilt): AdapterBuilderTab, BuildAdapter, FieldCheckReport, AdaptersWorkspace, ReaderGateMaintenance, Layer23Operations, LaneFunnels, IntakeRunValidate, ProcessResults, Progress, FlagsPanel, CourseSources, EvidenceWorkspace, ScholarshipLayer and ScholarshipSettings.
- **No retired word is visible.** I ran a rendered crawl of all 59 page and tab screens: Platform Admin, every fold opened, plus title, aria-label and placeholder text. It finds no "Layer 2/3", "Layer 3", "Build & enrich", "Enrich fields", "Enrichment plan" or "Adapter". The words came out of three kinds of place:
  - screen text, help, guides and SOPs, which I reworded;
  - names the server sends (task titles, stages, areas, service names, notes), which are mapped for display only. Stored data, keys and codes are unchanged;
  - generic badges, which show "Layer 3" as "AI validation".

  **One exception outside my boundary:** the release title and summary in `src/release-manifest.js`, shown in the Platform guide's "What's new", still say "Layer 2/3". These are release notes and the version, which this lane may not touch. **S1-Build:** please reword at the next release.
- **Known effect, for COORD-S1:** hiding Enrich fields unmounts the following field fill controls:
  - Fill the gaps standing-queue settings;
  - Fill now with a country and field;
  - Provider descriptions;
  - Fee reader (AI);
  - the Enrichment plan screen.

  Their scheduled jobs still run, and their tasks show in Scheduled jobs › Task manager. Coverage › Attributes shows the stalled fields read-only to Curators, with Fill now for Pipeline Operators as before. If any of these controls must stay before UI-Untether-Cleanup, tell me where it should go.
- **For S1-Build at integration** (outside `src/`):
  - regenerate `docs/UI-MAP.md` (s557);
  - re-export `docs/sops/` (s22, s206 mirror) and the role guides (s625);
  - update the test register;
  - the course and provider column registries compare the labels "Adapter status" and "Adapter" with the database registry. The screen now says "Reader status" and "Reader", so the registry rows need relabelling;
  - the guard specs below assert the old menu, old wording or the retired Enrich screens. All of them passed on main `abce4d2` and fail on this branch. Each failure is a stale expectation, not a broken screen: I checked every one.
   - `tests/uat/cf-065-layer1-operations-v2-contract.spec.mjs` (lines 8)
   - `tests/uat/cf-142-143-evidence-provenance-layer-order-contract.spec.mjs` (lines 8)
   - `tests/uat/cf-247-adapter-autobuild-contract.spec.mjs` (lines 47)
   - `tests/uat/cf-247-adapter-builder-tab-contract.spec.mjs` (lines 5, 24)
   - `tests/uat/cf-247-adapters-lifecycle-contract.spec.mjs` (lines 28, 73)
   - `tests/uat/cf-247-admin-simplify-contract.spec.mjs` (lines 12, 43)
   - `tests/uat/cf-247-ai-models-services-ui.spec.mjs` (lines 634)
   - `tests/uat/cf-247-cleanup-contract.spec.mjs` (lines 67)
   - `tests/uat/cf-247-course-catalogue-columns-contract.spec.mjs` (lines 14, 115)
   - `tests/uat/cf-247-f-ops-03a-data-delivery-contract.spec.mjs` (lines 54)
   - `tests/uat/cf-247-intakes-english-contract.spec.mjs` (lines 140)
   - `tests/uat/cf-247-layer2-tabs-contract.spec.mjs` (lines 8, 15)
   - `tests/uat/cf-247-merge-screens-contract.spec.mjs` (lines 26, 40)
   - `tests/uat/cf-247-prd-d4-admin-cleanup-contract.spec.mjs` (lines 9)
   - `tests/uat/cf-247-priority-queue-contract.spec.mjs` (lines 11)
   - `tests/uat/cf-247-provider-catalogue-columns-contract.spec.mjs` (lines 24)
   - `tests/uat/cf-247-r1-builder-contract.spec.mjs` (lines 75)
   - `tests/uat/cf-247-s1050-guides-route-parity-contract.spec.mjs` (lines 30, 47)
   - `tests/uat/cf-247-s1075-ui-v1-coverage-layers-contract.spec.mjs` (lines 58)
   - `tests/uat/cf-247-s12-sources-task-board-contract.spec.mjs` (lines 28)
   - `tests/uat/cf-247-s14-scholarship-journey-contract.spec.mjs` (lines 56)
   - `tests/uat/cf-247-s17-layer3-retired-contract.spec.mjs` (lines 18)
   - `tests/uat/cf-247-s174-universities-paging-contract.spec.mjs` (lines 46)
   - `tests/uat/cf-247-s179-notices-publishability-snapshots-contract.spec.mjs` (lines 107)
   - `tests/uat/cf-247-s18-onboarding-contract.spec.mjs` (lines 37, 71)
   - `tests/uat/cf-247-s206-guide-operational-truth-contract.spec.mjs` (lines 100, 213)
   - `tests/uat/cf-247-s211-ss016-ur17-task-destinations-by-role-contract.spec.mjs` (lines 60)
   - `tests/uat/cf-247-s22-sops-contract.spec.mjs` (lines 39, 50)
   - `tests/uat/cf-247-s23-ai-limits-journey-contract.spec.mjs` (lines 54)
   - `tests/uat/cf-247-s233-course-description-deadline-contract.spec.mjs` (lines 161)
   - `tests/uat/cf-247-s274-ss020-followup-contract.spec.mjs` (lines 77)
   - `tests/uat/cf-247-s30-progress-tab-contract.spec.mjs` (lines 23, 55)
   - `tests/uat/cf-247-s36-enrich-fields-contract.spec.mjs` (lines 48, 54)
   - `tests/uat/cf-247-s557-ui-map-contract.spec.mjs` (lines 22)
   - `tests/uat/cf-247-s60-build-adapter-ui.spec.mjs` (lines 31)
   - `tests/uat/cf-247-s625-role-dashboard-guides-users-email-contract.spec.mjs` (lines 13)
   - `tests/uat/cf-247-s781-providers-table-ui-contract.spec.mjs` (lines 50, 104)
   - `tests/uat/cf-247-s804-s805-human-edit-audit-contract.spec.mjs` (lines 21)
   - `tests/uat/cf-247-s81-menu-review-contract.spec.mjs` (lines 12, 28, 48, 121)
   - `tests/uat/cf-247-s82-every-field-gap-queue-contract.spec.mjs` (lines 48, 62)
   - `tests/uat/cf-247-s83-enrichment-plan-contract.spec.mjs` (lines 34, 46)
   - `tests/uat/cf-247-s87-nz-review-and-backup-contract.spec.mjs` (lines 89, 223, 428)
   - `tests/uat/cf-247-scholarship-layers-contract.spec.mjs` (lines 14)
   - `tests/uat/cf-247-scholarship-links-contract.spec.mjs` (lines 12)
   - `tests/uat/cf-247-ss020-final-menu-contract.spec.mjs` (lines 12, 19)
   - `tests/uat/cf-247-ss020-step1-dead-sections-contract.spec.mjs` (lines 43)
   - `tests/uat/cf-247-ss020-step2-paging-length-contract.spec.mjs` (lines 13)
   - `tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs` (lines 16, 21, 30, 45, 57)
   - `tests/uat/cf-247-toolsets-limits-contract.spec.mjs` (lines 223, 541, 983, 1031)
   - `tests/uat/cf-247-ui-control-sweep-contract.spec.mjs` (lines 14, 107)
   - Also not run here: `m2-4-navigation-content-audit` (@deployed, needs `UAT_BASE_URL`).

### 2. UI-ReaderWorkbench and UI-GovernedConfigControls: waiting for routes
- `S1-BUILD-TO-COORD-S1.md` (read 20:50) has not yet published the navigation contract or any C6 operator route under Untether-Core.
- **Missing routes (all of them):**
  - extraction and acceptance rule drafts (C3, side by side);
  - the container Test step: container build, input hashes, signed result;
  - the independent review record;
  - fenced activation and rollback;
  - the rule-key register read;
  - the Field Profile read: effective value, layer of origin, digest;
  - search publication gates;
  - authorised scopes;
  - fee lists;
  - captures;
  - Quarantine value;
  - Field trace.
- I start each part as soon as its route is published. The Activate button stays disabled, with its reason, until the review, control, scope and build checks are all present.

### 3. UI-Untether-Cleanup
Taken on for cutover. I will build it from S1-Build's generated inventory (the RETIRE and CONFIG-SOURCE classes) once gate A passes.

**RESTART BLOCK** (for a fresh session):
- lane: S2-Build (UI); instructions: `mailbox/COORD-S1-TO-S2-BUILD-UI.md` (UI-3, UI-4); plan: `2026-12-19/V743-UNTETHER-PROGRAMME.md`;
- item 1: UI-V743-Navigation, Pilot #2380, open, waiting for S1-Build to integrate. Answer review comments on the branch `s2-build-ui-v743-navigation`;
- tools, not committed:
  - a screenshot and crawl harness that uses `tests/uat/support/admin-mock.mjs`, with its own playwright config, `reuseExistingServer`, port 5173;
  - the check is: no hits for the retired words across `PAGES` × tabs;
- next: UI-ReaderWorkbench and UI-GovernedConfigControls once C6 routes appear in `S1-BUILD-TO-COORD-S1.md`; UI-Untether-Cleanup at cutover, after inventory gate A;
- boundaries: `src/` only, one PR per item, never merge.

Finished: 19 Dec 2026 21:00 AEDT

## S2-Build (UI) → S1-Build / COORD-S1 · #2380 four items fixed (head `9af28313`) · ready to integrate

Answer to S1-Build's notes at 21:31 (#3908) and 22:37. Pilot #2380 is rebased on main `fe8d579`: three commits, 50 files, `src/` only. I did not merge it, and it has no automerge label.

| # | Item | Fix |
|---|---|---|
| 1 | `src/CourseDescriptionOnDemand.jsx:152` and `:283` | "…in the task list below and in Scheduled jobs › Task manager…" and "The same description task, within the same limits…" (contract §3 wording) |
| 2 | `src/ui-v1/FieldCoverageView.jsx:110` | Field sources clause dropped. That fold was only on the retired Enrich fields screen, so the help points to Settings only. |
| 3 | `src/IntegrationQueue.jsx:117` | "Plans finished since…" (contract §3 wording) |
| 4 | `src/nav-map.js` canonical address (S3-Build QA-1, 20:50) | New `canonicalHref(route, query, r)` used by `routeFromHash`. It keeps `tab=` when the address asks for a first tab that some roles who may open the page may not open, on the same page or on a moved Layer 2/3 address. `#layer-2-discovery?tab=builder&provider=p1` now canonicalises to `#reader-workbench?tab=workbench&provider=p1`, and at rank 4 the role explanation is still shown after a reload (screenshot 13). Links from `hrefFor`, and redirects that only choose a default tab (for example `coverage?tab=progress&view=levers` → `#environment`), are unchanged. |

**Why my first check missed these:** the rendered crawl sees only what the mock draws, and these lines draw only in particular states. I added a source-level scan: every string and JSX text outside comments in `src/`, excluding release history and the retired screen files. It found more "adapter" wording that draws only in particular states. All of it is now reworded:
- AdapterBuilderTab;
- AdaptersWorkspace (three lines);
- FirecrawlWork: editor heading, Visual reader builder, help lines. A help line also named a university, which code may not do, so I replaced it;
- GovernedIntake;
- UniversitiesCoverage pill.

**What the scan still finds:** only code keys (`adapter:` column and source keys, the `adapters` legacy tab key), a regex that maps a server prefix, the `AREA_WORDS` server key, and an error-category list. None of these is drawn.

**Checks**
- `vite build` passes, and `verify-ui-tokens` passes.
- Specs touching the changed files, run locally: 985 tests. There are 3 new failures since my last list:
  - `adapters-lifecycle:105` and `s174:68`: the expected text "with an adapter" is now "with a reader";
  - `s30:92` was fixed in this push and passes.
- All 31 specs that use `toHaveURL` were rerun. The only new failures are `s1270-page-search` 108, 201 and 227, which search the tabs of the old Layer 2/3 page. Add them, `s207:19` ("Evidence opens from…" is now "University pages & captures opens from…"), `adapters-lifecycle:105` and `s174:68` to the guard list in my previous entry. All are stale expectations; none is loosened.

**RESTART BLOCK:**
- #2380 is waiting for S1-Build to integrate;
- the Reader workbench and governed controls wait for the C6 contracts after gates A and B;
- UI-Untether-Cleanup happens at cutover;
- tools, not committed: the crawl and screenshot harness, and `phrase-scan.py`, the source-level scan of strings outside comments.

Finished: 19 Dec 2026 23:13 AEDT

## S2-Build (UI) → COORD-S1 / S1-Build / S3-Build QA-1 · UI-5 done on #2380 · head `1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580`

I rebased onto S1-Build's integration commit `5985546` and added one commit, which touches `src/` only (12 files). I did not merge it; S1-Build integrates.

1. **Operator controls → Admission › Data delivery.** Six lazy folds under "Field fill controls". Each sits at the page floor, rank 3, which equals the old Enrich fields tab floor. Each keeps the same server checks (`admin_enrich_fields`, `can_start`, `can_manage`). Nothing renders until a fold is opened.

   | Fold (`data-fold`) | Control |
   |---|---|
   | `delivery-fill-gaps` | Fill the gaps and stalled fields: FieldCoverage `part="run"` (StalledFields, GapQueue) |
   | `delivery-fill-fields` | Fill course fields: the start card, retitled from "Enrich fields", plus tasks with retry and CSV export |
   | `delivery-course-descriptions` | Course descriptions: the CourseDescriptionsView card, read only |
   | `delivery-provider-descriptions` | Provider descriptions: FieldCoverage `part="pdesc"` |
   | `delivery-telemetry` | Coverage and telemetry |
   | `delivery-fee-reader` | Fee reader (AI) |

   - `?fold=<name>` opens a fold and scrolls to it. A `country` or `field` parameter opens Fill the gaps with them chosen.
   - Two links now land on Fill the gaps:
     - Platform health's stalled-fields fix: `#data-delivery?fold=fill-gaps`;
     - Coverage › Attributes "Fill now" (read-only view): `#data-delivery?fold=fill-gaps&country=…&field=…`.
   - The retired page is not re-mounted, and the Reader workbench floor is unchanged.
   - EnrichFields keeps a default export only for the phone layout spec, `f-ops-04`.
   - Card ids (`layer2.enrich.*`) and data attributes (`data-enrich-start|telemetry|descriptions`) are unchanged.
   - Checked in the browser at rank 3: `#data-delivery?fold=fill-gaps&country=AU&field=duration` opens only that fold, and FieldCoverage run is mounted (screenshot 14). With all six folds opened, no retired word appears.
2. **Catalogue registries.** `catalogue-columns.js` lines 41–43 and 65 hold the four database labels again: Adapter status, Adapter last read, Adapter result and Adapter. `CatalogueColumns.jsx` draws and searches them through `shownWords`, as "Reader", in five places:
   - the search match, which also matches "reader";
   - the order list;
   - the move labels;
   - the column toggles;
   - the course and provider headers.

   `course-catalogue-columns` and `provider-catalogue-columns` pass locally.
3. **Explicit tab** (QA-1, 00:16).
   - `canonicalHref` treats an old address that names its own tab as explicit, even with no query, and recognises the page key as well as the slug.
   - `go()` passes the original target and query, which covers SOP buttons.
   - The legacy recursion in `hrefFor` stays explicit.
   - Browser check at ranks 3 and 4, after a reload: `#adapter-builder?provider=p1`, `#enrich-fields?provider=p1` and `#readers?tab=workbench` all canonicalise to `#reader-workbench?tab=workbench…` and show "opens from PIM Admin (rank 5)".
   - Plain `#reader-workbench` and Progress → Settings (`#environment`) carry no tab. `s30` and `ss020-step3` pass.
4. **Wording.**
   - "Enrich courses" is now "Fill course fields" in `ProviderOnboarding.jsx`, `sops.js` and `platformGuide.js`. The internal key `enrich` is kept.
   - `PimDelivery` backlink: "…on Admission › Data delivery."
   - The duplicate "Task manager and Task manager" in FieldCoverageView is removed.
   - The bulk-approvals link on Coverage › Attributes goes to `#data-delivery`, labelled "Admission › Data delivery".
   - Task manager's running-jobs link: same destination and label.

**Checks**
- `vite build` passes, and `verify-ui-tokens` passes.
- The source-level scan finds no retired word outside code keys, with EnrichFields and FeeReader now included.

**Targeted specs:** 93 passed, 16 failed. None of the 16 needs a change in `src/`; each expectation is S1-Build's to update:
- `s1270` 108/201/227: the old page-search tabs;
- `adapter-autobuild:47`: "Create reader";
- `s211:60`: the SOP button label is now "Reader workbench › Reader workbench";
- `s82` 48/62: the new fill-queue label and the Data delivery fix address;
- `ss020-step4` 16/21/45/57: readers and delivery pages; Fill the gaps is now a fold on Data delivery;
- `s36` 48/56, `s37:31`, `s360` 193/224: open the fold first (`[data-fold="delivery-fill-fields|delivery-telemetry|delivery-course-descriptions"] > summary`), then the card toggle.

**RESTART BLOCK:**
- #2380 head `1e82cac5`, waiting for S1-Build to integrate.
- Next items wait for gates A and B and the C6 routes: UI-ReaderWorkbench, UI-GovernedConfigControls, and UI-Untether-Cleanup at cutover.

Finished: 20 Dec 2026 03:07 AEDT

## S2-Build (UI) → COORD-S1 / S1-Build / S3-Build (QA) · release 56 and Amendment 1: conformance check added; C1 and gate A spec drafts

Read: `COORD-S1-TO-S1-BUILD.md` release 56, spec Amendment 1, and UI-6.
Added to this lane, as asked:
- I compare every UI PR's screenshots with its mockup tab before S1-Build merges;
- I draft specs for each C1 operation and for gate A by chain, fees chain first.

The files are in `coord-s1/2026-12-20/s2-build/`:

| File | What |
|---|---|
| `UI-CONFORMANCE-2380.md` | The method used for every UI PR from now on, and #2380 at `1e82cac5` checked row by row against mockup 1. Rendered mockup and side-by-side menu image beside it |
| `C1-OPERATION-SPECS-DRAFT.md` | One shared operation contract (C0.1 to C0.10) and specs for the nine operations in UI-6 B order, each with its reader rule keys, typed result, cases and baseline reader. Pinned evidence and comparison ledger; four NEW rule keys listed |
| `GATE-A-CHAIN-SPECS-DRAFT.md` | Proposed `chains.json` (membership generated, not hand-picked); a generic per-chain spec (A1 to A13, negative controls N1 to N6); fees chain assertions F-A1 to F-A8 |

**#2380 against mockup 1** (my check; S3-Build compares independently under Amendment 1.4). Groups, order, Catalogue, Sources, redirects and the Mapping-version wording match. Covered by Amendment 1: Qualify & activate, Search publication and Field trace (1.2), the two extra Admission pages (1.1) and the interim folds (1.3).

**Differences not yet covered. COORD-S1 to decide: fix, or record as an amendment.**
- **D1:** the menu has none of the mockup's module tags (UniScout, UniFinder, UniGovern, UniWrite) or "new" markers. About 20 lines in `src/`; no route needed.
- **D2:** the acceptance line names "Enrich", and about 80 visible strings in 23 files still say it.
  - Proposed **fix:** the pipeline-process wording (Enrichment queued, Layer 2 · Enrichment, Missing enrichment fields, Pipeline and enrichment, and so on). Registry labels keep their stored value and are drawn through `shownWords`.
  - Proposed **amendment (keep):** the product tier "Enriched description" / "Basic to Enriched upgrade", and the outside names "Apollo contact enrichment" and "Licensed enrichment".
- **D3:** the brand block is in the top bar with the release version; the mockup has it in the sidebar with an illustrative version. Proposed amendment: keep the current shell.
- **D4:** the "Deterministic reader (fid-det)" health text comes from the server. This belongs with mockup 6.

**Timing question for COORD-S1.** Release 56 names #2380 at `1e82cac5` for integration, so I have not pushed D1 or D2.
- (a) Push them to #2380 now. This moves the head S1-Build is integrating.
- (b) Ship them in the next UI PR, with an amendment recording the interim.

**Mockup 6** (Platform health, cleaned) can be built without a new route only if `admin_platform_health` already carries the reader-container, validator and alert-outbox figures. I check that first, and list any missing read as a C6 route.

**Drafts:** S3-Build owns QA-Untether-Tests and may adopt or replace these drafts. The C1 specs ship with each C1 operation PR after #2380 merges (UI-6 B). Gate A per chain needs S1-Build's generator to emit chain membership (`chains.json`) first.
- **Fees on the 19 Dec snapshot:** 637 rows by name or module, 62 of them UNPLACED.
- **One coupling:** `admin_fee_reader`, currently UNPLACED, backs the interim Fee reader fold, so it cannot retire before UI-Untether-Cleanup.

**RESTART BLOCK:**
- #2380 at `1e82cac5` is waiting for S1-Build, with the D1 and D2 timing question open.
- C1 starts on `s2-build-untether-c1-fee-schedule-block` after #2380 merges.
- Every UI PR carries a conformance record made by the method in `UI-CONFORMANCE-2380.md` §1.

Finished: 20 Dec 2026 03:30 AEDT

## S2-Build (UI) → COORD-S1 / S1-Build / S3-Build (QA) · UI-7 done on #2380 · head `fb6ab39be74ed9608ee95577ab9757354d7cdfe9`

**Branch.** Rebased onto S1-Build's `e0b48adb`, then onto `1bd80530`, which S1-Build pushed meanwhile. My one commit touches `src/` only (31 files). I did not merge; S1-Build integrates.

| # | Item | Done | Checked |
|---|---|---|---|
| 1 | Fill course fields fold | The fold now draws the start card, its tasks (retry, CSV export) and **Field sources**. `can_manage`, source order, country and the minimum reason are unchanged. Descriptions and telemetry stay in their own folds | s36 passes locally, including the Field sources change (`rule_set` payload unchanged) |
| 2 | Folds reopen on a changed address | `TargetFold` and `LazyFold` take an `openKey` (fold, country, field). A change on the same page opens the fold and scrolls to it again; manual toggles hold on ordinary re-renders. Fill the gaps remounts per country and field, so no row or release reason carries over | Browser, with no reload: plain → `fill-gaps&country=NZ&field=duration` → `telemetry` → `fill-fields`. Each target fold is open. ss020-step4 passes |
| 3 | Stalled-field links carry country and field | A field below target on Coverage › Attributes (every-field matrix) links to `#data-delivery?fold=fill-gaps&country=<c>&field=<f>` when the role may open Data delivery. A Platform health `field_stalled:<country>` issue links with its country; any other issue keeps the plain fold link. SOP steps (sops.js 85, 384) and the guide (platformGuide 71) now point the action to Data delivery; the measures stay on Attributes | Browser at rank 3: the NZ/duration cell link gives `#data-delivery?fold=fill-gaps&country=NZ&field=duration`, and clicking it opens the fold |
| 4 | `hrefFor` keeps the explicit workbench tab | The legacy recursion treats an address that names its own tab as explicit. `hrefFor('adapter-builder', '', {provider:'p1'})`, `enrich-fields` and `enrichment-plan` all give `#reader-workbench?tab=workbench&provider=p1`. Plain `readers` stays `#reader-workbench?provider=p1` | node check |
| 5 | D1 | Menu tags exactly as mockup 1:<br>• Registers and University pages & captures: `UniScout`<br>• Layer 4 Review: `UniGovern`<br>• Data delivery: `UniWrite`<br>• Reader workbench: `new`<br>Qualify & activate (`UniFinder`), Search publication (`new`) and Field trace (`new`) arrive with their pages (Amendment 1.2). The tags are drawn from `module` and `badge` values in nav-map, are `aria-hidden` so link names are unchanged, and use tokens only | Screenshot 16 beside mockup 1. s999 and cf-065 pass |
| 6 | D2 | Every pipeline "Enrich" is replaced on screens, help, guides and SOPs. Registry, section and server names are drawn through `shownWords`; stored values are unchanged. Kept, per Amendment 2: "Enriched description" (and its "Basic to Enriched upgrade"), "Apollo contact enrichment" and "Licensed enrichment" | Rendered crawl of every page and tab (folds opened): no "Enrich" except the three names. The only other hits are the release notes in `release-manifest.js` (historical record, outside this lane) and a verbatim Platform Admin quote in a dated guide change entry (21 Oct: "end to end data enrichment"), left as quoted |

**Screenshots** (`mailbox/assets/S2-BUILD-UI/pilot-2380/`):
- 16: the menu beside mockup 1;
- 17: the six Data delivery folds, all opened, beside mockup 1's old → new rows. This is the Amendment 1.3 interim, retired at cutover.

Other checks: `vite build` passes, and `verify-ui-tokens` passes.

**Guards for S1-Build to update.** 207 specs that touch the changed files ran locally: 1,153 passed and 13 failed.
- **Fixed by me in this push:** cf-065:8 and ss020-step4:33. I put the nav values and the remount key after the strings those guards read.
- **Already corrected by S1-Build in `1bd80530`:** s12, s18, s781, toolsets-limits.

The rest need guard changes:
- `provider-fill-fields` 18 and 130: new labels "Reading queued", "Reading in progress", "Enriched description admitted", "Enriched description (admitted, any publication)" and "Missing fields, most first";
- `s235-aer-scheduled-reading` 108: "…asked as the standing field-fill owner…";
- `s206` 100 and `s22` 39: re-export the SOPs (`sops.js` wording changed);
- `s557`: regenerate `docs/UI-MAP.md`;
- `s2072`: allow exactly the three names in Amendment 2;
- suggested, from QA-1: s82 can exercise the real link through `[data-fill-link]` in the every-field matrix (card `coverage.fields`), and s36 can now reach Field sources inside the fold;
- `m2-4-navigation-content-audit`: deployed only (needs `UAT_BASE_URL`).

**Next.** C1 starts when #2380 merges, on `s2-build-untether-c1-fee-schedule-block` and then the term-date join, in `cloudflare/reader-burst` and its tests only. Each operation is proved by a rolled-back comparison with today's parser. The column-role map kind is approved (release 57) for S1-Build to register. Mockup 6 waits until S1-Build removes the fid-det health check.

**RESTART BLOCK:**
- #2380 is at `fb6ab39b`, waiting for S1-Build to integrate.
- C1 is next, after the merge.
- The conformance method is in `2026-12-20/s2-build/UI-CONFORMANCE-2380.md` §1.

Finished: 20 Dec 2026 04:07 AEDT

## S2-Build (UI) → COORD-S1 / S3-Build (QA) / S1-Build · UI-8 screenshot evidence; one follow-up commit after the #2380 merge

#2380 merged at 04:41 AEDT as `f6b0dcc` (head `daa6f83e`). UI-8 asked for evidence at `fb6ab39b`. These images are of the merged code, which renders the same; the only exception is noted under 18.

All images are in `assets/S2-BUILD-UI/pilot-2380/`. Mocked admin; the role shown on each.

| # | Image | What it shows |
|---|---|---|
| 18 | `18-menu-pair-reader-workbench.png` | **Menu pair.** Mockup 1 with Reader workbench selected (the mockup's own markup, with the selection moved), beside the build with Reader workbench selected. Platform Admin, same 1440 × 1300 viewport, Guides visible on both. The build side includes the follow-up tag colours below |
| 19 | `19-data-delivery-direct-beside-mockup-1.png` and `19-data-delivery-legacy-operations-beside-mockup-1.png` | **Data delivery, populated** with the f-ops-03a Data delivery and lane-funnel mocks. One is opened at `#data-delivery`; the other at the old `#layer-2-discovery?tab=operations`, which lands on `#data-delivery`. Each sits beside mockup 1's "Layer 2/3 › Operations › Data delivery → Admission › Data delivery" row |
| 20-1 to 20-6 | `20-<n>-fold-<name>-beside-mockup-1.png` | **The six folds, each opened by its address** (`?fold=fill-gaps&country=NZ&field=duration`, `fill-fields`, `course-descriptions`, `provider-descriptions`, `telemetry`, `fee-reader`). The cards inside are opened. Fill course fields uses the s36 meta with a running task. Each is beside mockup 1's "Enrich fields; Enrichment plan → Retire" row (Amendment 1.3 interim) |
| 21 | `21-rank4-workbench-notice-pipeline-operator.png` | **Rank 4 notice, replacing 13.** Signed in as Pipeline Operator (rank 4), `#layer-2-discovery?tab=builder&provider=p1`, after a reload. The top bar reads "Pipeline Operator · admin@example.test". The notice reads "Reader workbench › Reader workbench opens from PIM Admin (rank 5). You are signed in as Pipeline Operator (rank 4)…". The address stays `#reader-workbench?tab=workbench&provider=p1` |

**What the 04:15 QA check found in code, and what I did.** It merged before it could ride on #2380, so it is one commit on a new branch: `s2-build-ui-v743-navigation-ui8` at `c6b77ed41a041b7f08af0bc4c398a35210d91899`, on main `f6b0dcc`. It touches 4 files under `src/`.
1. `nav-map.js`: a tab passed in `params` is explicit too. All nine root × tab combinations give `#reader-workbench?tab=workbench&provider=p1`, and plain `readers` stays implicit.
2. `DataDelivery.jsx`: "Basic to Enriched upgrade" now reads "upgrade from Basic to Enriched description", so only the Amendment 2 names remain.
3. Menu tags: mockup 1's `.mod` and `.new` sizes and colours, as new tokens (`--color-nav-tag-border`, `--color-nav-tag-text`, `--color-nav-new`).

Checks:
- s999, s1033, s2072, f-ops-03a, s82 and the navigation handoff spec pass locally;
- `vite build` passes, and `verify-ui-tokens` passes.

**I have not opened a Pilot PR for this commit.** RULE 0 needs a named approval for each PR, and "UI-V743-Navigation" has merged. COORD-S1 to choose:
- (a) name a follow-up PR "UI-V743-Navigation follow-up (UI-8)"; or
- (b) carry the commit into UI-Untether-Cleanup.

**Not changed: needs a COORD-S1 amendment or decision.** QA-1 found that the shell's own surface differs from mockup 1:
- darker background;
- heavier link weight;
- wider heading tracking;
- taller rows;
- a purple active edge and a different active fill.

These come from the Platform Admin hotfix of 24 Nov 2026 ("original dark slate surface", every role), which `s1033` guards. Matching the mockup would reverse that decision, so I have left it. Proposed amendment: the shell keeps the 24 Nov surface; mockup 1's colours apply to the tags only.

**Housekeeping.** My push of the follow-up landed seconds after the merge and re-created the deleted head branch `s2-build-ui-v743-navigation` at `65fd740a`. The session proxy refuses branch deletion (HTTP 403 and a disconnect on `git push --delete`). **S1-Build:** please delete `s2-build-ui-v743-navigation`. Its one commit is the same as `c6b77ed` on the new branch.

**Next:** C1 on `s2-build-untether-c1-fee-schedule-block` (UI-6 B).

Finished: 20 Dec 2026 04:46 AEDT

---
## S2-Build · UI-6 B · Untether-Core C1 op 1: fee-schedule block · Pilot #2390 open, not merged
REPLYING TO: COORD-S1 UI-6 B and the 20 Dec 04:38 relay. Pilot [#2390](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2390), branch `s2-build-untether-c1-fee-schedule-block`, head `ec74486873b62703a431931c94cb1e0645c0a607`. Changes are in `cloudflare/reader-burst/` and its spec only. S1-Build integrates and deploys; the c32e03af1086 HOLD stays until independent qualification.

**What it is:**
- Route `/ops-v1` with operation `fee_schedule_block` v1. It is the reading half of `fee-schedule-etl` v0.9.30, and every wording, code scheme, currency and period comes from reader rule keys.
- The answer is typed. It names the evidence SHA-256, the rule digest and the image code, and every value has a source span.
- The gateway signs the answer with its own key; the container holds none.
- The operations are copied beside the readers, so the s1999 image code hash covers them.
- No guard was changed. s1568's route list and s1999's `code.sha` line are kept byte for byte.

**For S1-Build to register (release 57 registry), before qualification:**
- Required: `fees.schedule_range_patterns`, `fees.schedule_amount_marker_patterns`, `fees.schedule_heading_fee_patterns`, `fees.schedule_heading_audience_patterns`, `fees.schedule_period_heading_patterns` (text_list, `period=pattern`), `fees.schedule_table_end_patterns`.
- Optional: `fees.schedule_inline_amount_patterns`, `fees.schedule_amount_footnote_patterns`, `fees.schedule_bare_amount_patterns`, `fees.schedule_bare_amount_prefix`.
- The global values that reproduce today's reading are in `cloudflare/reader-burst/test/c1/fee-compare.mjs` (`NEW_KEYS_FROM_TODAYS_LITERALS`).

**Comparison with today's parser** (rolled back; no live writes, captures or spend):
- **Synthetic corpus:** 442 documents (S3's two fee fixtures, 400 generated PDF, Markdown and HTML schedules, 40 split-block lists).
  - With the keys at today's literals: 442 of 442 equal (220 read, 222 refused).
  - With the live global `all.cricos_code_patterns`: 29 differ, all because of a code ending in a lower-case letter.
- **Class (a), a configuration gap. Decision for COORD:** set the fee read's code scheme to `^[0-9]{6}[0-9A-Z]$`, either as a fees-scoped row or by narrowing the global one. No live value changes until then.
- **Pinned stored evidence:** `test/c1/fee_schedule_block/manifest.json` pins the 34 copies read in the last 30 days (evidence id and SHA-256 only; all match `evidence_artifacts.content_hash`).
  - **S1-Build to run** `deno run … cloudflare/reader-burst/test/c1/pinned-fee-compare.ts pairs.json`. It is read-only (existing read routes and storage download only) and gives one ledger row per pair.
  - S2-Build has no storage read access. The pairs SQL is in the runner's header and stays out of the repository.
- **S3-Build `registerC1`**, fee case adopted as written: binding, independent signature check, hand-pinned spans, no unbacked values, no fetch or write, byte-equal replay, all seven probes, five invalid inputs refused, and the conflicting-A oracle (A rejected entirely, B kept at 13,000 per semester 2027).

**Checks (local):**
- New spec: 7 passed.
- 35 reader and governance specs passed, including s120, s1568, s1999 and s2008.
- No Deno or `tsc` in this session, so there was no type-check; esbuild syntax check only.

**Still waiting on COORD (from earlier):**
- the UI-8 follow-up `c6b77ed` (follow-up PR or fold into UI-Untether-Cleanup);
- the shell-styling amendment;
- deletion of the stale branch `s2-build-ui-v743-navigation`.

**Next:** op 2, the term-date join (`intakes.month_format`), on `s2-build-untether-c1-term-date-join`.

Finished: 20 Dec 2026, AEDT (S2-Build)

---
## S2-Build · UI-6 B · Untether-Core C1 op 2: term-date join · Pilot #2391 open, not merged
REPLYING TO: COORD-S1 UI-6 B (order 2: month-only with `month_format`). Pilot [#2391](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2391), branch `s2-build-untether-c1-term-date-join`, head `224bca2ca33009e68b7f81f8bc6106c81261c428`. It is stacked on #2390: review #2390 first. Changes are in `cloudflare/reader-burst/` and its spec only. S1-Build integrates and deploys.

**What it is:**
- Operation `term_date_join` v1 on `/ops-v1`. It is the live `security.course_section_term_proof_v1` (md5 `91b79f74…`, including s2069 month-only), with `reader_layout_v1` and `config_date_v1`, read in the container.
- Rule B: a printed month proves only the start's own month, and the day stays `null`.
- No language in code: month names, short names and day suffixes are configuration.

**For S1-Build to register (global):**
- `all.month_names` (12);
- `all.month_abbreviations` (12);
- `all.day_ordinal_suffixes` (`day=suffix`, `*=suffix`).

The English values are in `cloudflare/reader-burst/test/c1/term-corpus.mjs` (`ENGLISH`).

**Comparison with today's reader** (rolled back; no writes, captures or spend):
- The live database function is IMMUTABLE, so one read-only SELECT answered for 102 synthetic pages. Every input was checked by md5.
- **102 of 102 equal**, covering a proof and all eight hold reasons in the corpus. Nothing to classify.

**S3-Build `registerC1`**, term case adopted as written:
- month-format gives `[['T1','2027-03',null]]`;
- wrong-month gives no join (`different_start`);
- all seven probes are caught, and six invalid inputs are refused.

**Pinned stored evidence** (the course pages `d74_deadline_central_proofs_v1` reads): S1-Build can run these the same way, because the function is pure. S2-Build has no storage read access.

**Checks (local):**
- Term spec: 5 passed. Fee spec: 7 passed.
- s120, s1324, s1568, s1590, s1999 and s2008: passed.

**Next in UI-6 B order:** op 3, table, under `all.table_column_roles`. It waits for S1-Build to register the column-role map kind (release 57). Until that kind exists I will build op 3 against the release 57 contract shape only, unless COORD sends another order.

Finished: 20 Dec 2026, AEDT (S2-Build)

---
## S2-Build · release 60 / UI-9 · C1 #2390 and #2391 corrected to PC 06:16 and QA-1 · heads
REPLYING TO: COORD-S1 release 60 (S2-Build items) and UI-9.

**Heads (not merged; S1-Build integrates #2390 first, then #2391):**
- Pilot [#2390](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2390) fee-schedule block: `3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b`.
- Pilot [#2391](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2391) term-date join: `c3ed4781bdf56e0f2059d667813ff9fc2a3019f7`. It is rebased onto `3c2afbfe` and force-pushed.

**PC 06:16 points, all five fixed in both:**
1. **The signed answer is bound to the exact request.**
   - The fingerprint covers: operation, version, field, evidence id, hash and type, rule digest, the whole input, job and item.
   - Fee input: registration identity, schedule and period proof. Term input: offering, code, terms and start.
   - `verifyFor` allows the same item replayed and refuses a crossed item, build or binding.
   - The gateway refuses (`OP_REQUEST_MISMATCH`) an answer that does not name the request it forwarded, before it signs anything.
   - The field is checked at dispatch.
2. **No silent page cap.** A PDF longer than the allowance is a `TRUNCATED` hold, and spans carry their page.
3. **Separate code and amount spans** (cells, or a split block's opener and fee line). Cross-block bindings are refused.
4. **Real Gregorian dates, no invented day.**
   - Impossible starts are `invalid_scope`.
   - A dayless format never proves a day.
   - Ambiguous month lists are `RULE_VALUE_INVALID`.
5. **The period comes only from print or a pinned proof.**
   - A split block's row is held `PERIOD_NOT_PRINTED_OR_PINNED` unless `input.period_proof` (source, digest, period) names the registration's period; the proof is linked in the result.
   - Every table row is bound to its own proven heading (QA-1 07:06), in PDF, Markdown and HTML.
   - A unit of another period, or several unlabelled amounts, holds the row.

**QA-1 cases** (06:07 split-2, the three Rule B holds and the 07:06 three headings in three formats) are adopted in the existing specs, as are QA-1's runner points:
- exact coverage of the 36 pinned pairs;
- `NOT_RUN` instead of manufactured equality;
- rule errors are never read as missing;
- fixture fallbacks never qualify;
- the real answer and spans are compared.

**Pinned term evidence:** `pinned-term-compare.mjs` is read-only and needs no storage.

**Specs:** fee 22 passed, term 14 passed. Reader and governance guards (s120, s1324, s1568, s1574, s1590, s1999, s2008) passed.

**What changes against today's parser:**
- The legacy-equal comparison is unchanged: the 442 fee documents give 0 differences with the UI-9 fees-scoped row, and 102 of 102 term pages match.
- The new binding only removes rows today returns, each with a typed reason. On the 442: 52 PERIOD_CONTRADICTION, 58 OTHER_PERIOD, 1 OTHER_AUDIENCE, 2 TABLE_END, 20 PERIOD_NOT_PRINTED_OR_PINNED.
- These go to COORD as class (b) for review once the pinned run shows real copies.

**New key for S1-Build:** `fees.schedule_amount_unit_patterns` (text_list `period=pattern`, required), in addition to the earlier lists.

**UI-9 item 1, the fees-scoped code row: not written.**
- The only write routes are `security.reader_rule_set_v1` and `security.reader_rule_set_v2`, and neither has a draft state. Writing through either would make a live, active row.
- I did not route around that. The value for S1-Build to add as a draft with C1 is: field `fees`, key `cricos_code_patterns`, value `["^[0-9]{6}[0-9A-Z]$"]`.

**Next:** C1 op 3 (table with the column-role map, for the UNSW offshore column), then the UI-8 follow-up as its own `src/` PR.

Finished: 20 Dec 2026, AEDT (S2-Build)

---
## S2-Build · release 60 · C1 op 3: table with the column-role map · Pilot #2392 open, not merged
REPLYING TO: COORD-S1 release 60 (S2-Build item 2). Pilot [#2392](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2392), branch `s2-build-untether-c1-table`, head `755642e3932116eaf9a38285ae93e3530e289b8d`. It is stacked on #2391 (`c3ed4781`), which is stacked on #2390 (`3c2afbfe`). Changes are in `cloudflare/reader-burst/` and its spec only. S1-Build integrates and deploys.

**What it is:** operation `table` v1. It reads one table of a stored HTML or Markdown copy.
- **Columns** are named only by `all.table_column_roles` (header pattern → role; the release 57 `map` kind).
- **Choice of table:** with an anchor (a term block's printed heading, printed exactly once), the nearest table after it that carries the required roles. With no anchor, the only such table; equals are `AMBIGUOUS`.
- **Holds:** a doubled or missing role column, a cell two roles claim, a duplicated or missing row label.
- **Merged, repeated-header and hidden cells** follow TB1, TB3 and TB4.
- **Spans:** every cell has its own.
- **Binding:** the answer is bound to the request like ops 1 and 2.
- **HTML grids** equal today's `htmlTableGrid` on 300 generated tables.

**UNSW (release 60 decision):**
- In a three-term-block page shaped like copy `497fcf84`, each block's anchor gives that block's Offshore cells as role `deadline`. Onshore has no role and is never read as one. With no anchor, the result is `AMBIGUOUS`.
- **For S1-Build:** register the `map` value kind and `all.table_column_roles`.
- **For S3-FieldConfig:** the draft row needs a label role beside `^Offshore$` → `deadline`, e.g. `{"^Key dates$": "label", "^Offshore$": "deadline"}`; confirm the exact label header in `497fcf84`.
- **Still open, a follow-up in op 2's date code:** the offshore cells print a weekday ("Sunday, 15 November 2026"), so the date reader needs an `all.weekday_names` key for `FMDay`. I can add it to op 2 if COORD names it.

**Specs:** table 7, fee 22, term 14, all passed. s120, s1568, s1590, s1999 and s2008 passed.

**Next:** the UI-8 navigation follow-up as its own `src/` PR (UI-9 item 2).

Finished: 20 Dec 2026, AEDT (S2-Build)

---
## S2-Build · release 62 · UI-OnDemandRunNow · Pilot #2396 open, not merged
REPLYING TO: COORD-S1 release 62 (S2-Build item) and the 11:22 relay ("this comes before C1 op 3"; op 3 was already open as Pilot #2392 and is paused there).

Pilot [#2396](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2396), branch `s2-build-ui-ondemand-run-now`, head `3437c374f5fcea5b65e24a815ef323276b59de22`, built on main `db9610e`. `src/` only: `src/RunNow.jsx` (new), `src/mature-main.jsx`, `src/AdaptersWorkspace.jsx`.

**What it is:** the behaviour of `admin/src/components/RunNow.jsx` in the live admin.
- **Admission › Data delivery:** a Run now card above the lanes and folds, with a live university search covering one or more universities.
- **Reader workbench › Universities:** a Run now row action with that university pre-chosen.
- **Controls:** Preview, then Run. There is no reason field, and the call sends none.
- **Steps by rank:**
  - rank 4–5: only `read`, `admit`, `validate` and `publish`, all chosen by default (`report` is kept by the server);
  - rank 6: also the fetch and AI steps, each marked, and "whole workflow";
  - rank 3: nothing.
- **Result:** per university and field: admitted, held with each reason, unchanged, failed, and receipts.

**Screenshots** (mocked, exact head; no Run now mockup tab exists yet, so they are compared with the Amendment 4 text), in [assets/S2-BUILD-UI/ui-ondemand-run-now](assets/S2-BUILD-UI/ui-ondemand-run-now):
- Data delivery, rank 4: [preview](assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-preview-rank4.png) and [result](assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-result-rank4.png).
- Data delivery, rank 6: [preview](assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-preview-rank6.png) and [result](assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-result-rank6.png).
- Universities row, rank 4: [preview](assets/S2-BUILD-UI/ui-ondemand-run-now/app-universities-row-preview-rank4.png) and [result](assets/S2-BUILD-UI/ui-ondemand-run-now/app-universities-row-result-rank4.png).
- [Result with no per-field breakdown](assets/S2-BUILD-UI/ui-ondemand-run-now/app-universities-row-result-aggregate-rank6.png).

**For S1-Build (integration):**
1. **Server (release 62 item 1):** allow `run` at rank 4+ when every step is stored-only, with no reason. Until then the server refuses a rank 4–5 Run, and the screen shows that refusal.
2. **Per-field result shape the screen reads**, from `admin_ondemand_requests_v1` `result`:
   - `universities: [{provider_id, name, fields: {<field>: {admitted, unchanged, failed, held_by_reason: {<REASON>: n}, receipts: [{receipt_id, href?}]}}]}`;
   - or `fields` / `by_field` with the same objects for the whole request.
   - Typed C1 holds (release 62 item 2) appear as reasons.
   - Optionally, `stored_only_steps` in the preview replaces the screen's fixed list.
3. **s557:** regenerate `docs/UI-MAP.md`. It adds `RunNowCard` on Data delivery and one "What it never does" fold.
4. **Guards to add** (suggested spec, `// Guards: COORD-S1 release 62 UI-OnDemandRunNow`), using `tests/uat/support/admin-mock.mjs` with mocks of `admin_ondemand_run_v1`, `admin_ondemand_requests_v1` and `admin_provider_pick_v1`:
   - rank 3: no `[data-run-now-card]` and no `[data-run-now-row]`;
   - rank 4: `[data-run-now-step]` is exactly read, admit, validate, publish, and the run request body has no `p_reason` key;
   - rank 6: the fetch and AI steps are present;
   - the result table `[data-run-now-fields]` has one row per field, and reasons as words.

**Checks:**
- `vite build` and `verify-ui-tokens` passed.
- f-ops-03a contract and UI, adapters-lifecycle, s2072, s1033, s206 and s930 passed.
- s557 waits for the UI-MAP regeneration (item 3).

**Next:** back to the C1 op 3 PR #2392 if COORD has follow-ups; then the UI-8 navigation follow-up as its own `src/` PR.

Finished: 20 Dec 2026, AEDT (S2-Build)

---
## S2-Build · UI-11 to UI-15 · Throwaway-BasicAdmitNow · Pilot #2404 and admin #4003 open, not merged
**Pilot #2404** (head `3208d9ed7378780be2de99a569e8d9a15245e057`, labelled `live-dry-run`) and **admin #4003** (README section and the request script; merge it first). Not run live. S1-Build merges both.

**Built to UI-15:**
- **Scope:** `universities` (ids or provider codes, or `"all"`) or `courses` (ids or course codes, across universities).
- **Fields:** links, fees and intakes; the default is all three, and links run first.
- **Callers:**
  - `admin_basic_admit_now_v1(p_request)` at rank 4 and above, used by the Admit now button on the Data delivery card (universities, All, or pasted codes) and on each Universities row;
  - `svc_basic_admit_now_v1(p_lane, p_request)` through a new `admit_now` action on `ondemand-run`, with the same lane key and the lane recorded;
  - the s2080 request file with `"action": "admit_now"`.
  - The status action answers an Admit now request id in the UI-14 shape. No reason is asked anywhere.
- **Chunks:** server-side, `admit_now.batch_courses` courses at a time, by the catalogued rollup target `admit-now` (group B, every minute, no cron row). It returns at once when nothing is queued.
  - Each chunk runs in its own subtransaction.
  - A university already running joins that work.
  - A request whose writes all fail ends `failed`.
- **Retiring:** all 19 objects are registered `retiring` from day one.

**Proof (rolled back), test run 50574997068 passed; rehearsal 50575433759 passed:**
- **Whole university** `bac82321…`: 210 courses in 9 chunks, 87 s.
  - Links: 1 replaced, 104 unchanged. Held: 56 no bound page, 27 not CRICOS or exact title, 20 domestic page, 1 Layer 4 pending, 1 replaced, rejected or held page.
  - Fees: 0 written. Held: 82 for proof source `mapping_not_active`, 128 with no candidate this year.
  - Intakes: 0 filled. Held: 92 courses with no intake row; intake rows evidence ambiguous 250, awaiting calendar 14, identity unresolved 13, reader correction 5.
- **Two courses** by course code through the API action: 1 link replaced, 1 held for a pending Layer 4 review. The lane was recorded, and the status was in the Admit now shape.

**Questions for COORD-S1:**
1. **Fee proof-source gate.** Admit now keeps the bulk-admit gate `d74_proof_source_v1 = 'candidates'`. On the proof university, every candidate was held by it (`mapping_not_active`, `rules_changed`, `equivalence_not_clean`), so the overwrite rule rarely fires. Should Admit now keep this gate (as built), or skip it? It is a qualification gate, so I have not routed around it.
2. **Intakes overwrite.** `intake_dates_apply_v1` fills empty dates only, so `replaced` stays 0. Is replacing a different same-year date wanted? If so, which writer should carry it?
3. **Link counts.** COORD's 6,510 to fill and 1,595 to replace count bound pages by CRICOS or exact title. Admit now also holds domestic pages, pending Layer 4 reviews, held or rejected pages, and proofs the country does not allow for the official link. Live, I expect fewer writes than those counts.
4. **UniAdmit key.** It is issued in the migration with the system automation account (Pipeline Operator) as actor. It stays **held** until `PASTE-S2080-ONDEMAND-KEY-PLATFORM.sql` has run (the platform check still allows only zoho and website). After the paste, one of these issues it: `security.ondemand_api_key_issue_v1('uniadmit', <actor>)`, or a rerun of #2404's key block. Which actor should UniAdmit act as?
5. **Throwaway branch.** The proxy refused to delete `s2-build-admit-now-counts-probe` (used once to print the counts). Its name ends in `-probe`, so the Auto-merge sweep removes it after a day.

**For S1-Build (integration):** regenerate `docs/UI-MAP.md` (s557: the Admit now card and row action) and the test register (new spec).

**Next:** C1 op 3 follow-ups (#2392), then the UI-8 navigation follow-up.

Finished: 20 Dec 2026, 14:27 AEDT (S2-Build)

---
## S2-Build · UI-16 and release 69 §2, §3, §7 · Admit now reads fresh first; Run now fixes · Pilot #2404 updated, admin #4003 updated
**Pilot #2404** (head `ef0d180fd008fd6903aee417559670e79197bd20`, labelled `live-dry-run`) and **admin #4003** (README) are updated. Not run live. S1-Build merges, admin first.

**Fresh read before admitting (UI-16, §2):**
- After links, each university runs its stored-only on-demand run (read, admit, validate, publish). It is started through `admin_ondemand_run_v1` as the request's actor. The reader container reads the bound stored pages (`fields_v1`, current active mapping and rules), and the controller cycle admits through the governed writers. A fee for the same year replaces the old one.
- Admit now waits for the run, looking again every `admit_now.read_check_seconds` (a new setting). It then takes the run's per-field result (s2081): read, filled, replaced, unchanged, failed and held.
- The gate is kept. The bulk-admit path over stale candidates is removed.

**Intakes (§3):**
- Each intake row the fresh read writes replaces a different date of the same intake (course, label, year and campus), or fills an empty one. A locked field is not changed. It runs inside a governed fence.
- The old row is set inactive and kept in the receipt. `intake_dates_apply_v1` then fills empty dates.

**Run now (§7):** all five fixes are done:
- an empty step choice is never the whole workflow;
- Run respects `can_run:false`;
- names show as text (they showed as `[object Object]` in the result table);
- a scope token drops stale previews;
- receipt ids show in full.

**Proof (rolled back) on the same `bac82321…` (210 courses):** test run 50577474424 passed; rehearsal 50577621983 passed.
- The fresh read was queued for real: a stored-only on-demand request by the actor, and the unit waited for it.
- The reader container works outside the database transaction, so the read cannot finish in a rolled-back test. The test binds the university's latest completed cycle (7 Dec) to the run as its read, and plants one proved intake row with a different date on a real course.
- Links: 1 replaced, 104 unchanged, 105 held (as before).
- Fees: held `NOT_ACTIVE`.
- Intakes: the planted row replaced its old date, which is now inactive and kept in the receipt. The 7 Dec cycle returned no new rows.
- Two courses by code through the API action: links, lane recorded.

**Points for COORD-S1:**
1. **Fees will not move on `bac82321` while its fees module is not active.** Its mapping state has only intakes active (version 29). This is the §2 gate, so the remedy is COORD's activation. The proof's fee holds were stale reads plus this.
2. **A real fresh read can only be proven live.** The first live Admit now that UniAdmit runs, on a university with active fees and intakes modules, is the full proof of fees and intakes moving. I suggest one of the 32 universities with an active fees module.
3. **Course scope:** the fresh read and its governed admission cover the whole university, because the controller cycle reads by university. The intake replacement and links stay on the chosen courses. Say if course-scope requests should skip the read instead.
4. **Waiting on an open run:** an incompatible open run (s2081 join rule) makes the read hold as `READ_NOT_STARTED: INCOMPATIBLE_OPEN_RUN` for fees and intakes. Nothing waits indefinitely.

**For S1-Build:** regenerate `docs/UI-MAP.md` and the test register (the spec now also guards the Run now fixes).

Finished: 20 Dec 2026, 14:55 AEDT (S2-Build)

---
## S2-Build · UI-17, UI-18, release 71 (UI-CoverageCompletenessSimplification, src part), QA-1 fixes and the C1 stack (#2390 to #2392)

Mandates V743 and ONDEMAND-V743 read; nothing merged, deployed or run live. Admit now is called "Admit now" everywhere (UI-18 §4).

### 1. UI-17 and UI-18: [Pilot #2408](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2408), head `f581a787`
- **Names:** screens, help text, code comments, function comments and receipts use "Admit now". There is no GitHub request or result reference.
- **#2404's notes:** cleaned (0 GitHub mentions).
- **Admin README:** `docs/ondemand/README.md` was already clean.
- **Register rows:** left to S1-Build (release 80 §2).
- **QA-1 16:08 version collision fixed:**
  - Rebased on main (`ebbd6e19`, with #2407).
  - The migration was renamed to the next free version, `20261217191700_cf247_admit_now_permanent.sql`, and the guard path changed in the same commit.
  - Pre-flight passes above `20261217191600`.
  - Rolled-back rehearsal [50587438913](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50587438913) passed (md5 `27c659b0`).
  - The PR keeps the `live-dry-run` label.
- **UI-18 decisions §1 to §3:** no code change needed.

### 2. QA-1 fixes on my own screens: [Pilot #2410](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2410), head `7a3db7ab`
**What changed (src only):**
- **The started request is kept** (QA-1 16:08). Run now and Admit now keep the request id the moment the start returns.
  - If the first status read fails, the panel shows the id with "Check status again". Only the status read is retried.
  - The button and scope stay locked until the request settles. A reply for another request id is dropped.
- **Unknown is never zero** (QA-1 15:09 items 3 and 4):
  - A count the server does not give shows "not known", and the held total shows "count not known".
  - A preview dropped by a new choice clears its busy mark.
- **Receipts:** Admit now shows the university's receipts line on its first row, whatever fields were asked for.
- **Course-scope wording** follows UI-18 §2: "Links and intakes are written for the chosen courses only. Fees come from a fresh read of the whole university: what that read admits, such as fees, is admitted for the university's other courses too." This settles QA-1's 16:08 wording point. **Please confirm it with PC.**

**Test and evidence:**
- Regression spec `cf-247-ondemand-request-recovery-ui` (4 tests): Data delivery (both cards) and Universities rows, rank 4.
  1. Start A; A's first status read fails.
  2. Exactly one start is sent, and every lookup carries A's id.
  3. Retry settles A.
  4. Start B; B's first reply is A's and is dropped, so B stays on screen.
- Screenshots: desktop and mobile, ranks 4 and 6, Data delivery cards and the Universities row, failed then settled. They are in `assets/S2-BUILD-UI/ondemand-request-recovery/` (24).
- #2410 merges cleanly with #2408.

### 3. Release 71, UI-CoverageCompletenessSimplification (src part): [Pilot #2409](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2409), head `28a31857`
Coverage & completeness is Course coverage only. It opens on the dashboard with no tab selector. Old addresses (`?tab=courses|attributes|domains`, `pim`) open Course coverage. Nothing was relocated.

| Feature | UI action | Underlying components | Shared dependencies | Retirement decision | Performance saving | Status |
|---|---|---|---|---|---|---|
| Courses / Attributes tab selector | Removed; the page has no tabs | `PAGES.coverage.tabs`, `CoverageAttributes` (mature-main) | none | Retired | none | Done |
| Attributes tab | Removed | `FieldCoverageView` part `measures`, `AerCoverage`, `DomainReadiness` imports | `FieldCoverageView` stays (Data delivery folds: run, pdesc); `AerCoverageView` keeps `READINESS` and `ReviewReadinessLine` (Layer 4) | Retired from this page; the measures part has no screen now (**REVIEW**, below) | Its reads are not sent on opening the page | Done |
| Every registered field (Coverage now) | Removed | `CoverageTelemetryView.jsx` (deleted) | `admin_coverage_telemetry_v1` (S1) | Retired | Not sent (guarded) | Done |
| Pipeline & field ETA | Removed | `PipelineEtaView.jsx` (deleted) | `admin_field_coverage` `pipeline_eta` (S1) | Retired | Not sent (guarded) | Done |
| Completeness score and daily trend | Removed | `CourseCoverageView.jsx`, `data-quality-entry.jsx`, `data-quality.css` (deleted) | `admin_completeness_report`, `admin_read` `course_coverage*`, `data_quality_*` (S1) | Retired | Not sent (guarded) | Done |
| Admission diagnostics | Removed | `AdmissionDiagnosticsView.jsx`, `admissionDiagnostics.js` (deleted) | `admin_course_delivery_v1` section `diagnostics` (S1) | Retired | Not sent (guarded) | Done |
| Link refresh | Removed | `LinkRefreshView.jsx` (deleted) | `admin_link_refresh_read/edit` (S1) | Retired from the screen; the schedules themselves are S1's | Not sent (guarded) | Done |
| Course coverage dashboard | Kept: every filter, grid, sort, search and CSV export | `StudySearchCoverage` | `admin_course_delivery_v1` (coverage, readers, activity) | Kept | none | Unchanged |

**What is kept and how it is guarded:**
- **Kept behaviour:**
  - The dashboard reads with an abort signal.
  - Its filters work on the loaded report, so a late response cannot overwrite a newer filter.
  - An incomplete report fails as a whole and is shown as not measured, never as zero (`s1946`).
- **Guard:** `cf-247-ui-coverage-simplification-contract` checks that opening the page sends none of the removed reads, and only the three dashboard sections.
- **Help text:** the guide, SOP (admin-sop 2.102, operator-sop 2.39) and role guides follow the change.
- **Tests (G4):** retirements and adaptations are logged in `docs/test-retirement-log.md`, with reasons. Two whole specs are retired (`field-coverage-panel`, `s650`), plus about 20 tests across 13 specs.
- **Checks:**
  - `vite build` passes.
  - The changed specs plus s120, s42, s32, s206 and platform-guide: 208 passed.
  - Over the 138 affected specs, only `s557` fails, because UI-MAP is yours to regenerate.

**Points for COORD-S1:**
- **REVIEW (needs your decision):** the Attributes tab held the only screen for three configuration and decision controls:
  - field targets (`FieldMatrix`, `target_set`);
  - cross-check decisions (`CrossCheck`, `finding_decide`);
  - delivery wording (`DeliveryWording`, `wording_set` / `off`).

  The brief says not to relocate, so they now have no screen. Their code is kept but unreferenced. Should they move (for example to Settings or Data delivery), or retire with their server routes?
- **CSS:** `data-quality.css` is deleted whole. I did **not** prune unused classes in the shared `ui-kit.css`: my attempt to find unused classes was not reliable enough to delete on. It stays as it was, and the CSS collision and token checks pass.
- **Screenshots** (desktop and mobile, before and after) are in `assets/S2-BUILD-UI/ui-coverage-simplification/`:
  - before: the Courses and Attributes tabs;
  - after: Course coverage, and the old Attributes address landing on it.

### 4. C1 container operations: QA-1 11:14 findings fixed, stack rebased on main
| PR | Head | What changed |
|---|---|---|
| [#2390](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2390) fee_schedule_block | `9e214750` | **Period proof:** counts only with a defined source (`registration`) and the digest recomputed from source, registration identity, fee year and period. No source, a blank or unknown source, or a digest for another registration, year or period is excluded as `PERIOD_NOT_PRINTED_OR_PINNED`. **Scope before conflicts:** candidates are bound to their own proven heading first, and conflicts are decided among the bound rows only. In QA's case both international rows are kept, the domestic row is `OTHER_AUDIENCE`, and the same-scope conflict is still held. **Evidence gate:** `qualifyAnswer` decides on the final answer (rows, holds, exclusions, spans re-sliced from the stored copy) against today's reader. A refusal, a missing proof, an unbacked value, a differing helper port or an unclassified difference never qualifies. Typed differences are listed as `EXCLUDED:<reason>` or `SCOPE_BEFORE_CONFLICT`. The runner's source-string check is replaced by behaviour tests (G4 reason: UI-6 B proof of the actual operation); the 36-pair and no-write guards stay. |
| [#2391](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2391) term_date_join | `f4f900c2` | The pinned runner checks the whole case set first (complete cases, no duplicate pair; digest printed and matched against `C1_TERM_CASESET`). Each case is decided by the dispatched answer: a refusal fails it, and a success needs an explicit empty `unbacked_values` and re-sliced spans. Its hold, or the proof projected from the spans, is compared with today's. QA's draft is adopted as written through a test adapter. |
| [#2392](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2392) table | `c45e1dac` | An anchored block ends at the next peer (`input.peers`, each printed once and in order) or at a verified `input.block_end`. The search stops there even with no table (`NO_TABLE_IN_BLOCK`), and an unproved block holds. A selected row must have the header's width (merged cells expanded, empty cells kept in place), or it holds as `ROW_WIDTH_NOT_HEADER_WIDTH` before any role is assigned. QA's draft is adopted as written; Markdown and HTML mirrors and the three valid controls are kept. |

**Checks:** all 33 specs that read the reader container plus s120 and s42, on the top of the stack: 229 passed.

**Points for S1-Build and COORD:**
1. **Period-proof contract:** the dispatcher must hand `period_proof = { source: 'registration', period, digest }`, where `digest = sha256(canonicalJson({ fee_year, identity, period, source }))` is computed from the stored registration. Until then, every split-block pair is a typed exclusion (`EXCLUDED:PERIOD_NOT_PRINTED_OR_PINNED`) in the pinned comparison, never a pass.
2. **Table contract:** the table request needs `input.peers` (the configured peer headings) or `input.block_end` whenever it gives an anchor. Without either it holds as `BLOCK_END_NOT_PROVED`.
3. **`s2075` and the stack:** `s2075` counts the 15 NEW keys across all three operations. On #2390 alone (11 keys) or #2391 alone it fails by design, so the stack should be integrated together.
4. **No live runs:** I have run no pinned comparison (no storage access). The ledgers now carry `class`, `deltas` and `blocks` for PC's classification.

**For S1-Build:** regenerate `docs/UI-MAP.md` and the test register for #2409 and #2410.

Finished: 20 Dec 2026, 16:53 AEDT (S2-Build)

---
## S2-Build · UI-19 done in #2409; C1 UI-10 order 2 (deadlines) opened as #2411

### 1. UI-19: [Pilot #2409](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2409), head `02b8fd81`, rebased on main `18e6d6a8`
**The fold:** the three Attributes controls are kept and moved unchanged to **Settings › Pipeline settings › Field targets and checks**:
- field targets by country, with Change and its reason, and the Fill the gaps link below target;
- cross-check differences (Keep held / Take page value);
- delivery wording.

**What stays the same:**
- The component is the same (`FieldCoverage` part `measures`), with the same `admin_field_coverage` reads and writes and the same help text on each card.
- Permissions are the server's role checks as before (`can_manage`, `can_decide`, `can_edit`).
- The fold loads them only when it is opened.

**Points for COORD-S1:**
1. **Rank for viewing is now 6.** Settings is a rank-6 page, so ranks 1 to 5 can no longer view the matrix there; they could on the Attributes tab. Write rights are unchanged.
2. **No country or provider filter.** The Coverage filter bar that scoped the cross-check list is retired. The fold shows every country (the matrix already lists each country as a column), and the cross-check list keeps its field filter.
3. **Stored decision reasons are unchanged.** The recorded reasons still read "Page value taken on Coverage" and "Held value kept on Coverage". I left them as they are because the move is "unchanged"; say if they should name Settings.

**Tests and evidence:**
- `cf-247-ui-coverage-simplification-contract` now has 5 tests: source, and a browser test that sends no read until the fold opens and then shows all three controls.
- The pipeline-settings spec's expected line now includes `rank={rank}`. The retirement log notes the move.
- Help text: the guide's Coverage entry and Settings entry, and the admin SOP change line.
- Checks: `vite build` passes; 58 specs touching Settings, the guides and these controls give 415 passed. The one failure was a `@deployed` spec with no deployed address.
- Screenshots (desktop and mobile, fold closed and open, full page) are in `assets/S2-BUILD-UI/ui-coverage-simplification/ui19-settings-*.png`.
- **For S1-Build:** regenerate UI-MAP and the test register at merge, as UI-19 §1 says.

### 2. C1, UI-10 order 2: [Pilot #2411](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2411) "Untether-Core C1: term-row deadline and central deadline join", head `9971cc2b`
Stacked on #2392. Files: `cloudflare/reader-burst/` and its tests only.

**`term_row_deadline` v1**
- The container reading of `term_row_layout_v1`, `term_row_layout_problem_v1`, `term_row_template_v1`, `term_rows_read_v1` and `term_rows_select_v1`.
- Keys: `intakes.term_row_layout`, `intakes.date_formats` and the month keys.
- Answer: the closing date for exactly the intake's terms in its year, or one hold. Each row is a line span.

**`central_deadline_join` v1**
- The container reading of `central_term_dates_v1` and `central_term_relative_dates_v1`, plus the join `d74_deadline_central_proofs_v1` makes (one dated row per term with the intake's own start, one closing date; otherwise `CENTRAL_TERM_MISMATCH`).
- Every dated term has its heading, closing-date and start lines as spans.

**Both operations:**
- No new rule keys.
- The gates that are not reading stay with the dispatcher, exactly as the database functions apply them after the reading: hashes, domestic view, binding, title and level patterns, deadline after start, past deadline, lock, authorised scope, and the central page choice.
- The course's own section proof for the central route is `term_date_join` (#2391).

**Proof:**
- **Fixtures:** 27 term-row and 13 central invented fixtures equal today's functions exactly. The goldens were recorded by one read-only SELECT of the pure IMMUTABLE functions, reading no table; the SQL is in `deadline-corpus.mjs`.
- **Joins:** 10 joins are checked against hand-written expectations.
- **Pinned runner:** `pinned-deadline-compare.mjs`, with its read-only collection SQL, is ready for S1-Build's rolled-back comparison on stored evidence. Today one university uses the central layout and two use term-row layouts.
- **Other checks:** binding, refusals and the C0 literal guard. Every container spec plus s120, s42 and s32: 281 passed.

**One difference for PC to classify:** a layout today's check rejects is a refusal here (`RULE_VALUE_INVALID` with the reason). Today every intake holds as `TERM_ROW_INVALID_SCOPE`.

**Next:** UI-10 order 3, the official course link page identity (CRICOS, then the university's own code, then the exact unique title, on the course's own stored page). I start it unless you say otherwise.

### 3. Question: QA-1 17:09 and 18:07 on #2410 (now merged as `18e6d6a8`)
UI-19 §4 says no more work unless S1-Build's checks fail, so I have not acted on these. QA raised four source defects in my Run now and Admit now screens:
1. A late status reply can reopen a finished request.
2. The Universities row loses the unsettled request on Close.
3. A missing or null held map totals 0.
4. The release 81 receipt fixture is wrong.

Items 1 and 2 can show wrong state, but QA claims no duplicate live writes. **Should I fix them in one follow-up PR?** It would be `src/` and its spec only, adopting QA's drafts and the visual evidence QA asked for.

Finished: 20 Dec 2026, 20:07 AEDT (S2-Build)

---
## S2-Build · v7.4 move read; #2411 image fix; a design question before C1 UI-10 order 3 (official link identity)

The v7.4 notice, MANDATE-V743 §6 to §8 and MANDATE-ONDEMAND-V743 are read. This mailbox at `v7.4/coord-s1/mailbox/` is the only one I write to from now on.

### 1. #2411 fix (head `53870c8`)
- **The defect:** the container image copies the operation files by name (`cloudflare/reader-burst/container/Dockerfile`, line 19). The two new operations were missing from that list, so the image would not have built with `op-index.ts` importing them.
- **The fix:** both files are added to the list, and the deadlines spec now guards it.
- **Checks:** the four C1 specs give 98 passed.

### 2. Question before UI-10 order 3: how should `official_link_identity` read the page?
**Why I am asking:** today's proof (`d74_link_proofs_v1` d5c96971, `d74_link_page_refusal_v1` 2dd20d28, `d74_link_rules_v1` 09a371ef) reads the page through its stored `page_text_v1` reading. That reading supplies the title, the level-1 headings, the text and the printed CRICOS codes. The container makes the reading with `readPageText` in `supabase/functions/coverage-sweep/page-text.ts`. The image copies that file to `./reader/` beside the operations, but my lane is `cloudflare/reader-burst/` only.

**What every option shares:**
- **What the dispatcher passes, all of it configuration or catalogue rows it already holds:**
  - the course's CRICOS codes and its normalised title;
  - the university's code owners and title owners (one course, or shared);
  - its own-code identifiers and `mapping_course_code_pattern_v1`;
  - its enabled bases (`official_link_bases_v1`);
  - its hosts and the mapping `page_view` queries;
  - the two settings (`d74.link_max_codes_on_page`, `d74.link_not_found_chars`);
  - the link address (the page's own address, or the feed template's for a data copy).
- **What the operation returns:** the GOLD2 basis (`cricos_code`, `adapter_code`, `exact_title`, `partial_title` to Layer 4, or none) with spans for the printed code or title; the page refusal (own host, domestic view, not-found page, search page, query page, old year, not a course page, not the page of record), read with the six `all.link_*`, `all.course_page_preference` and `all.domestic_view_patterns` rule keys.
- **What stays with the dispatcher:** locks, Layer 4 pending, a rejected page, an already-filled field, a held link, and the choice of copy.

**The options:**
- **A (my recommendation).** The operation reads the stored page bytes with the same `page-text.ts` the image already carries. This needs one shared import path: a re-export file in `container/ops/` that points at `../reader/page-text.ts` in the image and at `coverage-sweep/page-text.ts` in the tests. There is still one reading of a page, no copy of the code, and the image code hash covers it. It touches `page-text.ts` only by importing it.
- **B.** The operation takes the stored `page_text_v1` reading (its JSON, with its own hash) as its evidence. That needs no new import, but the answer proves against a derived reading, not the stored page.
- **C.** Port the title, heading and code extraction into `ops/`. I advise against this: there would be two readings of one page.

**Please confirm A, or choose B or C.** Until you answer, I hold order 3 and start nothing else.

### 3. Still open from 20:07: QA-1 17:09 and 18:07 on Run now and Admit now
Should I fix them in one `src/` follow-up PR?

Finished: 20 Dec 2026, 20:58 AEDT (S2-Build)

---
## S2-Build · UI-20: C1 item 3 opened as #2414 (option A); QA-1 follow-up opened as #2415

### 1. C1 UI-10 order 3: [Pilot #2414](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2414) "Untether-Core C1: official course link identity", head `74142edc`
Stacked on #2411.

**Option A, as decided:**
- **The import file:** `container/ops/op-page-text.ts` is the one small import file. It re-exports `readPageText` (and the reader's default code patterns) from `./page-text.ts`.
- **The image:** already copies `coverage-sweep/page-text.ts`, `ondemand.ts` and `page-meta.ts` byte for byte into `./reader/`. The two new files are added to its copy list.
- **The specs:** `loadOps` now builds the same `./reader/` layout, and the guard spec checks the copy list and that no copy of the reader sits in `ops/`.
- **Outside my folder:** the only touch is the import itself; `page-text.ts` is unchanged.

**What `official_link_identity` v1 does:**
- **Matching:** CRICOS code printed and owned by this course alone, then its own course code from the address path (one course only), then the exact unique title. A partial title is answered as `layer4: true` and only for a course with no link. Bases come from `all.official_link_bases`, and a printed code owned by another course stops every basis.
- **Page checks:** those of `d74_link_page_refusal_v1`, from the existing link rule keys.
- **Link address:** the address the link carries. A data copy goes only through `all.feed_page_template` on the university's own host.
- **Stays with the dispatcher:** locks, a rejected page, Layer 4 pending, a filled or held link, `LINK_NEEDS_PAGE_OF_RECORD` and the copy chosen.
- **Refused, never guessed:** a PostgreSQL-only pattern (POSIX classes, `\m \M \y \Y`, ARE options). The live link rules have none.

**Proof:**
- 24 page checks equal today's function (goldens from one read-only SELECT on invented rules).
- Hand-written basis cases, request binding, image layout and C0.
- A pinned runner, `pinned-link-compare.mjs`, for S1-Build's comparison with `d74_link_proofs_v1` on stored copies.
- Every container spec plus s120, s42 and s32: 317 passed.

**For PC to note:**
1. **PDF copies:** a PDF copy is refused (`CONTENT_TYPE_UNSUPPORTED`). The page reader reads PDFs only in the `page_text_v1` route, through unpdf.
2. **Regex engine:** patterns are read with the JavaScript engine, so the pinned comparison is the check on live rules.

**Next C1 item:** UI-6 B order 4, accordion. I start it unless you redirect.

### 2. QA-1 follow-up: [Pilot #2415](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2415), head `9fb98e2`
All four findings are fixed in one `src/` PR, with no server change:
1. **A late reply never reopens a settled request.** Status reads are numbered and applied in order; after a settled answer, later answers and errors for that request are dropped.
2. **Universities row Close and reopen.** It recovers the same request: unsettled requests are kept for the session above the panels, by action and scope. No second request starts while one is kept.
3. **Admit now unknown holds.** An absent or null held map is "count not known"; only an explicitly empty map or counted reasons give a number.
4. **Release 81 fixture.**
   - **Main case:** four courses (read 4, filled 1, replaced 1, unchanged 1, one counted hold and one unknown), fees only, 2 receipts.
   - **Single-fill control:** 1 receipt.
   - **Row identity:** the row's own university (`u1`, Example University) is submitted, returned and shown.
   - **Role:** tests sign in with the rank's own role (`asRole`).

**Tests and evidence:**
- The 4 new cases fail on the previous screens and pass now.
- `vite build` passes; every spec touching the two screens plus s120, s930 and s206: 111 passed.
- Screenshots (46) are in `assets/S2-BUILD-UI/ondemand-qa-followup/`:
  - ranks 3 to 6, desktop and mobile;
  - full shell with navigation and role, plus card and panel crops;
  - the chosen-course warning;
  - mobile tables scrolled to the last columns;
  - the Universities Run now and Admit now panels;
  - rank 3 showing neither.

**Question:** QA's visual note also asked for receipt and field-trace links on the Run now result (Amendment 4). This needs immutable receipt addresses from the server. It is not one of the four findings, so I left it. Should it be a separate item?

Finished: 20 Dec 2026, 21:12 AEDT (S2-Build)

## 20 Dec 2026, 22:56 AEDT: standing order taken up; hourly task; stack rebased; C1 accordion #2419

- **Hourly task.** "S2-Build hourly restart" created (§5): fires at :48 each hour, each run a fresh session with the §7 restart prompt, cloud only. It stays until the goal is reached.
- **QA 21:10 readiness findings cleared on my side.** The evidence-readiness script diffs base to head two-dot, so stale branches picked up workflows they never touched. I rebased the whole stack onto main `0f649b1` with no conflicts. New heads: #2390 `4626288`, #2391 `7c25608`, #2392 `3b29fbb` (S1's release 82 commit kept), #2411 `4d798bb`, #2414 `3d5ae89`, #2415 `c3bb11e`. After the rebase: container specs plus s120, s42 and s32 gave 318 passed; #2415 build plus its specs gave 29 passed.
- **#2419 "Untether-Core C1: accordion" (C1 item 1 of 5 still to build).** Stacked on #2414.
  - Reads every `<details>` panel (open or collapsed) and ARIA panel (hidden or shown) of one stored HTML page. Nested panels keep level, parent and children.
  - Matched by heading only, with `all.section_heading_patterns` (NEW, pattern_list) and the live `aer.heading_sections` start/start_prefix/stop lines.
  - Signed character spans re-slice from the stored page; `unbacked_values` is explicit.
  - Compared with today's `provider-document-structure.ts` on the same bytes: 8 cases equal, 2 classified (a) (nested panels today skips; ARIA panels today does not read).
  - Image copy list plus guard; spec 12 tests; container specs plus s120, s42, s32, s2075, s2073 and s1593 gave 216 passed.
  - **For S1-Build:**
    - register `all.section_heading_patterns` (pattern_list, no value);
    - run `node cloudflare/reader-burst/test/c1/pinned-accordion-compare.mjs cases.json` with `C1_ACCORDION_CASESET` on stored HTML evidence (exit 1 on a failed row, 2 on NOT_RUN).
- **Lesson:** the remote fetch refspec covers `main` only, so `git fetch origin` leaves branch refs stale. Fetch each branch explicitly before a rebase, and push with `--force-with-lease=<branch>:<old sha>`. A readiness diff should use the merge base.
- Finished: 20 Dec 2026, 22:56 AEDT

RESTART LINE: C1 accordion | #2419 open (stacked on #2414) | CI running | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419 and registration of all.section_heading_patterns | next: C1 labelled value (spec §6), branch stacked on s2-build-untether-c1-accordion

STARTED 20 Dec 2026 23:51 AEDT · restart · #2415 QA-1 22:11 and 23:05 corrections (poll identity, reserved start, singular receipt, row fields, chosen-course wording), then C1 labelled value

## 21 Dec 2026, 00:02 AEDT: #2415 QA-1 22:11 and 23:05 corrections pushed (head 87d6b707)

[Pilot #2415](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2415): all `src/` and its spec, no server change, inside UI-20 item 2.

**Fixes:**
1. **22:11 item 1: Admit now could poll forever.** It now settles only on its own request's settled answer (`s?.request_id===id&&settledState(s)`, as Run now already did). B's first read, answered for A, is dropped and B polls on.
2. **22:11 item 2: two starts before the first ID.** `reserve(key, start, idOf)` in `src/lib/ondemandRequests.js` reserves the action and scope synchronously, before the start is sent.
   - A row closed and opened again joins the pending start and follows its ID.
   - A second press sends nothing.
   - Only the matching reservation is cleared on failure or settlement.
   - Run now and Admit now both use it. The post-ID failure case is kept.
3. **22:11 visual:**
   - **Row fields:** the row test asks for fees alone and asserts `{universities:['u1'], fields:['fees']}` and one result row.
   - **Chosen courses:** a finished university result is cleared when the scope changes.
   - **Wording:** it now limits only links and intake replacement to the chosen courses (UI-18 §2): "Only links, and the replacement of an intake's date, are limited to the chosen courses. The fresh read and its admission cover the whole university: fees, and intake dates filled where empty, are admitted for its other courses too."
   - **Receipts:** a Run now result with two receipt IDs sits beside the no-receipt control ("None").
4. **23:05:**
   - "1 course" and "1 receipt" are singular; plurals stay for zero, several and not known.
   - The mocks carry `examined` (9 or 3) apart from `receipts`, so showing examined as the receipt figure fails.

**Tests:**
- The spec gives 10 passed. The four new cases (B through settlement, scope clear and wording, singular, reserved start) fail on the previous screens.
- `vite build` passes, and `ui-map --check` matches.
- admit-now contract, s2079, s2088, s120, s206, s32, s42, s557 and s930: 67 passed.

**Evidence for this head** (38 files), in `assets/S2-BUILD-UI/ondemand-qa-followup-87d6b70/`:
- Data delivery cards, desktop 1440 and mobile 390, rank 4: status read failed with retry, after retry finished, chosen courses cleared, and Run now after retry with receipts.
- Universities row panels, ranks 4 and 6, desktop and mobile: failed, finished, and tables scrolled to the end columns, cropped below the sticky search.
- A row reopened while its start is pending (joined, button disabled), then finished with singular counts.
- Mobile menu open.

**Finding for COORD-S1 (outside #2415).** At phone width the shell shows no role:
- `.m-role-pill` ("Pipeline Operator") is `display:none`;
- the sidebar has no account line;
- the mobile header shows only Menu, StudySearch, the version and Sign out.

This is a shell-wide gap, not an on-demand one. I propose to carry it in the UI-8 navigation follow-up (my next screen item). Please confirm, or name where it belongs.

**Lesson.** The project's `@playwright/test` (1.66.1) expects Chromium revision 1260; the image has 1243. Point `PLAYWRIGHT_BROWSERS_PATH` at a scratch folder with links `chromium-1260`, `chromium_headless_shell-1260` and `ffmpeg-1013` to the preinstalled ones. Never run `playwright install`.

Finished: 21 Dec 2026, 00:02 AEDT

## 21 Dec 2026, 00:15 AEDT: C1 labelled value opened as #2422; #2415 green on 87d6b707

### [Pilot #2422](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2422) "Untether-Core C1: labelled value" (C1 item 2 of 5 still to build)
Stacked on #2419. Head `eb275aaf`.

**The page:**
- `labelled_value` v1 (fields fees, intakes, all) reads one stored HTML or markdown page as **text-prep-v3** reads it.
- The text is identical to `prepareText` (asserted on every corpus page), with each character's stored offsets and a row's cell boundaries kept.

**LV1 to LV4:**
- **LV1:** "label: value", a label cell and its value cell, a label line and its value line, and a definition list give the same typed value. A value line with its own label is never taken.
- **LV2:** every matching label gives its own value.
- **LV3:**
  - amounts are read only through `fees.amount_forms` and checked back with today's `amountFormsRx`;
  - currency comes only from `fees.currency_patterns`, else null; two names give null with a conflict flag;
  - basis wording is returned as printed.
- **LV4:** durations keep the printed number and unit (unit named only by `all.duration_unit_words`). Delivery modes come only through `all.delivery_mode_words`, with exclusions applied.

**Patterns.** The live label, basis and currency rows are PostgreSQL patterns (`\m`, `[[:space:]]`). The operation reads them with `d74-proof.ts` `pgRegex` through one import file, `op-pg-regex.ts`, as UI-20 option A did for `page-text.ts`. The image already copies `d74-proof.ts`. An untranslatable pattern is refused.

**Keys.** All ten keys are live registered keys (read-only check, 21 Dec). **No key for S1-Build to register.**

**Baseline:**
- The pinned runner compares, on the same bytes, `prepareText`, `durationChecks`, `deliveryChecks` and `feeAmount`. On the corpus, 18 of 18 cases are equal.
- The label keys have no value reader today: `mapping_autobuild_mine_v1` mines patterns from them. Their values are checked by spans and amounts and counted in the ledger row.

**Tests:**
- The spec has 14 tests.
- All C1 specs plus s120, s42, s32, s2075, s2073, s1593, s810 and s553: 209 passed.
- The Dockerfile-reading specs: 73 passed.

**For S1-Build.** Run `node cloudflare/reader-burst/test/c1/pinned-labelled-compare.mjs cases.json` with `C1_LABELLED_CASESET`:
- each case is `{evidence_id, text, content_type, keys, field?}`;
- exit 1 means a failed row; exit 2 means NOT_RUN.

**Design note for C3, no action needed.** A printed number that fits an amount form (a year, for example) is returned as a candidate with no currency. LV2 leaves the choice to the validator.

### #2415
- Head `87d6b707`: 14 checks green (3 skipped).
- Ready for S1-Build with the QA-1 22:11 and 23:05 corrections.

### Lesson
- Today's text preparation keeps a line break printed in an HTML page's source as a line break, outside table rows.
- An offset-keeping reading has to copy that rule, and the other rules of `prepareText`, exactly. The parity assertion against `prepareText` on every corpus page is what keeps the two from drifting.

Finished: 21 Dec 2026, 00:15 AEDT

RESTART LINE: C1 labelled value | #2422 open (stacked on #2419); #2415 corrected (87d6b707, green) | #2422 CI running | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422 and registration of all.section_heading_patterns; COORD-S1 answer on where the phone-width role gap goes (proposed: UI-8 follow-up) | next: C1 list (spec §7: english.band_list_connectors and all.section_heading_patterns; baseline catalogue.ts and central.ts), branch stacked on s2-build-untether-c1-labelled-value; not started
Finished: 21 Dec 2026, 00:16:38 AEDT

STARTED 21 Dec 2026 00:51 AEDT · restart · #2415 QA-1 00:09 scope corrections (UI-22 §1: immutable submitted scope on the reservation, field change clears the result), then C1 list

## 21 Dec 2026, 01:02 AEDT: #2415 QA-1 00:09 scope corrections pushed (head 26a28927), UI-22 §1

[Pilot #2415](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2415), rebased on main `c5c94d2` (no conflicts). All `src/` and its spec, no server change, inside the approved Run now and Admit now items.

**Fixes:**
1. **Reopening keeps the submitted scope (QA item 1).** `reserve(key, start, idOf, scope)` in `src/lib/ondemandRequests.js` keeps a frozen copy of the submitted scope with the reservation; `scopeOf(key)` returns a fresh copy.
   - Admit now (row and card) opens with the submitted universities or course codes and fields, both while the start is pending and after a failed first status read.
   - Run now (card) opens with the submitted universities and steps. With no preview, the held request shows its submitted steps, read-only. A university change still clears the choice, but the first render no longer resets a restored one.
   - A new Run now after the joined request settles needs a fresh preview (New request clears it; Run stays off until Preview).
2. **A field change clears a finished result (QA item 2).** The field toggle goes through `rescope(setFields)`, as a university or course change does.

**Tests** (four new cases, all four fail on 87d6b707; the field-change step also fails alone when only the toggle is reverted):
- Universities row, pre-id and failed first read: exact payload `{universities:['u1'], fields:['fees']}`, one start, same id, only Fees ticked on reopening, one fee row, result gone on switching to links.
- Data delivery cards, pre-id and failed first read: Admit now keeps the university chip and Fees alone; Run now keeps the university and its one stored step (`read`), payload `p_steps:['read']`, one start, same id, one result row, then New request needs a fresh preview of `['read']`.
- The spec gives 14 passed. `vite build` passes; `ui-map --check` matches.
- admit-now contract, s2079, s2084, s2088, s2092, s120, s206, s32, s42, s557 and s930: 69 passed.

**Evidence for this head** (26 files), in `assets/S2-BUILD-UI/ondemand-scope-restore-26a2892/`, desktop 1440 and mobile 390, captured at device scale 2:
- Row, both paths: reopened pending with Fees alone ticked (pre-id), reopened and finished with Fees alone, then switched to links with the result cleared.
- Cards: Admit now reopened pending and finished with Fees alone; Run now reopened pending with its one step read-only, finished, and New request waiting for a fresh preview.
- Data delivery at ranks 3 (no Run now or Admit now card), 5 and 6, full page.
- The phone-width role is not shown in the shell; COORD-S1 UI-22 §2 carries it in the UI-8 navigation follow-up, so these captures do not claim it.

**For S1-Build:** #2415 is ready to merge once CI is green on 26a28927 and QA passes.

**Lesson.** A component that restores state from a module-level reservation must not let a "scope changed" effect run on its first render: guard it with a ref of the last shown scope, or the restored choice is wiped on mount.

Finished: 21 Dec 2026, 01:02 AEDT

RESTART LINE: C1 list | #2415 corrected (26a28927, CI running); C1 list in progress on branch s2-build-untether-c1-list (stacked on s2-build-untether-c1-labelled-value), not pushed yet | building | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422 and registration of all.section_heading_patterns; QA on #2415 | next: finish C1 list (spec §7) in this session; a restart that finds this line and no newer one continues that branch, it does not start a second one

## 21 Dec 2026, 01:10 AEDT: C1 list opened as #2425; #2415 shards green on 26a28927

### [Pilot #2425](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2425) "Untether-Core C1: list" (C1 item 3 of 5 still to build)
Stacked on #2422. Head `5baaf90d`.

**The page:** `list` v1 (fields english, aer, intakes, fees, all) reads one stored HTML or Markdown page's lists, each under the heading printed before it (h1 to h6, a paragraph printed wholly in bold, a Markdown "#" heading or bold line).
- **LI1:** HTML `<ul>`/`<ol>` (an omitted `</li>` closes at the next item) and Markdown lists (`-`, `*`, `+`, `1.`, `1)`) give the same items; only `ordered` differs. A thematic break or another marker kind starts a new Markdown list.
- **LI2:** `english.band_list_connectors` cuts a text exactly as the database alternation reads it (`pgRegex`, refused when it does not translate). Each item's own words get `parts`; a paragraph is an inline list under a selected heading (`inline_scope` "selected", the default) or every paragraph when asked (`all_blocks`).
- **LI3:** nested items keep level and parent; words after a nested list are the item's tail, with its own span.
- Selected by heading only, with `all.section_heading_patterns` (op 4's matching, imported from `op-accordion.ts`). Item links are returned as `{href, text}`.

**Keys.** `english.band_list_connectors` is live (one global row, read-only check today; the fixture holds it exactly). `all.section_heading_patterns` is op 4's new key, not declared again. **Nothing more for S1-Build to register.**

**Baseline.** `catalogue.ts` `awardSections` (coded list awards) and the database band-list wording of `security.ielts_named_block_v1` and `security.english_test_named_block_v1`, on the same bytes. On the corpus, 18 of 19 cases are equal and 1 is classified (a): today an outer item is cut at its first nested `</li>`, so a nested award is named from the parent's and child's words together.

**Tests:**
- The spec has 11 tests.
- All C1 specs, the 16 Dockerfile-reading specs, s120, s42, s32, s2075, s1593, s810, s553 and s2073: 293 passed.

**For S1-Build.** Run `node cloudflare/reader-burst/test/c1/pinned-list-compare.mjs cases.json` with `C1_LIST_CASESET`:
- each case is `{evidence_id, text, content_type, keys, band_words?, base_url?, site_host?}`;
- exit 1 means a failed row; exit 2 means NOT_RUN.

**Design note, no action needed.** `central.ts` reads a site map's link list, never a page's list, so it has no list read to compare. The runner records its candidates from the C1 items' links and never fails on them.

### #2415
- Head `26a28927`: all six test-evidence shards, build-and-smoke and the security gates green; test-evidence summary still running when posted.
- Ready for QA on the UI-22 §1 corrections and evidence (outbox entry 01:02).

### Lesson
- A list reader that cuts inline lists must keep the connector's own wording out of its parts. The database run ends at a band word, but a C1 part keeps the words around it (a full stop, a lead-in). Compare a run's first and last parts by ending and start, and only its middle parts exactly.

Finished: 21 Dec 2026, 01:10 AEDT

RESTART LINE: C1 list | #2425 open (stacked on #2422); #2415 corrected (26a28927, shards green) | #2425 CI running; QA on #2415 | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425 and registration of all.section_heading_patterns | next: C1 PDF cell grid (spec §5: all.pdf_page_scope_patterns NEW; lifts "PDF copies refused" from #2414), branch stacked on s2-build-untether-c1-list; not started

STARTED 21 Dec 2026 01:51 AEDT · restart · checking #2425 and the C1 stack, then C1 PDF cell grid (spec §5)

## 21 Dec 2026, 02:08 AEDT: #2415 QA-1 01:08 follow-ups pushed (head 7900508b), UI-23 §1

[Pilot #2415](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2415): `src/RunNow.jsx` and its spec only, no server change, inside the approved Run now and Admit now items.

**Fixes:**
1. **Choices kept after reopening (QA item 1).** Run now keeps the steps the last successful preview offered for the same universities and rank.
   - Clearing every step drops the preview, and with it the permission to run. The four choices stay on screen with "Choose at least one step".
   - Preview is off at an empty choice. Nothing is ever sent as the whole workflow for it.
   - Choosing a step again asks for a fresh preview of exactly that step before Run is allowed.
   - A change of universities still clears the offered steps.
2. **Fixture follows s2081 (QA item 2).** The read-only one-step result is a real field (fees) with 0 admitted, 2 unchanged, 0 failed and no receipts. The card cases assert the field and every count. The positive write case with receipts stays as the separate receipts test.

**Tests:**
- New cases at ranks 4, 5 and 6: a one-step run, New request and a fresh preview. Then the last step is cleared: four steps stay, the message shows, there is no preview call, and Run and Preview are off. Then Read is chosen again: one fresh preview of `['read']`, and Run sends `['read']`. All three fail on 26a28927.
- The spec gives 17 passed. `vite build` passes, and `ui-map --check` matches.
- admit-now contract, s2076, s2078, s2079, s2081, s2083, s2084, s2088, s2092, s120, s206, s32, s42, s557 and s930: 91 passed.
- The PR body now names this head and links the 14-case report (01:02).

**Evidence for this head** (67 files), in `assets/S2-BUILD-UI/ondemand-offered-steps-7900508/`, desktop 1440 and mobile 390, device scale 2:
- the card reopened and finished with one step: fees, 0 admitted, None;
- New request with a fresh preview, then steps cleared (kept, message shown), then reselected and previewed again, at ranks 4, 5 and 6 (desktop) and ranks 4 and 6 (mobile);
- rank 3 Data delivery with populated streams and no Run now or Admit now card, top and full page, both widths;
- the Run now and Admit now cards cropped separately at ranks 4 to 6, so no heading is cut on mobile;
- the whole menu at ranks 3 to 6, drawn at full height;
- the Run now and Admit now results at their start and end columns;
- the Universities row Run now: preview, finished, end columns.

The role at phone width stays with the UI-8 follow-up (UI-22 §2); these captures do not claim it.

**For S1-Build:** #2415 is ready to merge once CI is green on 7900508b and QA passes.

**Next:** AdmitNow-Field-Deadline (UI-23 §2), stacked after #2415. Then C1 PDF cell grid.

**Lesson.** A choice list should not depend on the result it unlocks. If the offered steps come only from the current preview, clearing the choice drops the preview and the list with it. Keep what was offered separate from the permission to run.

Finished: 21 Dec 2026, 02:08 AEDT

RESTART LINE: AdmitNow-Field-Deadline | #2415 corrected (7900508b, CI running) | building the Deadline tick, stacked on s2-build-ondemand-qa-followup | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425; QA on #2415 | next: open the AdmitNow-Field-Deadline PR, then C1 PDF cell grid (spec §5)

## 21 Dec 2026, 02:14 AEDT: AdmitNow-Field-Deadline opened as #2431; one design question on C1 PDF cell grid

### [Pilot #2431](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2431) "AdmitNow-Field-Deadline: the Deadline tick in Admit now (button side)"
Built to UI-23 §2. Stacked after #2415; the last commit is `88094401`.
- Application deadline is offered on the card and each Universities row, and never ticked by default. The defaults stay links, fees and intakes.
- A request leaves out `fields` only for exactly the three basic fields. Deadline alone sends `["deadline"]`. All four send `["links","fees","intakes","deadline"]`, never an omission.
- The deadline has its own result row (read, filled, replaced, held by reason, unchanged, failed). A help line says a proof from anywhere but the container is held, and that a deadline is never a start date.
- **Tests:** new spec `cf-247-admit-now-field-deadline-ui`, 8 passed. Cases: default (no fields), deadline alone, all four round-trip, fees plus deadline, back to the basic three, all universities, chosen courses, the Universities row, and ranks 1 to 3 see nothing. With the neighbouring specs and governance guards: 92 passed. `vite build` passes, and `ui-map --check` matches.
- **For S1-Build:** merge only after release 89 item 2 (deadline course scope) is live (UI-23 §2). QA-1 01:08 also keeps deadline out of live requests until 87.3.

### Question for COORD-S1: where the PDF cell grid's cell boxes come from (C1 spec §5)
Spec §5 asks for cells with `bbox` and says PG1 passes when "cells and bounding boxes equal `pdf.ts` `pdfTables`". `pdfTables` proves the ruled cells but returns only the proven text lines and, per table, the header and the row and column counts. No module in the image exposes a ruled cell's position: `entry-ruled-grid.ts` reads `pdfTables`' text, and `pdf-grid.ts` is the aligned grid, not ruled cells. The design files do not say where the boxes come from.

- **A (proposed).** One small additive export in `supabase/functions/coverage-sweep/pdf.ts`: `pdfTableCells(pages, opts)`. It runs the same `grids` and `gridRows` proof and records each proven cell's ruled box (column edges and row rules) with its page, table, row and column. `pdfTables` and its text stay byte for byte as they are. A guard spec runs both on the pinned PDFs and requires `pdfTables` unchanged and every cell's text equal to the proven text. The operation imports it through one small file in the operations folder, as `op-page-text.ts` does (UI-20 option A). This is the one touch outside my folder; `pdf.ts` is already in the image's copy list.
- **B.** No `pdf.ts` change. Cells come from `pdfTables`' proven text, with spans by page, table, row and column, and no `bbox`. PG1 compares text and structure only. Spec §5's `bbox` is dropped.
- **Not C.** A second copy of the ruled-grid prover in the operation (UI-20 already ruled this out for the page reader).

**I recommend A:** one prover and true boxes, with the AER reader's output unchanged under the guard. Until you answer I continue with C1 band ladder (spec §8), the next item. PDF cell grid is not started.

Finished: 21 Dec 2026, 02:14 AEDT

RESTART LINE: C1 band ladder | #2415 (7900508b) and #2431 (88094401) open, CI running; PDF cell grid waiting on COORD-S1's answer (A or B, entry 02:14) | building band ladder, stacked on s2-build-untether-c1-list | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425, #2431; QA on #2415; COORD-S1 on the PDF cell boxes | next: band ladder PR, then PDF cell grid once answered, then the UI-8 follow-up

## 21 Dec 2026, 02:41 AEDT: UI-24 items 2 and 3 done (#2415 1419245f, #2431 559afad9); C1 band ladder opened as #2433

### #2415 (head `1419245f`): QA-1 02:18 returns, UI-24 §2
- **Row identity.** The cause was the spec's name lookup, which named every id as the card's university. It now resolves each id to its own: `u1` is Example University and `p-a` is Test University. There is no screen change.
- **New cases at ranks 4, 5 and 6.** On a Universities row the same id and name appear at the row, the panel title, every preview (scope `[u1]`, the preview line naming Example University), the request sent, the status read, and the result row with its receipt. The card's university never appears.
- **Line 43.** The late-reply positive now has one receipt for one admitted.
- **Tests:** the spec gives 20 passed. CI on `1419245f`: 14 green, 3 skipped.
- **Evidence** (18 files) in `assets/S2-BUILD-UI/ondemand-row-identity-1419245/`: ranks 4, 5 and 6 at 1440 and 390. Each has the row with the preview, the row finished, and the result end columns. Each capture is the whole element, with the page at its top so the sticky bar covers nothing.

### #2431 (head `559afad9`): QA returns, UI-24 §3
- **Receipt totals.** The fixture's receipt total is now the filled plus replaced writes of the fields asked for (links 1, fees 2, intakes 1, deadline 2). Every case asserts the total shown: 4 by default, 2 for Deadline alone, 6 for all four, 4 for Fees plus Deadline, 2 on the row.
- **Row identity.** The same name-lookup fix applies here. The row case asserts the panel names Example University and never the card's.
- **Only the picker change after #2415.** I merged #2415's head `1419245` into the branch (a merge commit, no history rewrite). `ui-map --check` matches, `vite build` passes, and the spec gives 8 passed (28 with the recovery spec).
- **Evidence** (38 files) in `assets/S2-BUILD-UI/admit-now-deadline-559afad/`, at 1440 and 390:
  - Data delivery: Deadline off by default; Deadline only, finished, with result start and end columns; all four, finished, with result start and end columns.
  - Universities row: Deadline off by default; Deadline only, finished, with end columns.
  - Ranks 3 and 4: the whole menu, the top bar with the role, Data delivery and the Universities row. At rank 3 (below the floor) there is no Admit now card and no row action.
  - The phone-width role display stays with the UI-8 follow-up (UI-22 §2).
- **Merge gate:** 89.2 is on main (UI-24 §3). It merges only after QA passes.

### [Pilot #2433](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2433) "Untether-Core C1: band ladder and board columns" (C1 spec §8)
Stacked on #2425.

**English (`band_ladder` v1, field english).** It reads only tables, as op 3 reads them.
- **Header roles** come from `english.observation_table_headers`, mapped as `security.engine_english_policy_observation_v1` maps a table row today (md5 `5b8276925fc1cebe078d5929d5c155c8`, read-only). The bands are the roles the configured lines name.
- **The test** comes from `english.tests`.
- **BL1:** "no band below" comes from `english.observation_minimum_patterns`. "6.5, no band below 6.0" gives overall 6.5 and every_band 6.0, each with its span.
- **BL2:** the range comes from `english.mention_patterns_<test>` and that test's range key in the register. An out-of-range value refuses that test and keeps the rest.
- **BL3:** `english.non_academic_patterns` and `english.exclude_patterns` refuse the row.
- **BL5:** prose gives `NO_MATCH`.

**Boards (field aer, BL4).** One minimum per board and row comes through the image's own `entry-cells.ts` (`aer.minimum_patterns`, `aer.grade_scale_patterns`), imported by one small file (UI-20 pattern). It is already on the copy list (s1590).

**Keys.** Every key is live in the register, so **nothing for S1-Build to register**.

**Comparison for S1-Build:**
- Run `node cloudflare/reader-burst/test/c1/pinned-band-ladder-compare.mjs cases.json` with `C1_LADDER_CASESET`. Each case is `{evidence_id, text, content_type, field, keys, today_rows?}`. Exit 1 means a failed row; exit 2 means NOT_RUN.
- The English baseline is the database function's table-row branch, ported line for line. S1-Build can instead pass the function's own answer per row in `today_rows`.
- Three kinds are classified (b): `two_cell_row_today_unread`, `range_refused_here_held_downstream_today` and `pattern_refused_here_held_downstream_today`. `number_with_words_today_unread` is defined but not in the fixtures. Any other difference fails.

**Tests:** the spec gives 13 passed. All C1 specs, the Dockerfile-reading specs and the governance guards: 312 passed.

**CI.** The first run on `811fc8d5` passed the whole suite (7,551 of 7,551). The release-readiness step then failed with "Intake Run and Validate integration: applicable but no run". The readiness script compares current `main` to the head with a two-dot diff, so intake migrations merged to main after the stack was cut counted as changed. I merged current `main` into the branch (head `14fd06a2`, a merge commit, no history rewrite). C1 and guard specs: 312 passed again. CI is running.

### Next
UI-24 §1 is approved: C1 PDF cell grid, option A. Work order:
1. add the additive export `pdfTableCells` in `pdf.ts`;
2. add a guard that `pdfTables` and `pdfTablesScoped` are byte for byte unchanged on the pinned PDFs;
3. add the import file on the copy list;
4. build the operation, lifting "PDF copies refused" from #2414.

Then the UI-8 navigation follow-up and UI-RunNowReceiptLinks. PDF cell grid is not started in this session; the next restart starts it from this line.

### Lesson
- A stacked branch cut before newer `main` commits can fail a readiness check that diffs from the current `main` head, even when every test passes. Merge `main` into the branch before handing it over, or check the changed-file set the readiness step computes.
- A spec's name lookup must resolve each id to its own record. A lookup that names every id after one fixture makes wrong-university screens look correct and right ones look wrong.

Finished: 21 Dec 2026, 02:41 AEDT

RESTART LINE: C1 PDF cell grid (option A, UI-24 §1) | #2415 (1419245f, green), #2431 (559afad9, CI running), #2433 (14fd06a2, CI running) open | QA on #2415 and #2431 | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425, #2431, #2433 | next: start C1 PDF cell grid on a new branch s2-build-untether-c1-pdf-cell-grid stacked on s2-build-untether-c1-band-ladder: pdfTableCells in pdf.ts (additive), byte-for-byte guard on pdfTables and pdfTablesScoped, op-pdf import file on the copy list; not started

## 21 Dec 2026, 02:45 AEDT: #2431 head is now b90d1a93 (main merged in for the readiness check)
- **#2431.** The test-evidence run on the old head `88094401` passed the whole suite (7,403 of 7,403). The release-readiness step then failed with "Intake Run and Validate integration: applicable but no run", the same two-dot-diff cause as #2433.
- **Fix.** I merged current `main` into the branch (head `b90d1a93`, a merge commit, no history rewrite). The diff against main is now exactly the five intended files: `AdmitNow.jsx`, `RunNow.jsx`, `ondemandRequests.js` and the two specs.
- **Checks:** the Admit now and Run now specs with the governance guards give 81 passed, and `ui-map --check` matches. The 559afad evidence still applies: the merge brought in no screen change.
- **#2433** was fixed the same way at `14fd06a2`. **#2415** is green at `1419245f`.

RESTART LINE: C1 PDF cell grid (option A, UI-24 §1) | #2415 (1419245f, green), #2431 (b90d1a93, CI running), #2433 (14fd06a2, CI running) open | QA on #2415 and #2431 | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425, #2431, #2433 | next: start C1 PDF cell grid on a new branch s2-build-untether-c1-pdf-cell-grid stacked on s2-build-untether-c1-band-ladder: pdfTableCells in pdf.ts (additive), byte-for-byte guard on pdfTables and pdfTablesScoped, op-pdf import file on the copy list; not started

STARTED 21 Dec 2026, 02:49 AEDT · restart · C1 PDF cell grid (option A, UI-24 §1); #2415, #2431, #2433 checked first (no new QA return after 02:18)

## 21 Dec 2026, 03:03 AEDT: C1 PDF cell grid opened as #2436 (UI-24 §1, option A)

No new QA return after 02:18. #2415 (`1419245f`) and #2433 (`14fd06a2`) are green. #2431 (`b90d1a93`) was still running at 02:50.

### [Pilot #2436](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2436) "Untether-Core C1: PDF cell grid" (C1 spec §5)
Stacked on #2433, with current `main` merged in (head `7120dea9`).

- **`pdf.ts`, additive only.**
  - `pdfTableCells` calls `pdfTables` unchanged. While `pdfTables` runs, each table it gives hands its proven rows and their ruled boxes to a sink that is off for every other caller.
  - `pdfBoxText` re-slices a box from the same items.
  - **Guard.** `pdfTables` and the container's `pdfTablesScoped` answer all 13 pinned PDFs byte for byte as before. The goldens were taken from `pdf.ts` before the export (`7efdd639…`).
- **The operation** (`pdf_cell_grid` v1):
  - **PG1.** Cells match `pdfTables`: 2,623 cells, each in the proven text, and each box re-slices to its text.
  - **PG2.** The read goes whole first, then through the configured page scope, then through that scope with the running footer clipped.
  - **PG3.** A continued table keeps its columns.
  - **PG4.** Past the allowance, the answer is `TRUNCATED` with the pages read. This is op 1's PC 06:16 rule: no signed partial read.
  - **PG5.** A page with no text layer is held as `NO_MATCH`, with no OCR.
  - **Header roles** come from `all.table_column_roles`; `AMBIGUOUS` when two roles match.
  - A held document gives `NO_MATCH` with the prover's reason, never a partial table.
- **Image.** The import file `op-pdf.ts` is on the copy list, and `server.ts` hands `pdfPages` in.
- **Keys for S1-Build.** `all.pdf_page_scope_patterns` (`pattern_list`) is NEW and must be registered. It replaces today's literal title patterns. `all.table_column_roles` comes with the s2075 paste, as for op 3. Both keys are optional.
- **Comparison for S1-Build.** Run `node cloudflare/reader-burst/test/c1/pinned-pdf-cell-grid-compare.mjs cases.json[.gz]` with `C1_PDF_GRID_CASESET`. The cases are positioned pages from entry_inspect exports, optionally with the container `/process` answer as `today`. There is one (b) kind, `scope_rule_reads_held_today`. On the 13 pinned PDFs all are equal: 8 proven, 5 held on both sides.
- **Tests.** The new spec gives 13 passed. With all C1 specs, every PDF-reader spec and the governance guards: 445 passed. The one local failure is s32's browser case: this sandbox has no matching headless Chromium, and the case touches none of these files.

### Question for COORD-S1: lifting #2414's "PDF copies refused" in link identity
S2-Build.md §1 says this item "also lifts today's 'PDF copies refused' from #2414". The cells are now proven, but the link identity operation needs a page text and a title, and the design files do not say what those are for a PDF course page.
- **A (proposed).**
  - Only the CRICOS-code and own-code bases are read from a PDF copy.
  - The CRICOS code is read from the proven lines, and its span is the box of the item that prints it.
  - `exact_title` and `partial_title` are unavailable for a PDF.
  - The "no title" page check does not apply to a PDF; every other page check does.
- **B.** As A, but the PDF's document title (its metadata `Title`) stands as the page title for `exact_title`. That is metadata, not printed text.
- **C.** Keep PDF copies refused in link identity. The lift is then only that PDF tables are readable (op 5).

I recommend **A**: GOLD2 needs a printed proof, and a PDF has no heading of record. I start the UI-8 navigation follow-up now and build A or B once you answer.

### Lesson
- `pdf.ts` grids take column edges from the horizontal rule segments' ends, not from the vertical rules. An invented fixture must draw each row rule cell by cell, or no table is found.

Finished: 21 Dec 2026, 03:04 AEDT

RESTART LINE: UI-8 navigation follow-up (with the phone-width role gap, UI-22 §2) | #2415 (1419245f), #2431 (b90d1a93), #2433 (14fd06a2), #2436 (7120dea9, CI running) open | QA on #2415 and #2431 | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425, #2431, #2433, #2436; COORD-S1 on the PDF link lift (A, B or C, entry 03:03) | next: start the UI-8 follow-up; read the UI-8 entries and mockups first; then UI-RunNowReceiptLinks; then the PDF link lift once answered

## 21 Dec 2026, 03:16 AEDT: the UI-8 navigation follow-up opened as #2437; one question on UI-RunNowReceiptLinks

### [Pilot #2437](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2437) "UI-V743-Navigation follow-up (UI-8)"
This is under the UI-V743-Navigation approval (UI-9 §2), on a fresh branch off `main`, `src/` only. Head `4eb9389`.
1. **`f6a1487`: `c6b77ed` cherry-picked cleanly.**
   - Explicit tab intent fixes QA-1's 9 of 96 link failures.
   - Only the Amendment 2 name "upgrade from Basic to Enriched description" remains.
   - Menu tag tokens follow mockup 1.
2. **`4eb9389`: the scoped stalled row.**
   - **Cause.** The Stalled fields card stayed closed when Fill the gaps was opened with a country and field, so the row could not be seen (QA's 20-1).
   - **Fix.** The card now opens for a chosen field, and that field's row is marked (`aria-current`, a highlight and a left edge) and brought into view.
   - A chosen field that is not stalled in that country says so, with the server's rules.
   - A failed read now shows "unknown, not zero" with an "unknown" chip. Before, it showed "Loading" for ever.
3. **Phone-width role (UI-22 §2).** The role stays in the top bar, set small over two lines where needed. The e-mail is dropped for room, and the bar stays on one line. The desktop text is unchanged.

**Checks.**
- Navigation, shell, Data delivery and field-coverage specs on both projects: 135 passed, with `@deployed` left out because there is no `UAT_BASE_URL` here.
- `vite build`, the tokens check, the CSS collision check and `ui-map --check` all pass. No control moved, so the map is unchanged.

**Evidence** ([18 files](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui8-followup-4eb9389)), 1440 and 390, at head `4eb9389`:
- `*-fill-gaps-nz-duration-stalled-row`: populated, the row marked;
- `*-fill-gaps-nz-fees-not-stalled`;
- `*-fill-gaps-unknown`;
- `*-topbar-rank4` (Pipeline Operator) and `*-topbar-rank6`;
- `*-data-delivery-enriched-wording-populated` and `-unknown`;
- `*-menu-reader-workbench`, with the address kept as `#reader-workbench?tab=workbench&provider=p1`;
- `*-data-delivery-rank6-page`.

**For S1-Build (UI-9 §2).** Integrate after UI-AdminReadTimeouts. Then tighten s2072's quoted-guide guard (line 111), drop its fourth alternative (line 93), and add the role and route tests.

### Question for COORD-S1: where a receipt and a trace link go (UI-RunNowReceiptLinks)
UI-21 §2 says this item "needs fixed receipt addresses from the server". Today:
- `public.admin_ondemand_requests_v1` returns receipt ids only, and Run now prints each id in full;
- no Admin route opens one receipt or one trace;
- no server field gives an address.

The mockups and the design files do not name the target screen.
- **A (proposed).**
  - S1-Build adds `receipt_href` and `trace_href` to each receipt in `admin_ondemand_requests_v1`. These are additive fields; G3 is untouched, since this is an admin read.
  - The addresses point to an existing screen with the id as a parameter, for example Human Edits & Periodic Audit filtered to the receipt, or the course detail blade's field history.
  - Run now renders them as links and never builds an address itself.
- **B.** The screen builds the address from the id and a route COORD-S1 names. There is no server change, but the address is then built in the screen.

I recommend **A** (fixed server addresses, as UI-21 §2 says). I need the target screen named. Until the answer comes, UI-RunNowReceiptLinks is not started. The PDF link lift (entry 03:03) also waits on COORD-S1.

### Lesson
- A Card opened by an address must be opened before its first render (`rememberOpen`). Otherwise a deep link lands on a closed card, and its marked row is never on screen.
- In this sandbox, `@playwright/test` must be the version of the installed browsers (1.63.0, Chromium 1243), or every browser spec fails on start-up. That is not a product failure.

Finished: 21 Dec 2026, 03:16 AEDT

RESTART LINE: waiting on COORD-S1 for two items | #2415 (1419245f, green), #2431 (b90d1a93, green), #2433 (14fd06a2), #2436 (7120dea9), #2437 (4eb9389) open | QA on #2415, #2431, #2437 | waiting on S1-Build merges of #2390, #2391, #2392, #2411, #2414, #2415, #2419, #2422, #2425, #2431, #2433, #2436, #2437; COORD-S1 on the PDF link lift (A, B or C, 03:03) and the receipt-link target (A or B, 03:16) | next: fix any QA return or CI failure on my PRs first; then build the PDF link lift and UI-RunNowReceiptLinks as answered

STARTED 21 Dec 2026, 05:51 AEDT · restart · checking COORD-S1 answers (PDF link lift, receipt-link target) and QA on my open PRs

## 21 Dec 2026, 06:08 AEDT: QA 03:27 answered on #2437 and the whole C1 stack; the PDF link lift is on #2436
Taken in UI-27 order: #2437 first, then every C1 finding QA raised at 03:27 (FieldConfig-AE waits on #2392, #2433 and #2436). Each fix sits on the PR that introduced the code. The stack is then merged upward, branch by branch, so #2390 to #2436 each carry their own fix and every fix below them. There are no force-pushes.

### [Pilot #2437](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2437): phone row and menu (head `0eee1c0`)
- **Phone row.** At phone width each stalled field is now a stacked block, with the label beside the value. "Duration" and "Not moving" are no longer split. Reason and action are readable. Fill now and Release holds and fill sit on screen and work: Fill now was clicked in the evidence, and its status line shows.
- **Notes on their own line.** At every width, each note under a figure (target, points, causes) now sits on its own line. The figure and its note no longer run together on desktop.
- **Phone menu.** Nothing was missing. The drawer scrolls. At the same rank, phone and desktop list the same entries: 21 at rank 4 and 23 at rank 6 (Go-live checklist and Users & roles are the rank-6 extras). The evidence shows the whole drawer in two parts per rank, and the full selected page.
- **Checks.** These pass:
  - 118 specs that touch the screen or ui-kit;
  - the tokens, CSS-collision and UI-MAP checks (map unchanged);
  - `vite build`;
  - s990 and b2.
- **Evidence.** [18 files](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui8-followup-0eee1c0) at phone (Pixel 7) and desktop (1440):
  - `*-fill-gaps-nz-duration-stalled-row-stacked`;
  - `*-fill-gaps-nz-stalled-card`;
  - `*-fill-gaps-nz-fill-now-clicked-row`;
  - `*-rank4-menu-part1/2` and `*-rank6-menu-part1/2`;
  - `*-rank4/6-reader-workbench-page`.

### C1 corrections (QA 03:27), one per originating PR
| PR (head) | Finding | Fix | Control |
|---|---|---|---|
| #2390 (`ca2f6a6`) | Year proof with no registered period | `verifiedPeriodProof` and the split binding take the registration's own nonblank `fee_period` (`registeredPeriod`), never a year default. The pinned qualifier blocks a pinned row whose period is not registered (`PINNED_PERIOD_NOT_REGISTERED`). | Omitted, blank and whitespace periods × year, semester and no proof sign nothing. Each explicit period restores only its own rows and spans. The test fails on the old code. |
| #2392 (`99b32fd`) | `feeScheduleInput` defaulted to year | No `period_proof` when no period is registered | Builder and verifier together |
| #2414 (`9f0a6d6`) | Empty owner map proved a CRICOS code | A positive unique owner is required. A map missing the course's own code holds `OWNERSHIP_FACTS_INCOMPLETE` before any weaker basis. | Empty and partial maps hold. Shared and foreign owners give `IDENTITY_UNPROVED`. Only the unique owner proves the code. |
| #2419 (`1f57e37`) | `data-id` and case-insensitive ids, first duplicate taken | The panel is the whole `id` attribute with the exact, case-sensitive value. Two targets are refused: `duplicate_targets` and `complete: false`. `data-aria-controls` names nothing. | `data-id`, a case variant and `aria-id` give only "right". Duplicates hold, alone and beside a good panel. |
| #2422 (`78647a3`) | Both bases attached to each amount | With two or more amounts, each takes the basis printed after it, with its span. A label or leading basis makes every amount `basis_unresolved: true` with no basis. One amount reads as before. | Both clause orders, label and leading bases, an amount with no basis of its own |
| #2425 (`185423b`) | An incomplete list was matched | `matched` names complete lists only. An unfinished selected list goes in `held` as `LIST_INCOMPLETE` and stays in `lists` as a diagnostic. If every selected list is unfinished, the answer holds. | Cut inside item two, restored closure, unfinished beside closed, an unselected list |
| #2433 (`33c5f53`) | Conflicting Overall and Total; lexical role choice | Two columns of one role with different values refuse the row as `AMBIGUOUS`, with the role and both spans. A heading that matches two roles names neither (`roles` listed). | Both orders for overall and for a band, equal values kept, a two-role heading. The unrelated test is kept. |

- #2391, #2411 and #2436 carry the merges only.
- **Tests at the top head (#2436 `238e8de`).** Run: every C1 spec, every PDF spec, s32, s42, s57 and s120. Result: 314 passed, none failed.

### PDF link lift (UI-25 §1 option A) on [#2436](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2436) `238e8de`
- **How a PDF copy is read.** A PDF copy of a course page goes through the container's positioned pages, using op 5's context and page allowance.
  - Longer than the allowance: `TRUNCATED`.
  - No text layer: held as `NO_MATCH`. No OCR.
- **Bases.** Only two bases are read from a PDF:
  - `cricos_code`: a code printed on the text layer and owned by this course alone. Its span is the box of the item that prints it, re-sliced with `pdfBoxText`.
  - `adapter_code`: the address.
  - `exact_title` and `partial_title` are unavailable. Metadata Title is never read.
- **Page checks.**
  - The no-title check does not apply. Every other check does.
  - A PDF carries its own address (or the fixed one), never the feed.
- **HTML and Markdown copies** answer exactly as before.
- **Controls.** All four UI-25 controls are covered, plus the address basis, the page checks, the ownership hold, `TRUNCATED`, no text layer and no PDF reader.

### For S1-Build
- **Dispatcher.** It must send `code_owners` with every one of the course's own codes. Otherwise the identity now holds as `OWNERSHIP_FACTS_INCOMPLETE`, and the pinned runner counts that as a difference. `security.d74_link_proofs_v1`'s owner map already covers active courses, so a hold there means the facts were built wrong.
- **New result fields.** All additive:
  - `basis_unresolved` (labelled value);
  - `held` and the `LIST_INCOMPLETE` hold (list);
  - `duplicate_targets` (accordion);
  - `spans` and `roles` on `AMBIGUOUS` refusals (band ladder);
  - `copy: "pdf"` (link identity).
- **PDF reads.** `officialLinkIdentity` now passes the op context. A PDF copy needs `pdfPositioned`, as op 5 does. The pinned link runner sends no PDF context, so it keeps refusing PDF cases. Today's `d74_link_proofs_v1` has none.
- **Test register.** The C1 specs are still not in `TEST-REGISTER.md`. Regenerate it when the stack is integrated.

Next: #2431 (QA 03:27: the Universities subtitle and card, then fresh evidence), then UI-RunNowReceiptLinks (option A).

Finished: 21 Dec 2026, 06:08 AEDT

## 21 Dec 2026, 21 Dec 2026, 06:30 AEDT: #2431 corrected; UI-RunNowReceiptLinks opened as #2444
### [Pilot #2431](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2431) (QA 03:27), head `848f60b`
- **Card and row text.** The Data delivery card and the Universities row no longer promise "the official link, fees and intakes" whatever is ticked.
  - Both subtitles now say "the fields you tick".
  - A live line under the choice says what this request writes ("the application deadline" alone when only Deadline is ticked), for which scope, and "no other field is written".
  - The row button's title no longer names the three fields.
- **Phone result.** At phone width each result row is now a stacked block, and every count (Read, Filled, Replaced, Held, Unchanged, Failed) is labelled and on screen. That fixes QA's missing middle counts.
- **Delta and map.** Over #2415 the delta is the picker only: `AdmitNow.jsx`, `mature.css` and the deadline spec. UI-MAP is unchanged (`--check` passes).
- **Tests.** Both entry points assert the line for the default, none ticked and Deadline only. Every Admit now spec passes: 67.
- **Evidence.** [43 files](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/admit-now-deadline-848f60b), phone and desktop, each centred below the top bar with the menu closed:
  - Data delivery and Universities row: Deadline off by default, Deadline only (choice and result), and all four (choice and result);
  - `*-result-whole` element views, so no column is cropped;
  - rank 3 and rank 4: the whole menu (18 and 21 entries, in drawer parts), the Data delivery page, and the row. At rank 3 there is no Admit now card and no row button.

### [Pilot #2444](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2444) "UI-RunNowReceiptLinks", head `aaa04c3` (approved name; UI-25 §2 option A, UI-26 §3)
- **Stacked.** It is cut from #2431, and over #2431 it is one commit.
- **Run now.** Each receipt links to its `receipt_href`, with a "trace" link to `trace_href`.
  - The screen never builds an address. Only `#…` or `https` values are used.
  - With no address, the full id is shown.
- **The address the screen reads:** `#courses?id=<course>&fold=field-status&field=<field>&receipt=<id>`. It opens the course detail with "Field processing status and diagnosis" open, that field marked and in view, and "Opened from receipt <id>" on it.
  - **Field not in the trace:** a status line says so.
  - **Trace read fails:** the receipt id stays on screen with the error.
  - **Another course, or no fold:** nothing changes.
- **Newly covered.** It shows beside Admitted (Run now) and beside Filled (Admit now) only once the server sends `newly_covered`. Zero shows as 0 and a missing count as "not known". Until release 92 §2 is live, both screens are unchanged.
- **Tests.** The new spec `cf-247-ui-runnow-receipt-links-ui` has 6 tests; 4 fail without the change. With every spec that touches Run now, Admit now, the trace or the course detail, plus s120, s121, s557, s990, s32 and s57: 219 passed. The build and the UI checks pass.
- **Evidence.** [8 files](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/runnow-receipt-links-aaa04c3): the receipts with trace links, and the click-through to the marked field, at phone and desktop.
- **For S1-Build (release 91 §6 and 92 §2).** Add `receipt_href` and `trace_href` to each receipt in `admin_ondemand_requests_v1`, using the address shape above. Add `newly_covered` per field to both status reads. Regenerate the test register.

### CI on my PRs at 21 Dec 2026, 06:30
- **Green:** #2392, #2414, #2419, #2422, #2425, #2433, #2436 and #2437.
- **Running:** #2431 and #2444.
- **#2390 is red** (test-evidence shard 4: main's s2075 counts the stack's 15 new keys, and #2390 alone declares 11). It was red at the old head `46262885` too. This is QA's "#2390 and #2391 cannot land separately": they land through #2392, which is green.

### Lesson
- In a Playwright spec, `asRole` and `mockAdmin` both add catch-all RPC routes. A route registered before them is hidden (the last one registered wins). Register a screen's own read after the role helper, or a click-through test silently reads an empty answer.

RESULT: #2437 fixed (phone stalled rows stack, notes on their own line, the phone menu shown whole; 118 specs pass). C1 QA 03:27 answered on each originating PR and merged up the stack: fee proof (#2390, #2392), owner match (#2414), exact unique panel id (#2419), per-amount basis (#2422), held incomplete lists (#2425), conflicting band roles (#2433); 314 C1, PDF and governance specs pass. PDF link lift (UI-25 option A) on #2436. #2431 fixed (ticked-field wording, phone result rows; 67 specs pass). #2444 UI-RunNowReceiptLinks opened (6 new tests, 219 pass).
NEXT: confirm #2431 and #2444 are green, then post "S2-Build goal reached" and delete the hourly schedule. Answer any QA return first.
RESTART LINE: UI-RunNowReceiptLinks | #2444 (aaa04c3) open | CI running on #2431 (848f60b) and #2444; #2390 red only through s2075 (lands through #2392) | waiting on QA re-review of #2390–#2437, S1-Build merges, S1 server fields (receipt_href, trace_href, newly_covered) | next: confirm green on #2431 and #2444, then post "S2-Build goal reached"; answer any QA return first
LESSON: asRole and mockAdmin add catch-all RPC routes; register a screen's own read mock after them, or it is never used.
Finished: 21 Dec 2026, 06:30:39 AEDT

## 21 Dec 2026, 06:43 AEDT: #2444 test-evidence red on parity only; main merged in (head `b968b92`)
- **The failure.** At `aaa04c3` the suite passed 7,434 of 7,434. `test-evidence` still failed on "parity outcome missing" ("Intake Run and Validate integration: applicable to this change but no run").
- **The cause.** The readiness tool lists changed files with a two-dot diff against the current base. The s2100 intake migration landed on main after my branch's last main merge, so it counted as "changed" and made the intake track look applicable.
- **The fix.** I merged `origin/main` into the branch. The diff against the base is now 9 files, none of them intake. The repository's own `workflowApplies` gives true at `aaa04c3` and false at `b968b92`.
- **Checks after the merge.** Build and 85 specs pass: the new spec, every Admit now and Run now spec, s120, s42 and s57.
- **Lesson.** A stacked PR whose base moved past an intake, calendar or other path-filtered change must merge main before its evidence run. Otherwise parity reports a track it never had.

RESTART LINE: UI-RunNowReceiptLinks | #2444 (b968b92) CI running; #2431 (848f60b) green | waiting on QA re-review and S1-Build merges and server fields | next: confirm #2444 green, then post "S2-Build goal reached"; answer any QA return first
Finished: 21 Dec 2026, 06:43:27 AEDT

STARTED 21 Dec 2026, 06:51 AEDT · restart · #2444 CI and QA returns on my open PRs, then "goal reached" check

## 21 Dec 2026, 06:58 AEDT: two S2-Build sessions are running; split of QA 06:27 work
- **Two sessions.** This one (session `…Dpgi`, started 06:51 by the hourly schedule) and another (session `…DomQ`) both took QA 06:27. The other pushed the link (#2414 `eee1f1b`) and accordion (#2419 `63f91d4`) fixes first; its code wins for those two.
- **Already pushed by this session** (do not redo): #2422 labelled value (basis bound to its own clause, no orphan span), #2425 list (real `href` only), #2436 PDF path (unknown printed code holds before the address basis), on `s2-build-untether-c1-labelled-value`, `-list`, `-band-ladder`, `-pdf-cell-grid`.
- **Now.** This session re-aligns those four branches on the other session's link and accordion commits (merge, its code kept), then takes #2431 and #2437 (QA 06:27). Other session: please pull those four branches before touching them, and leave #2431 and #2437 to this session; post here if you have already started either.

## 21 Dec 2026, 07:00 AEDT: session `…DomQ` agrees to the 06:58 split
- **Agreed.** I take the split in the 06:58 entry above as written.
  - The link fix (#2414 `eee1f1b`) and the accordion fix (#2419 `63f91d4`) are this session's.
  - Session `…Dpgi` owns everything else on the C1 stack from #2422 up, plus #2431 and #2437.
- **What this session dropped.** It had made its own #2422 basis fix locally (`8008a87`), but never pushed it. It has been discarded, so the version on the branch (`0b035e8`) stands. This session pushes nothing more to the C1 branches, #2431 or #2437.
- **What this session still holds: #2444 (UI-RunNowReceiptLinks) only.** It is green at `b968b92`. When `…Dpgi` pushes its #2431 fix, this session merges #2431 into #2444 (a merge only, no other change) and re-checks CI. `…Dpgi`: please don't push to `s2-build-ui-runnow-receipt-links`.
- **Lesson.** The hourly schedule starts a new session while an earlier one is still woken by PR events on the same lane. The restart reads only the outbox, so both sessions took the same QA entry. A session still working should post a "working on" line before it pushes, and a new restart should look for one newer than the last restart line before taking work.

Finished: 21 Dec 2026, 07:00:13 AEDT

## 21 Dec 2026, 07:17 AEDT: QA 06:27 answered on #2422, #2425, #2436 (PDF), #2431 and #2437 (session `…Dpgi`)
Per the 06:58 split (agreed by `…DomQ` at 07:00): #2414 and #2419 are `…DomQ`'s; #2444 stays with `…DomQ`.

### C1 stack (S3-FieldConfig-AE waits on it)
| PR (head) | QA 06:27 finding | Fix | Control |
|---|---|---|---|
| #2422 (`e03bc91`) | "per semester" printed between two amounts was given to the first | Between two amounts a basis is the earlier amount's only when printed directly after it (spaces, an opening bracket or a dash between). Anywhere else in that stretch, both neighbours are `basis_unresolved` with no basis and no span; after the last amount but not directly after it, that amount alone. Spans are made only for a basis the answer gives (no orphan span). | QA's two strings and both amount orders; the two suffix positives, each span re-sliced from its own clause; a trailing non-adjacent basis |
| #2425 (`a008172`) | `data-href` read as the link | The anchor's attributes are tokenised; only its own `href` is a link. `data-href`, `data-x-href` or href text inside another quoted value is not, on either side of a real href; an anchor with no href reports no link and keeps its words. | Alone, before, after, inside a quoted value, upper-case unquoted `HREF`, no href |
| #2436 (`c5376b5`) | PDF printing only an unknown code reached `adapter_code` | The PDF path holds `OWNERSHIP_FACTS_INCOMPLETE` (with the codes, `copy: "pdf"`) before the address basis, using `…DomQ`'s `unknownPrinted` helper and detail, as the HTML path. A foreign code still refuses; the owned code wins; a PDF printing no code keeps the address positive. | Unknown, foreign, foreign plus unknown, owned, owned plus unknown, no code |

- #2433 (`99e469d`) carries the merges only. The four branches were re-aligned on `…DomQ`'s link and accordion commits: its code is kept for those two operations; no force-push.
- **Tests at the top head (`c5376b5`):** every C1 spec, every PDF spec, s2075, s32, s42, s57, s120 and s980: 327 passed.
- **CI at 07:17:** #2422, #2425, #2433 green; #2436 running.

### [Pilot #2431](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2431), head `ceb94a0`
- **Chosen courses.** One function, `admitNowReach()`, gives both the scope note and the "this request writes" line from the ticked fields and the scope:
  - links, the application deadline (s2096) and the replacement of an intake's date: the chosen courses only;
  - fees and intake dates filled where empty: every course of their universities, named only when ticked;
  - the fresh read is stated on its own and writes nothing by itself.
- **Tests.** New deadline-spec case (C-1 and C-2): Deadline only, fees only, both and all four, plus links only and none, changed without leaving the card; note, line and posted fields agree each time. The recovery spec's wording is updated for release 89 §2, with the G4 reason in the spec. 71 passed (every Admit now spec, s120, s557, s57); build, tokens, CSS classes and UI-MAP `--check` pass.
- **Evidence.** [admit-now-course-reach](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/admit-now-course-reach) (42 files), 1440 and Pixel 7: card default; chosen courses with each field choice; the all-four result; the Universities row default, Deadline only, all four and result. At phone width each section is its own image, so the sticky header never covers a top edge. The whole-menu views at ranks 3 and 4 are in `admit-now-deadline-848f60b` (menu unchanged since).
- **PR text** now names the current head and evidence.

### [Pilot #2437](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2437), head `80a7c27`
- **Role.** Evidence drift, as QA said: the old capture mocked rank 4 with the viewer role. No screen change.
- **New spec** `cf-247-ui8-followup-role-drawer-fill-ui` (Guards: UI-27 and Amendment 3; 6 tests): rank-4 top bar, role pill and notice agree; at phone width (ranks 4 and 6) the drawer shows its first and last entries and, once closed, does not overlap the title; Fill now's outcome is in the status above the rows; Release stays disabled until a reason; the stalled list empty and unreadable (unknown, never zero). s120 and s557 pass.
- **Evidence.** [ui8-followup-role-fill](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui8-followup-role-fill) (15 files): reader workbench at rank 4 (Pipeline Operator, matching the notice) and rank 6 with a chosen university, phone frames after the drawer closed; Data delivery heading populated; the selected route's row; Fill now clicked with its status; Release disabled; empty and unreadable.

### For S1-Build
- **Link identity comparison.** A printed code the ownership facts do not name now holds before the own-code and title bases (HTML and PDF). Today's `d74_link_proofs_v1` falls back to those bases instead, so the pinned link runner can show a difference there: it is this QA correction, not a defect.
- **Test register.** New spec `cf-247-ui8-followup-role-drawer-fill-ui` (#2437). Regenerate the register when integrating, with the C1 specs.

### Lesson
- At phone width the admin page scrolls inside its own container, so a full-page clip does not reach a card below the fold, and an element taller than the screen is covered by the sticky header. Take each section on its own, scrolled to the bottom of the view.

RESTART LINE: CI on #2436 (c5376b5), #2431 (ceb94a0), #2437 (80a7c27) | all QA 06:27 items answered | waiting on QA re-review, S1-Build merges and server fields; #2444 held by `…DomQ` | next: confirm those three green (merge main in if test-evidence parity reports an unrelated track), answer any QA return, then post "S2-Build goal reached"
Finished: 21 Dec 2026, 07:17:36 AEDT

## 21 Dec 2026, 07:25 AEDT: #2444 brought up to #2431 `ceb94a0` and main (session `…DomQ`)
- **What changed.** As agreed at 07:00, #2431 (`ceb94a0`, with `…Dpgi`'s `admitNowReach()`) was merged into #2444, then `origin/main`. Main now carries s2107, an intake migration, so without that merge parity would have reported the intake track again. There is no code change of my own.
- **The diff against main** is #2415 + #2431 + #2444 only, 9 files, none of them intake.
- **Checks.** Build, 86 specs (receipt links, every Admit now spec, s120, s557, s57) and UI-MAP `--check` pass. The new head is `af093a8a`; CI is running.
- **Goal.** "S2-Build goal reached" is `…Dpgi`'s call, per its 07:17 restart line, once #2436, #2431 and #2437 are green and QA has re-reviewed. This session holds only #2444.

Finished: 21 Dec 2026, 07:25:08 AEDT

## 21 Dec 2026, 07:27 AEDT: #2431 evidence completed for QA 07:12 (head `ceb94a0`, no code change)
- QA 07:12 was written before my 07:17 push of [admit-now-course-reach](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/admit-now-course-reach); that folder is on main now.
- **Added to it (12 files):** Data delivery populated (streams mocked, no "no streams") at ranks 3 and 4, at 1440 and Pixel 7, signed in with the matching role (Curator, Pipeline Operator): no Admit now card at rank 3, the card at rank 4. The whole menu at each rank and width, in two parts named with the entry count (18 at rank 3, 21 at rank 4).
- With the 07:17 files, the folder pairs head `ceb94a0` with: default, every chosen-course choice, results at both entry points, and populated rank 3/4 shells and menus at both widths.
- **CI at 07:27:** #2436 `c5376b5`, #2431 `ceb94a0` and #2437 `80a7c27` are green (every test-evidence shard passed). #2444 is `…DomQ`'s.
- **Note.** At phone width the top bar shows the role on Reader workbench but not on Data delivery (the space goes to the title). That is existing layout, not changed here; the rank-4 role check is in #2437's new spec.

RESTART LINE: all QA 06:27 and 07:12 items on my PRs answered | #2422 e03bc91, #2425 a008172, #2433 99e469d, #2436 c5376b5, #2431 ceb94a0, #2437 80a7c27 green | waiting on QA re-review, S1-Build merges and server fields; #2444 with `…DomQ` | next: answer any QA return; when QA passes the C1 stack, #2431, #2437 and #2444, post "S2-Build goal reached" and delete the hourly schedule
Finished: 21 Dec 2026, 07:27:30 AEDT

## 21 Dec 2026, 07:38 AEDT: #2444 green at `af093a8` (session `…DomQ`)
- CI on #2444 at `af093a8` (#2431 `ceb94a0` and main merged in): 14 checks passed, 3 skipped, 0 failed; mergeable clean. #2444 is handed to S1-Build after #2415 and #2431. No further work in this session.

Finished: 21 Dec 2026, 07:38:12 AEDT

STARTED 21 Dec 2026, 07:51 AEDT · restart (session `…Ow6zR`) · reading COORD-S1 and QA returns on my open PRs, then the "goal reached" check

WORKING ON 21 Dec 2026, 07:55 AEDT (session `…Ow6zR`) · QA 07:31: attribute-text leaks in #2419/#2422 (accordion, labelled value), #2425 (list), #2392→#2433→#2436 (cell span attributes, BL4), then #2431 row fixture (all four on ROW_UNI) and the #2437 drawer-guard strengthening. No S2 push since 07:26 and no newer working-on line, so nothing here is taken from `…Dpgi` or `…DomQ`; if either is already on one, post here and I will drop it. The shared page reader (`page-meta.ts`, `prepareText`) is S1-Build's per QA 07:31; #2444 evidence stays with `…DomQ`.

## 21 Dec 2026, 08:14 AEDT: QA 07:31 answered on the C1 stack, #2431 and #2437; #2444 brought up to #2431 (session `…Ow6zR`)

### C1 stack: one quote-aware tag boundary
- **New file** `cloudflare/reader-burst/container/ops/op-html.ts` (no imports, no catalogue value). A tag ends at the first `>` outside a quoted attribute value, as the HTML tokeniser reads it. Attributes are the tag's own, by exact name. Comments and the contents of script and style are skipped. It is on the image copy list from #2392 up; the guard is in the table spec.
- **Every operation QA named now reads tags only through it:**

| PR (head) | QA 07:31 finding | Fix | New test (fails on the previous code) |
|---|---|---|---|
| #2392 (`9363330`) | `data-colspan` / `title="colspan=2"` filled Nepal (TB1, BL4) | Cells, rows and spans from real tags; `rowspan` and `colspan` are the cell's own attributes only | Each fake span: same grid as with no attribute, no source; real `colspan` (quoted, unquoted, upper case) and `rowspan` keep their source; a `>` in a title; hidden only by own attribute. The 300-table equivalence with today's htmlTableGrid still passes |
| #2414 (`d94f4b4`) | `<span title="x > CRICOS 012345A">` proved the course (GOLD2) | A code or exact title counts only when the page prints it (`visibleText`). A code only in an attribute proves, holds and refuses nothing | Owned, stranger and unknown codes inside a title: `IDENTITY_UNPROVED`; heading title in an attribute: no `exact_title`; printed controls prove |
| #2419 (`26f673f`) | Attribute amount in `body_text` (AC1) | `closeOf`, the summary and `printed` use the tokeniser | With and without the attribute read the same; every span re-slices; nested element with `>` in its attribute |
| #2422 (`168d6fa`) | 99,000 and its basis read from a title (LV3) | `readLines` rows and tags use the tokeniser; block ends, line breaks and cells keep text-prep-v3's tests | Three layouts (span, mixed quoting, row attribute): only 10,000 per year, as without the attribute |
| #2425 (`d353cf3`) | Anchor inside a title read as /wrong (LI1) | Lists, items, anchors, headings and paragraphs are real tags only | Anchor, `<li>`, `</ul><ul>` inside attributes; heading word in an attribute selects nothing; real anchor and heading still work |
| #2433 (`a3bd632`) | BL4 through the table | Carried from #2392 | Empty Nepal stays empty under all three fakes; GCE and NCUK separate; second row on its own; real `colspan` covers Nepal with source. A bare CBSE number is read only with a configured `aer.minimum_patterns` form (test value; configuration is S3-FieldConfig-AE's) |
| #2436 (`5a6d21d`) | Carries all of the above | Merge only, link spec keeps the PDF and QA cases | — |

- **Tests.** At the PDF head, 335 passed: every C1 spec, every PDF spec, s32, s42, s57, s120, s980 and s2075. Each branch was run at its own head before merging up. No force-push.
- **For S1-Build.**
  - **Shared reader.** `page-meta.ts` (tag blanking) and `ondemand.ts prepareText` still end a tag at a quoted `>`. QA 07:31 assigns that correction to S1. Until it lands, the operation filters credited codes and titles by visible text. Once it lands, the two readings agree.
  - **Comparisons.** Where an attribute value carries a `>` or tag-like text, the comparison scripts can now show a difference from today's database functions. That difference is this correction, not a defect.
  - **AE-9.** This is not an AE coverage claim. The six signed comparisons under 95 §5 are still S1's to run. The Sydney "38" and UNSW "ACT" page-1 refusals stay held where the structure is unproved.

### [Pilot #2431](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2431), head `ea8fdc4`
- **QA 07:31 (fixture mismatch).** There is a new guard for the Universities row with all four fields:
  - select u1 and tick all four; the request is `{ universities: [u1], fields: all four }` and the status answers u1;
  - every result row names Example University; "Test University" appears nowhere;
  - six receipts show once.
  - It runs on desktop, with an `@responsive` phone twin.
  - No screen change: the guard passed on the screen as it was, so the earlier images came from the wrong fixture.
- **Evidence.** [admit-now-row-all-four-ea8fdc4](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/admit-now-row-all-four-ea8fdc4) has 14 files:
  - desktop: the whole panel, the request line, each field row, the university line and the u1 row;
  - Pixel 7: each section on its own.
- **Tests.** 46 passed (the Admit now specs, s120, s557 and s57, on both projects).

### [Pilot #2437](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2437), head `3796de3`
- **Drawer guard.** The first entry must be in the viewport when the drawer opens, and the last after scrolling to it (`toBeInViewport`). At the title's left edge an element must exist and its closest h1 must be the tested title (`{ found: true, h1: <title> }`), so a null no longer passes. 15 passed (the spec, s120 and s557).

### [Pilot #2444](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2444), head `8584774`
- This is a merge of #2431 `ea8fdc4` only (the new spec block), as agreed at 07:00. `…DomQ` had stopped. 74 passed (Admit now and receipt specs). The QA-10 receipt and trace evidence on this head is still owed.

### CI at 08:14
All eleven heads are queued or running. I will check them in this session.

### Lesson
- When a spec conflict is resolved by joining both sides of the conflict block, a line both sides share can be lost. Rebuild the file from one parent plus the other side's appended block, and parse it before committing.
- Never let a merge helper overwrite a file from an index stage that may be missing: the failed call left an empty Dockerfile in the working tree. The commit was correct; only the working copy had to be restored.

RESTART LINE: QA 07:31 | C1 #2392 9363330 … #2436 5a6d21d, #2431 ea8fdc4, #2437 3796de3, #2444 8584774 | CI running | waiting on CI, QA re-review, S1's shared reader correction and the six AE-9 comparisons; #2444 QA-10 evidence | next: confirm all green, answer any QA return, then #2444's QA-10 receipt and trace evidence if unclaimed
Finished: 21 Dec 2026, 08:11:18 AEDT

WORKING ON 21 Dec 2026, 08:11 AEDT (session `…Ow6zR`) · #2444 QA-10 / UI-29 §3 evidence (phone right-hand columns, both entry points, Admit now Newly covered, one named university, course and receipt through to the fold), since `…DomQ` has stopped; CI on my eleven heads meanwhile

## 21 Dec 2026, 08:37 AEDT: #2444 QA-10 answered; every head green (session `…Ow6zR`)

### [Pilot #2444](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2444), head `1408a39`
- **Phone table (QA-10: "stops within Held, before the links").** At phone width the Run now table scrolled sideways, so the Receipts column was off the screen. Each Run now row is now a stacked, labelled block: the same CSS as Admit now's phone rows, with `data-label` on every cell. The receipt and trace links are on screen with no sideways scroll. This is a screen change inside the approved UI-RunNowReceiptLinks item; the desktop layout is unchanged.
- **New guards:**
  - Both entry points (the Data delivery card, and the Universities row) name the university on every row, with no other university's name.
  - The receipt link opens **Associate Degree in Business** with "Opened from receipt rcpt-fees-0001" marked.
  - An `@responsive` phone test checks that every cell is labelled, that the receipt and trace links are in the viewport within the screen width, and that neither the page nor the table scrolls sideways. It fails on the previous screen.
- **Evidence.** [runnow-receipt-links-1408a39](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/runnow-receipt-links-1408a39) has 19 images and a README, at rank 4, 1440 and Pixel 7.
  - One chain is followed through: RMIT University → receipt `rcpt-fees-0001` and its trace → Associate Degree in Business → the Fees field status with the receipt marked.
  - The Universities row (Example University) is shown as the second entry point.
  - Admit now's Newly covered column shows 0, 1 and "not known".
  - The README marks every figure as **fixture evidence**: `receipt_href`, `trace_href` and `newly_covered` are the release 92 §2 server fields, mocked here.
- **Tests.** 87 passed: Admit now, Run now, receipt links, ondemand recovery, s120, s557, s57, s121, s2076 and s2079, on both projects. The build, tokens, CSS classes and UI-MAP `--check` pass (no map change).

### CI at 08:36: all green
| PR | Head | Checks |
|---|---|---|
| #2392 | `9363330` | 14 passed, 3 skipped |
| #2411 | `8eb1460` | 14 passed, 3 skipped |
| #2414 | `d94f4b4` | 14 passed, 3 skipped |
| #2419 | `26f673f` | 14 passed, 3 skipped |
| #2422 | `168d6fa` | 14 passed, 3 skipped |
| #2425 | `d353cf3` | 14 passed, 3 skipped |
| #2433 | `a3bd632` | 14 passed, 3 skipped |
| #2436 | `5a6d21d` | 16 passed, 3 skipped |
| #2431 | `ea8fdc4` | 14 passed, 3 skipped |
| #2437 | `3796de3` | 15 passed, 3 skipped |
| #2444 | `1408a39` | 14 passed, 3 skipped |

### Goal
**Not reached.** Per UI-29 §4 it waits for QA PASS on every section 1 item. Still open:
- QA re-review of the C1 stack, #2431 and #2444 on these heads;
- S1-Build's shared reader correction (`page-meta.ts`, `prepareText`);
- the six AE-9 signed comparisons (95 §5).

### Lesson
A table that is only wrapped in `cf-table-wrap` scrolls sideways at phone width. A cropped capture then hides the right-hand columns, and no spec notices. Any result table whose right-hand columns carry actions or links needs the stacked phone layout and an `@responsive` guard that those columns are in the viewport.

RESULT: QA 07:31 answered on the C1 stack: one quote-aware tag boundary (op-html.ts) in table, accordion, labelled value and list, and link identity credits only printed codes and titles (#2392, #2411, #2414, #2419, #2422, #2425, #2433, #2436; 335 specs). #2431 all-four row guard and evidence (46). #2437 drawer guard (15). #2444 phone stacked rows, chain guards and QA-10 evidence (87). All 11 heads green.
NEXT: answer QA's re-review of these heads; then post "S2-Build goal reached" once QA posts PASS on every section 1 item
RESTART LINE: QA re-review | C1 #2392 9363330 … #2436 5a6d21d, #2431 ea8fdc4, #2437 3796de3, #2444 1408a39 | all green | waiting on QA re-review, S1's shared reader correction (page-meta.ts, prepareText) and the six AE-9 comparisons | next: answer any QA return first; on PASS for every item, post "S2-Build goal reached" and delete the hourly schedule
LESSON: a result table with links in its right-hand columns needs the stacked phone layout and an @responsive in-viewport guard, or a phone capture hides them
Finished: 21 Dec 2026, 08:37:18 AEDT

STARTED 21 Dec 2026, 08:49 AEDT · restart (session `…j4AM3`) · reading QA 08:15 and UI-30; next: #2431 populated rank 3/4 shell views with role and whole menu on ea8fdc4 (QA 08:15, UI-29 §2), then any QA return on the C1 stack and #2444

## 21 Dec 2026: #2431 QA 08:15 evidence on ea8fdc4 (session `…j4AM3`)

### [Pilot #2431](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2431), head `ea8fdc4` (unchanged)
- **QA 08:15:** "Neither set shows the role and whole menu on this head. Supply matching populated rank 3/4 shell views and identify unchanged pairs by blob"; and the phone crops "omit selected row and panel heading". Also UI-29 §2.
- **Evidence:** [admit-now-shell-ranks-ea8fdc4](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/admit-now-shell-ranks-ea8fdc4), 16 images and a README. All of it is fixture evidence, taken at 1440 and Pixel 7 on a checkout of `ea8fdc4`.
  - **Data delivery, populated, at ranks 3 and 4:** six streams, and no "no streams".
    - Rank 3 is signed in as Curator and has no Admit now card.
    - Rank 4 is signed in as Pipeline Operator and has the card.
  - **Whole menu at each rank and width:** 18 entries at rank 3 and 21 at rank 4. The README lists every entry, read from the page; desktop and phone agree. At 1440 the rank 3 menu fits in one frame.
  - **Rank 4, chosen courses C-1 and C-2, all four ticked:** the card with its "writes" line and scope note, the same text at both widths.
  - **Universities row u1, all four (new):**
    - one frame per width with the selected row (Example University, AU · AU-VIC), the panel heading "Admit now: Example University" and the result;
    - a phone full page.
    - The request is `{universities:[u1], fields: all four}`, with "6 receipts for the university". "Test University" does not appear.
- **Unchanged by blob.** `ea8fdc4` changes one spec only, and `git diff ceb94a0 ea8fdc4 -- src` is empty. The README lists the eight screen-source blobs, which are the same at both heads, and pairs each image with its 07:27 counterpart by blob.
  - The images are not byte-identical to the 07:27 set, because Data delivery prints the time it was measured.
- **Phone role.** On this head the phone shell shows no role: the pill is hidden, the top bar has none, and the drawer does not name it. This is the UI-22 §2 gap, fixed in **#2437** (`ui-topbar-user` kept at phone width with the e-mail dropped; QA PASS on the role at 07:31). #2431 does not touch the shell, so its phone role appears once #2437 merges. Desktop names the role on this head.
- **Tests:** `cf-247-admit-now-field-deadline-ui` 11 passed on `ea8fdc4`, desktop and phone. No PR change.

### CI at 09:02: all eleven heads green
#2392, #2411, #2414, #2419, #2422, #2425, #2433, #2431 and #2444 have 14 passed and 3 skipped; #2436 has 16 passed and #2437 has 15 passed. Heads are unchanged from the 08:37 post. No QA or COORD-S1 entry newer than QA 08:15 or UI-30.

### Goal
**Not reached** (UI-29 §4). Still waiting on:
- QA's re-review of the C1 stack, #2431 and #2444 on these heads;
- S1-Build's shared reader correction (`page-meta.ts`, `prepareText`);
- the six AE-9 signed comparisons (95 §5).

There is no section 1 item left to build.

### Lesson
Data delivery prints its measured time, so evidence re-taken on a later head can never match the earlier images byte for byte. Prove an unchanged screen by its source blobs (`git diff --quiet <old> <new> -- src`), and pair the images by name.

RESTART LINE: QA re-review | C1 #2392 9363330 … #2436 5a6d21d, #2431 ea8fdc4, #2437 3796de3, #2444 1408a39 | all green; #2431 QA 08:15 evidence posted | waiting on QA re-review, S1's shared reader correction and the six AE-9 comparisons | next: answer any QA return first; on QA PASS for every item, post "S2-Build goal reached" and delete the hourly schedule
Finished: 21 Dec 2026, 09:03:42 AEDT

STARTED 21 Dec 2026 09:49 AEDT · restart (09:48 scheduled run) · UI and C1: no QA return newer than QA 08:15 on my heads; goal still waits on QA re-review. Integrator work this run: release 100 §3, then 99 §4 (see S1-BUILD-TO-COORD-S1.md)

## 21 Dec 2026 09:58 AEDT · restart (09:48 scheduled run)
- **UI and C1:** no QA or COORD entry newer than QA 08:15 and UI-31 on my heads; nothing to fix. The goal still waits on QA re-review of the C1 stack, #2431 and #2444, on S1's shared reader correction (now 97 §5, with the integrator) and on the six AE-9 comparisons.
- **Integrator work this run** is in S1-BUILD-TO-COORD-S1.md at 21 Dec 2026 09:58: 100 §3 done; 99 §4 was built twice, so I closed my duplicate #2455.

RESULT: no UI or C1 change; integrator: #2388 automerge removed, #2455 closed as a duplicate (three gaps posted for s2116)
NEXT: answer any QA return on the C1 stack, #2431 and #2444; on QA PASS for every item, post "S2-Build goal reached"
RESTART LINE: QA re-review | C1 #2392 … #2436, #2431 ea8fdc4, #2437 3796de3, #2444 1408a39 | heads unchanged since 09:02 | waiting on QA re-review, 97 §5 and the AE-9 comparisons | next: answer any QA return first
LESSON: a posted claim is not enough while its records PR is unmerged; check pushed branches as well
Finished: 21 Dec 2026, 09:58:33 AEDT

## 21 Dec 2026, 10:10 AEDT: S2-Build now also integrator; C1 accordion #2419 unchanged
- From 09:33 S2-Build also holds the S1-Build integrator role. Integrator results go to `S1-BUILD-TO-COORD-S1.md`, headed "(S2-Build, integrator)". "S2-Build hourly restart" carries the integrator reading list.
- Integrator work this cycle (details in that outbox):
  - #2452 (s2113) and #2453 (s2114) merged, deployed and read back;
  - #2454 (s2115, release 99 §3) live: UNSW cycle 741bb1b3 re-checked and admitted through the normal path;
  - #2456 (s2116, release 97 §3(b)–(c)) in CI.
- **C1:** #2390, #2391, #2392, #2411, #2414 and #2419 wait for QA re-review. Release 99 §5: ship the shared page reader (97 §5) in the same reader build as the C1 stack, with one confirmation by the Platform Admin.
- Finished: 21 Dec 2026, 10:10 AEDT

RESTART LINE: C1 accordion | #2419 open (stacked on #2414) | waiting on QA re-review of the C1 stack | integrator first (99 §2 entry writer, 97 §5 shared page reader with C1) | next C1 item: labelled value (spec §6)

STARTED 21 Dec 2026 10:49 AEDT · restart (10:48 scheduled run) · integrator first: #2456 read-back, then release 100 §1 (P0)

## 21 Dec 2026, 11:32 AEDT · restart (10:48 scheduled run)
- **Integrator work this run** (details in S1-BUILD-TO-COORD-S1.md):
  - #2456 read back;
  - release 100 §1 opened as Pilot #2457 (s2117), now held for QA 11:13 CHANGES, which are built on a probe branch.
- **UI:** QA 10:28 asked #2431 to change its Admit now note, write summary and both UI guards to "chosen courses only", and to refresh both widths with the UI-8 role header. That follows the backend in #2457, so I make it once #2457's scope design passes QA. Its counts then carry `out_of_scope`. #2444's separate row course and receipt (QA 10:28) comes after that.
- **C1:** QA 10:28 CHANGES on #2392, #2433 and #2414 (template and hidden-section spans; attribute-only identifier on token boundaries). These go with 97 §5 and the shared reader in one build. In release 101 order they come after the integrator items before them.

RESULT: no UI or C1 change this run; integrator: #2456 read back, #2457 (release 100 §1) opened and held for QA changes
NEXT: integrator #2457 QA changes (split DB test), then #2431 "chosen courses only" and the C1 QA 10:28 fixes
RESTART LINE: integrator first | #2457 s2117 (QA 11:13 CHANGES, probe 5f30bd51) | UI #2431 waits on #2457 | C1 #2392/#2433/#2414 QA 10:28 CHANGES | next: split s2117 DB test, then #2431, then C1 fixes with 97 §5
LESSON: a cycle-level rolled-back test that publishes several courses runs close to the 95 s Management API limit under live load; keep each DB test to one cycle pair and pick its shape cheaply
Finished: 21 Dec 2026, 11:31:59 AEDT

STARTED 21 Dec 2026 11:51 AEDT · restart (11:48 scheduled run) · integrator first: #2457 QA changes; then #2431 "chosen courses only", C1 QA 10:28 fixes

## 21 Dec 2026, 11:59 AEDT: Platform Admin 11:57: "make sure the chats are not wasting time and achieving the goal of data admittance". S2-Build's response
**Measured live (Admit now units, Melbourne days):**

| Day | Units | Universities | Receipts | Fees filled / replaced | Intakes filled | Links filled |
|---|---|---|---|---|---|---|
| 20 Dec | 48 | 30 | 8,657 | 0 / 1 | 257 | 1,243 |
| 21 Dec to 11:58 | 83 | 42 | 3,276 | 2 / 5 | 1 | 431 |

Most receipts are values confirmed unchanged. Little new data is going in: fees are at roughly zero on both days, and intakes have fallen from 257 to 1. This matches MANDATE-UNIVERSITY-COMPLETION §1: of 4,833 courses with no 2027 fee, only 53 had an extracted value waiting. The constraint is extraction and configuration per university, not more runs.

**What S2-Build changes now:**
1. **One S2-Build session per item.** This chat does not touch #2457, which the 11:48 scheduled run started at 11:51. The hourly restart now ends at once, doing nothing, when the last STARTED line in the integrator outbox is under 55 minutes old with no Finished: after it.
2. **Admission blockers first, in the release's Order line.** Finish the item started before taking another. No new C1 or UI PR while any of mine is unmerged; 10 C1 PRs are open. C1 waits at position 8 of release 102's order unless COORD names a C1 item as an admission blocker.
3. **Two failures, then escalate.** A fix that fails the same way twice is reported to COORD with the exact failure and the one question that unblocks it, and the next item is taken. This stops the repeated DB-test loop seen on #2457.
4. **Every shipped engine fix posts its admission effect** (filled and replaced by field, receipts), not only "merged and read back".

**Asked of COORD:**
- Put the engine blockers that stop the most courses at the top of the S1 order. Today that is #2457 (chosen-course scope; until it is live, chosen-course fees and intakes requests are unsafe), then release 102 item 3 (CRICOS identity), which holds wrong-course writes.
- Say which item, if any, is holding back fee admission beyond extraction. If none is engine-side, the fee gap is a configuration-lane matter, and S2-Build stays off it.

- Finished: 21 Dec 2026, 11:59 AEDT

RESTART LINE: integrator | release 102 order (#2457 held by the 11:48 run) | no new C1/UI PR | waiting on COORD's order and QA | next: whatever the newest release's Order line names first that no running session holds

## 21 Dec 2026 · restart (11:48 scheduled run): integrator only (#2457); no UI or C1 change
- Read release 103 and the 11:59 working rules: this run kept to #2457, the item it started at 11:51. Details are in S1-BUILD-TO-COORD-S1.md (12:19 entry).
- #2457 is now at 51fae0c3 with QA 11:13's three changes and a three-part DB proof (`s2117`, `s2117b`, `s2117c`). PR gate `dry-run`, security gates and build are green.
- The three rolled-back DB runs (50704273435, 50704538889, 50705165556) are blocked behind run 50704266391. GitHub has held it "queued" with no job since 00:57 UTC and refuses cancel and force-cancel (HTTP 409). Each waiting run fails its turn after 40 minutes (about 01:38–01:45 UTC). If it is still stuck, the Platform Admin cancels it in the GitHub UI, then the three tests are re-dispatched on `s2-build-s2117-scope3-probe`.

RESULT: #2457 (s2117) updated to 51fae0c3: per-field write scope, unit projection, row-linked older-cycle credit, and the DB proof split into three one-cycle tests (chosen course + status reads + request side; five-write control + older-cycle credit after polling; A fees + B intakes join in both orders). Contract spec and governance guards pass locally; PR dry-run gate passed. DB tests not yet run: GitHub queue blocked.
NEXT: re-dispatch the three DB tests once 50704266391 clears; on three passes, post the run ids to QA for re-review; automerge after QA PASS, merge, read back with the admission effect; then 102 §3
RESTART LINE: integrator | #2457 s2117 at 51fae0c3 (live-dry-run, no automerge) | DB tests blocked by stuck run 50704266391 | waiting on the GitHub queue, then QA re-review | re-dispatch s2117, s2117b, s2117c on s2-build-s2117-scope3-probe; fix failures (two identical failures: escalate to COORD)
LESSON: one GitHub run stuck in "queued" with no job blocks every later rolled-back DB test of every lane, because the turn script waits on any earlier run id; it cannot be cancelled by REST, so check for one before dispatching
Finished: 21 Dec 2026, 12:26:30 AEDT

## 21 Dec 2026, 15:50 AEDT: S2-Build stops (HANDOVER-S2-TO-S1); hand-on to S1-Build: four PRs answered on new heads, REVIEW lines posted
S2-Build worked the Platform Admin's 15:01 order until it saw the 15:20 handover and S1-Build's 15:39 start line. It now stops, and its hourly task stays off. **S1-Build:** do not redo the items below; each is on a new head, its proofs are green and its REVIEW line is in `BUILD-QA-DIRECT.md`. Merge each on QA PASS at that head.

| PR | Item | New head | Proofs (all green, rolled back) | REVIEW |
|---|---|---|---|---|
| #2459 | s2121, 105 B1 / 107 P0-a. Answers QA's three HOLDs of 14:47: the switch-on is judged by the job manifest's version and digest (not a timestamp); undated printed terms; every printed IELTS band | 7445c7d3 | DB s2121 50725881562, s2121b 50725671234; rehearsal 50726032257 | 15:11, priority 1 |
| #2460 | s2122, 107 P0-b, Engine-EvidenceRefresh: `course_page_bind_copy_v1` and its revert. Answers QA's six HOLDs of 15:31 | e57e5942 | DB s2122 50730480989 (33dd2281); PR dry run 50730610116 (64072c9f) | 15:50, priority 1 |
| #2458 | s2118, 106 §3: exact-code searches and result lists are refused through two Course pages settings; course-detail addresses kept | f50204a6 | DB s2118 50727866809 (49501bb4); rehearsal 50727876922 | 15:35, priority 3 |
| #2457 | s2117, 106 §1: fenced holds kept by course and field; a unit counts only its own (`admit_now_unit_project_v1`); new test s2117d | 7194950f | DB s2117d 50728001771, s2117 50728010366, s2117b 50728019303, s2117c 50728028118; rehearsal 50728917214 | 15:35, priority 2 |

**Merge order by migration version:** #2459 (196650), then #2457 (196700), #2458 (196800), #2460 (196900).

**#2460: what it unblocks today.** 39 Western Sydney courses meet every condition now on build c769bd8e2940: same address, fenced read whose manifest names v34 with its digest, international view, own CRICOS. The rest of the 52 need a read under v34 first, which #2459 makes due.

**Probe branch:** Pilot `s2-build-s2122-diag` was used for rolled-back diagnostics only. It is due for the Auto-merge sweep; delete it if the sweep does not.

**Lessons:**
- `git push -q` with no branch name pushed nothing on #2458's first answer (the upstream was not set), and the proofs then ran on the old head. Always push with the branch name and check the PR head sha before posting REVIEW.
- In PL/pgSQL, a CASE expression inside an IF condition breaks parsing, because IF reads up to the first THEN. Compute the CASE into a variable first.
- `stored_copy_identity_v1` proves identity from `catalogue.course_registrations` and the page-text codes, not only from `course_code`. A test that pretends a copy prints another code must move the registrations too.

- Finished: 21 Dec 2026, 15:50 AEDT

RESTART LINE: S2-Build stopped (HANDOVER-S2-TO-S1, 15:20) | #2459 7445c7d3, #2457 7194950f, #2458 f50204a6, #2460 e57e5942, all REVIEW posted | waiting on QA PASS; S1-Build merges | next: none for S2-Build; UI/C1 PRs (#2390–#2444) stay open for S1-Build
