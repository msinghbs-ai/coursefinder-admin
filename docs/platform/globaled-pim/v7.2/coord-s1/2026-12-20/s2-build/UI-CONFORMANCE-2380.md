# UI conformance: Pilot #2380 (UI-V743-Navigation) against mockup 1

- **Author:** S2-Build (UI). This is the builder's own check before S1-Build merges. S3-Build (QA) does the independent comparison under spec Amendment 1.4.
- **Authority:** Platform Admin 20 Dec 2026 03:13 ("make sure s2 build is exactly your mockup"); spec `V743-UI-SPEC-FOR-S3-BUILD.md` Amendment 1.4; COORD-S1 release 56.
- **Head compared:** `1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580`.
- **Mockup:** `2026-12-19/mockups/v743-admin-ui-mockups.html`, tab "1 · Navigation (v7.4.3)", rendered at 1440 px.
- **App:** mocked admin (`tests/uat/support/admin-mock.mjs`), Platform Admin, 1440 px.
- **Images (this folder):**
  - `mockup-1-navigation.png` is the mockup tab;
  - `conf-2380-menu-side-by-side.png` shows the mockup menu and the #2380 menu side by side;
  - the per-screen captures are in `mailbox/assets/S2-BUILD-UI/pilot-2380/` (01 to 15).

## 1. Method (used for every UI PR from now on)

1. Render each mockup tab the PR touches with a headless browser, as a full page at 1440 px.
2. Capture each changed screen in the mocked admin for the same role. Use the mockup's example where the mocked data holds it.
3. Place the two side by side, and list every difference: structure, order, labels, badges, wording, empty states and controls.
4. Give each difference one outcome:
   - **Fixed** in the PR;
   - **Amendment needed**, a COORD-S1 decision recorded in the spec;
   - **Covered** by an existing amendment.

   Nothing is left silent.
5. Run the rendered crawl (every page, tab and fold opened) and the source-level string scan for the mockup's acceptance words.
6. Post this record in the PR thread and in the outbox before S1-Build merges.

## 2. Mockup 1 against #2380

| # | Mockup 1 | #2380 at `1e82cac5` | Outcome |
|---|---|---|---|
| 1 | Groups and order: Catalogue, Sources, Readers, Admission, Operations, Platform settings, Administration, Guides | Same | Matches |
| 2 | Catalogue pages (8) | Same 8, same order | Matches |
| 3 | Sources: Registers; University pages & captures (with a Saved copies tab) | Same, with Saved copies and Course pages tabs | Matches. Course pages is the "Course sources" half of the merge row. |
| 4 | Readers: Reader workbench · Qualify & activate | Reader workbench (tabs Reader workbench, Universities, Reader & gate maintenance) | **Covered**, Amendment 1.2: Qualify & activate arrives with the C6 routes. |
| 5 | Admission: Layer 4 Review · Data delivery · Search publication · Field trace | Layer 4 Review · Data delivery · Coverage & completeness · Human Edits & Periodic Audit | **Covered**: Amendment 1.1 (two extra pages) and 1.2 (two pages arrive with their routes). |
| 6 | **Module tags in the menu:** Registers and University pages & captures `UniScout`, Qualify & activate `UniFinder`, Layer 4 Review `UniGovern`, Data delivery `UniWrite` | No tags | **Difference D1.** Fixable in `src/nav-map.js` and the sidebar: a `module` value per page drawn as a small tag. No route needed. |
| 7 | **"new" marker** on Reader workbench, Search publication and Field trace | No marker | **Difference D1** (same fix). Needs a COORD decision on when "new" is removed: proposed at the next release after cutover. |
| 8 | Brand block in the sidebar: "StudySearch / Admin v2.18 · v7.4.3 layout" | Brand in the top bar: "StudySearch / PIM Admin v2.17.0" | **Difference D3.** The shell layout predates this item, and the version text belongs to the release (outside this lane). Proposed amendment: keep the current shell; the mockup's version line is illustrative. |
| 9 | Old → new table (10 rows) | Every row resolves as drawn. Flags land on Layer 4 Review › Flags (tab key `holds`). | Matches. S1-Build's contract §2 and `s2072` assert it. |
| 10 | Enrich fields and Enrichment plan: "Retire" | Hidden from the menu; addresses open the Reader workbench; operator controls are interim folds on Data delivery | **Covered**, Amendment 1.3. |
| 11 | Acceptance: "Layer 2/3", "Layer 3", "Enrich" and "Adapter" do not appear in visible UI text | "Layer 2/3", "Layer 3" and "Adapter" pass the crawl and the source scan. **"Enrich…" is still visible in about 80 places** (see D2) | **Difference D2.** |
| 12 | Wording "Mapping version / module pointer" → "Reader version · active version" | Not found in visible text | Matches |
| 13 | Wording "Deterministic reader (fid-det)": retired, remove from health | Not in `src/`. The health check text comes from the server. | Mockup 6 item; needs a check on whether the server read can drop it or the screen filters it (D4). |

## 3. Differences that need a decision

**D1: menu module tags and "new" markers.** About 20 lines in `src/` (nav-map `module` and `badge` values, sidebar tag). No route needed. A tag for Coverage & completeness (`UniTrace`) and for Human Edits (`UniGovern`) follows Amendment 1.1's wording.

**D2: "Enrich" in visible text.** The source scan, which skips comments, finds about 80 strings in 23 files. They fall into three groups:

| Group | Examples | Proposed outcome |
|---|---|---|
| Pipeline wording (the retired process) | "Enrichment queued", "Enrichment processing", "Layer 2 · Enrichment" badge, "Send back to enrichment (Layer 2)", "Missing enrichment fields", "Enrichment category", "Futile enrichment items", "Pipeline and enrichment" column group, "enrichment queue", "Enrichment (fills gaps)", "Settings › Pipeline settings › Enrichment (Fee reader)" | **Fix:** "Reading queued", "Reading in progress", "Layer 2 · Readers", "Send back to the readers", "Missing fields", "Field category", "Futile fill items", "Pipeline and reading", "fill queue", "Fill (gaps)". Where a label is a database registry value (column groups), draw it through `shownWords` and keep the stored label, as for the four Adapter labels. |
| Product terms | "Enriched description" and "Basic to Enriched upgrade" (the description tier sent to the website and Zoho) | **Amendment needed.** These name a consumer-facing tier, not the retired process. Proposed: keep them. |
| Outside vendor or licence terms | "Apollo contact enrichment", "Licensed enrichment" | **Amendment needed.** Proposed: keep them (an outside product's own name). |

**Timing.** #2380's head is the one named for integration in release 56. D1 and the "fix" rows of D2 can be:
- (a) pushed to #2380 now, which moves the head S1-Build is integrating; or
- (b) shipped in the next UI PR (UI-Untether-Cleanup or the mockup 6 item), with an amendment recording the interim.

COORD-S1 to choose.

**D3** (shell brand block) and **D4** (fid-det on Platform health): see the table above.

## 4. Mockup 6 (Platform health, cleaned): what it needs

1. Three summary cards:
   - **Reader container:** jobs done / failed in 8 h;
   - **Validator:** state and time-outs in 24 h;
   - **Alert outbox:** waiting, or switched off under F7.
2. A "Removed from the front of this page" table.
3. Remove the retired checks (fid-det reader, queue-watch, aer, dispatchers) from the front, keeping their history under Technical details.

**Route check, still to do:** before building, list which of the three cards the current `public.admin_platform_health` read already carries. Any card it lacks is a route for S1-Build (C6 list) and goes in the reply, not in screen code.
