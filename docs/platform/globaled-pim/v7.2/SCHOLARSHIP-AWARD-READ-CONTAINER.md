# Scholarship award read on the reader container (Pilot PR B)

- **Approved by name:** Platform Admin, 10 Dec 2026 10:42 AEDT (RULE 0), relayed in COORD-20261210-1045-BUILD.
- **Owner:** S2-Build.
- **Status:** built and rehearsed (migration `20261214131000`, rolled-back rehearsal run 48442106423).
- **Waiting for:**
  - the route paste file to be run;
  - the gateway and reader-burst deploys, which COORD runs;
  - the rule values, which COORD sets.

## Problem

The scholarship award read runs on the edge today: `coverage-sweep` mode `scholarship_ai`, prompt `sch-extract-v3`, governed route `ai_route_v1('scholarship_extraction')`.

- The route has one model: qwen3-30b (`qwen/qwen3-30b-a3b-instruct-2507`).
- It is held today for `balance_stale`, because the edge balance reading is about 8,100 minutes old.
- It fetches each page again.

The reader container already holds the page text of about 7,975 stored scholarship pages (route `page_text_v1`, read 9 to 10 Dec 2026). But the model gateway (`studysearch-model-gateway`) served only fixed prompts, and the scholarship prompt was not one of them. So the award read could not run from the stored text.

## Design (as built)

### 1. Model and prompt come from governed data, never from code

- **Model:** the first model of `ai_route_v1('scholarship_extraction')`.
- **Prompt:** the active governed scholarship prompt, `pipeline.scholarship_ai_prompts` (today version 3, SHA-256 `1e507e1a…`). It is read with its SHA-256 computed by the database.
  - A new wording is a new version there.
  - The shadow prompt registry (`pipeline.prompt_templates`) is not read. Spec `s553` keeps the registry shadow only.
- **Lane function:** `security.scholarship_award_lane_v1()` returns `model`, `model_code`, `prompt`, `prompt_sha256`, `prompt_version` (`scholarship_ai_prompts:<n>`), `max_tokens` and `cap_usd`. It returns a refusal when the route has no model or no prompt is active.
- **Where it travels:** the lane goes in the job's signed settings as `award`.
- **Gateway lane:** `POST /v1/scholarship-award` (`cloudflare/model-gateway/src/scholarship-award.ts`) accepts the request only when:
  - the model equals the gateway's own pinned `MODEL`. A different award model would need a second gateway variable, on request;
  - the SHA-256 of the prompt equals `prompt_sha256`;
  - there is no `models` fallback list;
  - the bundle is one or two parts (the page, and the linked eligibility page when it is stored), each at most 60,000 characters.
- **Model request settings:**
  - temperature 0;
  - the strict version 3 JSON schema (`scholarshipExtractRequest`, shared with the edge);
  - provider `data_collection: "deny"`, `zdr: true`, `require_parameters: true`, `allow_fallbacks: false` (s811).
- **Spend:** each call is priced and reserved against `cap_usd` and the gateway's daily cap before it runs, then settled. The model and the bill are verified on the answer.
- **Untrusted page text:** each part is passed through `stripHiddenContent`, then fenced with `fenceSourceText`.

### 2. A route on the reader container

- **Route:** `scholarship_award_v1`. The reader-burst Worker reads no page bytes for it and starts no container. It sends one request per item to the gateway over the `MODEL_GATEWAY` service binding (`cloudflare/reader-burst/src/award.ts`). The item's output is the parsed answer, model, cost, tokens and prompt version.
- **Input:** each dispatched chunk carries only its own items' stored inputs as `award_by_evidence[evidence_id]` (`security.scholarship_award_settings_v1`). Each input holds:
  - the latest `page_text_v1` reading on the evidence's own sha, cut to `scholarship.award_page_chars`;
  - its title and heading;
  - the scholarship's name, the provider, and the currency from `ref.countries`.
  An item that cannot be read carries a refusal, for example `AWARD_PAGE_TEXT_MISSING`.
- **Submit:** through the existing `public.svc_ondemand_submit_v1`, edited in place behind an md5 guard on the post-s1881 body, so PR D's in-flight check is kept. The edit:
  - accepts the route;
  - adds the award lane to the settings and refuses with `INVALID_INPUT` when the lane is refused;
  - sizes jobs by `scholarship.award_items_per_job`;
  - adds the per-chunk inputs to the dispatch body only.
- **Other edits:** `security.reader_job_open_v2` and `pipeline.reader_route_domains_v1` (domain `scholarships`) accept the route.
- **Admission:** nothing is fetched and nothing is admitted by the container.

### 3. Checks come from rules, not code

`security.scholarship_award_checks_v1` checks each answer against the stored text, with the same keys as the edge's `checkScholarshipAnswer`: `name`, `audience`, `offered`, `value`, `value_is_maximum`, `levels`, `courses_found` and `dates`.

- **Quotes:** each quote must be printed on the stored text (letters and digits compared).
- **Word tests:** every word test is a reader rule, so no word list is written in code (RULE 0.5 and 0.7):
  - `all.scholarship_international_patterns` and `all.scholarship_domestic_patterns`: who the award is for;
  - `all.scholarship_audience_negation_patterns`: an exclusion never proves international;
  - `all.scholarship_full_tuition_patterns`: full-tuition awards;
  - `all.scholarship_maximum_patterns`: this already exists (PR-C C9).
- **The university's own award rules:** the structured entries of its active scholarships mapping (`scholarships.rules`: `amount_regex`, `component_label_regex`, `currency`, as the C9 observer reads them). They give `value_mapping_rule`. On the ACU rehearsal, `value_mapping_rule` was `true`.
- **Empty rules:** a rule that is not set proves nothing, so the answer is held. `rules_set` reports which rules were present. A gap is better than a wrong value.
- **Invalid patterns:** an invalid pattern fails every check (`rule_error`). It never errors the record.

### 4. One governed outcome

Each result is recorded by `security.scholarship_award_record_v1` through the existing path. Nothing new decides admission.

- **Recording:** one `pipeline.scholarship_ai_queue` row (`run_kind` `reread`, the governed re-read kind), then `public.svc_scholarship_ai_record`.
- **Unchanged:** the model chain, confirmation, Layer 4 and the `scholarship_ai_facts_v1` admission rules. A re-read that does not prove a fact keeps the admitted award: the rehearsal returned `unproven_kept`, and the award stayed active.
- **Incomplete answers:** an answer missing any required key of the version 3 contract is recorded as a failed read (`AWARD_ANSWER_INCOMPLETE`) and is never applied. A partial answer can never change an admitted award.
- **Trigger:** `scholarship_award_result_tg`, `AFTER INSERT` on `pipeline.reader_job_results` for the route, records each result as it arrives. There is no new scheduled job (G1). A failure is logged to `admin_control_events` and never fails the result.

### 5. Settings (G2)

| Key | Value | Range | Unit |
|---|---|---|---|
| `scholarship.award_page_chars` | 14000 | 1000 to 60000 | characters |
| `scholarship.award_max_tokens` | 3000 | 500 to 6000 | tokens |
| `scholarship.award_cap_usd` | 0.02 | 0.001 to 1 | USD per read |
| `scholarship.award_items_per_job` | 100 | 1 to 500 | pages per job |

### 6. Route constraint (paste file)

`pipeline.reader_jobs.reader_jobs_route_check` lists the routes a job may carry. An applied migration never drops a constraint, so the widening is the paste file `docs/paste/PASTE-20261210-scholarship-award-route.sql`, as for s1605 and s1628.

- The Platform Admin runs it after migration `20261214131000` is live.
- It is guarded: it stops unless the migration is live and the constraint is the 10-route list read on 10 Dec 2026.
- Until it is run, an award job cannot open, so nothing runs early.

### 7. Deploys and rule values

- COORD runs the deploys of the model gateway and the reader-burst Worker, and confirms the build. S2-Build posts "ready for deploy".
- COORD sets the values of the four new rule keys:
  - `all.scholarship_international_patterns`;
  - `all.scholarship_domestic_patterns`;
  - `all.scholarship_audience_negation_patterns`;
  - `all.scholarship_full_tuition_patterns`.
  These are registered with no values (`regex_list`, unit `patterns`) and are set with `security.reader_rule_set_v1`.

## Guards

- `tests/uat/cf-247-scholarship-award-read-contract.spec.mjs` (4 tests) covers:
  - the gateway lane: prompt hash, pinned model, deny and zdr, reservation, and the fence;
  - the Worker route;
  - the migration: lane from the governed route and prompt, registry not read, mapping rules, contract keys, settings, rule keys with no values, the trigger, and nothing dropped.
- `s1320` allows exactly one more service-binding call (`/v1/scholarship-award`) and still forbids any other outbound call or key.
- `s811`: data collection is denied.
- `s553`: the prompt registry stays shadow only, unchanged.
