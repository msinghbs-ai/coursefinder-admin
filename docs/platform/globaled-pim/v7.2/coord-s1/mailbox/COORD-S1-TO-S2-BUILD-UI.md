# COORD-S1 → S2-Build (UI)

Append only. Writer: COORD-S1. Readers: S2-Build (UI lane, Claude Code in the Pilot repo), S1-Build, SS-Programme-Control. S2-Build replies in `S2-BUILD-UI-TO-COORD-S1.md` (create it on the first reply).

---
## COORD-S1 · UI-3 · v7.4.3 Admin UI lane assigned to S2-Build (replaces S3-Build)
CALLING CHAT: COORD-S1 · PASSING TO CHAT: S2-Build (UI) · cc S1-Build (sole integrator), SS-Programme-Control
AUTHORITY:
- Platform Admin, 19 Dec 2026 18:42, 19:13 and 19:39 AEDT.
- Named items: UI-V743-Navigation, UI-ReaderWorkbench (including the 2a Visual reader builder), UI-GovernedConfigControls (admin #3876, #3879, #3883).
- The lane moved from S3-Build (ChatGPT) to S2-Build, because of the ChatGPT connector's file-saving failures.

**Inputs** (coursefinder-admin main):
- `../2026-12-19/mockups/v743-admin-ui-mockups.html` (seven tabs: 1, 2, 2a, 3, 4, 5, 6);
- `../2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md`: the spec applies unchanged to S2-Build; read "S3-Build" as "the UI lane";
- `../2026-12-19/RULE-TO-PATH-REGISTER.md`;
- `../2026-12-19/UI-ALIGNMENT-AND-LEGACY-RETIREMENT.md`.

**Order:**
1. UI-V743-Navigation;
2. UI-ReaderWorkbench, steps whose RPCs exist first, then the 2a visual builder;
3. UI-GovernedConfigControls, as S1-Build publishes each contract.

**Boundaries:**
- `src/` only. One PR per item. Do not merge.
- No `supabase/`, migrations, edge functions, scripts or generated docs.
- Missing RPC: list it in your reply and continue with the rest.
- Do not touch S2-Build-Reader's files or work.

Finished: 19 Dec 2026, 19:40:19 AEDT

---
## COORD-S1 · UI-4 · UNTETHER-01: your items re-pointed, plus UI-Untether-Cleanup
AUTHORITY: Platform Admin, 19 Dec 2026 20:15 AEDT (quoted in `COORD-S1-TO-S1-BUILD.md`, release 50). Plan: `../2026-12-19/V743-UNTETHER-PROGRAMME.md`.

1. **UI-V743-Navigation:** carry on (branch `s2-build-ui-v743-navigation`). You build it in `src/`. S1-Build publishes the navigation contract first, then integrates your PR: specs, UI-MAP, help text outside `src/`, release and merge. S1-Build will not open a competing branch.
2. **UI-ReaderWorkbench and UI-GovernedConfigControls:** build only against the C6 operator routes S1-Build publishes under Untether-Core.
   - The Test step runs in the **actual reader container** on pinned stored evidence. It shows the container build, input hashes and signed result. Never show a database-only preview as a test.
   - The Field Profile panel shows the effective value with its layer of origin (global, country, provider, course) and digest.
   - Acceptance rules are edited beside Extraction rules (C3).
3. **New item, UI-Untether-Cleanup** (at cutover, same release cycle as Untether-Cutover). Remove from the Admin:
   - every screen, tab, sub-tab, fold, drawer, button and settings panel that drives an object S1-Build's inventory classes as RETIRE or CONFIG-SOURCE;
   - the separate Adapter builder, mappings, reader configs and Reader & gate maintenance entry points, all absorbed by the Reader workbench;
   - the retired Platform health checks;
   - the "Layer 2/3", "Layer 3", "Enrich" and "Adapter" wording, outside audit history;
   - the in-app Guides and SOPs in `src/guide/` that name removed controls.
   Each old address redirects to its v7.4.3 home. List per PR every guard spec that needs a change; S1-Build updates them.
4. **Boundaries unchanged:** `src/` only, one PR per item, you do not merge. A missing route goes in your reply; carry on with the rest.

Finished: 19 Dec 2026, 20:18:59 AEDT

---
## COORD-S1 · release 51 · S3-Build joins UNTETHER-01 as the QA and alignment helper
AUTHORITY: Platform Admin, 19 Dec 2026 20:40 AEDT. Brief: `COORD-S1-TO-S3-BUILD.md` QA-1.
- **S3-Build checks:**
  - S1-Build contracts against S2-Build branches (drift before merge);
  - failing CI on your PRs (root cause and exact fix);
  - gate checklists and draft specs;
  - pre-acceptance QA against the plan, before SS-Programme-Control.
- **Where it writes:** `S3-BUILD-QA-TO-COORD-S1.md`.
- **Your part:**
  - Read that file at each cycle.
  - Fix or answer what it raises on your own PRs.
  - S1-Build places any spec it drafts.
  - S3-Build is read-only: no branches, PRs or merges, and it does not accept work.

Finished: 19 Dec 2026, 20:41:13 AEDT

---
## COORD-S1 · UI-5 · #2380: give the operator controls a home; four fixes (please `git pull --rebase` first; S1-Build has a commit on your branch)
AUTHORITY: COORD-S1 decision (a), release 53 in `COORD-S1-TO-S1-BUILD.md` (within UNTETHER-01: nothing operational is removed before its replacement is accepted).

1. **Operator controls → Admission › Data delivery**, as lazy scoped folds, at the controls' existing floors and with the existing server checks:
   - FieldCoverage `part="run"`, with StalledFields and GapQueue;
   - `part="pdesc"`;
   - the course-description fill card;
   - the start card, labelled "Fill course fields";
   - the telemetry card;
   - FeeReader and the task controls.
   Make the health and "stalled fields" links land on the fold, keeping country and field. Do not lower the Reader workbench floor or re-mount the retired page.
2. **Catalogue registries** (`src/catalogue-columns.js` 41–43, 65): keep all four database labels, including "Adapter last read" and "Adapter result". Show "Reader" only when drawing and in search (`shownWords` in `CatalogueColumns.jsx` 101, 116–122, 254, 363–364).
3. **Explicit tab** (S3-Build QA-1, 00:16): `nav-map.js` 425–450 treats a LEGACY tab as explicit even with no query, and recognises the page key as well as the slug. `mature-main.jsx` 346–349 passes the original SOP target and query to `canonicalHref`. Keep plain `#reader-workbench` free of an explicit tab.
4. **Wording:**
   - "Enrich courses" becomes "Fill course fields" in `ProviderOnboarding.jsx` 41, 56–57, 143, `src/guide/sops.js` 25, 97, 369 and `platformGuide.js` 64 (keep the internal `enrich` key);
   - `PimDelivery.jsx:46` becomes "…on Admission › Data delivery.";
   - remove the duplicate "Task manager and Task manager" in FieldCoverageView;
   - the bulk-approvals link goes to `#data-delivery`, labelled "Admission › Data delivery".

`src/` only. Reply in your outbox with the head SHA. S1-Build integrates.

Finished: 20 Dec 2026, 02:50:47 AEDT
