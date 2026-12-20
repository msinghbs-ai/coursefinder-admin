# v7.4.3 design amendment: on-demand run for one university (container route)

COORD-S1 · 20 Dec 2026 · status: **approved by the Platform Admin** (11:20 AEDT). SS-Programme-Control is asked to fold this into the v7.4 design set (`v7.4/README.md` maintenance cycle and `S1-Build.md`) without changing its meaning.

## Authority
Platform Admin, 20 Dec 2026, in the COORD-S1 chat:
- 11:15: "i dont need automatic job just need ondemand to call to admit the data which uniadmit is refusing."
- About 11:20, answering COORD's question on a narrow Pilot PR "UI-OnDemandRunNow": **"approve(remove the reason requirement), and update design v7.4.3 ondemand and make sure it uses container route."**

## Why
- An on-demand run already exists in the database: `public.admin_ondemand_run_v1(p_scope, p_steps, p_mode)` (s1795), with the steps uniscout, website_discover, plan, fetch, read, admit, validate, publish, report and currency_validator.
- Its only button is in the second admin app (`admin/src/components/RunNow.jsx`), which was never released. The live admin has no button.
- Only the Platform Admin may run it. `pipeline.ondemand_requests` has **zero** rows: it has never been used.
- Every automatic admission job has been paused since 2 Dec. So no lane can admit a university's links, fees or intakes except key by key.

## The design

| Part | Rule |
|---|---|
| Where | **Live admin.** Admission › Data delivery ("Run now"), and Reader workbench › Universities (one university). Chats call the same route under their signed account. |
| Who and what | **Pipeline Operator (rank 4) and above:** the stored-pages-only steps `read`, `admit`, `validate`, `publish` (and `report`). **Platform Admin only:** `uniscout`, `website_discover`, `plan`, `fetch`, and any step that spends (Firecrawl or AI). Preview stays at rank 4. |
| Reason | **None required** (Platform Admin decision). The actor, time, scope, steps and result are still recorded in `pipeline.ondemand_requests` and `pipeline.admin_control_events`. |
| Compute | **Container route.** The `read` step dispatches the university's stored evidence to the reader container (reader-burst) through the D82 dispatch, and receives signed, typed results. The database only checks signed results; it reads no page text. Where a field's proof today still parses page text in the database or in an edge function, that path is moved to the container read operations by Untether-Core C1. Until it is moved, the run shows that field as held with a typed reason; it does not fall back silently. |
| Spend | Stored-only steps open no Firecrawl or AI toolset. The fetch and AI steps keep the on-demand window and its estimate, and stay with the Platform Admin. |
| Admission gates (unchanged) | GOLD2 identity order, own-site evidence, validator, manual locks, Layer 4, conflict re-read, the frozen consumer API. The key scope for intakes and deadlines stays until C6 makes activation grant it. |
| Concurrency | One open run per university. A new request joins the open run. Batch size and limits are settings (G2). |
| Output | Per university: values admitted, held by reason, unchanged and failed; receipts; both consumers read back for published values. |

## Fit with UNTETHER-01
- The on-demand run is the operator entry point to the core chain (UniRead → UniAdmit → UniWrite → UniValidate → UniPublish).
- It is CORE in the inventory.
- At cutover its steps run on CORE automatically. No screen change is needed.

## Amendment A · 20 Dec 2026 12:48 AEDT: a route chats call without a browser
**Platform Admin:** "there should be route in calling the OnDemand, it can be used by chats without opening the browser. make sure configuration and container first is used."

- **API route.** An authenticated endpoint `ondemand-run` (edge function, thin) starts and reads on-demand runs.
  - **Signing in:** one key per consumer and version (the s935 key governance; consumer = the chat lane, for example UniAdmit). The key is scoped to the stored-only steps (read, admit, validate, publish, report) and to the actor the key names.
  - **Calls:** `POST /run` with `{ universities, steps }` returns the request id. `GET /run/<id>` returns the per-field result (admitted, held by reason, unchanged, failed, receipts).
  - It calls the same server function as the screen, so there is one route and the gates are the same. No reason is needed. Every call is logged with the key's consumer.
- **GitHub route for lanes without network access** (for example ChatGPT lanes):
  1. A lane commits a request file to `docs/ondemand/requests/<lane>-<time>.json` in the admin repository.
  2. A Pilot workflow picks it up, calls the API with that lane's key, and commits the result to `docs/ondemand/results/`.
  3. The request schema is fixed: universities and steps only.
- **Container and configuration first.** The run reads only through the container route, with configuration only. Fields not yet on the container route are held with a typed reason. Nothing spends.
- **Named item:** **Engine-OnDemandRunAPI** (the Platform Admin's written request above).

## Amendment B · 20 Dec 2026 14:47 AEDT: engine and throwaway kept apart
Platform Admin: "you are again doing ondeamdn throwar script and tieing it to engine."
- **Engine (v7.4.3 core):** only the on-demand server function and its API (`ondemand-run`): stored-only steps, container route, governed writers, lane keys.
- **Not engine, temporary, retire at cutover:**
  - the **GitHub request route** (the admin workflow `ondemand-request.yml`, request and result files, `scripts/ondemand-request.py`), a bridge for lanes that cannot call the API;
  - **Throwaway-BasicAdmitNow** (the `admit_now` action and button).
  Both are named Throwaway, marked `retiring` from day one, and kept out of engine items, gates and the UNTETHER-01 core inventory.
- **Fixes to throwaway parts are throwaway work** (release 73's workflow change is one). They never change the engine to suit a script.

## Amendment C · 20 Dec 2026 15:03 AEDT: the on-demand tools are kept
Platform Admin: "i'm not retiring it i'm keeping this ondemand script".
This replaces the "temporary, retire at cutover" part of Amendment B.
- **Admit now** and the **GitHub request route** are permanent on-demand tools. They stay separate from the engine, are **not** marked retiring, and are kept after the cutover, calling the core engine.
- The "Throwaway-" names stay only as their PR and history labels.


## Amendment D: no GitHub in operations (Platform Admin, 20 Dec 2026 15:14)
"no github involvement is required … why are we dependant on development platform for operations?"
- The on-demand job is called only through the API (`ondemand-run`, lane key) or the Admin button.
- The GitHub request route (Amendment A, part 2) is withdrawn: the workflow is switched off; request files and the `ondemand-results` branch are not used.
- Amendment C now covers Admit now only.
