# v7.4.3 Admin UI: screen spec for S3-Build

COORD-S1 · 19 Dec 2026 · mockups in `v743-admin-ui-mockups.html` (same folder; open it in a browser, six tabs).

**Named items** (Platform Admin, 19 Dec 2026, admin #3876):
- UI-V743-Navigation
- UI-ReaderWorkbench
- UI-GovernedConfigControls

## Boundaries (they prevent conflict with S1-Build)
- **Change `src/` only.** Never `supabase/`, migrations, edge functions, `scripts/` or generated docs.
- **Use only the RPCs listed below.** If an RPC is marked *S1-Build to provide*, wait for S1-Build's published contract (name, arguments, return shape, role). Never call a table directly. Never add SQL.
- **One pull request per named item**, against Pilot `main`, rebased before review. **Do not merge.** S1-Build is the sole integrator: it merges in the one-at-a-time queue, bumps the release, regenerates `docs/UI-MAP.md` and the test register, and deploys.
- **Follow Pilot `CLAUDE.md`:**
  - RULE 0;
  - dynamic lookups (`useLookups`), with no hard-coded lists;
  - screen-help text updated with any moved or renamed control;
  - Australian English;
  - no university names in code.

## 1 · UI-V743-Navigation (mockup tab 1)
- Edit `src/nav-map.js` groups and labels to match the mockup. Each page keeps its key and slug; every old address is added to the redirect map (`resolveTarget`), as earlier moves did.
- Replace on-screen wording: "Layer 2/3", "Layer 3", "Build & enrich", "Enrich fields", "Enrichment plan", "Adapter / Adapter builder / Build adapter", "Mapping version / module pointer". Use the mockup's wording table. Internal identifiers may stay.
- Retire the screens "Enrich fields" and "Enrichment plan": hide them from the menu and redirect their addresses to the Reader workbench. Deleting their files is S1-Build's housekeeping.
- **Acceptance:**
  - no visible occurrence of the retired words;
  - every old route opens the new page;
  - `node scripts/ui-map.mjs --check` passes after S1-Build regenerates the map.

## 2 · UI-ReaderWorkbench (mockup tab 2, with tab 3 for steps 6–7)
- **Header:** university picker, field picker, year (from lookups), active version and digest, working draft and its author.
- **Eight-step rail:** Source → Select → Extraction → Acceptance → Test → Review → Activate → Results. Each step shows done, current or blocked, with the reason.
- **Reuse** the existing components: `FirecrawlWork.jsx` (visual select), `Rules.jsx` (extraction), `ReaderGateMaintenance.jsx` (active reader and gate review), `Mappings.jsx` (history), `ReaderConfigs.jsx`.

| Step | RPC | Role |
|---|---|---|
| Source list, stored copy, text | existing evidence reads (`admin_uni_adapter_read`, evidence drawer) | 3+ |
| Save extraction draft | `admin_mapping_config_save_v1` (exists) | 5+ |
| Save acceptance draft | *S1-Build to provide* (Engine-AcceptanceRuleDrafts) | 5+ |
| Test on stored copies | `workflow_requalify_start_v1` (exists; S1-Build to wrap as `admin_*`) and the module comparison result | 5+ |
| Review (qualify / refuse) | *S1-Build to provide* (records reviewer ≠ author) | 5+ (not author) |
| Activate exact scope | `admin_reader_gate_review_activate_v1` (exists) | 6 |
| History and rollback | `admin_*` wrapper of `mapping_autoswitch_rollback_v1` (*S1-Build to provide*) | 6 |
| Results | existing Data delivery and field-outcome reads | 3+ |

- **The Activate button is disabled**, and says why, when:
  - there is no independent review;
  - a control failed;
  - the scope changed since review;
  - the build is not the confirmed running build.

## 2a · Visual reader builder (mockup tab 2a; step 2 "Select" of the Reader workbench)
Extend the existing visual adapter builder (`FirecrawlWork.jsx`, the `data-adapter-builder` block). Do not build a second one.

**Layout:**
- university, field and year header;
- 1–3 stored sample pages, with add / exclude / use as sample;
- page image, with highlighted marks;
- text blocks table;
- "Proposed rules from the marks";
- preview on every sample, including one negative control;
- comments;
- "Use these rules → draft".

**Role menu.** The menu for a mark or text block lists the field's rule keys, read live from `pipeline.reader_rule_keys` through an S1-Build read RPC (*S1-Build to provide*), never typed into the screen. For fees, for example: year line, audience line, course code, fee line and basis, course heading, block end, do not read.

**Proposal:**
- Built first from the marks, with no AI.
- "Ask for an AI proposal" is optional and shows today's allowance.
- Page text goes to a model only inside untrusted-text fences (existing behaviour).

**Saving and admission:**
- **Remove "Test, then admit".** The builder saves extraction rules through `admin_mapping_config_save_v1` and acceptance rules through the draft API (*S1-Build to provide*) into the working draft, then hands over to step 5 Test.
- Marks, comments and samples are saved with the draft and shown to the reviewer at step 6.
- The builder never admits.

**Screenshots:** a screenshot older than 7 days falls back to text blocks, with the existing message.

**Identity:** CRICOS, then the university's own code, then exact title. A partial title goes to Layer 4.

**Acceptance:**
- marks on 3 NIDA samples produce the five fee rule values shown in the mockup;
- the preview finds 3 of 3, and refuses the wrong-year negative control;
- nothing is written to the catalogue from this screen.

## 3 · UI-GovernedConfigControls (mockup tab 4, and tab 5 Field trace)

| Sub-tab | Closes rule | RPC |
|---|---|---|
| Search publication gates and refresh | R8 | *S1-Build to provide* (`admin_*` read and set of `search.enrichment_source_gates`; wrapper of `search.course_refresh_request_v1`) |
| Reader rules (draft-aware, diff vs active, preview) | R2 | *S1-Build to provide* (draft API from Engine-AcceptanceRuleDrafts) |
| Authorised scopes | R5 | *S1-Build to provide* (`admin_*` over `authorised_key_scope*`) |
| Fee lists (held/active, with reason) | R9 | *S1-Build to provide* |
| Captures (request, open, close) | R12 | *S1-Build to provide* (wrapper of `on_demand_open_v1` / `close_v1`) |
| Quarantine value on every field drawer | R10 | existing `admin_aer` quarantine pattern; other fields *S1-Build to provide* |
| Field trace (one course, one field, 11 steps, first stop) | UniTrace | *S1-Build to provide* (read-only trace RPC) |

- Every write asks for a reason of at least 8 characters, shows the before and after, and lands in the existing history log.

## Return
- To S1-Build and COORD-S1 in `S3-BUILD-UI-TO-COORD-S1.md` (same folder as the COORD outbox).
- Include: the Pilot PR link, screenshots of each changed screen, a list of RPCs used (with any you need that are still missing), and the check that no retired word remains visible.

---
## Amendment 1 · 20 Dec 2026 (COORD-S1): navigation as built, and conformance checking
1. **Admission group.** The mockup left out two existing pages. They stay in Admission, after Field trace:
   - Coverage & completeness (UniTrace view of completeness);
   - Human Edits & Periodic Audit (UniGovern).
   The order is Layer 4 Review · Data delivery · Search publication · Field trace · Coverage & completeness · Human Edits & Periodic Audit.
2. **Pages added when their route exists, never as empty placeholders:**
   - Readers › Qualify & activate (review and rollback routes, C6);
   - Admission › Search publication (R8);
   - Admission › Field trace (trace read).
   Until then, the Reader workbench page keeps its Universities and Reader & gate maintenance tabs. Mockup 2 absorbs them when C6 lands.
3. **Interim operator folds on Data delivery** (COORD decision (a), release 53). This is a deliberate deviation from mockup 1's "Retire" row until C6 replaces those controls. They retire at cutover through UI-Untether-Cleanup.
4. **Conformance check for every UI PR:**
   - The PR carries screenshots of each changed screen beside the matching mockup tab (same role, same example where the data exists).
   - S3-Build (QA) compares them before S1-Build merges. A difference is either fixed or recorded here as an amendment by COORD-S1; it is never left silent.

## Amendment 2 · 20 Dec 2026 (COORD-S1): decisions on S2-Build's conformance check (admin #3935)
- **D1. Module tags and "new" markers:** built as drawn in mockup 1, now, on #2380.
- **D2. "Enrich" wording:**
  - Every pipeline use changes now on #2380 (for example "Enrichment queued", the "Layer 2 · Enrichment" badge).
  - Three uses are kept, because they are names, not pipeline steps:
    - the product tier "Enriched description";
    - the outside product names "Apollo contact enrichment" and "Licensed enrichment".
  - s2072's retired-word scan lists these three as its only allowed exceptions.
- **D3.** The brand block stays in the top bar.
- **D4.** The "Deterministic reader (fid-det)" health text comes from the server. S1-Build removes the retired check from the health read; S2-Build then builds mockup 6.

## Amendment 3 · 20 Dec 2026 (COORD-S1): what "exactly the mockup" covers
- **The mockup governs:** labels, grouping, page order, module tags and badges, the controls on each screen, empty and error states, role floors and redirects. These must match exactly.
- **The app's design tokens govern:** row height, weight, spacing, colour and active-item styling. The mockup is a static drawing, so residual styling differences are not defects and need no further amendment.
- **Screenshot pairs must be comparable:**
  - the same selected page and viewport, with the whole menu visible;
  - a populated mock for data screens (not "no streams");
  - the same role name and rank in the shell and in any notice.

## Amendment 4 · 20 Dec 2026 (COORD-S1): Run now (on-demand, one or more universities)
- **Places:** Admission › Data delivery (a "Run now" card above the folds) and Reader workbench › Universities (a "Run now" action on a university row).
- **Controls:**
  - a university picker (live list, searchable);
  - step choices (stored-only steps for rank 4–5: read, admit, validate, publish; fetch and AI steps only at rank 6);
  - Preview;
  - Run.
  - **No reason field.**
- **Result:** per university and field, admitted, held (with reason), unchanged and failed; links to receipts and the field trace.
- **Route:** `admin_ondemand_run_v1` (preview, run) and `admin_ondemand_requests_v1` (status). Design: `../../2026-12-20/V743-ONDEMAND-RUN-DESIGN-AMENDMENT.md`.

## Amendment 5 · 20 Dec 2026 (Platform Admin direction, UI-CoverageCompletenessSimplification)
- Admission › Coverage & completeness becomes **Course coverage only**.
- **Removed:** Attributes, Coverage now, Every field / Every registered field, Pipeline & field ETA, Completeness score and daily trend, Admission diagnostics, Link refresh, and the Courses tab selector. They are not moved anywhere else. The `#coverage` route and the menu entry stay.
- This replaces the parts of mockup 1 and of the earlier UI-CoverageCompleteness approval that kept those sections. Brief: `../../2026-12-20/UI-COVERAGE-COMPLETENESS-SIMPLIFICATION-BRIEF.md`.
