# Step 1 v3 — Missing intakes: evidence-location queue, absence classifier and 15-provider vertical slice

| | |
|---|---|
| **Executor** | `S1-Build` (single engineering channel, PC-20261201-SINGLE-ENGINEERING-CHANNEL): migrations, worker, release |
| **Domain owner** | `S1-RM-Design` (exact intake dates and application deadlines, master plan §3a) |
| **Date** | 2 Dec 2026, 13:50 AEDT |
| **Authority** | Platform Admin, 2 Dec 2026 13:32 AEDT: accept all 11 v2 defects and recommendations; Full-Go / NO-CI-CHURN; repo-first through a Pilot PR; 7,588 manual locks untouched; US$10 a day AI ceiling |
| **Supersedes** | Step 1 v1 (calendar-read queue) and v2 (evidence-location queue). Reviews: `2026-12-02-step1-v1-review.md`, `2026-12-02-step1-v2-review.md` |
| **Baseline** | Live, read-only SQL on `fxcwkweaxjtknorudmwp`, 2 Dec 2026 between 13:35 and 13:50 AEDT. Recompute every figure in §8 before the PR opens |

## 0. In plain language

About 11,500 courses have no intake because their own course page does not say when they start. Reading more university calendars will not fix that: a calendar gives term dates, not which terms a course runs in. Most providers publish that elsewhere, for example on an international "apply" page, an admissions page, a handbook or an admission centre listing.

v3 builds a small, governed work queue that records **where** each provider publishes its course start pattern. It then proves the idea end to end on 15 large providers: find the page, propose a provider-wide rule with its quote, have the Platform Admin approve it, and admit real intakes that show in the Admin UI and the consumer APIs. Nothing is guessed and no existing decision is rewritten.

## 1. Mission and acceptance

1. **Build** (one Pilot PR, one migration, worker changes in the same PR): the queue, the classifier, the summary read for the Admin UI, lease reclamation, live priority and the evidence-triggered release (§5, §6).
2. **Prove** on the 15-provider pilot (§7): an evidence-location probe per provider, then one extractor (a provider-wide offering rule read by the provider-policy reader) through the normal admission gates.
3. **Acceptance (release rule, 4 Nov 2026):** within 5 to 10 minutes of deployment, a governed Run now on the pilot returns PASS, FAIL or BLOCKED from real data (§7.6). BLOCKED is correct only when the result waits on the Platform Admin's decision on a proposed rule.

## 2. Hard constraints

| Constraint | Rule |
|---|---|
| Repo-first | DDL, seed and settings only through a Pilot PR applied by merged-main CI. No `apply_migration`. S1-Build claims the spec number in the master plan table and a migration version strictly above the live head, `main` and open PR claims (Pilot `main` head at writing: `20261211006000`; recheck) |
| Pre-flight and rehearsal | `node scripts/ci/migration-preflight.mjs --base origin/main` passes locally; rolled-back rehearsal on the live head; then the `live-dry-run` label (s980) |
| No CI churn | Targeted shards and the migration/RPC checks green locally before the first push; poll fail-fast; one push fixes every root cause (PC-20261201-NO-CI-CHURN) |
| Manual locks | 7,588 live on 2 Dec (15 of them `course/intakes`). Never read past or changed: every course write goes through the existing manual-fact guard; a locked course is skipped with the reason "intakes locked by hand" |
| Spend | Platform AI ceiling US$10 a day (live setting, D8). Paid Firecrawl only for Firecrawl tier 0 and 1 providers (`security.fc_provider_tier_v1`), inside the US$5 a day Tier 2 micro-budget (charter, 23 Nov); every paid call through `public.svc_fc_spend`. Pilot budget: at most US$1.00 AI and 60 Firecrawl credits. Anything beyond is `HELD:BUDGET_GATE` |
| Models | Only a pinned, qualified model through an existing Models & Services service. No new model. If no qualified service fits the classification step, the probe runs deterministic-only |
| Frozen and capped | G3 surface (75 functions / 48 relations) untouched; active cron jobs stay at or below 140 (prefer an existing dispatcher, §6.4) |
| Decision log | `pipeline.course_intake_dates` is append-only history: read, never rewritten. No bulk reset of `pipeline.field_enrich_items` |
| Live on merge | Active on deploy (Immediate Live Activation mandate, 21 Nov). No shadow-only mode, no off-by-default flag |
| Intake Rule B | A day is never inferred from a month. Dates come only from the provider's calendar through the existing calendar rules (charter item 4) |
| Admin UI | Delivered-slice annotated mockup (desktop and 412 px) saved in Drive M3 with NEW / KEEP / RETIRE / DUPLICATE marks (Platform Admin, 1 Dec); version pill and release notes per the release rules |

## 3. Verified baseline (2 Dec 2026)

| Fact | Value |
|---|---|
| Courses whose intakes skip says "the page does not state it" (any row) | 11,544 courses / 1,049 providers (14,390 rows over 210 jobs) |
| Of those, course already has an active intake | 271 |
| Of those, course has a `filled` intakes row | 167 (the other 570 non-skip rows are `failed` and stay in scope) |
| Excluded (either) | 286 |
| Calendar read rows per provider | up to 10; 45 providers have mixed states; 24 have `dated_by_parser` |
| Firecrawl tier (`security.fc_provider_tier_v1`, md5 `2d71dcbd…`) | 0 = onboarding pilot cohort; 1 = AU with at least `scholarship_tier_courses` (30) courses; 2 = not AU; 3 = other AU |
| Manual locks | 7,588 |
| Undated active intakes | 26,771 of 32,596 (82%): separate brief, `2026-12-02-undated-intakes-scope.md` |
| The 2,566 "names no study period of the calendar" courses | All already have an undated active intake; only 93 are in the 11,544. Not an absence class |

## 4. What changed from v2

| # | v2 defect | v3 fix |
|---|---|---|
| 1 | FK to `catalogue.providers(provider_id)` | `REFERENCES catalogue.providers(id)` |
| 2 | `now()` in the partial index | `(priority DESC, next_eligible_at, provider_id) WHERE state = 'queued'` |
| 3 | `<policy_blocks_this_provider>` placeholder | Policy blocks applied in seeding (`state = 'blocked'`, §6.2) and spend policy at claim time (§5.6) |
| 4 | Wrong columns in the view | `courses.id`, `course_intakes.status = 'active'`, `field_enrich_items.reason` |
| 5 | View on `course_intake_dates` | View on `pipeline.field_enrich_items`, `DISTINCT ON (course_id)` |
| 6 | `SELECT state INTO` on a multi-row table | `bool_or` / `bool_and` over every calendar row of the provider |
| 7 | `dated_by_parser` unhandled | Counts as read |
| 8 | `no_dates` mapped to data elsewhere | `no_dates` only → `true_absence` |
| 9 | Sibling test removed | Sibling active-intake test restored first, so v1's figures reconcile |
| 10 | `extraction_refinement` never returned | Returned for "names no start month" |
| 11 | `search_path` and volatility | `STABLE`, `SET search_path = ''`, fully qualified names |
| — | 2,566 calendar-cannot-answer branch | Removed: it is the undated problem |
| — | Seeding outside the migration | Seeded in the migration, idempotent |
| — | Stale stored priority | Live tier at claim; hint refreshed each tick (§5.6, §6.4) |
| — | No Admin UI read path | `security.intakes_absence_summary_v1()` plus a governed public read (§5.5) |
| — | Expired leases never reclaimed | Reaper with an attempts cap (§5.7) |
| — | No producer or consumer | Probe and extractor, pilot acceptance (§7) |

## 5. Schema and functions (one migration, in this order)

The SQL in §5 was compiled twice (idempotent) and exercised on a PostgreSQL 16 stub schema on 2 Dec 2026: class results, the summary, claim, lease expiry with back-off, the attempts cap, fencing, the revoked grants and the view's `security_invoker` option. S1-Build re-runs it in the rolled-back rehearsal against the live head (PostgreSQL 17). The tick (§6.4), the public summary read and the apply step (§7.4) are specified, not written, because they depend on the existing role-check and admission functions S1-Build names in the PR.

### 5.1 Queue

```sql
CREATE TABLE IF NOT EXISTS pipeline.provider_intake_evidence_queue (
  provider_id        uuid PRIMARY KEY REFERENCES catalogue.providers(id),
  evidence_location  text NOT NULL DEFAULT 'unknown'
    CHECK (evidence_location IN ('unknown','provider_calendar','apply_tab','admissions_page',
                                 'handbook','admission_centre','provider_direct','true_terminal')),
  priority           int  NOT NULL DEFAULT 0,      -- ordering hint, refreshed by the tick (§6.4)
  state              text NOT NULL DEFAULT 'queued'
    CHECK (state IN ('queued','leased','done','blocked','terminal')),
  attempts           int  NOT NULL DEFAULT 0,
  leased_until       timestamptz,
  fencing_generation int  NOT NULL DEFAULT 0,
  next_eligible_at   timestamptz,
  outcome            text,
  artefact_ref       text,                         -- evidence id or stored URL of the located page
  created_at         timestamptz NOT NULL DEFAULT now(),
  updated_at         timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS pieq_claim_idx
  ON pipeline.provider_intake_evidence_queue (priority DESC, next_eligible_at, provider_id)
  WHERE state = 'queued';

CREATE INDEX IF NOT EXISTS pieq_lease_idx
  ON pipeline.provider_intake_evidence_queue (leased_until)
  WHERE state = 'leased';
```

### 5.2 Evidence events

```sql
CREATE TABLE IF NOT EXISTS pipeline.intake_evidence_events (
  event_id      bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  provider_id   uuid NOT NULL REFERENCES catalogue.providers(id),
  evidence_kind text NOT NULL
    CHECK (evidence_kind IN ('calendar_extraction','blanket_rule','admission_centre_record','apply_tab_parse')),
  artefact_ref  text,
  proposal_id   uuid,                              -- provider_policy_proposals.id when the event is a rule
  created_at    timestamptz NOT NULL DEFAULT now(),
  processed_at  timestamptz
);

CREATE INDEX IF NOT EXISTS iee_provider_idx
  ON pipeline.intake_evidence_events (provider_id, created_at DESC);
CREATE INDEX IF NOT EXISTS iee_unprocessed_idx
  ON pipeline.intake_evidence_events (created_at) WHERE processed_at IS NULL;
```

### 5.3 Absence classifier

```sql
CREATE OR REPLACE FUNCTION security.absence_class_v1(p_provider_id uuid, p_field text, p_reason text)
RETURNS text LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_cal text;
BEGIN
  IF p_field IS DISTINCT FROM 'intakes' OR p_reason IS NULL THEN RETURN 'unclassified'; END IF;
  IF p_reason ILIKE '%names no start month%' THEN RETURN 'extraction_refinement'; END IF;
  IF p_reason ILIKE '%no allowed source%'     THEN RETURN 'source_policy_narrow';  END IF;
  IF p_reason NOT ILIKE '%does not state it%' THEN RETURN 'unclassified';          END IF;

  -- a sibling course already has an active intake: the provider publishes intakes somewhere
  IF EXISTS (SELECT 1 FROM catalogue.courses c
             JOIN catalogue.course_intakes ci ON ci.course_id = c.id AND ci.status = 'active'
             WHERE c.provider_id = p_provider_id) THEN
    RETURN 'provider_data_elsewhere';
  END IF;

  -- every calendar row of the provider, not one arbitrary row
  SELECT CASE WHEN bool_or(r.state IN ('dated_by_parser','read_by_ai')) THEN 'read'
              WHEN bool_or(r.state IN ('sent_to_ai','waiting'))         THEN 'in_flight'
              WHEN bool_and(r.state = 'no_dates')                       THEN 'no_dates' END
    INTO v_cal
  FROM pipeline.calendar_reread_state r
  WHERE r.provider_id = p_provider_id;

  IF v_cal IS NULL OR v_cal = 'in_flight' THEN RETURN 'provider_source_unread'; END IF;
  RETURN 'true_absence';   -- read (no_dates, or read with no sibling intake): nothing to locate yet
END $$;

REVOKE EXECUTE ON FUNCTION security.absence_class_v1(uuid, text, text) FROM PUBLIC, anon, authenticated;
```

Calendar reads still in progress (`sent_to_ai`, `waiting`) count as unread. With today's data the order of the checks gives v1's figures exactly (§8, G2 to G4).

### 5.4 Reporting view

```sql
CREATE OR REPLACE VIEW pipeline.intakes_absence_classes WITH (security_invoker = true) AS
SELECT DISTINCT ON (e.course_id)
       e.course_id, e.provider_id, e.reason, e.updated_at,
       security.absence_class_v1(e.provider_id, 'intakes', e.reason) AS absence_class
FROM pipeline.field_enrich_items e
WHERE e.field = 'intakes' AND e.state = 'skipped' AND e.course_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM catalogue.course_intakes ci
                  WHERE ci.course_id = e.course_id AND ci.status = 'active')
  AND NOT EXISTS (SELECT 1 FROM pipeline.field_enrich_items x
                  WHERE x.course_id = e.course_id AND x.field = 'intakes' AND x.state = 'filled')
ORDER BY e.course_id, e.updated_at DESC;
```

The view classifies each course by its **latest** skip, whatever the reason, so it covers every intakes skip (about 21,000 courses). Its three absence classes are smaller than the queue figures, which count any "does not state it" row (§8, G6 and G7). Both are recorded; the difference is expected and is not forced.

### 5.5 Admin UI read

```sql
CREATE OR REPLACE FUNCTION security.intakes_absence_summary_v1()
RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path = '' AS $$
  SELECT jsonb_build_object(
    'classes', (SELECT coalesce(jsonb_object_agg(x.absence_class,
                         jsonb_build_object('courses', x.courses, 'providers', x.providers)), '{}'::jsonb)
                FROM (SELECT a.absence_class, count(*) AS courses, count(DISTINCT a.provider_id) AS providers
                      FROM pipeline.intakes_absence_classes a GROUP BY 1) x),
    'queue',   (SELECT coalesce(jsonb_agg(jsonb_build_object('state', q.state, 'evidence_location', q.evidence_location,
                         'outcome', q.outcome, 'providers', q.n) ORDER BY q.state, q.evidence_location), '[]'::jsonb)
                FROM (SELECT state, evidence_location, outcome, count(*) AS n
                      FROM pipeline.provider_intake_evidence_queue GROUP BY 1, 2, 3) q),
    'events_24h', (SELECT count(*) FROM pipeline.intake_evidence_events
                   WHERE created_at > now() - interval '24 hours'),
    'unprocessed_events', (SELECT count(*) FROM pipeline.intake_evidence_events WHERE processed_at IS NULL),
    'computed_at', now());
$$;
REVOKE EXECUTE ON FUNCTION security.intakes_absence_summary_v1() FROM PUBLIC, anon, authenticated;
```

Running as its owner, the summary may read the invoker view and call the revoked classifier. Add `public.admin_intakes_absence_summary_v1()` with the same role check, grants and audit as `public.admin_intake_rule_b_read_v1()` (read access for Curator, rank 3, and above), returning the summary. No screen calls the `security` function directly.

### 5.6 Claim with live priority and spend policy

```sql
CREATE OR REPLACE FUNCTION security.intake_evidence_claim_v1(p_lease_seconds int DEFAULT NULL)
RETURNS TABLE (o_provider_id uuid, o_fencing int, o_tier int, o_paid_allowed boolean)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE
  v_lease int := coalesce(p_lease_seconds,
                          security.pipeline_num_v1('intake_evidence.lease_seconds', 600)::int);
BEGIN
  PERFORM security.intake_evidence_reap_v1();
  RETURN QUERY
  WITH pick AS (
    SELECT x.provider_id
    FROM pipeline.provider_intake_evidence_queue x
    WHERE x.state = 'queued' AND (x.next_eligible_at IS NULL OR x.next_eligible_at <= now())
    ORDER BY x.priority DESC, x.next_eligible_at, x.provider_id
    FOR UPDATE SKIP LOCKED
    LIMIT 1
  ), u AS (
    UPDATE pipeline.provider_intake_evidence_queue q
       SET state = 'leased',
           leased_until = now() + make_interval(secs => v_lease),
           fencing_generation = q.fencing_generation + 1,
           attempts = q.attempts + 1,
           updated_at = now()
      FROM pick
     WHERE q.provider_id = pick.provider_id
    RETURNING q.provider_id, q.fencing_generation
  )
  SELECT u.provider_id, u.fencing_generation, t.tier, t.tier IN (0, 1)
  FROM u CROSS JOIN LATERAL (SELECT security.fc_provider_tier_v1(u.provider_id) AS tier) t;
END $$;
REVOKE EXECUTE ON FUNCTION security.intake_evidence_claim_v1(int) FROM PUBLIC, anon, authenticated;
```

- **Live priority.** The tick (§6.4) refreshes `priority` for every queued row from the live tier and the live eligible-course count just before claims run: `priority = (3 - least(tier, 3)) * 100000 + eligible_courses`. The claim then re-reads the tier of the claimed provider to decide spend, so a tier change between ticks never leads to a paid call for a provider that is no longer allowed one. If S1-Build has a live read of the Boost country tier (`boost.matrix`), it becomes the second key of the hint; it is never stored on courses.
- **Spend policy.** `o_paid_allowed = false` (tier 2 or 3) means $0 only: stored artefacts and the plain-HTTP Tier 1 fetch. If the probe needs a paid call for such a provider, it ends the lease with `state = 'blocked'`, `outcome = 'HELD:BUDGET_GATE'`.
- **Lease length** is a setting (`intake_evidence.lease_seconds`, default 600, because the probe can include a Firecrawl search and scrape). The worker heartbeats at a third of the lease by extending `leased_until` under the same fencing guard.

### 5.7 Reaper (expired leases)

```sql
CREATE OR REPLACE FUNCTION security.intake_evidence_reap_v1()
RETURNS int LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE
  v_cap int := security.pipeline_num_v1('intake_evidence.max_attempts', 3)::int;
  v_n   int;
BEGIN
  UPDATE pipeline.provider_intake_evidence_queue q
     SET state            = CASE WHEN q.attempts >= v_cap THEN 'blocked' ELSE 'queued' END,
         outcome          = CASE WHEN q.attempts >= v_cap THEN 'attempts_exhausted' ELSE q.outcome END,
         next_eligible_at = CASE WHEN q.attempts >= v_cap THEN NULL
                                 ELSE now() + make_interval(mins => 15 * q.attempts) END,
         leased_until       = NULL,
         fencing_generation = q.fencing_generation + 1,   -- the stale holder can no longer complete
         updated_at         = now()
   WHERE q.state = 'leased' AND q.leased_until < now();
  GET DIAGNOSTICS v_n = ROW_COUNT;
  RETURN v_n;
END $$;
REVOKE EXECUTE ON FUNCTION security.intake_evidence_reap_v1() FROM PUBLIC, anon, authenticated;
```

### 5.8 Fenced completion

The worker's result write, the queue transition and the event row happen in one transaction guarded by `WHERE provider_id = $1 AND fencing_generation = $2 AND state = 'leased'`. Zero rows updated means the lease was lost: the result is discarded and nothing else is written.

## 6. Seeding, release and scheduling

### 6.1 Seed (inside the migration, idempotent)

`INSERT ... ON CONFLICT (provider_id) DO NOTHING` from the reason-filtered set: courses with a "does not state it" skip, excluding the 286 courses that already have an active intake or a `filled` row, classed `provider_data_elsewhere` or `provider_source_unread`. One row per provider. `true_absence` providers (67) are not seeded.

### 6.2 Policy blocks at seed time

| Rule (source) | Seeded as | Providers / courses on 2 Dec |
|---|---|---|
| AU provider with 1 to 4 courses: CRICOS-only, no adapter, no credits (Platform Admin, 19 Oct) | `state = 'blocked'`, `outcome = 'source_policy_narrow'` | 189 / 415 |
| Unpublished or archived provider (22 Oct) | `blocked`, `outcome = 'provider_unpublished'` | 0 today |
| Everyone else | `queued`; `evidence_location = 'provider_calendar'` where a calendar read succeeded (`dated_by_parser` or `read_by_ai`), else `unknown` | 785 / 9,911 |

### 6.3 Evidence-triggered release (no blanket reset)

A course becomes eligible again only when a new artefact lands for its provider. The releaser takes unprocessed `pipeline.intake_evidence_events`:

- **`blanket_rule` with an approved proposal:** calls the extractor apply step (§7.4) for that proposal, then marks the queue row `done` with `outcome = 'rule_applied'`.
- **`calendar_extraction`:** hands the provider to the existing calendar planner path (no change to its rules).
- **`apply_tab_parse` or `admission_centre_record`:** records the location; course-level application waits for its own extractor (out of scope for v3, §10).

Each event is processed once (`processed_at` set in the same transaction). The decision log is appended to, never rewritten.

### 6.4 Tick and scheduling

`security.intake_evidence_tick_v1()` takes `pg_try_advisory_xact_lock(hashtext('intake_evidence_tick'))` and returns at once if another tick holds it. It runs in order: refresh priority hints (and mark rows `done` with `outcome = 'no_eligible_courses'` where every course has since been filled), reap, release events. Run it from an existing dispatcher, the way the coverage lanes are run (S1-Build's choice). Add a new cron job only if no dispatcher fits, and keep within 140. The probe runs as a new `coverage-sweep` worker mode (`intake_evidence_probe`) submitted through `pipeline.svc_pilot_submit_nonce('coverage-sweep', …)` like the scholarship modes, registered in Task manager with its controls (standing rule, 11 Oct).

## 7. Vertical slice: 15-provider pilot

### 7.1 Cohort (all Firecrawl tier 0, all `provider_data_elsewhere` with the calendar already read)

| # | Provider | Provider id | Eligible courses | Courses | With an intake | Calendar | Rule B |
|---|---|---|---:|---:|---:|---|---|
| 1 | Australian National University | `e47a940d-186f-4a17-bb22-2b794b73248c` | 339 | 426 | 38 | read_by_ai | held |
| 2 | The University of Sydney | `68022bdf-43e8-44b3-ac14-e9eed9f71e83` | 258 | 655 | 94 | read_by_ai, sent_to_ai | held |
| 3 | Macquarie University | `188103a5-1aba-4f99-bd3e-0416659086d3` | 198 | 462 | 93 | read_by_ai | held |
| 4 | The University of Melbourne | `de6d32b0-f91b-4dd0-a3da-a542f1aba5f2` | 186 | 442 | 184 | no_dates, read_by_ai | held |
| 5 | Flinders University | `0a42da16-8df1-4439-a929-4dfdd04b6d83` | 155 | 483 | 253 | read_by_ai | held |
| 6 | University of Technology Sydney | `9d22a19e-c3f7-4012-b738-17bc0b481e7f` | 115 | 530 | 304 | dated_by_parser, sent_to_ai | held |
| 7 | TAFE NSW | `430a7fd4-6c32-41d8-b756-0ebbd16b2c0c` | 97 | 109 | 9 | read_by_ai | held |
| 8 | James Cook University | `fe6af182-f5ca-4a3c-bfb4-b0773ff1b113` | 95 | 129 | 28 | read_by_ai | held |
| 9 | Victoria University | `bac82321-ded7-4e10-a71d-b18f3ae4d1c7` | 92 | 280 | 120 | read_by_ai, sent_to_ai | held |
| 10 | Western Sydney University | `1719c3ba-1ddf-483e-935e-c750124ba99c` | 88 | 334 | 192 | read_by_ai | held |
| 11 | Monash University | `543b87b8-f0dd-4bc7-80d6-76252cfaabec` | 80 | 584 | 332 | no_dates, sent_to_ai | listed |
| 12 | The University of Newcastle | `1822b40a-8b13-44dc-8c37-106ae31bb447` | 64 | 457 | 196 | dated_by_parser, read_by_ai, sent_to_ai | held |
| 13 | Curtin University | `982fb12f-41ed-4358-9d1b-d7422b3089dd` | 61 | 373 | 249 | read_by_ai | held |
| 14 | UNSW Sydney | `22657140-1cb0-4fa7-91df-90518ea8b35b` | 56 | 670 | 467 | no_dates, read_by_ai | held |
| 15 | Federation University Australia | `9cc8ef21-52ec-4c18-849a-598ba1072459` | 53 | 195 | 110 | dated_by_parser, read_by_ai | listed |
| | **Total** | | **1,937** | | | | |

Every pilot provider already has an approved `intake_calendar` policy, so dates can follow through the existing calendar rules once a course has a named period.

### 7.2 Probe (one run per provider, inside the pilot budget)

| Stage | Cost | What it does |
|---|---|---|
| A. Stored evidence | $0 | Search the provider's stored artefacts (course page copies, calendar sources, provider-policy sources) with deterministic offering patterns: start-date or intake tables; "commence(s) in Semester 1 and/or Semester 2"; "February and July intakes"; "mid-year entry available"; international-student start statements |
| B. Own-site search | Paid, tier 0 and 1 only | One Firecrawl search restricted to the provider's registered website host ("international students start dates", "intakes", "key dates"), at most 3 results; scrape at most 2 pages; every page stored as evidence (evidence-first) |
| C. Classification | AI only through a pinned, qualified Models & Services service | Classify the location and extract quoted offering statements. With no qualified service, deterministic extraction only |

Result per provider: `evidence_location`, `artefact_ref`, an `intake_evidence_events` row and, where a provider-wide statement is found, a proposal (§7.3). A provider where nothing is found ends `done` with `outcome = 'location_not_found'` and a scheduled revisit; it is never marked absent from one search.

### 7.3 Extractor: provider-wide offering rule (provider-policy reader)

- New proposal kind `intake_offering` in the existing `pipeline.provider_policy_proposals`, parsed in `supabase/functions/coverage-sweep/policy.ts` beside `englishPolicy` and `calendarStarts`, recorded with `public.svc_provider_policy_record`.
- Each proposal must carry: the quote from the provider's own site, its URL and evidence id, the periods named (for example `Semester 1`, `Semester 2`), and an explicit scope (study levels, audience international or all, campus where stated). Statements without an explicit scope are not proposed.
- The Platform Admin decides through the existing `public.admin_provider_policy_decide` on the Provider policies screen. The screen gains the new kind (Admin UI change: mockup and help text per §2). One policy per provider, recorded like the English policies (Decision 262).

### 7.4 Apply step (normal admission gates)

On approval, `security.intake_offering_apply_v1(p_proposal uuid)`:

1. Selects the provider's active courses that are in the proposal's scope, have no active intake, and are not locked; research degrees and the `intake_dates.nearest_start_hold_levels` levels are excluded.
2. Writes one intake per named period through the existing intakes admission path (the path the calendar planner uses; S1-Build names it in the PR), with the label as quoted, so the existing calendar-v3 named-period rule dates it from the approved calendar. No date is set from a month.
3. A course whose own page states something different (for example "Semester 1 only") keeps its course-level statement (`course_level_exception`).
4. Logs a decision row per course (`rule = 'provider-offering-v1'`, `proposal_id`, evidence id) and sends a 5% random audit sample to Layer 4, as AER machine admission does.
5. Is reversible as a set: every intake written carries the proposal id, so the Platform Admin can withdraw a rule's intakes together.

### 7.5 Admin UI

In Layer 2/3 › Operations, the existing Intake recovery section (ProcessResults) gains a "Missing intakes by reason" card read from `public.admin_intakes_absence_summary_v1()`: classes with courses and providers, the queue by state and evidence location, events in the last 24 hours, and the pilot's progress. The Provider policies screen gains the `intake_offering` kind. Both follow the dynamic-lookup and phone-width rules; the delivered-slice mockup goes to Drive M3.

### 7.6 Acceptance (within 5 to 10 minutes of deployment)

| Check | PASS when |
|---|---|
| Probe | All 15 pilot rows leave `queued`; each has an `evidence_location` and an outcome |
| Spend | Pilot spend at most US$1.00 AI and 60 Firecrawl credits; the day's AI stays under US$10 |
| Proposals | At least one `intake_offering` proposal with quote, URL, evidence and scope |
| Admission | After the Platform Admin's decision, intakes are admitted for at least one pilot provider; every write has a decision row; locked courses untouched |
| Read-back | The admitted intakes appear in the Admin UI card, the course detail and the Website and Zoho v3 read-back |
| Safety | Manual locks still 7,588; G3 75/48 unchanged; active cron at or below 140 |

**BLOCKED** when the only open item is the Platform Admin's decision on a proposal. **FAIL** reopens the feature issue and does not authorise another release by itself.

## 8. Reconciliation gates (read-only dry run; print every number)

| Gate | Measure | Before exclusion | After exclusion |
|---|---|---|---|
| G1 | Target courses ("does not state it", any row) | 11,544 / 1,049 providers | 11,258 |
| G2 | `provider_data_elsewhere` | 6,422 / 304 | 6,150 / 297 |
| G3 | `provider_source_unread` | 4,190 / 678 | 4,176 / 677 |
| G4 | `true_absence` | 932 / 67 | 932 / 67 |
| G5 | Exclusions | own active intake 271; own `filled` row 167; either 286 (overlap 152) | 0 in the seed |
| G6 | Queue seed | — | 974 providers / 10,326 courses: 785 queued (9,911), 189 blocked (415) |
| G7 | View (latest skip per course, both exclusions) | — | data elsewhere 5,148 / 292; source unread 4,021 / 665; true absence 812 / 65; extraction refinement 1,979 / 387; source policy narrow 3,892 / 662; unclassified 5,101 / 811; total 20,953 / 1,544 |
| G8 | Spend tiers at claim | — | tier 0: 54 providers / 2,641 courses; tier 1: 21 / 287; tier 2 (not AU): 242 / 3,317; tier 3: 657 / 4,081 (189 of them blocked) |
| G9 | Pilot | — | 15 providers / 1,937 courses, all tier 0 |
| G10 | No classifier branch on "names no study period of the calendar" | — | Asserted by spec |
| G11 | Safety | locks 7,588; G3 75/48; cron ≤ 140 | unchanged |

G2 to G4 come from the classifier applied to the reason-filtered set, G7 from the view. The view differs from G2 to G4 because about 1,280 courses' latest skip has another reason (for example a wrong course page). Record both; a material difference beyond that means stop and report, not force.

## 9. Post-deploy checks

```sql
SELECT state, evidence_location, outcome, count(*)
FROM pipeline.provider_intake_evidence_queue GROUP BY 1, 2, 3 ORDER BY 1, 2, 3;

SELECT absence_class, count(*) AS courses, count(DISTINCT provider_id) AS providers
FROM pipeline.intakes_absence_classes GROUP BY 1 ORDER BY 1;

EXPLAIN (ANALYZE, BUFFERS)
SELECT provider_id FROM pipeline.provider_intake_evidence_queue
WHERE state = 'queued' AND (next_eligible_at IS NULL OR next_eligible_at <= now())
ORDER BY priority DESC, next_eligible_at, provider_id
LIMIT 1;   -- uses pieq_claim_idx; flag anything over about 2 ms
```

Also: `pg_proc` shows every new `security` function `SECURITY DEFINER` with `search_path=''` and no `EXECUTE` for `PUBLIC`, `anon` or `authenticated`; the view's `reloptions` include `security_invoker=true`; the public summary read refuses a session without the role; md5 of each new function recorded in the PR.

## 10. Out of scope

- **Undated intakes** (26,771): separate brief, `2026-12-02-undated-intakes-scope.md`.
- Extractors for `apply_tab_parse` and `admission_centre_record` (UAC, VTAC): the probe records the location; their extractors follow once the pilot shows which locations are common. Admission centres are Layer 1 sources (source routing rule, 18 Nov).
- The 5,101 courses whose latest skip is a page-identity reason (wrong or unproven course page): Official course URL domain (S1-Build).
- Spend caps, AER Layer 4 policy, scholarship clean-up: separate items.

## 11. Rollback

```sql
DROP VIEW     IF EXISTS pipeline.intakes_absence_classes;
DROP FUNCTION IF EXISTS security.intake_evidence_claim_v1(int);
DROP FUNCTION IF EXISTS security.intake_evidence_reap_v1();
DROP FUNCTION IF EXISTS security.intake_evidence_tick_v1();
DROP FUNCTION IF EXISTS public.admin_intakes_absence_summary_v1();
DROP FUNCTION IF EXISTS security.intakes_absence_summary_v1();
DROP FUNCTION IF EXISTS security.absence_class_v1(uuid, text, text);
DROP TABLE    IF EXISTS pipeline.intake_evidence_events;
DROP TABLE    IF EXISTS pipeline.provider_intake_evidence_queue;
```

Intakes admitted by an approved rule are withdrawn through the rule (§7.4 step 5), never by a migration (no drop or delete of live records by an applied migration). Rollback of the objects is a separate, reasoned Platform Admin change.

## 12. Records updated in the same release

Design note in this folder, master plan spec claim and status log, `docs/CURRENT-STATE.md`, the test register (generated), the UI map (generated), the component register, the Platform guide line for the new card, the version pill and release notes, and the delivered-slice mockup in Drive M3.
