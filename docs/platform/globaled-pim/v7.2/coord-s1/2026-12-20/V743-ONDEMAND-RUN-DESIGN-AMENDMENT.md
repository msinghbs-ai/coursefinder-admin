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
