# StudySearch: overnight fees and intakes build (single assignment)

**Calling chat:** SS-Pilot (Platform Admin, Mandeep) · **Calling agent:** Claude / Opus 5.5 / effort not exposed
**Passing to:** S1-Build (sole engineering, migration and release writer) · **Required agent:** Claude Code · **Recommended effort:** High
**Return to:** SS-Pilot and SS-Programme-Control, through your M3 Chats doc · **Issued:** 03 Dec 2026, 00:30 AEDT
**Change control:** CF-247 (F-FEE, F-INT) · **Repos:** msinghbs-ai/Coursefinder-Pilot, msinghbs-ai/coursefinder-admin · **DB:** Supabase `fxcwkweaxjtknorudmwp` only (never coursefinder-demo)
**Window:** now → 8 Dec 2026 23:59 AEDT (or until Firecrawl credits run out)

This document is self-contained. It consolidates the 2–3 Dec SS-Pilot reviews:
- P0 intake and P0 fee assignments
- Addendum 1, fee writer
- Addendum 2, the UTS/Swinburne pilot
- Addendum 3, audience recipes
- Addendum 4, capture once (C1–C10)
- the overnight decisions

Lodge it as `docs/platform/intakes-absence-ladder/2026-12-03-overnight-fees-intakes-build.md` before starting. Basis: `docs/platform/2026-12-02-intakes-fees-ondemand-workflow-review.md`.

---

## 1. Standing mandates (apply throughout)

1. **Chat identification and handover (Agent Operating Model v1.25+).** Open every report with calling chat, responding chat and actual agent/model/effort. End with a HANDOVER block (destinations, required action, return-to, "Finished: DD MMM YYYY, HH:mm AEDT") and a **Next Actions** section that always includes: "Check my M3 Chats document for the latest instructions, execute them, record outcomes and continue eligible work."
2. **M3 Chats doc.** Read it at the start, record outcomes at each stage and **hourly**, append-only. No separate handover files.
3. **Single engineering channel and NO-CI-CHURN** (PC-20261201-SINGLE-ENGINEERING-CHANNEL, PC-20261201-NO-CI-CHURN):
   - Read the test-evidence assertions, TEST-REGISTER.md and the live migration head before editing.
   - Get the targeted shards green locally before pushing.
   - Poll checks fail-fast (≤ 180 s) and fix every root cause in one push.
   - No PRs for routine runtime config or unverified drafts.
4. **Repo-first parity.** Nothing reaches live before it is merged in Pilot **and** its migration head, spec and register updates are merged in admin.
   - Number migrations strictly above the live `schema_migrations` max, and re-read `main` and open PRs right before merging.
   - Check `pg_get_functiondef` md5 before replacing any function.
   - Read live only through the non-interactive live-dry-run workflow (rolled back).
5. **Hands-free merge on green.** Add the `automerge` label (admin PR first, then Pilot), wait for deploy-on-merge, clean up probe branches. Bundle into as few PRs as possible.
6. **Immediate production acceptance.** After each deploy, run a governed Run now on a small bounded cohort and give a PASS / FAIL / BLOCKED verdict within 5–10 minutes. Base it on canonical before/after course-ID sets, evidence ID + SHA-256 and Website/Zoho/Portal read-back. Then two natural unattended cycles. A failed acceptance reopens the item; it does not by itself authorise another release.
7. **Records.**
   - Admin release entry per stage.
   - The four runsheet files (change-control doc, RUNSHEET.md, CURRENT-STATE.md, NEXT-CHAT.md) appended **identically**; verify by fresh clone and diff.
   - TEST-REGISTER.md updated.
   - The **design decisions doc** gets every decision below.
   - Component register regenerated.
   - One ROADMAP-ENGAGEMENTS.csv row (human minutes only).
8. **Admin UI changes:** mock-up first, plus the delivered-slice annotated mock-up (NEW / KEEP / RETIRE / DUPLICATE) saved in Drive M3. No new screen or route in this assignment.
9. **Platform-run enrichment.** Admissions happen through the platform's own lanes and writers, never hand-pushed records.

## 2. Guardrails (hard)

- **Manual locks:** 7,589 (baseline 7,588 + one Admin description lock at 22:08). No reduction caused by this work, except Platform Admin approvals in Layer 4 › Locked bulk (§12).
- **G3 consumer contract:** 75 functions / 48 relations, byte-for-byte. No Website/Zoho/Portal response change.
- **Layer 4:** 1,989 pending. No bulk settle, withdraw, re-route or re-creation.
- **Cron:** 0 new jobs; ≤ **136** active after Stage 0 (warning 135, ceiling 140).
- **No new on-demand screen or route. No `parked_ai` / `ai_ready`.** AI stays synchronous and bounded (55 s soft stop).
- **Spend:** only within §3. Never past the credit floor or account limits; an unknown or stale balance is not permission.
- **Preserve:**
  - E13/E16, D11
  - Rule B per provider (`intake_dates.month_unique_match = 0`)
  - DR-15 holds 7739/7873
  - protected courses 0101584 / 085445A / 085528J / 085537G
  - Monash identity exclusions
  - fee identity gate, fee guard, `fees.respect_holds_on = 1`
  - source-policy holds, historical editions

## 3. Platform Admin decisions in force (record them; each expires as stated)

| # | Decision | Expiry |
|---|---|---|
| D1 | **Firecrawl: no daily, on-demand or pilot caps.** Every call is still reserved and logged (`svc_fc_spend` / call log), plan concurrency and 429 back-off are respected, no Firecrawl JSON/LLM formats are used, and work stops cleanly at zero balance. Read and report the balance at start. The capture wave for all providers is authorised. | Credits exhausted or 8 Dec 23:59 AEDT |
| D2 | **AI ceiling** `budgets.ai_daily_ceiling_usd` US$10 → **US$30/day**; **combined paid-processing cap** US$25 → **US$30/day**. Implement as time-bound settings that revert by themselves. Credit floor, account limits, fresh balance and pinned allowed models still apply; deterministic reading first. **Containers: no calls** without a decision. | 8 Dec 23:59 AEDT |
| D3 | **Recipes auto-activate for CAPTURE ONLY** when they pass the 5-page qualification. A recipe is not used as `audience_proof` for admission until the Platform Admin activates it (morning list). | Until Platform Admin review |
| D4 | **Storage: mark only.** Queue unattached copies for purge through the existing retention machinery with dry-run size estimates; 14-day hold; deletion only after Platform Admin review. **Never mark:** a copy cited by any active, superseded or held value, reader row, Layer 4 item or evidence link; the latest copy per URL; the regulatory-evidence class. Include orphan storage files with no `evidence_artifacts` row. | — |
| D5 | **Overnight holds:** anything needing the Platform Admin is HELD and listed for the morning while other work continues (§7). | — |
| D6 | **Capability ON per country × lane** (fees, intakes; AU → NZ → CA) only after that lane's integrated C-case subset passes and its first governed Run now returns PASS (§11). | 8 Dec 23:59 AEDT, then review |
| D7 | **Locks:** no blanket removal; differences between proven captures and locked values go to Layer 4 › Locked bulk for one-click "unlock and admit" (§12). | — |

## 4. Verified defects this build must fix (from git and live reads, 2–3 Dec)

| ID | Defect | Where | Fixture |
|---|---|---|---|
| F1 | Folded crons 256 (fee-reader) and 518 (fid-det-sweep) switched back on after s1538 (s1538 asserted they were off at deploy). Double route; cron 138–139. | Some switch-on path other than maintenance resume (s1539 covered only that one) | Cron count, run log |
| F2 | Fee AI writer defaults a missing audience to international | `svc_fee_ai_record`: `coalesce(r->>'audience','international')`; schema `coverage-sweep/fees.ts:47` enum international/domestic only | Swinburne pages carry an unlabelled domestic CSP block |
| F3 | Fee AI writer mixes years: `min(yearly)` across editions with `max(fee_year)`, grouped by course only | `svc_fee_ai_record` | VU 10 courses (for example 103891C: 36,800 = 2 × 18,400; the page shows 2027 19,500/semester) |
| F4 | The adapter fee path writes an older amount labelled 2027 and replaced correct AI 2027 values (29 Oct–2 Nov) | "University adapter reading of the course page" writer | Swinburne 092703G A$44,970 vs live **A$46,300** (Firecrawl-confirmed); 098002K A$36,940 vs A$38,400; 111769E A$44,510 vs A$46,300 |
| F5 | A generic discipline row bound by title to the wrong course | AI fee reader mapping | Swinburne 063365E (domestic-only course) holds A$47,500 belonging to 093355C |
| F6 | A row-level year note is ignored | Fee schedule reading | Swinburne 2027 international PDF, 093354D "*2026 fees. 2027 fees are TBA" |
| F7 | The fee ledger scope has no `fee_type`, so the AU regulatory total counts as covered and there is no missing provider-tuition scope for AU | s1538 `mdg_fee_scope_v1` and seed | 25,761 AU registered-total scopes marked complete |
| F8 | Automatic fee enqueue ignores the year (any active tuition blocks the 2027 refresh) | `fee_course_pages_enqueue_v1` (live-capture baseline) | 5,982 other-year-only international courses |
| F9 | Same-year fee changes overwrite in place with no history; course fields have no history | `catalogue.course_fees` (no history), `catalogue.courses` (only the manual-lock trigger) | 092703G lost A$46,300 |
| F10 | 225 active fee rows for 2020–2025 and 110 for 2028–2030 | `course_fees` status | Consumers may show stale years |
| I1 | The intake evidence selector reads `english_policy` documents; no edition ordering | `svc_intake_evidence_next_v1` (s1534) | Runs 818/820 (IELTS pages) |
| I2 | `HELD:BUDGET_GATE / no_source` is really tier policy (paid fetching is never allowed for tier ≥ 2), blocked with a NULL retry | `coverage-sweep/index.ts` ~2192; s1535 released tier 0/1 only | 572 providers |
| I3 | The calendar route has no recurring owner; the handoff names `security.semester_intake_plan_v1`, which is not in git | s1534 `intake_evidence_tick_v1`; s1538 retired the calendar-reread cron | 104 held 2027 calendar decisions (56 providers) |
| I4 | Calendar qualification is off by setting (`central.calendar_qualify_main_teaching = 0`) | `calendar_qualify_v1` | Last run 29 Nov |
| U1 | The UTS URL recipe `?student=international&type=international` does not switch the view | Adapter recipe | A cookie works (see §5) |

## 5. Proven audience recipes (Firecrawl trial, 3 Dec 00:00; 1 credit and about 12 s per page)

| Provider | Switch | Proof | Person instruction |
|---|---|---|---|
| **Swinburne** | Actions: run a script that ticks `#student-toggle--international`, dispatches `change` and clicks `#btn-apply-student-type`; wait 1.5 s; click `#customtabs-item-fees---scholarships-tab`; wait 1.5 s; scroll the fee block into view | `sessionStorage.swinburneStudentType = international`; `.course-fees.international` visible and `.course-fees.domestic` hidden; label "I am an international student" | "Open the course page → *Change* → *I'm an international student* → Apply → Fees & Scholarships tab" |
| **UTS** | Request header `Cookie: student-type=international` (server-rendered) | Heading "Indicative tuition fees for international students"; summary "Indicative total tuition fee for international students" | "Open the course page → choose *International Student* → International course fees" |

Trial results:

| Course | International fee captured | Database | Result |
|---|---|---|---|
| Swinburne 092703G | $46,300 | A$44,970 | ❌ Wrong |
| Swinburne 093355C | $47,500 | A$47,500 | ✅ |
| UTS 006487A | $51,015 (first year) | A$51,015 | ✅ |
| UTS 106873C | $54,590 | A$54,590 | ✅ |

The temporary probe `tmp-fc-probe-20261202` is retired (returns 410, JWT required) and must be deleted (Stage 0).

## 6. Run order

### Stage 0: first hour (no new admissions)
0.1 Live baseline:
- cron rows by name
- the switch-on path for 256/518
- whether `semester_intake_plan_v1` exists live
- s1538 fence skips and fills per hour before and after
- calendar qualification setting and last run
- the 572 budget-gate providers by tier and stored source
- **Firecrawl balance**
- storage used and quota
0.2 **F1:** cron 256/518 off; the `job_dispatched_v1` rule on **every** switch-on path (maintenance resume, area toggles, job switches, Run now, others found), with a contract test. Cron ≤ 136.
0.2a Merge Admin #1519 (v7.1 + Master Delta design), fixing V7.1 §6 (§11). Register the capture reader as a GDAM platform producer and add the fees and intakes domains to the GDAM status read.
0.3 Delete `tmp-fc-probe-20261202` through the deploy-workflow delete list. Record the Platform Admin exception (2 Dec 23:55) in the release entry and the component register.

### Stage 1, two parallel build tracks (one bundled PR each; worktrees or subagents where safe; you integrate)

**Track W: writers safe** (required before ANY new fee admission)
- **F2:** add `not_stated` to the fee AI audience enum, with a prompt rule to answer international only when the quoted section says so; no default; not_stated is held as `audience_unproven`.
- **F3:** group by course × fee_year (target edition first); amount, basis, quote, unit and year all from one edition; the "fee_year ≥ current − 1" window is only an outer bound.
- **F4:** the adapter writer takes the year from the page row, never config or run date; a same-year different amount goes to recheck.
- **F5:** a generic or discipline row without a CRICOS code or exact title never binds; pages saying "domestic students only" go to Layer 4 for availability.
- **F6:** a row-level year note overrides the document year.
- **F7:** fee scope v2 adds `fee_type`; regulatory totals are their own scope; seed missing `provider_current_tuition` × 2027 scopes; rolled-back re-seed rehearsal AU/CA/NZ; no canonical change.
- **F8:** year-aware enqueue, plus a ledger→reader bridge through the explicit-request branch and the s1395 change gate, with typed skip reasons and input fingerprints; never replay unchanged no-fee evidence.
- **F9:** a same-year fee change inserts a new row and supersedes the old one (the existing supersede guard); a field change ledger for `catalogue.courses` (field, before, after, evidence, run, writer, time); evidence cited by active or superseded values is immutable.
- **F10:** propose edition status current / next / historical, with consumers showing current or next only. **Hold the bulk change** for the morning list.
- Reader version bump; regenerate `docs/platform/ai-prompts.json` if the worker version moves; stored-first replay.
- **Exposure:** count admitted fees affected by F3, F2 and F4 by provider. Raise rechecks through `fee_admitted_recheck_v1` (D12): first Swinburne 092703G / 098002K / 111769E, then the 10 VU courses, then the rest **up to 200**. List the remainder for the morning.

**Track C: capture pipeline** (evidence only; capture never admits)
- **Recipes as data** on the existing university adapter: `switch` (cookie / url_param / actions), `expand` (generic rule: open closed tabs or accordions labelled fee|entry|intake|English|admission, plus overrides), `sections`, `proof`, `year_marker`, `person_instruction`, version, status (proposed / qualified / active-capture / active / suspended).
  - Site-builder family templates (AEM, Squiz, Drupal, Sitecore, React/Next) with per-provider overrides.
  - Seed the two proven recipes (§5); retire the UTS URL recipe (U1).
- **Discovery:** 3 sample pages, a deterministic scan of switch candidates and audience-tagged containers, a **pinned cheap model proposes** the recipe from a compact outline.
- **Qualification:** 5 pages must show international ≠ domestic, the proof section visible and the other hidden, an international label, a year marker found, and agreement with the official schedule where one exists → **auto-activate for capture (D3)**.
- **Per provider, two Firecrawl batch jobs** under one provider claim and one on-demand reservation:
  - **A: course pages** with the recipe, section expansion, a proof script (view label; per-section visible flag, heading and bounding box; course codes on the page) and one full-page screenshot, cut into per-section WebP crops.
  - **B: university document set** from registered `provider_fact_sources` and scholarship sources: international fee schedules UG/PG, academic calendar / key dates, English policy, international admissions / AER, scholarships listing, course-start rules. No clicks; PDFs parsed. Each document is fetched once and reused for every course.
- **Exactly two new lanes** (capture-submit, capture-collect) on the existing dispatcher. Webhook route extended from the s1027 pattern (signature, nonce, dedupe, SHA-256 archive, record only, 2xx in under 10 s). Fallback status check inside an existing tick, collecting before Firecrawl's 24 h expiry. v7.1 narrowed park/refire rules:
  - release the claim at submit
  - keep the reservation
  - take a new claim on landing and replay the stored answer
  - UNKNOWN keeps the reservation, with no blind resubmission
- **Storage:** raw HTML compressed, proof JSON, WebP crops; the full screenshot only for held or Layer 4 items.
- **Drift canaries** on every capture: failure suspends the recipe and holds that provider's new admissions.

### Stage 2: capture as soon as Track C is live (priority order; covers EVERY provider with international courses, with fair rotation per §10)
1. AU universities
2. CA providers
3. NZ universities and polytechnics
4. AU HE institutes, TAFEs and university colleges
5. AU private VET (discovery failures are held with a reason, not retried blindly)

Within each provider: Batch B → courses missing fees or intakes → 2026-only fee courses → all other international course pages.

A provider with capture errors above 20% is paused with a reason. Sustained 429s mean back off.

### Stage 3: admit as soon as Track W is live (order)
1. **2027 international fee schedules** via `fee-schedule-etl`: dry run, then apply. Year from the document **and** row notes; per-session or semester amounts annualised only where sessions per year are printed; matched by CRICOS. 2026-only courses gain a 2027 row; nothing is overwritten.
2. **Intakes:**
   - I1: selector limited to calendar and offering sources; source role → verified edition → rank; skip unchanged hash, parser and outcome
   - I2: typed holds (tier policy, released only by a stored source appearing; real spend refusal, next Melbourne day)
   - I3: one calendar re-read lane triggered by a change in reader version, hash or edition; the handoff goes to the live `intake_dates_plan_v3` input
   - planner priority:
     1. stored approved current-year calendar + exact period proof + unlocked undated intake
     2. stored exact course date evidence
     3. recoverable 2027 gaps with changed evidence
     4. new acquisition
     5. human or terminal outcomes
   - Rule B unchanged
   - **I4:** do NOT switch qualification on; return the 104 held 2027 decisions as one list (morning)
3. **Fields from stored captures:**
   1. identity gate (page CRICOS = course) first
   2. fees, intakes, deadlines, duration, study load, campus, delivery, AER, ELR, description, majors
   3. each through its own writer and GDAM; years from section headings or notes; deterministic first, pinned model only for free text

### Stage 4: after the first full provider wave
- **Sentinel monitors:** per active provider, the international fee schedule plus one UG and one PG page in the international view, tracking only the fee and intake sections.
  - First confirm Monitor supports the recipe's cookie or actions.
  - A change → re-capture the sentinels → classify: a new year or amount sweeps the provider; a layout change suspends the recipe and rediscovers; cosmetic means nothing.
  - Weekly, every 1–2 days in the Aug–Dec season, within `firecrawl.monitor_weekly_credits`.
- **On demand (back end now, UI after mock-up):**
  - "Re-capture from page" (Course detail and catalogue selection, through the existing Enrich fields task; Pipeline Operator and above)
  - "Re-capture university" (adapter screen, with an estimate and an on-demand reservation; Platform Admin above a set size)
  - Before/after values, crops and credits shown in the existing Enrich fields run list.

## 7. Overnight hold vs stop

**HOLD and continue (list for the morning):**
- calendar approvals or qualification by rule
- recipe activation for admission (D3)
- exposure beyond 200 rechecks
- bulk edition-status changes (F10)
- container runs
- the purge list (D4)
- anything else needing a new policy

**STOP everything and report:**
- any manual-lock reduction
- a G3 checksum change
- cron > 136
- a fence / `STALE_CLAIM` write breach
- any charge outside D1/D2
- storage at the plan's quota warning
- consumer read-back mismatch above 2% of an admitted cohort
- repeated failed releases (fix the root cause; never loop)

## 8. Acceptance

**Fees (S3 fee criteria 1–12 plus):**
- one route under every switch path
- registered total ≠ provider tuition; 2026 ≠ 2027
- not_stated held (A13); the 2026+2027 document admits 2027 only (A14; 103891C never 36,800)
- exposure counted with rechecks raised (A15)
- G3 unchanged with consumer read-back of corrections (A16)
- 092703G re-captured with the recipe gives A$46,300 with proof → recheck
- 106873C A$54,590 confirmed (no recheck)
- a broken selector suspends its recipe

**Intakes (S3 intake INT-P0-01 to 12):**
- IELTS-only source refused
- budget vs tier-policy recovery
- one calendar route
- lost lease / duplicate receipt
- coverage arithmetic
- consumer parity
- two productive natural cycles

**Coverage arithmetic:** a first valid value moves covered +1 and left −1 on fixed denominators; corrections count separately; replays and duplicates never count.

**Baselines:**
- Fees, international-open 2027: **4,307 / 31,679** (any year 10,733)
- Fees, all-active 2027: **4,337 / 36,163**
- Intakes, exact date: **3,408 / 36,163**
- Intakes, any intake: **13,777**

## 9. Reporting

- **Hourly:** M3 checkpoint with the 10–15-line dashboard.
- **Morning pack by 08:00 AEDT 3 Dec:**
  0. providers untouched / in progress / done / held by group, with the forecast to reach 0 untouched (§10)
  1. what is live (PRs, migrations, deploys, verdicts)
  2. coverage deltas per stream (covered / left / %, net new, corrections, withdrawn)
  3. Firecrawl credits used and balance with a forecast to 8 Dec; AI US$ used
  4. recipes qualified / active-for-capture / failed, by provider
  5. holds by typed reason
  6. the decision list (calendar approvals, recipe activation for admission, exposure beyond 200, edition status, containers, purge list with size)
  7. storage added and marked
  8. cron, locks, G3 checksums
- Then daily packs until 8 Dec.
- End every report with HANDOVER and Next Actions.

## 10. Control, monitoring and whole-catalogue coverage (Platform Admin, 3 Dec 00:24; overrides any narrower scope above)

**10.1 Scope is every provider with international courses, not the first ~100 universities.**

From the live read (3 Dec 00:00), courses missing an international fee by provider group:

| Group | Providers | Courses without a fee |
|---|---|---|
| AU universities | 45 | 5,839 |
| CA | 50 | 3,122 |
| AU HE institutes | 123 | 1,266 |
| AU TAFE / university colleges | 24 | 719 |
| NZ | 69 | 722 |
| **AU private VET** | **898** | **7,956** |
| AU schools | 296 | 823 |
| Other | about 107 | about 500 |
| **Total** | **about 1,600** | **about 21,000** |

The build must reach every one of these providers by 8 Dec, or show a forecast of when it will.

**10.2 No circling: one provider work ledger with terminal outcomes.**
- **One row per provider per cycle** (in the existing completeness ledger or adapter records, not a new queue). State flow:

  `queued → recipe → docs captured → courses captured → extracted → done`, or `held`.

  `held` carries a typed reason, owner and next-eligible trigger.
- **Terminal reasons, never retried until their trigger fires:**

  | Reason | Trigger to retry |
  |---|---|
  | no international fees published | new edition season or page change |
  | single-audience site, done | page change |
  | recipe failed twice | needs a manual recipe in the adapter screen (Layer 4 adapter item) |
  | identity failed | Layer 4 |
  | source blocked | 30-day probe |
  | tier or source policy | a decision |
  | budget refused | next Melbourne day |

- **Fair rotation:**
  - pick by group priority, then **least recently processed**
  - a provider that is done or held is **not picked again in the same cycle** without a trigger (page change via monitor or hash, new fee or calendar edition, on-demand request, reader or rule version change)
  - at most 2 discovery attempts per provider per cycle
- **No-yield breaker:** a provider captured with zero admitted values is classified (no published data / recipe fault / identity fault) and parked with its reason. It is not recaptured.
- **Long-tail templates:**
  - "single-audience international site" (most private VET and colleges): no switch; proof = the page states CRICOS/international
  - "fees in a price list or PDF only": Batch B only
  - "no per-course pages": provider-level documents only; courses mapped by CRICOS or title only with proof
- **Progress counts providers reached and courses covered, never attempts.** The dashboard shows:
  - providers untouched / in progress / done / held, by group
  - rotation position
  - the forecast date to reach 0 untouched

**10.3 Control and monitoring through the UI, using existing screens only (no new screen or route; data-driven so it appears without a UI build).**

| Need | Where it appears | How |
|---|---|---|
| Start, pause, resume each new process (capture-submit, capture-collect, recipe discovery, the calendar re-read lane, the fee-schedule wave) | **Scheduled jobs › Automations** and **Task manager** (running now + last 15 min) | Register every process in the field execution registry or as a task type with an on/off switch and limits, so it shows up and is controllable like every other lane |
| Stage funnel per process (queued, leased, captured, extracted, admitted, held, failed; oldest waiting; last productive run) | **Layer 2/3 › Operations › Lane funnels** | Lane registry rows feed the funnel automatically |
| Stalls and out-of-credit alerts | **Platform health › Work queues** (queue-watch, every 15 min) and DR-19 alerts | Add the new lanes to queue-watch's contract |
| Coverage covered / left / % for fees and intakes (fixed denominators), net new, corrections, consumer verified | **Data Delivery** (top of Layer 2/3 › Operations) | Add the provider-ledger progress and capture yield as data-stream rows in the existing read model |
| Firecrawl credits used / left and forecast to 8 Dec; AI US$ vs the US$30 ceiling | **Firecrawl work** and **Models & Services › usage** | Existing reads, plus the D1/D2 expiry shown |
| Per provider: recipe status (proposed / qualified / active-capture / active / suspended), last capture, held reason, next trigger | **Layer 2/3 › Universities** (adapter detail) | A read-only panel tonight from the recipe data; editing and the "Re-capture university" button after mock-up acceptance |
| Per course: evidence crops, proof, before/after values, held reasons | **Course detail** evidence / field provenance | Existing evidence inspector reads the new capture rows |
| Purge candidates (mark-only list with size) | **Housekeeping / Retention** screen | The existing retention queue view |

Rules:
- **Tonight:** back end, registry rows and read models only. Every new process is visible and pausable from the existing Automations and Task manager on day one.
- **UI additions** (recipe editing, re-capture buttons, any new panel layout) follow the mandatory mock-up rule and go in the morning pack as mock-ups for acceptance.
- **Platform guide:** update the relevant sections (Automations, Lane funnels, Data Delivery, Universities) so operators can run and monitor the process without Claude.
- **Acceptance (added):** with Claude stopped, a Platform Admin can see, pause and resume every new process from the Admin UI, and can see providers untouched / done / held and coverage moving. No process needs SQL or chat to be controlled.

## 11. Alignment with v7.1 + GDAM (must hold throughout)

| v7.1 / GDAM control | How this build uses it | Action |
|---|---|---|
| **Queue admission: completeness ledger + Governor (capability + country tokens, P0–P3)** | Fee scope v2 and intake keys live in `pipeline.entity_completeness`. Provider rotation (§10) runs through the s1533 **controller cohorts and token buckets** (one cohort per provider cycle = v7.1 finite onboarding with handover to steady-state deltas). No separate rotation queue. | **Stage 0:** merge Admin #1519 (V7.1-GDAM-INTEGRATION-DESIGN v1.1 + Master Delta v1.2), fixing V7.1 §6 (s1533 is live, not "proposed"). Live code already cites the Master Delta design doc. |
| **Capability certificates** (all OFF in s1533) | Fees and intakes lanes for AU/NZ/CA need capability ON to be admitted by the Governor | **D6** below |
| **Plan occupancy: Autonomous Planner / existing dispatchers, no second scheduler** | capture-submit and capture-collect are lanes on the existing coverage-lane dispatcher; calendar re-read is a lane; no cron | Aligned |
| **Physical slots: `work_resource_claims`, generation fence, strict expiry** | Each Firecrawl batch holds a physical slot (`UNKNOWN_RUNNING` while the vendor job runs); writers hold canonical-field claims (s1538 fence); stale claims cannot write | Aligned; a batch's state shows in Task manager |
| **Paid reservations: `actual + reserved + proposed ≤ cap`; an uncertain charge stays reserved** | Every batch opens an on-demand reservation and settles from Firecrawl's reported credits; D1 lifts the cap value, not the reservation or logging | Aligned |
| **No DB transaction across an external call; late answers kept** | Narrowed park/refire (v7.1 review §5): claim released at submit, new claim on landing, stored answer replayed, UNKNOWN never blindly resubmitted, collected before the 24 h expiry | Aligned |
| **GDAM: Verify, Commit, Publish (producer authority, fence, capability, field locks rechecked at the writer)** | Capture-derived values enter as a **platform producer** through the GDAM path, so they appear in **Data Delivery › GovernedIntake** by domain (received → validated → admitted by the domain writer → published). Each domain's own writer commits; locks and capability are rechecked at commit; independent unlocked fields still commit | **Register the capture reader as a GDAM platform producer** (no external credentials); add the fees and intakes domains to the GDAM status read |
| **Three separate outcomes: canonical, publication (inactive), consumer delivery** | Coverage reported canonical / consumer-verified separately; publication stays inactive | Aligned |
| **Qualification never auto-activates** | **Exception D3:** recipes auto-activate for *capture only*; admission use needs Platform Admin activation | Recorded exception |
| **Runtime acceptance (C01–C25)** | The cases relevant to fees and intakes (fence, stale claim, reservation, idempotent settle, cross-lane, lock hold) must pass as integrated tests before D6 turns a lane's capability on | Add to acceptance |

**D6 (Platform Admin, 3 Dec, overnight go):** turn capability ON per country × lane (fees, intakes; AU, then NZ, then CA) **only after** that lane's integrated C-case subset passes and its first governed Run now returns PASS. Token buckets are sized to the D1/D2 window. Any lane failing acceptance stays OFF and is listed in the morning pack.

## 12. Manual locks (Platform Admin asked, 3 Dec 00:26, to remove locks where they block correct values)

Live read (3 Dec 00:30): 7,589 locks. Only **17 touch fees or intakes** (course `tuition` 2, `intakes` 15). The rest are course links (`course_url` / `official_url` 3,016 + 420 removals), provider websites 366, lifecycle status 160, campus city 65 and other small groups.

Locks are therefore **not** what is holding back fee and intake coverage. Rules:
- **No blanket removal and no automatic unlock.**
- **Lock conflicts surface for one-click decisions.** Where a proven capture (identity + audience + year) **differs** from a locked fee or intake value, raise a Layer 4 "locked value differs from evidence" item with both values, the evidence crop and the proof.
  - These go to the existing **Layer 4 › Locked bulk** screen, where the Platform Admin can approve "unlock and admit" per item or per provider in one action. Audited; the lock count falls only by those approvals.
  - Where the capture **matches** the locked value: no action (the lock stays and the value is confirmed).
- **Locked course links:** these are the hand-verified pages capture uses. If a locked link fails the identity gate (page CRICOS ≠ course) or opens a different audience with no recipe, raise "locked link fails identity" in Layer 4 for review. Never replace a locked link automatically.
- The §2 lock guardrail becomes: no lock is reduced except by Platform Admin approvals in Locked bulk.

---

**HANDOVER**
- **Calling chat:** Platform Admin (Mandeep), SS-Pilot
- **Responding chat:** SS-Pilot (claude.ai project chat)
- **Actual agent/model/effort:** Claude / Opus 5.5 / not exposed
- **Next destination:** S1-Build
- **Receiving agent:** Claude Code (S1-Build)
- **Recommended model/effort:** current approved configuration / High
- **Required action:** execute §6 in OVERNIGHT MODE across every provider with international courses (§10: fair rotation, terminal outcomes, no circling), every process controllable and monitored from the existing Admin UI; Stage 0; Tracks W and C in parallel; capture as soon as C is live; admit as soon as W is live; hold vs stop per §7; morning pack by 08:00 AEDT
- **Return response to:** SS-Pilot / SS-Programme-Control
- **Finished:** 03 Dec 2026, 00:30 AEDT

**Next Actions**
- Check my M3 Chats document for the latest instructions, execute them, record outcomes and continue eligible work.
- Post the Stage 0 baseline (including the Firecrawl balance and the cron count) as soon as it is done.
- Post the first verdict for each stream (fee schedules, intakes, capture) as each one goes live.
