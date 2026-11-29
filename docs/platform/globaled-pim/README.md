# globalED PIM — architecture evolution and current design

**Internal architecture:** globalED PIM  
**Customer-facing platform:** StudySearch (formerly CourseFinder)  
**Current target:** v7.0, 29 November 2026 AEDT  
**Status:** Versioned architecture rationale and history, not a new implementation mandate. The approved [Master Plan §6](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#6-global-autonomous-pim-approved-design-and-development-entry-point-platform-admin-25-nov-2026-1842-aedt), [Agent Operating Model](../AGENT-OPERATING-MODEL.md), [Feature Acceptance](../STUDYSEARCH-FEATURE-ACCEPTANCE.md) and [Execution Register](../STUDYSEARCH-EXECUTION-REGISTER.md) remain authoritative.

[Original illustrated nine-page PDF](globalED-PIM-Architecture-Evolution-v7.0.pdf) · [Platform Admin naming/versioning decision](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7250517032)

The architecture version numbers below are retrospective logical milestones, not historic software release, migration or document version numbers. The diagrams are reconstructions from dated design and implementation evidence, not claims that all boxes were deployed together on the indicated dates. v6.0 is the approved baseline; v7.0 is the present target refinement, not an accepted production state. This document consolidates the 28 November M3 architecture rationale and the 29 November illustrated evolution into repository-maintained source. Drive copies are convenience mirrors only.

## Evolution at a glance

| Architecture | Period | Design shift |
|---|---|---|
| v1.0 | 11 Aug 2026 | Register-first pilot |
| v2.0 | Aug–Sep 2026 | Layered evidence, interpretation and review |
| v3.0 | 1–20 Oct 2026 | Multi-country identity and quality gates |
| v4.0 | 21 Oct–10 Nov 2026 | Field-gap planning and recovery |
| v5.0 | 11–24 Nov 2026 | Governed runtime and shared execution |
| v6.0 | 25 Nov 2026 | Approved Global Autonomous PIM design |
| v7.0 | 26–29 Nov 2026 | Record-centric, evidence-driven globalED PIM |

## v1.0 — Register-first pilot (11 August 2026)

```mermaid
flowchart LR
  A[AU CRICOS regulator CSV] --> B[Layer 1 qualified import]
  B --> C[Supabase canonical providers and courses]
  D[Admin dry-run and guarded import] --> B
  C --> E[Cloudflare UI and search]
```

**Intent:** establish trusted Australian provider and course identities before enrichment. The initial source adapter, guarded ingestion and asynchronous tracking established the foundation; the Layer 1 runtime moved to Supabase Edge Functions, leaving Cloudflare to deliver the static SPA.

**Lesson:** an official register establishes existence and identity. Provider websites enrich known records; they must not silently invent identity. This pattern is retained across destination countries.

Evidence: [Pilot initial commit, 11 August](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/7cc17c247492aebadd384a0f62fabd604145f993), [CRICOS adapter](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/3ab609cf5bc86e87b6d24357050c4989461666f2), [Supabase execution #8](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/8).

## v2.0 — Layered evidence and review (August–September 2026)

```mermaid
flowchart LR
  L1[Layer 1: register identity] --> L2[Layer 2: first-party evidence and rules]
  L2 --> L3[Layer 3: governed AI interpretation]
  L2 --> L4[Layer 4: admission and review]
  L3 --> L4
  L4 --> C[Canonical catalogue and publication]
  E[(Stored source evidence)] --- L2
  E --- L3
  E --- L4
```

**Intent:** supplement regulator facts with official source details, preserve evidence and constrain automated interpretation and human corrections. Introduce Layer 1–4 operational visibility, bounded admission and controlled consumer delivery.

**Lesson:** evidence, interpretation, admission and publication are distinct outcomes. A source capture or model answer is not a canonical fact. Layers remain useful as provenance and decision stages; not every record needs to pass through four independent systems.

Evidence: [21 August governed operations console](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/848e302b19186cb0a751f74f23f06a244c5b0b2d), [Layer 3 interpreter](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/d71f0ec236358eeae858007c682424c798c23eb6), [candidate-bound tuition validation #99](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/99), [September governance entry](../../../PROJECT_INSTRUCTIONS.md).

## v3.0 — Multi-country identity and quality gates (1–20 October 2026)

```mermaid
flowchart LR
  AU[AU / CRICOS] --> I[Provider and course identity]
  NZ[NZ / NZQA] --> I
  CA[CA / local programme identifier] --> I
  I --> P[Own official course page]
  P --> Q[Country, identity, audience and scope qualification]
  H[Human correction / deliberate removal] --> G[Protected admission and locks]
  Q --> G --> C[Canonical and eligible consumers]
```

**Intent:** scale across country-specific registers and provider sources while protecting course identity, international applicability, and deliberately corrected values. The October bulk interventions stabilised incorrect bindings, wrong audience pages, skipped adapter reads and repeated 404s.

**Lesson:** wrong page, wrong audience, absent source and unavailable value are distinct problems. Country and registration scheme are independent dimensions. Locks protect legitimate human intent, but must not permanently compensate for technical defects once qualified replacement exists. Keep removed-value protections; never retire locks based on age or matching URL alone.

Evidence: [country-specific rules #223](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/223), [international view #318](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/318), [data pipeline operating model](../DATA-PIPELINE-OPERATING-MODEL.md), [manual-lock assessment and original audit reasons](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7249706377).

## v4.0 — Platform-led enrichment and recovery (21 October–10 November 2026)

```mermaid
flowchart LR
  A[Field register and gap queue] --> B[Enrichment planner]
  B --> C[Existing worker lanes]
  E[(Stored evidence)] --> C
  C --> D[Validation and admission]
  D --> F[Canonical outcomes]
  F --> M[Health, yield and failure diagnosis]
  M -->|Qualified retry or refresh| A
  M -->|Protected hold| H[Existing human review]
```

**Intent:** let the platform identify what work is necessary, plan eligible provider and field work, and recover from failure rather than depend on manual prompting. Standing field-gap queue, per-university plans, cost/yield controller, job outcomes and recovery knowledge were introduced incrementally.

**Lesson:** a successful scheduler run can still be empty, starved or stalled. Count real canonical movement and preserve failure reasons; isolate a single failed record rather than roll back unrelated work. Do not reread unchanged evidence with the same failed method.

Evidence: [field gaps #610](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/610), [enrichment plans #613](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/613), [self-healing #825](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/825), [cost and yield #827](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/827), [recovery knowledge #870](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/870), [planner no-op #998](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/998).

## v5.0 — Governed runtime platform (11–24 November 2026)

```mermaid
flowchart TB
  G[Control plane: registered components, roles, route policies, budgets, audit]
  P[Planner and scoped on-demand requests] --> D[Shared dispatcher and registered lanes]
  D --> R[Qualified rules, PDF and AI readers]
  E[(Original evidence and lineage)] --> R
  R --> A[Shared validation and admission]
  A --> C[Typed canonical data]
  C --> S[Frozen live consumer contracts / next API version]
  G -. governs .-> P
  G -. governs .-> D
  G -. governs .-> R
  G -. governs .-> A
```

**Intent:** use a common execution and control plane rather than bespoke operational machinery for each field. Unify scheduling and on-demand controls, store and reuse evidence, qualify readers and model routes, measure real billed inputs and outputs, protect consumer contracts.

**Lesson:** shared runners and budgets require measured, coordinated capacity; an isolated lane must not starve other lanes. Qualification is not activation. Use domain-specific typed semantics with shared technical execution; do not introduce arbitrary SQL/code execution from runtime settings.

Evidence: [shared source-to-published design](../SHARED-SOURCE-TO-PUBLISHED-ENRICHMENT-DESIGN.md), [queue, lane and on-demand design](../OPS-QUEUE-LANE-CONTROL-AND-ON-DEMAND-RUNS-DESIGN.md), [worker v1.0.0 #1150](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1150), [UnoPim lessons status](../UNOPIM-LESSONS-LEARNED-STATUS.md).

## v6.0 — Global Autonomous PIM approved baseline (25 November 2026)

```mermaid
flowchart LR
  S[Field state: applicability, completeness, freshness, source finding, hold]
  S --> P[One gap scan and planner]
  P --> R[Read and qualify]
  R --> A[Admit verified successor atomically]
  A --> C[Publish and read back consumer]
  C --> M[Measure outcome and refresh due date]
  M --> S
  R -->|Insufficient evidence or protected hold| H[Existing reason / Layer 4]
  H -->|Eligible recovery| P
```

**Intent:** make every applicable field self-maintaining on the eight approved shared interfaces in Master Plan §6: applicability; field state; planner step; replacement guard; delivery read; request scope; AI telemetry; control and audit. Retain one planner, one standing gap mechanism and Data Delivery in existing Operations.

**Lesson:** field state is not job state. A valid protected value contributes to coverage. A verified successor must be admitted atomically before old valid evidence is superseded; refused replacement records a hold. A second-cycle check flags, never restores invalid or protected records automatically.

**Status:** approved and closed design at 18:42 AEDT on 25 November, not end-to-end production sign-off. The proposed separate Intake engine and competing dashboard were retired from design, never built.

Evidence: [Master Plan §6](../CONTINUOUS-DELIVERY-MASTER-PLAN.md), [F-OPS.13–21](../STUDYSEARCH-FEATURE-ACCEPTANCE.md), [Data Delivery #1659](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1659).

## v7.0 — globalED PIM: evidence-driven, record-centric autonomy (26–29 November 2026)

```mermaid
flowchart TB
  G[Governed control plane: field metadata, roles, scope, budgets, holds, audit]
  O[Official registers, websites and PDFs] --> E[(Versioned evidence store)]
  DOT[Institution-level evidence packages] --> E
  E --> R[Qualified deterministic / PDF / approved AI readers]
  R --> V[Identity, audience, applicability and evidence validation]
  V --> W[Controlled canonical replacement]
  V -->|Genuine exception| H[Existing human review / protected hold]
  W --> C[Typed canonical provider, course, award and field records]
  C --> P[Eligible Website, Zoho and Portal delivery]
  P --> M[Monitor actual field and consumer outcomes]
  M --> D[DR-19 diagnosis, existing planner and qualified recovery]
  D --> K[Existing remedy knowledge and measured learning]
  K -->|Authorised runtime remedy| R
  D -->|Eligible new or changed source| E
  G -.-> R
  G -.-> W
  G -.-> H
  G -.-> D
```

**Intent:** continuously maintain trusted education records across markets with minimal human intervention for routine operations. Reuse the approved v6.0 interfaces and existing architecture. DR-19 diagnostics, stored-evidence processing, institutional acquisition, safe replacement and qualified recovery connect the existing components into a closed feedback loop. Genuine technical defects go to engineering once, not into repeated record-specific PRs.

**Record-centric architecture rationale (28–29 November):**
- Data model defines entities, typed attributes, relationships, country-neutral identity and applicable grain. Workflow defines field state and permitted transitions. Pipeline acquires, interprets, validates and admits evidence. Jobs execute bounded work, not business semantics. Policy controls security, scope, evidence, admission and publication.
- Retain Supabase, Cloudflare, canonical data, existing field/component/policy registers, existing evidence and audit, and governed consumer APIs. AtroCore, UnoPim and Pimcore illustrate configurable entity, completeness and channel patterns; they are conceptual references only. Their adoption is parked; no replacement database or platform is proposed.
- One shared lifecycle: identify applicable gaps, reuse stored source where possible, extract typed candidates, prove meaning and scope, admit via authorised writer, publish if eligible, monitor freshness and consumer feedback. Resume at the actual failed stage. DOT packages use supported evidence intake and validation; prepared or received data is not admitted data.
- Country and regulator are separate references. Model provider, course, offering/campus, AER, ELR, tuition, intake, award and applicability as typed entities; do not require CRICOS outside its jurisdiction. Preserve year, currency, audience, campus, load, basis, components and provenance. Unknown is not zero; registered total is not tuition; no unsupported annualisation or implicit AUD fallback. GBP/EUR compatibility tests are not country activation.
- Runtime-first: use existing authorised configuration, evidence registration, qualified reader/model profiles, bounded worker settings, permitted retries and admission routes. Engineering releases remain mandatory for genuine engine, schema, security and consumer-contract changes. No arbitrary runtime code, second scheduler, competing queue or unnecessary PR.
- Operational UI: retain existing Overview/health, Catalogue, Data Delivery, Review, Operations, Integrations, Settings and Guide surfaces. Show field value, provenance, applicability, freshness, hold and next action at record grain. Technical execution details remain available through drill-down. No separate UI redesign.
- Ownership: S1-Build core/platform and sole integration/release; S2-Build isolated reader engineering; S1-RM-Design AU data delivery; S2-RM-Design NZ/CA and recovery qualification. Specialists, DOT and Atlas supply data, evidence and independent QA. No duplicate claims.
- Learning: capture outcomes and reusable prevention/recovery patterns in existing knowledge and audit mechanisms. Execute only previously qualified remedies inside authorised scope, version and budget; reject repeated ineffective patterns. Self-improvement is not unrestricted AI editing of code, settings, models or policies.
- Manual locks: preserve all existing locks. ML-D1–D4 permit assessment/qualification only; pilot removal requires separate explicit approval. No auto expiry or bypass. At the assessment checkpoint 7,588 locks were verified, 4,628 in a preliminary stored-evidence comparison cohort, zero eligible for retirement approval. These are historical assessment counts, not current live totals.

**Acceptance boundary:** target, not production acceptance. At the independently verified 29 November 14:45 AEDT checkpoint, 32 existing design slices were tracked: 15 live/acceptance open, 15 partial/held, 2 in progress; F-OPS.13–21 formally unchecked (0/9). Two unattended result-bearing AER and scholarship cycles, recurring refresh, safe recovery, actual consumer parity, role/mobile UI and billed outcome cost remain required. Successful CI, extraction, job completion, proposed rows and merged releases are not alone acceptance. No new acceptance gate is created here.

Evidence: [DR-19 record journey](../2026-11-26-dr19-record-journey-and-diagnosis-design.md), [autonomous reader lifecycle](../2026-11-27-autonomous-pim-reader-lifecycle.md), [country-neutral identity/fees](../2026-11-28-s1-rm-design-country-neutral-identity-and-fee-grain-review.md), [runtime-first mandate](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7233800516), [parallel delivery](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7249238071), [manual-lock qualification decision](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7249754404), [slice closure](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7250282299), [verified design checkpoint](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7250240360).

## Lessons that steer future design

| Historical lesson | Retained principle | Evidence of success |
|---|---|---|
| Country-specific assumptions | Country-neutral identity and typed scope | Correct regulator, course, audience, currency and edition across destinations |
| Wrong page or wrong audience | Evidence before admission | Positive and negative identity/applicability fixtures |
| Permanent manual corrections | Qualified safe replacement and genuine human exceptions | Explicitly approved pilot, no regressions, no unnecessary locks |
| Repeated source and AI work | Stored originals, rules before AI, changed-method retry only | Hash-linked proof and actual billed cost per retained outcome |
| Increasing operational machinery | One planner, gap queue, shared lanes, component register | No competing subsystem; measured throughput and bounded cron |
| Routine changes requiring engineering | Runtime-first, configuration with audit and rollback | Real supported corrections without routine PRs |
| Job success without data delivery | Canonical and consumer truth | Actual retained gains, read-back and two result-bearing cycles |
| Recurring account or technical failure | DR-19 diagnosis and qualified recovery | One authorised recurrence detected, remedied, verified; ineffective pattern refused |
| Duplicated workstreams and context imports | Two Build/two RM ownership, lean relay and versioned handover | Exact slice acceptance and attributable results |

## Versioning and source-of-truth rule

- Repository `msinghbs-ai/coursefinder-admin` holds the authoritative design documentation, historical diagrams, decisions and links to execution evidence. Drive and M3 are coordination mirrors, not an alternative design authority. Keep the customer-facing StudySearch name and existing technical names unchanged.
- Use v7.x for material incremental architecture refinements. Use the next major version only after explicit architectural approval. Do not renumber software versions, migrations, spec IDs, DW slices or historical decisions.
- Each future iteration records date, design objective, evidence, retained/extended/retired components, lesson, approval, diagram and acceptance boundary. Distinguish design approval, implementation, deployment, canonical and consumer evidence, and accepted autonomous operation.
- Preserve prior versions and original evidence. The current design must point to approved Master Plan and existing acceptance/Execution Register, not create another roadmap. All protected G3, security, admission, permissions, spending, manual-lock and cron controls remain intact. S1-Build owns governed integration and release.
- This source record and original PDF document the design, not a production configuration or development authorisation.

Original PDF SHA-256: `638df83318fad8dd50881735a88ba9f0f237ee91112fdb028a9e8929c3cd883a`.


## Proposed v7.x evolution — lifecycle, resilience and resource efficiency (29 November 2026)

**Status:** Platform Admin requested forward design on 29 November 2026 22:11 AEDT. This is a design-review proposal, not an approved version promotion, new implementation mandate, retention change, storage purchase or release. v7.0 remains the current target. Finish its data-delivery, safety and acceptance gates first; urgent integrity/security fixes remain eligible. Reconcile with Master Plan §6, the existing DW workstreams, F-DISC/F-OPS acceptance, Execution Register and active S1/S2 GDAM ownership. No competing roadmap or scheduler.

### Live baseline and reuse (22:11–22:12 AEDT; read-only)

- PostgreSQL size 8,925,588,627 bytes (8.93 GB decimal, includes relation/index storage, not object payload bytes). Estimated 271,203 storage.objects rows and 234,572 evidence_artifacts rows (pg_stat estimates). Largest total relations: storage.objects 816.84 MB, search.course_embeddings 674.23 MB, pipeline.evidence_artifacts 556.27 MB, field_enrich_items 380.36 MB, search.course_documents 286.58 MB, mode_outcome_ledger 268.22 MB. Measure actual object bytes and growth separately; do not add relational metadata and object payload as though the same resource.
- Six private buckets: adapter-captures, archive, data-intake, evidence, provider-assets, staging-boost. Existing retention estimate adapter_screenshots (11:06 UTC): 7,945,603,895 bytes total, 4,596 potentially purgeable objects estimated 7,771,170,602 bytes. evidence_unreferenced estimate 11:08 UTC: 0 eligible. evidence_audit estimate dated 18 October is stale, do not act on it.
- 135 active cron jobs against approved ceiling 140. Existing retention-worker (127), ledger-retention (326), housekeeping-daily (206), layer1/2-housekeeping, link-refresh (80), refresh intelligence (2) and shared rollup/dispatcher are reusable. Job260 legacy settings-backup-daily inactive; actual rollup target enabled, last succeeded 28 Nov 19:50 UTC (29 Nov 06:50 AEDT), verified settings_backups daily snapshot with 1,883 settings, 3,108 providers. This is settings/provider configuration backup, not full application disaster recovery.
- Existing pipeline.retention_class_policies (14 classes), retention_estimates, retention_runs, retention_file_queue, evidence_artifacts.retention_class/retain_until, source_retention_policies, provider_archives, provider_lifecycle_events and admission_lifecycle_policy are the baseline; extend their contracts only where measured gaps remain. Accepted source versions, regulatory evidence, published editions, Layer 4/publication decisions and material audit are immutable/non-purgeable under current policy. Existing purgeable defaults: transient staging 14d, caches/expired queue 30d, applied staging/non-material logs/terminal jobs 90d, staging hash ledger 2557d, transient stale locks 7d (not manual locks); bounded dry runs and post-delete integrity are required. Retain all controls; no policy is altered here.

### Target logical architecture (minimal independently scalable components)

```mermaid
flowchart TB
  SRC[Official regulators / universities / DOT / approved producer connectors] --> A[Existing acquisition adapters / GDAM]
  A --> E[(Immutable evidence + manifest)]
  E --> R[Qualified stateless readers / on-demand compute]
  R --> W[Existing domain proof and admission writers]
  W --> C[(Supabase typed canonical catalogue + history)]
  W --> H[Protected review / holds]
  C --> P[Rebuildable search / API projections]
  P --> U[Website / Zoho / Portal]
  C --> F[Existing field state / due refresh / planner]
  F --> A
  E --> S[Private hot / warm / cold object storage adapter]
  C --> L[Lifecycle and governed housekeeping]
  L --> S
  C --> B[Application recovery manifest]
  S --> B
  B --> X[Independent encrypted backup / restore verification]
  G[Existing control plane: identity / scope / policy / security / budget / audit] -. governs .-> A
  G -. governs .-> R
  G -. governs .-> W
  G -. governs .-> L
  G -. governs .-> B
```

**Design rule:** one transactional database, one canonical writer per domain, one planner, one evidence identity, one control plane. Use modular contracts inside existing Worker/Edge/Postgres first. Physical microservices only for independently scalable, resource-intensive or failure-isolating workloads (PDF/layout/OCR where qualified, browser rendering, batch extraction, embedding/reindex, bulk backup and archive transfers). No Kubernetes, per-domain database, second event broker, permanent VM or arbitrary plugin execution as a default. Prefer managed services and small versioned adapters. Any event/outbox extension must use existing durable dispatch/receipt mechanisms or explicitly justify the smallest missing capability. Clients never depend synchronously on acquisition or archive processing.

### Proposed staged versions (not yet assigned or accepted)

| Candidate iteration | Focus and existing ownership | Gate before implementation/acceptance |
|---|---|---|
| v7.1 — Governed admission | GDAM, existing DW04/19/21 and F-AER/F-SCH, S1-Build + isolated S2-Build qualification | Current LCB109462J proof route (receipt2eb0f2b6, active266e3ca5); existing staging/structured writer; server-side producer/provider/country/domain scope, bounded submit/receipt/status, immutable proof, duplicate, expired/revoked and cross-scope negatives; no service-role secrets, no new writer bypass. |
| v7.2 — Annual lifecycle | F-DISC.01–04, F-INT/F-FEE/F-SCH, F-OPS.13–16/21; S1-Build and RM domain owners | One field-level refresh plan; changed/unchanged/new/retired/teach-out cases, successor-edition and country/provider cascade preview; preserved history, protected holds and consumer parity; two unattended result-bearing cycles. |
| v7.3 — Elastic execution and evidence economy | DW04/11/18/23/24/25, F-OPS.15/20/21; S1-Build integration and S2-Build reader fixtures | Measured hot/warm/cold byte inventory, reference graph, signed manifests and successful restore before any copy/evict; qualified workload benchmark, strict budgets/backpressure/idle shutdown, no performance regression. |
| v7.4 — Recoverability and security hardening | Existing housekeeping F-DISC.02/F-OPS.07/19/21 and existing backup/security controls; S1-Build | Full consistent isolated application restore, checked evidence hashes and canonical relationships, permissions/lock/audit/consumer recovery, measured RPO/RTO, retention proof. |
| v7.5 — Continuous operational optimisation (optional after evidence) | Existing telemetry, cost/yield and DR-19; no extra subsystem | Measured regression-free gains, capacity forecasts and independent verification; retire demonstrably unused components only with dependency and recovery checks. |

The proposed numbering is illustrative and subject to Platform Admin approval and reconciliation with current implementation. Security applies to every iteration from the outset; backup/restore and retention safety assessments should begin immediately, not wait for v7.4. Do not delay v7.0 AU delivery for discretionary infrastructure expansion. No deployment dates promised.

### Annual and entity lifecycle

- Keep stable country/regulator/provider/course/award identity separate from effective editions and offering grain (country, campus, intake, study load, currency, audience, qualification). Reuse existing typed records and valid_from/valid_to/source edition/history; extend only genuine schema gaps. Retain source-effective and system-observed times where needed for historical reconstruction. Never infer a new edition from a calendar change. Current display selects the applicable approved edition; prior valid values remain visible as historical, stale or last verified, not falsely current. No annual table copies or one job per provider/country.
- Field-specific due windows, hash/ETag/Last-Modified where trustworthy, event/change detection and official seasonal deadlines. If unchanged, record check and next due without paid extraction; if changed, acquire once, qualify successor, atomically replace only the same scope. Keep previous verified value if source fails or successor is unproven; explicit freshness/hold. Existing admission_lifecycle_policy/refresh_policies/field state and gap planner first. Reconcile overlap and disabled policies rather than assume coverage.
- Distinguish active, suspended/closed to new intake, teach-out, retired/archived and restored (map to existing statuses, not arbitrary enums). Register absence or HTTP error is a signal, not proof of retirement. Verify regulator/provider evidence and effective date; preview cascade and consumer effects, apply only existing lifecycle authority, stop new acquisition/enrichment on closed scope while preserving required monitoring, history and students' saved/proposal references. Country pause, provider merger/successor and course replacement maintain stable IDs and provenance; do not copy sibling registration values. Explicit evidence and approval for restoration; never auto-restore manually withdrawn, rejected or protected records.
- Prioritise incorrect served data, due high-impact fields/editions, source-ready gaps, then lower-yield acquisition. Fairness across countries/fields with reserved consumer capacity, bounded backlog and next due. Expired vendor balance/quota is deferred, not a failed data attempt; resume automatically only within existing caps/authority. No manual chat or permanent agent dependency.

### Evidence, storage and housekeeping

- Reuse immutable original bytes by SHA-256, source version and scope; keep distinct capture/source lineage even if content identical. Preserve evidence IDs, checksums, mime/size, source URL and locator, edition, capture and verification times, applicable records, retention class, storage backend/key/version and retention/hold (map to existing metadata first). Deduplicate before download/extract where evidence permits; do not lose provenance. Canonical relationships must not depend on raw payload residing in Postgres. A single private storage resolver returns verified bytes by evidence ID; do not create duplicate metadata stores or let producer-supplied arbitrary URLs reach privileged fetchers.
- Hot: active proofs/current work and recently used originals in existing Supabase Storage. Warm: independently verified older evidence, optionally S3-compatible object store (Cloudflare R2 candidate). Cold: accepted historical versions and backup manifests, optionally separate-account Wasabi or equivalent; durable retention is distinct from deletion. Keep private access, encryption, location/residency/contract checks and authenticated time-limited retrieval. Test copy → checksum/read-back → reference continuity → atomic locator switch → recover/rollback before eviction; object migration preserves immutable ID, not a delete of proof. Retain old source until successful restoration verified; no mass data move.
- Purge only classes already approved for deletion, after explicit current reference graph (canonical/history/receipts/reviews/manual holds/proposals/backup manifests/in-flight tasks), policy version and dry-run manifest, bounded chunks, interruption-safe receipts, independent post-run zero orphan/missing proof checks. Preserve accepted/regulated/material audit evidence and all protected decisions. Purge stale transient reservations, not human locks. Rebuildable search/embeddings/caches may be regenerated only from verified canonical records and pinned versions; don't archive active search data simply because large. Consider measured time-partitioning/index improvements for append-only operational tables; use current query plans and I/O, avoid per-provider partitions and costly VACUUM FULL/reindex on hot production without separate rehearsal/authority. Offload large extracts and screenshots where justified; no deletion from the 7.77 GB estimate alone.
- Candidate evaluation, not purchase: Supabase backup docs say object payloads are not in database backups (https://supabase.com/docs/guides/platform/backups). R2 Standard has no minimum duration, IA 30d minimum and retrieval charges, both no internet egress fee (https://developers.cloudflare.com/r2/buckets/storage-classes/; https://developers.cloudflare.com/r2/pricing/). Wasabi PAYG lists $7.99 USD/TB-month, 1 TB monthly minimum, 90d minimum storage duration, egress subject to policy (https://wasabi.com/pricing/faq; https://wasabi.com/product-terms). Object Lock must be selected at bucket creation and retention requires separate policy approval (https://docs.wasabi.com/docs/object-locking). Evaluate actual retained bytes, access frequency, API/retrieval and network costs, restore tests, residency, key management, credential blast radius and exit plan. No vendor addition or spending before measured need.

### Elastic compute and security boundaries

- Existing Cloudflare Containers: preserve approved one slot/5-min idle/$2/day/$20/month and stored public-evidence processing limits, verify live settings before benchmark. Short/stateless Edge/Worker operations stay default; large PDF/browser/CPU tasks use bounded on-demand external compute via qualified adapters and existing dispatcher. Cloudflare Container charges stop when an instance sleeps (https://developers.cloudflare.com/containers/platform/pricing/). Other compute/storage vendor is interchangeable only after exact capability qualification and cost/security review; no standing server solely for infrequent tasks.
- Dispatch carries immutable job ID, evidence reference/hash, registered processor/version, exact domain/claim, max time/bytes/pages, approved resource envelope and expiry. Worker identity scoped to read approved input/write isolated output; no database service role, user credentials, shared admin token or arbitrary shell/SQL. Signed/verified result enters GDAM/proof/writer; never directly canonical. Use existing queue/leases, bounded retries with backoff/jitter, idempotent content keys, per-lane resource budgets, circuit breaker/no-yield rules, fair capacity, cancel and terminal settlement. Preserve Website/Zoho latency by avoiding long transactions and background full scans at peak; use measured per-lane query plans, oldest backlog, attempts, actual retained outcome and spend. More compute is not automatically more throughput.
- Threat model for every service: deny by default, backend scope/ownership check (not only role), private bucket ACL, RLS on exposed tables, explicit grants/RPC execute, private privileged functions with fixed search_path, no secrets in client, repository, evidence or logs; rotate/revoke credentials and isolate backup/delete roles. Validate file size/type, compressed expansion, path traversal, XSS and untrusted content (render safe HTML entities without changing proof), restrict outbound sources and SSRF/private network access; rate-limit and audit producers. Public source data distinct from personal/counsellor/account and proposal data; minimise PII, segregate, encrypt and govern retention/deletion/location. G1–G4, G3 frozen contracts, Layer4, D11 and manual locks remain unchanged.

### Application recovery and daily assurance

- Existing daily settings backup is not full disaster recovery. Inventory current provider-managed database backup/PITR entitlements (not established here). Plan consistent PostgreSQL logical/managed recovery point + matching immutable object version/hash manifest + schema/migrations/config/release identifiers + bucket and access policy metadata; securely managed credential re-provisioning, never store plaintext secrets in manifest. Separate canonical public data, private operational/PII and backup material. Use independent encrypted backup account, least privilege, immutable retention only after approval, read-back checksum, alerts for stale/incomplete backup, bounded incremental copies. Reconstruct derived projections after canonical restore. 3-2-1 principle with independent failure domain where feasible; backup is not evidence archive.
- Proposed initial RPO <=24h and RTO <=4h for critical canonical catalogue/application, assess business impact and validate by timed isolated restore; tighten only with measured requirement and approved cost. Test restore to isolated project/account with paused side effects, compare row/relationship counts and hashes, manual locks/review/audit, object proof, schema, security/RLS and consumer fixtures, rebuild projections, test controlled cutover/rollback. No production restore as routine test. Monthly restore sample and periodic full DR drill proposed, reuse existing scheduler/monitoring if available; no new schedule yet.
- Record daily in existing M3 handover §8, authoritative Admin architecture/plan/acceptance/Execution Register: exact version/commit/deployed state, live size and object inventory/age classes, canonical and published gains, refresh due/overdue and result-bearing cycles, archive/purge candidates vs executed/bytes recovered, reference integrity, restore age/test outcome, compute active time/cost, actual spend per retained outcome, queue stalls/backlog/latency and risk/next owner. Unknown vs zero explicit; update a stable DR decision only on material change. Maintain diagrams and security/DB design review at each incremental revision; no new tracker, automatic scope expansion or cosmetic PR.
