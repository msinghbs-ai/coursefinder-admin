# UniFinder runner in the reader container (Pilot PR I): design

- **Approved by name:** Platform Admin, 10 Dec 2026 15:27 AEDT (RULE 0), relayed in COORD-20261210-1530-APPROVED-UFR. Sample rules: Platform Admin 15:29 (COORD-20261210-1535-SAMPLES).
- **Owner:** S2-Build.
- **Status:** built and rehearsed (migration `20261214180000`, rolled-back rehearsal run 48485854901).
- **Start:** confirmed by COORD-S1 (COORD-20261210-1655-PR-I): the dependencies were F and G. H was release order only.
- **Design answers:** S2 COORD (S2-20261210-1705-BUILD):
  - Q1: a governed `unifinder_prompts` table; `s553` is unchanged.
  - Q2: rules go inside the draft's own `rules` block.
  - Q3: the sample rules apply to qualify_v2 as well.
  - Q4: the same pinned qwen3-30b.

## Goal

The platform runs UniFinder by itself. Today a chat agent writes or fixes a university's mapping and reader rules. This moves that authoring step into the reader container.

The runner proposes configuration only:

- a mapping draft;
- reader rule proposals.

It never writes catalogue values or admits rows. Qualification, switch-on and admission stay with the existing governed steps.

## Reused machinery

The design builds on parts that already run:

- **The PR B pattern** (scholarship award read):
  - the signed job settings carry the model and the prompt;
  - the gateway lane accepts only its own pinned model and a prompt matching its SHA-256;
  - provider `data_collection` is denied, `zdr` and no fallbacks;
  - page text is fenced as untrusted;
  - each call is priced and reserved against per-call and daily caps;
  - results are recorded by a trigger, so there is no polling job.
- `security.uni_adapter_mapping_save_v1` (state `draft`) and `security.uni_adapter_mapping_qualify_v2` (baseline `sample_only`).
- The existing autoswitch (D72), which does the switch-on, including its first-cycle rollback check.
- The PR F sample rules (`security.entry_sample_pages_v1`), which leave out recorded exceptions and pages that failed before, stratify by study level, and record the sample's make-up. PR I generalises them to every field.

## Flow

### 1. Pick (database, run by a new catalogued rollup target `unifinder-runner`)

This is not a cron job, so the cron count stays at or below 140.

- **Candidates:**
  - universities with open gaps per field (`pipeline.gap_register`, plus coverage);
  - largest gap first;
  - at most `unifinder.universities_per_run`.
- **Skipped:**
  - a university whose current active mapping already passes for that field and whose remaining gaps are all recorded exceptions (typed hold, not offered, absent on page, a Layer 4 item);
  - a university that ran within `unifinder.retry_hours`, unless its cause changed. "Changed" uses `security.gap_cause_changed_at_v1` from PR G.

### 2. Input (stored copies only)

- The university's own stored pages and their `page_text_v1` text. Nothing new is fetched beyond the existing governed capture routes; the stored copy comes first and nothing is double-dipped.
- The pages are chosen by the sample rules:
  1. never a page whose course is a recorded exception or gap for that field;
  2. never a page that failed the same field on the same mapping version, unless its stored copy changed;
  3. stratified by study level in proportion to the university's courses, so a level with its own layout is read on its own pages;
  4. the make-up is recorded.
- The text is cut to `unifinder.page_chars`.
- The university's current mapping and the reader rule keys (`pipeline.reader_rule_keys`) also go in, so proposals can only use registered keys.

### 3. The model call (reader container to model gateway)

- **Route:** a new reader-container route, `unifinder_v1`.
- **Gateway lane:** `POST /v1/unifinder-author`. Same rules as PR B:
  - one pinned, qualified model, which must equal the gateway's `MODEL`;
  - the prompt is accepted only by SHA-256;
  - data collection denied, `zdr`, no fallbacks;
  - page text fenced with `fenceSourceText(stripHiddenContent(...))`;
  - a strict JSON schema for the answer.
- **Spend caps (G2):**
  - per call: `unifinder.cap_usd_per_call`;
  - per university: `unifinder.calls_per_university`;
  - per day: `unifinder.daily_cap_usd`, enforced by the gateway reservation ledger.
- No model or prompt is written in code.

### 4. The answer and what is saved

The answer is one JSON object:

- **`mapping_patch`:** module blocks for fees, intakes, english, entry or scholarships, in the existing mapping shape.
- **`rule_proposals`:** a list of `{field, rule_key, value, quote, evidence_id}`. The key must be registered, the value must match the key's `value_kind`, and the quote must be printed on the stored page.
- **`calendar_proposals`:** proposals only.

A result trigger checks the answer in the database and then:

- **Mapping draft:** the current mapping plus the patch, saved with `security.uni_adapter_mapping_save_v1(provider, mapping, 'draft', ...)`.
- **Rule proposals:** recommended to go inside the draft's own `rules` block (`mapping.rules.<field>.<key>`, which `security.reader_rule_v1` already reads from the active mapping). That way they take effect only if the draft qualifies and autoswitch switches it on. The runner never writes live `pipeline.reader_rules` rows. This is Question 2 below.
- **Calendar proposals:** a Layer 4 item or a relay to COORD. The runner never calls `calendar_decision_record_v1`.
- **Qualification:** then `security.uni_adapter_mapping_qualify_v2(..., 'sample_only')`, or for entry the PR F route, on a fresh stored-copy job with the sample rules. A pass only makes the version `qualified`. Switch-on stays with autoswitch. Passing alone never switches anything on.

### 5. Never

- write catalogue values;
- admit rows;
- call D74 functions;
- use a page that is not on the university's own site;
- bypass robots or a challenge.

### 6. Logging

Every run writes `admin_control_events` (area `unifinder`) with:

- the university and field;
- the pages read and the sample make-up;
- the draft version saved;
- the qualify result;
- the spend;
- the refusal reason, if any.

### 7. Settings (G2) and catalogue (G1)

- **Settings:**
  - `unifinder.universities_per_run`;
  - `unifinder.calls_per_university`;
  - `unifinder.daily_cap_usd`;
  - `unifinder.cap_usd_per_call`;
  - `unifinder.retry_hours`;
  - `unifinder.page_chars`;
  - `unifinder.sample_pages`.
- **Catalogue:** a catalogue row for the `unifinder-runner` target.
- **Route constraint:** a paste file widens `reader_jobs_route_check` with `unifinder_v1`, as for PR B.

### 8. The sample used by `uni_adapter_mapping_qualify_v2`

The Platform Admin's sample rules apply to `uni_adapter_mapping_qualify_v2` "if it is touched". PR I calls it, so the design applies the same rules to its `sample_only` sample through a guarded edit: exceptions and pages that failed before are left out, the sample is stratified by study level, and its make-up is recorded. This is Question 3 below.

### 9. Proving run

The AU universities that still have gaps after F, G and H. The report per university:

- the draft;
- the qualify result;
- switched on by autoswitch, yes or no;
- the coverage change.

## Questions to S2 COORD (and COORD-S1 where noted)

1. **The prompt.** The approval says the UniFinder v1.1 playbook is held "in the prompt registry with a sha check (s553)". But spec `s553` keeps `pipeline.prompt_templates` shadow-only: no migration or worker may read it. PR B kept the registry shadow and used the governed `scholarship_ai_prompts` table instead. Options:
   - (a) a governed `unifinder_prompts` table with versions, read by sha (recommended);
   - (b) amend `s553` to allow this one registry service, recorded in the register.
2. **Rule proposals.** Should they go inside the draft mapping's own `rules` block, so they take effect only when the draft qualifies and is switched on (recommended)? Or through `security.reader_rule_set_v1`, which makes them live at once?
3. **The qualify_v2 sample.** Should PR I apply the 15:29 sample rules to `uni_adapter_mapping_qualify_v2`'s `sample_only` sample as well (recommended, yes)?
4. **The model.** Use the same pinned model as the gateway (qwen3-30b, as PR B), or qualify a second authoring model? Authoring a mapping is harder than reading an award. A second model needs its own gateway variable and qualification.
5. **The start (COORD-S1).** May PR I be built before PR H merges? (S2BUILD-20261210-1646.)

## As built (10 Dec 2026)

### The prompt

- `pipeline.unifinder_prompts` holds the prompt as versions, with one active.
- `security.unifinder_prompt_set_v1(text, reason)` sets it (Platform Admin or the service) and logs the change.
- The lane sends the prompt with its SHA-256, and the gateway checks it.
- No prompt is set by the migration. **COORD sets the UniFinder v1.1 playbook text.** Until then the runner refuses with `UNIFINDER_PROMPT_NOT_SET` and spends nothing.

### The model

- The model is the governed route `ai_route_v1('engine_pilot')`'s first model, the D63 configuration-authoring route.
- On 10 Dec that route is held (`no_qualified_model`): qwen3-30b is not yet qualified for that service. So the runner refuses with `UNIFINDER_MODEL_NOT_ROUTED` and spends nothing until the model is qualified for the route (or COORD names another governed route).

### The runner

- **Target:** `security.unifinder_run_v1`, run by the rollup target `unifinder-runner` (catalogued, hourly at :23, no cron job).
- **Choosing work:**
  - picks universities and fields with `security.unifinder_candidates_v1`;
  - takes each university's own stored copies with a `page_text_v1` reading;
  - samples them with `security.field_sample_pick_v1`, under the 15:29 rules, recording the make-up.
- **Submitting:**
  - inserts a `pipeline.unifinder_runs` row for each call;
  - submits one job of route `unifinder_v1`, with a reader version of its own per run, so an earlier read is never reused.
- **Refusals (no spend):**
  - `ROUTE_NOT_ENABLED` until the paste file is run;
  - `UNIFINDER_DAILY_CAP` once the day's recorded spend reaches `unifinder.daily_cap_usd`.

### The gateway and reader route

- Gateway lane `/v1/unifinder-author` (`cloudflare/model-gateway/src/unifinder.ts`).
- Reader route `unifinder_v1` (`cloudflare/reader-burst/src/unifinder.ts`).
- **COORD deploys both,** gateway first.

### Checking an answer

`security.unifinder_record_v1`, run by trigger:

- **The block:** only a block for the run's field is used.
- **Rule proposals** must all hold:
  - the key is registered for the field, or for `all`;
  - the value is a list of words of the key's kind;
  - patterns compile;
  - the quote is printed on one of the run's stored pages.
- **Calendar proposals** are logged only.
- **What is saved:** at most a draft, through `uni_adapter_mapping_save_v1`, with the accepted rules inside the draft's own `rules` block.
- **What happens next:** the existing requalify workflow (`workflow_requalify_start_v1`, AU universities) qualifies the draft. Autoswitch decides switch-on.

### The qualify_v2 sample (Q3)

`uni_adapter_mapping_qualify_v2`'s `sample_only` sample now follows the same rules, through a guarded edit:

- `security.qualify_failed_pages_v1` lists pages that failed before on the same version with unchanged bytes, and they are left out;
- recorded exceptions are left out;
- the sample is stratified;
- `sample_make_up` is recorded.

A course is left out only when it is an exception for both fees and intakes, because the sample serves both.

### Rehearsal

- Five candidates were found, led by entry (37 open gaps) and fees.
- The sample picker returned a stratified make-up.
- The runner refused, as expected, with `UNIFINDER_MODEL_NOT_ROUTED`.

### Paste file

`docs/paste/PASTE-20261210-unifinder-route.sql` widens the route check. Run it after the migration is live.
