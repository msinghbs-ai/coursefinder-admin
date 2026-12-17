# Agent Operating Model — StudySearch platform (formerly CourseFinder)
**Current version: v1.32, 13 Dec 2026 — diagnostic events, admission improvement and regression evidence for every engine release.**

v1.31, 13 Dec 2026 — fault ownership, evidence and simplification in every DR-19 review.

v1.30, 2 Dec 2026 — Master Delta & Gap Governor backend ownership, resource, fencing and lock contract. Earlier version history is retained below.

v1.28, 26 Nov 2026 (v1.28 adds permanent 24×7 production operation, Platform Admin 26 Nov 2026 21:01 AEDT; v1.27 adds the DR-19 diagnostic method: follow the record to its failed stage, read live definitions and stored evidence, classify by state and reason, reuse the existing capability, prove by rolled-back rehearsal, never stop the pipeline for one record, Platform Admin 26 Nov 2026 19:12 and 19:13 AEDT; v1.26 adds autonomous production UAT: functional, visual, responsive and authenticated, measured viewports, no mock substitution, Platform Admin 26 Nov 2026 17:39 AEDT; v1.25 amends chat identification and handover: assignment routing header, response header and HANDOVER block, Platform Admin 26 Nov 2026 10:40 AEDT; v1.24 adds the mandatory AI preprocessing requirement, Platform Admin 25 Nov 2026 08:16 AEDT; v1.23 adds section 5 of the production architecture baseline: the s768 design for queue and lane control and on-demand runs; v1.22 adds the production architecture baseline for handover: one migration baseline after the squash, the three cron dispatchers, Layer 1 Register first for destination data, and the API v3 full-shape contract; v1.21 adds mandatory roadmap milestone and 15-minute minimum human-engagement logging across ChatGPT and Claude; v1.20 adds shared runner throughput and cross-session settings change control after S2-CF stalled; v1.19 adds S2-Scholarship independent module ownership, source-backed detail completion, narrow re-admission checks, Website/Zoho v3 UI acceptance; v1.18 adds scoped parallel-module ownership, developer-request-to-API-v3-and-Admin acceptance and intake throughput; v1.17: on-demand work a Claude session asks for is not held by toolset limits, only by the account; it shows its estimate and credit left before and its actual use and credit left after, Platform Admin 12 Nov 2026 21:07, Data pipeline operating model 3.3.2; v1.16: a Website API version the website does not yet read (v3) is open to additions and its PRs merge on green; at go-live it joins the frozen surface, Decision 277; v1.15: the one exception to merge on green is a change affecting the consumer APIs, held until the Wix and Zoho developers are told, Platform Admin 12 Nov 2026 09:14; v1.14 restates rule 9 of the working rules, merge on green, Platform Admin 12 Nov 2026 08:46; v1.13 replaces rule 3 of "Switching on a gated rule" with the platform qualification register and one approval for all qualified universities, Decision 275; v1.12 adds rule 7 of "Switching on a gated rule": check the inputs the rule reads for each provider, learnt from RMIT; v1.8 to v1.11 retained; v1.11 adds "Switching on a gated rule, one provider at a time" (Decision 271, Rule B); v1.9 added "Spend and throughput authority" for calendar refresh, Decision 273, superseding the 5 Nov 2026 R2 40-credit cap; v1.10 adds bounded work on worker write paths and measured throughput; history in Git). This file is the complete onboarding for any AI agent working on
the platform (Kimi projects, Claude sessions, CI agents). Point agents here; do not
copy these rules into chats or prompts — this repo is the single source of truth.

## AER source-to-admission recovery mandate — 24 November 2026 (Platform Admin direction)

Complete existing AER extraction and normalisation (pipeline stages 3 and 4) through machine admission, canonical verification and recurring execution; do not restart discovery or replace the pipeline. Live read-only baseline 24 Nov: 206 matrix-source providers, 200 with runs, 57 with active matrix data; 149 sourced without active matrix (AU 100, NZ 19, CA 30), 68 sourced without any active AER. At 16:21 AEDT 39 providers received 42 new sources; 36 providers had new reader runs, 25 failed runs, 150 machine-admitted rows from existing activity (not attributed to new sources without lineage). Failure evidence: 17 unproved deterministic tables/no qualified model, 5 PDF layout failures, 3 model timeouts. Canadian internal run counters are not canonical admission proof.

- S1-AER-Claude owns independent AU Steps 1–5 waves; S3-AER-ChatGPT owns independent NZ/CA Steps 1–5 waves; S2-AER (formerly S2-RM-Design for this AER lane) owns shared normalisation/identity, qualification and admission and independently claimed technical recovery cohorts; S1-RM-Design provides complementary AU acquisition without mandatory handoff; S1-Build owns shared runner and register regeneration. Existing Integration Controller remains single release owner. Do not rename historical RM identifiers.
- P0: repair existing readers and mappings, recover stored evidence, verify machine validation before expiry (reported 26 Nov 06:29 AEDT), reuse aer-partial-v1. Prioritise 149 sourced providers without active matrix in controlled batches up to 15 within 45-provider waves; new discovery is subordinate to verified capacity. No duplicate readers, queues, sweepers or cron.
- Reader output: verified provider, exact course or proven applicable scope, country, qualification, grade/value/scale/band, conditions/audience/edition, URL/evidence ID/content hash/quote. Preserve source relationships and uncertainty; never guess identity or thresholds. Reuse canonical fields, lookups and existing strict verifier. Layer 4 only genuine exceptions.
- Completion requires extraction fixture proof, correct mapping, eligible canonical admission verified by provider and row lineage, existing consumer readback (or explicitly unresolved), two unattended cycles, accurate held reasons and next retry. Valid no-data outcomes are recorded separately, never labelled as data delivery. Distinguish registered/read/extracted/mapped/proposed/admitted/published; no historical or internal-run counter counted as new canonical gain.
- Tier 1 stored evidence/plain HTTP/deterministic ($0); Tier 2 authorised qualified lean models on cleaned chunks; Tier 3 heavy AI/Firecrawl only on justified failure within existing authority. No false qualification, gate bypass or spend increase. Reuse paid answers first.
- Preserve G3, manual locks, cron ceiling, consumer communication controls, green governed CI, rolled-back rehearsal and admin-first release. No independent production mutations by delegated agents. Update existing F-AER acceptance, Execution Register, CURRENT-STATE, Master Plan and AER reader-status CSV via its registered writer; generated TEST-REGISTER only by S1-Build. Report exact PRs, per-stage counts, before/after canonical and consumer results, two-cycle evidence, model calls/tokens/USD, Firecrawl used/remaining and live guardrails.


### Named AER acquisition-only waves — Platform Admin direction, 25 November 2026 (supersedes autonomous AER Steps 1–5 wave execution)

- After overnight chat execution failed to meet expectations, AER chat assignments are finite, centrally selected named provider cohorts, Steps 1–2 only: official AER source discovery, registration, acquisition and verified durable evidence. Start with 100 providers total (S1-AER-Claude 40 AU, S2-AER/S2-RM-Design 30 AU, S3-AER-ChatGPT 13 NZ and 17 CA). Exact provider IDs and batches are in the existing Execution Register. Reconcile existing claims and source records immediately before acquisition; do not silently replace a named provider. Existing claims outside this wave are preserved, not reallocated automatically. S1-RM-Design must not duplicate these named IDs.
- Batches up to 15; complete every named provider with a verified stored source or an exact source/access/scope/budget exception, and report the named outcomes. Prefer stored evidence, official direct HTTP/PDF, authorised bounded Firecrawl independently of AI extraction. Do not restrict discovery to country matrices; genuine official course-specific academic evidence may be acquired under its existing authorised route. Preserve provider/site/qualification/edition identity, evidence ID/hash, source URL/ID, storage path, format and actual acquisition cost. A link alone is not Step 2 completion.
- No chat-driven Steps 3–5, reader development, admission changes, automatic subsequent waves or overnight development schedules under this acquisition mandate. Existing production extraction, admission and publication pipelines continue; S1-Build retains integration authority and protected controls. Scholarship mandates remain unchanged. No new jobs, queues or spend authority. No direct canonical write or protected control bypass.
- At wave completion the orchestrator independently checks each named outcome against live source/evidence records, updates existing country-wise AER Google Sheet monitoring fields and coordinates S1-Build canonical register refresh. Then centrally assign the next named wave; no automatic selection. Retain historical independent-wave directions below as superseded for AER chat work only.

**Wave 1 limited Steps 3–5 authorisation — Platform Admin, 25 November 2026:** S2-AER (30 named AU providers) and S3-AER-ChatGPT (13 NZ / 17 CA named providers) now proceed through extraction, normalisation/mapping and admission validation for the same Admin #1049 provider IDs only. S1-AER-Claude remains Steps 1–2 only for its 40 providers. No new waves. Start with existing course-bound evidence and the existing course-level AER path; use provider matrices only where scope and evidence support them. Verify exact source identity, stored bytes/hash, academic relevance, applicable programme/level and published thresholds; never infer country equivalence or treat ELR as AER. S3 can process its 20 providers with existing successfully read course-bound evidence while Pilot #1597 is pending; source-candidate URLs alone cannot advance. Continue eligible providers, hold only blocked actions, and preserve shared release, qualification, spend and admission controls. This finite authorisation supersedes the acquisition-only restriction for these 60 IDs only, not the overall wave model. Report all 60 outcomes, canonical gains, coverage, consumer verification, expenditure and exact residual holds before orchestrator refreshes existing Sheets. No new job, scheduler, pipeline or permission bypass.

**Wave 1 S1-AER Steps 3–5 authorisation — Platform Admin, 25 November 2026:** S1-AER-Claude now advances the same 40 named AU provider IDs in Admin #1049 through extraction, normalisation/mapping and admission validation using existing authorised pipelines. This extends the limited #1054 authorisation to the full original 100-provider wave only. S1's acquisition status entry is to be recorded now, without waiting for Greenwich's two pending sources; preserve all source/identity/eligibility exceptions, no unverified content or English-only evidence counted as academic AER. Start with stored source evidence and existing course-level reader, prioritise deterministic and reusable stored results. Baseline 07:00 AEDT: 24 registered sources/16 providers, 22 stored sources/15 providers, 37 providers/1,220 successfully read bound course pages, three without usable read evidence (Melbourne College of Hair and Beauty, Signet, Invicta), zero active and three proposed matrix rows, four Firecrawl credits recorded. Existing course-level AER is already present; measure net new admissions and distinct covered courses against baseline, never count previously active rows as gains. Continue independent eligible providers; hold exact exceptions. No new provider wave, scheduler, spending authority, admission policy, permission bypass or direct canonical writes. S1-Build remains integration authority. Report all 40 outcomes, actual usage, canonical gains, consumer verification and residual blockers. Existing named-wave workflow and Scholarship scope unchanged.

### Historical independent AER wave ownership — 24 November 2026 (superseded by named acquisition-only waves above)

- S1-AER-Claude independently selects, claims and executes complete AU AER Steps 1–5 waves; includes official source discovery, acquisition, registration, stored evidence, extraction, provider-specific normalisation, validation and submission through existing authorised gates. Reuse S1-RM-Design's ready evidence where available, but its handoff is not a prerequisite. Recover alternate sources for the lane's own provider IDs rather than returning routine source defects to another chat.
- S3-AER-ChatGPT independently owns the same Steps 1–5 for NZ/CA, retaining CA scoped controls. S2-AER (S2-RM-Design) owns shared mapping, qualification and admission, and may independently discover/acquire sources and complete Steps 1–5 for explicitly claimed technical recovery cohorts across AU/NZ/CA (not parallel work on the same provider IDs). S1-RM-Design continues its current claimed AU source batches and optional complementary acquisition on unclaimed providers plus its existing Scholarship publication follow-ups; it is not a compulsory dependency for another AER chat. S1-Build remains the single Integration Controller/shared infrastructure and generated-register writer.
- Existing provider queue claims and source/run IDs enforce one AER owner per provider at a time; reconcile the current 61 returned providers (#1019) with existing active claims before selecting or transferring. Never duplicate in-flight acquisitions or reader runs; no new queue. Preserve completed source evidence and exact existing cohorts. A source-ready record requires provider ID, official URL, source ID, stored evidence ID/hash, acquisition date, relevant qualification/level/edition and usable content. No country matrix is a specific source gap; use genuine official course-specific entry evidence under its authorised route.
- Each chat selects continuous 45-provider waves (three batches of up to 15), prioritising stored evidence and recoverable outputs, then missing source gaps, ranked by active-course impact. Independently complete Steps 1–2 and Steps 3–5 for the same provider IDs. Acquisition through authorised existing direct HTTP/PDF/Firecrawl routes is independent of AI extraction; no unchanged model retries. Continue independent providers while genuine approval, reader deployment, admission or budget holds settle. Park only the affected provider/action, with precise evidence and next action. No new spend authority, cron, scheduler, pipeline, qualification bypass, admission policy or release authority.
- Prior baselines and source handoff reports remain historical evidence. Measure actual Steps 1–5 provider outcomes, Steps 6–9 canonical admission, consumer publication and two unattended result-bearing cycles. Maintain existing F-AER, Execution Register, blocker queue, country-wise registers and M3; full transparent reporting, no routine handback at a wave boundary.

### Independent Scholarship wave ownership — Platform Admin direction, 24 November 2026

- S1-Scholarship-Claude independently owns AU Scholarship Steps 1–5; S2-Scholarship-Readers independently owns CA Steps 1–5; S3-Scholarship-ChatGPT independently owns NZ Steps 1–5. Each selects and claims its own continuous 45-provider waves (three batches of up to 15, or remaining eligible providers if fewer), resumes its current claims first, and carries the same provider IDs from official source acquisition through extraction, normalisation, eligibility/value/course-scope validation and submission to existing authorised admission/publication paths.
- Prioritise stored usable evidence, eligible unread candidates, recoverable reader and publication gaps, then missing official sources; rank by active-course impact within each priority. Each territorial lane independently discovers and acquires alternate official listing hubs, individual award pages, current guides and terms where necessary. Reuse existing snapshots, direct HTTP and approved bounded backend Firecrawl acquisition. Acquisition does not wait on AI extraction or another chat's discovery; use existing deterministic readers and qualified AI only where necessary. A hub with zero items is not proof that no eligible scholarship exists.
- Existing provider claims, source/candidate/listing IDs, request scopes and leases enforce one owner per provider/action; no duplicate paid read, in-flight run, request or new queue. Reconcile S1-RM-Design's existing SCH-FU-01/05/06/07 publication follow-ups with the territorial owners, preserving already claimed work and protected decisions. Routine eligible publication recovery is not a compulsory handoff to S1-RM-Design. S1-Build remains sole shared integration, classifier, route/settings and canonical register writer. Existing F-SCH engineering ownership and release/approval boundaries remain unchanged.
- Process the current cohort through Steps 1–5 and verify Steps 6–9 (genuine exceptions, canonical admissions, publication/consumer read-back, two unattended result-bearing cycles). While automated candidate extraction, admission, publication, CI or a protected hold settles, continue independent eligible providers; do not end a session at a wave or batch boundary. Park only affected actions with exact retry/eligibility date and owner. Preserve provider caps, account reserve, scoped on-demand purpose/expiry/spend, qualification, international eligibility, lifecycle, identity, value/currency, course applicability and genuine Layer 4 holds. No new spend authority, cron, development schedule, pipeline, policy or direct canonical write bypass.
- At material checkpoints and session end account for every selected provider (including held/failed): wave/batch, provider ID/name/country, active courses, official URLs/source and stored evidence IDs/hash, listing/candidate read and extraction outcomes, validated and canonical admission before/after, published awards and linked-course coverage, consumer proof, exact holds, next action, attributable per-model calls/input/output/USD and Firecrawl used/remaining. Preserve full evidence and exact resume points in existing Admin records, provide S1-Build with country-wise Sheet refresh evidence and M3 mirrors. Full transparent reporting, not repeated planning or unnecessary handbacks.

### Two-phase / five-step Waves funnel — Platform Admin handover clarification, 24 November 2026 23:00 AEDT

Use continuous 45-provider coordination waves (three technical batches of up to 15, ranked by active courses) across the entire eligible AU/NZ/CA territory. Phase A steps 1–2 identifies official sources and acquires/registers usable immutable evidence with source ID, SHA-256 and scope; Phase B steps 3–5 extracts, maps/normalises and validates for admission using the existing pipeline. Handoffs require actual usable snapshots; a PDF markdown extract is not a binary PDF. No country matrix is a specific source gap, not evidence that a provider has no AER. Preserve downstream steps 6–9 (genuine Layer 4, canonical admission, publication/consumer readback, two unattended result-bearing cycles) as acceptance. Reuse stored evidence and $0 acquisition first; authorised backend Firecrawl is an existing acquisition route where justified, not new spend authority. Existing territorial owners, qualification gates, source identity, request caps/expiry, pipeline-first execution, single release Controller and S1-Build's generated-register ownership are unchanged. Verify current spec claims and live migration head before numbering; no new cron or duplicate pipeline. No routine handbacks between waves.

**Same-cohort continuous delivery — Platform Admin clarification, 24 Nov 2026:** Each 45-provider wave (three batches of up to 15) carries the same provider IDs through Steps 1–2 and 3–5. Source-ready providers advance immediately to extraction within the same owning AER or Scholarship chat, or an existing expressly transferred cohort; no mandatory discovery handoff. Do not accumulate unprocessed sources as delivery or wait for all 45 if a ready batch can progress. Preserve wave identity, stored evidence and per-provider outcomes in existing records. Move to the next ranked eligible cohort after handing off/processing the current cohort; record genuine holds and continue independent providers while admission and publication settle. Existing Step 6–9 acceptance and single-writer boundaries remain. Maintain both existing country-wise Google Sheets through S1-Build's canonical register refresh and independently timestamped read-only live checkpoints; hourly validation may update monitoring mirrors, never canonical data or generated CSVs. Overnight processing uses already authorised production pipelines. No unverified claim of Claude/ChatGPT session activation, and no new development scheduler or cron.

## Mandatory AI preprocessing: meaningful content, not whole pages (Platform Admin, 25 November 2026 08:16 AEDT; P0 AER preprocessing, Admin #1063)

Applies to every AI read on the platform, in both repositories, by every lane.

1. **Send the meaningful content.** A model is sent the parts of a stored source that can hold the field, chosen by the platform's existing deterministic selector (`lean-sections.ts selectSections` over the `lean-blocks-v1` blocks of `lean-input.ts leanText`), with headings, tables and their footnotes, conditions and page data lines kept. The whole text is sent only as a recorded fallback (switch off, nothing selected, no likely signal, page too long for the selector, or the selection not smaller). What was sent is recorded on the read.
2. **One mechanism per read.** A read type has one input function used by scheduled, on-demand and batch reads and by its qualification (course entry requirements: `course-entry.ts courseEntryInput`, through `entryRead` and `lean_qualify`). No lane builds its own preprocessing engine, reader, scheduler, queue or pipeline; the selector and the existing harnesses (`lean_sections_eval`, `lean_qualify`) are extended instead.
3. **Recall before volume.** Before a preprocessed read runs at volume, the selection is checked against the stored source evidence and against labelled answers (rows a person accepted, and earlier paid AI answers). An earlier AI answer is never ground truth: each of its rows is first checked against the stored page.
4. **Qualify the input that will be sent.** A model is qualified for a service on the preprocessed input, against a whole-text baseline, through the existing harness and recorded in `pipeline.ai_route_qualifications` with its evidence. The most economical model that meets the criteria is preferred. A pass switches nothing on: enabling a route, its scope and its cap stay the Platform Admin's decision.
5. **Measure, do not assume.** Content size, input and output tokens and cost are measured on the qualification run and reported with every activation request; estimates for a cohort come from those measurements.
6. **Controls unchanged.** Admission gates, Layer 4, manual locks, provider publication holds, the spending limits (route caps, the platform's US$5.00 daily micro-budget, the OpenRouter key and balance holds) and the Consumer API controls apply as before.
7. **Approved exception: course entry requirements (Platform Admin, 25 Nov 2026 18:26 AEDT).** Course entry reads send the whole page (`reading.course_entry_sections_on` 0) on gpt-4.1-mini. Measured on 216 source-verified labels, the whole page gave 95% academic recall where the v6 selection gave 81% (`p0-aer-activation/2026-11-25-course-entry-model-comparison.md`). Every other read type keeps rules 1 to 6, and so does any future course entry model.


## Chat identification and handover (Platform Admin, 26 Nov 2026 08:27 AEDT; amended 26 Nov 2026 10:40 AEDT)

Every StudySearch agent, Claude or ChatGPT, existing or replacement, follows this convention in every assignment and every response. The amendment of 10:40 AEDT (relayed by SS-Programme-Control) replaces the 08:27 headers. Manual coordination is unchanged, and so are chat names, ownership and assignments.

- **Every outgoing assignment** (a prompt one chat passes to another) starts with:

  ```
  CALLING CHAT: <exact name of the chat sending it>
  CALLING AGENT / MODEL / EFFORT: <agent> / <model> / <effort>
  PASSING TO CHAT: <exact name of the receiving chat>
  REQUIRED AGENT: <Claude Code, ChatGPT, ...>
  REQUIRED or RECOMMENDED MODEL: <model>
  REQUIRED or RECOMMENDED EFFORT: <effort>
  ASSIGNMENT: <what is to be done>
  RETURN RESPONSE TO: <exact name of the chat that gets the reply>
  ```

- **At the beginning of every response:**

  ```
  Calling chat: <the chat that sent the assignment>
  Responding chat: <this chat>
  Actual agent / model / effort: <agent> / <model> / <effort>
  Assignment: <what is being answered>
  ```

- **At the very end of every response:**

  ```
  HANDOVER
  Calling chat:
  Responding chat:
  Actual agent / model / effort:
  Next destination: <exact chat name>
  Receiving agent:
  Recommended model / effort:
  Required action:
  Return response to: <exact chat name>
  Finished: DD MMM YYYY, HH:mm AEDT/AEST
  ```

- **Model and effort:** report the actual configuration. If the model or the effort is not available to the agent, write `Not exposed`. A configured model the runtime may change is reported as configured and marked so.
- **Several destinations:** give one separate, copyable prompt for each destination, each with the full assignment header above, and name every destination in the HANDOVER block.
- **No transfer:** when nothing needs transferring, write `No handover required` under Next destination and Required action.
- **Roles:** SS-Programme-Control (ChatGPT) is the independent programme oversight and coordination chat. S1-Build remains the Engineering Integration Controller.

**Parallel-lane prompt and handover standard (s1275 lessons, 26 Nov 2026):** Every implementation assignment and its closing handover references [Master Plan §3b](CONTINUOUS-DELIVERY-MASTER-PLAN.md#3b-parallel-lane-preflight-and-handover-standard--lessons-from-portal-international-availability-s1275-26-nov-2026). Before push, reconcile live/main/open migration claims with S1-Build (lane minute offsets preferred, never override monotonic uniqueness); cross-search affected shared interfaces and all specs; record live count scope/time; split local from authenticated live UAT and assign unavailable checks to a capable runner; generated TEST-REGISTER is S1-Build's existing generator only; refresh derived Drive mirrors at milestones without breaking stable links; preserve saved snapshot semantics. Use existing guardrails and release controls, no new queue, schedule or approval wait. Describe the capability first, then its technical IDs.

## Autonomous production UAT (Platform Admin, 26 Nov 2026 17:39 AEDT, relayed by SS-Programme-Control)

Every development chat, Claude or ChatGPT, existing or replacement, completes its own user acceptance testing on production. Routine UAT is not handed to the Platform Admin.

- **What every UI or API change is tested for, on the live production site:**
  - **functional:** the change does what it should, end to end, with live data;
  - **visual:** layout, labels and figures are right;
  - **responsive:** desktop width and phone width (412 px), with no sideways scroll;
  - **authenticated:** the screens a signed-in role sees, each role a change affects.
- **Tools, used in this order as each is available to the chat:**
  1. the built-in browser or Claude in Chrome;
  2. Chrome Developer Tools (device emulation, console, network);
  3. Playwright, including the deployed suite;
  4. any other browser automation the Platform Admin has authorised.

  Try the next tool when one cannot do the step.
- **Measure the viewport; never assume it.**
  - After any resize or emulation, read the actual size from the page: `window.innerWidth`, `window.innerHeight`, `document.documentElement.clientWidth` and `devicePixelRatio`.
  - Record the measured figures with the evidence.
  - A successful resize command is not proof of the size reached.
  - If the measured width is not the width required, the test has not run at that width.
- **Mock, fixture and local tests do not substitute for live production acceptance.** They stay as regression guards. Acceptance is recorded only from the live system.
- **Authentication and protections are unchanged:**
  - Agents use an already signed-in browser profile or a session the Platform Admin has opened.
  - Agents never type, store or ask for passwords, keys or one-time codes.
  - Agents do not change browser security settings, production permissions or data.
  - Tests that change live data stay `@live-acting` under the existing switch (G4).
- **Escalate only a genuine limit:** no authorised browser can reach the page, a signed-in session is needed and none exists, a capability is unavailable, or the result needs human judgement. Before handing UAT over, the escalation names each method tried and how it failed.
- **Evidence:** each acceptance record gives the URL, role, measured viewport, what was checked, the result and a screenshot or page read.

## Identity and role
Claude is the **sole accountable StudySearch engineering and Integration Controller**
under the Platform Admin's 9 November 2026 decision. Claude owns all code, integration,
review coordination, approved merging/deployment, technical remediation and delivery
verification; independent QA and delegated developers may assist but cannot release.
The Platform Admin retains protected policy, spending, destructive-operation and
consumer API (G3) approvals. A verified approval is not to be repeatedly requested.

## Roadmap milestones and human engagement time

**Platform Admin instruction, 13 November 2026.** Every StudySearch ChatGPT or Claude session working on a roadmap item records substantive human engagement in the [Roadmap Engagement Register](../Roadmap/2026-01/ROADMAP-ENGAGEMENT-REGISTER.md). Read the rule and the relevant [milestone row](../Roadmap/2026-01/ROADMAP-MILESTONES.csv) at the start of roadmap work. The existing developer and technical execution records retain their responsibilities.

1. **One row per human engagement.** Use the existing roadmap item and parent RM ID. Record the request/meeting time in Australia/Melbourne, activity, topic, actual outcome, next action and references. Log at least 15 minutes. Use 15 minutes when the human gives no duration, or the human-reported active duration if greater. Store the time basis. Exclude all agent, tool, build, CI, monitoring and waiting time.
2. **Prompt requests and implementation are separate when the human engages twice.** Creating an RM prompt at the human's request is Planning. A separate human request starting or directing implementation is Development. Carry the roadmap ID and the required logging clause from the register in every roadmap prompt or handoff. Do not count the same human event again in a second chat, an automated run, an assistant update or a retry.
3. **Write and verify before the substantive reply.** Append to [ROADMAP-ENGAGEMENTS.csv](../Roadmap/2026-01/ROADMAP-ENGAGEMENTS.csv) on Admin main using a stable engagement ID and an optimistic write. On concurrent changes, reread the current ledger, check the ID, reapply the row and verify. Update the milestone CSV only for material status, owner or next-action changes. Keep public entries concise and exclude private transcripts and credentials. If the session has no repository write access, carry forward the original pending entry and state that it is pending.
4. **Excel view.** The CSVs are the only shared write targets; no agent edits the workbook directly. The CSV is current after each recorded interaction. Claude regenerates the workbook from the CSVs on request and for each milestone review or handover (Platform Admin, 13 Nov 2026). Use the workbook's human-time totals independently of engineering estimates, runtime and tooling spend.

## Context and execution budget (Platform Admin, 10 November 2026)

**Reason:** Claude/ChatGPT use is subject to weekly usage limits. Repeating discovery, loading full historical registers, re-querying the whole database or repeatedly running a full test suite wastes limited agent time and delays production data delivery. **The Admin repo is the durable memory, not the chat.** This section is a binding work method, not a new task queue.

**At the beginning of any session or scheduled development run:**
1. Read this operating model (once for the session), the **top Quick Start block** of `docs/platform/nz-enrichment-brief/INDEX.md`, and the *specific* F-domain/substep in `STUDYSEARCH-FEATURE-ACCEPTANCE.md`. Obtain current task status from the **most recent matching entry** of the existing Execution Register or its current derived Programme Status; use GitHub search / file ranges rather than loading the complete register. Read only the affected implementation files and PR. Historical dated narratives are evidence, not instructions to repeat obsolete discovery.
2. Identify the **one next executable subtask**: ID, known completed work, exact unresolved blocker, relevant existing code path, expected data gain, acceptance proof and smallest needed change. If a user has supplied a current observation, use it as a dated baseline without immediately checking every production table again. New work starts by reconciling *material deltas*, not resurveying the platform.
3. **Evidence reuse first:** rely on already recorded schema inventories, last successful test evidence, latest PR CI, function checksums and prior read-only query results until a particular decision or release depends on fresh truth. For each additional tool call, be able to state which *specific unresolved question* it answers. Do not perform full-schema inventories, whole-platform status polls or generic multi-domain SQL queries for a single bounded slice.
4. **Targeted testing while developing:** use the smallest affected tests/fixtures to prove a change; do not run the entire suite during discovery, for every exploratory change or independently in every agent. At the integration/release boundary perform the mandatory full green, zero-skipped governed CI suite, production-parity checks, before/after md5 guards, independent QA where applicable and live outcome validation. Reuse exact-head CI evidence; rerun the suite only when the head changes or its prior evidence is invalidated. Never sacrifice a genuine G1–G4 or production safety gate to save usage.
5. **Bounded parallelism:** delegate independent code areas only when that creates a measurable speed gain. One owner per file/function/migration, one integrator, no duplicate agents exploring the same question. Discovery is a *short gap check* with an explicit stop condition; when the architecture or path is already known, implement the next action immediately. A pilot, new report, framework, controller, dashboard or task plan is never a prerequisite unless it fills a demonstrated capability gap.
6. **No chatter as a work product:** short progress reports only at material milestones (actual data gain, code qualified and released, verified new blocker). Put the detailed technical evidence and next executable substep in the **existing** Execution Register, update the INDEX Quick Start pointer and derived Programme Status when materially changed. On resumption, consume those small pointers instead of rereading chat transcripts. A green job with zero new admission is reported accurately, not counted as completion.
   **Platform Admin clarification, 24 Nov 2026 23:00 AEDT — full transparent reporting (supersedes the earlier five-line cap and any conflicting three-line pointer limit in rule 10):** at material delivery checkpoints provide before/after canonical admissions, publications and distinct provider/course coverage; merged versus deployed PRs, autonomous decisions and evidence, exact blockers/holds, per-model calls/input/output tokens/USD, Firecrawl credits consumed/remaining and next executable action. Unknown or shared-lane expenditure must be labelled, never attributed without lineage. Store detailed evidence and exact resume points in the existing Admin records and required M3 mirrors. No unnecessary repeated history or planning. Long productive sessions continue independent eligible work across batches and while CI/pipeline processing is pending; context exhaustion is a valid handoff, batch boundaries are not. Replacement chats resume existing work, not rediscover.

**Usage discipline:** default to one focused repository/context pass, one limited live evidence pass only where necessary, targeted development tests, and one release acceptance pass. Additional calls must be justified by a concrete discrepancy, a changed code head, safety-critical release condition or an independent-validation finding. There is no fixed query/test ceiling that overrides mandatory release controls.

**Completion proof:** preserve a clear evidence chain of `F-domain.substep → IQ/SS issue → PR/commit → deployed function/job/settings → actual source-backed admission → consumer publication/verification`. If the last stages have no gain or a valid hold, leave the substep open with exact cause and next retry; **do not restart discovery**.

## Approval requests must be actionable and UI-verified (Platform Admin, 10 November 2026)

**Never ask the Platform Admin to “approve”, “switch on”, “open Settings” or “run the UI control” without verifying the actual route and whether a NEW human decision is required.** A database approval row, migration gate, technical permission and business/policy authorisation are different things. The presence of `approval_status` or a service-only function does not by itself constitute an unmade Platform Admin decision.

Before escalating:
1. **Reuse previous authority:** search only the relevant current decision/PR/approval package. Determine whether the exact scope is already approved. Do not request the same authorisation a second time. Separate an approved decision not yet implemented from a new decision outside scope.
2. **Validate the actual control:** inspect the current deployed Admin route, rendered component, role rank, underlying RPC/write function, settings row and required audit reason; when appropriate, verify in the actual signed-in UI, not just a design document or stale screenshot. Never invent menu labels, buttons, a route or a control.
3. **Provide a complete actionable request** only for a genuinely required human action, containing: (a) why the action requires a human and why no recorded approval covers it; (b) exact object(s), IDs, counts, audience/consumer scope, old → new value and operational effect; (c) an actual clickable UI path and step-by-step instructions with verified access/role, or an explicit **“No Admin UI control exists”** statement and a prepared reviewed migration/authorised workflow, with code/PR path and required approver; (d) precise audit reason/text; (e) preconditions, safety and financial impact, rollback/forward recovery; (f) how the system will confirm the result. Ask one precise decision, not a vague "approval?".
4. **If the UI does not exist:** Do not redirect the Platform Admin to a fictional screen, ask them to manufacture an approval row, or propose raw production SQL as an ordinary substitute. Claude must own the technical implementation and supply the reviewed, authorised release workflow. A service-only write route is **not a UI action**. Where the mechanism embodies an explicit human approval policy, preserve it; propose a separately approved policy/profile change with exact scope rather than silently inserting approvals.
5. **No avoidable handback:** technical gates and the mechanics of implementing a scoped decision already approved belong to Claude through the existing CI/QA/migration/release process. Do not escalate a database row or old `pilot` label as a fresh human-policy decision without checking the actual controlling rule and recorded scope. Park only the protected action if a genuine new authorisation is needed; progress other critical-path work.
6. **Keep records brief:** write the approval evidence and exact instructions under the existing F-subtask and register; do not create a new approvals dashboard or a long repeat audit. If an actual control is missing, record it as an operator-UI acceptance gap under F-OPS.04.

**Example boundary (10 Nov R23/R24/course publication):** the earlier 10-course publication verification authorisation is scoped, not a blanket all-course go-live. The technical `publishing.publication_approvals` rows are a prerequisite enforced by a service-only function and historical controlled UAT profile; they are **not themselves a request for the Platform Admin to click a non-existent button**. The engineer must explain whether its proposed migration fits the existing bounded authorisation and the profile's true human approval semantics; any genuinely new publication-policy authority must be presented explicitly with actionable instructions. Never infer that a "pilot" profile is authorised to publish the full catalogue.

## Parallel module sessions, developer contracts and intake delivery (Platform Admin, 13 November 2026)

**Standing mandate.** The Platform Admin runs separate Claude chats for **S2-CF Course Module**, **S2-Intakes Course Intake Data**, **AER Academic Entry**, **Scholarships** and other independent modules. Parallel work is authorised **only with clear single-writer boundaries**: module chats may independently inspect, develop, test and operate their own approved pipelines. Claude remains the single release/integration authority for shared code and production mutation; one active owner per function, schema object, settings key, migration series and API v3 endpoint. Do not stop a separate module's work without its owner or silently take ownership of another module's queue. Cross-module findings go to that module's existing F-subtask/IQ and a concise handoff, not a new investigation or duplicate PR.

1. **Developer requests are product acceptance, not chat notes.** Keep `docs/integrations/WEBSITE-DEVELOPER-REQUIREMENTS.md` the one canonical Wix/Zoho request register, with original requester/date and stable R/O/Z plus REQ IDs from the dated cross-reference. A module implementing a request maintains field-by-field status: official source → canonical schema/value → validation/admission → Website API v3 → Zoho API v3 → actual Admin UI column/filter/record detail → verified consumer response → communicated status. Do not count a field as delivered because it is only in a document, JSON schema, migration or one consumer. Keep recorded partial/unknown conditions truthful and timestamped.
2. **New field design includes database and UI in the same implementation.** First verify the existing canonical tables, lineage, source evidence and consumer payloads. Add a typed/effective-dated value or additive table **only if** present objects cannot represent the provider/course/campus/intake/edition grain and its evidence. Expose useful optional columns, missing/held/unknown/not-applicable filters, provider/country/course drill-down, source reference and next action in the **existing** Catalogue, Intake Run & Validate, Automation Progress or Data Delivery components as relevant. Do not create a new dashboard, permanent giant column grid or human control for every technical setting; verify the actual deployed UI route/role.
3. **S2-Intakes owns F-INT, not F-AER.** Intake scope: official course/provider calendars, named study periods, offered course and campus, year, month-only versus exact start, application deadline/rolling status, audience, validity and consumer projection. Record identity and published source date/time zone; never invent dates, extrapolate academic-calendar dates to unproved course offerings, use a provider headquarters as course campus, or treat an admission-requirements table as intake evidence. The AER module owns country/qualification grades, matrix completeness, approved provider domains for entry rows, academic entry admission and its own source discovery. AER course counts/rows **must not** be reported as F-INT gains.
4. **S2-Intakes delivery and recovery.** Reuse `catalogue.course_intakes`, `pipeline.course_intake_dates`, existing date/evidence references, `intake-dates-apply`, `IntakeRunValidate.jsx`, `AutomationProgress.jsx` and `DataDelivery.jsx`, subject to verification on the deployed version. Correct self-inflicted truncation, time-out, expired leases, stranded batches, source/page identity and scheduler fairness at the owning component. Use bounded provider/course/year batches and idempotent retries. A large batch that exceeds the execution time must split and resume, not leave silently in-progress providers. Source discovery success, green jobs and AER admissions are not F-INT delivery.
5. **On demand is deliberate, not an endless standing queue.** For an explicitly requested Run Now, apply v1.17's scoped `security.on_demand_open_v1`/`on_demand_close_v1` and bypass scheduled toolset shares/cadence only within that request; preserve account credit reserve, safety/identity, spending evidence and publication authority. Do not create a new request or restart paused work because a handoff or mandate document was updated. Ownership of an open request remains with its initiating operator/session until explicitly transferred; close it after its in-flight work settles, with measured credits and outcome. An expiry is not proof of successful close.
6. **Website/Zoho v3 and freezes.** Website API v2 and Zoho v2 remain unchanged. Website v3 pre-go-live additions follow Decision 277; the Zoho v3 implementation must be built against the actual current v3 contract, not an outdated draft, and each consumer must be tested independently. New fields (including optional intake/deadline evidence and reason codes) need typed/null semantics, stable enum, pagination/sync parity and consumer-facing documentation. Developer notification and the current consumer API merge/freeze rules remain intact. Do not claim Zoho v3 is live unless its deployed route has been verified.
7. **F-INT outcome measurement.** Record dated denominators for active eligible courses, courses with an intake, intake rows with year, exact start date, and application deadline, plus month-only, rolling, held, no-official-calendar and never-read reasons; net newly retained valid rows (and corrected/withdrawn wrong dates), actual Website v3 / Zoho v3 read-back or explicit unknown, spend and cost per admissible result. UI is accepted only when a signed-in operator can filter to the missing rows and see source, next retry and the actual result. Use the existing `STUDYSEARCH-FEATURE-ACCEPTANCE.md` F-INT record and Execution Register; no extra tracker.

**This standing rule does not authorise a new vendor budget, inferred academic dates, protective policy changes, consumer cutover or bypassing G1–G4.** Release and report only evidence-backed F-INT progress. When an AER session reports 43 admitted courses/105 entry rows, retain that under F-AER; it is **not** an intake gain.

## Shared job-runner and capacity changes across module sessions (Platform Admin, 13 November 2026)

**Observed failure:** S2-CF reported 13 Nov 2026 that raising the shared `batch.admin_jobs` from 10 to 30 caused roughly half of admin-jobs runs to time out and left approximately 2,800 course-description reads stranded for two hours. Reducing `batch.enrich_fields` from 1,200 to 60 restored progress, while Pilot #1106 improved settlement throughput. These are operator-reported observations pending independently measured cross-lane parity; they are not authority to assume all workstreams recovered.

1. **Shared scheduler has one change owner:** Any change to `admin-jobs`, global job batch/concurrency/lease settings, worker runtime budget, release version or another setting consumed by multiple modules is a **cross-module integration change**. A module agent must not alter it unilaterally as a local performance shortcut. Assign sole Integration Controller ownership, record affected jobs/lanes and coordination with active module owners, and confirm no concurrent migration or settings edit owns the same object.
2. **Measure before raising capacity:** Record baseline across all affected lanes: queued/in-progress/settled/admitted, timeout/deadlock rate, longest p95 duration, service limits, reservations and spend. Model worst-case slices against available statement/worker timeouts. Increase in bounded increments only after production-shaped regression of the shared path; prefer splitting and resuming a large job over blindly enlarging a global batch.
3. **Prove net throughput and fast reversal:** After a settings change, verify at least the next meaningful cycles for **every affected lane**, not just the requester's feature. If timeouts, orphaned work or total retained throughput worsen, revert the specific harmful change via its audited control, release leases and recover stranded work. A success in one lane does not justify blocking others. Preserve audit reason, exact old/new values, timestamps and owner.
4. **Do not mask the root cause:** Decreasing a downstream lane size may temporarily mitigate a global timeout, but the integrator must verify `batch.admin_jobs` impact, scheduler fairness, job duration, dequeue/resume and no starvation before treating the problem as repaired. Do not change protected financial/consumer or admission settings during general capacity tuning.
5. **Avoid parallel release/version collisions:** Reserve or reconcile migration ordering and worker version at the release boundary using actual current main/live history. Shared API wrappers and workers have one integrator; do not have multiple module chats independently push incompatible versions and then spend repeated full CI cycles rebasing unrelated fixes. Exact-head QA, governed CI, function md5 guards and live verification remain mandatory.
6. **Outcome is data delivered:** Report attempted→recorded→settled→retained canonical→consumer status, and actual per-hour throughput after the change. Do not claim “runner fixed”, “cap raised” or “350/hour” as sustained proof without measuring two completed unattended cycles and any waiting backlog. Keep a regression fixture for the timeout/orphan condition, update the existing F-OPS/F-CDESC acceptance and execution register, and reuse the existing Data Delivery screen.

**No new dashboard, extra scheduling engine or permanent tuning controls.** This is a mandatory engineering method for all simultaneous Claude module sessions. It does not authorise additional spend or bypass G1–G4.

## S2-Scholarship module ownership, completion and safe readmission (Platform Admin, 13 November 2026)

**Parallel-session owner:** S2-Scholarship owns the existing **F-SCH** scholarship domain: award source discovery, fact/eligibility/benefit extraction, active-versus-withdrawn award identity, provider-owned claims, course applicability, recovery, authorised admission and scholarship publication. S2-CF owns general Course Module descriptions and fields; S2-Intakes owns course intake/deadline data; AER owns academic entry requirements. Other chats may read admitted scholarship facts but must not independently change the F-SCH admission function, scholarship/coverage schemas, job/settings keys or scholarship API v3 items. Claude's sole integration controller must coordinate shared migrations, worker versions and PR release order; **colliding migration versions across parallel sessions are a release defect, not a reason to generate repeated patch chains**.

1. **Source-grounded structured field completeness:** extend the existing scholarship extraction/claim-evidence pipeline—not a second engine—to cover the actual developer-requested scholarship contract: eligibility audience, nationality/region and exclusions, qualifications and scores with scale, study area/level/load, academic stage, funding type and mixed benefits/amount/period/tier, award duration/renewal, application method/automatic status, opening/closing/rolling dates, source age, sponsor/programme/code, narrative and verified course associations. Record **present/unknown/held/not applicable** with exact evidence; no inferred eligibility, GPA equivalence, financial value or first-source-only assumption. Maintain current publisher gates.
2. **Long-page failures are a technical recovery lane:** when AI responses truncate at a token cap or return no answer for a long official page, reuse the existing stored evidence and split into deterministic, source-identified award/terms sections for bounded AI extraction. Merge claims by award/source/edition and stable evidence identifiers; do not merge distinct awards on umbrella pages, silently omit truncated evidence or repeatedly pay for the same failed full-page answer. Judge success by newly accepted canonical facts and consumer parity, not by requeued reads.
3. **Readmission is not a blank approval:** `sch_elig.readmit_on` is a gated restoration mechanism for an earlier **machine withdrawal** only after the exact award's own official source newly satisfies the current evidence-safe rule. Confirm historical withdrawal actor/reason, current identity, edition, exact eligibility quote, unaffected manual rejection/lock, source consistency, idempotency and unchanged course-link authority before any activation. Restore the **same** canonical record as unpublished; normal publishing rechecks eligibility and evidence. A how-to-apply page, several-awards directory or mixed/ambiguous audience must not reactivate a record. Use existing scope-controlled authorisation and an exact first-cycle verification; if the change has a new protected policy effect, request **one actionable** Platform Admin decision as required by the Operating Model. A green PR alone does not activate the gate.
4. **No false success:** a live reader with 9 correctly domestic-only, 6 refused, 0 new admissions is valid safety evidence but **not a scholarship admission gain**. Count published scholarships, active canonical awards, new descriptions, application method, duration, nationality, benefit detail, verified course links and withdrawal/re-admission separately. Avoid equating "1,578 of 1,655 detail reads" to 1,578 complete profiles; quantify per-field usability on the **published denominator** and newly admitted values.
5. **Developer v3 and operator UI in the same feature:** maintain the single `docs/integrations/WEBSITE-DEVELOPER-REQUIREMENTS.md` register and `api-v3/API-V3-FIELD-DEFINITION.md` for S2-Scholarship. Existing Website v3 scholarship fields and linked-course paging are distinct from currently unverified Zoho v3. Any new field or filter requires clear types, source and null semantics, signed-in **existing Scholarships Catalogue/Detail and Layer 2/3 Data Delivery** column/filter/drill-down, and real Website/Zoho read-back. Optional columns and facets; no new dashboard or 35-setting control panel. Preserve v2 freeze, v3 pre-go-live/communication rules and separate consumer contract ownership.
6. **Self-sustaining use, bounded cost:** use existing scheduled reading/recheck/settlement and authorised on-demand pathway for explicit immediate requests only. Keep vendor-account credit floors, source/manual safeguards, traceable AI spend, lease expiry and idempotent recovery. Distinct country scholarship structures should be handled through versioned source-grounded prompts and shared claim schemas with qualified regression fixtures—not country-by-country hard-coded admission patches or unauthorised autonomous policy edits.

**F-SCH acceptance:** two unattended cycles with actual retained field and valid admission/publication gains or proven terminal no-evidence outcomes; one independently checked current-source positive and negative case (including withdrawn and restored), a released long-page recovery that clears the known technical blocker, verified Website v3 and Zoho v3 status, and actionable existing Admin UI coverage filters. Use the F-SCH acceptance rows and original register, not a new roadmap. This section is governance and does **not itself** toggle `sch_elig.readmit_on`, change spend or authorise a consumer cutover.

## Course-description replacement and safe retirement (Platform Admin, 11 Nov 2026; F-CDESC)
**Production specification:** [Course Description controls, UI, prompt and operator guide](COURSE-DESCRIPTION-PRODUCTION-DESIGN.md).
**Binding design decision:** [11 Nov source-grounded course-description replacement](nz-enrichment-brief/2026-11-11-course-description-source-grounded-replacement-decision.md). The current generic, copied or clipped Website excerpts and reported 2,718 held blank course records require root-cause repair of the **existing** source→generation→checks→machine/human admission→canonical→publish workflow, not a second reader, new pilot or dashboard. The reported percentages/counts are diagnostic claims until independently reproduced.
1. Fix and verify current bounded recording/settlement/replay and consumer clipping before blaming the AI prompt or spending again. Reuse official captured course evidence; no invented claims, copied paragraphs or promotional boilerplate.
2. Version the course-specific fact-grounded prompt and shared validation policy in the existing code/configuration. Reject unsupported claims and exact copying, but differentiate truthful concise content from policy-only length/word failures. Any protected policy change requires its own scoped authority; no shortcut setting override.
3. A production-shaped source comparison is a **regression/release fixture**, not a new gate postponing approved production delivery. The existing narrow cdesc-machine-v1 route and genuine Layer 4 exceptions remain. No new production publication scope or Website/Zoho API changes without their protected approvals.
4. Retire old prompts, generator branches, inert settings and redundant jobs **only after** source/consumer dependencies, queued work, data preservation and rollback are proven. Govern destructive changes separately; one production mutator.
5. Completion means retained source-backed descriptions, consumer read-back, correct nontruncated rendering, measurable unattended throughput and truthful failure/hold reasons, recorded in existing F-CDESC / Execution Register. Green PR/QA or a trial alone is not completion.

## Immediate data-delivery priority over discretionary PRs (Platform Admin, 10 November 2026)

**Immediate programme priority:** The Platform Admin has stopped discretionary expansion of the PR queue after repeated F-OPS.04 mobile-polish releases while course descriptions remained at 163 active records. This is a standing **delivery-first restriction**, not an exception to test/release safety.

1. **No new discretionary development:** do not start, spawn agents for, or merge noncritical F-OPS.04 phone-layout, visual polish, reference screens, documentation-only, catalogue cosmetics or extra settings work while F-CDESC machine admission, source-backed provider upgrades/Run Now and existing Operations Data Delivery acceptance lack demonstrated production outcomes. A true P0 integrity/security/user-blocking accessibility defect may proceed with scoped evidence. Existing cosmetic PRs (including #971, #972, #979, #981 as shown to the Platform Admin) are **parked, not automatically rejected**, with code preserved and no repeat CI churn. A passing check is not a reason to merge a noncritical PR.
2. **Data delivery only until the gate is met:** assign existing agents to the smallest dependency chain that enables (a) safe, source-backed **new AI course descriptions above 163** admitted and actually observable through consumers, (b) one genuine Provider Fill Fields basic→enriched/held-recovered cohort with canonical and consumer verification, and (c) live progress/hold reasons in the **already deployed** Operations Data Delivery screen. Once these outputs are proven, continue breadth/fairness and unattended follow-on cycles; resuming discretionary UI/housekeeping work requires deliberate reprioritisation, not the automatic next cosmetic task.
3. **No false throughput:** PR count, passing CI, QA verdicts, setting changes, queue count, pending Layer 4 proposals and initial canaries are not delivery. For each primary lane show previous and current retained canonical values, machine/human decisions, publisher source/HTTP parity (unknown if untested), latest failed/held reason and next autonomous attempt. A 330–480-item candidate estimate is not admission.
4. **Stop repeated micro-fixes at the source:** group the active #973–#978 defect reports by shared function and invariant, preserve already qualified evidence, fix owning contracts and targeted regression tests, then submit each necessary dependent release once, with mandatory exact-head QA and governed CI. Parallel agents may continue only on nonoverlapping **critical-path** fixes. Do not generate duplicate agent investigations, fresh prototypes, an additional planner, UI dashboard or generic full Supabase census.
5. **Immediate accountability:** the Claude integrator must record a short status against existing F-CDESC/F-PDESC/F-OPS subtasks: specific **currently blocked operation**, whose code or release must change, who owns it, and the **next executable action**. Report no more “waiting on QA” loops unless the wait genuinely prevents every critical-path action. Continue other authorised critical-path work. Do not imply a cancelled/unauthorised Claude background schedule is active.

**Release safety unchanged:** full governed CI, independent QA, migration hashes, G1–G4, source/lock/rejection protections, approved budget and one production mutator at a time remain mandatory. Do not disable production monitoring/schedulers or bypass protected G3/destructive authorisations. This priority override may be lifted only on material production evidence and updated current programme priority.

## Root-cause-first delivery and PR containment (Platform Admin, 10 November 2026)

**Permanent engineering rule:** A stream of small defect patches, PRs, repeated QA loops or status messages is **not** an acceptable substitute for closing the underlying feature's end-to-end acceptance. Use the existing F-subtask and IQ/SS issue to own a complete operational result. This applies to all development and future sessions; do not wait for a new chat prompt after each QA finding.

1. **Fix at the owning layer:** For every blocking QA defect, identify the failed invariant, producer/consumer contract or reusable source of truth. Correct the owning function, state model, shared validator or transaction boundary rather than adding a caller-specific workaround, ad-hoc exception, duplicate switch, temporary hold or another branch merely to cover the symptom. Prove with a focused regression that fails against the old implementation and passes after the fix. Preserve source identity, evidence, manual locks, human/machine actor separation, idempotency, consumer G3, budgets and authorisation.
2. **Prevent recurrence:** If a defect class recurs in the same feature or across two adjacent PRs (identity conflict, queue race, mismatched actor status, absent flag propagation, stale signature, premature publication), **stop the patch chain**, inspect the shared root cause and correct every affected caller/state transition together. Reconcile all known QA findings at the current head; do not knowingly ship a structurally related 'low severity' defect that undermines identity, integrity or safe admission. Record any consciously deferred non-blocking issue with owner, evidence and explicit acceptance boundary.
3. **Bound the PR graph:** Prefer one self-contained, independently testable slice per F-subtask. Sequence genuine dependencies, combine tightly coupled adjustments where safer, and retire superseded drafts. Avoid fragmenting a single feature into multiple PRs solely to generate progress. Rebase/merge current main once for the final qualified head, regenerate the governed test register if required, then run the necessary exact-head QA and CI. Do not repeatedly trigger full CI during drafting; don't skip mandatory final release gates. One production release at a time.
4. **Functional acceptance, not patches:** A PR is complete only when its intended Admin action, real source→validate→admit→publish route and exception/retry transitions are verified where relevant. 'UI button exists', 'setting enabled', 'QA green', 'migration merged', 'task created' and 'work pending' are intermediate states, not acceptance. Run the operator journey end to end, especially for on-demand Fill fields, basic→enriched descriptions, AI course admission and consumer read-back.
5. **Cost and control discipline:** Before adding a setting, queue, fallback, job, panel, new schema or scheduling rule, show why an existing approved component cannot serve it. Classify every introduced setting as human-operated, automatic/internal or temporary; avoid defaulting technical experiments into the human Settings UI. Retire obsolete internal paths with dependency checks and usual housekeeping; a setting read by deployed code need not be displayed or managed by a human.
6. **Handover that prevents re-discovery:** Update the **existing** subtask status and short Admin Quick Start only on material change: root cause, integrated fix, remaining acceptance evidence, blocker, next executable action. Reuse the existing execution register for technical audit. Stop repeating QA/CI 'still running' messages or requesting confirmation for ordinary engineering judgement. Do not create another mandate, status document or tracker for each correction.

**QA failure means repair the owned feature, not re-plan the programme.** If actual permissions, protected consumer/deletion approval or finances block one operation, record the exact gate once and continue unrelated authorised work. This rule does not loosen mandatory independent QA, CI, migration safeguards or production approval checks.

## Evidence-backed absence and per-field enrichment visibility (Platform Admin, 10 November 2026; permanent decision)

**Design authority:** The integrated P0 cross-domain field-delivery and operator-UI plan in `STUDYSEARCH-FEATURE-ACCEPTANCE.md`, the source hierarchy in `FIELD-GAPS-AND-ENRICHMENT-PLAN.md`, and the source-verified provider-description decision of 9 November. This is a permanent rule for all provider/course field enrichment, including scholarships, AER, rankings and lifecycle where applicable; it is **not** a new queue, screen, status schema or rollout phase.

1. **Never invent data:** If a requested provider/course fact lacks sufficient credible evidence and the field's authorised admission rule, leave the canonical value empty. Reuse official registers, stored source copies, official direct reads, then only budget-authorised Firecrawl and quote-checked AI. A truthful, minimal `registry_factual` provider description may be deterministically constructed from verified register/catalogue facts under the existing approved policy, explicitly marked with registry provenance; it may not claim to be an About Us page or infer accreditation, campuses, rankings, scholarships, eligibility, prices, dates or promotional claims. Do not fill to improve a coverage percentage.
2. **An empty field is not a failed attempt:** Distinguish **not attempted**, queued/in progress, evidenced found/admitted, **attempted but no usable value found**, source unavailable, insufficient/ambiguous evidence, not applicable, retryable technical failure, budget or policy refusal, protected/manual hold, and published/consumer-verified. Map these operator labels to existing verified state, reason, evidence and flag records; never invent database enum values or equate NULL with 'tried'. A declined budget/cap request or timed-out job is not a successful search and must not consume the real-source retry allowance.
3. **Durable per-field proof:** For each actual attempt, retain the stable provider/course key, field, source identifier/URL and captured hash when available, last attempt and outcome time, reader/tool and source class, evidence/quote or registry basis, reason code, actual cost/credits, next retry or release trigger, admission actor/lock and consumer-publication state as applicable. For a genuine 'not found' record, show which approved sources/searches were actually examined; never claim exhaustive coverage without evidence. Use existing enrichment items, flags, source/provenance tables, job telemetry and the Execution Register rather than duplicating them.
4. **One filterable operator journey:** In existing Provider Catalogue, Course Catalogue, `DataDelivery.jsx` and `FlagsPanel.jsx`, enable combined **country/provider + field + enrichment outcome** filters, including **Tried — Not found** at provider and course-field level. Include source availability/quality, last attempt, next revisit, held route and toolset use where recorded. A field-level detail must reveal current canonical value (or genuinely empty), evidence searched, reason and next action; Data Delivery links to the correctly scoped filtered records. Unknown and zero remain distinct. Do not raise a whole-provider hard flag solely because one independent field was not found; preserve existing hard flag policies where they legitimately apply.
5. **Recover without waste or false human work:** Suppress redundant Firecrawl/AI rereads of unchanged evidence under the approved fingerprint, retry-after and budget rules. Revisit on a genuinely due retry, materially changed source/hash, newly available official source, catalogue/lifecycle change or authorised flag release. Keep genuine identity/quality/policy holds and manual locks; technical recovery and missing source evidence are not automatically discretionary Layer 4 decisions. A failed field does not prevent progress on unrelated fields or providers.
6. **Separate data coverage from consumer eligibility:** Provider descriptions apply across the eligible registered-provider catalogue; prioritising providers with searchable courses for Website gains does not remove the remaining providers from enrichment. Count description presence, publisher eligibility, course-search eligibility and Website/Zoho read-back separately. No frozen consumer contract changes without G3 authority.

**Acceptance:** For each relevant provider and course field, the operator can distinguish unattempted from genuinely tried/not-found, inspect the source/attempt history and next action, filter those outcomes from the existing catalogue and Data Delivery screens, and observe correct retry/hold/admission/publication behaviour without fabricated values. Prove a supported positive outcome and an evidenced 'not found' outcome for **both provider and course** in the existing P0-2/P0-4 acceptance and regression work. Keep the existing six-release plan and priorities; this decision does not authorise extra vendor spend, protected admissions, destructive actions or unsolicited new PRs.

## Test-run efficiency: one full run per final head, fast by design (Platform Admin, 10 November 2026; permanent decision)

**Why:** The governed full suite is the release gate, but a recent run takes 10 to 15 minutes (all specs run one after another on one runner) and a failed run costs the same again. In practice the hours are lost to repeated full runs, not to one run: fix, rerun, fail, fix again; a generated-file conflict that forces a merge and a new run; and several independent releases each paying for their own run. This rule removes the waste. It does not remove or weaken the gate.

1. **Targeted tests while developing; one full run on the final head.** During development and QA, run only the specs the change touches plus the central guards (G2 `s32`, G3 `s57`, housekeeping `s42`, test governance `s120`, and the release contract `m245`/`s70`) and any fixture the change owns. Keep PRs as drafts until the final head is qualified, because a draft gets the lightweight path and does not start the full suite. Mark ready for review once, at the final head. Do not push cosmetic or documentation-only follow-ups to a head that has already passed, because each push starts a new full run unless the reuse rule applies.
2. **Fail early and read the cause first.** When a full run fails, read its failing specs and the cause before pushing any fix, repair the owning function (Operating Model v1.6 rule 1) and prove the fix with the failing spec alone. Do not rerun the full suite to find out what failed. Do not push a fix, then another, to a head that is in a full run.
3. **Do not pay twice for the same evidence.** The evidence-reuse rule (full-suite result reused when the dependency fingerprint is unchanged: release notes, changelog and docs only) stays. Never push to a PR head only to resolve a generated-file conflict until the PR is otherwise final. Resolve the conflict once, at the final head, by regenerating the file (`node scripts/test-register.mjs > docs/platform/TEST-REGISTER.md`), never by editing it by hand.
4. **Batch independent releases through one full run.** When two or more reviewed, independently QA-passed slices are ready at the same time, merge them into one integration branch (one full run, one deploy, one production verification) rather than running one full run each. Each slice keeps its own migration guards and its own forward-recovery file, and each slice's verification is reported separately. Do not batch a slice that failed or is awaiting QA, a protected consumer (G3) change, or work that needs a different production approval. Batching is for speed, never to hide a failing slice. The one-release-at-a-time rule still applies to production mutation: apply and verify in dependency order.
5. **Faster full runs (CI engineering, not policy).** The full suite is split into parallel shards and the results are merged back into the single evidence bundle and the single required check, with npm and browser downloads cached. Test content, the `@deployed`, `@responsive` and `@live-acting` rules, the evidence bundle and the check name do not change. Status: in progress under Admin Quick Start P0; the full run keeps its current speed until the Pilot change is merged and measured.
6. **Generated register, no conflict reruns (target).** The target is for the test register to be generated and verified by CI from the same run, so that a PR no longer carries a conflicting generated file. This changes the G4 "register regenerated in the same change" rule in the Pilot `CLAUDE.md` and `tests/uat/cf-247-s120-test-governance-contract.spec.mjs`, so it takes effect only when those are changed and merged by a reviewed Pilot PR. Until then the existing G4 rule applies, with rule 3 above.
7. **Measure it.** Record the full-run wall-clock time, the number of full runs per release and the number of reruns caused by failures or conflicts in the Monday line. The aim is one full run per final head, and a wall-clock time measured in minutes.

**What does not change:** the mandatory independent QA, exact-head CI before merge, migration safeguards, consumer API (G3) approvals, financial limits, manual locks and production verification. Targeted tests are never a substitute for the full run before merge; they are what is run before it.

## Bounded work on worker write paths; throughput is measured, not assumed (Platform Admin, 10 November 2026; permanent rule)

**Why:** On 10 Nov the course-description cap went from 500 to 2,000 readings a day and real output fell to about 118. The AI worker records up to 40 answers in one API call (8 s statement time-out); a trigger ran the full machine admission (catalogue scans and a Website read-back, about 1 s a reading) inside that call, a time-out cancelled the whole batch, and 385 paid answers were lost. A deadlocked standing job also left 1,500 items queued with no runner. Evidence: [execution register, 10 Nov 23:55](STUDYSEARCH-EXECUTION-REGISTER.md).

1. **A worker or API write path does bounded work per item.** An RPC called by a worker (`svc_*` recording calls) and every trigger it fires do constant-time work per item: validate, record, enqueue. Admission decisions, catalogue-wide scans, consumer read-backs and anything whose cost grows with data volume belong to the catalogued job that already settles that state, never inside the API statement (`authenticator`: `statement_timeout` 8 s, `lock_timeout` 8 s). Before adding work to a trigger or RPC, name the slowest call it makes and its cost at current volume.
2. **A swallow block is not a time-out guard.** `exception when others` does not catch `query_canceled` (a statement time-out or a cancel): the whole statement, and every item batched in it, is lost. Never describe a path as "never fails" because of such a block; bound the work instead (rule 1).
3. **A capacity change is verified by measured throughput.** Raising a cap, batch size or daily allowance is an intermediate state, not delivery (v1.5 rule 3). At the next cycle, measure attempted against recorded against failed items, worker batch errors and statement time-outs in the logs, and report that, not the setting. A raised cap that lowers real output is a P1 defect.
4. **No orphaned work after a job fails.** A terminal job failure (deadlock, time-out) must not leave its items queued or leased with no runner. They are settled, released to the next job or raised as an integration issue in the same cycle, never left silent.
5. **Paid answers are recovered before re-asking.** An AI answer already received and stored is replayed through the recording route before the item is asked again (the existing replay), consistent with the cost discipline above.

## Architecture name, version and design authority (Platform Admin, 29 Nov 2026)

- **globalED PIM** is the internal architecture name. StudySearch stays the product and consumer brand; repository, schema, API and technical names are unchanged.
- The approved baseline is **v6.0** (Master Plan §6, 25 Nov 2026). The current target is [**v7.4.3 reader and gate maintenance**](globaled-pim/v7.4/README.md) (PC-V743-AU53-01, 17 Dec 2026). S1-Build owns both named Pilot changes. The three current roles supersede historical rosters. Production acceptance is pending. Its history v1.0 to v7.0, diagrams and original PDF are in [`docs/platform/globaled-pim/README.md`](globaled-pim/README.md). The original v7.0 design remains the historical reference.
- **Design authority is this repository.** Every substantive design document, diagram and decision is written here first. M3 and Drive copies are coordination mirrors that link to it; they are never the design source, and no competing copy is made.
- A material refinement is a v7.x entry in that document; the next major version follows only an approved architectural change.

## Production architecture baseline for handover (19 Nov 2026)

Measured read only on production at 11:05 AEDT on 19 Nov 2026, and on Pilot main `dae62317` (release v2.16.50 live). The figures are a dated observation. For anything newer, the live system and `docs/CURRENT-STATE.md` win. The canonical rules stay where they are (Pilot `CLAUDE.md`, the runbooks named below); this section only points to them.

### 1. Migrations: one baseline, then forward only (Pilot #1325)

- **Squash on 19 Nov 2026 at 02:15 AEDT.** The baseline `supabase/live-capture/baseline/schema.sql` is a byte-for-byte production dump: run 44324920057, head `20261118272000`, md5 `40cf02f4e8f5a6c2cb53bf351c55eccc`, 2,889 functions and 720 tables. `.gitattributes` keeps it out of line-ending conversion; 7 consumer API functions hold carriage returns.
- **800 applied files moved, not deleted,** to `supabase/migrations-archive/`, and every reference to them was repointed. Production was unchanged: Deploy on merge applied nothing.
- **`supabase/migrations/` holds only migrations above `20261118272000`.** The live head was `20261119104100` at 11:05. A new migration is numbered strictly above the live head and above every open PR's claim, re-read just before merge.
- **A new database is built from the baseline,** not by replaying history (proof: admin `boost-test-rebuild.yml` run 44327488382 on `coursefinder-boost-test`).
- **Runbook and results:** `docs/platform/MIGRATION-SQUASH-RUNBOOK.md` (section 6).

### 2. Scheduled work: three dispatchers and a short list of own jobs (consolidation PR 1 to 4)

| Dispatcher (`cron.job`, every minute) | Reads its work from | Runs | Legacy jobs it replaced |
|---|---|---|---|
| `rollup-scheduler` | `pipeline.rollup_targets` | 28 report and cache targets, each on its own schedule. Examples: `settings-backup-daily` at 06:50 AEDT (PR 4), `scholarship-round-state-refresh` hourly at :23 on the Melbourne date, `layer1-next-due-roll` hourly at :23, `course-coverage-build` hourly at :47 | 26 |
| `admission-rule-runner`, `-b`, `-c` | `pipeline.admission_rules` | Admission rules, for example `intake-dates-apply`, `coverage-admit-intakes`, `process-results` and `policy-auto-approve` | 20 |
| `coverage-lane-dispatch`, `-b`, `-c` | `pipeline.field_execution_registry` (`kind = 'worker_lane'`, `mode = 'live'`) | 21 coverage worker lanes, including PR 4's `page-text` and the 7 single-mode `coverage-sweep` jobs (Pilot #1331, live 19 Nov 08:18 AEDT) | 21 |

- **Jobs that stay on their own schedule:**
  - Layer 1: `layer1-run-driver` (every minute), `layer1-auto-ingest`, `layer1-parser-reinfer`, `layer1-register-end-dates` and `coursefinder-layer1-regulatory-scheduler`.
  - Layer 4: `layer4-drain` (:07 and :37) and the other `layer4-*` jobs.
  - Boost: `boost-extract`, `boost-fields` and `boost-benchmark`.
  - `coverage-read` and `coverage-read-2`, which run every 30 seconds.
- **Counts.**
  - The PR 4 cutover took active `pg_cron` jobs from 146 to 138.
  - The running count then moves as sessions pause and resume jobs: 136 at 08:55, 138 at 11:05.
  - 78 legacy jobs are switched off and `retiring`. G1: 0 unregistered jobs.
- **Where to see it.** PIM Admin › Operations › Scheduled jobs › Automations shows:
  - the Pipeline maintenance panel;
  - the Dispatchers panel (lanes, runs and failures in 24 hours, legacy jobs replaced);
  - the areas, with retired legacy jobs hidden until "Show retired legacy jobs" is ticked.
- **How a job moves onto a dispatcher.** See Pilot `CLAUDE.md`, "Cron dispatchers":
  - register the job byte for byte;
  - run it in shadow;
  - cut over by switching the legacy job off (`active = false`, `retiring`);
  - unschedule it by a paste file after `hygiene.retire_after_days`.
  - The pending unschedule paste files are listed in `docs/CURRENT-STATE.md`.
  - PR 4 was cut over after about 17 hours of shadow, on the Platform Admin's decision of 19 Nov 07:47.

### Pipeline-first execution verification — Platform Admin clarification, 24 November 2026

For every AER, Scholarship and other delivery lane, apply the existing dispatcher consolidation rules in production architecture §2 and §5 and Pilot CLAUDE.md. Before diagnosing a paused job, proposing a resume or changing scheduling, reconcile the effective runner via `security.job_effective_state_v1`, `pipeline.field_execution_registry`, `pipeline.admission_rules`, `pipeline.rollup_targets`, `pipeline.component_register` and the existing Automations control. The retired cron row is not the effective state. Do not reactivate a retiring/retired job, duplicate a live dispatcher target or start paused work merely because a mandate was updated. A registered standalone job may remain in use only where no replacement exists and existing authority permits it. On-demand work uses existing scoped requests, queues and dispatcher/worker paths, not a parallel scheduler or a spend-control workaround. Prove actual queue progress, canonical admission and publication; a successful scheduler tick is not delivery. The 140 active-cron ceiling is a safety guard, not authority to enable a job.

Read-only checkpoint 24 Nov 20:37 AEDT: scholarship-listing is live on coverage-lane-dispatch (legacy cron inactive/retiring); scholarship-discovery-settle and aer-partial-admit/aer-v2-identity-settle are on admission-rule-runner; aer-outcome-register is on rollup-scheduler. Scholarship-read and scholarship-discover are currently active registered standalone components, with no dispatcher target identified; no blanket resume or retirement is authorised by this observation. No active cron matched a retiring/retired component in the live join. Reconcile the execution mapping again before changes. S1-Build owns any governed scheduler reconciliation; other lanes use the approved existing pipeline.

### 3. Destination data: Layer 1 Register first (Platform Admin, 18 Nov 2026 22:04)

- **Rule.** Every destination, regulatory and statistical source is registered in the Layer 1 Register under its country before it is read. It is ingested only by this route: Layer 1 schedule → Supabase Storage artifact → Layer 1 evidence record (naming the source, `fetched_at` and `licence_terms`) → Destination data › Editions. No side loader writes destination data.
- **Live.**
  - 26 destination sources are registered: AU 6, CA 4, GB 4, IE 4, NZ 4, US 4.
  - Registered is not the same as read. The Layer 1 Register shows which sources have run and which are paused or restricted (for example Fair Work, paused).
  - Editions: AU 4 published of 7, GB 1 of 1, US 1 of 1, NZ 0 of 1.
- **No overwrite.**
  - A published edition is never edited in place. A new read opens a successor draft.
  - Publishing supersedes only the same data source's published edition: unique index `uq_destination_editions_published_per_owner`, trigger `destination_edition_guard`.
  - The earlier side loaders (`destination-abs-load`, `destination-climate-load`, `destination-page-facts-load`) are switched off and retiring.
- **Runbook and design.** `docs/platform/DESTINATION-EDITIONS-AND-WAVE2-DRAFTS-RUNBOOK.md` (section 6) and `docs/Roadmap/2026-01/DESTINATION-DATA-DESIGN.md`.

### 4. API v3: the full shape from release 1 (Decision 277)

- **G3 and v3.**
  - G3 (75 functions and 48 relations in `pipeline.consumer_api_baseline`, 0 drift on 19 Nov) is the frozen **v2** consumer surface.
  - v3 (`website-api-v3`, `zoho-api-v3`, `public.website_v3_*`, `public.zoho_v3_*`) sits beside v2 and only reads v2 and its data. It is open to additions until the website goes live on v3. At go-live it joins G3, the baseline and spec `s57` in the same change (Pilot `CLAUDE.md` G3).
- **Every field is present on every item; null means not held.** Every field defined for v3 is on every item from release 1. A field the platform does not hold yet is `null` and fills in as data is admitted, with no new release (`docs/integrations/api-v3/API-V3-FIELD-DEFINITION.md`).
- **`ref.api_field_dictionary` describes every field.**
  - It holds 2,227 rows: one per surface, endpoint and field path.
  - Each row gives the data type, whether the field can be null, the allowed values, the source table and column, the REQ IDs, and the version it was introduced or deprecated in.
  - Website and Zoho consumers decide from the dictionary and the null whether to show a value, show fallback copy or hide a section. They need no schema release as data fills in.
  - Drift between the dictionary and the live payloads is checked by `security.api_field_dictionary_drift_v1`.
- **`empty_reason_code` is one course-level field (REQ-53).**
  - It says why a course has no campus: `not_published_by_provider`, `not_listed_on_register`, `online_only_no_campus`, `pending_extraction` or `source_unavailable`. It is set by `security.course_empty_reason_apply_v1`.
  - It is not a reason attached to every empty field. A per-field empty reason does not exist; until one is designed and built, null with the dictionary is the contract.
- **Release.** According to the definition document, v3 answers `403 V3_NOT_RELEASED` until the release switch `api.v3_released` is turned on with the release authorisation and the developer communication. This update did not re-check the switch live.


### 5. Operations control and on-demand runs (s768, designed 19 Nov 2026, not built)

- **Design:** [`OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md`](OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md). Acceptance: F-OPS.10 to F-OPS.12 in `STUDYSEARCH-FEATURE-ACCEPTANCE.md`.
- **Monitoring, three tiers:**
  - work queues: `pipeline.queue_watch`, 17 queues today; Provider AI, AER machine admit and Layer 4 drain to be added as rows;
  - dispatcher lanes: read through `security.job_effective_state_v1`;
  - `pg_cron` jobs.
  - A folded job shows its dispatcher state, including Idle (held) by flag-recheck, never PAUSED from its retired cron row.
- **Containment:** Platform Admin only, through actions added to the existing `admin_automation_control`, `admin_queue_watch` and `admin_pipeline_maintenance`. Every action writes `pipeline.admin_control_events`. No new table and no consumer API change.
- **On-demand runs:** one run is one `pipeline.on_demand_requests` record, through the existing queues and dispatchers, with run caps, no-overwrite by default and `pipeline.manual_locks` (7,585 records) respected.
- **Open for the Platform Admin:** what a planner "slot" is (nothing in the database defines one); the rank of the new controls (6, against 5 for Automations today); per-item priority columns.

## Permanent 24×7 production operation (Platform Admin, 26 Nov 2026 21:01 AEDT)

1. **Always on.** StudySearch processes 24 hours a day, 7 days a week. No production quiet hours or time-of-day pauses apply. The s1213 daytime quiet hours are off (s1276, `pipeline.quiet_hours.enabled` 0).
2. **No unnecessary waits.** Eligible records move through every existing stage automatically, through the existing dispatchers, planner and workers. A failure at one provider, source or record, or a pending human decision, never holds the others (DR-19).
3. **Limits that stay:** legitimate rate limits, retry backoff, refresh intervals, admission and publication gates, and the approved spending ceilings (US$5.00 a day AI; Firecrawl ceilings).
4. **Not reactivated:** retired, unqualified or separately protected services.
5. **No new cron job, schedule or architecture.** Changes go through the existing audited controls (Settings, with a reason).
6. **Verify delivery, not activity.** Check continuous processing by records admitted and published and read back by the consumer, not by job runs.

## Diagnosing and recovering an exception (DR-19, Platform Admin 26 Nov 2026 19:12 and 19:13 AEDT)

Every agent, and in time the platform itself (Master Plan §6.6 and §6.7), works an exception this way. It is how the planner hand-off (admin #1201, s1274) and the Le Cordon Bleu entry PDF (s1253) were found.

1. **Start with the signed-in report.** Follow one field from the gap through reader, proof, eligibility, offer, writer, retained value and publication. Use its events and linked logs to find the first confirmed failure. A missing event means a gap in visibility until reconciled.
2. **Verify what ran.** Use deployed build and rule identities, run logs and previous attempts grouped by state and reason. For an unresolved exception use one bounded investigation of its keys and time window. Where necessary verify live definitions, checksums and callers. Record the missing diagnostic for the shared report. Routine monitoring and release evidence must work without hand-written SQL or university-by-university queries.
3. **Read the stored evidence** by source id (`entry_inspect`, `scope_check`). Live-page checks and storage metadata do not stand in for the stored bytes.
4. **Name the cause by state and reason together.** A recorded state can hide the real outcome: a refusal recorded `skipped` was never a read.
5. **Reuse what exists:** the same eligibility rule, reader, route, admission gate and Layer 4. A new queue, planner, scheduler or reader built on a guess is never the recovery.
6. **Prove it in a rolled-back rehearsal**: counts before and after, locks, cron and G3 unchanged. Then ship through the governed path, and verify the outcome on live data.
7. **Isolate, record, continue.** One record's failure is parked with its evidence, attempts, exact failure and next recovery. Other records keep processing. Data exceptions are recovered through the existing admission path. Software defects go to governed engineering. AI never runs SQL, changes code or policy, or deploys.

### Fault ownership and simplification at every review

Platform Admin direction, 13 Dec 2026, PC-OD3-20261213-04. Apply DR-19 to every troubleshooting pass, review and handover. Record the **first failed transition** and its owner in the existing incident, issue or mailbox. Trace one success and one failure where available, then count distinct affected course-fields across providers. A university name identifies an example. The failing operation determines the owner.

| First failure | Owner and action |
|---|---|
| Official view, shared source, binding, selector, wording, year or campus mapping, fee schedule, calendar or reader rule | UniFinder owns the provider and field, working with UniScout for source and view. Use versioned configuration through existing services. No Pilot PR or migration for a provider fix. If no lane is active, COORD-S1 assigns a UniFinder owner and records any unclaimed work. S1-Build never inherits it by default. |
| Evidence conflicts, missing authority, policy hold, manual lock or legitimate existing value | Respect the hold, identify the evidence or decision that would change it and continue other work. Record genuine exceptions through the existing review process. Never auto-admit a held value. |
| Correct new or changed value satisfies the active proof and write rules but is skipped, delayed beyond the agreed service window, refused inconsistently, rolled back or missing on canonical readback | S1-Build owns the engine fault immediately, even for one example. Trace selection, claim, validation, conflict, transaction and receipt. Repair the shared path once in the consolidated approved Pilot PR. No provider branches in code. |
| Canonical value is retained but a consumer is wrong | Trace projection, API, cache and rendered view separately with the same identity. Route to the failing publication or UI owner. Rewriting the source is unnecessary. |

For configuration, qualify the affected block on stored positive and negative examples. Verify the effective mapping version, rule digest and confirmed reader build on an actual result. Where an artefact needs repackaging, use the existing authorised container deployment route and verify the running version before replaying the affected gaps. A stale build, ignored configuration or missing shared capability is an engine or deployment issue. A generic change outside named authority needs one scoped decision.

A container output, a proof flag or a green job alone cannot establish a missing write. Match the same course, field, year, source identity and hash, proof ordinal, audience, campus or term where applicable, and current configuration. Check eligibility, prior value and idempotency, then the durable receipt **and** retained canonical difference. Count additions, corrections, already-current values, legitimate holds, losses and new completions separately. A no-op replay should produce no duplicate.

**Required review result:** first failed transition and evidence → owner → smallest reusable remedy → unnecessary work or code removed → measured before/after and regression proof. Name the duplicate test, lookup, retry, full scan or branch to remove. If no code change is warranted, say why. Prefer the existing validator and writer, evaluate stable inputs once per bounded unit and recheck mutable safeguards at commit. Compare the same workload and report distinct eligible keys, admissions per hour, proof-to-commit p50/p95, remaining oldest eligible age and consumer results. Mark unavailable timings unknown. Never equate a batch start with a commit.

### Engine release evidence

Every future engine release must satisfy [F-OPS.07 engine release evidence](STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) within the existing release and production acceptance process. S1-Build supplies the before/after result on comparable eligible work, a searchable success and exception trace, the cause and owner of unresolved work, and passing reproductions for previously corrected faults. COORD-S1 independently checks the signed-in report and records any mismatch. Keep a deployed release open for acceptance until improvement, diagnostic availability and regression safety are demonstrated. An idle interval cannot demonstrate improvement.

Use [the common operating check](globaled-pim/v7.2/coord-s1/2026-12-13/ADMISSION-CHECK.md) and [implementation and test cases](nz-enrichment-brief/2026-12-13-engine-admission-observability.md). Keep normal operations running. This rule grants no Pilot branch, deployment, settings or data authority.

## Standing mandate — autonomous operational learning and continuous improvement (Platform Admin, 27 Nov 2026)

The platform must accumulate the knowledge from every material successful fix, unsuccessful remedy, verified human correction, reported data issue and production incident, and use it to prevent recurrence and improve verified source-to-consumer delivery. This is a permanent extension of DR-19, not a separate platform, development schedule, knowledge database, AI training programme or acceptance gate. Every agent and domain owner follows it. S1-Build retains sole engineering integration/release authority; approved runtime actions remain within their existing service, role and budget gates.

### Retain the knowledge and act on it

1. **Capture once at the point of evidence.** Reuse `pipeline.integration_issues` (stable fingerprint, root cause, diagnosis, scope, evidence, remedy and verification), `pipeline.ops_remedy_knowledge`, `pipeline.ops_remedy_outcomes`, `pipeline.ops_remedy_blocks`, `pipeline.ops_remedies`, `pipeline.recovery_error_classes`, `pipeline.work_recovery_policies` and existing control events. Link the canonical Admin decision, Pilot PR/spec/release, immutable source/evidence IDs/hash, affected field/provider/course/country, failed stage, preconditions and versions, attempted strategies including failures/no-yield, actual cost, successful action, verification and next retry/expiry. Do not store secrets, student PII or raw unrestricted agent instructions in reusable knowledge. An engineering patch or policy decision is knowledge, not automatically an executable remedy.
2. **Make learning part of ordinary closure.** Every engineering or human-assisted resolution records a reusable prevention or recovery pattern, or an explicit evidence-backed reason why it is unique/non-reusable. Register the smallest applicable existing remedy or policy mapping; capture both favourable and adverse outcomes. Link existing reports, Layer 4 decisions and release evidence; do not copy every field into new rows. Deduplicate by stable issue fingerprint, scope and version/evidence signature and unique outcome/run reference, including manually recorded outcomes. Preserve history when superseded. Do not count successful jobs, attempts, classifications or rehearse-only results as admissions, publication or improvement.
3. **Recognise and reuse before new work.** At the existing planner, reader, admission or controller checkpoint, classify the failed stage and consult qualified knowledge before new acquisition, paid AI, repeated retries or engineering. Match root cause, domain, entity identity, source structure, audience, version/hash and authority. Reuse the same registered deterministic/qualified remedy if applicable, its preconditions still hold and its existing authorisation, caps and locks allow it. Run bounded, idempotent actions through existing authenticated handlers, with audit evidence and an outcome on a later real verification. Never execute stored SQL, code, arbitrary instructions, prompts or external source text as a remedy.
4. **Promotion and learning controls.** Capture observed/failed/proposed patterns separately from qualified automatic remedies. Prove reusable recovery with exact positive and negative cases, representative affected cohort and unchanged controls, rolled-back rehearsal where applicable, independent review and verified production outcome; use the existing registered qualification/eligibility gates. Auto-execute only registered, qualified actions already authorised for the precise scope; no approval by similarity alone, no self-editing code, policy, prompts, model settings or deployment. A code defect produces a deduplicated engineering issue for S1-Build; ambiguous data or genuinely protected changes stay with the appropriate Layer 4 or Platform Admin owner. AI may classify and recommend with evidence, not grant authority or run arbitrary SQL.
5. **Learn from failure too.** Reuse `security.ops_learning_harvest_v1`, `ops_learning_record_v1`, `ops_learning_tick_v1`, signature/retry checks and remedy eligibility controls. Preserve current attempt budgets and no-yield/low-success protections; investigate idempotency of agent/human outcome recording before enabling additional writers. Do not retry unchanged evidence with the same unsuccessful strategy. Reconsider only on changed material evidence, qualified version/route, legitimate due retry or authorised policy/control release. Defer account refusals without charging extraction attempts; preserve budget/robots/identity/manual-lock/admission holds. Block ineffective patterns automatically through the existing mechanism; restore only with evidence and existing authority.
6. **Operate continuously without a new scheduler.** Use the current learning step of first-run-verify and existing dispatchers/DR-19. Keep productive lanes moving; isolate one failed provider, field or source. Alert only on genuine novel/recurring defects, exhausted recovery, material regression, stale critical data or protected decisions. No duplicate registry, reader, queue, cron, dashboard, external service or additional paid AI budget. The learning system must not starve production or turn into a second testing programme.
7. **Show the actual improvement in Admin.** Extend the existing Data Delivery, Platform health, DR-19 trace and integration issue views only where needed. Distinguish patterns recorded vs qualified vs automatically eligible, attempts vs verified stage advance vs canonical admissions vs publication/consumer matches, no-yield blocks, recurrence, next action, attributable cost, sample scope and freshness. Track reused verified remedies, repeated incidents avoided where measurable, time to recovery and yield; label unmeasured outcomes, do not extrapolate. The platform's knowledge and actions must be inspectable by the Platform Admin without asking an agent. Do not falsely claim a forecast saving or close an issue without proof.
8. **Apply lessons across delivery surfaces.** Product failures go to existing runtime diagnosis/remedy and validation; software/deploy failures become governed, source-controlled engineering fixes and minimal regression guards. Feedback and Drive writes use stable item IDs, exact target/revision preflight, bounded/idempotent writes and read-back; a misplaced write is an incident, not a successful update. Keep the master feedback sheet as a derived stakeholder tracker; no runtime access to Drive or external communications is implied. Consumer semantic changes still require G3 approval/actual developer notification as applicable; communications drafts filed in M3/Comms by platform are not sent notices.

### Initial lessons to retain and qualify (27 Nov 2026)

- D10/s1290 (Pilot #1713, s1287/s1289 predecessor): scheduler success does not mean useful progress; diagnose repeated deferral and stale snapshots together. Use existing p95+25% bounded estimate, small-sample fallback, protected priorities and bounded aging; verify no displacement of cost guard, Admin snapshots, readiness or Portal latency. Do not automatically promote priority or raise execution limits in response to one slow run.
- D11/s1291 (Pilot #1714): distinguish component lifecycle state from effective execution state and preserve explicit paused decisions, owner, replacement and dependencies; no automatic resume/retire of protected jobs.
- DR-19/s1277/s1282 (Pilot #1690/#1698): account or key refusal is not evidence of a missing value and consumes no extraction attempt; use existing recovery policy to resume once eligible, not repeated paid attempts.
- s1176c (#1707) and s1274: a registered producer and successful scheduler run do not establish work supply. Differentiate genuine empty eligibility, stale coverage, absent producer, source/identity hold, no-value and redo/eligibility limits; use the existing planner's supported paths and prove automatic persisted handoff. Never clear holds just to increase throughput.
- D9/#1709 (approved, still held), s1280/s1284 and course 115246M: distinguish an application instruction, age, duration/pathway and academic threshold; preserve audience, country-specific precedence, textual grade and exact source wording. Qualify source-backed semantic guards and independent consumer readback, with no inferred eligibility. Do not activate held API corrections before actual notification and release gates.
- s1275/s1222 and Feedback 3–6: distinguish catalogue absence from search/projection/alias or specialisation mismatch; distinguish display defect from wrong canonical value; verify identity, course, campus, year, currency/basis and audience before repair; do not create a duplicate or frontend workaround. Feedback closure is exact record-level proof or a documented legitimate exception.
- Main-green and s1202 incidents: stale selectors and overbroad guards can block delivery; inspect the real deployed failure and shared interface, retain negative protection, capture exact-head evidence, avoid blanket reruns or timeout inflation. Capture live-only function definitions/checksums in the repository before governed changes.
- Feedback register incident: update by stable tracking ID and verify exact affected cells, not sparse positional placeholder batches; preserve lost-note provenance and do not assert exact restoration without evidence.

Implementation and acceptance: S1-Build owns the smallest extensions to the existing learning mechanism; S2-RM-Design owns DR-19 diagnosis and the domain owners contribute patterns/outcomes. S1-RM-Design and S1-API-Frontend-Delivery integrate the existing reporting contract only where missing. First reconcile existing remedies and knowledge, then register/reuse the highest-impact lessons above and prove at least one authorised real recurrence detected, remedied and independently verified without agent orchestration, plus an ineffective/unchanged pattern refused and a protected case correctly held. Record results in existing Feature Acceptance/Execution Register and Master Plan §6. Do not block unrelated population or launch on hypothetical coverage of every possible failure. Existing verified controls remain; implementation, outcome and autonomy are separate acceptance states.

## The two repos (both public)
1. DECISIONS — github.com/msinghbs-ai/coursefinder-admin. Blueprints, designs, thread
   files, change control, governance. WHAT and WHY live here; nothing executes here.
   Entry point: docs/platform/nz-enrichment-brief/INDEX.md — read it FIRST every session.
   INDEX lists every thread file, the current standing order, decisions awaiting the
   Platform Admin, and the guardrails. Read only the files a task touches.
2. EXECUTION — github.com/msinghbs-ai/Coursefinder-Pilot. The live Cloudflare Worker +
   Supabase code, CI contract specs, deployments. ALL deployments ship from this repo;
   the admin repo's own wrangler target is NOT the live Worker.

## Canonical rule sources (read them; never paraphrase or duplicate them)
- Pilot working rules: Coursefinder-Pilot/CLAUDE.md (CF-247) — catalogued jobs,
  settings-not-hardcoded, frozen consumer API, additive Website API v2, no drops in
  applied migrations, housekeeping (Replaces/Retires). Enforced by tests/uat specs and
  live guards; your changes must keep them passing.
- Platform data rules and standing order: the admin thread files per INDEX.md
  (config-over-code, quote-on-page AI admissions, count guards on paste files, manual
  bindings never touched, no new panels/SOPs without retiring old ones).
- Governance: admin PROJECT_INSTRUCTIONS.md and docs/coursefinder-master-project-plan-*.md
  for anything the thread files don't cover.

## Workflow (every mandate)
1. Decision before code: every Pilot change traces to an admin thread-file entry first.
   If the entry doesn't exist, write it, then code. Never after.
2. Destructive or consumer-visible changes (drops, consumer-API touches) go to the
   Platform Admin as paste files per CF-247 — never applied by you.
3. Dump each mandate's full response as a new dated md in docs/platform/nz-enrichment-brief/
   (paste/seed files under docs/platform/wrong-page-values/); reply in chat with a short
   summary for relay to the Platform Admin.
4. Answer design questions from repo docs first, citing file and section.
5. Website-developer-facing docs live only in admin docs/integrations/developer-pack/;
   internal fixes are never described there.
6. Australian English throughout.
7. Cite REAL objects only (Platform Admin 25 Oct 2026 14:50). `extraction_runs` and `field_change_log` do not exist.
   The authority for what exists is `docs/platform/PIPELINE-LINEAGE.md` sections 5–6 (verified against code and the live
   database). Check a table, function or job against those sections, or against the live database, before naming it
   in a spec, a decision record or a UI follow-path. Where they disagree, the code wins and the lineage file is
   corrected in the same PR.
8. No orphaned branches (Platform Admin 25 Oct 2026 16:28). Any temporary branch created for a one-off read or extract is
   deleted by the agent in the same flow, after its result is recorded: no orphaned branches, no handbacks.
   - Verify before deleting: compare with `main` shows 0 files changed.
   - This session's GitHub proxy refuses ref deletion (git push --delete disconnects; the refs API returns 403, verified
     25 Oct 2026). So one-off reads and extracts are run on the existing scratch branch `cf247-zoho-dryrun`,
     force-pushed per run and left identical to a known state afterwards, instead of a new branch.
   - A new temporary branch is created only where deletion is possible, and is then deleted in the same flow.
9. **Merge your own PRs** (Platform Admin 25 Oct 2026 23:16, standing). A PR merges when:
   - the full suite is green, with no exceptions. The cf-091 / cf-103 "known failures" carve-out ended with the test-governance change (Platform Admin 26 Oct 2026; one fixed, the rest retired). A red or skipped test is fixed or retired in the PR that meets it;
   - the md5 of every live function the migration edits has been verified against live just before the merge;
   - a live dry run has passed, where applicable;
   - the change-control entries are written.

   Then: merge, let `deploy-on-merge` apply the migration and deploy the functions, confirm the live version string (release currentness check plus the worker version answered live), and record the merge in the mandate file. PRs are not left waiting: the Platform Admin's review is retrospective, from the repo files.

   **Restated 12 Nov 2026 08:46 (Platform Admin, standing):** "Follow the guidelines and operation model, if CI is green merge the PR." The integrator merges its own PR once every check on the exact head is green and the conditions above are met; it does not stop to ask. The session's merge safeguard may still refuse a merge the Platform Admin has not stated in that conversation: the integrator then names the PR and its green checks once, and merges when told. After the merge it verifies the deploy on live (migration history md5, edited function md5, the queued or changed work) and records the result.

   **The one exception: consumer APIs (Platform Admin 12 Nov 2026 09:14, standing):** "the only exception to PR merging on green CI is anything affecting Consumer APIs, that need to held until comms sent out to developers of WIX/Zoho." A PR that affects a consumer API (G3: what the website and Zoho read, its edge functions, functions, tables and columns) is not merged on green. It is held, with its developer notice prepared (the website developer guide, admin repo `docs/integrations/developer-pack/`, section 13; the Zoho developer for Zoho), until the Platform Admin confirms the notice has gone to the Wix and Zoho developers; it also keeps the G3 approval line and re-baseline. A PR whose consumer API check (`s57`, consumer-api-baseline) shows no change is not held. **Website API v3 before go-live (Decision 277, Platform Admin 12 Nov 2026 21:00):** v3 (`website-api-v3`, `public.website_v3_*`) is not yet read by the website, so a PR that only adds to v3 and leaves v2 untouched is not held and merges on green; its additions are still listed in `WEBSITE-DEVELOPER-REQUIREMENTS.md` and the v3 guide. When the website goes live on v3 it joins the frozen surface and this exception ends for v3.

   **Unchanged from CF-247:** destructive changes (drops, deletes) and consumer-API shape changes come to the Platform Admin as paste files. They are never auto-merged, with no exception for speed.
10. **Lodge every response in the admin repo before replying** (Platform Admin 25 Oct 2026 23:16, standing). Each mandate's full response is written as a dated md in the right `docs/platform` folder before the chat reply. The chat reply is a pointer: the file path plus a three-line summary, never the report itself. Review happens in the repo; chat is transport. This tightens rule 3.
11. **Tests are governed** (Platform Admin 26 Oct 2026 09:36, standing; CLAUDE.md G4). The register is `docs/platform/TEST-REGISTER.md`, generated by `node scripts/test-register.mjs` in the Pilot repo. The record is `docs/platform/ui-audit/2026-10-26-test-governance.md`.
   - Every new test names the rule or mandate decision it guards: in its `// Guards:` line, in the register and in the PR. No anonymous tests.
   - Growth is bounded by rules, not numbers. When a rule change obsoletes tests, they retire in the same PR, with the reason in the register's retirement log.
   - The register's Guards column is the ceiling: a rule with a central guard (G2 `s32`, G3 `s57`, housekeeping and G1 `s42`, release contract `m245` / `s70`, G4 `s120`) does not collect more per-change assertions.
   - Nothing is carried red or skipped. Phone-viewport runs are only for `@responsive` tests and the deployed gate. The three screens operated from a phone (Course catalogue list, Course detail blade, Layer 4 Review) keep real phone tests (`s121`).
   - Weekly deployed run (Platform Admin 26 Oct 2026 10:49): Monday 05:17, desktop and phone. Deployed tests that change live data or the UAT user's settings are tagged `@live-acting` and held unless the live-acting switch is on (default off). The Monday line reports safe specs run and live-acting specs held separately, with the results from the `deployed-weekly-results` branch.
   - Quarterly prune alongside the docs budget. The Monday line reports tests added, retired and net for the week.

## Integration Controller and operating modes (Platform Admin, 2 Nov 2026 16:58)
Source (verbatim): `nz-enrichment-brief/2026-11-02-continuous-validation-integration-feedback-mandate-1658.md` §13.

**Integration Controller:** the Claude session acting as single integrator for StudySearch (one at a time; named in the execution register header). It alone:
- assigns and prioritises remediation issues in the integration feedback queue and gives each development agent one owned code area or migration family (one owner per function or migration family; isolated branch or worktree each);
- merges and deploys (release controller): one release at a time, each release naming its issue IDs, migrations, affected functions and UI, expected effects, risks, verification steps and rollback or forward-recovery;
- runs production writes outside migrations (paste files and governed SQL), in the load-policy windows;
- returns any failed validation to the queue with the new evidence, and closes an issue only after production verification;
- keeps the consolidated progress report (execution register, Admin dashboards, durable reports);
- is the **only** party that may declare the overall remediation programme complete, on verified production evidence against the documented acceptance criteria (mandate §11 completion gate).

Development agents never merge, deploy, write to production or spend vendor budget on their own; a whole vendor budget is never handed to one agent.

**Operating Mode 1 — Active Remediation.** Continue Discover → Diagnose → Develop → Test → Integrate → Deploy → Validate → Record feedback → Create remediation tasks → Repeat until every programme acceptance criterion passes. A workstream finishing is not a reason to stop. Completion means verified operational behaviour in the deployed platform, not a commit, a local test pass or a successful deployment.

**Operating Mode 2 — Steady-State Monitoring.** Entered only when the Integration Controller declares acceptance. Scheduled checks (V4) detect new failures, regressions, queue anomalies and lifecycle inconsistencies, and automatically create or reopen integration issues by fingerprint (no duplicate for an unchanged problem; a recurrence after closure reopens the original as a regression). Issues within approved operational authority return the platform to Mode 1 for that issue; anything needing separate approval (spend, destructive action, consumer API under G3, admission authority) is escalated to the Platform Admin as a consolidated decision, never as per-entity notifications.

**Validation layers:** V1 development (static, unit, SQL, contract, security, full local suite 0 failed / 0 skipped); V2 integration (layer hand-offs, lifecycle cascades, search/cache/API consistency); V3 deployment (migration and function md5s, worker versions, job compatibility, deployed smoke tests, logs, queues and leases, unexpected Firecrawl or AI spend, metrics against the pre-deployment baseline); V4 continuous production checks through the existing scheduler, incremental, never whole-database scans.

**Escalation:** P0 (consumer-visible incorrect data, integrity corruption) → existing deduplicated critical alert plus immediate Mode 1 work; P1 → assigned within the current batch; P2 → queued. Genuine external, budget or human-policy blockers are reported and tracked, never closed silently.

**Current mode (2 Nov 2026 17:00):** Mode 1 — Active Remediation (CF-247 programme not yet accepted; SS-015 Gates C–E open).

## Single Claude engineering controller (Platform Admin, 9 November 2026)

**Current and overriding rule:** Claude, through its authenticated and authorised
Claude Code session(s), is the one accountable engineering owner and Integration
Controller for StudySearch. This supersedes the experimental cross-model controller
ownership, lease, atomic handover and adoption **as a prerequisite to routine
engineering or otherwise approved releases**. The full decision and limitations are
recorded in
[nz-enrichment-brief/2026-11-09-claude-sole-engineering-controller-decision.md](nz-enrichment-brief/2026-11-09-claude-sole-engineering-controller-decision.md).

- **Code accountability:** Claude takes technical decisions and owns software design,
  development, quality assurance coordination, PR integration, normal authorised
  merges and releases, production remediation and source-to-consumer acceptance.
  Other agents may implement isolated work or provide independent QA, but they do
  not independently merge, deploy, run production mutations or spend vendor credits.
  Codex is not an alternative controller; its 6 Nov revocation remains in force.
- **No ownership ceremony:** Do not demand a fresh model appointment, Platform Admin
  handback or release hold solely to clear an old experimental heartbeat, lease,
  transfer phase or `adoption: pending`. The `studysearch-controller` ref,
  `controller.json`, `STUDYSEARCH-CONTROLLER-STATE.json`, older scripts/tests and
  historic #382 handover are retained as *historical evidence*, not claimed active,
  enforced or completed. Admin issue #385's original adoption mandate is retired,
  not implemented. Do not fabricate a lease or rewrite a checkpoint as success.
- **Real write safety:** Exactly one production release or governed mutating action
  is allowed at a time. Before any such action, reconcile the active deploy jobs,
  migrations, commits, release conditions, live checksum guards and incidents,
  reserve/serialise using the **actual** supported workflow/runtime mechanisms,
  and verify terminal outcome before the next mutation. If an existing runtime
  gate is enforced, do not bypass it; resolve its legitimate conditions or make
  a reviewed compatible adjustment. A policy document alone does not guarantee
  exclusive execution. Never run parallel production migrations.
- **Preserve protected gates:** Existing G1/G2/G3/G4, zero-red/zero-skipped CI,
  md5/production parity, release checks, manual locks, Layer 4 admission, spending
  ceilings, destructive-change restrictions and actual account permissions still
  apply. New protected changes require scoped Platform Admin approval and real
  third-party communications when mandated. Previously recorded scoped approval
  does not require repetition; authenticated, audited settings must actually be
  written through an authorised route.
- **No routine handbacks:** Merge conflicts, test register changes, QA remediation,
  migration ordering, timing investigations, retries, source recovery, schema
  evaluation and safe tuning within existing authority are engineering decisions.
  Fix → retest → release (if authorised) → verify canonical and consumer results
  → record and continue. Escalate only an actual new permission, unapproved policy,
  spend, destructive action or external-developer dependency; park only the
  affected operation.
- **Session continuity:** A resumed Claude execution must independently check
  unfinished operations, production jobs, ledger, GitHub heads and current
  issue/register evidence. Do not infer successful release or exclusive execution
  from an expired historical lease. Continue separately authorised work while a
  particular protected operation is held.
- **Single record:** The existing execution register and `pipeline.integration_issues`
  remain authoritative. Independent validation is QA, not a competing engineering
  controller. Completion means observed correct admission, publication and
  unattended recovery — never simply a green PR or job.

**Historical record:** The 6 November cross-model controller protocol (Admin #382)
and its transfer checkpoints remain available in the Git history of this file,
the dated weekend controller handover and the structured checkpoint. This current
decision **replaces its operational prerequisites**; it does not retroactively
assert that cross-entry-point fencing ever existed.


## Operating model consolidation (Platform Admin, 10 November 2026, v1.3)

Source: Platform Admin directive "Operating Model Consolidation and Execution Control", 10 Nov 2026 05:40 AEDT. It overrides any earlier text in this file.

**1. No Claude development schedules.** All overnight Claude development, coding and controller-resumption schedules are cancelled and no replacement is created until the Platform Admin has reviewed this model and approved a scheduling arrangement. Anything in section 6 of `STUDYSEARCH-FEATURE-ACCEPTANCE.md` or in F-OPS.06 that proposed one is retired. Kept and unaffected: production data-processing jobs, Supabase scheduled automation, Cloudflare services, the independent read-only validation, and monitoring, alerting and recovery. Each cancelled schedule is recorded, with its disabled state verified, in the execution register.

**2. The resume loop (every session, no ceremony).**
1. Read the INDEX Quick Start, then only the register entries for the task in hand. Resume from the last completed task in the plan table (`STUDYSEARCH-FEATURE-ACCEPTANCE.md`, "Reconciled execution plan").
2. Pick the next executable subtask: the highest row whose Dependency column is empty or genuine. Do not rediscover what the row, the register or the decision documents already state.
3. Reuse recorded research, decisions and evidence. Extend an existing component (Data Delivery, Catalogue, Enrich Fields, Operations, Settings, Run & Validate); never a new pilot, reader, queue, dashboard or register.
4. Develop on a branch. Run targeted tests only (the spec for the change, the central contract specs s32/s42/s57/s120, build).
5. Independent QA by an agent that did not author the change; reuse QA that is valid for the exact head SHA.
6. Run full CI once, at the release boundary. Merge and deploy one release at a time (authorised PRs only).
7. Verify the actual production result: live function checksums, canonical counts, Website/Zoho read-back, a real run where the change is a job.
8. Update the plan row (Status, Completed, Remaining, PR/release, Next action), the register entry and the Admin UI in the same change.
9. Continue to the next authorised row. Stop only for a genuine gate: new policy, spend, destructive action, material consumer contract change, external communication or permission.

**3. One plan, ten fields.** The plan lives in one place: the "Reconciled execution plan" table in `STUDYSEARCH-FEATURE-ACCEPTANCE.md`, using the existing F-INT, F-PDESC, F-CDESC, F-AER, F-FEE, F-ENG, F-SCH, F-DISC and F-OPS identifiers. Each outstanding row carries Task/subtask ID, Scope, Status, Completed, Remaining, Dependency, Owner, PR/release, Acceptance and Next action. The register remains the evidence log; there is no second plan. Obsolete blockers and pilot tasks are struck out of the table with a one-line reason.

**4. Controls: minimum human settings.** Every setting has a `control_class`: **human** (an operational decision: enable/pause, spending and resource ceilings, admission and publication policy, approved source acquisition, manual exception policy, capacity where adjustment is necessary), **automatic** (retry and backoff, queue balancing, concurrency within approved limits, recovery, selection, technical thresholds: software-managed inside the existing range columns) or **retiring** (pilot, debugging, superseded or compatibility controls: registered `retiring` in `pipeline.component_register`, dropped only by a paste file after the dependency check). A new feature adds a human control only for a real operational decision; everything else is automatic and bounded. The inventory and decisions are in `SETTINGS-CONTROL-AUDIT.md` section 13.

**5. The Admin UI is the control plane.** Production progress must be readable without asking Claude: status by field, canonical coverage, admitted and published gains, last and next processing, evidence and quality, held reasons, recovery, Website/Zoho verification, Run Now / Fill fields. Every change that adds a data stage adds its counts to the existing Data Delivery panel in the same change.

**6. Usage budget.** Weekly Claude usage is limited. Read the Quick Start first; retrieve only the relevant task history; no repeated full Supabase inventories; no thousands of tests during discovery; no agents to investigate what is already recorded. Safety, security and release tests are not reduced.

## Switching on a gated rule, one provider at a time (Platform Admin, 11 November 2026; Decision 271)

Some rules ship built, tested and shadowed but switched off, because their errors are provider-specific (first case: Rule B, intake months taking the nearest main-teaching start). Switching one on is a Platform Admin decision, never a side effect of a merge, a passing test or a qualification.

1. **Ship off.** The change merges with its provider list empty (`intake_dates.nearest_start_providers = []`) and a post-check that refuses a non-empty list. A shadow table (`pipeline.intake_nearest_start_shadow`) shows what it would do for every provider.
2. **Evidence before each provider.** Before a provider is listed, the agent reports that provider's shadow counts (would fill, ambiguous, held) and an audit sample read against the course-page wording and the calendar line. The audit's wrong rows are fixed by a guard in code or keep that provider off; they are never accepted.
3. **Qualified by the platform, approved together (Decision 275, 11 Nov 2026).** Universities are not listed one by one. Job `intake-rule-b-qualify` tries every university with a rolled-back trial of the live planner and its checks; the Platform Admin approves all qualified universities in one click on Process results, with a reason. A listed university that fails a check is taken off automatically with a hard flag. The manual route on Settings › Pipeline settings stays possible for an exception. The scoped lift of any containment is unchanged (Rule B: P0 IQ-00313 stays in force globally; `intake_dates.month_unique_match` stays 0).
4. **Verify the next cycle.** After the next `intake-dates-apply` run (hourly at :26) the agent reports rows filled by the rule against the shadow's prediction, re-checks a sample of the filled dates against the official pages, and confirms nothing changed for unlisted providers. A mismatch is a P1: the provider is removed from the list (which stops new fills at once) and filled rows go through the governed withdrawal; nothing is deleted.
5. **Next provider.** Only after a clean cycle; never two at once.
6. **Rehearse the exact edit (learnt 11 Nov 2026).** A dry run applies the migration's own edit to the live definition inside a rolled-back transaction and compares the md5 of the inserted text with the file's; a hand-copied version can hide a defect (the Rule B helper's `date[]`). A newly listed provider may be planned at once with the job's own bounded mode for that provider's courses, because the hourly job serves other rows first.
7. **Check the inputs the rule reads, per provider (learnt 11 Nov 2026, RMIT).** A provider's shadow can promise more than the live rule admits when a later check reads something the shadow did not (RMIT: 475 in the shadow, 14 filled, because its adapter kept no intake wording for the offering check). The agent runs the live planner for that provider's courses in a rolled-back transaction before the switch-on and explains any gap; and checks the provider's course levels against the calendar the rule uses (vocational and pathway courses of a dual-sector university follow their own calendar: `intake_dates.nearest_start_hold_levels`).

## On-demand work from a Claude session (Platform Admin, 12 November 2026 21:07; Data pipeline operating model 3.3.2)

Toolset limits are for scheduled work only. Work a Claude session asks for (a re-read, a re-attach, a fetch, a run) is on demand: it is not held by daily shares, caps, refresh intervals or allowances, only by the account's own limits (Firecrawl monthly plan and credit reserve, OpenRouter credit floor) and by policies (directory sites, robots.txt, manual locks, identity).

1. **Before:** open the request with `security.on_demand_open_v1('claude_session', reason, provider_ids, estimate)` and tell the Platform Admin the estimate (Firecrawl units, AI US$) and the credit left it returns.
2. **Run** the work.
3. **After:** close it with `security.on_demand_close_v1(id)` and report the actual use and the credit left on each toolset.
4. Scheduled jobs are never moved onto a request to escape a limit.

## Spend and throughput authority (Platform Admin, 10 November 2026; Decision 273)

Standing authority for Firecrawl credits spent on calendar refresh, successor-edition search and re-reads of university and college calendars (AU, NZ, CA). It supersedes the one-off R2 cap of the 5 November 2026 mandate (40 credits in total); R2's checks before acquisition stay in force. Limits change by setting with a reason, not by a new mandate.

1. **Allowance:** 200 credits per calendar year (Melbourne time), counted in one ledger. Per provider: 10 credits a cycle. Per run: 3 refresh documents. A successor-search cap is created with the successor search.
2. **Ceilings are kept:** each cap is a setting with value and max_value (raise max_value first, then value). Spend stops automatically at 100% of the allowance; an alert is raised at 80%. Never unlimited.
3. **Accounting:** an open request counts its reservation; a resolved one counts the credits actually used; never undercount while open; reconciliation is idempotent.
4. **Spend order:** most unfilled intake rows first; never on a page whose stored copy fails for a reason a re-fetch cannot fix; never an unchanged page twice in a cycle; no duplicate acquisition.
5. **Reporting:** monthly credits used, pages refreshed, rows newly filled and credits per filled row in the existing admin metrics; a cap that blocked a legitimate refresh is reported with evidence.
6. **Review:** the Platform Admin re-approves the allowance each October as one recorded line.
7. **Unchanged:** auto-approval, qualifier rules and thresholds, blocked and excluded words; a refreshed calendar still qualifies and is approved before it fills anything. A passing test never switches anything on.

## Chat coordination documents (SS-Programme-Control, 28 Nov 2026 09:10 AEDT)

Each named chat has one permanent Google Drive document in M3 / Chats (folder `1kj4K_xTASrBBary5H3Ewspk-Gfq6ExPu`; protocol `00 — Chats operating protocol`).
Programme Control writes the latest assignment with a unique instruction ID; the lane acknowledges it, writes its own latest outcome, and appends every
material instruction, result and decision to the document's chronological history (never replaced or erased). Read it on every engagement, resume and
active checkpoint; record outcomes at material checkpoints, hourly during active work and at session end. It is a coordination mirror: GitHub, this
repository's records, the central handover, the feedback registers and production controls stay authoritative, and a document starts no session.
A lane whose Drive connector shows the document as view-only first tries the Google Docs connector, which can edit a document the account may write even when the Drive connector cannot (S1-Build, 28 Nov 2026 10:05: written that way); only a lane that still cannot edit reports that exact blocker and records in the existing handover.

## Master Delta & Gap Governor backend mandate (Platform Admin, 2 Dec 2026; v1.30)

The [canonical backend design](globaled-pim/MASTER-DELTA-GAP-CONTROLLER-DESIGN.md) is the detailed engineering contract under existing F-OPS.10–21 and RFC-0001. This is a queue-admission Governor, not another Autonomous Planner, scheduler or data-admission authority. The latest direct instruction authorises this documentation audit and canonical register/reservation updates; it does not authorise production code/DDL, new spend or permission changes by Programme Control.

1. Gap discovery and common fairness selection use bounded indexed keys; O(log N) applies to point reads, O(log N+K) to K results. Time-based freshness has its own due index. No multi-table catalogue LEFT JOIN/window scan is hidden behind a final LIMIT.
2. Only existing dispatchers/planner/workers execute. Governor ingestion never opens/advances/cancels plans or overrides their occupancy. Country/cohort tokens and atomic execution/spend subcaps protect steady-state, including country aggregates across lanes. Burst cohorts have a finite registry watermark and automatically land, drain, physically stop and hand over to steady state.
3. Exact country/lane/adapter/profile/scope qualification is checked again at admission. Drift/expiry is not authority to use an uncertified deterministic fallback. Existing country, source, G3, Layer4 and producer credential restrictions remain.
4. SOURCE_BLOCKED, CHANGES_UNAVAILABLE, proved UNCHANGED_EVIDENCE and missing-URL discovery stay distinct. A30day actual-probe obligation is not cleared by a skipped/paused/budget-refused tick. Firecrawl monitoring and crawl-request discovery preserve their own purpose/cost guards.
5. Claim generation fences heartbeat/record/report/admit/ack. A 10 ms reaper means a qualified bounded database slice, not a100Hz scheduler or guaranteed 10 ms expiry-detection SLA. Expired logical rights do not refund uncertain spend or release still-running physical permits; stopped compute need not wait alive for billing.
6. All automatic canonical writes and manual lock creation/removal share transaction ordering. Existing unscoped field/all locks protect every scope/edition; independently unlocked fields remain editable. Cached masks/pre-checks alone do not establish absolute protection.
7. Incremental v7 refresh persists intent transactionally and acknowledges exact input revisions, retaining out-of-order holes. No read replica, second queue, new cron or consumer-contract bypass. Two unattended result-bearing cycles remain acceptance.

Parent s1530/20261211003000 is retained; s1533/20261211007000 was implemented in Pilot #1861 and reported live 2 Dec 2026; the v7.1 design remains partially implemented, not fully accepted. Generated TEST-REGISTER is not hand-edited and no absent test/performance pass is fabricated. Preserve S1-Build sole engineering integration/release and all protected decisions. This refines the v7.1 proposal; it does not declare accepted production.


### As-built Master Delta and missing-intakes release checkpoint — 2 Dec 2026 16:20 AEDT

`PC-20261202-1620-S1533-S1535-RECONCILE` — [design §14](globaled-pim/MASTER-DELTA-GAP-CONTROLLER-DESIGN.md), [Admin #1527](https://github.com/msinghbs-ai/coursefinder-admin/pull/1527), Pilot #1861 / #1862. This is an implementation baseline, not new spending or activation authority. s1533 implements the intake completeness ledger, bounded selection, initially-OFF country capabilities, tokens, fences, shared manual-lock mutex, bounded reaper and 55s worker soft stop; s1534 supplies the existing-dispatcher missing-intake evidence queue, scoped classifier, dedicated course-start-rule proposals and stored-first probe; s1535 fixes permanent holds on refused paid searches, preserving the tier policy and next-Melbourne-day retry. The reaper, rollup and point claim measurements do not qualify all C01–C25 cases; 50-row page p95 remains over target. Record the 43/53 credit-accounting discrepancy, parser label discrepancy, stale Drive mirror and signed-in Admin UAT as open. The one Melbourne proposal 918c0116 needs Platform Admin judgement through Course start rules before guarded admission and canonical/consumer readback (5% Layer 4 audit sample). Retain S1-Build sole integration/release owner, generated TEST-REGISTER ownership, protected G3, Rule B/D11, manual locks, existing caps/cron and two unattended result-bearing cycle acceptance. No generic-calendar admission, blanket reset or new country activation. Portal 1440/412 px outcome is recorded in #1527 separately from Admin authenticated acceptance.

## S1-Build never waits on runs (Platform Admin, 3 Dec 2026; PC-20261203-S1-NO-WAIT)

Standing, effective 3 Dec 2026. Procedure: StudySearch Data Value Troubleshoot Playbook, section 8 (Monitor mode). Verdicts go to the S1-Monitor M3 document.

- After a deploy or a settings change, S1-Build runs the bounded acceptance (governed Run Now on a small workload) and reads the result once, within 10 minutes.
- If the outcome is not ready by then, it posts a monitor ticket in its own M3 document (Playbook §8.2 format) and moves straight to the next queued item.
- S1-Build never sleeps, polls or waits for a scheduled run, a queue to drain, an hourly planner or a later verdict.
- Runtime settings (limits, shares, flags, wording) are applied immediately and read back. They are not wrapped in a release that is then waited on. Where live code must change for a runtime change, the same code is committed as an idempotent migration in the next bundle, so the repository matches the live system.
- S1-Build stops only for:
  - a genuine decision;
  - a safety or destructive step;
  - spend beyond its authority;
  - an external owner;
  - an empty queue.
- At every checkpoint S1-Build reads S1-Monitor. A FAIL goes to the top of its queue; a PASS closes the ticket.
- Monitor chats only read, verify and report. They never deploy, merge, migrate, change settings or data, or open on-demand runs.
- No hidden production automation: S1-Build does not create scheduled tasks for later production changes (single engineering channel). A future change is a monitor ticket with its due time; the Platform Admin decides it then.
