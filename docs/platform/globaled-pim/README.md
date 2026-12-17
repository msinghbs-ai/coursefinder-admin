# globalED PIM — architecture evolution and current design

**Internal architecture:** globalED PIM  
**Customer-facing platform:** StudySearch (formerly CourseFinder)  
**Current target:** [v7.4.3](v7.4/README.md), 17 December 2026 AEDT  
**Status:** Versioned architecture rationale and history, not a new implementation mandate. The approved [Master Plan §6](../CONTINUOUS-DELIVERY-MASTER-PLAN.md#6-global-autonomous-pim-approved-design-and-development-entry-point-platform-admin-25-nov-2026-1842-aedt), [Agent Operating Model](../AGENT-OPERATING-MODEL.md), [Feature Acceptance](../STUDYSEARCH-FEATURE-ACCEPTANCE.md) and [Execution Register](../STUDYSEARCH-EXECUTION-REGISTER.md) remain authoritative.

[Original illustrated nine-page PDF](globalED-PIM-Architecture-Evolution-v7.0.pdf) · [Platform Admin naming/versioning decision](https://github.com/msinghbs-ai/coursefinder-admin/pull/1293#issuecomment-7250517032)

The architecture version numbers below are retrospective logical milestones, not historic software release, migration or document version numbers. The diagrams are reconstructions from dated design and implementation evidence, not claims that all boxes were deployed together on the indicated dates. v6.0 is the approved baseline; v7.0 was the November target. This document consolidates the 28 November M3 architecture rationale and the 29 November illustrated evolution into repository-maintained source. Drive copies are convenience mirrors only.

## v7.4.3 AU53 maintenance · 17 December 2026

[PC-V743-AU53-01](v7.4/README.md) extends the simplified v7.4.1 execution model and v7.4.2 proof gates with automatic maintenance, independent qualification, scoped recovery and Admin review. The 53 providers inherit qualified rules and retain their own evidence. See [current assignments](v7.4/evidence/au-dispatch/2026-12-15/V74-ROLE-BRIEFS.md). Runtime acceptance remains separate.

## Current backend refinement and audit

[RFC-0001](RFC-0001-v7-gdam-onboarding-burst.md) preserves the s1530 onboarding-burst reservation. The [Master Delta & Gap Controller backend contract](MASTER-DELTA-GAP-CONTROLLER-DESIGN.md) is its normative engineering addendum (s1533/20261211007000, design only): event/freshness ledger, intake-only governance, country resources, source FSM, fencing/field locks and incremental v7 refresh. v7.1 remains proposed; the accepted/target baseline above is unchanged.

[v7.1 + GDAM integration design v1.1](V7.1-GDAM-INTEGRATION-DESIGN.md) reviews the supplied queue/scheduler research, defines the integration boundaries and supplies an editable [SVG](visuals/studysearch-v7.1-gdam-integration-v1.1.svg), [PNG](visuals/studysearch-v7.1-gdam-integration-v1.1.png) and [PDF](visuals/studysearch-v7.1-gdam-integration-v1.1.pdf). Proposed design; existing C01-C25 runtime acceptance remains required.

## v7.2 implementation record

[v7.2/README.md](v7.2/README.md) is the current, live-checked record of the v7.2 engine: the one admittance flow, the alignment matrix, the field mechanism register, the acceptance test cases and the platform-wide items. COORD keeps it up to date at each checkpoint.

## v7.3 visual review · 14 December 2026

[Visual review and Claude handover](../nz-enrichment-brief/2026-12-14-v73-flow.md) · [Interactive Flow](v7.3/STUDYSEARCH-V7.3-FLOW.html) · [Admin screens](v7.3/admin.svg)

The visual compares the four v7.2 routes and twelve planned screens with evidence at 14 December. Reuse the existing engine, source rules and governed writers. The missing outcomes are early repeat suppression, safe entry retention, unattended recovery and per-consumer proof. No component is retired by this review. The version labels the design only. [Production acceptance](../STUDYSEARCH-FEATURE-ACCEPTANCE.md#engine-release-evidence) remains open.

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

### v7.0 runtime efficiency: change-driven processing (30 November 2026)

```mermaid
flowchart LR
  IN[Inputs change: evidence, pages, queues, canonical rows] --> FP[Cheap input fingerprint]
  FP --> GATE{Change gate<br/>job_change_gates}
  GATE -->|unchanged since a run with no work,<br/>inside the recheck time| SKIP[Skip the run]
  GATE -->|changed, or work found last run,<br/>or recheck due| RUN[Run the existing step]
  RUN --> DIFF[Write only rows whose content moves]
  DIFF --> C[Canonical and search records]
  C --> P[Website, Zoho and Portal delivery]
  RUN --> REC[Record yield and fingerprint]
  REC --> GATE
```

Background steps keep their existing schedules, writers and queues. A step that found no work waits until one of its inputs changes, with a recheck time (a setting) as the safety net. Writers write only rows whose content moves. This is one shared gate and one rule, not a second scheduler or queue. Release 1 is s1395; the measured assessment and the phases are in [the resource optimisation plan](../2026-11-30-supabase-resource-optimisation-plan.md).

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
