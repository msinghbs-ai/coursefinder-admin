# Programme Control: consolidated design lock and hybrid search

Instruction: **PC-20261202-DESIGN-LOCK** (consolidated six-item revision). Recorded 2026-12-02 05:26 AEDT by Codex, SS-Programme-Control. CF-247; globalED PIM v7.0. This is a dated decision and handover within the existing design/register structure, not a new roadmap, production queue, pipeline, scheduler or release authority.

## Standing mandate — effective for all future changes

Before implementation sign-off for **every** Portal/Admin UI/UX update, new screen or major architectural change, create/update and save a versioned visual mockup in canonical Drive Portal/Admin UI and the repository design path. Increment the mockup revision and record exact filename, board IDs, 1440px/412px views, page-level NEW / KEEP / RETIRE / DUPLICATE annotations and bloat/retirement checks. Link the board references from the existing Programme Control log, CONSUMER-REQUESTS.csv, TEST-REGISTER.md and Plane SSCF. A saved mockup does not itself grant implementation sign-off or deployed acceptance.

Architecture direction: **no read replicas**; use existing Postgres indexing, Cloudflare Edge cache and a browser Web Worker search index. Preserve Full-Go / PC-20261201-NO-CI-CHURN, manual field locks, Layer 4, holds, frozen consumer contracts and all spend caps. No paid AI/Firecrawl acquisition is authorised by this design work; incremental paid acquisition spend here is US$0. S1-Build is the sole schema/RPC/settings/integration/release owner. Existing screen-only Portal work is coordinated through S1; no parked lane or schedule is restarted. No developer notices are sent in this batch; an incompatible consumer change remains held under G3.

## Reconcile completed s1526 without claiming browser acceptance

User-supplied latest outcome: **S1-BUILD-20261202-0515-OUTCOME**. Independently checked: [Pilot #1856](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/1856) merged 2 Dec 04:56 AEDT, merge `b86d4ed356b3c471591f3731b80af9b4e73fb137`; [Admin #1516](https://github.com/msinghbs-ai/coursefinder-admin/pull/1516) merged. Database observed **2 Dec 05:20:42 AEDT**: migration head `20261210230000`, manual locks **7,588**, active crons **136/140**. The 05:15 named outcome is supplied by Platform Admin; it was not yet present in S1's M3 tail at this read. Do not fabricate its acknowledgement or hidden receipts.

| Existing item | Reconciled delivery status | Acceptance still open |
|---|---|---|
| `PASTE-S1523-PROPOSAL-GIVEN-NAME-OPTIONAL.sql` | Complete per Admin #1516/current-state: md5 `349b2cb8b363a38ca30b908fa2352ee8`; nullable YES; audit70647; rolled-back blank-name proof recorded | No replay of completed paste |
| s1526 DW-33.5 roles and multi-branch mapping | Migration live; Subagent rank -2 / Partner Manager -1 with access_rank2; existing ranks preserved | Negative own/assigned/managed-branch tests; directory visibility is separate from record access |
| Report switch | REPORT_OFF guard deployed | Provider-only/page-only scope still blocked by course-required contract; no screenshot capability claim |
| Search stale helper | `security.search_projection_stale_v1()` live; 1,690 missing, 0 published missing, 8,378 changed-after-document at 05:20 | Retire unsourced1,822; timestamp counts are not AER/domain-complete freshness or admissions |
| Proposal Editor and Templates A/B, boards4–8G | Delivered in merged s1526; General/Personalised and template selector | **Counsellor browser sign-off OPEN** at1440/412; Template B long-list every-page print proof and exact D-PUX-3 footer remain acceptance gates |

Live checksums: `security.search_projection_stale_v1` cbde33a4032f1c9beee88b2f57353f9a; `security.current_role_rank` fe720f05d83905861fa37eebefcadb01; `public.counsellor_feedback_submit_v1` 1ccd15cd284faa557966d3fb2bfb4e81. These are observed definitions, not permission to mutate.

D-PUX-3 means **Counsellor Name + Email always, plus Branch Phone**. Deployed helper's branch-mobile/work-phone fallback is a contract caveat until source semantics are confirmed/corrected by S1; do not silently accept personal work phone as Branch Phone. Branding must match the approved board/theme contract; preserve the earlier #CC2034 brand token alongside the requested #D32F2F / #FFC107 options rather than invent a completed visual sign-off.

Governance decision **PC-DESIGN-REPORT-SCOPE**: provider-only and page-only data-gap reports are within the already approved DW-33.5 reporting intent and remain required. A course link is optional for those report types, not a fabricated placeholder. Provider-only reports need a valid provider identity; page-only reports need validated HTTPS provenance and the existing authorised context/visibility rules, including unbound-page triage. Keep REPORT_OFF, own/assigned-record scope, curator triage, safe attachments, audit and the existing report store. **Current runtime still refuses these cases.** S1 owns the additive contract/security implementation and records a fresh free spec claim if needed; this decision does not widen roles or bypass the live guard.

## Spec reservations and migration collision check

No s1527/28/29 files were found in the inspected main tree/register or open PR claim bodies in either repo at this checkpoint. Existing M3 S1/protocol coordination reservations are consolidated here and in the existing Master Plan. They reserve design/contract coverage, not deployed tests.

| Reserved spec | Owner / scope | Inputs and dependency |
|---|---|---|
| **s1527** | S1-Build: Portal UI & Branding Settings config/version/draft-publish/audit, itemF | A14-01–03; extend existing settings storage/writer; Platform Admin-only server enforcement |
| **s1528** | S1-Build: public published search snapshot/manifest and hybrid-search contract, itemE | P22-03; agree scoring/config generation with s1527/29; no frozen API shape change |
| **s1529** | S1-Build integration, existing Portal screen scope: itemsA–D, including multi-page print/polish | P22-01/02/04/05; reuse logo asset resolver, existing search/saved/proposal state and live s1526 |

**Migration timestamp(s): none allocated or authored.** The live lower bound is `20261210230000`. Any required new migration must be strictly greater than the latest live head **and every in-flight filename**, checked again immediately before authoring and release. Reserving a speculative future timestamp now would not prove monotonicity. Pure UI work may need no migration. Reconcile any intervening S1 claim before using a reserved spec; do not overwrite another owner.

## Consolidated lane dispatch and Plane SSCF ticket map

This table maps the requested work to existing ownership and board/spec inputs. Plane integration was not found and no authenticated SSCF session/ticket source was available at inspection. **No Plane ticket ID was created, updated or closed.** The ID cells below are explicitly pending; they are not invented SSCF issues. S1/Platform Admin's existing Plane owner must match existing tickets before creating anything and return actual IDs/URLs to this same record.

| Item / request | Owner | Spec / board | Required Plane transition |
|---|---|---|---|
| s1526 / Pilot1856 / Admin1516 | S1-Build | s1526, Mockupv2 boards4–8G | Existing ticket: mark implementation delivered, link release; browser acceptance remains open; actual ID pending |
| A / REQ-124: provider logos | S1 / Portal | s1529, P22-02/02m | Match existing D9 logo ticket, add all surfaces and both PDFs; actual ID pending |
| B / REQ-125: floating profile | S1 / Portal | s1529, P22-01/01m | Match Mockupv2 profile parity; actual ID pending |
| C / REQ-126: round relevance pill | S1 / Portal | s1529, P22-01/05 (+mobile) | Related to REQ-109; relevance presentation, not blanket academic eligibility; actual ID pending |
| D / REQ-127: print disclaimer + polish | S1 / Portal | s1529, P22-04/05 (+mobile) | Follow live s1526 with exact long-list print and keyboard/focus evidence; actual ID pending |
| E / REQ-128: hybrid search | S1 backend/Portal | s1528, P22-03/03m | Shared scoring/cache/index contract first, then measured rollout; actual ID pending |
| F / REQ-129: Portal Settings | S1 backend/Admin UI | s1527, A14-01–03 (+mobile) | Backend contract/negative permissions before UI wiring; actual ID pending |
| Counsellor acceptance + reporting scope | S1, independent validator / Platform Admin | live s1526, PC-DESIGN-REPORT-SCOPE | Keep browser/role/report acceptance open; actual ID pending |

Detailed acceptance for each item is also recorded in the canonical CSV next_action, with implementation status Open.

### Search contract and security acceptance (itemE)

- Public snapshot is an allowlisted published catalogue projection only: no unpublished, student, personal, partner-only or private-role records. Manifest includes content hash, schema/publication/config/scoring versions, generation time and expiry. Brotli CDN delivery, atomic index swap and IndexedDB version validation; fallback to existing server search on missing/expired/invalid snapshot, denied storage, worker error or incompatible schema. Preserve query/filter/saved/proposal IDs and discard stale worker replies by request generation.
- MiniSearch/Orama selection is qualified against current needs; one browser index, not two parallel pipelines. Version the feature/weight/missing-value rules shared by local and server scoring. Cards and rows show explainable relevance only; unknown basis hides the pill. Do not turn missing information into zero or admission probability. Broader student fields and academic assessment retain their existing gates.
- Cache key includes normalised query, filters, destination, locale, publication/config/scoring generation and appropriate visibility scope. Private/authenticated/personalised content is excluded from shared public caching. Invalidate on withdrawal/config change; authoritative detail and final proposal reads revalidate current publication/access.
- Measure edge cache versus backend placement. Cloudflare Cache API stores per data centre and does not itself use tiered cache; use the existing fetch/CDN cache route where appropriate. Smart Placement is qualified near the origin on measured RPCs, not asserted to accelerate all edge-cache hits. Preserve frozen Website/Zoho shape; additive Portal pagination may use `LIMIT page_size + 1` / `has_more`, avoiding exact `COUNT(*)` on interactive search. Verify existing indexes and EXPLAIN before adding duplicate GIN/trigram indexes. Lean card payloads and bounded hover prefetch use existing limits.
- **<5ms is a target**, measured as warm worker keyword/filter/relevance p95 on named reference AU desktop/mobile devices. Report dataset/snapshot bytes, cold download/decompression/index-build, p50/p95/p99 warm evaluation, render/network, memory, result/filter parity, cache miss/hit, invalidation and fallback separately. No benchmark or production performance is claimed by a mockup.

### Settings and Portal acceptance (itemsA–D/F)

- One shared provider logo resolver/component; establish source asset/rights/freshness, aspect ratio, alt text and failed/missing fallback. Ensure logos are loaded before either PDF exports. D9 redistribution request previously delivered does not prove logos are wired on these screens.
- Floating profile does not overwrite search, shortlist/comparison or proposal state. Retire the inline strip/full-height duplicate only after the replacement works; India/Nepal first. Compact sticky filter bar and one safe-area-aware comparison dock do not cover controls at412px. Use Shortlisted / Comparison consistently and one single-line muted provider status badge. Shortcuts ignore editable fields, IME composition and modifier chords; Esc restores focus and arrows do not trap normal page scrolling.
- Live Proposal Editor Counsellor checks at1440/412: General/Personalised, blank name, template selector, saved state, closed-intake acknowledgement, exact name/email/branch phone, real logo/fallback and print orientation. Export long-list3+ page TemplateB; inspect disclaimer/contact on every page including last, page boundaries/wrapping and no blank trailing page. TemplateA regression too. Record role, build/head, viewport, redacted evidence, PDF page count and every-page result; no mock-only closure.
- Platform Admin only on the server for Settings read/write/preview/publish as required; negative tests cover Curator/PortalAdmin, PartnerManager, Subagent, Counsellor, Viewer and unauthenticated callers. Extend existing settings/config writer and audit, not a second store. Validate file/URL types, colour contrast, text bounds and link schemes; no arbitrary HTML/scripts or secrets in shared config.
- Include logos/favicon/theme preset and #CC2034/#D32F2F/#FFC107; announcement/header/footer/support/social/legal; global, proposalPDF, AER/fee notices; match/CRICOS/fee-mode/country-order/cards-list/destination display toggles. Draft preview is private, publish uses optimistic version check/reason/audit and immutable published config, supports rollback and shows KV/cache propagation/version status. A destination display tab cannot activate country ingestion or publication. Once implemented, config changes propagate without application redeploy; proposal version snapshots retain their agreed legal/branding semantics.

## Saved mockup checklist

Canonical folders: [Portal](https://drive.google.com/drive/folders/1eCDPUzEWcvsd2Bx77N4oKU-mZKZ8Dtw1) and [Admin UI](https://drive.google.com/drive/folders/1iTHjkTYksA6_AS9pjKqcp2iYyIBdriAc). Portalv2.2 consolidates the expanded batch (local unpublishedv2.1 retained as history). Preserved Mockupv2 and prior repository Mockupv3 retain their own histories; this delta does not silently replace unrelated approved boards. Adminv1.4 extends the existing v1.3 reference module.

| Exact file | Canonical folder / saved artifact |
|---|---|
| `studysearch-portal-design-lock-v2.2.html` | Portal: [saved file](https://drive.google.com/file/d/1d3Urj2kMfLCINsy6mm8YlQa565QVXetB/view) |
| `studysearch-portal-design-lock-v2.2-1440.png` | Portal: [saved file](https://drive.google.com/file/d/1IxZ1pcwQWnowqHNQaJdKTbyAITsxRdWd/view) |
| `studysearch-portal-design-lock-v2.2-412.png` | Portal: [saved file](https://drive.google.com/file/d/11T0sEWLqQNBlt6mDpS4e-qToU2oBfZZH/view) |
| `studysearch-portal-settings-admin-v1.4.html` | Admin UI: [saved file](https://drive.google.com/file/d/1iGVIE2iWKOT6lx9tEDP6U8ajngZHjWVC/view) |
| `studysearch-portal-settings-admin-v1.4-1440.png` | Admin UI: [saved file](https://drive.google.com/file/d/1Y2uv0mmP8168VAsb8ECWZo585W6P5Av8/view) |
| `studysearch-portal-settings-admin-v1.4-412.png` | Admin UI: [saved file](https://drive.google.com/file/d/1ZJP1ArM7Gp27Rp53a1ILzNJ9XiGdVtJs/view) |

HTML sources: `mockup-v2.2/studysearch-portal-design-lock-v2.2.html` and `admin-v1.4/studysearch-portal-settings-admin-v1.4.html`. Boards P22-01–05 and A14-01–03 each have corresponding mobile references. Static visual exports use WeasyPrint at explicit1440/412 widths and were visually reviewed; they are **not browser screenshots or interaction tests**. Local Chromium was unavailable and the official download was denied. Production browser/print UAT remains open. No approval is inferred from exported PNGs.

Bloat/retirement check: KEEP existing search/profile/saved/proposal state, Settings writer/audit, provider asset store and canonical report queue. RETIRE superseded inline/full-height profile controls, duplicate logo code, mixed comparison labels/docks and hard-coded Portal config only after dependency/replacement proof. DUPLICATE controls are explicitly listed for removal; no new scheduler, data pipeline, queue, dashboard or replica. Existing v1.3 ten approved operational trims remain intact.

## Register and exact resume

The canonical CSV adds six Open rows REQ-124–129 and appends a related-scope note to existing REQ-109 without changing its Open state. Existing TEST-REGISTER generated inventory/results are preserved, including its labelled partial25-test local run; a separate Programme Control design-reference addendum records board/spec/acceptance gates with **planned / not run** status, not invented test files/counts. S1 must retain these references through generator-supported source metadata and regenerate from authoritative evidence on implementation/schema/endpoint changes. No CI reruns or deployments were requested here.

S1's existing checkpoint order: (1) preserve the existing AU17 continuity/holder/qualified receipt P0 before06:06:11 AEDT; do not expose tokens or invent a receipt; (2) acknowledge this consolidated instruction and adopt existing claims without parallel edits; (3) record live s1526 delivery and keep1440/412 browser, role and reporting gates open; (4) reconcile/match existing Plane tickets, return IDs; (5) confirm reserved specs against any newer claims, publish the reviewed mockup/contract reference before implementation sign-off, then implement the smallest coherent batch using s1527/28/29, no replica and no G3 change; (6) regenerate TEST-REGISTER from the actual test evidence, verify deployed/runtime/canonical/consumer results, record exact next cursor in existing M3/central/Architecture/DW33.4/.5 records. Do not repeat completed #1845, s1522, s1523 or s1526 paste/deploy work.

Check my M3 Chats document for the latest instructions, execute them, record outcomes and continue eligible work. Return the acknowledgement, actual spec/branch/head/migration facts, mockup/Plane links, test/print/browser results, deployment and blockers to SS-Programme-Control at the existing checkpoint. No separate engineering schedules or new user-managed lane.

Technical primary sources reviewed: [Cloudflare placement](https://developers.cloudflare.com/workers/configuration/placement/), [Cache API](https://developers.cloudflare.com/workers/runtime-apis/cache/), [IndexedDB](https://developer.mozilla.org/en-US/docs/Web/API/IndexedDB_API), [MiniSearch](https://github.com/lucaong/minisearch).

Handover To: S1-Build | S2-Portal-UI | Platform Admin
