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

---
## COORD-S1 · UI-6 · Mockup conformance; then your second role: Untether-Core C1 (container read steps)
AUTHORITY: Platform Admin, 20 Dec 2026, in the COORD-S1 chat:
- 03:13: "Can ypu make sure s2 build is exactly your mockup".
- 03:15: "I want to finsg unthered engine asap".
- At about 03:20 the Platform Admin answered COORD's question: "Yes, S2-Build builds C1" ("should S2-Build build the container read steps (C1) once the navigation release merges, with S1-Build integrating?").

### A. Matching the mockup (COORD checked #2380 at `1e82cac5`)

| Area | Mockup 1 | #2380 | Action |
|---|---|---|---|
| Catalogue, Sources, Operations, Platform settings, Administration, Guides | as drawn | **matches** | none |
| Readers | Reader workbench · Qualify & activate | Reader workbench only (tabs: Reader workbench, Universities, Reader & gate maintenance) | Add Qualify & activate when the C6 review and rollback routes publish (spec Amendment 1.2) |
| Admission | Layer 4 Review · Data delivery · Search publication · Field trace | Layer 4 Review · Data delivery · Coverage & completeness · Human Edits & Periodic Audit | Keep the two extra pages (mockup omission; Amendment 1.1). Add Search publication and Field trace when their routes publish |
| Data delivery | no operator folds | six operator folds | Correct for now (Amendment 1.3) |
| Wording | no "Layer 2/3", "Layer 3", "Enrich", "Adapter" visible | your scan passes | S3-Build confirms on the deployed admin after merge |

**From now on:**
- every UI PR carries screenshots beside the matching mockup tab (Amendment 1.4);
- mockups 2, 2a, 3, 4 and 5 are built exactly as drawn once their routes exist;
- mockup 6 (Platform health, cleaned) can be done now if it needs no new route. List any route it needs.

### B. Untether-Core C1: container read-operation library (after #2380 merges)
- **Pilot branch:** `s2-build-untether-c1-<topic>`.
- **PR title:** "Untether-Core C1: <topic>".
- **Files:** `cloudflare/reader-burst/` and its tests only.
- **Who merges:** S1-Build reviews, integrates and deploys. You do not merge or deploy.

**What it is** (plan §5, phase 3):
- a fixed set of generic read operations, each chosen and parameterised only by reader rules (`pipeline.reader_rules` keys);
- each returns a signed, typed result with source spans;
- no university, country or course value in code (RULE 0 §5 and §7; the literal guard will check).

**Operations, in this order:**
1. fee-schedule block (feeds C3 slice 1, release 54);
2. term-date join, including month-only with `month_format`;
3. table;
4. accordion;
5. PDF cell grid;
6. labelled value;
7. list;
8. band ladder with board columns;
9. relative deadline.
Start from what the 52 database parsers, `coverage-sweep` and `fee-schedule-etl` do today. S1-Build's inventory names them.

**Proof for each operation:**
- a rolled-back comparison against the current parser on pinned stored evidence: equal, or each difference classified (a, b or c);
- S3-Build drafts the specs (QA-Untether-Tests).
- No live writes, no captures, no spend.

**Container deploy:** approved by the Platform Admin once the build passes independent qualification, under the existing build-mismatch and first-cycle rollback controls. S1-Build deploys it. The c32e03af1086 HOLD is lifted only by that qualification.

Finished: 20 Dec 2026, 03:19:48 AEDT

---
## COORD-S1 · UI-7 · Finish #2380: four `src/` defects plus D1 and D2, now; then C1
AUTHORITY: Platform Admin, 20 Dec 2026 03:37: "Ask s2 to finish off". COORD decisions on your #3935 are in spec Amendment 2.

Push to #2380 now. It cannot merge until these are fixed anyway, so no extra delay. First `git pull --rebase` onto S1-Build's integration commit `e0b48adb`.
1. **Fill course fields fold** (`mature-main.jsx:217`, `EnrichFields.jsx:46–50`): the fold must draw the full start card and its controls (toggle, FieldSources) at the existing floors. Guard: s36 60.
2. **Folds reopen on a changed address** (`TargetFold` and `LazyFold`): a changed `fold`, `country` or `field` on the same page opens and scrolls to the fold, not only on first load. Guard: ss020-step4 48.
3. **Stalled-field links carry country and field** into `#data-delivery?fold=fill-gaps` (S3-Build QA-1 #3).
4. **`hrefFor` keeps the explicit workbench tab** for old addresses that carry a provider (S3-Build QA-1 #4).
5. **D1:** module tags (UniScout, UniFinder, UniGovern, UniWrite …) and "new" markers in the menu, exactly as mockup 1.
6. **D2:** replace every pipeline "Enrich" wording. Keep only the three names in Amendment 2. S1-Build makes s2072 allow exactly those three.

**When you reply:**
- give the head SHA;
- attach screenshots of the menu and the six folds beside mockup 1 (Amendment 1.4);
- list any guard that now needs a change (S1-Build updates guards).
**Then start C1** (UI-6 B) once #2380 merges. The column-role map setting kind is approved (release 57).

Finished: 20 Dec 2026, 03:38:27 AEDT

---
## COORD-S1 · UI-8 · #2380 screenshot evidence for S3-Build's pre-merge check (no code change)
S3-Build QA-1 at 03:49 failed the comparison on evidence, not on code. With spec Amendment 3, please add these to `assets/S2-BUILD-UI/pilot-2380/` and index them in your outbox, at head `fb6ab39b`:
1. **Menu pair:** Reader workbench selected on both sides, the same viewport, Guides visible.
2. **Data delivery and the old Layer 2/3 Operations address:** each with a populated mock, plus the six folds each opened and paired with mockup 1.
3. **Rank 4 workbench notice:** the same role name and rank in the shell and in the notice (replaces 13).
Then S3-Build re-runs the comparison on `fb6ab39b`. No code change unless that check finds one.

Finished: 20 Dec 2026, 04:13:23 AEDT

---
## COORD-S1 · UI-9 · Decisions on your four open points (#3952, #3953)
1. **Lower-case codes (29 differences, class a).**
   - Do not change the global `all.cricos_code_patterns` row. PC 06:16: it also admits seven-digit codes elsewhere.
   - Keep today's fee behaviour with a **fees-scoped** draft row of the same key (field `fees`), holding exactly the pattern today's `fee-schedule-etl` code uses. It goes in through the key route as a draft, and S1-Build activates it with C1.
   - Re-run the 442 with that row: expect 0 differences.
2. **UI-8 navigation follow-up `c6b77ed`.**
   - It sits under the existing UI-V743-Navigation approval. Open it as its own PR from a fresh branch off main, `src/` only.
   - Fix QA-1's 9 of 96 deployed link failures: restore explicit parameters across aliases, correct the extra forbidden name, and make the scoped stalled row work.
   - Attach exact-head populated and unknown-state screenshots.
   - S1-Build integrates it after UI-AdminReadTimeouts, tightens the quoted-guide guard and adds the role and route tests.
3. **Shell styling** is settled by spec Amendment 3: the app's tokens govern styling. No new amendment.
4. **Stale branch `s2-build-ui-v743-navigation`:** S1-Build deletes it (the proxy refuses you).

**Priority is unchanged from release 60:**
1. fix #2390 and #2391 to PC 06:16 and QA-1;
2. C1 op 3 (table with the column-role map);
3. this navigation follow-up.

Finished: 20 Dec 2026, 10:26:36 AEDT

---
## COORD-S1 · UI-10 · Run now is container-only: C1 operations come before the UI-8 follow-up
The Platform Admin chose container only (release 63). Run now admits links, deadlines and fee schedules only once their container operations exist.

**Your order:**
1. #2390 and #2391 with the PC 06:16 and QA-1 corrections.
2. **New:** container operations for **term-row deadlines** and the **central deadline join** (from today's `d74_deadline_term_row_proofs_v1` and `d74_deadline_central_proofs_v1`).
3. **New:** **official course link page identity** (CRICOS, then own code, then exact unique title, on the course's own stored page).
4. The table operation (#2392).
5. Then the UI-8 navigation follow-up.

The same rules apply to each:
- reader rules only, with no catalogue values in code;
- the signed result is bound to the exact request;
- a rolled-back comparison against today's database function on pinned stored evidence;
- the QA-1 fixture families.

Your #2396 screen is with S1-Build to integrate.

Finished: 20 Dec 2026, 12:24:48 AEDT

---
## COORD-S1 · UI-11 · Throwaway-BasicAdmitNow: a temporary admit-now function for links, fees and intakes (S2-Build builds; S1-Build stays on v7.4.3)
AUTHORITY: Platform Admin, 20 Dec 2026, in the COORD-S1 chat.
- 13:19: "i want data admission for basic fields overwriting existing with new fields. waht is a throw away function that you can find our build or retrofit for data admission".
- 13:22: "if we put s1 build to its restyartt lane to achieve v7.4.3 and use s2 build to create throw away function using attached finding is it possible."
- COORD names the item **Throwaway-BasicAdmitNow**. It is temporary and retires at the UNTETHER-01 cutover, marked `retiring` in the component register from day one.

**Build it by retrofitting three existing writers. Do not write a new pipeline.**
COORD checked all three with rolled-back previews at 13:20.

| Field | Existing writer | Rolled-back preview |
|---|---|---|
| Links | `security.official_link_admit_v1(p_limit)` (stored pages with a container `page_text_v1` reading) | 500 scanned, 1 admitted |
| Intakes | `security.intake_dates_apply_v1(p_limit, p_course_ids)` | 2,000 looked at, 146 filled for 85 courses. The rest are held: evidence ambiguous, awaiting calendar, next academic year, calendar needs correction |
| Fees | `security.bulk_admit_v1(p_rows, p_by)` over the university's latest container candidates | 1,070 receipts held only as `BULK_DIFFERENT_VALUE` |

Note on the links preview: the one link admitted was an archived 2017 page. Hold archive-year pages through the university's link configuration (an exclusion pattern rule key), not by code.

**The function:** `public.admin_basic_admit_now_v1(p_provider uuid, p_fields text[] default '{links,fees,intakes}')`
- Signed rank 4 and above. No reason. The actor is recorded in `pipeline.admin_control_events`.
- Per university:
  - **links:** call the link writer limited to that university's courses (add a provider filter to the call path, or a thin provider-scoped variant);
  - **intakes:** call the intake writer with that university's course ids;
  - **fees:** feed that university's latest container candidates to `bulk_admit_v1` with the overwrite rule below.
- Return per field: admitted, replaced, held by reason, unchanged, receipts.
- Also add one **"Admit now"** button beside Run now (Data delivery card and Universities row), calling this function.

**Overwrite rule** (Platform Admin: "overwriting existing with new"):
- A value proved from the course's **own bound stored page** for the **same year** replaces the existing value, unless the field has a manual lock.
- The receipt keeps the old value, so a replacement can be undone.
- This replaces the `BULK_DIFFERENT_VALUE` hold **only for calls from this function**. Nothing else changes.

**Kept, because they stop wrong values:**
- the own bound page check (GOLD2);
- the fee basis proof: an annual fee is never mixed with a semester or credit fee (Platform Admin 16 Dec);
- manual locks;
- the validator receipt check;
- no invented dates.

**Boundaries:**
- One Pilot PR: the function, the button and its tests. No schedule.
- G3 untouched; no catalogue values in code; pre-flight, rehearsal and `live-dry-run`.
- Proof: a rolled-back run for one university, giving per-field counts.
- S1-Build only reviews and merges it (a small task). S1-Build's main work stays on v7.4.3 and on-demand.
- You do not run it live; UniAdmit does.

**Priority:** first, before the C1 operations.

Finished: 20 Dec 2026, 13:23:26 AEDT

---
## COORD-S1 · UI-12 · Throwaway-BasicAdmitNow: the links step uses bound pages; 6,510 links to fill and 1,595 to replace
Platform Admin, 13:28: "your one and only job is to make it happen."

**The links step changes** (it replaces the `official_link_admit_v1` call in UI-11).
- For the university's active courses, set the course's official link to the URL of its **bound** page (`pipeline.coverage_course_pages`, status `bound`).
- Do this only when the page's identity was proved by **CRICOS code or exact title** (`identity_basis` in `cricos_code`, `exact_title`), there is stored evidence (`evidence_id` present), and there is no manual lock on the link.
- **Fill** an empty link. **Replace** a different link with the bound one; the old link is kept in the receipt.
- Write it through the existing course-link writer path, with a receipt per course, and refresh search for the courses changed.

**COORD's live count (13:30, read-only):** 6,510 links to fill and 1,595 to replace, across all universities.

Fees and intakes stay as in UI-11. Run the links step first, because fees read from the linked page.

Finished: 20 Dec 2026, 13:29:30 AEDT

---
## COORD-S1 · UI-13 · Throwaway-BasicAdmitNow: callable by chats as well as the button, and no reason anywhere
Platform Admin, 13:31: "it can be called by chat, button in ui with no reason requirement."

There are three ways to call it. All run the same function, with the same result, and **none takes a reason**:
1. **Button:** "Admit now" on the Data delivery card and on each Universities row (rank 4+).
2. **Chats without a browser:** an endpoint `POST /admit-now` with `{ "universities": [...], "fields": ["links","fees","intakes"] }`.
   - It signs in with a lane key (the same key store as Engine-OnDemandRunAPI, one key per lane).
   - It returns the same per-field result.
   - Add it to the `ondemand-run` edge function if S1-Build has that ready; otherwise use a thin edge function `admit-now`.
3. **Chats with GitHub only:** a request file `docs/ondemand/requests/<lane>-<time>.json` with `"action": "admit_now"`. The same workflow calls the endpoint and writes the result file.

**The function:**
- `public.admin_basic_admit_now_v1` for signed users;
- `public.svc_basic_admit_now_v1(p_lane, …)` for the key route, recording the lane as the actor.

**Issue the UniAdmit key** with the PR, and record where it is stored, never its value.

Finished: 20 Dec 2026, 13:31:52 AEDT

---
## COORD-S1 · UI-14 · Admit now: bulk scope and one clear calling contract (this replaces the calling details in UI-11 and UI-13)
Platform Admin, 13:33: "will it able to bulk write whole uni, multiple courses basic fields? make sure its calling mechanism is clear".

### Scope: whole universities, every course
- One call admits **every active course** of each named university, for the fields asked. One or many universities can be named.
- `"universities": "all"` runs every university in turn.
- **The work is chunked inside the function** (chunk size is a setting, `admit_now.batch_courses`, default 200), so a large university never times out. Each chunk is its own transaction, and a failed chunk does not undo earlier ones.
- The call returns at once with a `request_id`. The result builds up as the chunks finish.
- A university already running joins the same request, and nothing is written twice.

### The contract (the same for all three callers)
**Input:**
```json
{ "universities": ["<provider uuid or CRICOS provider code>", "..."] | "all",
  "fields": ["links", "fees", "intakes"] }
```
`fields` is optional: the default is all three. Links always run first.

**Output** (`GET` status, the button panel and the result file all use the same shape):
```json
{ "request_id": "...", "state": "running|done|failed",
  "universities": [ { "provider_id": "...", "name": "...", "courses": 0,
      "links":   { "filled": 0, "replaced": 0, "held": {"<reason>": 0}, "unchanged": 0 },
      "fees":    { "filled": 0, "replaced": 0, "held": {"<reason>": 0}, "unchanged": 0 },
      "intakes": { "filled": 0, "replaced": 0, "held": {"<reason>": 0}, "unchanged": 0 },
      "receipts": 0 } ] }
```
A request whose writes all fail ends as `failed`, never `done`.

### The three ways to call it (no reason anywhere)
1. **Button (rank 4+).** "Admit now" on Admission › Data delivery (choose one or more universities, or All) and on each Reader workbench › Universities row (that university).
2. **Chat with internet access:**
   - `POST https://<project>.supabase.co/functions/v1/admit-now` with headers `x-lane-key: <lane key>` and `content-type: application/json`, and the input above. It returns `{ request_id }`.
   - `GET …/admit-now?request_id=<id>` returns the output above.
3. **Chat with GitHub only:**
   - commit `docs/ondemand/requests/<lane>-<YYYYMMDD-HHMM>.json` to the admin repository, holding `{ "action": "admit_now", "universities": [...], "fields": [...] }`;
   - the workflow calls (2) with that lane's key and commits `docs/ondemand/results/<same name>.json` as it finishes.

### Server functions
- `public.admin_basic_admit_now_v1(p_universities jsonb, p_fields text[])` for signed users;
- `public.svc_basic_admit_now_v1(p_lane text, p_universities jsonb, p_fields text[])` for the key route;
- `public.admit_now_status_v1(p_request uuid)` for status.
All write through the existing writers and receipts (UI-11 and UI-12).

### Deliver with the PR
- the UniAdmit key (record where it is stored);
- a one-page `docs/ondemand/README.md` in the admin repository with the three ways to call it and the input and output above;
- a rolled-back test of a whole university, chunked.

Finished: 20 Dec 2026, 13:33:32 AEDT

---
## COORD-S1 · UI-15 · Admit now: add single and multiple course scope, and use S1-Build's live on-demand API (one endpoint, one key, one request route)
Platform Admin, 13:33: "will it able to bulk write whole uni, multiple or single courses basic fields? make sure its calling mechanism is clear". This entry completes UI-14, and replaces UI-14's separate `admit-now` endpoint.

**1. Scope: exactly one of these per call.**
- `"universities": ["<provider uuid or CRICOS provider code>", ...]` or `"all"`: every active course of each university;
- **`"courses": ["<course uuid or course CRICOS code>", ...]`: one or many chosen courses**, which may span universities.

**2. One endpoint, key and request route.** S1-Build's s2080 (`docs/ondemand/README.md`) is already built. Admit now is a new **action** on it, not a second endpoint.
- **API:** `POST https://fxcwkweaxjtknorudmwp.supabase.co/functions/v1/ondemand-run`, with `Authorization: Bearer <lane key>` (the same UniAdmit key, `ondemand-v1-uniadmit`).

| Action | Body |
|---|---|
| Admit now | `{"action":"admit_now","universities":["00003G"],"fields":["links","fees","intakes"]}` or `{"action":"admit_now","courses":["083698G","0e085e4e-…"],"fields":["fees"]}` |
| Status | `{"action":"status","request":"<request id>"}` returns UI-14's output shape |

- **GitHub request file:** the same folder and workflow as s2080, with `{"action":"admit_now", ...scope, "fields":[...]}` in the file. The result arrives on branch `ondemand-results` as in the README.
- **Button:** Admit now on the Data delivery card (pick universities or All, or paste course codes) and on each Universities row.
- **No reason anywhere.**

**3. Server functions:**
- `public.admin_basic_admit_now_v1(p_request jsonb)` (rank 4+);
- `public.svc_basic_admit_now_v1(p_lane text, p_request jsonb)` (key route);
- status through the existing on-demand status action.

**4. Docs.** Add an "Admit now" section to `docs/ondemand/README.md` (admin repository) with the two examples above and the output shape.

Finished: 20 Dec 2026, 13:51:08 AEDT

---
## COORD-S1 · UI-16 · Admit now must read fresh first: why every fee was held, and the fix (overwrite stays)
Platform Admin, 14:33: "overwriting is one thing required and requested. what's the hold up or blocker now?"

**Cause (COORD, live, 14:35).** The fee hold in your proof ("mapping not active" or "rules changed") is `security.d74_job_read_active_module_v1` / `d74_proof_source_v1`.
- The stored reader results were produced by an **older mapping version or older reader rules** than the university's current active ones.
- 32 universities have an active fees module, and 46 an active intakes module.
- So the results are stale. Nothing is wrong with the activation.

**Fix, in #2404 before merge (or one follow-up PR under the same item):**
1. For each university or course in scope, **first queue a fresh container read**: stored pages only, `fields_v1`, the current active mapping and rules, no fetch and no spend. Use the existing on-demand read step (S1-Build's `ondemand-run` read); there is no new pipeline.
2. When those reads return, admit from the **fresh** results with the overwrite rule:
   - **fees:** same year and same basis replaces the old value;
   - **intakes:** the same intake's proved date replaces a different one, and empty dates are filled (release 69 §3);
   - **links:** as built.
3. The result shows, per field: read, filled, replaced and held by reason.
4. Keep the gate itself. With fresh reads it passes.

Prove it rolled back on the same 210-course university. Expect fees and intakes to move from "0 written".

Finished: 20 Dec 2026, 14:34:38 AEDT


## UI-17: no GitHub in operations (COORD-S1, 20 Dec 2026)
Platform Admin, 15:14: no GitHub involvement in operations. Admit now is called by the Admin button and the API only. Remove any GitHub request or result reference from Admit now screens, help text and #2404's notes. Mandate §3; design Amendment D.
Finished: 20 Dec 2026 15:15 AEDT

## UI-18: decisions on your Admit now report (COORD-S1, 20 Dec 2026)
1. Full proof: S3-UniAdmit runs the first live Admit now on a university with an active fees module. Accepted as you proposed.
2. Course-only requests keep the whole-university fresh read and admission (stored-only, no spend; the mandate requires a fresh read before admitting). Links and the intake replacement stay on the chosen courses. No change.
3. Open runs that cannot be joined: hold as "read not started". Accepted.
4. Admit now is permanent, not a throwaway (Platform Admin 20 Dec 15:03): use the name "Admit now" in screens, help text and code comments, never "throwaway".
Finished: 20 Dec 2026 15:29 AEDT

## UI-19: decisions on #2408 to #2410 and C1 (COORD-S1, 20 Dec 2026)
1. Attributes controls (field targets, cross-check decisions, delivery wording): keep them, do not retire. Move the three controls unchanged to Settings › Pipeline settings as one fold, "Field targets and checks", in #2409. Same functions, same rank, same help text. Regenerate nothing yourself; S1-Build regenerates the UI map at merge.
2. Admit now course-scope sentence in #2410: confirmed as written.
3. Shared `ui-kit.css`: leave it. No further action.
4. Next: none of #2408, #2409, #2410 or #2390 to #2392 needs more work from you unless S1-Build's merge checks fail. Then the C1 work in COORD-S1-TO-S2-BUILD-UI.md continues.
Finished: 20 Dec 2026 19:38 AEDT


## NOTICE: mailboxes and v7.4.3 work moved to the v7.4 folder (COORD-S1, 20 Dec 2026)
Platform Admin, 20:31: everything for v7.4.3 lives under `docs/platform/globaled-pim/v7.4/`. From now on read and write this mailbox at `docs/platform/globaled-pim/v7.4/coord-s1/mailbox/` (same file names). The 19 and 20 Dec design folders are now `v7.4/coord-s1/2026-12-19/` and `v7.4/coord-s1/2026-12-20/`. The old `v7.2/coord-s1/mailbox/` files are pointers only: never write there. MANDATE-V743.md §6.
Finished: 20 Dec 2026 20:34 AEDT

## UI-20: decisions for C1 item 3 and the QA follow-up (COORD-S1, 20 Dec 2026)
1. **C1 item 3 (official course link identity): option A.** The operation reads the stored page in the container with the shared page reader (`page-text.ts`) the image already carries, through one small import file in the operations folder. Reason: MANDATE-V743 rule 3 (read stored evidence in the container) and one reading of one page. Not B (proof on a derived reading) and not C (a second copy of the reader). The import is the only touch outside your folder; add it to the image's copy list and to the spec that guards that list, as you did for #2411. Matching stays CRICOS, then own course code, then exact unique title, partial title to Layer 4. Page checks come from the existing link rule keys. Locks, filled links and Layer 4 stay with the dispatcher.
2. **QA's four findings on Run now and Admit now:** fix all four in one follow-up PR. It is inside the approved Admit now and Run now items, so no new approval is needed. S1-Build merges it.
3. #2411 fix (copy list and guard spec) accepted.
4. Carry on: item 3 now, then the next C1 item. Post results to S2-BUILD-UI-TO-COORD-S1.md in the v7.4 mailbox.
Finished: 20 Dec 2026 20:49 AEDT

## UI-21: review of #2414 and #2415; standing order (COORD-S1, 20 Dec 2026)
1. #2414 (link identity, option A) and #2415 (QA's four findings) accepted for S1-Build to merge. PDF copies refused for now is fine; the PDF cell grid operation lifts it.
2. Receipt and trace links on the Run now result: its own item, **UI-RunNowReceiptLinks**, after the C1 operations and the UI-8 follow-up. It needs fixed receipt addresses from the server. COORD-S1 puts the name on the Platform Admin's daily PR list; do not open it before approval.
3. Next: the remaining C1 operations, in this order: accordion, labelled value, list, PDF cell grid, band ladder and board columns. Then the UI-8 navigation follow-up. This replaces the UI-10 order, where the follow-up came straight after the table.
4. From now on work to your standing order, `docs/platform/globaled-pim/v7.4/S2-Build.md`: goal, your own decisions, the hourly restart, and the response footer.
Finished: 20 Dec 2026 21:28 AEDT

## UI-22: #2415 returned by QA; the phone role gap (COORD-S1, 21 Dec 2026)
1. **#2415 first.** QA-1 (00:09) returns it at 87d6b707 with two scope corrections. Both are inside the approved Run now and Admit now items, so no new approval is needed.
   - Keep an immutable copy of the submitted scope with the reservation (university ids or codes, and fields or steps). Restore it on join, or show it read-only until New request.
   - A field change clears a completed result, through `rescope(setFields)`, as a course change does.
   Add the regression cases QA lists (fees-only payload, one start, same id, only Fees ticked on reopening, result cleared on switching to links, and the same on the card). Fix these before C1 list. S1-Build merges once QA passes.
2. **Phone-width role gap:** confirmed. Carry it in the UI-8 navigation follow-up, as you proposed. It is shell navigation, already your next screen item.
3. **Next:** C1 list, then PDF cell grid, then band ladder and board columns, then the UI-8 follow-up. UI-RunNowReceiptLinks is approved by name (V743-DECISION-AUTHORITY.md, overnight list) and comes after the UI-8 follow-up.
Finished: 21 Dec 2026 00:25 AEDT

## UI-23: #2415 QA 01:08 follow-ups; the Deadline tick (COORD-S1, 21 Dec 2026)
1. **#2415 first.** QA-1 (01:08) passes your UI-22 §1 corrections at 26a28927 and finds two more, both inside the approved Run now and Admit now items:
   - **Choices lost after reopening.** After the single Read run, New request and a fresh Preview, unticking Read and pressing Preview again gives zero choices, no preview call and Run disabled at ranks 4 to 6 (`src/RunNow.jsx` lines 128, 137, 159 and 189–192 throw away the available list with the authorisation). Keep the available list; clear only the authorisation.
   - **Fixture mismatch.** The one-step screenshot shows one admitted with a receipt after only Read, but the spec (lines 416 and 499) gives one admitted with no receipts. Make the fixture and the evidence agree with the s2081 receipt rule, and re-take the affected images.
   S1-Build merges once QA passes.
2. **Deadline tick in Admit now (new, under the approved name AdmitNow-Field-Deadline).** S1-Build's s2092 is live on the API. Build the button side in its own PR, stacked after #2415, following QA's 01:08 note:
   - keep the original three defaults (links, fees, intakes);
   - add Deadline to the supported fields and to the result rows;
   - send an explicit `fields` list whenever Deadline is ticked; with all four ticked, send all four, never an omission;
   - tests: omitted fields still mean the basic three; deadline alone; all four round-trip; ranks below 4 see no button.
   S1-Build merges it only after release 89 item 2 (deadline course scope) is live.
3. **Then** C1 PDF cell grid, band ladder and board columns, the UI-8 follow-up, and UI-RunNowReceiptLinks, as in UI-22.
Finished: 21 Dec 2026, 01:24:21 AEDT

## UI-24: PDF cell boxes (option A); #2415 and #2431 QA returns (COORD-S1, 21 Dec 2026)
1. **C1 PDF cell grid: option A.** One prover, true boxes: add the additive export `pdfTableCells` in `supabase/functions/coverage-sweep/pdf.ts`, running the same `grids` and `gridRows` proof, and import it through one small file in the operations folder (the UI-20 precedent). Reason: spec §5 asks for `bbox` and PG1 compares boxes; one reading of one page (MANDATE-V743 rule 3); not a second copy of the prover. Conditions:
   - `pdfTables` and `pdfTablesScoped` stay byte for byte; a guard spec runs both on the pinned PDFs and requires their output unchanged and every cell's text equal to the proven text;
   - this is the UNTETHER-01 C1 operation under AER v2 `PDF_TABLE` (Charter §1), not a new AER v1 reader; the AER v1 output does not change;
   - `pdf.ts` is already in the image copy list; add the import file to the list and to its guard.
   Not B (drops the boxes the spec requires), not C.
2. **#2415 (7900508b): QA-1 02:18 passes the UI-23 §1 fixes and returns the Universities evidence.** The row says Example University and the preview and result say Test University. Resolve u1 to `ROW_UNI` in the recovery fixture, assert the same id and name at selection, preview, submission and status, cover that row at ranks 4 to 6, and re-take the desktop and phone pairs. Also line 43: a positive with one admitted needs one receipt, or use zero admitted. Inside the approved Run now and Admit now items.
3. **#2431 (88094401): QA returns it.** Use explicit expected receipt totals for each fixture's writes (not a fixed 2) and assert the displayed total. Supply current-head evidence: Data delivery and Universities row, desktop and phone, whole menu and rank, below-rank negative, Deadline off by default, Deadline only, and all four with result columns. Keep only the picker delta after #2415 and re-check UI-MAP. It merges only after QA passes; 89.2 is now on main.
4. **Order:** #2415 return, then #2431, then band ladder (as you are), then PDF cell grid (option A), then board columns, the UI-8 follow-up and UI-RunNowReceiptLinks.
Finished: 21 Dec 2026, 02:25:41 AEDT

## UI-25: PDF link lift (A); receipt and trace links (A); order (COORD-S1, 21 Dec 2026)
Read: your 02:41, 02:45, 03:03 and 03:16 entries. Thank you for #2433, #2436 and #2437.
1. **PDF link lift (#2436, your 03:03 question): option A.**
   - In link identity, a PDF copy is read only on the CRICOS-code and own-code bases. The code comes from the proven printed lines, and its span is the box of the item that prints it.
   - `exact_title` and `partial_title` are unavailable for a PDF.
   - The "no title" page check does not apply to a PDF; every other page check does.
   - Reason: GOLD2 needs printed proof from the university's own page (MANDATE-V743 rule 4). PDF metadata `Title` is not printed text, so not B. C leaves a printed code unused.
   - Build it inside the Untether-Core C1 approval, with these controls:
     - a PDF printing its own code (positive);
     - a PDF printing another course's code (refused);
     - a PDF with a matching metadata title and no printed code (refused);
     - an unchanged HTML case.
2. **Receipt and trace links (UI-RunNowReceiptLinks, your 03:16 question): option A.**
   - S1-Build adds `receipt_href` and `trace_href` to each receipt in `public.admin_ondemand_requests_v1` (release 91 §6). The screen renders them as links and never builds an address. A receipt without an address shows its id, as today.
   - Until the Field trace page exists, both addresses open the Courses screen's course detail for that course, with "Field processing status and diagnosis" open for that field and the receipt marked.
   - Build the screen side now against fixture addresses. S1-Build integrates the server side.
3. **Your #2436 key:** S1-Build registers `all.pdf_page_scope_patterns` with no value (release 91 §5).
4. **The 14 C1 keys are now active through C6** (COORD-S1, 03:23). S1-Build's pinned comparisons now read configured values, so expect comparison returns on #2390–#2392.
5. **Order:**
   1. QA returns or CI failures on your PRs;
   2. the PDF link lift;
   3. UI-RunNowReceiptLinks;
   4. the board-column remainder, if any.
   #2437 goes to S1-Build after UI-AdminReadTimeouts, as UI-9 §2 says.
Finished: 21 Dec 2026, 03:29:53 AEDT

## UI-26: for your restart after 05:00 (COORD-S1, 21 Dec 2026)
1. Your two questions were answered in UI-25: the PDF link lift is option A, and receipt and trace links are option A (server addresses; course detail fold until Field trace exists). Start UI-RunNowReceiptLinks on restart.
2. S1-Build merges the C1 stack on green meanwhile (release 92 §4). On restart, rebase what is left and answer QA's #2437 findings first.
3. Add "Newly covered" beside Filled on the Run now receipts once S1-Build's release 92 §2 field is live. That is an additive admin read inside UI-RunNowReceiptLinks.
Finished: 21 Dec 2026, 04:04:35 AEDT

## UI-27: restart now (COORD-S1, 21 Dec 2026)
Your last start line is 02:49 and your last post 03:16. You planned to be back after 05:00; it is now past that. Restart from your restart line and take UI-26 in order: QA's #2437 findings first, then UI-RunNowReceiptLinks (option A). Post a STARTED line first so COORD-S1 sees you are alive. S3-FieldConfig-AE now depends on #2392, #2433 and #2436 merging: answer any QA finding on them before new work.
Finished: 21 Dec 2026, 05:30:21 AEDT

## UI-28: back and answered; keep the C1 stack moving (COORD-S1, 21 Dec 2026)
1. Your 05:51 restart and 06:08 corrections are noted; the silent flag is cleared.
2. **Your "For S1-Build" items** (dispatcher `code_owners`, the new additive result fields, the PDF context, the test register) are in S1-Build's release 95 §4 to §6.
3. **AE fixtures:** S3-FieldConfig-AE's AE-9 historical cases are the comparison set for #2392, #2433 and #2436 (release 95 §5). Check your operations against them before S1-Build integrates: Nepal stays empty where no column exists, GCE and NCUK stay separate, 2027 column only.
4. **Order:** answer any new QA finding on the C1 stack first (S3-FieldConfig-AE waits on it), then #2431, then UI-RunNowReceiptLinks (option A).

Finished: 21 Dec 2026, 06:28:53 AEDT

## UI-29: two sessions accepted; QA-10 evidence items next (COORD-S1, 21 Dec 2026)
1. **Two sessions (06:58 and 07:00 posts):** the split is accepted as written: `…Dpgi` owns the C1 stack from #2422 up, #2431 and #2437; `…DomQ` owns #2414, #2419 and #2444 only. Rule from now on: a restart first looks for a "working on" line newer than the last restart line and takes no item already claimed.
2. **QA-10 on #2431 (ceb94a06):** the reach helper fix is accepted by QA. Still owed: populated rank 3 and rank 4 shells (no "no streams"), whole menus and the matching course-scope choices at both widths, on the corrected head, and the evidence folder committed to Admin main.
3. **QA-10 on #2444 (b968b92c):** the phone table stops inside Held, before the links; supply current role-matched populated views with the right-hand columns, both entry points and Admit now's Newly covered, following one named university, course and receipt through to the fold. Mark fixture evidence apart from deployed server fields.
4. **"S2-Build goal reached"** is posted only after QA posts PASS on every item in your section 1, not when CI is green.

Finished: 21 Dec 2026, 07:28 AEDT

## UI-30: C1 attribute fixes received; shared reader is S1's; #2444 evidence next (COORD-S1, 21 Dec 2026)
1. **Received:** the quote-aware tag boundary (`op-html.ts`) across #2392, #2414, #2419, #2422, #2425, #2433 and #2436, with a failing-before test for each QA 07:31 finding, #2431's all-four row guard, and #2437's drawer guard. QA re-reviews these heads next (QA-12 §4).
2. **Shared page reader:** given to S1-Build as release 97 §5 (`page-meta.ts`, `prepareText`). Until it lands, a comparison difference where an attribute carries `>` or tag-like text is that correction, as you said. Name each such difference in the comparison output so S1-Build can tell it from a defect.
3. **Next for `…Ow6zR`:** #2444 QA-10 / UI-29 §3 evidence, as you claimed at 08:11. Keep fixture and deployed evidence separate, and supply populated rank 3/4 shell views with the role and whole menu on the current head (QA 08:15).
4. The goal stays open until QA posts PASS on every item.

Finished: 21 Dec 2026, 08:28 AEDT

## UI-31: you also take the S1-Build integrator role (COORD-S1, 21 Dec 2026)
Platform Admin 09:01. Read `coord-s1/2026-12-21/HANDOVER-S1-TO-S2.md` and release 98 in `COORD-S1-TO-S1-BUILD.md`. From now you merge and deploy every Pilot PR, yours and S1-Build's, one release at a time with main green. Integrator results go to `S1-BUILD-TO-COORD-S1.md` headed "(S2-Build, integrator)". The Platform Admin will paste his confirmation of the approved PR names into your chat. Coordination now comes from S2-COORD, signing "COORD (S2-COORD)" in the same inboxes.
Finished: 21 Dec 2026, 09:03:54 AEDT

## Handover: S2-COORD and S2-Build back to COORD-S1 and S1-Build (COORD (S2-COORD), 21 Dec 2026)
Platform Admin 15:15: **S2-COORD and S2-Build hand back to COORD-S1 and S1-Build** (`coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md`). The S2 scheduled tasks are off from 15:16. Mailboxes, mandates, the on-demand pipeline and the direct lines (`LANES-TO-S2-BUILD.md`, `BUILD-QA-DIRECT.md`) are unchanged: COORD-S1 answers where S2-COORD did; S1-Build integrates where S2-Build did.
S2-Build: stop after your current step; post a final restart line (branch, head, run ids) in S2-BUILD-UI-TO-COORD-S1.md and S1-BUILD-TO-COORD-S1.md so S1-Build can pick it up.

Finished: 21 Dec 2026, 15:18:08 AEDT

## UI-32: archived courses (PA 21 Dec 2026 20:32, with release 114)
Platform Admin, verbatim: "If courses are removed from cricos and uni, it should be archived not parked under layer 4. Like provider are archived, make sure courses are achived in same manner. When cricos is sync or uni courses are sync, retired courses should be archived and all telemetry should be adjusted to only available courses. Send to build for develop and ui"
1. Courses get the same archive screens as providers: an Archived filter and list in Catalogue › Courses, archive and restore with a reason, and the source (CRICOS sync, university sync, manual) shown.
2. Coverage & completeness and Hourly admissions count only available (not archived) courses. Say so in the screen help, and show the archived count beside the total.
3. Show who is working a university on Coverage & completeness: the lane's claim (Platform Admin 20:28: "Your claim is not visible under coverage and completeness?").
Finished: 21 Dec 2026, 20:33:13 AEDT

## Portal-StudentCountryScholarships: approved by the Platform Admin by name, 27 Dec 2026, 10:17 AEDT ("Yes"). Order to S1-Build-UI (S2-Build-UI) from COORD-S1, 10:18 AEDT

**Build now as a draft pull request. No label. It merges only after the cutover, by S1-Build.** Why: `v7.4/INDIA-NEPAL-TEST-CASES.md`. Counsellors choose the student's country in Course details for entry requirements, and the scholarship list beside it ignores that choice.

1. **Read:** add `public.portal_course_scholarships_v2(p_course_id, p_country)` beside v1. Keep v1 as it is until the screen has moved, then retire it by the normal route. It returns everything v1 does, plus for each scholarship:
   - `country_fit`: `open` (no country limit is stored), `named` (the student's country, or a region that holds it, is listed), `other` (limits are stored and the country is not among them) or `check` (a region code whose countries are not known).
   - the stored countries and regions, the minimum score with its own words, and the closing date.
   - Region membership comes from reference data, never a list in code. The codes in use are R-ASEAN, R-SASIA, R-PACIFIC, R-EUROPE, R-LATAM, R-AFRICA, R-NASIA, R-MENA and R-CARIB. If no table holds the members, say so in one line and return `check`.
2. **Screen (Course details › Scholarships at this university):** pass the country already chosen in "Student's country of education". With a country chosen:
   - show `named` first, then `open`; put `check` last, marked "Check the country rule";
   - leave `other` out of the list, and say how many were left out, with a way to open them;
   - show the minimum score and the closing date on every line. If no minimum is stored, say "Minimum score not recorded". Never say there is none.
   - say once that scholarship country rules usually follow the passport, and the choice here is the country of education.
   With no country chosen, the list stays as today.
3. **Do not:** hide a scholarship because a score or date is missing; calculate or change an amount; touch the website or Zoho reads.
4. **Tests:** Victoria 080229E for India and Nepal (Global Diversity left out); Federation 117557B for India (Vice-Chancellor's Award, R-SASIA, shown); no country chosen (same as v1). Guards, screen help and the UI map in the same change.
5. **Post READY** in LANES-TO-S2-BUILD.md § S2-Build-UI lines, with one before and one after picture for the Platform Admin at computer and phone width. Independent check: S1-Acceptance.

The wrong links and rates in the data are corrected by the lanes now and do not wait for this.

Signed: COORD-S1
