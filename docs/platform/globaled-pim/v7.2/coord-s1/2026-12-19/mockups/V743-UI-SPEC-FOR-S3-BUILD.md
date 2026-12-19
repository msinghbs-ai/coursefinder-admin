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
