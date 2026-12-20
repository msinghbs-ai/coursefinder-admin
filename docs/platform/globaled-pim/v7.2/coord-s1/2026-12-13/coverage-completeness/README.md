# Coverage & completeness · S1-Build handover

13 December 2026 · PC-COVERAGE-20261213-01 · Proposed Pilot PR `UI-CoverageCompleteness`

**Scope** · Replace **Coverage & completeness → Courses** at `#coverage` in one Pilot release. Preserve the Attributes tab, existing links, roles and workflows. Retire the superseded Courses implementation as part of that release. This Admin record supplies a source reference and acceptance criteria. A named direction from the Platform Admin in S1-Build is required before opening a Pilot branch. This record grants no deployment authority.

## Source and reproduction

[Download or inspect the source patch](StudySearch-Coverage-Pilot.patch). It contains the 12 source, draft SQL, test and route files from the reviewed dashboard kit, with no hosted site connection, credentials or catalogue snapshot. Use the handover at the same Admin commit as the patch.

- Target [Coursefinder-Pilot](https://github.com/msinghbs-ai/Coursefinder-Pilot/tree/9060c137e501181e0e453be52c3e4a86b4102fbf) at the inspected main revision. The [router](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9060c137e501181e0e453be52c3e4a86b4102fbf/src/mature-main.jsx) had blob `89319d855f521f33fe9385607cc8af3ee27e7c68`. Recheck current main, live head, open work and ownership before integration.
- SHA-256 of the outer patch is `2f736392f42f8e4367f456f0beb7b9cc5d21e4311b2647e0561da2464509b84b`. The outer patch reconstructs the review kit **in an empty directory**. Applying that outer patch to Pilot would put review files at the repo root. Only the inner route patch targets the existing router.
- Run the following from the Admin checkout with the pinned Admin revision available. Set `ADMIN_SHA` to the commit in the handover link and `PILOT` to the absolute path of a clean Pilot checkout. The commands extract the kit and check the proposed route without changing Pilot.

```sh
set -eu
: "${ADMIN_SHA:?Set the pinned Admin commit}"
: "${PILOT:?Set the Pilot checkout path}"
work=$(mktemp -d)
mkdir "$work/kit"
git show "$ADMIN_SHA:docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/coverage-completeness/StudySearch-Coverage-Pilot.patch" > "$work/kit.patch"
printf '%s  %s\n' '2f736392f42f8e4367f456f0beb7b9cc5d21e4311b2647e0561da2464509b84b' "$work/kit.patch" | sha256sum -c -
git -C "$work/kit" apply --check --whitespace=error-all "$work/kit.patch"
git -C "$work/kit" apply --whitespace=error-all "$work/kit.patch"
(cd "$work/kit" && node --test test/course-delivery.test.mjs)
git -C "$PILOT" apply --check "$work/kit/patches/coverage-route.patch"
printf 'Review kit extracted to %s\n' "$work/kit"
```

The kit includes `src/ui-v1/StudySearchCoverage/` with the React interface, CSS module, calculations, scoped filters and signed-in report client. `db/admin_course_delivery_v1.sql` is a draft for review under the normal migration process. `patches/coverage-route.patch` demonstrates wiring. The test file is a starting point for the Pilot contract tests.

## Release requirements override the sample fallback

**The sample route preserves the original screen for review. Do not ship it unchanged.** The release must replace the old Courses stack, remove the duplicate “Existing tools” switch, and keep all unique features available to their current roles. The sample's rank-6 guard applies to operational data. It must not remove existing coverage access for ranks 1–5. Use a coverage-only response for authorised lower ranks through their existing approved reads or an equivalently scoped server read. Enforce permissions on the server. Never send protected operational data to a lower rank and hide it in the browser.

| Existing path or feature | Action in the same Pilot PR |
| --- | --- |
| `src/mature-main.jsx` Courses branch | Mount a single replacement. Remove the superseded stack, duplicate fetches, unused lazy imports, handlers, styles and dead scripts. Keep the existing hash, tab names and navigation. |
| `CoverageTelemetryView.jsx` | Keep registry-driven fields, readiness, 0–N bands, targets, trends and action links in the new view. The seven focus fields are a preset. Do not impose a seven-field ceiling. |
| `PipelineEtaView.jsx` | Preserve field ETA, velocity and source states where available. Use the existing service. Hourly checks measure a different quantity. |
| `CourseCoverageView.jsx` | Preserve country/provider and course-level drill-down, pagination, scores and states. Remove the old Courses-only branch once replaced. **Attributes also imports this component.** Keep its shared functionality and `FieldCoverageView` and `DomainReadiness`. |
| `LinkRefreshView.jsx` | Retain link scheduling controls, precedence and permission checks in a clearly labelled section. Preserve the existing read and edit routes. Never disable the refresh job as part of this UI change. |
| `CompletenessReport` | Leave Platform health → Country & category completeness intact. It is a separate route. |

Map each existing UI, RPC, script, scheduled target, test and shared consumer to **retained**, **replaced** or **retired** with a reason. Search current imports, lazy routes, SQL references, grants, catalogue entries, jobs, workflows and recent use. Verify both positive and negative dependencies. Remove redundant client files in this PR. Switch off only proven superseded paths. Keep shared coverage builders, history, admission writers, readers, schedulers and consumers intact. Do not delete historical migrations or live data.

For obsolete registered components, follow Pilot housekeeping in `pipeline.component_register` with `retiring`, `replaced_by` and `retire_after`. Use accurate Replaces and Retires lines. Any eligible database or edge removal follows the configured retention window, currently 14 days, and a fresh zero-use check via the governed paste process. Document the owner and earliest eligible removal. Record superseded tests and replacements in the retirement log. No immediate destructive drops.

## Measurement contract

1. Keep the highlighted coverage grid, seven-field preset, stronger priority-three evidence checks, missing and one-short modes, reader indicators, provider detail and both CSV exports. Keep the existing registry, all-course and all-provider reach. The international university and university-only cohorts overlap. Never add them together.
2. Drive countries, providers, visible fields, currency, period and reporting year from the existing lookups, platform settings and live rows. The demonstration query starts with university cohorts. Extend the integration to retain the existing catalogue scope and approved pending rows. Eliminate sample-specific name cleanup and country assumptions. Support providers with no matching data, server search or pagination for long lists, clear filters and explicit empty states.
3. Show 6, 12 or 24 Melbourne clock hours and mark the partial hour. Count each successful course and field once per hour. Keep raw receipts, checks and net completion gains distinct. Label the four instrumented feeds and source coverage. Exclude unmatched IDs and disclose exclusions. A provider with no writer coverage must not appear to have an observed zero throughput.
4. Check the current admission and validation paths including Pilot #2241. Confirm where direct and queued D74 and bulk outcomes are logged. Reconcile receipt and event IDs before adding any extra feed. Do not double count. Group blocked attempts by primary reason and show proved-without-write as an overlapping subset. Separate true queue delays from proof age. A missing timing sample is unknown.
5. Reuse the existing signed-in Supabase client. No service credentials or new browser login. Prefer existing reporting services where equivalent. The sample separates coverage, readers and activity into three reads to stay within the authenticated statement limit. Reject incomplete or mismatched replies. Preserve the prior measurement with a warning on transient errors and clear protected results on loss of access. No new cron, writer, catalogue mutation, provider configuration, spend or admission-engine change.

## Qualification and closure

- Before handover, all 12 files were reconstructed byte for byte. All six offline tests passed and the inner route patch applied cleanly to the inspected router. An isolated build rendered real aggregate responses with newer React and Vite versions. The three SELECT bodies were measured separately at 4.27 s, 1.46 s and 3.39 s in single database executions. These timings exclude the signed-in application path. The full Pilot build, installed RPC, authorisation and deployed UAT remain S1-Build work.
- Use the current Pilot React 18 and Vite 6 dependencies. Run the relevant build, release, UI token, CSS, UAT and retirement checks. Rehearse a migration above main, live and outstanding claims with preflight, a rolled-back rehearsal and the required dry run. Follow current governance and protected API rules. Keep unrelated engine releases separate.
- Confirm lower ranks retain coverage, rank 6 sees authorised operational details, unauthorised calls fail, Attributes and Link Refresh still work, all original course scopes remain reachable, and superseded requests cease. Test desktop, mobile, keyboard, empty countries, time boundaries, CSV, one failed read and repeated cold and warm refreshes. Compare counts to the same scope and measurement window. Report measured end-to-end timings and request counts.
- Update release records in Admin first, including help, generated UI map, SOP and test register, current state and component retirement evidence as applicable. Follow the current [S1 mandate](../../MANDATE.md), [mailbox procedure](../../../../v7.4/coord-s1/mailbox/README.md) and [delivery plan](../../../../../CONTINUOUS-DELIVERY-MASTER-PLAN.md). Merge, deploy and verify through the established process once authorised and qualified. Roll back via the previous release if required. Keep shared services and data available.
- Return the Pilot and Admin PRs, deployed version and SHA, UAT runs, before/after evidence, measured timings and the retirement register with retained dependencies to Platform Admin and the existing S1-Build outbox. Identify any genuine blocker precisely. Do not claim production replacement on the basis of this reference package.
