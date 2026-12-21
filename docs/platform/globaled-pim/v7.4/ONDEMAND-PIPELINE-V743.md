# On-demand pipeline (v7.4.3)

S2-COORD, 21 Dec 2026 12:35 AEDT, at the Platform Admin's request (12:30): "have you recorded this mechanism into v7.4.3 folder in github? what should we call this? ondemand pipeline".

**The on-demand pipeline** is the sequence of existing v7.4.3 modules a configuration chat runs, for **one university at a time**, to take its courses from "stored but not admitted" to "admitted and visible on Website and Zoho". It ends in **Admit now**, the on-demand job described in [`MANDATE-ONDEMAND-V743.md`](MANDATE-ONDEMAND-V743.md), which is unchanged: stored pages only, no fetch, no AI, no spend. Everything before Admit now prepares the stored pages and the configuration it reads.

It is binding with [`MANDATE-V743.md`](MANDATE-V743.md), the recipe's "Field expectations" ([`RECIPE-ADMIT-NOW-FIELD-CONFIG.md`](RECIPE-ADMIT-NOW-FIELD-CONFIG.md)) and [`MANDATE-UNIVERSITY-COMPLETION-V743.md`](MANDATE-UNIVERSITY-COMPLETION-V743.md) (claim, finish, close; capture before blocking, §4a). No new engine, route, key name or schedule is introduced by this file: every call below existed and was checked live on 21 Dec 2026 (12:00–12:21).

## 1. The stages

`<p>` is the university's provider id. Calls are made from the chat's database connection (Supabase project `fxcwkweaxjtknorudmwp` only).

| # | Stage | Module and call | Run it when | Move on when |
|---|---|---|---|---|
| 1 | **Measure** | `UNIVERSITY-BOARD.sql` (board row), `FIELD-PICTURE.sql` (classes per field), `READER-STATUS.sql` (reader per module), held checks by reason (§4) | at claim; after every switch-on and admission; at close | you know, per field, how many courses are admitted, extracted, stored-not-extracted, unbound, and why checks were held |
| 2 | **Discover (UniScout, read)** | `security.uniscout_verdict_v1('<p>')`, `security.uniscout_field_verdict_v1('<p>', '<field>')`, `security.uniscout_view_candidate_v1('<p>')`, `security.uniscout_gate_v1('<p>')` | at claim | you know the course-page families, the international view (marker and click steps) and the shared pages (fees, calendar, English, entry); the gate is null |
| 2a | **Discover again (UniScout on demand)** | `security.university_run_start_v1('<p>', '<chat, date, why>')` | only when the gate is not null (profile older than `uniscout.profile_max_age_days`, probe not passed), the course pages are unknown or the site changed. Once per university, never per course | the run's UniScout stage has refreshed the site maps, sample, probe, University Profile and drafted mapping, and fetched the planned pages |
| 3 | **Capture (Firecrawl)** | `security.on_demand_open_v1('<chat>', '<why>', array['<p>']::uuid[], '<estimate>', null, null)`; per page `security.ondemand_page_capture_v3('<p>', '<own-site url>', '<why>', '<chat>', 'page_text', null, '<page_view steps or null>')` (check steps with `security.page_view_actions_check_v1`); last resort `security.ondemand_crawl_start_v1('<p>', '<why>', '<chat>')`; then `security.on_demand_close_v1('<id>')` | the right page is not stored, is stored in the wrong view, or only as an older edition | every page the cohort needs is stored from the university's own host, in the right view and edition; credits recorded |
| 4 | **Bind (identity, GOLD2)** | `security.course_page_refind_report_v1('<p>')`; per course `security.course_page_refind_v1('<course>', '<why>', false, '<chat>')` (preview), then `true` (eligible only); test a page with `security.course_page_check_v1('<course>', '<url>', '<title>', '<identity>')` | after capture, before reading | each course in the cohort is bound to its own page by CRICOS, then its own code, then its exact unique title; nothing printing another course's code is bound |
| 5 | **Read (reader container)** | `public.svc_ondemand_submit_v1('<p>', 'fields_v1', array[<evidence>]::uuid[], p_mapping => <draft>, p_reason => '<why>')` (also `page_text_v1`, `calendar_v1`, `pdf_tables`); results in `pipeline.reader_job_results` | to see what the current or draft configuration extracts and why it misses (`fee_status`, `intake_status`, `null_reasons`, `d74_proof`) | you can name the exact rule, view, year or identity that misses |
| 6 | **Configure (UniFinder's job)** | keys in `pipeline.reader_rule_keys`; one **cumulative** draft with `security.uni_adapter_mapping_save_v1('<p>', <mapping>, 'draft', null, '<why>', '<evidence>')`; central fee lists with `security.fee_schedule_register_v1(...)`; self-check each case with `security.mapping_case_verdict_v1('<p>', <version>, '<module>', '<job>', '<evidence>')` | after stage 5 | every case verdict matches: 5 positive, 1 must-be-empty, 1 conflict, 1 unchanged, each value in the "Field expectations" B format |
| 7 | **Submit** | a `RULE` line (reader-rule value with 5 pass and 1 refused) and one `HAND-OVER` per university (completion mandate §5) | when stage 6 is proven | COORD has set the rule, qualified (`security.uni_adapter_mapping_qualify_v2`) and switched on (`security.mapping_module_activate_service_v1`), retired unused versions and posted "activated" (within the hour) |
| 8 | **Admit now** (the on-demand job) | `public.ondemand_api_v1('<lane key>', 'preview' / 'admit_now' / 'status', '{"universities":["<p>"],"fields":["links","fees","intakes"]}'::jsonb)` | after "activated", or at once for links already proved (field-picture class 2) | the request has settled with write receipts per field |
| 9 | **Verify and close** | receipts per field (filled, replaced, unchanged, held by reason); Website v3 and Zoho v3 for sample courses; stage 1 again; the university record and `CLOSED` | after stage 8 | the gain gate holds (completion mandate §2; for S3-FIELDCONFIG-2, `S3-FieldConfig-Top5.md` §3.1) |

## 2. Who runs which stage
| Stage | Configuration chat (S3-FieldConfig, -EN, -AE, -2, …) | COORD | S3-UniAdmit |
|---|---|---|---|
| 1–6 | runs them | — | reads only |
| 7 | posts RULE and HAND-OVER | sets rules, qualifies, switches on, retires | — |
| 8 | runs it **with its own lane key** where one is issued | — | runs it for universities whose chat has no key |
| 9 | runs it, writes the record, closes | audits closures (with S3-Build QA) | — |

**No relaying.** A configuration chat acts on its own findings with stages 1–6. Only a RULE line and a HAND-OVER go to COORD, because an author never qualifies, switches on or sets a live rule for its own work (`MANDATE-V743.md` §3; recipe Step 3). COORD answers both within the hour.

## 3. Keys, spend and limits
- **Lane keys** (one per lane and API version; `pipeline.ondemand_api_actors`): `ondemand-v1-uniadmit` (S3-UniAdmit) and `ondemand-v1-fieldconfig2` (S3-FIELDCONFIG-2, issued 21 Dec 2026 12:20 at the Platform Admin's request, same Pipeline Operator account). A lane key runs stored-only steps. A new lane key is issued only at the Platform Admin's request, with `security.ondemand_api_key_issue_v1('<lane>', '<Pipeline Operator account>')`, and checked with `security.api_usage_coverage_v1()`.
- **Spend:** stages 2a and 3 use Firecrawl and need no approval (D51, D52); the on-demand window records them. Stage 8 spends nothing.
- **Never:** another host's page, robots.txt or a challenge page passed, a page printing another course's code bound, a guard loosened, a status set by hand, a lock or Layer 4 bypassed, code or a Pilot PR.

## 4. Held checks for one university (read only)
```sql
select b.field, coalesce(d.writer_reason, d.reason) why, count(*) checks, count(distinct d.course_id) courses
from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
where b.provider_id = '<p>' and b.created_at > now() - interval '24 hours' and d.receipt_id is null
group by 1, 2 order by 3 desc;
```

## 5. What is not available (21 Dec 2026)
- **UniFinder** (the governed AI that proposes reader rules from stored pages): `security.unifinder_lane_v1()` returns `UNIFINDER_MODEL_NOT_ROUTED` (no pinned model on the `engine_pilot` AI route) and nothing schedules `security.unifinder_run_v1()`. Stage 6 is done by the chat. UniFinder's saved drafts (last on 12 Dec) are a starting point only. Turning it back on is the Platform Admin's choice (a qualified, pinned model).
- **Chosen-course fees and intakes in stage 8:** paused until #2457 (release 100 §1) is live; whole-university requests only.
- **Central fee lists in the container:** wait for the C1 fee-schedule block (#2390, release 103).

## 6. Where it is used
- `S3-FieldConfig-Top5.md` §4 and §5 (S3-FIELDCONFIG-2's prompt) apply this pipeline to five universities.
- `MANDATE-UNIVERSITY-COMPLETION-V743.md` §2 (the unit of work) and §4a (capture) are stages 1–9 and 3.
- `MANDATE-ONDEMAND-V743.md` is stage 8.
