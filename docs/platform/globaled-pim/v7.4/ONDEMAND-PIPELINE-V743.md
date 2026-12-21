# On-demand pipeline (v7.4.3)

S2-COORD, 21 Dec 2026 12:35 AEDT, at the Platform Admin's request (12:30): "have you recorded this mechanism into v7.4.3 folder in github? what should we call this? ondemand pipeline".

**The on-demand pipeline** is the sequence of existing v7.4.3 modules a configuration chat runs, for **one university at a time**, to take its courses from "stored but not admitted" to "admitted and visible on Website and Zoho". It ends in **Admit now**, the on-demand job described in [`MANDATE-ONDEMAND-V743.md`](MANDATE-ONDEMAND-V743.md), which is unchanged: stored pages only, no fetch, no AI, no spend. Everything before Admit now prepares the stored pages and the configuration it reads.

**Revision 2, 21 Dec 2026 12:50 AEDT (Platform Admin, 12:43–12:44):** "it need to qualify and finalise the data admission as well … what ever steps you are doing or processing until complete admission that should be the instruction in the ondemand pipeline." The configuration chat now runs **every stage to admission**: it qualifies and switches on its own version through the gated calls in stage 7, checks which stored copy the read takes (stage 7a), runs the admission (stage 8) and verifies receipts (stage 9). COORD audits each switch-on afterwards (§2a) instead of doing it first. The stages are the exact steps COORD ran for Western Sydney intakes at 12:39 (§7).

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
| 7 | **Qualify and switch on (the chat, gated)** | (a) `security.uni_adapter_mapping_qualify_v2('<p>', <draft>, '<saved-version job>', '<chat>: <why>', '<baseline>')`, baseline `sample_only` (first write), `admitted_subset` or `admitted` (rows already admitted) or `pilot`; it saves a **new qualified version** (`saved.version`). (b) Per module in the hand-over, one call each: `security.mapping_module_activate_service_v1('<p>', '<module>', <saved.version>, '<chat>: <why>', 'coordination')`. (c) Retire with `security.uni_adapter_mapping_retire_v1('<p>', <v>, '<why>')` only versions no module points to (`pipeline.mapping_module_state`) and only your own; never another lane's draft. (d) Post `ACTIVATED` (§2a) | when stage 6 is proven and the hand-over is written (completion mandate §5) | **all gates in §1a hold**, `activated` is true, and the `ACTIVATED` line is merged. A refusal is a BLOCKER, never a reason to change thresholds or baseline until it passes |
| 7a | **Check which stored copy the read takes** | §4a query, with the job you qualified on | after switch-on, before stage 8 | each course in the cohort is read from a copy in the declared view (page_view marker). A course read from another copy **in the declared view** is fine. A course read from a copy **not** in the declared view (for example the domestic view) cannot admit: one BLOCKER line, class `engine`, owner S2-Build (release 104 §4). Do not re-capture or rebind to work round it |
| 8 | **Admit (read and write)** | after a switch-on: `public.ondemand_api_v1('<lane key>', 'preview', '{"universities":["<p>"]}'::jsonb)` then `'run'` with the same body (re-reads the whole university on the switched-on versions, then admits, validates, publishes, reports), then `'status'` with `{"request":"<id>"}` every few minutes until `settled`. For values already extracted (links proved, field-picture class 2): `'admit_now'` with `{"universities":["<p>"],"fields":[...]}` | at once after stage 7a, without waiting for anyone | the request is settled with write receipts per field. Check `preview` first: `can_run` true, `open_run` null, $0 |
| 9 | **Verify and close** | (a) held checks before and after (§4); (b) new receipts on the cohort (§4b); (c) 3 receipts checked against the stored page quote; (d) Website v3 and Zoho v3 for those courses; (e) stage 1 again; the university record; `CLOSED` | after stage 8 settles | the gain gate holds (completion mandate §2; for S3-FIELDCONFIG-2, `S3-FieldConfig-Top5.md` §3.1). **Gain 0 is never a close:** go back to 7a and §4 reasons, and either fix by configuration (stage 6 again) or write one BLOCKER per remaining course group |

### 1a. The gates for stage 7 (all must hold; check them in the qualify result before the switch-on call)
1. `passed` is true and `saved.state` is `qualified`; `version_tested` is your draft; `saved.check.ok` is true.
2. For each module you switch on: `row_rule.<module>.ok` ≥ `min_ok_rows` and `row_rule.<module>.contradicting` = 0 (fees and intakes); for English and entry, the case results pass (`security.mapping_case_verdict_v1` for every case on the job).
3. Every must-be-empty page is in `pages_without_block` (or its case returns no candidate); every `sample[].verdict` is `ok` or `ok_calendar`.
4. The draft is cumulative from the switched-on version (`base_versions`), changes only the keys in your hand-over, and you switch on only the modules your hand-over names.
5. The switch-on call returns `activated: true`. It applies its own gates (confirmed reader build, case results or agreement ≥ `mapping.activate_min_agree` and coverage ≥ `mapping.activate_min_coverage`); a refusal is logged with its reason. Never call it again with another baseline, job or version to get a pass.

## 2. Who runs which stage
| Stage | Configuration chat (S3-FieldConfig, -EN, -AE, -2, …) | COORD | S3-UniAdmit |
|---|---|---|---|
| 1–6 | runs them | — | reads only |
| 7, 7a | qualifies and switches on its own version through the §1a gates; posts `ACTIVATED`. Posts a `RULE` line for a live reader-rule change | sets RULE values within the hour; audits each `ACTIVATED` within the hour (§2a) | — |
| 8 | runs it **with its own lane key** where one is issued | — | runs it for universities whose chat has no key |
| 9 | runs it, writes the record, closes | audits closures (with S3-Build QA) | — |

**No relaying.** A configuration chat acts on its own findings and finishes the university itself, stages 1 to 9. Only three kinds of post go to COORD: a `RULE` line (a live reader-rule value, because it changes every course of the university at once), an `ACTIVATED` line (after each switch-on) and a `BLOCKER` line. COORD answers RULE lines within the hour. If a RULE waits longer, post `WAITING-COORD <rule key>` once and keep working another field of the same university.

### 2a. COORD's audit of a chat's switch-on
- The chat posts: `ACTIVATED · <university> · <module> v<new> (was v<old>) · qualify job <id> · rows ok <n> / contradicting 0 · empty pages <n>/<n> · <Melbourne time>`.
- In every hourly run COORD reads `pipeline.mapping_module_activations` (actor label `coordination`, reason starting with the lane name) and the version's qualification, and checks the §1a gates and the after-admission receipts.
- A switch-on that missed a gate, or whose admission wrote a wrong value, is switched back the same hour with `security.mapping_module_activate_service_v1('<p>', '<module>', <previous version>, 'COORD audit: <gate missed>', 'coordination')`, the values go through the governed withdrawal route, and the lane gets a notice. Two misses by one lane end its self-switch until the Platform Admin restores it.
- Platform Admin decision 21 Dec 2026 12:44 AEDT: this replaces "an author never qualifies or switches on its own draft" for configuration chats working a claimed university through this pipeline. The gates in §1a and the audit in §2a are the separation. It does not cover live reader rules (`RULE` lines), engine code, Pilot PRs, locks, Layer 4 or statuses set by hand.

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

### 4a. Which stored copy the read takes (stage 7a)
`<job>` is the saved-version job the version was qualified on. It compares each tested copy with the copy the university's own reads used in the last 48 hours.
```sql
with t as (
  select r.evidence_id, e.source_url, e.captured_at
  from pipeline.reader_job_results r join pipeline.evidence_artifacts e on e.id = r.evidence_id
  where r.job_id = '<job>' and (r.output->>'international_view') = 'true'),
latest as (
  select distinct on (e.source_url) e.source_url, r.evidence_id, coalesce(r.output->>'international_view', 'null') intl, e.captured_at lc
  from pipeline.reader_job_results r join pipeline.evidence_artifacts e on e.id = r.evidence_id
  where e.source_url in (select source_url from t) and r.route = 'fields_v1' and r.recorded_at > now() - interval '48 hours' and r.job_id <> '<job>'
  order by e.source_url, r.recorded_at desc)
select case when l.evidence_id is null then 'not read' when l.evidence_id = t.evidence_id then 'same copy'
            when l.intl = 'true' then 'other copy, declared view' else 'other copy, NOT declared view' end how, count(*) courses
from t left join latest l using (source_url) group by 1 order by 2 desc;
```
`not read`, `same copy` and `other copy, declared view` go on to stage 8. `other copy, NOT declared view` is the BLOCKER in stage 7a.

### 4b. New receipts on the cohort (stage 9)
```sql
select b.field, count(*) receipts, count(distinct d.course_id) courses
from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
where b.provider_id = '<p>' and b.created_at > '<stage 8 start>' and d.receipt_id is not null
group by 1 order by 1;
```

## 5. What is not available (21 Dec 2026)
- **UniFinder** (the governed AI that proposes reader rules from stored pages): `security.unifinder_lane_v1()` returns `UNIFINDER_MODEL_NOT_ROUTED` (no pinned model on the `engine_pilot` AI route) and nothing schedules `security.unifinder_run_v1()`. Stage 6 is done by the chat. UniFinder's saved drafts (last on 12 Dec) are a starting point only. Turning it back on is the Platform Admin's choice (a qualified, pinned model).
- **Chosen-course fees and intakes in stage 8:** paused until #2457 (release 100 §1) is live; whole-university requests only.
- **Central fee lists in the container:** wait for the C1 fee-schedule block (#2390, release 103).

## 6. Where it is used
- `S3-FieldConfig-Top5.md` §4 and §5 (S3-FIELDCONFIG-2's prompt) apply this pipeline to five universities.
- `MANDATE-UNIVERSITY-COMPLETION-V743.md` §2 (the unit of work) and §4a (capture) are stages 1–9 and 3.
- `MANDATE-ONDEMAND-V743.md` is stage 8.

## 7. Worked example: Western Sydney intakes, 21 Dec 2026
The steps above are the ones COORD ran when S3-FIELDCONFIG-2's hand-over gained nothing for 40 minutes.
1. **Hand-over** (#4197): draft v33 from switched-on v31, one key changed (`page_view.window_chars` 4000 → 13000, because the dates sat 6,413–12,236 characters into the international panel); saved-version job a915672e; 55 positive cases, 2 must-be-empty, 4 domestic controls.
2. **Qualify** (12:39): `uni_adapter_mapping_qualify_v2(…, 33, 'a915672e…', …, 'sample_only')` → passed; 20 sample pages; intakes `row_rule` ok 36 / contradicting 0; both must-be-empty pages in `pages_without_block`; saved as **v34**. (`active` is not a baseline value; the accepted ones are pilot, admitted, admitted_subset and sample_only.)
3. **Switch on** (12:39): `mapping_module_activate_service_v1(…, 'intakes', 34, …)` → activated, previous v31, build c769bd8e2940. Intakes only; the result listed fees as passed too, but fees were not in the hand-over and had 0 rows, so fees were not switched on.
4. **Which copy** (12:40, §4a): of 56 tested pages, 2 read the same copy, 40 another international copy (they had lost the dates to the 4,000-character window and read them on v34), 14 a domestic copy → BLOCKER engine, release 104 §4.
5. **Admit** (12:40): `preview` → 306 courses, 316 container items, about 32 minutes, $0, `can_run` true; then `run`, then `status` until settled.
6. **Verify**: §4 before 117 held checks on 55 courses; §4b after; 3 receipts against their quotes; Website and Zoho; the record.
Lesson: a hand-over that waits on someone else is a stall. The chat now does steps 2–6 itself, and COORD audits.
