# Master Delta & Gap Controller — backend engineering design and architectural audit

**Version:** 1.2 (as-built reconciliation of v1.1; normative targets unchanged), 2 December 2026 AEDT. **Mandate:** Platform Admin, “Backing Engine Architectural Review (Master Delta & Gap Controller)”. **Author/reviewer role:** SS-Programme-Control; S1-Build remains sole engineering integration/release owner.

**Verdict:** viable with the contracts below; the earlier RFC is not sufficient evidence of implementation readiness. This document is the normative backend addendum to [RFC-0001](RFC-0001-v7-gdam-onboarding-burst.md), not another planner, queue or programme register. It does not assess Portal or Admin presentation. The v6.0 accepted baseline and v7.0 target remain unchanged; v7.1 is a proposed refinement until production acceptance.

**Claims (research reconciliation, 2 Dec 2026):** parent `s1530 / 20261211003000` is preserved. Backend reservation is now **s1533 / 20261211007000**, proposed guard `cf-247-s1533-master-delta-gap-governor-contract.spec.mjs`, pending S1-Build integration of Admin #1519. Main now assigns `s1532 / 20261211005000` to IQ-00676, and the held D9 branch claims `20261211006000`; both take precedence over this previously unmerged reservation. Portal `s1531 / 20261211004000` is preserved. Previous backend s1532 reservation is withdrawn; never run two migrations/specs under that ID. Recheck live/main/open claims before integration. Historical reservation at the audit checkpoint; s1533 was subsequently implemented and reported live in Pilot #1861. See §14 for the as-built s1533–s1535 release and remaining qualification gates. No migration SQL is added by this design package.

**Visual integration:** [v7.1 + GDAM design/research review](V7.1-GDAM-INTEGRATION-DESIGN.md) with [architecture graphic](visuals/studysearch-v7.1-gdam-integration-v1.1.svg) and [printable PDF](visuals/studysearch-v7.1-gdam-integration-v1.1.pdf). This revision makes the existing ownership and recovery contracts explicit; no additional implementation slice or authority is created.

## 1. Audit evidence and findings

Read-only production metadata at **2 Dec 2026 08:08:59 AEDT**: PostgreSQL **17.6**, migration head **20261211002000**; `pipeline.entity_completeness`, `pipeline.country_lane_capability` and a `security.work_queue_v1` routine are absent. A later bounded observation at **08:12:45** found **36 running automatic plans**, `plans.auto_open_max=40`, `plans.auto_per_run=20`, `plans.auto_time_budget_seconds=75`, `wc.on=1`, `wc.ai_recovery_on=0`, `wc.tick_batch=500`. Occupancy is a timestamped observation, not a fixed invariant or available worker count.

| Verified object | Definition md5 | Architectural finding |
|---|---|---|
| `security.work_items_due_v1(text,text,integer)` | `4345e41fbe86fdc1a578eb0344027b9e` | Window-ranks all matching provider/field candidates before final LIMIT; the current due partial index excludes `eligible`, and `coalesce(next_eligible_at,now())` obscures a simple due range. Completeness indexes alone do not repair this later scan/sort. |
| `security.work_fair_pick_v1(text,text,jsonb,integer)` | `c1e63976b1ff6be67f5a4477baa09588` | Aggregates last-served history across a whole lane/kind, then uses window rankings. Its cost must be bounded in the common claim path too. |
| `security.work_claim_v1(text,text,jsonb,integer,integer)` | `cb26a1ab8991a081a808f229222a18df` | Returns entity/provider/field/category/position, not a claim fence. Its `wc.on=0` compatibility branch cannot be used as a safe Controller claim. |
| `security.work_item_report_v1(text,text,text,text,jsonb)` | `6a15318c0ecd6644b32f1883463c542e` | Serialises the work row but does not require an expected owner/generation on success/release/failure. A row lock alone does not distinguish an old worker from a new lease holder. |
| `security.work_claims_release_v1(text,integer)` | `430630c0975c2b4812fe7bc1c1992e71` | Existing expired-claim recovery is reusable, but default batch500, per-row reporting and optional all-lane sorting do not establish a 10 ms bound. |
| `security.manual_lock_set(text,uuid,text,text)` | `8ff47a1c3cd09b0f02f3b2d61113ed54` | Plain lock UPSERT; no common transaction mutex with canonical writers is present in this function. A writer pre-check alone cannot prove absolute race protection. |
| `security.enrich_plan_auto_v1()` | `5f2209dde1fa963a69f398b0f46d88e0` | Owns automatic plan opening and reads queued/running occupancy. The Controller must not write `pipeline.enrich_plan_runs` or treat plan capacity as container slots. |

These are verified contract gaps, not claims that a particular corruption incident occurred. Full caller coverage, concurrency behaviour and timings remain validation work. The existing RFC draft’s assertion that native lease recovery already has generation CAS must not be treated as a verified current implementation fact.

Existing `work_items` columns include `id,lane,entity,work_kind,provider_id,field,owner,stage,attempts,total_attempts,next_eligible_at,lease_until,evidence_version`. Unique identity is `(lane,entity,work_kind)`; it does not exclude different lanes acting on the same canonical field. `manual_locks` has `(entity,entity_id,field)` as its primary key and **no scope/edition column**. Country identity is `ref.countries.id` with `iso_alpha2`; use reference IDs and do not confuse destination country with a student's education country.

## 2. Authority and dispatcher handshake

```mermaid
flowchart TD
  E["Committed canonical and source events"] --> L["Completeness ledger and due keys"]
  L --> G["Intake and Gap Governor"]
  G --> Q["Existing work_items and native queues"]
  Q --> D["Existing dispatchers and Autonomous Planner"]
  D --> W["Qualified workers and burst containers"]
  W --> A["Fenced recording and admission"]
  A --> E
  A --> R["Incremental v7 refresh acknowledgements"]
```

| Component | May do | Must not do |
|---|---|---|
| Controller / Intake & Gap Governor | Maintain eligibility summaries; admit idempotent work; set an allowed priority tier and due time; expose holds; apply country admission high-water marks | Open/advance/cancel plans, alter planner occupancy/caps, assign itself canonical admission authority, run workers, replay `cron.command`, clear protected holds |
| Autonomous Planner | Own `enrich_plan_runs`, provider step ordering and its existing queued/running plan ceiling | Accept queue presence as proof of qualification, paid capacity or field-write permission |
| Existing dispatcher/native claim handler | Select bounded due candidates; atomically acquire execution permits, native lease and fence | Start a second scheduler, ignore capability changes, grant a country another lane's budget |
| Existing recording/admission writer | Recheck scope/evidence/capability/fence/locks; apply eligible fields; emit actual outcome and dirty revision | Treat a claim, source change, monitor callback or capability ceiling as approval |

Handshake: **observe → admit queue item → native dispatcher claims → existing planner opens/advances only if its own guard permits → execute → record/admit → settle → acknowledge**. Native non-plan workers still use the same applicable resource permits. Queue admission consumes no automatic-plan occupancy. No running work is reprioritised or pre-empted by a Controller retry.

The planner's check-and-insert must itself be serialised across all existing plan creators; a concurrent pair that each sees 39 must not create 41. Reuse `pipeline.enrich_plan_control` or a single existing allocator mutex after inspecting its contract. The Controller never implements a rival occupancy counter. Classify the four-resource case explicitly: queued work, automatic-plan slots, physical container slots and paid-call reservations are different units.

### Priority governance

| Tier | Work | Invariant |
|---|---|---|
| P0 | Existing protected urgent integrity/security recovery | Existing authority only; never manufacture urgency from age |
| P1 | Due steady-state deltas and freshness obligations | Reserved capacity and spend cannot be borrowed by onboarding |
| P2 | Finite, qualified onboarding cohorts | Country/cohort token and concurrency limits; may not displace P0/P1 reserve |
| P3 | Due availability/change-basis probes and bounded discovery recovery | 30-day source obligations remain visible; a small protected service share prevents indefinite starvation |

The server maps registered work kinds to tiers. Callers cannot submit arbitrary priority scores. Fairness operates within a tier using persisted last-served/virtual-finish metadata; do not recalculate all historical work on each claim. If an existing component cannot hold that metadata, add minimal allocator columns/state under the same component, not a second dispatch queue. Aging never promotes burst/probe work over protected P0/P1 reservations. A maximum spend share alone is not a service guarantee: the existing dispatcher/allocator keeps persistent deficit/service credits for P2/P3. With permitted source/budget and healthy capacity, at least one due P3 microbatch is selected before another P2 grant after the configured probe-service interval (qualification target 15 minutes). It uses non-steady headroom, never a reserved P0/P1 slot; non-preemptive chunk duration is bounded. Record dispatch lag separately and alert at the service bound. If legitimate P0/P1 saturation, pause, quota or vendor refusal prevents service, expose that exact blocker/overdue obligation rather than claim the30-day check happened.

## 3. Completeness schema and event mechanics

### 3.1 `pipeline.entity_completeness` (proposed)

Grain is **typed entity × semantic domain × exact scope**. Scope binds registration, destination, education-country applicability, campus, audience and edition as required by that field. It is not a provider-wide shortcut. A typed adapter resolves `work_items.entity` to canonical IDs; arbitrary text-to-UUID casting is forbidden.

| Column | Proposed type / constraint | Meaning |
|---|---|---|
| `entity_type, entity_id, domain, scope_key` | text; composite PK; bounded canonical identifiers | Stable resource identity; scope key resolves to the proposed validated payload below |
| `scope_version, scope_payload` | integer >0, validated jsonb | Explicit typed scope storage; immutable for a key, not a claimed existing scope-manifest table |
| `country_id` | uuid, FK `ref.countries(id)` | Destination/onboarding country; never a default AU or a student-country surrogate |
| `mask_version` | integer >0 | Immutable field-bit manifest generation |
| `target_mask` | bigint >0 | Fields expected for this domain/scope |
| `applicability_known_mask, applicable_mask` | non-negative bigint | Unknown applicability is distinct from not applicable |
| `verified_mask, partial_mask, fresh_mask` | non-negative bigint | Usable canonical value, partial value and freshness are separate |
| `absence_verified_mask` | non-negative bigint | Credible no-value evidence; never presented as a populated canonical field |
| `dirty_mask, ready_mask` | non-negative bigint | Pending evaluation and currently executable affected fields |
| `locked_mask, l4_pending_mask` | non-negative bigint | Cached projections only; authoritative checks remain in the writer |
| `source_blocked_mask, changes_unavailable_mask` | non-negative bigint | Field-specific quarantine; does not freeze independent fields |
| `revision, input_generation, last_evaluated_revision` | bigint, revision monotonic | CAS and input lineage, not wall-clock ordering |
| `next_evaluate_at, next_freshness_at` | timestamptz | Earliest due re-evaluation and expiry; NULL has an explicit no-obligation meaning |
| `last_event_ref, provenance_ref` | existing stable event/evidence references | Deduplication and traceability; no raw credentials or arbitrary executable payload |
| `updated_at` | timestamptz | Observation timestamp only |

The key is `scope_key = 'sc1:' + SHA256(server-canonicalised typed scope_payload)`. Validate the exact schema/version and reference IDs; the server creates it consistently. Compare an existing key's stored payload and reject a different payload rather than merge identities. Never derive scope from arbitrary display text.

All masks must be subsets of `target_mask`; `applicable_mask` is a subset of `applicability_known_mask`, fresh implies verified, and partial/verified-absence/fully-verified are mutually disjoint for the same field/scope. Data ready bits exclude locked, human-pending and non-executable blocked/change-unavailable bits; a separately authorised probe is not a data-admission ready bit. Bits0–62 are initially supported; sign bit63 is unused. Extend the existing **field_register metadata** with immutable bit ordinal/introduction generation; its mutable `sort` is not a bit mapping. Never reassign a retired bit. Preserve the version manifest through existing versioned configuration/audit history. Unknown/new mappings fail closed until their bounded reconciliation; migrate the representation before exhausting63 bits.

Definitions, for target `T`, known applicability `K`, applicable `A`, verified `V`, fresh `F`:

```text
unknown_fields = T & ~K
missing_fields = T & A & ~V
stale_fields   = T & A & V & ~F
value_complete = (unknown_fields = 0 AND missing_fields = 0 AND stale_fields = 0)
```

`T=0` is invalid. A fully known non-applicable scope may be accounted for, but is labelled not applicable rather than “values delivered”. Verified absence counts as examined coverage, not value completeness. Partial or human-held evidence is not automatically complete. `ready_mask` removes only the affected locks/holds; source-level discovery may still be eligible under its own approved lane.

### 3.2 Indexes and honest complexity

Proposed index shapes, not applied DDL:

```sql
CREATE INDEX entity_completeness_dirty_due_idx
  ON pipeline.entity_completeness
  (country_id, domain, next_evaluate_at, entity_type, entity_id, scope_key)
  WHERE dirty_mask <> 0;

CREATE INDEX entity_completeness_ready_due_idx
  ON pipeline.entity_completeness
  (country_id, domain, next_evaluate_at, entity_type, entity_id, scope_key)
  WHERE ready_mask <> 0;

CREATE INDEX entity_completeness_freshness_due_idx
  ON pipeline.entity_completeness
  (next_freshness_at, country_id, domain, entity_type, entity_id, scope_key)
  WHERE next_freshness_at IS NOT NULL;
```

Use separate first-page/continuation prepared statements, direct due comparisons and tuple keyset cursors, not OFFSET, whole-country COUNT, JSON unnest of the catalogue or `row_number()` over all eligible entities. No `now()` in partial-index predicates. The freshness index is mandatory: clock expiry emits no canonical event, so a clean complete row otherwise never becomes due.

One indexed point read is **O(log N)**. Retrieving K ledger rows is **O(log N+K)**. Authoritative point checks add bounded `K log M` work. Every call has both a returned-row limit and an examined-candidate limit R, with a resumable cursor when many candidates are refused. It must not walk a million held rows to return one ready row. Prefer an exact ready/due index and check a lane certificate before selecting its candidates. A dirty/ready reclassification cursor may process the backlog incrementally; it never disguises a full scan as a point lookup.

The no-multi-table-LEFT-JOIN requirement applies to the normal gap discovery, fairness and admission-selection path, including downstream `work_items_due_v1` and `work_fair_pick_v1`. Bounded primary-key enrichment joins for already selected keys are allowed. Offline/backfill verification is inherently O(N), separately budgeted and never on a worker's recording transaction. The RFC's p95<2 ms lookup is an **unmeasured acceptance target**; cold I/O, API/network, writes and enumerating all gaps have separate measures.

### 3.3 Event capture, lost updates and backfill

1. In the canonical/source/decision transaction, insert or update the affected ledger key, OR the affected dirty bits, and increment its revision only for a material input change. Persist this intent transactionally; an external notification alone is not durable capture.
2. Trigger work is bounded by affected keys/fields. It may record invalidation, not call vendors, perform admission, scan a country or fan out synchronously to every related course. Shared calendar/provider/profile changes create one bounded fan-out intent with an existing rollup cursor.
3. The existing dispatcher refreshes the selected key from indexed authoritative inputs. It captures revision r and computed bits B; settlement clears B only with `WHERE revision=r`. If a newer event arrived, retain dirty work. Do not clear the whole mask following partial settlement. Computed evaluation/mask/acknowledgement updates do not advance input_generation or recursively trigger canonical-input capture; use explicit material input-column/fingerprint predicates.
4. Source hashes and reader/profile versions form the reusable extraction fingerprint. A no-op canonical write, unchanged source, output-only telemetry or refresh acknowledgement must not recursively dirty the same input generation.
5. Enable event capture before keyset backfill. Backfill inserts missing ledger keys and recomputes under CAS; it never replaces a newer event's revision. Maintain a finite cohort/registry watermark, then reconcile event lag and periodically check bounded partitions for missed hooks through the existing rollup.
6. Retire the old scan only after writer/event coverage and equality fixtures pass. This is a cutover condition in the same governed implementation, not an arbitrary shadow soak or an excuse to leave the slow path running indefinitely.

## 4. Country capability and queue projection

### 4.1 `pipeline.country_lane_capability` (proposed)

The key is **`(country_id, semantic_lane, adapter_key, scope_key)`**, not country/lane alone: one country can have multiple independently qualified source profiles. Columns: `mode` (OFF/DETERMINISTIC_ONLY/SHADOW_ONLY/FULL_ADMISSION), `qualification_state`, exact `adapter_version`, `source_profile_hash`, `schema_contract_hash`, `qualification_ref`, `approval_ref`, `allowed_source_classes`, `allowed_actions`, `valid_from`, `valid_until`, `revoked_at`, `revision`, `updated_at`. Reference `ref.countries(id)` and preserve original scoped approvals in existing audit/control records. A FULL row requires a valid exact-version qualification and the mandated scoped sample sign-off; a table insert cannot grant authority.

```mermaid
stateDiagram-v2
  [*] --> OFF
  OFF --> QUALIFYING: authorised exact-scope fixtures
  QUALIFYING --> DETERMINISTIC_ONLY: qualified deterministic route
  DETERMINISTIC_ONLY --> SHADOW_ONLY: existing approved sample qualification
  SHADOW_ONLY --> FULL_ADMISSION: scoped human sign-off
  FULL_ADMISSION --> DRIFT_HOLD: profile or contract mismatch
  DETERMINISTIC_ONLY --> DRIFT_HOLD: profile or contract mismatch
  SHADOW_ONLY --> DRIFT_HOLD: failed fixture or mismatch
  DRIFT_HOLD --> QUALIFYING: changed evidence and authorised requalification
  FULL_ADMISSION --> EXPIRED: certificate due
  DETERMINISTIC_ONLY --> EXPIRED: certificate due
  SHADOW_ONLY --> EXPIRED: certificate due
  EXPIRED --> QUALIFYING: authorised requalification
  FULL_ADMISSION --> REVOKED: protected revocation
  DETERMINISTIC_ONLY --> REVOKED: protected revocation
  SHADOW_ONLY --> REVOKED: protected revocation
  REVOKED --> OFF: acknowledged containment
```

QUALIFYING/DRIFT_HOLD/EXPIRED/REVOKED are certificate states; the mode is an allowed processing ceiling. All non-qualified states admit no canonical changes. Normal content deltas do not revoke an adapter just because a content hash changed; structural/schema/profile compatibility checks distinguish expected content change from adapter drift. Do not downgrade to deterministic unless that **exact deterministic route/version/scope is separately still qualified**. One bad source profile does not pause unrelated country profiles.

Recheck capability revision at queue admission, execution claim and canonical admission; a response arriving after revocation is retained as evidence but cannot be admitted. OFF cannot be bypassed with another worker type, including burst containers. Existing independently authorised Layer1 discovery/qualification can continue within its own capability, without treating a new country as active or issuing credentials. AU17 producer access, Canadian activation restrictions, Rule B/IQ-00313 and protected country/publication decisions remain separate checks.

Capability revocation and canonical admission also share transaction ordering: admission acquires the exact certificate row `FOR SHARE` (not `FOR KEY SHARE`, which does not block a non-key revision/state update), verifies the revision/mode, then holds it through canonical commit. A revocation that commits first prevents that write; an admission that already holds the share lock commits before the revocation. Revocation commits the certificate change before asynchronous containment/fan-out, avoiding reverse acquisition of budget/resource locks. Use a single documented lock order: applicable root/purpose/country allocators, capability row, canonical-resource fence, entity/manual-lock mutex, canonical rows. No vendor call is inside that transaction.

### 4.2 `security.work_queue_v1` (proposed internal read RPC)

Contract: `security.work_queue_v1(p_country_id uuid, p_semantic_lane text, p_tier smallint, p_after jsonb, p_limit integer) RETURNS jsonb`. It always returns an envelope `{items:[], next_cursor, examined_count, returned_count, has_more, deferred_reason, observed_at}`, even when zero eligible items are returned. It is a bounded, private logical projection over the existing durable queues/work_items and selected ledger keys; **it is not a new queue table or arbitrary SQL runner**. A source/worker lane identifier is not interchangeable with a semantic data domain.

| Result group | Required fields |
|---|---|
| Identity | native_queue, native_item_id, work_item_id, typed entity key, provider_id, canonical_field, exact scope_key, country_id, semantic_lane, adapter_key |
| Eligibility | tier, due_at, projection_state, all hold/reason codes, ready field mask, evidence/source/version references, entity_revision, capability_revision |
| Execution | native owner, claim_id, generation, lease_until, resource/cohort references; no secret/token value |
| Continuation | returned and examined counts, next opaque typed cursor, observed_at, partial/deferred reason |

The opaque cursor is authenticated or backed by server-side cursor state and binds country/lane/tier, policy/schema generation, sort tuple and expiry. Reject cross-scope or tampered reuse. An empty page after examining R rejected candidates still returns its advancing cursor/has_more; it is not a false end-of-queue. New keys ordered before the cursor remain in the durable due index and are considered in the next bounded pass. Reject unknown country/lane, unsupported cursor/schema version and excessive limits; authorised service identity scopes the lane. Do not expose rows through anon/authenticated/public execute grants. Use existing service authorization, schema-qualified references, fixed search_path and explicit EXECUTE revocations. RLS/privilege qualification is part of implementation, including direct table writes. This internal RPC changes no frozen Website/Zoho consumer payload.

Extend existing work_items minimally for Controller-enabled records: `governor_contract`, `country_id`, `scope_key`, `canonical_resource_key`, `priority_tier`, `ready_at`, `cohort_ref`, `claim_id`, `lease_generation`, `capability_revision`, `entity_revision`, and physical permit reference where applicable. Preserve `(lane,entity,work_kind)` uniqueness and native queue identities. For Controller rows, the entity text is the reversible `mdg:v1:` + base64url(UTF-8 server-canonical JSON array `[entity_type,canonical_entity_id,domain,canonical_field,scope_version,scope_key,operation_kind,native_queue,stable_native_key]`). Decode/validate it through the typed adapter; store the explicit columns for indexed queries. This distinguishes editions/scopes under the old unique key without rekeying legacy rows. Provider/source parent actions use their own typed identity, never a fake course UUID. A per-field canonical-resource exclusion key intentionally omits execution lane and alternate source IDs. Multi-field reads can share one stored answer; admission still fences each canonical field/scope.

The actual due index must cover `eligible,retry_wait,deferred` rows of the new contract with non-NULL `ready_at`. Use `(country_id,lane,priority_tier,ready_at,id)` with a matching constant stage predicate. Do not make `security.work_queue_v1` call the existing unbounded window/aggregate fairness functions unchanged. Keep cached allocator metadata or add minimal state to its existing component. Native broad worker pickers must consume Governor-certified keys for enabled lanes; otherwise the Governor is merely advisory and the architectural gate fails.

## 5. Token buckets, spend and onboarding handover

### 5.1 Durable state and limits

The scoped metadata check found that `run_now_cohorts` requires a human `requested_by` UUID and its members require course/provider UUIDs; it has no automatic-country phase, closed registry watermark or allocator state. Reusing it would misrepresent automatic onboarding and omit provider/source grains. Therefore add the thin **`pipeline.controller_cohorts`** control table specified below. Existing native work rows hold members by `cohort_ref`; do not copy entity/evidence payloads into a second queue or create a fake human on-demand request.

`cloudflare_reader_runs` records a named slot, run status, result and cost, but has no lease generation, country allocator or common canonical-field exclusion. Keep that run ledger and the existing gateway; add one **`pipeline.work_resource_claims`** ownership table shared by Controller-enabled contenders. It is not a second task list or billing ledger. Row tombstones retain monotonic generations; expiry does not delete/recreate a key at generation1.

| Proposed object | Primary key and typed columns | Required constraints |
|---|---|---|
| `pipeline.controller_cohorts` | `id uuid` PK; `country_id uuid` FK countries; `semantic_lane,adapter_key,scope_key,registry_edition,phase text`; `registry_watermark,member_cursor,settlement_cursor jsonb`; `target_count,settled_count,revision bigint`; `policy_version integer`; `runtime_key text`; started/deadline/drained/physical_stopped/finished timestamps; `stop_reason,stop_proof_ref text` | Finite watermark immutable after QUALIFIED; non-negative counts; settled<=target; phase from section5.4; terminal states preserve unresolved/held count separately; lifecycle CAS on revision |
| `pipeline.country_lane_runtime` | `(country_id uuid,semantic_lane text,priority_tier smallint)` PK; `policy_version integer`; `token_capacity,token_balance,refill_per_second numeric`; `last_refill_at timestamptz`; `queue_high_water,concurrency_cap integer`; `budget_scope_refs jsonb`; `revision bigint` | One bucket shared by **all adapters and cohorts** of the country/lane/tier; capacity/rate>=0; 0<=balance<=capacity; policy/cap changes do not erase used/reserved allowance; all country limits are additionally checked across lanes for the same purpose |
| `pipeline.work_resource_claims` | `resource_key text` PK; `resource_kind text`; `claim_id uuid`; `generation bigint`; `owner text`; `work_item_id bigint` FK work_items; `country_id uuid`, lane/cohort refs; `lease_until timestamptz`; `physical_state,stop_proof_ref text`; `updated_at timestamptz` | Resource kinds canonical_field/physical_slot/call_concurrency; stable key excludes execution lane for canonical fields; generation only increases; ACTIVE/UNKNOWN_RUNNING physical permits count against capacity; confirmed stop releases physical capacity without refunding uncertain cost; all terminal rows keep fence history |

Cohort cost is orthogonal to its operational phase: add `cost_state` (RESERVED/UNCERTAIN/SETTLED), last reconciliation time and native reservation references. Physical stop plus durable checkpoint permits STEADY even while cost_state=UNCERTAIN. The status view may show “stopped, cost pending”; it must not keep resources alive or block handover for billing.

The country runtime is allocator state, not a new financial ledger. Each applicable budget scope refers to the existing root/purpose/country reservation mechanism; a shared country-purpose allocator mutex also prevents two different semantic lanes bypassing the country aggregate. Native queue/work rows remain the only execution backlog. All new tables live in the private pipeline schema with direct writes restricted to the governed service handlers, explicit grants/RLS qualification, append-only control-event attribution, bounded retention and no automatic canonical deletion.

The existing budget/reservation ledger remains the only billing ledger. Cohort/country spend fields are limits and attribution references, not independent additive “costs”. Reconcile the actual native cost tables before migration; do not manufacture a table named budget_reservations. A country quota must bind every relevant call, including vendor-hosted monitors, discovery, retries and burst startup/compute.

### 5.2 Atomic token algorithm and resource acquisition

For capacity C, balance b, rate r and last refill t0, under row lock:

```text
elapsed = max(0, db_now - t0)
b1 = min(C, b + r * elapsed)
admit n only when n <= b1 AND queue_high_water not exceeded
persist balance = b1 - n, last_refill = max(t0,db_now), revision += 1
```

Here n is the net newly inserted or newly admitted native work identities after transactional idempotency deduplication, not submitted request length. A replay of an existing key burns no additional intake token/high-water capacity; the token debit and native queue admission commit or roll back together. Use integer fixed units or NUMERIC, not binary floating point. A backward clock jump produces no refill; capacity bounds forward jumps. Lock budget buckets/allocators in a fixed global→budget-resource/purpose→country→cohort order (resource here means the budget dimension, not a canonical-field fence), using a bounded transaction and row locks/CAS. Do not hold a database transaction while a vendor/container runs. Tokens limit queue intake, not admission policy; they are not a reservation for a paid call that has not started.

Execution claim atomically checks the applicable certificate, native lease, cross-lane field resource, country/cohort/global concurrency, outstanding UNKNOWN_RUNNING permits and worst-case spend reservation. All affected callers use this same allocator. Commit a fenced permit and native claim together. Where native state is in a remote Durable Object/vendor rather than Postgres, use an idempotent prepared/confirmed handshake with timeout reconciliation; do not pretend a distributed transaction is atomic. No dispatch until the complete permit set is confirmed.

**Spend predicate at each applicable window/purpose/country/cohort:** settled actual + outstanding worst-case reservations + proposed bounded call <= cap. Bound max output tokens, pages, container maximum lifetime and provider charges before reservation. One request/call id settles once. Vendor timeout, lease expiry or a missing webhook does not refund uncertain spend. Replay a durable answer before asking again. Budget refusal consumes no extraction attempt and leaves the due obligation visible.

### 5.3 Concrete initial qualification profile (not live settings)

All new values must be registered as G2 settings with unit, range, owner and audit reason. The following deliberately conservative profile is a test/activation starting point, not evidence that settings changed:

| Resource | Qualification profile / invariant |
|---|---|
| Physical reader slots | Current global ceiling4; reserve1 for P0/P1; onboarding aggregate <=3 and <=1 per destination country; a named slot is one bounded physical worker allocation, not one planner slot |
| Queue intake tokens | Per country/lane capacity15 work admissions, refill15/minute; high-water30 ready/queued onboarding items; change only within qualified limits |
| Paid partitions | For each applicable existing cap/window: P0/P1 protected40%, onboarding at most50%, low-priority probe/discovery at most10%; all sum within the root cap; onboarding cannot borrow protected allowance |
| Country spend ceiling | A hard configured country limit AND its allocation from the onboarding pool; all cohorts of a country share it. Divide only unallocated allowance among eligible countries, round down fixed units and retain spent/reserved amounts across changes. New countries receive remaining unallocated entitlement or wait; no counter reset/repartition of already committed allowance |
| Database/HTTP concurrency | Existing per-service ceiling AND new country/lane subcap. Slots4 alone do not protect database CPU, HTTP rate or AI concurrency; all applicable dimensions must pass |
| Worker chunk | Proposed G2 soft stop-claim target55,000 ms from the parent RFC, or earlier if actual hard limit minus settlement margin is smaller; this target is not claimed to be registered/live. API recording statements retain their own8s envelope |
| Quarantine | Actual availability/change-basis probe +30 days, P3; no held VM waiting for that timestamp |

Observed caps are combined paid **US$25/day**, container **US$10/day, US$100/month,4slots**, breaker **US$1.50 or25 jobs** without credited canonical gain. The earlier locked RFC also carries an **AI US$10 ceiling including reservations**; its actual configured period/scope and Firecrawl account/purpose/credit reserve must be verified before paid activation. Missing/ambiguous budget scope fails closed for that paid action, not for unrelated free work. Partitioning is a subcap, not new spending authority or a higher root cap. No quota is enforced merely because this table exists in documentation.

### 5.4 Finite burst lifecycle

```mermaid
stateDiagram-v2
  [*] --> REGISTERED
  REGISTERED --> QUALIFIED: finite edition and scope certified
  QUALIFIED --> RESERVED: tokens and hard permits pass
  RESERVED --> RUNNING: existing gateway confirms ready
  RUNNING --> DRAINING: cohort settled or deadline/cap reached
  RUNNING --> PAUSED: capability or resource refusal
  PAUSED --> DRAINING: stop current physical workers
  DRAINING --> PHYSICALLY_STOPPED: stop proof and durable receipts
  PHYSICALLY_STOPPED --> STEADY: checkpoint and delta handover committed
```

Every state has an audited cause and current revision. Complete only the finite registry/cohort watermark, not an ever-growing “all currently missing fields” query. Deltas arriving during the burst enter P1 and do not extend the burst indefinitely. Completion means all selected eligible members have durable outcomes, native leases are terminal/held and material unresolved members are separately reported; it does not mean held fields contain data.

On completion/deadline/cap/refusal: stop new claims, checkpoint per-item progress, land durable source/result/receipt, stop the actual instances through the existing gateway, prove physical stop, preserve unsettled reservations and transfer remaining eligible deltas to the same steady-state consumers. Maintain STEADY handover idempotently with the closed cohort watermark and outstanding dirty revisions. Already authorised heartbeats remain 24×7. Billing delay keeps cost_state=UNCERTAIN independently of the STEADY operational phase, never idle compute alive. Resource-exhausted/failed cohorts are labelled accordingly, not falsely complete; a new burst needs a legitimate new finite trigger, not repeated timer restarts.

## 6. Deterministic quarantine and source routing

Source state belongs to the exact source/field/scope. Retain native queue enums; the following are typed projection/reason codes mapped by the existing recovery policy, not strings written into an unrelated native stage column.

| State | Meaning | Allowed next action / due obligation |
|---|---|---|
| READY | Current source identity/evidence and capability permit execution | Existing fenced claim |
| SOURCE_BLOCKED | Actual robots/access/anti-bot/permission/unavailability result on a known URL | P3 bounded availability probe after actual probe+30 days; no paid field-extraction spin |
| CHANGES_UNAVAILABLE | Known source but no valid comparable baseline/change result, or unsupported/failed change-detection route | Preserve UNKNOWN change status; reuse retained bytes or request one bounded baseline/change-basis recovery; low-priority30-day re-probe if still non-executable |
| UNCHANGED_EVIDENCE | Successful comparable check proves the same scoped source fingerprint | Record actual success; no unchanged paid extraction; material hash or newly qualified strategy/version can reopen |
| NO_URL_CRAWL_REQ | No verified usable exact source link | Existing official/register/stored/direct discovery or crawl-request path; no fabricated monitor target or substitute homepage binding |
| LOCKED / L4_PENDING | Protected field or human judgement | Existing authorised human route only; never released by age |
| RESOURCE_BLOCKED / RETRY_WAIT | Account/country quota or transient execution issue | Existing resource/backoff rule; no source-probe clock reset or fictitious “not found” |

```mermaid
stateDiagram-v2
  [*] --> SOURCE_CHECK
  SOURCE_CHECK --> NO_URL_CRAWL_REQ: no verified URL
  SOURCE_CHECK --> SOURCE_BLOCKED: actual access refusal
  SOURCE_CHECK --> CHANGES_UNAVAILABLE: no usable change basis
  SOURCE_CHECK --> UNCHANGED_EVIDENCE: successful comparable check
  SOURCE_CHECK --> READY: material usable change
  SOURCE_BLOCKED --> SOURCE_CHECK: actual due30-day probe
  CHANGES_UNAVAILABLE --> SOURCE_CHECK: due probe or valid new basis
  NO_URL_CRAWL_REQ --> SOURCE_CHECK: verified discovered binding
  UNCHANGED_EVIDENCE --> SOURCE_CHECK: legitimate due check or strategy change
  READY --> SOURCE_CHECK: source identity/version invalidated
```

Record `last_actual_probe_at,last_successful_check_at,last_material_change_at,next_probe_at`, probe outcome, source/URL hash, evidence hash/version, strategy/profile/capability revision, attempts and vendor call/charge references through existing source/work evidence and control telemetry. They are distinct timestamps. A cron tick, missing/overlapping monitor check, no credits, timeout or paused run is not a successful source probe and must not move a30-day obligation into the future. Claim a due obligation once using source/scope/due-generation identity; late/duplicate completion cannot overwrite a newer cycle.

Known permitted URL → existing Firecrawl monitor/changeTracking route. Actual unchanged check → no extraction; actual changed/recovered bytes → normal identity, qualification, recording/admission. Invalid redirects, soft404/challenge content and scope drift remain held; do not fingerprint a challenge as the provider's new content. HTTP304 is useful only with a valid scoped validator/baseline. A monitor `removed` event is not authority to withdraw a canonical fact.

Missing exact URL → existing discovery/crawl request. A discoverable provider homepage does not prove a course's academic threshold or fee. Retained immutable original evidence is reused before new acquisition; a newly qualified reader can process the same original without another scrape. Prefer existing $0 methods where sufficient and permitted.

Hosted monitors incur checks even when no page changes; absence of a change webhook does not prove a successful check. Deduplicate page/check events and reconcile check-detail outcomes. Before using a vendor scheduler, prove a hard enforceable maximum pages/cost window and preserve a matching reservation. A weekly after-the-fact pause cannot enforce a daily cap. Where that cannot be proved, use the existing dispatcher to invoke bounded per-call Firecrawl change detection after reservation. This design creates no vendor monitor, crawl request, cron or paid call.

## 7. Fencing, expired leases and timeout cliffs

### 7.1 Claim and report fencing

Every new claim returns **`claim_id,generation,lease_until,resource_key,work_item_id,entity_revision,capability_revision`**. Claim/reaper advance generation under the shared resource row lock. Heartbeat/record/report/admit/ack require the expected claim id and generation. A late actor receives `STALE_CLAIM` and cannot change canonical data, clear a newer lease or acknowledge a later revision. Rows enabled for this contract reject the legacy un-fenced report path; all their relevant scheduled/manual/burst callers must be migrated in the same qualified release.

Expiry invalidates the logical right to settle. It does **not** establish that a vendor/container stopped. Retain `UNKNOWN_RUNNING` physical permits until stop/hard-lifetime evidence, and retain uncertain paid reservations until reconciliation. A confirmed stopped container can release its physical slot even while billing remains pending. Late vendor results may be archived and reused through the current authorised claim; archiving is not stale canonical admission. This prevents both duplicate billing and an expired zombie exceeding physical concurrency.

### 7.2 The ten-millisecond reaper contract

The user requirement is formalised as **one bounded expired-lease database slice with a 10 ms statement budget**, invoked by existing claim/recovery/dispatcher paths. It is not a new100 Hz job and is not a guarantee of detection/recovery within 10 ms of expiry. Record scheduling lag separately from database duration. OS scheduling, I/O and cancellation latency mean this is a timeout/SLO gate, not a real-time hard-deadline proof.

For a lane-specific slice use the existing `(lane,lease_until) WHERE stage='active'` shape plus deterministic id tie-break. A global oldest-first slice requires `(lease_until,id) WHERE stage='active'`; an optional-null lane predicate with the lane-leading index does not prove that plan. Reap a small configured batch (qualification starts at 16), `FOR UPDATE SKIP LOCKED`, set-based generation CAS and minimal state/outcome recording. No paid calls, scans, full category aggregation or slow per-row recovery callbacks inside this slice. Schedule heavier classification on the existing bounded recovery path.

Apply timeout before invoking the statement, on a direct authorised transaction path:

```sql
-- Contract example only; routine/index change is not applied by this package.
BEGIN;
SET LOCAL statement_timeout = '10 ms';
SET LOCAL lock_timeout = '1 ms';
SELECT security.work_claims_release_v1(:lane, :qualified_small_batch);
COMMIT;
```

This example becomes acceptable only after that existing routine is qualified for the new bounded implementation. Setting `statement_timeout` from inside a long already-running function is not the contract. If the HTTP/RPC path cannot install a pre-statement budget, use a supported transaction entry point; an internal `clock_timestamp` check alone cannot interrupt a blocking query. SKIP LOCKED skips row locks, not all table-lock/DDL waits. A cancelled slice rolls back all its updates, leaves its cursor/obligations due and consumes no vendor/extraction attempt; retry later with the existing recovery cadence and bounded failure policy. Repeated overruns are visible engineering defects, not a reason to raise the 10 ms requirement silently.

### 7.3 Worker soft stop

Use a monotonic worker clock. `stop_claim_at = min(configured_chunk_budget, actual_host_deadline - settlement_margin, lease_deadline - heartbeat/settlement_margin)`. Start no network/model/extraction call whose bounded timeout plus durable landing cannot fit. Split long jobs by source/chunk and persist the resume cursor. Keep recording RPC/trigger work constant per item and inside its own API envelope; no vendor call within a DB transaction. Preserve durable answers across a crash after response and before acknowledgement. Heartbeats extend only a matching live claim within maximum lifetime; they cannot revive a superseded generation or extend a finite burst forever.

## 8. Absolute field-level manual-lock protection

Cached `locked_mask` and a pre-vendor check optimise selection; the authoritative writer still rechecks `pipeline.manual_locks`. Existing `field='all'` and documented field aliases remain protective. Because the current table has no scope, an existing field lock protects **all scopes/editions** until an explicitly authorised schema/policy change; do not narrow it to a convenient new scope hash.

To close the insert-after-precheck race, **manual lock creation/removal and every affected automatic canonical writer acquire the same short transaction mutex** on canonical entity identity (with deterministic field mutexes if needed). Then read the authoritative lock rows and update permitted fields in the same transaction. Lock creation that commits first blocks the writer; a writer that already holds the mutex finishes before the lock can commit. This is a defined serial order, not a claim of retroactive undo. Existing direct lock mutation paths must be brought under the same guarded route or denied for Controller-enabled writes; changing only `manual_lock_set` is insufficient.

Split a multi-attribute patch into per-field outcomes. Locked tuition stays byte-for-byte unchanged; unlocked description/contact can still be admitted under their normal evidence rule. A genuinely coupled value group (for example amount/currency/basis) requires a coherent atomic group; hold that group with its explicit dependency reason rather than write an inconsistent half-value or freeze all other attributes. Recheck capability/fence and field locks immediately before admission; no30-day unlock, broad lock deletion, source update or FULL capability may override them. Use the existing human locked-update decision path for a permitted human revision and preserve its audit.

## 9. Incremental v7 refresh and crash recovery

Use the existing search/v7 refresh machinery, carrying **entity input revision, source/evidence hash, profile/schema generation and publication state**. Extend its existing dirty signal/outbox semantics if needed, not a second refresh queue. A canonical transaction persists refresh intent atomically; processing is at least once and idempotent, not unproved “exactly once” delivery.

The narrow live schema read verified the following existing storage and required extensions:

| Existing object | Current contract | Proposed additive v7 columns / rules |
|---|---|---|
| `pipeline.search_refresh_signals` | UUID entity/review signal with reason/status and completed_at | `governor_contract,projection_contract,scope_key,input_revision,request_fingerprint`; unique fingerprint for new-contract rows. Typed adapters cover only entity grains this UUID signal can represent; other supported native grains keep their existing typed queue. Completing signal transfer means a durable downstream request exists, not a refreshed consumer. |
| `search.course_refresh_requests` | Course-specific requested/processed timestamps and result | `projection_contract,scope_key,input_revision,processed_revision,claim_id,lease_generation`; indexed pending key and partial unique `(course_id,projection_contract,scope_key,input_revision)` for new-contract rows. Every revision retains its own durable pending/processed outcome; no global max-ID acknowledgement. |
| `search.projection_state` | `projection_code,generation,rebuilt_at,row_count,content_hash,metadata` | Keep the authoritative per-registered-projection/shard head here; add expected-parent generation and publisher fence as typed columns, store manifest URI/schema/config generation and bounded input checkpoint reference in versioned metadata. Commit `generation=new` only when old generation and publisher fence still match. |
| `search.refresh_requests` | Catalogue-wide refresh requests | Preserve legacy contract; do not route every Controller field event into a global rebuild. Use a deliberately scoped existing rollup cursor for a genuine broad edition/profile change. |

Schema migration must inspect current keys/consumers and use new-contract partial uniqueness rather than deleting historical duplicate requests. No new public consumer fields or grants are implied. Source publication/withdrawal signals remain in the same durable bridge.

For each entity/scope and projection contract: one latest durable projection plus `requested_revision,acknowledged_revision`, pending dirty mask and exact error/retry. A worker reading revision r acknowledges r only if its published artifact corresponds to r. If r+1 arrived, retain that obligation. Never advance a global completed cursor to the highest returned ID while earlier keys are pending. Independent keys continue when one entity fails.

Publish each bounded public shard with immutable manifest/hash/generation. The authoritative publication head must be a transactionally fenced Supabase refresh-state row or the existing serial publisher with a proved CAS contract; do not assume Edge KV supports CAS or immediate global visibility. A publisher commits the head only if its input revision/expected prior head still matches. A late older publisher cannot regress it. Edge KV/CDN holds the versioned immutable manifest and a propagated pointer; read-back and measured propagation/staleness bounds are separate from database commit. On mismatch/expired manifest, the existing server path remains authoritative. Retries reuse completed artifacts. Partition/provider/profile changes, manual corrections, supersession and withdrawal events all invalidate affected keys. Broad changes use a bounded registered cursor. Private/partner/student data never enter a shared public shard; server detail/publication/role checks remain authoritative. Keep G3 and current consumer holds. No read replica, new source pipeline or UI change is introduced.

## 10. Required validation, rollout and recovery

All cases below are **required implementation evidence, not tests claimed to have run in this documentation audit**. Reuse central G1/G2/G3/G4 guards; s1533 covers the new contract, not duplicate assertions of those guards.

| ID | Case | Required proof |
|---|---|---|
| C01 | Point and bounded-page lookup at realistic and 2×/10× ledger scale | Matched B-tree range/point plans, buffers, cold/warm p50/p95/p99, candidate examinations bounded; no whole-catalogue/window fairness scan |
| C02 | Millions of dirty/held rows, one executable key | Ready-index route and examined-row cap; cursor progresses without repeatedly scanning refusals |
| C03 | Clean complete row reaches freshness expiry with no new event | Existing freshness due path dirties only the affected field |
| C04 | Concurrent event arrives while revision r is settling | CAS retains r+1; no lost dirty bits |
| C05 | Backfill races event hooks and a broad source/profile change | No newer input overwritten, bounded fan-out and closed cohort watermark |
| C06 | Scheduled/manual/burst contend for same field through different lanes/sources | One current canonical resource claim; stale reports cannot clear the winner |
| C07 | Two planner creators see39/40; Controller fills many queue rows | Planner stays <=40 under its own allocator; Controller adds no plan slots |
| C08 | Country A flood and concurrent B/steady requests | Country/global concurrency, HTTP/DB limits and protected steady allowance hold; no country-budget borrowing |
| C09 | Bucket refill, backwards clock, queue high-water, retry and duplicate intake | Fixed-unit balances and idempotency; no negative tokens, double decrement or unlimited ready backlog |
| C10 | Parallel worst-case spend reservations and vendor timeout | Actual+reserved never exceed each applicable cap; uncertain charges stay reserved; one settlement |
| C11 | Adapter change/revocation after fetch before admission | Evidence retained; no stale canonical write or unqualified deterministic fallback |
| C12 | All capability modes and source/education/destination mix | Correct country/profile/scope; existing admission, human and activation restrictions retained |
| C13 | Expired leases with row contention and DDL/table lock |10 ms bounded slice/cancellation behaviour, timing and due backlog explicit; no claim of 10 ms scheduler cadence |
| C14 | Old worker heartbeat/success/failure/admit/ack after re-claim | STALE_CLAIM; newer lease, canonical values and refresh obligation untouched |
| C15 | Logical lease expires while physical vendor/container still runs | UNKNOWN_RUNNING capacity and uncertain spend retained; no extra physical launch |
| C16 | Worker hits soft deadline or crashes after paid answer | Durable checkpoint/answer replay, no blind re-bill, no orphaned active work |
| C17 | Lock inserted during vendor call; payload has one locked and one unlocked field | Serialisation proof and exact byte/value comparison; unlocked independent field succeeds |
| C18 | `all`/alias lock, different edition and coupled amount/currency | Original broad protection retained; coherent group hold, no whole-row freeze |
| C19 | SOURCE_BLOCKED and CHANGES_UNAVAILABLE due 30 days | One actual scoped probe; distinct change status; no false unchanged or extraction loop |
| C20 | Skipped/paused/no-credit/missing/late monitor check | Obligation remains due; no fictitious success/cost or duplicate/stale admission |
| C21 | Changed/unchanged/recovered/soft404/redirect/noURL outcomes | Exact source routing and immutable proof; discovery separate; no automatic canonical withdrawal |
| C22 | Infinite incoming deltas while a finite cohort drains | Burst still stops, checkpoint hands over to steady; held rows not called delivered |
| C23 | Physical stop succeeds but billing is unavailable | No idle worker kept alive; STEADY with independent UNCERTAIN cost retains reservation and later settles once |
| C24 | Refresh acknowledgements arrive out of order; public record withdrawn | Per-revision holes retained, immutable manifest/invalidation and server authority proven |
| C25 | Unknown mapping, disabled work control, unavailable signed route | Scoped fail-closed for new Controller work; unrelated qualified existing lanes continue |

Rollout is one dependency-coherent S1 change: exact live function checksums and caller inventory → additive internal schema/metadata/indexes → event capture and bounded backfill → common claim/report/fence and manual-lock guards → capability/bucket/dispatcher wiring → due/monitor/re-probe and revision refresh → exact-head independent QA and central guards → one final governed CI/rehearsal → serial deployment and verification. No auto-enable of country admission or new vendor monitoring is inferred from a migration pass. Activate only the exact already authorised qualified scope; no arbitrary overnight shadow delay.

Rollback stops new Controller admissions/claims for the changed scope, drains/stops actual workers, retains receipts/reservations/dirty revisions and restores captured handlers/config through the governed inverse path. A surviving old binary must not regain unfenced access to newly governed rows. Preserve additive state for replay; do not delete canonical evidence/locks, reset human decisions or reactivate retired cron. Procedures containing COMMIT and external vendor/container side effects are not transactional rollback rehearsals.

Acceptance requires correct source→record→admit→publish→consumer lineage, field-lock and country-negative cases, measured selection/reaper bounds, automatic finite burst handover, and **two completed unattended result-bearing cycles** with real gains or legitimate terminal no-evidence outcomes distinguished. Successful scheduler ticks, proposed rows and green CI alone remain insufficient. This audit makes no production mutation, starts no worker/monitor and incurs no paid acquisition.

## 11. Canonical records and Plane mapping

Canonical contract is this file, linked from RFC-0001, the [Master Plan](../CONTINUOUS-DELIVERY-MASTER-PLAN.md), [Operating Model](../AGENT-OPERATING-MODEL.md) and [Execution Register](../STUDYSEARCH-EXECUTION-REGISTER.md). Existing F-OPS.10–12 / F-OPS.13–21 retain programme acceptance; this is not a second plan or issue queue. The central s1533 claim and migration reservation are reconciled above the parent s1530, current main and live head immediately before publication.

The user clarified that “SSCPA” means the existing **SSCF** project. Primary mapping is **SSCF-9** (pipeline autonomy); related existing boundaries are **SSCF-1** (expired producer access), **SSCF-2** (D9/G3 consumer hold), and **SSCF-10** (scholarship evidence/adjudication regression fixtures). Preserve existing ownership and states; do not create another architectural issue if SSCF-9 can hold the references.

| Risk vector | Spec / design sections | Existing Plane mapping |
|---|---|---|
| Two-brain contention | s1533 C06/C07/C25; sections2/4/7 | SSCF-9 |
| Country starvation / burst handover | s1533 C08–C10/C22/C23; section5 | SSCF-9 |
| Adapter drift | s1533 C11/C12/C21; sections4/6 | SSCF-9; SSCF-1 access remains separate |
| Zombies / timeout cliffs | s1533 C13–C16/C23; section7 | SSCF-9 |
| Field manual locks | s1533 C17/C18; section8 | SSCF-9; SSCF-10 fixture evidence |
| Consumer contract and v7 refresh | s1533 C24; section9 | SSCF-9; SSCF-2 protected hold |

At initial audit access check, the available browser showed Plane's sign-in page; this is an authentication dependency, not a completed ticket update. The final Execution Register/M3 receipt must say whether an authenticated update/read-back actually succeeded. No guessed issue/account assignment or production-Done state is permitted.

## 12. Primary references

- [PostgreSQL 17 SELECT / SKIP LOCKED](https://www.postgresql.org/docs/17/sql-select.html): bounded queue selection and row-lock semantics.
- [PostgreSQL 17 client timeouts](https://www.postgresql.org/docs/17/runtime-config-client.html): statement and lock timeout boundaries.
- [PostgreSQL 17 partial indexes](https://www.postgresql.org/docs/17/indexes-partial.html): predicate-compatible index qualification.
- [PostgreSQL 17 transaction isolation](https://www.postgresql.org/docs/17/transaction-iso.html): concurrent lock/claim/canonical ordering must be proved.
- [Firecrawl monitoring](https://docs.firecrawl.dev/features/monitoring): known-page checks, check-level outcomes, discovery types and charging are distinct.
- [Existing queue/cron investigation](../nz-enrichment-brief/2026-12-02-work-queue-cron-untethering-plan.md), [s768 Ops design](../OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md) and the exact live definition md5s in section1.

## Independent design review receipt

The independent backend architecture reviewer accepted this package for **design publication** after correction of empty-page cursor loss, capability-revocation races, scope identity, P3 service starvation, cost/operational phase coupling and publication-head CAS. Final token-deduplication and lock-order clarifications were incorporated. All 25 runtime/scale/concurrency cases remain specified but unexecuted; no implementation, performance or production acceptance is implied.

## 13. Research qualification addendum — 2 December 2026

This section adds implementation requirements from the targeted live verification. [Audit results and C01–C25 disposition](../nz-enrichment-brief/2026-12-02-master-delta-gap-controller-audit.md#targeted-research-and-live-verification--2-december-2026) and [machine-readable evidence](../nz-enrichment-brief/2026-12-02-master-delta-gap-controller-evidence.json) preserve the observations. Live head was `20261211004000`; the proposed Controller objects and any overload of `security.work_queue_v1` were absent. No integrated Controller case was run. Independent QA accepted the research addendum for publication with no blocking inaccuracies; S1's exact-head integration and runtime qualification remain required.

### 13.1 Long-running workers: heartbeat availability is not write authority

`FOR UPDATE SKIP LOCKED` protects selection during a short transaction; commit releases those row locks. It does not fence later network results. Claim/reclaim allocates a monotonically increasing generation under the shared resource lock; every heartbeat, report, canonical write and refresh acknowledgement checks the same claim/generation, scope and live capability. Heartbeats extend only the current, still-unexpired lease and are bounded by maximum lifetime. A paused worker never revives an expired or superseded claim.

Run heartbeats through separate short database requests while awaiting network I/O. CPU-bound work must yield or move to a supported worker; an interval on a blocked event loop cannot renew a lease. Supabase background tasks can outlive the response only inside the host's CPU/wall-clock limits; neither a background timer nor `waitUntil` is durable recovery. An illustrative qualification case is a 90-second task with a 120-second lease and 20-second heartbeat, only if the actual host lifetime and configured soft/settlement deadlines allow it. These numbers are test parameters, not settings changes; the tighter existing 55-second chunk target still wins where applicable.

After acquiring the resource row/mutex, read the database wall clock for the expiry/capability check. `now()` is fixed at transaction start, so an admission that waited on another lock must not use an old timestamp to revive an expired right. Recheck at the guarded admission point in the same transaction, then settle atomically. The documented ordering defines when a write is authorised; a later expiry does not retroactively undo an already serialised transaction. Never hold an ordinary transaction open through a 90-second API call. Lost heartbeat or ambiguous cancellation stops new calls; physical-running and uncertain-cost obligations remain as specified in section7.

### 13.2 Index implication, dirty watermarks and the <2 ms target

Use explicit stored ready/dirty state on the indexed ledger row. A partial index can depend only on that table's immutable expressions: no join to manual locks/capabilities and no `now()` in its predicate. Time belongs in an ordered due column and the query bound, with a separate indexed freshness-expiry path. Cached executable masks are selection hints; admission still checks authoritative field locks, fences and capability. Source events atomically OR dirty bits and advance input revision. A consumer clears only the revision it actually processed; a newer event or an earlier unacknowledged key remains pending. Coalesce noisy events by resource and revision, bound fan-out and backfill, use fixed lock ordering and monitor dead tuples/autovacuum because ready-state transitions update partial indexes.

Claim WHERE clauses must imply the index predicate. Keep readiness constants literal where they define the partial index; parameterise lane/cursor/time values as appropriate. Qualification must exercise both custom and generic prepared plans used by the real caller; a parameterised state array can prevent a generic plan proving the required implication. `COALESCE(next_eligible_at, now())` and an extra `eligible` stage are not equivalent to the existing retry/deferred-only due index. An index scan may still visit every row in a lane before `WindowAgg` and Sort; a final LIMIT does not bound that work.

For actual caller SQL capture `EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON)`, exact role/config and inputs, rows examined/removed, sorts/windows, heap/buffer work, planning and execution separately. An outer Function Scan hides inner plans: inspect the vetted SELECT body or use an authorised nested-plan mechanism. Never ANALYZE a claim/report/dispatcher that writes or calls a vendor as a read-only measurement. The <2 ms goal is a qualification target for the defined bounded database selector, not a claim about RPC round-trip time. Prove populated/no-due/mostly-held distributions, backlog scaling and contention; an empty index read is insufficient. The sampled current RPC46.867 ms and body5.347 ms do not pass this target and are not percentile estimates.

### 13.3 Scheduler exclusion, silence and retention

pg_cron prevents overlapping runs of the same job ID, but distinct jobs/manual callers and asynchronously submitted workers need the existing shared exclusion/fencing contract. Use `pg_try_advisory_xact_lock` for a single transaction, returning a durable `skipped_overlap` reason when unavailable. Existing coverage/rollup procedures COMMIT between chunks, so a transaction lock would be released too soon. Preserve session exclusion across those chunks on their supported direct connection, with balanced unlock and termination recovery. Do not move a session-level lock onto a transaction-pooled RPC or acquire it repeatedly on a reused connection. Session locks survive rollback; no observed leaked lock is alleged by this audit.

Expected schedules and pause/dispatcher mappings must come from the existing registry, not only `cron.job WHERE active`. Track last scheduled start, successful DB tick, worker receipt/heartbeat, durable progress and next expected occurrence separately. A deleted/disabled schedule produces no new failure row; a monitor that itself stops needs the existing independent health route and its own stale signal. Respect weekly/monthly schedules and intentional flags. Current health already checks active-job staleness, and queue watch distinguishes some paused/dispatched routes; extend their missing-job and monitor-liveness coverage rather than create another cron.

At verification there were134 active jobs out of226, pg_cron1.6.4 in libpq mode, `cron.max_running_jobs=32`, `max_connections=120`, three superuser-reserved connections and `max_worker_processes=6`. Background-worker capacity is not the current cron execution limiter because that mode is off. Snapshot24 client backends is not a peak headroom guarantee. Bound concurrent DB calls plus application/admin/maintenance reserve; active schedule count is not concurrent execution count. Cron role postgres inherits120s statement timeout and no separate lock timeout; authenticated has8s, anon3s and authenticator8s statement/lock limits. Worker lifetime and individual recording requests need separate soft deadlines; definer roles do not by themselves establish an unlimited API envelope.

`cron.job_run_details` does not prune itself. StudySearch already has active `housekeeping-daily` at16:47 UTC, a3-day retention setting and a bounded delete path; the manual retention catalogue still describes7 days and needs reconciliation. The sampled table had152,520 rows,45,885 runs/24h and about73.97 MB allocated; its oldest row was3.31 days old before the next daily sweep. This is not proof of failed housekeeping. Its only index was runid; repeated per-job scans should be replaced by a bounded shared aggregation/watermark, with `(jobid,start_time DESC)` and a time-pruning access path evaluated against write cost. Preserve per-job last-run evidence independently before pruning histories for weekly/monthly jobs. No purge, new index or schedule was executed.

### 13.4 Crash-safe calls, global spend and retry identity

Extend existing durable attempt/evidence/spend records instead of adding another work queue. Before any paid request, atomically check and reserve the worst-case charge across the applicable global, vendor, purpose, country and cohort buckets. Use fixed integer monetary units and an explicitly registered budget window. Admission of distinct requests and settlement use the same budget lock order. `actual + outstanding reservations + proposed <= cap` must hold across all callers; a scoped provider-description advisory lock does not serialize another lane's global budget check. The verified US$10 AI setting is daily, not an established US$10 lifetime budget. Global AI guards currently use UTC while Portal embedding selection uses Melbourne midnight; pick and test the intended common bucket semantics without silently resetting open reservations or increasing authority.

Durably record the logical request ID, exact input/source/profile hash and reserved amount before the HTTP call. Keep the external idempotency key stable across retries of that same intent; record attempt and fencing generation separately. Same key with changed input is rejected. Vendor idempotency/deduplication must be documented for the actual endpoint and retention horizon. A local unique row cannot guarantee a vendor was not charged twice. If a crash occurs after remote acceptance but before response persistence and the vendor offers no idempotency or status lookup, retain `UNKNOWN` and its reservation; do not blindly issue the paid call again. Archive any late valid answer for replay under the current authorised fence. Persist response/usage/hash before canonical admission; settle spend exactly once under the request key, even if the stale worker cannot admit. Crash recovery after a durable answer reuses it without a new model call.

The existing provider-description route does serialize reservations and refuses an uncertain reservation; the shared AI ceiling guard and embedding selector inspect recorded spend, not a verified atomic platform-wide reservation total. US$10 configured and zero reserved provider-description reads in one snapshot do not pass concurrent accounting case C10. Prove all spend-producing routes and their existing policy exceptions before asserting global hard enforcement.

Use one retry owner with an absolute deadline/attempt budget; do not multiply SDK retries by dispatcher retries. For an eligible transient failure, full-jitter delay is `uniform(0, min(cap, base * 2^attempt))`, respecting Retry-After and the remaining job/lease budget. Persist `next_eligible_at`; do not sleep while holding a DB transaction or permit that should be released. Stable per-resource scheduled jitter can spread minute-boundary traffic. Deterministic source/identity/refusal/lock failures go to their exact existing holds; unknown paid outcomes go to reconciliation. Existing work backoff is exponential with a720-minute cap and no jitter in that shared helper; add jitter only through its governed owner, not ad-hoc timers.


## 14. As-built release reconciliation — 2 December 2026 16:20 AEDT

Checkpoint: `PC-20261202-1620-S1533-S1535-RECONCILE`. Source: [Pilot #1861](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1861), [Pilot #1862](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1862), [Admin #1527](https://github.com/msinghbs-ai/coursefinder-admin/pull/1527), S1-Build release receipt and Execution Register 16:20. Both Pilot PRs and Admin #1527 are merged. Live migration head and deployment/UAT are S1-Build's recorded observations, not a fresh independent runtime qualification. Design PR #1519 still needs S1-Build integration against current main. The earlier audit below/above remains historical, not current state.

| Slice | As-built and measured |
|---|---|
| s1533 / 20261211007000 | `pipeline.entity_completeness` intake seed 36,163 active courses; work-queue read model, per-country token buckets and capability certificates initially OFF until qualified, cohorts and fenced claims (STALE_CLAIM), shared per-course manual-lock/writer mutex. Reaper rehearsal 1.1 ms (<10 ms); rollup 45s budget / 75s finish-by (<120s ceiling); 55s stop-claiming for fee_ai, provider_description, enrich_ai. These are bounded slices, not a guarantee for every lane or a global budget-concurrency qualification. |
| s1534 / 20261211008000 | Missing Intakes Step 1 v3: provider evidence-location queue seeded 785 queued / 189 blocked (974 providers), absence classifier, 11,544 scoped courses before exclusions / 11,258 after; 26,771 undated/month-only active intakes are a separate scope. Admin Process results › Missing intakes by reason; Provider policies › Course start rules. Dedicated `pipeline.intake_offering_proposals` and existing guarded decision/apply route rather than widening the existing proposals constraint. Stored-document-first, then authorised Firecrawl with 60-credit request cap, no AI. Five per cent Layer 4 audit sample on eligible admission; no automatic provider activation. |
| s1535 / 20261211009000 | Worker v1.0.85, Pilot #1862: refused paid search becomes queued `resource_blocked`, next Melbourne-day retry, not permanent budget hold; eligible tier 0/1 legacy holds requeued. Parser v1.1 only recognises months adjacent to intake words; claimed count prevents duplicate accounting. Deploy 46812610418, security 46812613338, deployed UAT 46812856036 reported passed. |
| Portal | Signed-in live 1440px/412px acceptance reported: Search relevance caption, separate student-country evidence badge (India), no overlap or horizontal overflow, / focus, Down+Enter details, Esc close. Admin card/start-rule authenticated visual UAT remains open. |

**Pilot and operational diagnostics:** 15 providers out of queued: one proposal, 14 location_not_found (UNSW/Federation calendar periods without level/audience scope do not qualify). University of Newcastle had one zero_progress_stall/location_not_found with zero documents read in its lease; this is not a sixteenth pilot provider. Across all runs since deployment: 77 historical no_source/HELD:BUDGET_GATE runs (eligible tiers requeued), 37 parser_miss/location_not_found, 24 parser_miss/resource_blocked, 3 no_source/resource_blocked. Otago and Te Wānanga o Aotearoa remain tier-2/spend-policy holds. Queue snapshot: 685 queued, 58 queued resource_blocked, 39 done (38 location_not_found/1 proposed), 1 leased, 189 blocked source_policy_narrow, 2 blocked HELD:BUDGET_GATE. Request 88632f63 closed 16:11; 53 Firecrawl units (26 search, 27 scrape), 52,103 plan credits left, US$0 AI. No new spend authority.

**Protected decision:** University of Melbourne proposal 918c0116, stored evidence c2a517d4, international undergraduate Semester 1/February and Semester 2/July. Platform Admin approve/reject only via Provider policies › Course start rules. A proposal is not a dated intake or canonical admission. Verify approved decision → existing guarded writer → 5% Layer 4 audit sampling → canonical and consumer readback. Keep Rule B/next-start holds, D11, G3, all manual locks and qualification scope. Reported unchanged: 7,588 manual locks; 75 consumer functions; 136 active cron jobs, zero new (above warning 135, below ceiling 140); 1,989 pending Layer 4, none decided by this release.

**Deferred with owner S1-Build:** reader metadata v1 recorded versus v1.1 executed; reconcile run-table 43 versus vendor 53 credits (10-unit delta; no global accounting pass until reconciled); 50-row queue read p95 4.4 ms versus <2 ms target (claim 0.15 ms and point read 0.05 ms pass); refresh stale Drive Markdown copy of Master Plan in place via an authorised media-update route. Complete authenticated Admin UAT with an existing signed-in role. Preserve exact source binding and tier restrictions; no blanket requeue, budget rise, new cron/queue or additional writer.

**Acceptance boundary:** partial production implementation, not v7.1/GDAM full acceptance. Probe/spend/proposal/safety stages reported passing; admission/readback BLOCKED on the explicit Platform Admin decision. Maintain all C01–C25 integrated runtime tests, global atomic actual+reserved budget qualification, cross-lane capability/fence/lock tests, revision-safe canonical→v7 consumer refresh and two unattended result-bearing cycles. Passing local guards and one pilot proposal do not certify full autonomy. S1-Build owns generated TEST-REGISTER and all integration/release actions; existing main Master Plan, Execution Register and CURRENT-STATE already contain #1527 outcome. Merge/rebase #1519 with those current records rather than overwrite them.

## 15. OnDemand Rapid Admission amendment — 3 December 2026

Source: "StudySearch – OnDemand Rapid Admission Workflow v1.0" §10 (Platform Admin, 3 Dec 2026). Evidence: the AU5 direct-write pilot (Sydney, Adelaide University, Macquarie, UTS, Swinburne): 1,475 pages captured, 721 new 2027 international fees, 1,153 official links and 264 intake dates admitted through the normal catalogue triggers, and every fee read back in the Website API. This amends the contract; it is design only, and nothing here is built yet.

OnDemand is a **producer lane** under this contract. It adds no cron and no second scheduler.

| Element | How OnDemand uses it | Amendment |
|---|---|---|
| Fenced claim and reservation | One claim per run scope; the credit reservation comes from the OnDemand allowance (`ondemand_credits_per_day`), not the shared daily budget | None |
| Durable answer | The captured HTML and markdown with SHA-256, plus the parsed metadata | None |
| No database transaction across an external call | Capture and admit are separate steps | None |
| GDAM recheck at the writer | Done by the existing catalogue triggers | None |
| Source routing | The producer names an approved source per university and field | **Added to the admit checklist:** an approved `source_id` is required for consumer projection. A row the catalogue accepts without one is invisible to consumers (AU5: 342 courses for about an hour). |
| Identity proof | The CRICOS code seen on the captured page | **Added as an identity basis:** `cricos_code_on_page`, with the evidence ID |
| Acceptance | Read back through the consumer API | **Added as the final state:** "consumer outcome verified" after "canonical committed". A run is complete only when the read-back passes. |
| View recipes | How each university shows its international view (cookie, localStorage plus reload, click, URL segment, actions) | **Added (design only):** a `provider_view_recipes` registry. A recipe is data, versioned and tested on one sample course; it is never code. |
| Trigger | An Admin request from the UI: a deliberate, separately gated step | **Added:** OnDemand is an allowed initiator under the Immediate Live Activation rule. It never starts on its own schedule. |

Rules carried with the amendment:
- OnDemand writes only through the normal catalogue writers and triggers.
- It never overwrites a manual lock or another owner's claim; it reports both.
- Silent no-ops (locks, fences, guards) are counted in the run report.
- Runs are bounded: capped concurrency, checkpoints, skip completed items, and a stop flag. They are also subject to the database load gate (P0 INCIDENT 20261203-1014).

Design additions (Platform Admin, 3 Dec 2026 11:51):
- **Official fee-schedule PDFs are a first-class source.** A university's official international fee schedule (PDF), matched to a course by CRICOS code (title match as the fallback, held for review), is a source alongside the course page. It carries its own approved `source_id`, evidence (file hash, page and row quote) and edition year. Where both exist for the same year, a disagreement between the schedule and the course page is held for review, never auto-chosen.
- **A per-university academic calendar step.** A course page that names an intake by period ("February", "Autumn Session", "Semester 1") is dated from that university's approved academic calendar for 2027. The period name maps to the calendar's start of that period for the intake year. Rule B stays as it is: a day is never inferred from a month alone; the calendar provides the day.
- **Course-length rule for fees.** A fee stated as a "first-year fee" (or an annual fee) on a course shorter than one year is a whole-course fee, not an annual one: the basis is recorded as total for the course. This is decided from the course's own duration; with no duration held, the fee basis is held rather than guessed.

Lessons L35 to L42 from the AU OnDemand pilot (fee period, VET rows in university lists, proof by source authority, no Layer 4 side-effect closure, metered spend, not-published read-back, checked storage writes, year-anchored patterns) are listed with their contract additions in `V7.1-GDAM-INTEGRATION-DESIGN.md` §8; their qualification cases are mapped in `../ondemand/ONDEMAND-ENGINE-DESIGN.md` §8 (proposed C26 to C32).

## 16. Stage 1 build: capture before cutover (s1562 and s1563, 3 December 2026)

Platform Admin direction 3 Dec 2026 13:15 AEDT, Stage 1 (v7.1 item 2). Built by S1-Build; nothing is switched on (maintenance pause window 2d8fc3ee stays on; activation is not approved).

| Part | What it does |
|---|---|
| Material-only capture | `course_fees` and `course_intakes` capture triggers mark the ledger only when a material column changes (fees: course, type, audience, year, amount, currency, basis, status; intakes: course, label, year, start, deadline, status). A no-op write marks nothing (§3.3.4). |
| Fee scope v3 | The fee scope is fee type, audience and fee year. Amount, currency and basis are the field bits (1, 2, 4), so a missing next-year fee is a ledger row, not an absence. Scope v1 and v2 rows (162,971) move to domain `fees_v2_retired`: inert, nothing deleted. |
| Source events | New stored evidence on a bound course page marks that course's next-year international tuition and its intakes dirty (two bounded upserts). |
| One mask computation | `security.mdg_fee_masks_v3` and `security.mdg_intake_masks_v1` compute applicable, verified, fresh, locked (manual locks) and Layer 4 masks; `security.mdg_completeness_settle_v2` sets them with ready under the same C04 revision CAS (settle v1 unchanged). |
| Evaluator | `security.mdg_evaluate_v1(domain, limit)`: bounded, `SKIP LOCKED`, settles each key at its own revision. No dispatcher calls it until activation. |
| Keyset backfill | `security.mdg_backfill_v1(domain, after, limit)` inserts missing keys already evaluated (set-based) and never overwrites an existing key. Capture was live before the backfill (§3.3.5). |

Rehearsal on live data (rolled back): both parts together in about 36 s; released as one migration (`20261213030000`), because the pull request gate dry-runs each file on its own. Ledger after: fees 115,588 keys (25,753 ready), intakes 36,163 (27,271 ready). Fixtures: no-op write marks nothing; a material change marks and bumps the revision; the evaluator settles it; source events mark both domains; a stale settle loses to a newer event (C04); set-based backfill equals the per-key mask functions (0 mismatches in 2,000 fee and 2,000 intake keys); next-year tuition verified 5,529 = catalogue 5,499 international + 30 not flagged international (the other 20 catalogue courses are inactive). Plans: the ready page read uses `entity_completeness_ready_due_idx` in both custom and generic plans (about 15 ms); the dirty read uses `dirty_due_idx`, the freshness read `freshness_due_idx`. The legacy selector is unchanged until Stage 2.

Data review item: 30 active courses carry an active international tuition fee but are not flagged open to international students; their ledger key is held not applicable.

## 17. Stage 2 build: one contract for the affected callers (s1564 and s1565, 3 December 2026)

Platform Admin direction 3 Dec 2026 13:15 AEDT, Stage 2 (v7.1 item 3). Nothing is switched on.

| Caller | Contract now |
|---|---|
| Governed work (Run now today; the OnDemand engine and the native writer next) | `security.mdg_governed_begin_v1(owner, courses, domains, capability)`: the capability certificate when named (OFF refuses: C12, C25), the fence of each course and domain, the transaction marked governed. `security.mdg_present_v1` presents the fence in a worker's later transaction; `security.mdg_fence_heartbeat_v1` (and `public.svc_mdg_fence_heartbeat_v1`) renews it and withdraws stale claims; `security.mdg_governed_end_v1` settles it once. |
| Write fence on `course_fees` and `course_intakes` | In a governed transaction a write that presents no claim for its course raises `UNFENCED_GOVERNED_WRITE`; a stale claim raises `STALE_CLAIM` (C14). Other writes (the AU5 OnDemand pilot, existing jobs, a person's edit) are as before: held only while another owner holds the course, and each hold is counted in `pipeline.mdg_fence_events`. |
| Manual locks and writers | The entity mutex has 256 stripes per entity type. Lock changes take it exclusive; `security.manual_fact_guard` takes it shared, then reads the locks with a fresh snapshot (C17). A lock on `all` holds every field and `fees` holds tuition (C18). |
| Reports | A work item under governor contract `mdg-v1` reports only through `security.mdg_work_report_v1` with its current claim and generation; any other report is `STALE_CLAIM` and changes nothing. Legacy items report as before. |
| Spend (C10, C23, L39) | `pipeline.spend_reservations`; `security.spend_reserve_v1` reserves the worst case before the call (the existing `svc_fc_spend` rules; for on-demand work the request's `credit_cap` and the daily `ondemand_credits_per_day` allowance, counting outstanding reservations) and records it as the usage row; `security.spend_settle_v1` settles once at the actual charge, or keeps an unknown charge reserved as uncertain. Every spend decision takes one root lock first. Ad-hoc on-demand requests opened by a person or a Claude session keep the 12 Nov 2026 rule on the existing path. |
| Dispatcher handshake (C15) | `pipeline.mdg_dispatch_receipts`: prepare (one-time token, hash kept, one live launch per job), confirm within the lease, finish once; stale receipts are reconciled by the next prepare of that job. No new scheduler. |

Fixtures on live data (rolled back) G1 to G9 pass: legacy write unchanged; governed claimed write; unfenced governed write raises; old heartbeat and old write stale after a re-claim; legacy write held while another owner holds the course and counted; an `all` lock holds tuition while an independent field proceeds; governed reports refused without the current claim; request cap, daily allowance, idempotent repeat, uncertain then settled once with the usage row corrected; one live launch per job, bad token refused, confirm and finish.

## DR-1 Execution substrate: container for long-running and CPU-heavy work, no gate, idle shutdown 5 min; Edge thin dispatch; durable leased work rows; run-id correlation; response harvest

**Major design revision DR-1** to v7.1 and GDAM. Platform Admin direction, 3 December 2026 16:21 AEDT. Built the same day by S1-Build: Pilot s1577 to s1580; admin #1565 to #1567.

**Why.** In the 24 hours to 16:25 AEDT:
- 313 edge requests were killed by the per-worker CPU limit (HTTP 546, "CPU Time exceeded"). 236 of them were coverage-sweep, and 203 died together with others in one shared worker.
- process_run_outcomes recorded 25 of the 236 coverage-sweep kills.
- 24 requests hit the 150-second idle time-out at 10:07:57, just before incident 20261203-1014.

Supabase Edge enforces CPU per worker, so one heavy request kills every request and every waitUntil task in that worker. Self-chained jobs then vanish without a trace.

**What changes.**
1. **The container does the parsing.** The reader container (Cloudflare `studysearch-reader-burst`, a Durable Object per slot, 16 slots) runs all on-demand parsing: fields-v1, pdf-tables, calendar-v1, crawl-page and reparse.
   - The ondemand domain has no route switch, budget gate, yield breaker or activation step. Cloudflare stops an idle container after 5 minutes. A soft spend alert (`reader_spend_alert`) warns and never blocks.
   - Kept, because they are audit and not gating: every job and item (`pipeline.reader_jobs`, `reader_job_results`), checkpointed Durable Object execution, per-item idempotency (repeats counted), signed callbacks and spend recording.
   - Kept for safety: the platform kill switch `cloudflare_reader.on`.
   - Callers submit with `public.svc_ondemand_submit_v1` and follow progress with `public.svc_ondemand_jobs_v1`.
   - Firecrawl fetching stays with the caller and is metered against D6 (6,000 a day OnDemand, 2,000 platform).
2. **Edge is thin dispatch.** Edge claims, signs, dispatches and records. There is no new self-invocation fan-out and no full-DOM parsing on Edge (spec s1579). `layer1-operations-control`'s continuation fetch is recorded debt.
3. **Durable leased work rows.** Every edge call made through `svc_pilot_submit_nonce` gets a `pipeline.edge_invocations` row with its x-run-id, lease, attempt and outcome. A call with no answer past its lease is `killed_by_runtime`. A function marked `retry_on_kill` is retried with backoff.
4. **Run-id correlation.** The x-run-id goes on every nonce call and is logged as the first line. `pipeline.edge_runtime_kills_v1` joins kills to their lane or rule run.
5. **Response harvest.** Job `edge-response-harvest` runs every minute. It reads every answer before `net._http_response` drops it, runs the lane and rule outcome collector, raises a per-function `edge_runtime_killed` alert, and feeds the ops pulse's `edge_runtime` section.
6. **Releases keep keys.** A reader container release no longer rotates its keys unless asked (s1578). A forced restart is an explicit, signed action (s1580).

**Lessons** L47 to L50 and **cases** C33 to C36: see `docs/platform/ENRICHMENT-LESSONS.md` v1.8.

| Case | Test |
|---|---|
| C33 | A forced worker kill mid-chunk leaves a recorded failure and a retry |
| C34 | A 546 joins to its run |
| C35 | No item stays running past its lease |
| C36 | A container job resumes after a restart without repeats |

## 18. Stage 5 completion, governed writers and the D19 backend (s1594, s1595; 4 December 2026, overnight brief WP5)

**C21 source routing** (`security.mdg_source_outcome_v1`): one actual source check of one completeness key is routed and proven in `pipeline.source_check_outcomes` (immutable). changed or recovered with new stored bytes → READY (holds lifted, fields marked dirty for the existing evaluation); unchanged → UNCHANGED_EVIDENCE only with a comparable baseline of the same hash, otherwise CHANGES_UNAVAILABLE (no false unchanged); challenge or blocked → SOURCE_BLOCKED; soft-404 and redirect → CHANGES_UNAVAILABLE, never fingerprinted as the provider's content; no URL → NO_URL_CRAWL_REQ, a discovery obligation with no substitute binding. It never writes a canonical row.

**C19 re-probe**: each held route opens one obligation in `pipeline.source_probe_obligations`, due after `mdg.source_reprobe_days` (30). `security.mdg_source_probe_due_v1` claims each due obligation once (clock injectable for proof); only the key's next actual outcome closes it, so a skipped or failed probe leaves it due.

**C22 finite burst** (`pipeline.mdg_bursts`, `pipeline.mdg_burst_cohort`): `mdg_burst_start_v1` closes a cohort at its watermark (`mdg.burst_cohort_max`); `mdg_burst_step_v1` counts that cohort only (new deltas never join), delivered only when settled verified, held when locked, in Layer 4 or source-held; the burst ends drained or at `mdg.burst_max_minutes`, handing the rest to steady state with a checkpoint. One draining burst per domain and country.

**C24 refresh revisions** (`pipeline.refresh_revisions`, `pipeline.refresh_manifests` immutable, `pipeline.refresh_heads`): each input revision keeps its own pending or acknowledged state; an acknowledgement names its revision and stores an immutable manifest; the head moves forward only under a generation compare-and-set, so a late older acknowledgement is kept out and earlier holes stay pending; a withdrawal is a new revision with its own manifest; `security.refresh_public_head_v1` is the server's authority. These are callable contracts; wiring the existing v7 publisher to them is part of the Stage 6 cycle (plan: `docs/platform/2026-12-04-gdam-stage6-two-cycle-plan.md`).

**C07**: `security.enrich_plan_auto_v1` locks its control row before counting open plans, so concurrent creators serialise and the cap holds.

**Governed writers (WP5.5)**: `security.reader_job_admit_fees_governed_v1` and `security.intake_dates_apply_governed_v1` claim the courses with `mdg_governed_begin_v1`, write only claimed courses (the write-fence trigger raises `UNFENCED_GOVERNED_WRITE` otherwise) and release with `mdg_governed_end_v1`. The OnDemand run path already writes through its run fence (`svc_ondemand_admit_v1` → `native_fee_admit_v1`). The Stage 2 fence covers fees and intakes; AER, scholarships and descriptions have no fence key yet.

**D19 backend (WP5.6; screens parked)**: `public.admin_mapping_modules_v1` (`versions`, `compare`, `activate`, `rollback`) over `security.mapping_module_*`; state in `pipeline.mapping_module_state`, audit in `pipeline.mapping_module_activations` (immutable). Activation and roll-back are Platform Admin only; activation is refused while the legacy adapter still admits the module's field unless the same audited step switches it off; a version is `active` while any module uses it and `uni_adapters.mapping_version` follows. Nothing is activated by the migrations.

Migrations `20261213060000_cf247_s1594_stage5_c21_c22_c24` (pre-check `enrich_plan_auto_v1` 5f2209dd) and `20261213061000_cf247_s1595_governed_writers_d19_backend`. Spec `cf-247-s1594-s1595-stage5-governed-d19-contract`. Qualification: rolled-back probe on live (results in the S1-Build morning report).

## 19. Write fences for AER, scholarships and descriptions (s1598, Platform Admin D34, 4 Dec 2026)

- Keys `course:<id>:<domain>` and `provider:<id>:<domain>` (`security.mdg_fence_key_v2`); domains aer, scholarships, descriptions.
- `security.mdg_write_fence_trg_v2` on `catalogue.course_entry_requirements` (course, aer), `catalogue.provider_entry_matrix` and `catalogue.provider_qualification_requirements` (provider, aer), `scholarship.scholarships` (provider, scholarships), and the description column of `catalogue.courses` (course) and `catalogue.providers` (provider), only when the description changes.
- The same rule as Stage 2: a presented claim must be current (`STALE_CLAIM`); a governed transaction writing an unclaimed key raises `UNFENCED_GOVERNED_WRITE`; any other write while another owner holds the key is not applied (a row is skipped; on courses and providers only the description is kept) and is logged in `pipeline.mdg_fence_events`. With no claim held, writes go through as before.
- Claims: `security.mdg_fence_claim_entities_v1` and `security.mdg_governed_begin_v2`; release with `security.mdg_governed_end_v1`. Stage 2 functions and the fees and intakes trigger are unchanged.
- Proof (rolled back on live, run 47195326884): another owner's AER write 0 rows; unclaimed governed write raised; claimed write 2 rows; wrong generation raised STALE_CLAIM; description kept under another owner's claim; scholarship write 0 rows; 34 fence events logged.

## 20. Stage 6 fixes before cycle 2 (s1601, 4 Dec 2026; Platform Admin 10:51 item 1)

Cycle 1 did not count: it ran no burst, no source outcome and no refresh revision. These five changes close that.

| Fix | What changed |
|---|---|
| (a) Unchanged fee | `native_fee_admit_v1` writes nothing when a live fee has the same amount, basis, year, audience and type; the row counts as `unchanged`. Rehearsal: Sydney job 749c938e re-admitted gives 203 unchanged, 0 new rows (cycle 1 had superseded 349 rows with identical ones). |
| (b) Read-back | `fee_readback_v2` asks the consumers. Website v3 (`website_v3_course`, country IN) and Zoho v3 (`zoho_v3_course`) must both show the fee's year and amount. Writers read back up to `gdam.readback_consumer_sample` (50) admitted values a call. The consumer functions are only read (G3). |
| (c) Publication | `gdam_publish_v1`: each changed course gets a refresh revision. The search document writer refreshes it under its one writer lock, and each revision is acknowledged with a manifest of the document the consumers read. When the writer is busy, the revisions stay pending and the courses are queued. |
| (d) Container intakes | `reader_job_admit_intakes_governed_v1` admits a dated intake read on the course's own page (bound, its own CRICOS code), when the university's intakes module is active. A date already live is `unchanged`. Rule B: a month-only reading takes its calendar date only when that date falls in the stated month; otherwise it is held (`rule_b_month_differs`). Read back through `intake_readback_v1`. Rehearsal: Murdoch job 94109112 gives 28 admitted, 218 unchanged, 16 courses published (16 revisions acknowledged, 16 heads advanced), 28 of 28 shown by both consumers. Adelaide job 2595ea00 gives 139 unchanged, 114 held by Rule B (the page says July; the calendar's Semester 2 starts 2 August), 8 without a date. |
| (e) Controller path | `mdg_cycle_start_v1(universities, reason, [reader version], [country])`: one burst per domain over those universities' keys (`mdg_burst_start_v2`), and one actual source outcome per key from its bound stored page (`mdg_source_outcome_v1`; `no_url` when there is none). One container job is submitted for the READY keys' pages, with each university's active module mapping, optionally pinned to a build (`fields-v1@<build>`). `mdg_cycle_admit_v1(cycle)`, once the jobs are done: governed fee and intake admission, publication, consumer read-back, then a burst step. Any admitted value the consumers do not show holds the cycle (`HELD:WRONG_WRITE`). `mdg_cycle_step_v1(cycle)` steps the bursts until they end. Each cycle is a row in `pipeline.mdg_cycles`. |

Migration `20261213065000_cf247_s1601_stage6_fixes_unchanged_readback_publish_intakes_cycle` (pre-check `native_fee_admit_v1` md5 347d735d). Spec `cf-247-s1601-stage6-fixes-contract`. Cycle 2 still waits for the Platform Admin (PA-008).

## 21. Held fee schedules can be dry-run before they are made active (s1602, 4 Dec 2026; Platform Admin 10:51 item 3)

- Fees & Intakes registers a new schedule as `held` for S1 to qualify. Until now the fee-schedule ETL received only active registrations, so a held one could not even be dry-run. `public.svc_fee_schedule_registrations_v2(p_include_held)` returns held registrations flagged `held`. fee-schedule-etl v0.9.8 asks for them in `dry_run` only. `apply` still reads the active-only register and refuses a held registration.
- Rules applied to every parsed schedule before preview or apply:
  - a fee per session, semester or trimester is annualised with the registration's `periods_per_year` (UoW and VU: ×2);
  - a row printing a range of fees is skipped (VU 064447F);
  - a code listed with different fees is skipped entirely, for a person to decide (research areas under Wollongong 092064M; the WSU 041109C pattern).
- A registration becomes active only after its dry run is checked against the live fees and the course pages. The v1 rows it supersedes (uow_intl_2027, vu_intl_2027) are then set to `retired`; nothing is deleted.
- Migration `20261213066000_cf247_s1602_fee_schedule_registrations_held_dry_run`. Spec `cf-247-s1602-held-schedule-dry-run-contract`.

## 22. A cycle keeps a value written after its reading (s1604, 4 Dec 2026; Platform Admin 14:17, D40)

- Under D40, the pilots write their fields directly again (reversible and logged), and Coordination validates afterwards. A cycle must never overwrite such a value.
- `reader_job_admit_fees_v1` passes each reading's time (`read_at`, when its result was recorded). In `native_fee_admit_v1`, when a live fee of the same course, year, audience and type was written or changed after `read_at`, the reading writes nothing and counts as `unchanged` with reason `newer_value_kept` and that fee's id. The cycle report (`mdg_cycle_admit_v1`, the fee counts) shows them.
- Intakes need no change: the container intake writer only adds a date that is not live, and never changes or replaces an existing row.
- Rehearsal: a reading dated before an ANU 2027 fee, with a different amount, gives `unchanged:newer_value_kept` 1 and writes nothing.
- Migration `20261213067000_cf247_s1604_cycle_keeps_newer_values`. Spec `cf-247-s1604-cycle-keeps-newer-values-contract`.
