# P0 — Pilot Admin UI cleanup: Coverage & completeness

Read docs/platform/globaled-pim/v7.4/MANDATE-V743.md and AGENT-OPERATING-MODEL.md first.

Platform Admin direction, 20 December 2026.

Named change: UI-CoverageCompletenessSimplification

Assign S2-Build to the UI cleanup, S1-Build to the underlying performance fix, dependency audit, retirement and integration, and S3-Build QA to independent verification.

OBJECTIVE

Make Coverage & completeness a fast, lightweight, single-purpose screen showing course coverage by university. Remove unnecessary functionality and retire redundant underlying components. Do not simply hide them.

1. FIX AND RETAIN — Course coverage

The Course coverage dashboard currently fails to draw on initial page opening and presents a Retry button.

- Diagnose the actual failure using browser timings, RPC responses, application logs and existing tests.
- Fix the root cause. Do not merely increase timeouts or introduce automatic retries.
- Load the primary coverage dashboard independently of optional operational reports.
- A slow or unavailable secondary report must never prevent valid course coverage from rendering.
- Eliminate unnecessary requests, duplicate reads and blocking dependencies.
- Preserve the existing country, university, course population and field filters.
- Preserve the provider coverage grid, priority fields, seven-field coverage, missing fields, one-short analysis, provider details, sorting, search and CSV export.
- Preserve existing role permissions and measurement integrity.
- Never display unavailable figures as zero.
- Keep the existing Coverage & completeness navigation entry and #coverage route.

2. REMOVE AND RETIRE COMPLETELY

Remove the following from Coverage & completeness:

- Attributes (entire tab)
- Coverage now
- Every field / Every registered field
- Pipeline & field ETA
- Completeness score and daily trend
- Admission diagnostics
- Link refresh

Remove the Courses tab selector as well once it is the only remaining tab. Open directly into Course coverage.

Do not relocate these sections into an Advanced menu, accordion, hidden tab or alternative dashboard.

3. UNDERLYING DEPENDENCY AND RETIREMENT AUDIT

For every removed feature, identify:

- React components, imports, hooks and CSS
- JavaScript modules and helper scripts
- API calls, RPCs and database functions
- Views, materialised views and reporting tables
- Scheduled jobs, cron entries and background refreshes
- Edge functions and container operations
- Settings, permissions and navigation routes
- Tests, documentation and generated registers
- Other screens, integrations or operational processes consuming the same functionality

Classify each dependency as:

KEEP — required by another active feature.
CONSOLIDATE — duplicate implementation with an existing replacement.
RETIRE — exclusively supporting the removed functionality.
REVIEW — dependency or operational impact remains uncertain.

Remove obsolete frontend code in the same release.

Retire exclusively redundant backend processing through the existing governed retirement procedure, including dependency and zero-use verification.

Do not disable shared admission, coverage calculation, reader, validation, publication, course-link maintenance or data-quality functionality merely because its reporting screen is removed.

Specifically distinguish the Link refresh UI from any operational link maintenance still required, and Admission diagnostics UI from underlying diagnostic evidence required for fault investigation.

Preserve historical records, audit evidence and shared data. No destructive drops without the required approval.

4. EXISTING WORK

Review Pilot #2263 Engine-V74-CoverageDiagnostics before starting.

Reuse any valid performance and error-handling improvements. Avoid duplicate implementation, conflicting branches and obsolete functionality being reintroduced.

Reconcile the existing UI-CoverageCompleteness approval and v7.4.3 UI specification with this new Platform Admin direction. Record the amendment explicitly.

5. PERFORMANCE ACCEPTANCE

Provide measured before-and-after results for:

- Initial page load
- Time until the coverage grid becomes usable
- Number of network and RPC requests
- Backend execution time
- JavaScript bundle size
- Cold and warm page loads
- University and country filter response times

Target a usable primary dashboard within 3 seconds under normal conditions. Report any remaining bottleneck with its exact cause and correction.

6. QA AND RELEASE

S3-Build QA to independently verify:

- Course coverage renders on first opening without Retry.
- Ten consecutive page openings succeed.
- Removed sections and tabs are absent.
- Removed components generate no network requests.
- All retained filters, totals, calculations, drill-downs and exports work.
- No stale response overwrites a newer filter selection.
- Role permissions remain intact.
- Desktop and mobile layouts are clean.
- No console errors or broken navigation.
- No unrelated operational regression.
- Retired scripts and services have no unresolved consumers.

Update affected tests under G4 with explicit retirement reasons. Do not weaken unrelated guards.

Regenerate UI-MAP, test register, retirement register, help and relevant documentation. Follow NO-CI-CHURN.

7. RETURN TO PLATFORM ADMIN

Provide one concise table:

Feature | UI action | Underlying components | Shared dependencies | Retirement decision | Performance saving | Status

Include before-and-after screenshots, measured performance, PR links, deployment evidence and outstanding decisions.

S1-Build remains sole integrator and deployer.
SS-Programme-Control independently accepts the result.
Preserve the single v7.4.3 cutover.

No new dashboards, replacement reporting screens, unnecessary engine features, new cron jobs or additional spend.

The desired final screen is Course coverage only.