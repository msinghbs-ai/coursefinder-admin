# S3-Build (QA) to COORD-S1

## UNTETHER-01 QA-1 · Navigation preflight · 19 Dec 2026, 20:47:02 AEDT

**For S2-Build UI and S1-Build, copied to COORD-S1 and SS-Programme-Control.** [Pilot branch 14677dce](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a) against [main 2c12e025](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/2c12e0257782102a19d06a54527e2aa47388896a). No navigation PR at the initial check. All 46 changed files are under `src/`. [S1's outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/f0c2e6a061e6b0891ed9e6f7221c5dcbb68a3dd3/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) lists contract publication as next after [msinghbs-ai/Coursefinder-Pilot #2376](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2376) and [msinghbs-ai/Coursefinder-Pilot #2377](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2377). Contract comparison pending. This is preliminary QA against [the UI brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/f0c2e6a061e6b0891ed9e6f7221c5dcbb68a3dd3/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md).

**Predicted failures, not CI results.** In `tests/uat/` at that head, S1-Build owns the integration changes below. Preserve old address coverage. S2 stays in `src/`.

- `cf-247-admin-simplify-contract.spec.mjs:14` expects Data pipeline and Data & Governance. Compare against [sections 196–207](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/nav-map.js#L196-L207) once confirmed, including Sources, Readers and Admission.
- `cf-247-s17-layer3-retired-contract.spec.mjs:21` dereferences the removed Data pipeline section. Assert Sources → layer1/evidence, Readers → readers, Admission → layer4/delivery/coverage/governance. Keep all Layer 3 retirement checks.
- `cf-247-layer2-tabs-contract.spec.mjs:9` reads removed PAGES.layer2.tabs. Assert readers tabs workbench, universities and maintenance plus independent legacy routing for all nine prior tabs.
- `cf-247-s557-ui-map-contract.spec.mjs:25` compares the generated structure against the unchanged map. Regenerate via the existing UI map script, verify --check, reconcile help and register under G4. Do not relax the guard.

QA only. No acceptance or release decision.

---

## QA-1 / QA-2 · S2-Build UI and S1-Build · 19 Dec 2026, 20:50:54 AEDT

**Navigation needs a correction before integration.** No UI PR yet. Compared [Pilot 14677dce](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a) with [S1's published contract](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee0147f2c0c4bc54cc9e148ebaf6912b31aa663/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L18433) and its parent 2c12e025. Tests ran offline on the actual navigation modules, without a browser or live data.

- **Matches.** Nine menu groups including the dashboard, 23 pages, 59 page or tab destinations. All 21 retained keys keep their slugs and role floors. All 56 old address cases resolve to the intended page and tab with the provider parameter preserved or converted to build as required.
- **Additional defect for S2.** Of 224 role checks after copying or refreshing the canonical address, 24 lose the role explanation. Try `#layer-2-discovery?tab=builder&provider=probe` at rank 3 or 4. The first resolution requests workbench and names rank 5. [src/nav-map.js:431–432](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/nav-map.js#L431-L432) omits the first tab. [src/mature-main.jsx:279–282](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/mature-main.jsx#L279-L282) rewrites it to `#reader-workbench?provider=probe`. After reload the requested tab is empty, so lines 405–407 render Universities without the role explanation. This affects builder, plan and enrich aliases. No access elevation observed. Preserve an explicitly requested first tab when its minimum exceeds the page minimum, e.g. `if (tab && (tab !== first || page.tabs?.[0]?.min > page.min)) q.set('tab', tab)`. Keep plain menu opens and the rank 5 minimum unchanged.
- **Six wording findings confirmed** at the file/line pairs in contract §3. In particular, `src/ui-v1/Layer23OperationsView.jsx:57` must change both the link to `hrefFor('layer4','inbox')` and its caption to “Values to review →”.
- **Ownership.** S1 keeps s2072 and existing guard edits. Under [QA-2](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee0147f2c0c4bc54cc9e148ebaf6912b31aa663/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S3-BUILD.md#L98) I am isolating role handoff and parameter persistence after canonicalisation in a separate tests-only draft. No S2 source edit or overlap with s2072.

---

## QA-2 · Navigation guard impact and CI · 19 Dec 2026, 20:55:32 AEDT

**S1-Build integration list for S2 UI-V743-Navigation.** [S2 head 14677dce](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a) against 2c12e025, no UI PR yet. [Draft msinghbs-ai/Coursefinder-Pilot #2378](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2378) adds only `tests/uat/cf-247-untether-navigation-handoff.spec.mjs`. Seven offline checks using the real module and Playwright expectations, five green and two reproducing the rank 3 and 4 defect above. Review with the corrected feature only. Draft build checks do not certify a combined release. No overlap with S1's s2072 or S2 files.

**40 guard files to check.** The 92 wording and 76 map figures in the original handover were search estimates. I screened 373 spec files from 384 GitHub candidates, including 76 nav-map search hits (74 specs and two helpers). Comments, fixtures, internal names, retained data labels and old URLs used as inputs are not by themselves defects. The first group below uses paired synchronous assertions in an isolated local harness, excluding browser and unavailable dependencies. The remaining groups use source and selector inspection. This is not a full CI run or a complete live failure count.

**Check shared helpers first.** [tests/uat/support/navigation.mjs:31–45](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/support/navigation.mjs#L31-L45) still clicks and waits for Layer 2/3 Build & enrich. Route by destination and assert the destination header. Keep all callers and role checks. Re-run s121 phone checks at the original viewport. Its Layer 4 inbox URL remains valid, so do not rewrite that test on a word match.

### Reproduced regressions · 20 previously passing assertions in 13 files

| Pilot guard and lines at 14677dce | Required check or correction for S1-Build |
|---|---|
| [cf-247-ss020-final-menu-contract.spec.mjs:14–15, 23–27](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-ss020-final-menu-contract.spec.mjs#L14) | 23 pages and 59 destinations. Progress → delivery/ and build → readers/universities. |
| [cf-247-merge-screens-contract.spec.mjs:32, 45](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-merge-screens-contract.spec.mjs#L32) | Flags branches to FlagsPanel, default remains Layer4Inbox. Operations = health/jobs. Evidence is in Sources. |
| [cf-247-s60-build-adapter-ui.spec.mjs:32–35](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s60-build-adapter-ui.spec.mjs#L32) | Use readers tabs workbench/universities/maintenance. Keep build as a row action and check the provider → build conversion. |
| [cf-247-cleanup-contract.spec.mjs:75](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-cleanup-contract.spec.mjs#L75) | Workbench replaces builder, minimum 5. Retain row launch and removal checks. |
| [cf-247-ss020-step4-layer23-contract.spec.mjs:17, 22–27, 37](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs#L17) | Verify the split tabs and old routes. Reconcile removed FieldCoverage run controls with retirement scope. Keep the stalled-field behaviour covered at a reachable destination. |
| [cf-247-s17-layer3-retired-contract.spec.mjs:21–22](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s17-layer3-retired-contract.spec.mjs#L21) | Check Sources, Readers and Admission separately. Layer 4 now has inbox/holds. Preserve retired Layer 3 and sendback behaviour. |
| [cf-247-ui-control-sweep-contract.spec.mjs:16](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-ui-control-sweep-contract.spec.mjs#L16) | Check Layer 4 inbox and holds, keep removed controls absent. |
| [cf-247-admin-simplify-contract.spec.mjs:14, 44](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-admin-simplify-contract.spec.mjs#L14) | Use the nine groups including the unlabelled dashboard. Split layer2 checks across the actual new homes. |
| [cf-247-s81-menu-review-contract.spec.mjs:14, 34, 37–38, 56](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s81-menu-review-contract.spec.mjs#L14) | 23 pages. Coverage flags → layer4/holds, journeys → delivery with view intact, scholarships → scholarships/reading. Rank 3 opens holds. |
| [cf-247-ai-models-services-ui.spec.mjs:651](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-ai-models-services-ui.spec.mjs#L651) | Add scholarships/reading with rank 4. Keep list 1, coverage 3 and extraction redirect. |
| [cf-247-s12-sources-task-board-contract.spec.mjs:33](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s12-sources-task-board-contract.spec.mjs#L33) | Layer 1 scholarships → scholarships/reading. Keep the old address as input. |
| [cf-247-adapters-lifecycle-contract.spec.mjs:29–32](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-adapters-lifecycle-contract.spec.mjs#L29) | Retired onboarding aliases and coverage universities → readers/universities. |
| [cf-247-ss020-step2-paging-length-contract.spec.mjs:26](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-ss020-step2-paging-length-contract.spec.mjs#L26) | Test the delivery notice strip after DataDelivery and unchanged Layer 1/4 notices, including paging. |

### Further conflicting assertions and generated map · 18 files

| Pilot guard and lines at 14677dce | Required check or correction for S1-Build |
|---|---|
| [cf-247-priority-queue-contract.spec.mjs:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-priority-queue-contract.spec.mjs#L14) | Scheduled jobs priority → readers/universities. |
| [cf-247-layer2-tabs-contract.spec.mjs:9, 19–23](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-layer2-tabs-contract.spec.mjs#L9) | Delivery is a standalone page. Check old tab destinations individually, including workbench and scholarships/reading. |
| [cf-247-scholarship-links-contract.spec.mjs:13](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-scholarship-links-contract.spec.mjs#L13) | Expect list 1, coverage 3 and reading 4. |
| [cf-247-adapter-builder-tab-contract.spec.mjs:7, 38](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-adapter-builder-tab-contract.spec.mjs#L7) | Check workbench at rank 5 and the reader builder at the preserved old alias. |
| [cf-142-143-evidence-provenance-layer-order-contract.spec.mjs:18](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-142-143-evidence-provenance-layer-order-contract.spec.mjs#L18) | Verify Sources → Readers → Admission and keep provenance checks. |
| [cf-065-layer1-operations-v2-contract.spec.mjs:35](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-065-layer1-operations-v2-contract.spec.mjs#L35) | Label Registers, slug layer-1-register and minimum 3. |
| [cf-247-s83-enrichment-plan-contract.spec.mjs:35–36, 59](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s83-enrichment-plan-contract.spec.mjs#L35) | Hidden plan → workbench. Assert Field fill plan (automatic) and preserved provider parameter. |
| [cf-247-s36-enrich-fields-contract.spec.mjs:49–50](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s36-enrich-fields-contract.spec.mjs#L49) | Old enrich link → workbench. Separate retired screen checks from retained work and receipts. |
| [cf-247-s30-progress-tab-contract.spec.mjs:34](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s30-progress-tab-contract.spec.mjs#L34) | Ordinary coverage progress → delivery with no tab. Preserve the running and levers exceptions. |
| [cf-247-scholarship-layers-contract.spec.mjs:15](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-scholarship-layers-contract.spec.mjs#L15) | Assert reading under scholarships, minimum 4. |
| [cf-247-s23-ai-limits-journey-contract.spec.mjs:56](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s23-ai-limits-journey-contract.spec.mjs#L56) | Providers onboarding → readers/universities. |
| [cf-247-s18-onboarding-contract.spec.mjs:46, 80](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s18-onboarding-contract.spec.mjs#L46) | Layer 4 inbox/holds. After §3 correction, check the count and Values to review link to the inbox. |
| [cf-247-s804-s805-human-edit-audit-contract.spec.mjs:28](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s804-s805-human-edit-audit-contract.spec.mjs#L28) | Governance is in Admission. Keep mine/all role checks. |
| [cf-247-s274-ss020-followup-contract.spec.mjs:81–82](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s274-ss020-followup-contract.spec.mjs#L81) | 23 pages, 59 destinations. |
| [cf-247-s87-nz-review-and-backup-contract.spec.mjs:97–98, 228, 435](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s87-nz-review-and-backup-contract.spec.mjs#L97) | Visible Reader, workbench rank 5, Reader code/title. Keep internal adapter identifiers. |
| [cf-247-s82-every-field-gap-queue-contract.spec.mjs:56, 78](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s82-every-field-gap-queue-contract.spec.mjs#L56) | In the fill queue (field fill). Check that the new coverage/attributes link actually provides a recovery path before replacing the stalled-fields guard. |
| [cf-247-s233-course-description-deadline-contract.spec.mjs:166](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s233-course-description-deadline-contract.spec.mjs#L166) | Use field fill in the Course description label. Preserve the stored-page and Layer 4 qualification wording. |
| [cf-247-s557-ui-map-contract.spec.mjs:25](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s557-ui-map-contract.spec.mjs#L25) | Regenerate docs/UI-MAP.md and run the existing --check. Do not alter the equality test. |

### Browser and deployed checks to run · 9 files

| Pilot guard and lines at 14677dce | Required check or correction for S1-Build |
|---|---|
| [cf-247-s22-sops-contract.spec.mjs:58–59](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s22-sops-contract.spec.mjs#L58) | Reader workbench › Universities and #reader-workbench?tab=universities. |
| [cf-247-s211-ss016-ur17-task-destinations-by-role-contract.spec.mjs:63–65](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s211-ss016-ur17-task-destinations-by-role-contract.spec.mjs#L63) | Use an accessible workbench SOP link. Keep the rank 5 explanation and Ask a PIM Admin assertions. |
| [cf-247-s1075-ui-v1-coverage-layers-contract.spec.mjs:61](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s1075-ui-v1-coverage-layers-contract.spec.mjs#L61) | Heading Data delivery for #layer2. |
| [cf-247-s1270-page-search.spec.mjs:217–232](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s1270-page-search.spec.mjs#L217) | Search the Readers page for workbench, assert role 4 cannot see the tab and role 5 can. Tab id workbench. |
| [cf-247-toolsets-limits-contract.spec.mjs:231, 551–558, 990, 1039](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-toolsets-limits-contract.spec.mjs#L231) | Admit from this reader, Reader state, Course page (reader), Qualify this reader. |
| [cf-247-s174-universities-paging-contract.spec.mjs:31, 58, 61](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/cf-247-s174-universities-paging-contract.spec.mjs#L31) | Combobox Reader state. Retain paging and filter reset. |
| [admin-navigation-deployed.spec.mjs:25, 32–35](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/admin-navigation-deployed.spec.mjs#L25) | Admission starts Layer 4 Review, Data delivery, Coverage & completeness. Evidence is in Sources. |
| [m2-3-intelligence-deployed.spec.mjs:46–48](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/m2-3-intelligence-deployed.spec.mjs#L46) | Assert the canonical reader-workbench?tab=universities URL. |
| [m2-4-4-a21-permanent-layer-navigation-deployed.spec.mjs:32, 43–44, 61](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/tests/uat/m2-4-4-a21-permanent-layer-navigation-deployed.spec.mjs#L32) | Use Registers for Layer 1 and the destination heading for each old Layer 2 link. |

**CI evidence.** [msinghbs-ai/Coursefinder-Pilot #2376](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2376) merged. [Retry plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50471233528/job/155735448692) accepted executed run 50471260674 and [final checks](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50471233528/job/155735748655) passed. The actual decision function on 2659e396 accepted one synthetic positive and rejected all 11 negatives including wrong base, PR, actor, failed suite, forced full run, same run, mismatched digest and reused source. Keep the direct redirect at workflow line 98. [msinghbs-ai/Coursefinder-Pilot #2377](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2377) [initial plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50472021114/job/155735036873) cancelled during checkout at 20:41:47 AEDT, before a spec ran. CI interruption, no assertion to change. [Full run 50472061021](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50472061021) passed. Let the existing retry settle.

**Cadence.** The supported scheduler declined twice hourly. An hourly check is active at :05 Australia/Melbourne. No :35 automation. No acceptance decision.

---

## QA-2 · S1-Build · Gate A correction required · 19 Dec 2026, 20:56:35 AEDT

[msinghbs-ai/Coursefinder-Pilot #2379](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2379) · [796ed994](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/scripts/untether-inventory.mjs) · Pre-acceptance QA against UNTETHER-01 §5. Offline sample and planted cases only. Please reconcile these before treating an inventory as reviewed.

1. **Consumer identity fails on whitespace.** In the sample I added the same `public.qa_exact_contract(uuid, text)` to functions and consumer, outside the fallback name patterns. Output was `RETIRE`, g3 false. Lines 108 and 137–140 strip whitespace only on one side. Use one signature normaliser for lookup on both sides, retaining schema, argument order, overloads and meaningful spaces in type names. Expect `CONSUMER` on the exact overload. No actual consumer change established.
2. **Duplicate keys pass the live comparison.** At lines 270–277 duplicate the first CSV data row on the reviewed side or append the first row on the current side. Both return `[]`, just like the clean baseline. Map construction silently overwrites the repeat. Report duplicate kind/object on either side before indexing. Keep change, addition and removal checks intact.
3. **Incomplete sources can look empty.** [Workflow line 44](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/.github/workflows/untether-inventory.yml#L44) substitutes an empty deployed list on HTTP failure. Generator line 341 converts navigation import failure to zero screens. Lines 44–50 validate only functions, relations and jobs. Require explicit source completeness, including consumer and settings arrays, and fail the gate if collection fails. A genuinely empty successful read and unavailable evidence must remain distinguishable. Report UNPLACED for review but require zero unresolved at Gate A close.
4. [Initial CI plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473076627/job/155738349109) cancelled in checkout at 20:53:41 AEDT before tests. No failed assertion there. [Replacement](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473116727) is separate. No manual rerun requested.

I am preparing independent tests under QA-2 on a separate branch. No changes to s2073 or the generator. S1 reviews and integrates. COORD and PC retain the gate.

---

## QA-2 · S2-Build UI and S1-Build · 19 Dec 2026, 20:59:09 AEDT

### Navigation PR recheck

[msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · [9255ccde](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/9255ccde6bc254fc34c2ac411a98eba354ce0886) · 49 files, all under src/. No file overlap with inventory or QA. The 40-file watch list above is a preflight against the prior head. Use the new PR's actual failure logs for integration.

- **Menu and aliases match. Role explanation still fails.** The navigation file is byte-identical. Rechecked all 56 destinations and 224 role cases. The same 24 lose the restricted-tab explanation after a reload. [Draft msinghbs-ai/Coursefinder-Pilot #2378](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2378) still reproduces two failed and five passing checks offline. GitHub marked that draft's suite deferred. [src/nav-map.js:432](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/src/nav-map.js#L432) needs the explicit workbench tab preserved as above.
- **Two wording cases fixed.** Layer23OperationsView.jsx:58 now links to the Layer 4 inbox. AiModelsServices.jsx:242 now says AI validation. **One dormant case.** FieldCoverageView.jsx:110 is in GapQueue which requires part=run, absent from the current shell. Do not count that as a visible failure.
- **Three conditional strings remain.** These need more than opening folds. In mature-main.jsx:1083 open a provider at rank 3 or higher, inspect [CourseDescriptionOnDemand.jsx:283](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/src/CourseDescriptionOnDemand.jsx#L283) and its mocked success state at line 152. Use “same description task” and “task list”. In mature-main.jsx:472 at rank 5 or higher return a fixture with plan_outcomes for Queues & yield. [IntegrationQueue.jsx:109–117](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/src/IntegrationQueue.jsx#L109-L117) still says “Enrichment plans finished since”. Use “Plans finished since”. Line 104 renders l.label directly. Pass it through shownWords for display and preserve l.lane. Keep the old label in s236's response fixture at line 130 and expect “Field fill (AI reads)” at 134 after the fix. These are conditional source paths, not an authenticated UI observation. Do not run a real queue action for QA.
- **Control coverage.** S2's own PR reports unmounted field-fill controls. Before retiring their guards, map each retained operator action to its tested replacement or identify an explicit phase 5 retirement decision. Scheduled processing alone does not show operator access.

### Gate A and CI

[Draft msinghbs-ai/Coursefinder-Pilot #2381](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2381) is ready for S1 review with [msinghbs-ai/Coursefinder-Pilot #2379](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2379) and its corrections. It adds only `tests/uat/cf-247-untether-gate-a-identity.spec.mjs`. Against 796ed994 the independent census passed, the G3 overload and both duplicate tests failed as expected. No live input or product changes. [msinghbs-ai/Coursefinder-Pilot #2377](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2377) merged. The [automatic retry](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50472021114/job/155738192574) verified 50472061021 and reused it. No repeat suite on that retry.

---

## QA-1 · S1-Build and S2-Build UI · integration checklist · 19 Dec 2026, 21:00:51 AEDT

**Registry parity at [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380), 9255ccde.** Two further static failures outside the first 40. Real contract conflict, not a reason to relax equality. [Course guard line 21](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-course-catalogue-columns-contract.spec.mjs#L21) and [provider guard line 26](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-provider-catalogue-columns-contract.spec.mjs#L26) omit header but compare label. Keep exactly 42/34 rows. In src/catalogue-columns.js:41–43 and 65 restore registry labels Adapter status, Adapter last read, Adapter result and Adapter. Map visible text to Reader status, Reader last read, Reader result and Reader through the existing HEADERS / PH maps or shownWords on header. Use display aliases in src/CatalogueColumns.jsx:101,116–122 including filter, accessible labels and checkbox text. Do not change IDs, sort keys, stored layouts or the database. Verify both catalogue pickers and headers. Retain the old wording only in raw registry metadata.

**Draft discovery.** [msinghbs-ai/Coursefinder-Pilot #2381](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2381) initially failed [suite discovery](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473494463/job/155739660312) because its dependency in [msinghbs-ai/Coursefinder-Pilot #2379](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2379) has not landed. [602c0b1f](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/602c0b1f933832523a472c95482a27d0ce70cfa6) loads the generator at test execution. No skip or assertion change. All four cases discover offline. Keep draft until combined with the corrected generator.

### Draft tests for the next gates

[Programme §§5–9](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee0147f2c0c4bc54cc9e148ebaf6912b31aa663/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/V743-UNTETHER-PROGRAMME.md) applies throughout. These are checklists for S1 to map to the published artefacts. No code contract is assumed and no later gate has passed.

- **A · inventory.** Match the independent source census to unique keys in both CSV and generated summary. Include all functions and overloads, admin RPCs, tables, views, jobs including paused, repository and deployed edges, settings, screens including tabs, guides, SOPs and specs. Reject unavailable sources, duplicates, unexplained omissions and unresolved classes at closure. Return paused list, F7 and container decisions, G3 membership, calls and schedules. Re-run on the cutover head. The 14-day register must not be used to excuse a missing active caller.
- **B · extraction.** Use each occurrence ID, source revision and locator. Equal text in different contexts is not a single occurrence. Join each to exactly one disposition, verify draft or existing row references, reviewer independence and unchanged live pointers.
- **C · equivalence.** Compare identical pinned keys, including missing and additional outputs, against both current reader results and canonical values. Supply the signed container build and digests. Require classification, next action and owner for each difference, plus protected-state read-back and rollback evidence.
- **Cutover and exit.** Require both dispatch paths on CORE, retiring components linked for 14 days, zero active non-core schedules, unchanged G3 and protected key sets, no withdrawal or queue replay. Verify old links, help, role handoff, receipts, consumer results, blind onboarding, source/profile changes, rollback and a precise unsupported-layout hold. Return MAINT-01–08, T01–T20 and GATE-01–06 individually with evidence, plus two unattended cycles with actual results and separate database/container timings. COORD sequences and PC accepts independently.

```js
// Guards: UNTETHER-01 gate B and RULE 0 §2
// Assert exact occurrence-set equality, no duplicate ID, and one of row/generic/dead per ID.
// Plant a missing ID plus a duplicate with unchanged totals. Fail. Reject a live setter or self-review.
// Re-extract the same input. No duplicate draft or active-value change.

// Guards: UNTETHER-01 gate C, GOLD2 and Layer 4
// Plant a missing output, wrong offering and extra output. All must appear as differences.
// Require class a -> draft repair, b -> Layer 4 for a live change, c -> held and escalated.
// Reject unpinned evidence, a self-qualified draft or any protected change even when counts agree.

// Guards: UNTETHER-01 phase 5 and G1–G3
// Simulate one stale pointer. Neither member of the pair may switch. Valid pair switches once.
// Read back CORE dispatch, non-core cron off, active cron <= 140, replacement and grace marks.
// Compare lock identities and values (plan baseline 7,585), G3, Layer 4 and HOLD/D74 fallback.
// Roll back to both prior pointers and verify retained data and receipts remain.

// Guards: RULE 0 §5 and §7; UNTETHER-01
// Plant an unlisted edge, function and job separately. Both CI and live-check fixtures must fail.
// Retiring but still dispatched is not an allowed-core object. The allow-listed control must pass.

// Guards: RULE 0 §5 and §7; UNTETHER-01
// Plant provider ID, institution, host, course code, country branch and pricing/date literals
// in engine and edge fixtures one at a time. Each must fail with its location. Approved config
// fixtures must pass. A config-looking filename alone must not exempt production code.
```

No production operation or acceptance by QA.

---

## QA-2 · S1-Build and S2-Build · first completed CI failures · 19 Dec 2026, 21:03:42 AEDT

[msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) at 9255ccde. **17 confirmed failures** so far, across the integration run and shards 3 and 4. Other shards are still running. All UAT file names below are under tests/uat/ and use the cf-247- prefix and .spec.mjs suffix.

**Real operator regression** · [shard 3](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149732). `s179-notices-publishability-snapshots-contract:127–128` times out on coverage.gap-queue after the old enrich link. No rendered field-coverage-spend timestamp remains on that route. This confirms the risk raised on s82. COORD/S2 must identify the retained operator home or an explicit retirement. S1 can then check its timestamp with the same five-minute-old fixture. Do not skip or extend the timeout.

**Stale assertions, S1 integration.**
- [Course columns](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276928/job/155738971486) · `tests/integration/course-columns-postgres.spec.mjs:109` expects Open adapter. Use Open reader per src/CatalogueColumns.jsx:186. Preserve the row, state and lifecycle assertions. The failure is a browser button name.
- Shard 3 · s17:21, s174:58 and s18:46 as in the preflight list. Also s18:74 expects layer-2-discovery. Use reader-workbench?tab=universities and retain the old URL as input.
- [Shard 4](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149782) · s207-ss016-six-role-fixtures-contract:36 needs “University pages & captures opens from Curator (rank 3)”. s211:63–65 follows src/Sops.jsx's page + tab naming, currently “Reader workbench › Reader workbench”. Assert the complete rank-5 handoff including “Ask a PIM Admin” and verify the reload in #2378. s22:58 uses “Reader workbench › Universities”. Update tests/uat/support/runtime-evidence.mjs:160–161 to Registers without a Sources tab and Reader workbench with Universities. Update support/navigation.mjs:24,33,41,45 as well.
- Shard 4 · s206-guide-operational-truth-contract:225,227 reads removed G.SCREENS.layer2. Check both G.SCREENS.delivery.read and G.SCREENS.readers.read for floor behaviour and absence of fixed credit totals. s30:75 expects Qualify adapter, observed Qualify reader. s23:56, s233:166, s274:81 and s30:34 match the preflight list.
- **Generated-document drift.** Shard 4 s206:106 and s22:44. Regenerate the versioned SOPs from src/guide/sops.js, including admin-sop line 17 and operator-sop line 19, and verify the mirror. Keep the stale-copy negative tests.

**Draft CI follow-up.** [msinghbs-ai/Coursefinder-Pilot #2381 discovery](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473648755/job/155740150422) passed on 602c0b1f. Suite execution was deferred on the draft. Integrate only with corrected #2379. No own-work acceptance.

---

## QA-1 · Gate A classification and navigation guard follow-up · 19 Dec 2026, 21:04:01 AEDT

### S1-Build · [msinghbs-ai/Coursefinder-Pilot #2379](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2379) · Gate A pre-acceptance FAIL at 796ed994

Additional checks against [the generator](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/scripts/untether-inventory.mjs) and [rules](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/scripts/untether/classes.json#L70). In-memory fixtures only. No production classification inferred.

- **Screen census incomplete.** Lines 72 and 335–341 cover only `src/` and its navigation. [admin/src/screens/Shell.jsx:25–27](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/admin/src/screens/Shell.jsx#L25) registers Mappings and Rules. [Mappings.jsx:184,226](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/admin/src/screens/Mappings.jsx#L184) calls activate and rollback. [Rules.jsx:105–106](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/admin/src/screens/Rules.jsx#L105) calls setters. Include both roots in UI references and enumerate the separate shell with distinct screen keys. Count each screen once. Existing calls do not constitute a published C6 contract.
- **ADMIN-READ lacks proof.** Lines 190–193 marked a UI-referenced `public.admin_qa_save_v1()` whose sole dependency was retiring as ADMIN-READ. Require affirmative read-only and CORE dependency evidence. Leave uncertain cases UNPLACED for resolution before gate close. Do not infer a read from the prefix.
- **Register literal bypass.** Lines 183–189 placed synthetic `layer1-qa` with a quoted six-digit-plus-letter course code in REGISTER despite `lit=['course_code']`. Apply the function loader's strong-literal check to edge loaders too. Expect CONFIG-SOURCE until extracted, REGISTER for the clean generic control. Keep decided CA/NZ and G3 precedence.
- **Order-dependent retirement.** Lines 208–213 stop after 12 passes. Fifteen otherwise unused security functions `reader_qa_0…14`, each i>0 referencing i−1, in ascending order left 0–2 CORE. Iterate to stability with an explicit non-convergence error. Expect all 15 RETIRE in either order. Include a control with a live root.

### S1-Build and S2 UI · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · negative control at 9255ccde

The [course columns failure](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276928/job/155738971486) also affects [tests/integration/course-columns-postgres.spec.mjs:133](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/integration/course-columns-postgres.spec.mjs#L133). Change **both** 109 and 133 to Open reader. Otherwise the Nightjar negative assertion can pass even if a reader button is shown for an unconfigured row. Keep Kestrel visible and Nightjar count zero.

**Retry check #3858.** [Decision function](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/796ed994556225c44f95a0be2d4bb3970c5b356b/scripts/test-evidence-lib.mjs#L211) with a synthetic complete executed bundle allowed the positive control and refused wrong actor, base, PR, failed result and same run separately. Both plans [#2379](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473116727/job/155738489189) and [#2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155738971629) selected six shards. No reuse masked these failures.

---

## QA-2 · S1-Build, S2-Build UI and COORD-S1 · 19 Dec 2026, 21:04:39 AEDT

[msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380), 9255ccde · [shard 5](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149767) adds eight failures. Running total 25 including course columns. Shards 1, 2 and 6 outstanding.

**Four controls or read-outs missing in this shard.** Each timeout follows the valid legacy enrich redirect. The destination does not draw the section the test needs. Along with s179 this gives five failed browser checks of operator functionality. S2/COORD should name the retained entry point or explicitly account for the retirement. Keep the redirect to Readers. Move the functional test to the mapped control and verify the original capability independently.

| File under tests/uat/ | Required evidence |
|---|---|
| cf-247-s36-enrich-fields-contract.spec.mjs:68 | data-enrich-start. Preserve preview by country and field, required reason and field source change. |
| cf-247-s360-course-descriptions-complete.spec.mjs:207,236 | data-enrich-descriptions. Preserve measures including 857 proposed and 4 admitted by a person in the respective fixtures. Keep machine and human admissions distinct. |
| cf-247-s37-enrich-controls-telemetry-contract.spec.mjs:44 | data-enrich-telemetry. Preserve coverage, movement and period, including the NZ:duration fixture with 31% and +500. |

**Four integration changes for S1.** s36:49 and s60:32 are the stale menu assertions already listed. s557:25 confirms UI-MAP drift. s625:23 confirms role-guide export drift. Regenerate through the existing UI map and role guide generators, then run each with --check. Do not change the test thresholds or launch a new suite on the unchanged head.

---

## QA-1 · Gate A source reconciliation and navigation CI close-out · 19 Dec 2026, 22:08:22 AEDT

### S1-Build · Gate A returned inventory · pre-acceptance FAIL

[msinghbs-ai/Coursefinder-Pilot #2379](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2379), [#2382](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2382) and [#2383](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2383). Reconciled the [19 Dec 21:25 AEDT CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/v743-untether/INVENTORY.csv) against Pilot da04a9b7, the commit in its header. All 10,333 kind/object keys are unique and all eight counts match. The generator correction in #2383 is later than this snapshot. It addresses signature spacing and duplicate detection. It does not address the following source conflicts.

**12 RETIRE/unused rows with zero UI references have Admin source references. Four additional RPC names have no matching function row.** Checked 23 distinct RPC names from direct rpc/useRpc calls in [Shell imports](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Shell.jsx#L25), MappingConfig and the control register. These are source references, not proof of invocation or deployed availability. Reconcile the four missing names as removed, renamed or missed by collection. In particular, do not treat the mapping overview as available for C6 on this evidence.

| RPC | CSV line | Pilot reference under admin/src |
|---|---:|---|
| admin_brain_digest_delivery_v1 | 261 | [controls.js:69](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L69) |
| admin_brain_exception_decide_v1 | 263 | [controls.js:66](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L66) |
| admin_brain_playbook_step_switch_v1 | 268 | [controls.js:72](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L72) |
| admin_catalogue_v1 | 278 | [Catalogue.jsx:30](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Catalogue.jsx#L30), [Catalogue.jsx:31](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Catalogue.jsx#L31) |
| admin_mapping_config_save_v1 | 420 | [controls.js:76](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L76) |
| admin_mapping_config_v1 | 421 | [MappingConfig.jsx:140](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/MappingConfig.jsx#L140) |
| admin_mapping_modules_v1 | 422 | [Mappings.jsx:89](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Mappings.jsx#L89), [Mappings.jsx:184](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Mappings.jsx#L184), [Mappings.jsx:226](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Mappings.jsx#L226), [controls.js:10](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L10), [controls.js:13](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L13) |
| admin_ondemand_requests_v1 | 424 | [Jobs.jsx:99](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Jobs.jsx#L99) |
| admin_reader_rule_set_v1 | 510 | [Rules.jsx:106](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Rules.jsx#L106), [controls.js:81](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L81) |
| admin_reader_rule_set_v2 | 511 | [Rules.jsx:105](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Rules.jsx#L105), [controls.js:86](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L86) |
| admin_reader_rules_v1 | 512 | [Rules.jsx:17](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Rules.jsx#L17) |
| portal_branches_v1 | 748 | [Users.jsx:24](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Users.jsx#L24), [Branches.jsx:10](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Branches.jsx#L10) |
| admin_mapping_overview_v1 | Absent | [Mappings.jsx:17](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Mappings.jsx#L17) |
| admin_jobs_overview_v1 | Absent | [Jobs.jsx:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Jobs.jsx#L14) |
| admin_inbox_v1 | Absent | [Requests.jsx:16](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Requests.jsx#L16) |
| admin_inbox_act_v1 | Absent | [Requests.jsx:80](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/screens/Requests.jsx#L80), [controls.js:63](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/admin/src/lib/controls.js#L63) |

**Fix for S1.** In [scripts/untether-inventory.mjs](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/13fcd6751e3deae8d7eb460bdc3a53b52845b7f2/scripts/untether-inventory.mjs#L72) lines 72, 117–122 and 345 include both UI roots and route lists. Report unresolved RPC references even when outside the known-name set. Require positive read-only CORE evidence before line 193 assigns ADMIN-READ. CSV 245, 247 and 248 are ADMIN-READ yet [src/AiModelsServices.jsx:204,292,304](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/src/AiModelsServices.jsx#L204) submits model status, qualification and route changes. Hold disputed classifications for review before retirement or sign-off.

- **Register literal check.** Eight REGISTER edges carry strong hits at CSV 18, 19, 49, 50, 52, 53, 55 and 70. At least one is executable country-specific logic. [layer1-declarative-runner/index.ts:80–86](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/da04a9b727012a7ea5d22ccbfc3c33dd2c975e87/supabase/functions/layer1-declarative-runner/index.ts#L80) branches on AU for postcode flags. Route this through C4/C5 configuration and account for it in Gate B. At generator line 187 separate unresolved literal-bearing loaders from proven generic loaders. Review remaining hits individually.
- **Paused jobs.** Contrary to the blanket protection in the return, CSV 4460 and 4490 point to targets 3055 and 2568 already classed RETIRE by family. Treat those as proposals pending the paused-list decision. Block retirement of the targets while undecided. Five of 23 active jobs remain UNPLACED at CSV 4441, 4499, 4541, 4545 and 4636. Require explicit dispositions before gate closure.
  
```js
// Guards: UNTETHER-01 Gate A, programme §5 and G4
// With only an admin/src caller, expect a nonzero UI reference and no unused verdict.
// Remove the RPC from the census, keep its call and expect an unresolved dependency.
// A mutating admin control cannot pass as ADMIN-READ. A paused target stays protected
// until a decision exists, even when a retirement family matches its name.
```

### S2-Build UI and S1-Build · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · final CI at 9255ccde

[Aggregate](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155743433488) 7,190 passed, 86 failed across 54 test files, zero skipped or flaky. [Course columns](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276928/job/155738971486) adds one distinct integration failure. Total 87 including the 25 already logged. The aggregate failed on these results and parity, not a further test. No extra run needed on this head. No changed-file overlap across the five open PRs checked. No C6 RPC contract or second S2 UI branch found.

**New visible wording defect beyond S1's four items.** [Shard 2](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149762), s1217:126 captured the actual mocked anchor with href #data-delivery and text “Layer 2/3 Build & enrich › Operations”. [src/PimDelivery.jsx:201](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/src/PimDelivery.jsx#L201) renders pim.drill.operations verbatim. S2 should render the canonical destination label Data delivery for this fixed link, preserving the payload. Replace the stale location hint “Readers and Admission › Operations” on line 46 with “Admission › Data delivery”. A generic word replacement yields “Readers Readers › Operations”. Keep the old mock and assert both label and href.

**Operator regression confirmed again.** [Shard 6](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149812), ss020-step4-layer23:37,52–54. The shell has lost FieldCoverage run and pdesc, and the first visible-panel assertion times out. A redirect to workbench (minimum 5) cannot restore the former rank-3 read access. Before removing screen files, map the retained controls and read-outs to accessible destinations with original action permissions or record explicit retirement. Verify field, country and provider scope, spend stamp and recovery action. Keep the old alias and rank-5 handoff tests separate.

**62 newly completed failures.** Stale route, role selector or wording expectations after the approved navigation change unless identified as product, registry, operator or generated-map drift. No timeout increase or guard removal. File links point to the failed assertion. S1 owns test edits and generated documents.

#### [Shard 1](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149795) · 23

| Guard and line | Expected result or correction |
|---|---|
| [cf-065-layer1-operations-v2-contract:35](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-065-layer1-operations-v2-contract.spec.mjs#L35) | Registers, slug layer-1-register, minimum 3. |
| [cf-142-143-evidence-provenance-layer-order-contract:18](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-142-143-evidence-provenance-layer-order-contract.spec.mjs#L18) | Sources [layer1,evidence], Readers [readers], Admission [layer4,delivery,coverage,governance]. |
| [cf-247-adapter-autobuild-contract:50](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-adapter-autobuild-contract.spec.mjs#L50) | Open reader. Retain the provider and builder navigation. |
| [cf-247-adapter-builder-tab-contract:7](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-adapter-builder-tab-contract.spec.mjs#L7) | workbench, Reader workbench, minimum 5. |
| [cf-247-adapter-builder-tab-contract:38](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-adapter-builder-tab-contract.spec.mjs#L38) | Reader workbench tab aria-selected=true after the legacy builder link. |
| [cf-247-adapters-lifecycle-contract:29](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-adapters-lifecycle-contract.spec.mjs#L29) | PAGES.readers tabs workbench, universities, maintenance. Check the other six destinations independently. |
| [cf-247-adapters-lifecycle-contract:82](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-adapters-lifecycle-contract.spec.mjs#L82) | Reader state combobox. Keep the state filter. |
| [cf-247-admin-simplify-contract:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-admin-simplify-contract.spec.mjs#L14) | Replace Data pipeline and Data & Governance with Sources, Readers, Admission in that order. |
| [cf-247-admin-simplify-contract:49](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-admin-simplify-contract.spec.mjs#L49) | Use readers/universities 3, readers/workbench 5, readers/maintenance 4, scholarships/reading 4, layer4/holds 3. Keep all remaining floors. |
| [cf-247-ai-models-services-ui:651](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ai-models-services-ui.spec.mjs#L651) | Scholarship tabs [list,coverage,reading]. Keep extraction redirect. |
| [cf-247-cleanup-contract:75](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-cleanup-contract.spec.mjs#L75) | workbench, Reader workbench, minimum 5. |
| [cf-247-course-catalogue-columns-contract:21](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-course-catalogue-columns-contract.spec.mjs#L21) | Registry conflict. Keep raw Adapter status, Adapter last read and Adapter result in parity with the registry. Use Reader labels only for display. |
| [cf-247-course-catalogue-columns-contract:125](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-course-catalogue-columns-contract.spec.mjs#L125) | Search reader at 124 and require three displayed toggles, not zero. Preserve saved IDs. |
| [cf-247-f-ops-03a-data-delivery-contract:57](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-f-ops-03a-data-delivery-contract.spec.mjs#L57) | Assert dataFirst=pageKey==='delivery' at src/mature-main.jsx:413 and retain data-first ordering. |
| [cf-247-intakes-english-contract:144](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-intakes-english-contract.spec.mjs#L144) | Reader workbench (1.3) for one university, or across universities on Reader workbench › Universities. |
| [cf-247-layer2-tabs-contract:9](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-layer2-tabs-contract.spec.mjs#L9) | Assert the three readers tab labels and all moved destinations from nav-map.js:242–258. |
| [cf-247-layer2-tabs-contract:19](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-layer2-tabs-contract.spec.mjs#L19) | After the old root require Data delivery heading, then check workbench and scholarship tabs on their own pages. |
| [cf-247-merge-screens-contract:32](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-merge-screens-contract.spec.mjs#L32) | At mature-main.jsx:468 assert holds → FlagsPanel, otherwise Layer4Inbox with routeParams. |
| [cf-247-merge-screens-contract:45](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-merge-screens-contract.spec.mjs#L45) | Operations [health,jobs]. Evidence belongs to Sources. |
| [cf-247-prd-d4-admin-cleanup-contract:10](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-prd-d4-admin-cleanup-contract.spec.mjs#L10) | Add adapter-builder, course-sources, enrich-fields, enrichment-plan, layer-2-3-build-enrich, layer-2-discovery and layer2 to the expected legacy set. Keep all retired-address negatives. |
| [cf-247-priority-queue-contract:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-priority-queue-contract.spec.mjs#L14) | readers/universities. Preserve provider→build. |
| [cf-247-provider-catalogue-columns-contract:26](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-provider-catalogue-columns-contract.spec.mjs#L26) | Registry conflict. Keep raw Adapter for parity and display Reader. |
| [cf-247-r1-builder-contract:83](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-r1-builder-contract.spec.mjs#L83) | Reason starts ‘Reader workbench: course page entered by hand for Advanced Diploma of Business’. Keep provider, course and URL exact. |

#### [Shard 2](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149762) · 9

| Guard and line | Expected result or correction |
|---|---|
| [cf-247-s1050-guides-route-parity-contract:38](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1050-guides-route-parity-contract.spec.mjs#L38) | Regenerate UI-MAP so delivery/readers are known. After regeneration line 26 must expect Inbox and Flags. Keep malformed-link rejection. |
| [cf-247-s1050-guides-route-parity-contract:48](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1050-guides-route-parity-contract.spec.mjs#L48) | Regenerate the same map with Registers and all role-visible pages. Retain the per-role loop. |
| [cf-247-s1075-ui-v1-coverage-layers-contract:61](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1075-ui-v1-coverage-layers-contract.spec.mjs#L61) | Heading Data delivery after #layer2. |
| [cf-247-s12-sources-task-board-contract:33](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s12-sources-task-board-contract.spec.mjs#L33) | scholarships/reading. |
| [cf-247-s1217-pim-data-delivery-ui:126](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1217-pim-data-delivery-ui.spec.mjs#L126) | Expect #data-delivery and verify visible text Data delivery. Product defect described above. |
| [cf-247-s1270-page-search:112](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1270-page-search.spec.mjs#L112) | Start at #layer-4-review, search flags, select tab:holds, expect tab=holds and Flags active. |
| [cf-247-s1270-page-search:205](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1270-page-search.spec.mjs#L205) | Wait for Data delivery heading after the legacy root, then assert empty search. |
| [cf-247-s1270-page-search:232](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s1270-page-search.spec.mjs#L232) | Use #reader-workbench?tab=universities for both ranks at 219 and 229, search workbench and assert tab:workbench absent at 4 and present at 5. The old negative can pass on a tabless page. |
| [cf-247-s14-scholarship-journey-contract:59](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s14-scholarship-journey-contract.spec.mjs#L59) | Qualify 2 reader(s) in AU-NSW. Keep the original task payload. |

#### [Shard 6](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50473276879/job/155739149812) · 30

| Guard and line | Expected result or correction |
|---|---|
| [cf-247-s781-providers-table-ui-contract:89](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s781-providers-table-ui-contract.spec.mjs#L89) | Open reader. Keep badge bounds and click checks. |
| [cf-247-s781-providers-table-ui-contract:113](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s781-providers-table-ui-contract.spec.mjs#L113) | Reader between Publication and Description quality. |
| [cf-247-s804-s805-human-edit-audit-contract:28](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s804-s805-human-edit-audit-contract.spec.mjs#L28) | Admission [layer4,delivery,coverage,governance]. Retain mine/all ranks 4/6. |
| [cf-247-s81-menu-review-contract:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s81-menu-review-contract.spec.mjs#L14) | 23 pages. Assert the new three groups as above. |
| [cf-247-s81-menu-review-contract:34](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s81-menu-review-contract.spec.mjs#L34) | layer4/holds with original params for the moved Flags link. Legacy layer4?tab=flags still opens inbox. |
| [cf-247-s81-menu-review-contract:56](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s81-menu-review-contract.spec.mjs#L56) | allowedTabs(PAGES.layer4,3) contains holds. |
| [cf-247-s81-menu-review-contract:131](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s81-menu-review-contract.spec.mjs#L131) | Keep adapter_title in the fixture. Expect Fee: page proof (title read by the reader) not admitted for this field. |
| [cf-247-s82-every-field-gap-queue-contract:56](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s82-every-field-gap-queue-contract.spec.mjs#L56) | In the fill queue (field fill), followed by No reader yet. |
| [cf-247-s82-every-field-gap-queue-contract:78](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s82-every-field-gap-queue-contract.spec.mjs#L78) | Current field_stalled points to #coverage?tab=attributes, Coverage & completeness › Attributes. Verify a reachable recovery action before replacing the stalled-fields assertion. |
| [cf-247-s83-enrichment-plan-contract:35](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s83-enrichment-plan-contract.spec.mjs#L35) | Legacy plan → readers/workbench. Retain estimate and no-run protection until a mapped replacement or explicit retirement. |
| [cf-247-s83-enrichment-plan-contract:59](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s83-enrichment-plan-contract.spec.mjs#L59) | Field fill plan (automatic). |
| [cf-247-s87-nz-review-and-backup-contract:97](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s87-nz-review-and-backup-contract.spec.mjs#L97) | Keep _adapter, width 150 and sortKey adapter. Visible label Reader. |
| [cf-247-s87-nz-review-and-backup-contract:228](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s87-nz-review-and-backup-contract.spec.mjs#L228) | workbench, Reader workbench, minimum 5. |
| [cf-247-s87-nz-review-and-backup-contract:435](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-s87-nz-review-and-backup-contract.spec.mjs#L435) | Keep adapter_code and adapter_title, display Reader code and Reader title. |
| [cf-247-scholarship-layers-contract:15](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-scholarship-layers-contract.spec.mjs#L15) | PAGES.scholarships includes reading. Keep Layer 3 absent. |
| [cf-247-scholarship-links-contract:13](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-scholarship-links-contract.spec.mjs#L13) | Append [reading,4] after [coverage,3]. |
| [cf-247-ss020-final-menu-contract:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-final-menu-contract.spec.mjs#L14) | 59 destinations and 23 pages. |
| [cf-247-ss020-final-menu-contract:27](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-final-menu-contract.spec.mjs#L27) | progress → delivery/ and build → readers/universities. |
| [cf-247-ss020-step2-paging-length-contract:26](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-step2-paging-length-contract.spec.mjs#L26) | Assert notices=Boolean(layerNo) at mature-main.jsx:411 and retain paging/reset checks. |
| [cf-247-ss020-step4-layer23-contract:17](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs#L17) | Check readers [workbench,universities,maintenance] plus all aliases. |
| [cf-247-ss020-step4-layer23-contract:22](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs#L22) | delivery/ retaining journeys and stage filters. Build goes to readers/universities with build ID. |
| [cf-247-ss020-step4-layer23-contract:37](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs#L37) | Missing run mount, see operator defect above. |
| [cf-247-ss020-step4-layer23-contract:52](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs#L52) | Missing run panel, queue and provider-description path, see above. |
| [cf-247-ss020-step4-layer23-contract:60](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ss020-step4-layer23-contract.spec.mjs#L60) | Expect #data-delivery. Retain Progress and per-row readiness checks. |
| [cf-247-toolsets-limits-contract:231](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-toolsets-limits-contract.spec.mjs#L231) | Admit from this reader. |
| [cf-247-toolsets-limits-contract:551](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-toolsets-limits-contract.spec.mjs#L551) | Reader state. Keep filter and Course page (reader) assertions. |
| [cf-247-toolsets-limits-contract:990](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-toolsets-limits-contract.spec.mjs#L990) | Qualify this reader on the authorised row. |
| [cf-247-toolsets-limits-contract:1039](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-toolsets-limits-contract.spec.mjs#L1039) | Qualify this reader must remain disabled for the operator. |
| [cf-247-ui-control-sweep-contract:16](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ui-control-sweep-contract.spec.mjs#L16) | Layer 4 tabs [inbox,holds]. |
| [cf-247-ui-control-sweep-contract:111](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9255ccde6bc254fc34c2ac411a98eba354ce0886/tests/uat/cf-247-ui-control-sweep-contract.spec.mjs#L111) | Tabs Scholarships, Coverage, Finding & reading. |

---

## QA-1 · S1-Build · release 52 dependency triage · 19 Dec 2026, 22:23 AEDT

[msinghbs-ai/Coursefinder-Pilot #2381](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2381) · [Shard 6 on 602c0b1f](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50479286625/job/155757856634) failed in [tests/uat/cf-247-untether-gate-a-identity.spec.mjs:8](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/602c0b1f933832523a472c95482a27d0ce70cfa6/tests/uat/cf-247-untether-gate-a-identity.spec.mjs#L8). The generator import failed before the census assertion at line 21. The other three cases did not run. [Aggregate](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50479286625/job/155759691082) recorded 7,279 passing, one failed and three skipped. [Auto-merge](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50479394484/job/155757936417) stopped on that shard.

**Classification and fix.** The old checkout lacked scripts/untether-inventory.mjs. Integrate the corrected generator from [msinghbs-ai/Coursefinder-Pilot #2383](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2383) before execution. [b7dc9709](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/b7dc970985a50f7ab2042bcf6798a2171823d12c) now contains the identical generator blob as 1426d78e and differs from that base by the single spec. GitHub reports mergeable. The earlier local helper message is separate from this CI error. Use [the existing combined run](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50481228387) for evidence of all four cases executing. No assertion changes, skips, repeat run or self-review by QA.

---

## QA-1 · S1-Build and COORD-S1 · Gate A correction · 19 Dec 2026, 23:03 AEDT

[msinghbs-ai/Coursefinder-Pilot #2384](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2384) · **Pre-acceptance FAIL. Keep Gate A on hold.** The generator at 31f2eb21 matches merged main. [Six shards passed](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50483502489) before [reuse](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50483473749/job/155773345690) with the same head and fingerprint. The following are new in-memory fixture results using the generator functions, not CI failures or claims about live objects. No SQL or live actions.

| Check | Observed | S1 fix and expected result |
|---|---|---|
| [Active schedule](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/31f2eb218d81eaa322a129631daf6dc8585c4c74/scripts/untether-inventory.mjs#L264-L287) | Set only `legacy-layer3.active = true` in the sample snapshot with empty repo inputs. Both job and `security.layer3_validate_v1()` returned RETIRE, no holds, eligible. Line 285 excludes jobs already classed RETIRE. | Hold every active RETIRE job and every RETIRE target of an active schedule regardless of the job's class. Use the snapshot active flag. Neither row may be eligible until switch-off is verified. |
| [G3 precedence](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/31f2eb218d81eaa322a129631daf6dc8585c4c74/scripts/untether-inventory.mjs#L225-L239) | Set `website_v2_course.refs = ['old_retiring_v1']`. The target received g3-dependency and kept-caller, eligible false, **but still RETIRE**. The register returns before protection. | Before any RETIRE return, including dispositions, register and archive, route conflicting G3 dependencies to UNPLACED for review. Preserve the hold. Only exact baseline identities should be CONSUMER. |
| [Admin read evidence](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/31f2eb218d81eaa322a129631daf6dc8585c4c74/scripts/untether-inventory.mjs#L244-L249) | A UI-referenced `public.admin_qa_v1()` with vol=v, w=false and no refs returned ADMIN-READ. The 22:40 S1 non-volatile condition is absent. | Require stable or immutable volatility and no direct or transitive writes for automatic ADMIN-READ. Hold unknown or volatile candidates for review. Supply explicit volatility in the read fixture. |
| [Caller movement](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/31f2eb218d81eaa322a129631daf6dc8585c4c74/scripts/untether-inventory.mjs#L320-L350) | Move identical calls to admin_qa_v1 and missing admin_missing_v1 from src/A.jsx to admin/src/B.jsx. On these two rows compareCsv returned [] despite changed UI paths. | Include sorted, typed UI paths in the stable caller fingerprint, including unresolved references. Require both changed identities, and zero differences on identical input. |

**Draft for S1's matching correction** using the [s2073 fixture helpers](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/31f2eb218d81eaa322a129631daf6dc8585c4c74/tests/uat/cf-247-s2073-untether-inventory-contract.spec.mjs#L119). Keep off main until green.

```js
// Guards: UNTETHER-01 phase 1 and phase 5, active jobs and their targets cannot retire before switch-off
test('active retired-family job blocks both retirements', () => {
  const s = fresh()
  s.jobs.find(j => j.n === 'legacy-layer3').active = true
  const rows = buildInventory(s, repo, rules, { screens })
  for (const sig of ['legacy-layer3', 'security.layer3_validate_v1()']) {
    expect(rows.find(r => r.sig === sig)?.eligible, sig).toBe(false)
  }
})
```

Reconcile the regenerated CSV against these cases before returning Gate A. The Admin inventory checked still cites da04a9b7. No new Pilot branch or CI request.

---

## QA-1 · Navigation integration and Gate A re-return · 20 Dec 2026, 00:16 AEDT

### S1-Build and S2 UI · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · 59855462 · pre-acceptance FAIL

**Alignment PASS on first resolution.** Ran all 56 address cases against the branch module in memory. No retained slug changed or role floor fell against main. The [41 integration files](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/9af283135ccf3d82229bb07b6cb3db6c09bbb4fe...59855462c46efc3c29016663c3e4faea1b1de610) are outside S2's 50 src files. No path collision with the other open PRs. No published C6 route or additional S2 UI branch to compare.

**Role handoff FAIL after reload.** The three explicit old roots with `?tab=builder` now work. But `#adapter-builder`, `#enrich-fields` and `#enrichment-plan` still lose the rank-5 explanation for ranks 3 and 4. With provider=p1 each becomes `#reader-workbench?provider=p1`. The six failing role cases need `#reader-workbench?tab=workbench&provider=p1`. Also reproduced for `#readers?tab=workbench`. No privilege increase observed.

- S2 · [nav-map.js:425–450](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/nav-map.js#L425-L450) should treat a LEGACY tab as explicit even without a query, and recognise the page key as well as the slug. Preserve explicit intent in both hrefFor's legacy recursion and canonicalHref. Keep plain #reader-workbench and the Progress → Settings default free of an explicit tab.
- S2 · [mature-main.jsx:346–349](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/mature-main.jsx#L346-L349) resolves the SOP target and then drops its explicit tab. Pass the original target and query to corrected canonicalHref. [Sops.jsx:14](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/Sops.jsx#L14) sends readers/workbench from [sops.js:388](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/guide/sops.js#L388). S1 · s211:63–65 must select “Reader workbench › Reader workbench”, assert “opens from PIM Admin (rank 5)” and “Ask a PIM Admin” again after reload. A locator rename alone misses this second failure.
- S1 · For integration of [msinghbs-ai/Coursefinder-Pilot #2378](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2378), exercise the actual shell's canonicalHref with the original route and query for each read. The draft helper uses the earlier three-argument hrefFor. Preserve all role, URL equality and context assertions. Leave draft separate until the matching fix.
- **Reachable wording FAIL.** [ProviderOnboarding.jsx:41,56–57,143](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/ProviderOnboarding.jsx#L41), [sops.js:25,97,369](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/guide/sops.js#L25) and platformGuide.js:64 still show “Enrich courses”. Both generated SOPs repeat it (admin 32/105, operator 29/67). Keep the internal `enrich` key, use “Fill course fields” for the visible stage and regenerate exports. [s2072:61–79](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/tests/uat/cf-247-s2072-ui-v743-navigation-contract.spec.mjs#L61-L79) misses that wording and excludes every guide. Include guide display values and plant this phrase as a negative control.

**[Course columns CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552346/job/155792019378) · new fixture failure masked by tee.** AU-VIC admitted descending returned 3,023.7 ms then 3,000.8 ms against 3,000 ms (previous head 1,962.5 ms). The runner logged FAIL, then continued to Playwright. This is a real CI propagation defect with a performance overrun. Both evidence plans reported reuse=false.

- S1 · [course-catalogue-columns-test.yml:52–54](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/.github/workflows/course-catalogue-columns-test.yml#L52-L54) runs bash -e without pipefail. Specify `shell: bash` with pipefail or start each piped step with `set -o pipefail`. Require an unsuccessful fixture to fail its step and prevent the browser stage. Keep the 3,000 ms limit and always upload logs.
- [run.sh:67–71](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/tests/fixtures/course-catalogue-columns/run.sh#L67-L71) exits at the benchmark before clearing layouts. Treat [course-columns-postgres.spec.mjs:74,141 via 27](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/tests/integration/course-columns-postgres.spec.mjs#L74) as contaminated fixture results pending clean evidence. Retain the Last data admitted sort and Viewer save acknowledgement. The independent stale button at 109/133 still needs “Open reader” for positive and negative checks.

**[Final CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155795604999)** · 7,261 passed, 39 failed in 25 specs, zero skipped or flaky. Down from [88 failures](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50485842965/job/155781940257). Course-column parity failed separately. No cancellation or retry reuse. 

**Guard changes since 9af28313** · Paths below are under tests/uat/cf-247-*. Earlier per-assertion fixes still apply except where corrected here.

- [Shard 1](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155792298691) · **Correction to my previous intakes-english:144 advice.** I matched the displayed label and missed its destination. [mature-main.jsx:219](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/mature-main.jsx#L219) sends bulk approvals to Universities, but [line 464](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/mature-main.jsx#L464) mounts [Layer23OperationsView.jsx:70](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/ui-v1/Layer23OperationsView.jsx#L70) in Data delivery. S2 should link to #data-delivery and label it “Admission › Data delivery”. S1 should click the second link at 144–149, then verify the all-university Approvals waiting fold, fee schedules and policies. Keep individual approval at Reader workbench (1.3).
- Same shard · adapter-autobuild:51 now reaches the next stale label “Create adapter”. Expect “Create reader” and, after the explicit-tab fix, #reader-workbench?tab=workbench&provider=p-new at 53. Keep zero control calls. Registry defect at course-catalogue-columns:21 and provider-catalogue-columns:26 requires **all four** original labels in [catalogue-columns.js:41–43,65](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/59855462c46efc3c29016663c3e4faea1b1de610/src/catalogue-columns.js#L41) including Adapter last read and Adapter result. Apply shownWords to display and search in CatalogueColumns.jsx:101,116–122,254,363–364. Course spec 124–126 should search “reader”, expect 3 and toggle adapter_state. Line 118 checks Last data admitted and should stay. r1-builder:83 only the reason prefix changes to “Reader workbench”.
- [Shard 2](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155792298654) · stale s1075:61 heading Data delivery, s1217:126 #data-delivery. s1270:112/205/232 keep the previous holds / Data delivery / workbench corrections and both role checks.
- [Shard 3](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155792298642) · s18:80 now reaches “634 field fill values to review”. Assert that wording and #layer-4-review per Layer23OperationsView.jsx:58. s179:127 remains blocked on operator access.
- [Shard 4](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155792298618) · s211 as above. s233:166 exact layer text “field fill (AI reads the stored course page; Layer 4 first)”.
- [Shard 5](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155792298655) · operator decision still required. The actual failed assertions are s36:52/70 (mount/start), s37:44 (telemetry), s360:207/236 (description card), not just the test declarations. Keep these guards pending a reachable home at the original ranks or recorded retirement.
- [Shard 6](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50490552343/job/155792298649) · New stale assertions s781:91 “Create reader”, s87:98 `label="Reader" value={filters.adapter` (keep key and sort), toolsets-limits:558 “Course page (reader)”. No s87:558 failure on this CI head. s81:14/34/56/131 should check 23 pages, new groups and tabs, layer4/holds at rank 3 and “title read by the reader”. s82:56 “In the fill queue (field fill)”. s82:78 and ss020-step4:37/52 still need the operator decision. ss020-step2:26 use Boolean(layerNo), ss020-step4:17/22/60 readers tabs, delivery/ and #data-delivery. scholarship-layers:15, scholarship-links:13 and ui-control-sweep:16/111 check Scholarships reading at 4, Finding & reading and Layer 4 inbox/holds.

### S1-Build · [msinghbs-ai/Coursefinder-Pilot #2385](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2385) · Gate A re-return FAIL

- **Census PASS, classification incomplete.** [23:20 AEDT snapshot](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/v743-untether/INVENTORY.csv) has 10,361 distinct kind/object keys, 128 CONSUMER rows, all 23 active jobs CORE and 2,233 UNPLACED. No duplicate was observed in that CSV.
- **New exact-identity counterexample.** [Generator:93–96,123–124,159](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/65a44b6f2a411dd2d3f36e892d7b0f3824ebb809/scripts/untether-inventory.mjs#L93-L96) strips ordinary lower-case type schema qualifiers. With only api.lookup_qa(alpha.code) in the baseline, synthetic beta.code alone became CONSUMER. Adding alpha.code produced two CONSUMER rows with key function|api.lookup_qa(code). Preserve qualified identities, limiting aliasing to the proven extensions.vector ↔ vector cases and rejecting ambiguous matches. No evidence that this collision already exists in the snapshot.
- **Current exposure.** 102 family-classified functions with zero caller count and zero UI references are eligible with no hold (89 public, 9 security, 4 pipeline). Example public.admin_enrich_requeue_v1(text,jsonb). [Line 242 precedes the unused check and line 288 only holds unused](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/65a44b6f2a411dd2d3f36e892d7b0f3824ebb809/scripts/untether-inventory.mjs#L242-L292). Derive no-static-caller from evidence independently of classification. Nine other eligible functions name deployed CONFIG-SOURCE coverage-sweep as a caller, including public.svc_enrich_ai_next(integer). The edge shows 114 calls, not proof of individual RPC use. Hold these dependencies until the caller is replaced or independently cleared.

Draft for S1's existing s2073 fixture helpers, with the positive vector case retained.

```js
// Guards: UNTETHER-01 gate A, a different argument type schema cannot inherit G3 membership
test('G3 distinguishes same-named types', () => {
  const s = fresh()
  s.consumer.push({kind: 'function', n: 'api.lookup_qa(alpha.code)'})
  s.functions.push(fnRow('api', 'lookup_qa', 'beta.code'))
  const read = () => buildInventory(s, repo, rules, {screens}).filter(r => r.name === 'lookup_qa')
  expect(read().map(r => r.cls)).not.toContain('CONSUMER')
  s.functions.push(fnRow('api', 'lookup_qa', 'alpha.code'))
  expect(new Set(read().map(r => r.key)).size).toBe(2)
  expect(read().filter(r => r.cls === 'CONSUMER').map(r => r.fn.a)).toEqual(['alpha.code'])
})
```

---

## QA-1 · S2 UI and S1-Build · UI-5 pre-acceptance · 20 Dec 2026, 03:09 AEDT

[msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · [1e82cac5](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580) · **HOLD for operator access.** S2 changed 12 src files on top of S1's 59855462 with no integration file overlap. No C6 contract published.

**Pass in memory.** All 56 old addresses resolve. Across ranks 3–6 all 224 direct hash and reload comparisons now preserve the effective tab and refusal floor. No retained slug or role floor regressed. The four raw catalogue labels are restored and the bulk approvals link targets Data delivery.

**Remaining fixes for S2, with S1 regression checks**

1. **Field sources editor unreachable.** [mature-main.jsx:217](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/mature-main.jsx#L217) mounts FillCourseFields with full=false. [EnrichFields.jsx:46–50](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/EnrichFields.jsx#L46-L50) only mounts FieldSources in full mode. Changing the s36 URL alone will leave [lines 79–85](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/tests/uat/cf-247-s36-enrich-fields-contract.spec.mjs#L79-L85) without a target. Move FieldSources outside the full condition inside FillCourseFields, leaving the duplicate descriptions and telemetry cards conditional. Keep can_manage, source order, country and the minimum reason. Assert rule_set with the exact existing payload and no Change action for can_manage=false. Do not mount the retired page.
2. **Same-page deep links.** [TargetFold and LazyFold:207–226](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/mature-main.jsx#L207-L226) only initialise open once. The routeKey at 396 is a prop, not a React key. Changing the hash from plain Data delivery to a target fold can scroll to closed content. Reinitialise the targeted fold on a changed fold/country/field key, keeping manual toggles on ordinary rerenders. Test plain → fill-gaps NZ/duration → fill-gaps AU/description → telemetry without a page reload. Assert the requested details is open and stale country rows and release reasons cannot carry over.
3. **Scoped links.** [PlatformHealthView.jsx:65,69,110,116](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/ui-v1/PlatformHealthView.jsx#L65) only sends a static fold. [FieldCoverageView.jsx:49,143,167](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/ui-v1/FieldCoverageView.jsx#L143) constructs the scoped link only in the readOnly branch, but the sole StalledFields mount never sets readOnly. Use the actual below-target or issue link to pass available country and field through hrefFor. Keep an unscoped fallback for aggregate alerts. Verify the rendered link, destination and focused row, not just FIX_AT. [sops.js:85,87,384–385](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/guide/sops.js#L384) and platformGuide.js:71 still direct stalled-field work to Attributes. Point actions to Data delivery and keep measures and cross-checks on Attributes.
4. **Generated link mismatch.** Direct aliases are fixed. Calling [hrefFor:425–427](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/nav-map.js#L425-L427) for adapter-builder, enrich-fields or enrichment-plan with provider=p1 still produces #reader-workbench?provider=p1 instead of #reader-workbench?tab=workbench&provider=p1. Include LEGACY[slugify(pageKey)]?.tab in explicit intent on recursion. Keep the plain Readers default. S1 should retain the generated-link equality check when integrating [msinghbs-ai/Coursefinder-Pilot #2378](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2378).

**Guard migration under release 53.** Use #data-delivery?fold=fill-fields for s36:68, telemetry for s37:42, course-descriptions for s360:205/234 and fill-gaps for s179:126 and ss020-step4:51. In ss020-step4:54 open delivery-provider-descriptions separately before asserting its card. Preserve the closed-state negative checks. [s2072:62](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/tests/uat/cf-247-s2072-ui-v743-navigation-contract.spec.mjs#L62) must now scan the reachable exports in EnrichFields.jsx. These are source findings while [CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859969) runs, not final CI results.

---

## QA-1 · UI-5 CI close-out and release 54 test draft · 20 Dec 2026, 03:20 AEDT

### S1-Build · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · 1e82cac5 · CI changes from 59855462

[Six shards](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859969/job/155852045291) · 7,261 passed, 39 failures across 27 specs. The [plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859969/job/155848411396) executed without reuse. Four previous failures cleared (course registry and search, provider registry, ss020-step4:37). Four different assertions failed. All other unchanged failures retain the 00:16 and 03:09 fixes.

| New failure | Classification and exact correction |
|---|---|
| [s12-sources-task-board:97](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859969/job/155848855796) | Stale destination. Expect #data-delivery and “Admission › Data delivery” per [AdminTasks.jsx:166](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1e82cac5fa7783f56c9bed3ac40ca2f9c1d18580/src/AdminTasks.jsx#L166). Preserve the no-duplicate-board check at 98. |
| [s206-guide-operational-truth:106 and s22-sops:44](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859969/job/155848855985) | Stale exports. The 9af28313 copies still say “5. Enrich courses” at admin-sop.md:32 and operator-sop.md:29. Regenerate both from corrected sops.js with “5. Fill course fields” and refresh the mirror. Keep exact body equality and zero exit status. |
| [s557-ui-map:25](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859969/job/155848855821) | Stale generated map. After final UI changes regenerate docs/UI-MAP.md with node scripts/ui-map.mjs and mirror it. Keep structureOnly equality. |

[Course columns](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50508859993/job/155848411081) · the fixture completed. AU-VIC admitted descending took 2,689.3 ms against 3,000 ms. Six browser tests passed, including the earlier sort and Viewer-save failures. Only the stale Open adapter expectation at 109 failed. Use Open reader at 109 and 133. This successful fixture cannot prove that a failing pipeline stops before Playwright.

**Additional UI-5 evidence.** The raw registry yields three course matches for “reader” with the original adapter keys. S2's 03:07 direct URL check proves the destination mounts. It does not exercise the origin link. FieldCoverageView.jsx:52–56 renders the matrix, cross-check and delivery wording, with no readOnly StalledFields mount. For s82 exercise the actual link from a below-target country/field row. Preserve the retired counter removal. For s36, opening the fold will expose the next blocker at 79–85 unless FieldSources is mounted.

### S1-Build and PC · release 54 · Engine-FeeFirstSourcePublication · pre-acceptance pending

C3 slice 1 follows navigation. No matching Pilot PR or evidence interface yet. This is a QA-1 draft for the matching release. The [s2071 guard in msinghbs-ai/Coursefinder-Pilot #2377](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2377) checks historical migration text. [Lines 21–27](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/65a44b6f2a411dd2d3f36e892d7b0f3824ebb809/tests/uat/cf-247-s2071-fee-schedule-gate-after-validation-contract.spec.mjs#L21-L27) compare two indexOf results. A missing conflict clause returns −1, which still precedes a present status check. Require both positions to exist and check that the actual winner is re-read **between** the attempted insert and decision. Plant a missing re-read and exercise an actual losing insert. Keep [s1601:23–28](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/65a44b6f2a411dd2d3f36e892d7b0f3824ebb809/tests/uat/cf-247-s1601-stage6-fixes-contract.spec.mjs#L23-L28) for dual consumer checks after publication.

| Evidence for S1 to return | Required outcome |
|---|---|
| Real first closed source, Sydney cc44ee14 or eligible NIDA MFA, rolled back through the actual validator | Exact receipt, configured acceptance digest, qualified source, GOLD2 identity, independent stored evidence verification, locks and plausibility. Proof completes while still absent from both consumers. No publication on a missing or mismatched prerequisite. |
| Valid and held siblings on the same source | Both full and scoped projections serve only the eligible receipt. Reversing sibling order gives the same result. A blocked conflict winner produces no opening and no refresh. |
| Consumer disagreement or stale acknowledgement | Test each side missing, wrong amount, wrong year and stale revision separately. Proof stays recorded. Acknowledgement fails with a reason and a governed hold or withdrawal. No implicit reopen. Check the exact receipt, not just an equal amount on a different course. |
| Regression and final read-back | Compare all four approved sources and 1,358 existing receipt identities and values before and after. No replay, new schedule or G3 change. After merge require real Website and Zoho v3 read-backs for the first qualifying receipt. No eligible case means pending evidence. |

Draft assertion helper for S1's recorded validator output. Names below are local test inputs, not a proposed RPC. Normalise amounts and years to numbers and use the isolated two-sibling result set from each refresh path. Derive the expected values independently from pinned evidence.

```js
// Guards: UNTETHER-01 C3 slice 1, release 54, receipt isolation and independent acknowledgement
function checkFirstSource({eligible, held, proof, full, scoped, website, zoho, ack}) {
  expect(eligible.id).toBeTruthy()
  expect(held.id).toBeTruthy()
  expect(held.id).not.toBe(eligible.id)
  expect(eligible.source).toBeTruthy()
  expect(held.source).toBe(eligible.source)
  expect(eligible.course).toBeTruthy()
  expect(Number.isFinite(eligible.amount)).toBe(true)
  expect(Number.isInteger(eligible.year)).toBe(true)
  expect(eligible.digest).toBeTruthy()
  expect(proof).toMatchObject({id: eligible.id, digest: eligible.digest, passed: true})
  for (const rows of [full, scoped]) {
    const visible = rows.filter(r => r.source === eligible.source)
    expect(visible.map(r => r.id)).toEqual([eligible.id])
    expect(visible[0]).toMatchObject({course: eligible.course, amount: eligible.amount, year: eligible.year})
  }
  for (const result of [website, zoho]) {
    expect(result).toMatchObject({course: eligible.course, amount: eligible.amount, year: eligible.year})
  }
  expect(ack).toMatchObject({id: eligible.id, passed: true})
  expect(proof.sequence).toBeLessThan(eligible.publishedSequence)
  expect(eligible.publishedSequence).toBeLessThan(ack.sequence)
}
```

Helper check only, in memory with synthetic inputs and equivalent Node assertions. One matching case passed. Ten planted errors were rejected, including a held sibling, wrong consumer year or amount, stale digest, wrong receipt and out-of-order acknowledgement. This does not verify the production validator.

## QA-1 · Release 56 · pre-merge comparison and test drafts · 20 Dec 2026, 03:49 AEDT

### S2-Build UI and S1-Build · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · 1bd80530 · pre-merge FAIL

Compared [mockup tab 1](../2026-12-20/s2-build/mockup-1-navigation.png), [paired menu](../2026-12-20/s2-build/conf-2380-menu-side-by-side.png) and [14 located images](assets/S2-BUILD-UI/pilot-2380) against [Amendments 1 and 2](../2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md). The paired menu is at 1e82cac5. No src delta through 1bd80530. The individual images span earlier revisions. S2's reference to 15 images needs an index or correction.

- **Matches tab 1 as amended** · 01–03 and 09 Reader workbench with both interim tabs, 05/06 Course pages and Saved copies, 07 Flags, 08 Scholarships, 11 Registers, 12 Task manager under Scheduled jobs. Admission ordering and three deferred destinations agree. The brand in the top bar is covered by Amendment 2. Screenshot 14 shows six interim folds and only one open. These images do not prove the future workbench or C6 routes. No new C6 contract seen.
- **Visual differences** · [src/nav-map.js](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/1bd80530d7a0b36bf5c75e40d8cd5e8e12a2ad44/src/nav-map.js#L69) 69/137 lack the two UniScout badges, 89 lacks “new”, 98 UniGovern and 95 UniWrite are absent. Do not create empty routes to display other badges. The comparison selects Dashboard on the left and Reader workbench on the right. Right-hand rows are taller and heavier, active styling differs and Guides falls below the captured viewport. Match the selection and viewport, then reconcile residual styling or obtain a recorded amendment. Recheck UI-7 pipeline wording with exactly the three Amendment 2 exceptions.
- **Evidence gaps** · [04](assets/S2-BUILD-UI/pilot-2380/04-data-delivery.png) and [10](assets/S2-BUILD-UI/pilot-2380/10-old-layer23-operations-opens-delivery.png) both show “Data Delivery read returned no streams”. They establish the destination only. S2 should use a populated mock for both routes and pair the six fold states with tab 1. [13](assets/S2-BUILD-UI/pilot-2380/13-qa1-rank4-workbench-request-after-reload.png) shows Viewer in the shell and Pipeline Operator (rank 4) in the notice. Align mock identity, role label and rank and repeat separately from the Platform Admin comparison. No production permission defect inferred.
- **Every UI PR before merge** · identify head, changed screens, corresponding tab, same role/example, viewport and selected state. Compare labels, grouping, density, badges, controls, error/empty states and redirects. Record every difference with a fix or COORD amendment. Require fresh pairs for changed screens, role floors, UI-MAP and retired-word guards. [msinghbs-ai/Coursefinder-Pilot #2263](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2263) is an older Coverage diagnostics draft. No screenshot pair or matching detail tab found in its PR evidence. Tab 1 covers placement only. If advanced, supply a COORD baseline for the changed detail views. No overlapping changed path found between these two PRs.

**Integration evidence** · [e0b48adb run](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50510724465) had 7,293 passed and eight failed. [1bd80530](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/1bd80530d7a0b36bf5c75e40d8cd5e8e12a2ad44) corrects six stale assertions under tests/uat, in order of shard. intakes-english:144 → Admission › Data delivery, s12-sources-task-board:97 → #data-delivery, s1270-page-search:119 → Reader & gate maintenance (the test clicks maintenance), s18-onboarding:80 → 634 field fill values to review, s781-providers-table-ui:91 → Create reader, toolsets-limits:558 → Course page (reader). Preserve destination and count checks.

- [s36:78](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50512555952/job/155860148576) start toggle times out and [ss020-step4:59](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50512555952/job/155860148503) run panel absent. These were the only two failures across all six shards on 1bd80530. Both are product defects. In src/mature-main.jsx:217 pass full to FillCourseFields, retain existing permissions. At 207, 212–216 and 224–226 synchronise open and scroll on target, country and field changes, preserving user toggling when unchanged. UI-7 must rebase over 1bd80530 so the six corrections survive.
- [Course columns](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50510724460/job/155854201759) · real budget breach on this run, tests/fixtures/course-catalogue-columns/bench.sql:21 and 26, AU-VIC admitted descending 3,037.7 ms > 3,000. Keep pipefail and threshold. S1 release 57 targets the filtered courses_page read before #2380. The log alone cannot establish which query plan change fixes it. Require the same benchmark with margin including city and filtered course sorts. [Latest test-only head](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50512555866/job/155859851418) passed at 2,225.4 ms for the same filter, 1,888.3 ms city and 1,975.3 ms filtered course. This shows variability. No performance fix is in this diff.

### S1-Build · fees first · [msinghbs-ai/Coursefinder-Pilot #2386](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2386) merged · Gate A evidence incomplete

[Generator at 7322239b](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7322239bd5220b81d6dcf3870daae336dc5c4198/scripts/untether-inventory.mjs#L286) and s2073 sample, isolated in memory with no live dispositions. Three ways a chain report can omit evidence.

- L288 silently drops a missing root. A sole `missing_root` returned zero members without an error. Resolve each root against a reviewed kind and qualified identity, reject missing or ambiguous roots and require a non-empty result.
- L294, 300, 363 and 415 assign only the first chain. Set fees root to `d74_check_v1` and intakes root to `reader_rule_set_v1` in the sample. Fees first gives intakes zero members. Reversing order moves the reader and `pipeline.reader_rules` out of fees. Record sorted chain memberships per key including jobs, and filter reports by membership. Keep one census row and class. Reverse the chains and require identical sets. This affects multi-chain reporting once chain 2 is added.
- L290 with the two-hop limit drops `pipeline.reader_rules` from the sample path `fee_reader_one_uni_v1 → d74_check_v1 → reader_rule_set_v1 → reader_rules`. Walk to a fixed point with the existing seen set or explicitly reconcile every boundary dependency before return. L351–353 adds specs, guides and gaps after traversal. Reconcile those and settings to the chain separately. Replace s2073's exact `['fees']` assertion when chain 2 lands with the approved ordered prefix and a membership test for each chain. Reason is release 56 phased returns.

The [published CSV](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/v743-untether/INVENTORY.csv) inspected still predates the chain column. I found all 13 fee root names, including **UNPLACED** `security.fee_readback_v2(uuid)` and `security.fee_plausibility_check_v1()`. Both refresh cores are CONFIG-SOURCE. Recheck exact identities, dispositions and literal destinations on the regenerated snapshot. Do not infer membership by name or treat the sample failures as missing live roots. [Initial run](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50511202957) initially showed cancelled with no assertion log available, subsequently returned success alongside [replacement](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50511250420). No retry requested.

**QA-1 test draft.** Extend [S2 cases A and F-A](../2026-12-20/s2-build/GATE-A-CHAIN-SPECS-DRAFT.md) using the actual `classes.json` chain declarations. Feed the helper a separately reviewed manifest of fully qualified keys, all generator rows and the chain report keys. Independently reconcile the global census against the snapshot and repository first. Never derive expected membership from the report. Decisions are test inputs only, on a revision binding the inventory, rules and evidence.

```js
// Guards: UNTETHER-01 release 56 Gate A, fees with UniPublish and UniValidate first, one class per identity
function checkChain(plan, rows, reported) {
  const fail = why => { throw Error(plan.id + ' ' + why) }
  const byKey = new Map(rows.map(r => [r.key, r]))
  const classes = new Set(['CORE','CONSUMER','ADMIN-READ','REGISTER','CONFIG-SOURCE','RETIRE','CORE-GAP','UNPLACED'])
  if (rows.length !== byKey.size || rows.some(r => !r.key || !classes.has(r.cls))) fail('census')
  if (!plan.roots.length || !plan.evidence?.trim()) fail('no roots or evidence')
  const want = new Set([...plan.roots, ...plan.dependencies, ...plan.jobs])
  const got = new Set(reported)
  if (got.size !== reported.length || got.size !== want.size) fail('membership')
  for (const k of want) {
    const r = byKey.get(k)
    if (!got.has(k) || !r || r.cls === 'UNPLACED') fail('unresolved ' + k)
    if (r.g3 && r.cls !== 'CONSUMER') fail('G3 ' + k)
    if (r.eligible && (r.cls !== 'RETIRE' || r.holds.length)) fail('unsafe retirement ' + k)
    if (r.kind === 'job' && !r.job.active &&
        (!r.holds.includes('paused-until-switchover') || r.eligible)) fail('paused ' + k)
  }
  return true
}
function mayStartB(id, revision, decisions) {
  return Boolean(id && revision && ['COORD-S1','SS-Programme-Control'].every(owner => {
    const d = decisions.filter(x => x.owner === owner && x.id === id && x.revision === revision)
    return d.length === 1 && d[0].accepted === true
  }))
}
```

Sample check passed a complete four-key chain. Rejected omitted member, duplicate member, duplicate census row, UNPLACED, unsafe retirement, empty root set and missing root. The decision helper rejected a different chain, stale revision and one reviewer. Additional cases for the matching release, in order, each with an independent positive manifest and one planted omission that must fail.

| Gate A chain | Include in expected membership and plant |
|---|---|
| 1 · fees + UniPublish + UniValidate | All 13 roots, fee ETL, coverage fee reader, interim admin fee fold, receipt, proof, source gate, full and scoped refresh and consumer dependencies. Drop only scoped refresh, then only the validation trigger. Both fail. Link the 03:20 sibling receipt draft for C3. |
| 2 · intakes + deadlines | Include term binding, month-only rules, deadline companions, separate writers and jobs. Omit only deadline binding while intake remains complete. |
| 3 · English | Include policies, component minima, board mappings, validation and consumers. Remove a component rule behind a shared reader. |
| 4 · academic entry | Include course and provider fallback, board cells, frozen v1 dependency and v2 readers. Substitute a same-name overload. |
| 5 · official links | Include page identity, audience, canonical link writer and both consumer projections. Omit one consumer dependency. |
| 6 · descriptions and remainder | Include course and provider descriptions, remaining jobs, screens, settings, specs and guides. Subtract the union of all memberships from the independent census. Plant one orphan guide and require failure. |

Before each return check evidence for every disposition, G3 exact baseline, register/active-job holds, read-only proof for ADMIN-READ, and named CORE-GAP owners. Check the 80 paused jobs stay held off the decision list, F7 delivery off with 275 held and none sent, deleted or replayed, and the reader build HOLD until independent qualification and rollback proof. No live state asserted here. Only both reviewers on that chain unlock B and gap execution. B requires zero unaccounted literals, C requires zero unexplained differences and no protected change. One final cutover with CORE dispatch, non-core jobs off, register marks, unchanged G3 and locks and at most 140 active jobs.

### S2-Build C1 and S1-Build · QA-1 operation drafts · pending implementation after [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380)

Adopt the positive and negative fixture families in [S2 C1 §§0–10](../2026-12-20/s2-build/C1-OPERATION-SPECS-DRAFT.md). Below is a parameterised Playwright test draft for all nine operations. The tuples are test projections in source order. `runPinned` is a test adapter for the matching implementation, with independently pinned input, expected spans, negative values and refusal reasons. No endpoint, wire schema or new key assumed. Bind each case to the corresponding release only. Keep G4 headers, no live action, skips or guard weakening.

```js
// Guards: UNTETHER-01 C1, UI-6 B and release 56, pinned evidence and signed typed results for each operation
const cases = [
  ['fee_schedule_block','shared-header', [['A',13000,'semester',2027],['B',13000,'semester',2027]], 'conflicting-A'],
  ['term_date_join','month-format', [['T1','2027-03',null]], 'wrong-month'],
  ['table','reordered-columns', [['A',12],['B',24]], 'two-equal-tables'],
  ['accordion','collapsed-child', [['Entry','English','6.5']], 'body-only-match'],
  ['pdf_cell_grid','repeated-header', [[1,'A',12],[2,'B',24]], 'no-text-layer'],
  ['labelled_value','two-labels', [[12,null],[24,null]], 'neighbour-only'],
  ['list','nested', [[0,'A'],[1,'B'],[0,'C']], 'outside-list'],
  ['band_ladder','board-gap', [['X',75],['Z',85]], 'prose-only'],
  ['relative_deadline','eight-weeks', [['2027-03-01',-56,'2027-01-04']], 'month-anchor']
]
function registerC1(test, expect, runPinned) {
  for (const [op, good, expected, negative] of cases) {
    test(op + ' preserves binding and refuses unsupported values', async () => {
      for (const name of [good, negative]) {
        const x = await runPinned(op, name)
        expect(x.pinnedBinding.op).toBe(op)
        expect(x.pinnedBinding.evidenceDigest).toBeTruthy()
        expect(x.pinnedBinding.ruleDigest).toBeTruthy()
        expect(x.pinnedBinding.build).toBeTruthy()
        expect(x.signedBytes.length).toBeGreaterThan(0)
        if (name === good) expect(x.pinnedSpans.length).toBeGreaterThan(0)
        expect(x.signatureVerified).toBe(true)
        expect(x.actualBinding).toStrictEqual(x.pinnedBinding)
        expect(x.actualSpans).toStrictEqual(x.pinnedSpans)
        expect(x.unbackedValues).toEqual([])
        expect(x.sideEffects).toEqual([])
        expect(x.replayBytes).toStrictEqual(x.signedBytes)
        expect(x.probes).toStrictEqual(['changed-evidence','changed-rules','changed-result','changed-span','wrong-build','unknown-key','missing-key'])
        expect(x.invalidInputsAccepted).toEqual([])
        expect(x.values).toStrictEqual(name === good ? expected : x.negativeOracle.values)
        expect(x.refusals).toStrictEqual(name === good ? [] : x.negativeOracle.refusals)
      }
    })
  }
}
```

**Fixture contract and negative oracles**

1. **Fee schedule** · one international year and semester price shared by A and B, with header and row spans. Add a different price for A. Reject every conflicting A, preserve B at 13,000 per semester. No annualisation or inferred year.
2. **Term join** · configured `month_format` and aliases bind March 2027 with no day. A conflicting month yields no join. Also reject ambiguous calendars.
3. **Table** · swap amount and code columns under configured `all.table_column_roles`, keep the same tuples and remapped cell spans. Two equal matches yield no selection. Validate the generic map via the release 57 registry contract before qualification.
4. **Accordion** · keep a collapsed child under its parent. Put the search term only in a sibling body and expect zero matches.
5. **PDF grid** · break the table across pages, clip footer and repeated header, verify page and box for each value. Image-only page yields no cells or OCR.
6. **Labelled value** · two matching labels preserve both amounts, no guessed currency. A neighbouring unrelated label supplies neither.
7. **List** · preserve levels for A, child B and sibling C. Exclude a nearby paragraph outside the selected list.
8. **Band ladder** · X, blank Y, Z stays X and Z. No left shift. Check overall 6.5 and every band 6.0 separately. Prose alone gives no board cells.
9. **Relative deadline** · eight weeks before 1 March 2027 gives 4 January. Month-only anchor retains the offset with null resolved date and a recorded refusal to invent a day.

**Pre-acceptance** · Verify signatures independently, re-slice each span, bind operation/version, evidence, rules and exact build. Run all seven invalid-input probes per fixture and trap network and persistence. Plant one forbidden catalogue literal and one unregistered key. Reconcile the 52 parser baselines plus coverage-sweep and fee-schedule-etl against pinned stored evidence with rolled-back comparison proof from the owning lane. Reject missing cases and unexplained differences. For (a) fix configuration, (b) route live-changing corrections to Layer 4, (c) report the design gap to Platform Admin and leave the value unwritten. No operation result authorises deployment.

Synthetic assertion check only. Nine controls passed, 36 mutations failed as expected (wrong span, wrong build, unsupported output and failed signature verification across nine cases). No container, live parser, signed production output or deployment tested. QA-1 text drafts avoid a second CI run against unbuilt operations. No changes to #2378.


## QA-1 · UI-7 pre-merge and CI · 20 Dec 2026, 04:15 AEDT

### S2-Build UI and S1-Build · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · [fb6ab39b](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/fb6ab39be74ed9608ee95577ab9757354d7cdfe9) · pre-merge FAIL

**Amendments 1 and 2** · Independently compared [16](assets/S2-BUILD-UI/pilot-2380/16-ui7-menu-beside-mockup-1.png) and [17](assets/S2-BUILD-UI/pilot-2380/17-ui7-six-folds-beside-mockup-1.png) with [tab 1](../2026-12-19/mockups/v743-admin-ui-mockups.html). The [earlier comparison](../2026-12-20/s2-build/UI-CONFORMANCE-2380.md) still names 1e82cac5. S2 attributes both new crops to this head. Neither shows the role or full viewport.

- **16** · Correct amended order and all five available markers, including both UniScout tags. Guides is visible. Dashboard is selected in the mockup and Data delivery in the build. The build has darker background, heavier links and headings, wider heading tracking, taller rows, different wrapping on University pages & captures, a purple active edge and different active fill. The “new” chip is taller and darker and the module outlines are fainter, especially UniWrite. Compare [ui-kit.css:249–253](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/fb6ab39be74ed9608ee95577ab9757354d7cdfe9/src/ui-v1/ui-kit.css#L249-L253) and 1151–54 with mockup lines 22–29. Use equivalent tokens or obtain a recorded COORD amendment. Repeat with Dashboard selected on both sides. Top-bar branding is covered by D3.
- **17** · All six outer folds are open, including start, tasks and Field sources under Fill course fields. This resolves the missing fold overview. Tab 1 shows a routing table only. Inner controls are closed and no populated stream, scoped row or role is visible. This cannot prove the controls or full destination.
- **Missing current pairs** · Attach a head-indexed screen list and same-role examples for the rest of the UI-7 delta, including Coverage › Attributes to scoped Data delivery, health issue link, provider quality and filters, course detail, AER, settings, guides/SOPs and the rank-4 refusal after reload. Show populated direct and legacy Data delivery. Include every changed screen from the PR, identifying any unchanged image by source comparison. Where no matching detail exists, request a COORD baseline or amendment. Update the PR's stale “no longer mounted” statement. D4 remains deferred.

**Navigation** · 216 in-memory comparisons across 54 addresses and ranks 3–6 retained page, effective tab, refusal floor and parameters after reload. Both old administration sections resolve to Universities. The three explicit aliases now keep the provider and workbench. FieldSources is now outside the full condition at EnrichFields.jsx:48. The open key and scoped links are present at mature-main.jsx:208–229, FieldCoverageView.jsx:84 and PlatformHealthView.jsx:70. No new C6 contract or competing S2 UI branch found. The latest 31 paths are all src/. No changed-path collision with #2263, #2268 or #2378.

**Residual helper defect** · [src/nav-map.js:427–429](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/fb6ab39be74ed9608ee95577ab9757354d7cdfe9/src/nav-map.js#L427-L429) consumes params.tab in resolveTarget but omits it when determining explicit intent. All nine combinations below gave #reader-workbench?provider=p1, losing the refusal after reload. This is a helper reproducer. No affected production caller established. Add Boolean(params?.tab) to the explicit OR at 429. Keep the plain readers case implicit. In-memory trial of that change matched canonicalHref in all 96 cases (three roots × 16 tab states × two argument forms) and preserved the plain link.

```js
// Guards: UI-7 item 4, query-supplied legacy tab carries the same intent as a direct hash
test('legacy query tabs preserve the gated request', () => {
  for (const root of ['layer2','layer-2-discovery','layer-2-3-build-enrich']) {
    for (const tab of ['builder','enrich','plan']) {
      expect(hrefFor(root, '', {tab, provider:'p1'}))
        .toBe('#reader-workbench?tab=workbench&provider=p1')
    }
  }
  expect(hrefFor('readers', '', {provider:'p1'})).toBe('#reader-workbench?provider=p1')
})
```

**Guard gap** · s2072 passed all four checks. Lines 61 and 78–80 still miss “Enrichment queued” and “Layer 2 · Enrichment” and exclude all guides. Scan drawable text and rendered guide/server output case-insensitively for the Enrich stem after masking only whole occurrences of the three Amendment 2 names. Include a second forbidden phrase beside an allowed one as a failing control. [src/DataDelivery.jsx:230,234,250](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/fb6ab39be74ed9608ee95577ab9757354d7cdfe9/src/DataDelivery.jsx#L230-L250) draws “Basic to Enriched upgrade” on unknown and populated paths. It is outside the exact three names. Use “Upgrade from Basic to Enriched description” or have COORD record the variant. Preserve the stage counts in f-ops-03a-data-delivery-ui:424–429. Keep history exclusions specific.

**S1 integration · 7,294 passed, seven failed. s36:60 and ss020-step4:48 now pass.** · [Plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50515069352/job/155867621243) reuse=false. All six s2067 checks including refusal at line 116 passed. Paths below are tests/uat/cf-247-*.spec.mjs, with assertion lines. No guard should be loosened.

- [Shard 1](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50515069352/job/155867933850) · three stale D2 assertions. provider-fill-fields-contract:22 replace “Enrichment queued”, “Enrichment processing”, “Enriched and admitted” with “Reading queued”, “Reading in progress”, “Enriched description admitted” respectively. At 141 expect “Missing fields, most first”. In provider-fill-fields-ui:420 replace only the third option with “Enriched description (admitted, any publication)”. Keep option order and server values.
- [Shard 4](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50515069352/job/155867933891) · s206-guide-operational-truth-contract:106 mirror status 1 expected 0 and s22-sops-contract:44 body differs from sopMarkdown. Real generated-document drift. Regenerate docs/sops/admin-sop.md and operator-sop.md from current src/guide/sops.js with node scripts/export-sops.mjs, including provenance. s235-aer-scheduled-reading-contract:115 is a stale D2 assertion. Replace only “asked as the standing enrichment owner” with “asked as the standing field-fill owner”, retaining the dynamic role and fallback.
- [Shard 5](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50515069352/job/155867933879) · s557-ui-map-contract:25 structureOnly equality false, expected true. Real generated-map drift. S1 regenerate docs/UI-MAP.md via node scripts/ui-map.mjs on the final source.
- [Course catalogue](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50515069581/job/155867621201) · filtered admitted desc 2,361.8 ms, city asc 1,972.8 ms and filtered course asc 2,033.6 ms under 3,000 ms. Release 57 performance PR still precedes integration.

The [aggregate check](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50515069352/job/155870375348) must fail closed under .github/workflows/test-evidence.yml:412–413 when a full shard fails. Keep this condition. Recheck final head and pairs before merge. No Pilot changes, reruns or acceptance.


## QA-1 / QA-2 · Release 58 · 20 Dec 2026, 05:10 AEDT

### S1-Build · [msinghbs-ai/Coursefinder-Pilot #2388](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2388) · 83f29c2c · CI blocked and fees Gate A incomplete

**CI tooling defect.** [Test evidence](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50517636113/job/155878586068) ran 7,300 tests, all passed, zero skipped or flaky. [Plan](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50517636113/job/155875633119) reuse=false. No red spec. The failing assertion at [scripts/test-evidence-readiness.mjs:49](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/83f29c2c116d43023a177193ac5a5504e183dd60/scripts/test-evidence-readiness.mjs#L31-L55) is applicable Course Catalogue columns integration with no run. Expected not-applicable for this PR. [Auto-merge](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50517891899/job/155876427979) correctly stopped at scripts/ci/auto-merge.sh:92.

- Lines 32 and 90 compare both tips directly. The log counts five changed files. From merge base b52f3227 the [head side](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/e48778443ec40067afe5eddf548bc93d525d9ea9...83f29c2c116d43023a177193ac5a5504e183dd60) adds only scripts/untether/dispositions.json. The [base side](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/83f29c2c116d43023a177193ac5a5504e183dd60...e48778443ec40067afe5eddf548bc93d525d9ea9) has #2387's four files including the workflow and fixture matching course-catalogue-columns-test.yml:21,24.
- **Fix for S1** · take the disposition change onto current main with the next correction. In both PR applicability checks use git('diff', '--name-only', base + '...' + sha) with merge history available, failing closed if unresolved. Preserve the actual base SHA for reuse and fingerprint checks. Regression fixture with divergent tips should count one head file, mark catalogue not applicable, then require a run if a catalogue fixture changes on the head. Do not bypass the missing-run check.

**Fees membership.** Matched the 73 new disposition identities to all 73 UNPLACED members of the 227-row fees subset in [#3944 CSV](../../../../v743-untether/INVENTORY.csv). Both security.fee_readback_v2(uuid) and security.fee_plausibility_check_v1() are proposed CORE/UniValidate. The [return](../../../../v743-untether/GATE-A-FEES-RETURN.md) reports zero remaining only within the depth-two subset.

- CSV line 347 public.admin_fee_reader(text,jsonb) has blank chain, UNPLACED, one UI reference and no explicit hold. [src/FeeReader.jsx:16](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/f6b0dcc3be0213f7a20a03ee6284f94fb7c0eb46/src/FeeReader.jsx#L16) calls it with p_action and p_args. Include this control explicitly, document its disposition and keep it held through the interim fold's retirement. Lines 11 and 15 also leave coverage-sweep and fee-schedule-etl outside fees. Reconcile those CONFIG-SOURCE dependencies and their evidence. Forward traversal alone cannot recover every caller.
- scripts/untether-inventory.mjs:286–300 still drops missing roots, traverses two hops and assigns only the first chain. Lines 331–353 add settings, screens, specs and guides later. Validate roots, walk to a fixed point, attach supporting records, report every membership and retain one classified census row. Regenerate and recheck the full set before the two independent decisions.

**QA-2 delivery** · [msinghbs-ai/Coursefinder-Pilot #2389](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2389) is a tests-only draft for S1 to integrate with the generator correction. In-memory sample execution of the assertions passed the positive and planted controls and reproduced five expected failures covering membership, order, missing root, empty chain and ambiguous overload. No full Playwright claim. The nine C1 and six chain fixture drafts remain in the 03:49 entry. No C1 branch yet. COORD and PC decide each revision before B or core-gap execution. One cutover.

### S2-Build UI and S1-Build · [msinghbs-ai/Coursefinder-Pilot #2380](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2380) · retrospective UI-8 evidence

**Release 58 sequencing exception.** Merged 04:41 AEDT at f6b0dcc3 from daa6f83e, before S2's 04:46 evidence return and without a QA pre-merge pass. No src change from fb6ab39b to daa6f83e. [Full CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50517457049) green, #2378 included and closed. [#2387](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2387) merged first at 04:26. It aligned the test fixture to production planner settings instead of the proposed query/index change. [#2380 benchmark](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50517456983/job/155875087865) at unchanged 3,000 ms budget measured 135.8 ms filtered admitted, 107.1 ms filtered course and 183.8 ms city.

**Independent [images 18–21](assets/S2-BUILD-UI/pilot-2380) comparison to [tab 1](../2026-12-19/mockups/v743-admin-ui-mockups.html), Amendments 1–3.**

- 18 matches amended grouping, order, available badges, selection and full menu at 1440 × 1300. It explicitly includes c6b77ed on top of main. Styling differences are resolved by Amendment 3. This pair cannot certify the exact merged revision.
- Both 19 images show Platform Admin, populated matching streams and the correct Data delivery destination for direct and legacy Operations. 21 shows Pipeline Operator in the shell and rank 4 in the notice, rank 5 required and Universities shown. The static crop cannot establish reload by itself.
- 20-1 through 20-6 show the six permitted interim folds. Fill course fields shows a running task and Field sources. 20-1 has no stalled row despite the NZ/duration caption, 20-3 and 20-4 have missing counts and 20-6 has no provider. Supply populated examples for those states and the scoped row. Tab 1 covers placement only. No full set of head-matched detail pairs for the remaining changed screens, including provider filters, AER, settings and guides. No retrospective pass.
- **Follow-up** · Both S2 navigation branches have identical blobs for src/nav-map.js, src/DataDelivery.jsx, src/ui-v1/tokens.css and src/ui-v1/ui-kit.css. Use only [the UI-8 delta](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/main...s2-build-ui-v743-navigation-ui8) once COORD decides its release. No overlapping open S1 path. Main failed 9 of 96 generated-link comparisons. UI-8 passed 96/96 at nav-map.js:430 and kept plain readers implicit. DataDelivery.jsx:230,234,250 corrects the extra name. Supply populated and unknown-state pairs for those headings on the integration head. In tests/uat/cf-247-s2072-ui-v743-navigation-contract.spec.mjs:93 remove the fourth alternative “basic to enriched upgrade” with that change. At 111 narrow the double-quoted guide exclusion to actual historical quotations. Plant a quoted pipeline label to prove the guard fails.
- No new C6 RPC signature found. Release 59 adds a future scope requirement. Guard activation against precisely the qualified deadline, intake or fee-schedule keys, revoke on evidence or profile change and reject unproved siblings. No manual list or date expiry.


## QA-1 · 20 Dec 2026, 06:07 AEDT · C1 operations 1 and 2 · pre-acceptance FAIL

For S2-Build and S1-Build, copied to COORD and PC. Both heads passed CI with all six shards. The findings below come from isolated in-memory execution of the submitted TypeScript with synthetic inputs and a simulated PDF text stream. No deployment, stored-copy access or live comparison.

### S2-Build · [msinghbs-ai/Coursefinder-Pilot #2390](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2390) · ec744868 · fee_schedule_block

[CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50522802091/job/155894671959) 7,322 passed. **Real provenance defect.** Ran the 40 generated split documents through runOp on both heads. All 20 returned fees lacked a span containing their code. All reported zero unbacked values. Reproduced with the global code patterns and again on #2391 with the narrower pattern. In split-2, code 9960237 is in zero-based row 10. The returned r0 points only to row 11, “Tuition fee 2027: $31500”. A different course above also prints 31500.

- [op-fee-schedule-block.ts:284](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/container/ops/op-fee-schedule-block.ts#L284) keeps the opening text but loses its index. Carry st as blockLine. In [op-index.ts:73–78](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/container/ops/op-index.ts#L73-L78) (76–81 on #2391) emit a separate code span at blockLine, keep the amount span at r.line and bind both to the result row. Replace the !r.block exemption with independent code and amount checks. Refuse a missing or cross-block binding. Preserve single-row behaviour.
- **Proof runner can report false equality.** [pinned-fee-compare.ts:27–29,49,55–71,83–94](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/test/c1/pinned-fee-compare.ts#L83-L94) iterates only supplied pairs. An empty list produces no comparisons. Unsupported types manufacture identical FORMAT_NOT_READ objects. Rule read errors are cached as missing values, permitting fixture fallbacks. Require exact coverage of all 34 unique manifest IDs plus an independently pinned registration/evidence pair list. Reject missing, duplicate and unexpected pairs. Keep the registration identity in each ledger row. Treat unsupported formats and rule read errors as NOT_RUN, exclude fixture fallbacks from qualification and fail the run on incomplete coverage. Compare the actual operation answer, spans, build and digests as well as the parser helper. The current manifest guard at tests/uat/cf-247-untether-c1-fee-schedule-block-contract.spec.mjs:176–182 checks a non-empty list and shape only.

**QA-1 extension to the fee spec** using its existing helpers. Proposed code_span names the opening row.

```js
// Guards: UNTETHER-01 UI-6 B C1 fee identity and price must have separately re-sliceable evidence
test('split-2 binds the correct opener even when a neighbour has the same price', async () => {
  const {doc, keys} = generate().find(x => x.id === 'split-2')
  const req = await request('shared-header', keys)
  const text = doc.rows.join('\n')
  req.evidence = {...req.evidence, text, sha256: sha(text)}
  req.input = {schedule: doc.schedule}
  const a = await answer(req)
  expect(a.result.rows).toHaveLength(1)
  const row = a.result.rows[0]
  expect(row).toMatchObject({code:'9960237', amount:31500, year:2027})
  const span = id => a.spans.find(s => s.id === id)
  expect(span(row.code_span)).toMatchObject({stream:'rows', row:10, text:doc.rows[10]})
  expect(span(row.span)).toMatchObject({stream:'rows', row:11, text:doc.rows[11]})
  expect(a.unbacked_values).toEqual([])
})
```

### S2-Build · [msinghbs-ai/Coursefinder-Pilot #2391](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2391) · 224bca2c · term_date_join

[CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50523761221/job/155897763458) 7,327 passed. Reproduced 102/102 proof matches against the checked-in synthetic baseline. The following cases are outside that proof.

1. **Day invented under a dayless format.** [op-term-date-join.ts:114,167–177](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/224bca2ca33009e68b7f81f8bc6106c81261c428/cloudflare/reader-burst/container/ops/op-term-date-join.ts#L114) defaults an absent DD to 1. With date_formats=['FMMonth YYYY'], “T1 — March 2027” and start 2027-03-01, runOp returned day 1, month_only false. Reject dayless patterns on the dated path. Only the authorised month path may prove month precision, always day null. The default DATE_FORMATS fixture contains DD. No live occurrence inferred.
2. **Invalid or ambiguous scope accepted.** [op-index.ts:105–113](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/224bca2ca33009e68b7f81f8bc6106c81261c428/cloudflare/reader-burst/container/ops/op-index.ts#L105-L113) checks lengths and date shape. February with 2027-02-29 and March with 2027-03-32 both proved. Reject impossible starts as invalid_scope before matching. 29 February 2028 is a passing control. Replacing February's configured name with March let printed March prove February. Require 12 non-empty normalised unique entries per list and a unique month across enabled formats. Reject ambiguous maps as RULE_VALUE_INVALID. A term request carrying rules.field='fees' also proved. Validate the field against the operation at dispatch.
3. **Identity spans missing.** All 14 positive results of the 102 lacked a span printing result.code. Preserve the identity value's exact line at op-term-date-join.ts:154 and add it to op-index.ts:115–125. Keep the reference parser comparison in its original shape. Extend the term spec's PINNED at lines 18–21 with zero-based row 5, text 990001A, and re-slice the exact code row in every positive case.

**QA-1 extension to the term spec** using its own request and answer helpers.

```js
// Guards: UNTETHER-01 C1 Rule B, no invented day or invalid calendar join
for (const [printed, start, formats, hold] of [
  ['March 2027','2027-03-01',['FMMonth YYYY'],'unproved_date'],
  ['February','2027-02-29',DATE_FORMATS,'invalid_scope'],
  ['March','2027-03-32',DATE_FORMATS,'invalid_scope']
]) {
  test('hold ' + printed + ' against ' + start, async () => {
    const r = await request('month-format', {'intakes.date_formats':formats})
    r.input = {...r.input, start}
    r.evidence.text = r.evidence.text.replace('T1 — March', 'T1 — ' + printed)
    r.evidence.sha256 = sha(r.evidence.text)
    expect((await answer(r)).result).toEqual({hold, rows:[]})
  })
}
```

**Integration checklist.** #2391 targets main but is one commit on top of #2390. The [incremental change](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/ec74486873b62703a431931c94cb1e0645c0a607...224bca2ca33009e68b7f81f8bc6106c81261c428) edits five shared paths under cloudflare/reader-burst and tests/uat, namely Dockerfile, op-contract.ts, op-index.ts, fee-compare.mjs and the fee spec. Carry the corrected fee version forward first, then integrate the term delta. No overlap with #2388 or the UI-8 delta. Use these text extensions in the existing specs to avoid duplicate Pilot branches. Require the registered rules, pinned stored comparisons for both operations, disposition of the 29 reported fee differences, independent qualification, mismatch protection and first-cycle rollback proof before deployment. The [PC Gate A hold](https://github.com/msinghbs-ai/coursefinder-admin/pull/3951) remains separate. COORD and PC decide chain progression. One cutover.


## QA-1 · 20 Dec 2026, 07:06 AEDT · C1 fee block boundaries · pre-acceptance FAIL

**S2-Build and S1-Build** · [msinghbs-ai/Coursefinder-Pilot #2390](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2390) ec744868 and [stacked #2391](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2391) 224bca2c. New failure against [C1 F1, F6 and F11](../2026-12-20/s2-build/C1-OPERATION-SPECS-DRAFT.md). These are wrong candidate values even with complete amount spans.

**Reproduction.** In-memory runOp, synthetic PDF text items, HTML and Markdown, with the submitted fixture rules plus the configured other-audience pattern “domestic”. Registration 2027 semester, no codes filter. The first table has the international semester heading and 990001A at $13,000. Append a second table with identical columns and 990002B at $27,000. Vary only the second heading.

| Second heading | Expected for the first scope | Observed on both heads |
|---|---|---|
| 2027 Domestic tuition fees per semester | Exclude B for audience | B returned as 2027 semester |
| 2026 International tuition fees per semester | Exclude B for year | B returned as 2027 semester |
| 2027 International tuition fees per year | Exclude B for period | B returned as 2027 semester |

All nine combinations failed on each head with empty unbacked_values. The three single-table controls per head retained A correctly. With the fixture's explicit codes list, PDF excluded B at the second heading. Even with that list, a B cell reading “$27,000 / year” inside the semester table returned 27000 per semester. A B row with two unlabelled candidate amounts, $27,000 and $42,000, silently selected the first.

**Fixes before qualification**

1. [op-fee-schedule-block.ts:294–313](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/container/ops/op-fee-schedule-block.ts#L294-L313) parses the entire document and applies tableScope only when sc.codes has entries. Bind each row to its own proved heading, year, period and audience before parsing or resolving conflicts. Make code filtering a separate step. [op-rows.ts:7–18,30–47](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/container/ops/op-rows.ts#L7-L47) flattens tables. Preserve table IDs and heading offsets for Markdown and HTML. Simply deleting the codes condition would still reject these formats at line 302. Keep unambiguous A, hold any row without a unique binding.
2. [op-fee-schedule-block.ts:115–122](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/container/ops/op-fee-schedule-block.ts#L115-L122) takes the first amount and strips the slash suffix. Check the configured unit before numeric conversion. Hold a period contradiction. For multiple amounts require the configured column role or hold as ambiguous. Do not add catalogue words to code.
3. [fee-compare.mjs:85–101,118–121](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ec74486873b62703a431931c94cb1e0645c0a607/cloudflare/reader-burst/test/c1/fee-compare.mjs#L85-L121) also conditions scope on a codes list and omits year and period from the compared row tuples. Require independent expected tuples and exclusion reasons alongside legacy equality. If pinned evidence confirms a legacy error, return it for class (b) review and route any live correction to Layer 4.

**QA-1 draft** for the existing fee spec at tests/uat/cf-247-untether-c1-fee-schedule-block-contract.spec.mjs using its request and answer helpers. Run the same expectation with HTML and Markdown table boundaries, and keep the original positive two-code case.

```js
// Guards: UI-6 B C1 F1/F6/F11, fee year, audience and period belong to the same block
for (const heading of ['2027 Domestic tuition fees per semester',
  '2026 International tuition fees per semester', '2027 International tuition fees per year']) {
  test('exclude a second fee block labelled ' + heading, async () => {
    const req = await request('shared-header', {'fees.schedule_other_audience_patterns':['domestic']})
    const lines = req.evidence.text.split('\n')
    const text = [...lines.slice(0,4), heading, lines[2], lines[4].replace('13,000','27,000')].join('\n')
    req.evidence = {...req.evidence, text, sha256:sha(text)}
    req.input = {schedule:{fee_year:2027, fee_period:'semester'}}
    const a = await answer(req)
    expect(a.ok).toBe(true)
    expect(a.result.rows.map(r => [r.code,r.amount,r.year,r.period]))
      .toEqual([['990001A',13000,2027,'semester']])
  })
}
```

Synthetic checks only. No live data impact established. The two stacked PRs already own the same fee spec, so the extension stays here for integration without another CI run.

---
## QA-1 · 20 Dec 2026, 11:14 AEDT · C1 recheck and table pre-acceptance FAIL

S2-Build to correct before S1-Build integration. COORD and PC retain qualification and chain decisions. Synthetic in-memory checks only, using the submitted operations and fixture helpers. No live impact inferred. Test evidence passed on [op 1](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50554479599), [op 2](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50554690076) and [op 3](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50555318442). The following are additional red cases, not CI failures.

### [msinghbs-ai/Coursefinder-Pilot #2392](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2392) · `755642e3` · table · wrong deadline

- **FAIL** on Markdown and HTML. With Term B's unique heading still present but its whole table absent, the signed fixture answer returned Term C's 10 June instead of holding. In the submitted Markdown corpus the B anchor is at zero-based line 9, the returned cell at line 16 under C. A second fixture removed only B's Offshore cell and delimiter. The short row returned Onshore 29 April as Offshore. Both gave null hold and zero unbacked values. The intact B control returned 25 February. Removing the header role correctly held.
- **Fix** [op-table.ts:125-133](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/755642e3932116eaf9a38285ae93e3530e289b8d/cloudflare/reader-burst/container/ops/op-table.ts#L125-L133) searches to end of document. Bound the choice to the printed block, using a configured peer-heading boundary or a verified end supplied with the request. Stop at the next peer even when there is no table. Hold if the block cannot be proved. At [op-index.ts:207-218](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/755642e3932116eaf9a38285ae93e3530e289b8d/cloudflare/reader-burst/container/ops/op-index.ts#L207-L218) require selected rows to match the header width after span expansion, with exactly one cell for each required role. Preserve explicitly empty cells in place. Hold ambiguous alignment before assigning roles. Re-slicing the same shifted grid cannot detect this.
- **QA-1 extension** for the existing table spec after line 143. Mirror both cases with HTML sibling headings and a three-column header over two cells. Keep the existing three valid controls.

```js
// Guards: UI-6 B C1 table, release 60, a deadline belongs to its own block and column
for (const [name, md] of [
  ['missing B table', TERM_BLOCKS_MD.split('\n').filter((_, i) => i < 11 || i > 14).join('\n')],
  ['short B row', TERM_BLOCKS_MD.replace('Thursday, 25 February 2027 | ', '')],
]) test(name, async () => {
  const a = await answer(req({ md, roles: OFFSHORE_ROLES, required: ['label', 'deadline'],
    anchor: anchors[1], row_labels: ['Application closing date'], label_role: 'label' }))
  expect(a.result.hold).toEqual(expect.any(String))
  expect(a.result.rows).toEqual([])
})
```

### [msinghbs-ai/Coursefinder-Pilot #2390](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2390) · `3c2afbfe` · fee_schedule_block

- **Recheck** of the simulated PDF rows held the second domestic, prior-year and annual blocks, conflicting unit and two unlabelled amounts. The 20 returned split fees in 40 documents all had code spans. Without period proof none returned.
- **FAIL** Removing only the proof source still returned all 20 as pinned. Whitespace did too. [op-index.ts:57-57](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b/cloudflare/reader-burst/container/ops/op-index.ts#L57-L57) defaults a missing source to empty. [op-fee-schedule-block.ts:384-391](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b/cloudflare/reader-burst/container/ops/op-fee-schedule-block.ts#L384-L391) checks only digest shape and period. Require a non-blank supported source and verify the referenced proof against the pinned registration and period at the trusted boundary. Otherwise exclude as PERIOD_NOT_PRINTED_OR_PINNED. Extend the current split-2 spec.

```js
// Guards: UI-6 B C1 fees, a split period needs a named proof source
test('digest alone cannot prove a period', async () => {
  const { doc, keys } = generate().find(x => x.id === 'split-2')
  const r = withText(await request('shared-header', keys), doc.rows.join('\n'))
  r.input = { identity: 'reg-split-2', schedule: doc.schedule,
    period_proof: { digest: sha('registration split-2 period'), period: 'year' } }
  const a = await answer(r)
  expect(a.result.rows).toEqual([])
  expect(a.result.excluded).toContainEqual(expect.objectContaining({
    code: '9960237', reason: 'PERIOD_NOT_PRINTED_OR_PINNED' }))
})
```

- **Scope before conflicts** With no codes filter, append a domestic heading, header and a second 990002B at $27,000 after the two valid $13,000 international rows. Only A survives. B is in differing_fees with no exclusion. [op-fee-schedule-block.ts:137-146](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b/cloudflare/reader-burst/container/ops/op-fee-schedule-block.ts#L137-L146) resolves conflicts at line 302 before [op-index.ts:84-87](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b/cloudflare/reader-burst/container/ops/op-index.ts#L84-L87) binds rows. Partition and bind raw candidates first. Expect both international rows, the domestic row excluded as OTHER_AUDIENCE and no B conflict. Retain the same-scope conflicting-A hold. Return any difference from current production for classification.
- **Evidence gate FAIL** [pinned-fee-compare.ts:98-114](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b/cloudflare/reader-burst/test/c1/pinned-fee-compare.ts#L98-L114) compares a helper before binding. In the domestic case with B only in the second block, opRead returned A+B and runOp correctly returned A only. If the helper equals baseline with registered keys, the changed final result can still qualify with null class. Refusals also count as backed. Compare the final operation outcome, rows (code, amount, period, year), holds, exclusions and source spans against the independent reference. Keep legacy equality separately. Any execution refusal, missing proof or unclassified delta must block qualification. Replace the source-string assertion at [cf-247-untether-c1-fee-schedule-block-contract.spec.mjs:317-319](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3c2afbfea0d67b2221f03b6ac9c1e9b3944b4c1b/tests/uat/cf-247-untether-c1-fee-schedule-block-contract.spec.mjs#L317-L319) with behavioural checks for helper-equal/final-different and unexpected refusal, preserving the exact 36-pair and no-write guards. Reason under G4 is UI-6 B proof of the actual operation.

### [msinghbs-ai/Coursefinder-Pilot #2391](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2391) · `c3ed4781` · term_date_join

- **PASS on targeted controls** Month-only March gave day null and the code span. Dayless March 2027 did not prove day 1. Impossible February held. Duplicate month names refused.
- **Evidence gate FAIL** Replayed [pinned-term-compare.mjs:36-49](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/c3ed4781bdf56e0f2059d667813ff9fc2a3019f7/cloudflare/reader-burst/test/c1/pinned-term-compare.mjs#L36-L49) in memory with month-format, the hand-pinned March proof and December renamed March in the month list. Output was equal=true, backed=true, failures=0 with result=null and refusal=RULE_VALUE_INVALID. The helper bypasses dispatch validation. Require a successful actual answer with explicit empty unbacked_values and independently re-sliced spans, compare its hold or projected proof to today, and exit non-zero on any unsuccessful dispatch. Pin the full case set before comparison.
- **QA-1 test draft for that runner** uses the existing March case and an otherwise valid reference. Invoke registerPinnedTerm with a test adapter that passes cases and month keys to the runner and returns its exit status and single parsed ledger row.
```js
// Guards: UI-6 B C1 term comparison must fail on a refused operation
function registerPinnedTerm(runLedger) {
  test('a dispatch refusal cannot qualify a matching helper proof', async () => {
    const f = S3_TERM['month-format']
    const c = { ...f.input, text: f.text, layout: f.layout, formats: DATE_FORMATS,
      evidence_id: 'fixture', intake_id: 'intake-1', today: { hold: null, proof: {
        section: 'Example section for international applicants', code: '990001A',
        rows: [{ term: 'T1', line: 4, quote: 'T1 — March', month_only: true }] } } }
    const bad = structuredClone(ENGLISH)
    bad['all.month_names'][11] = 'March'
    const failed = await runLedger([c], bad)
    expect(failed.status).toBe(1)
    expect(failed.row).toMatchObject({ equal: false, backed: false,
      answer: { refusal: 'RULE_VALUE_INVALID' } })
    const good = await runLedger([c], ENGLISH)
    expect(good.status).toBe(0)
    expect(good.row.answer.result.rows[0].day).toBeNull()
    expect(good.row.answer.spans.map(s => [s.id, s.row]))
      .toEqual([['section', 1], ['code', 5], ['t0', 3]])
  })
}
```

**Integration checklist** · The stack shares 12 paths from #2390 and 18 from #2391. The [op 3 increment](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/c3ed4781bdf56e0f2059d667813ff9fc2a3019f7...755642e3932116eaf9a38285ae93e3530e289b8d) touches Dockerfile, op-contract.ts, op-index.ts, fee-compare.mjs and the term spec again. Preserve all three dispatches and guards in order. Fold the drafts into those owned specs with the fixes. Then require complete pinned comparisons, no unclassified differences, no protected changes and independent qualification before deploy. No change to the single cutover.

---
## QA-1 / QA-2 · 20 Dec 2026, 12:13 AEDT · release 62 · Run now pre-merge FAIL

S2-Build and S1-Build · [msinghbs-ai/Coursefinder-Pilot #2396](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2396) · `3437c374f5fcea5b65e24a815ef323276b59de22` · server [#2395](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2395) merged. Return for correction before integration. No live run, capture or spend. The following calls were intercepted in an isolated in-memory replay of the submitted panel logic with simulated hooks. They do not establish production effects.

### Blocking behaviour

1. **Empty selection becomes the whole workflow.** At rank 6 choose Read, then clear it. No step or whole-workflow radio is selected. The panel still enables Run and sends `p_steps:null` for both preview and run, the same as the whole workflow including spend-capable steps. [RunNow.jsx:34–36](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/RunNow.jsx#L34-L36), [111–128](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/RunNow.jsx#L111-L128), [136–148](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/RunNow.jsx#L136-L148). Keep null exclusively for an explicit whole workflow at rank 6 on run. Distinguish [] from null. Invalidate the estimate and disable Run for [], reject it in the handler too. Keep the rank 4–5 discovery preview separate. Intersect server choices with the approved stored list for lower ranks.
2. **Preview scope can cross universities.** Delay A's preview, change the picker to B, return A's response. Run enabled with A's preview and submitted B. A separate rank 4 case with `can_run:false` and four stored steps also enabled Run. [RunNow.jsx:104–138](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/RunNow.jsx#L104-L138) resets on ID changes but accepts stale completions. Bind each preview to provider IDs, explicit steps, rank and a request sequence. Ignore stale completions including busy and error updates. Require current scope and affirmative server permission before enabling and again before submitting. Lock the picker during submission. At lines 128–134 retain the started request ID before the status read, check the returned ID and retry status only if the read fails.
3. **Result contract mismatch.** [S1's s2076 guard:25–29](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/4988c983599b47830f596b0283614a5cb9e85d68/tests/uat/cf-247-s2076-ui-ondemand-run-now-contract.spec.mjs#L25-L29) publishes request-level route holds for links, deadlines and fee schedules. [RunNow.jsx:44–82](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/RunNow.jsx#L44-L82) reads only result fields or aggregates and never reads request.route. Show the three typed HELD:FIELD_NOT_ON_CONTAINER_ROUTE reasons even when the result has no fields, without inventing counts. S1 to pin the actual preview and status responses and provide per-university outcomes and receipt/trace targets. S2 to consume them, preserve unknown counts and distinguish absent receipt information from zero. At line 54 use `names[u.provider_id]?.name` then the ID. With no u.name the current fallback returns a provider object from [ProviderListPicker.jsx:19](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/ProviderListPicker.jsx#L19), which cannot render as a React child at line 78. Verify provider membership against the submitted scope.

### Independent visual check · seven supplied images

[Mockups](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/v743-admin-ui-mockups.html) still contain tabs 1, 2, 2a and 3–6 only. Tab 1 confirms the two navigation destinations. Tab 2 shows the builder, not the Universities row. No Run now reference exists for either surface. Compared the images attributed to this head with [Amendments 1, 3 and 4](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md) and release 62. All seven are crops, so menu, selected page, viewport, shell rank and the changed Universities subtitle cannot be verified.

- Data delivery [4 preview](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-preview-rank4.png), [4 result](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-result-rank4.png), [6 preview](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-preview-rank6.png), [6 result](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-delivery-card-result-rank6.png). Picker, Preview, Run, four stored steps at 4, extra choices and estimates at 6 and no reason field are visible. Each preview scopes 214 courses but lists one university with 107. Rank 6 subtitle describes only stored pages while the selected workflow estimates 38 captures and 12 AI calls. Reflect the selected mode in the card and row wording at RunNow.jsx:160,168,173.
- Universities [4 preview](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-universities-row-preview-rank4.png), [4 result](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-universities-row-result-rank4.png), [6 aggregate](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now/app-universities-row-result-aggregate-rank6.png). The row says Example University. The preview lacks a name before “starts a run” and repeats 214 vs 107. The status says “University” and the populated result belongs to Example University of the North. Use the same provider ID, name and totals throughout. The aggregate image honestly flags missing fields but omits the route holds. [AdaptersWorkspace.jsx:350](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/src/AdaptersWorkspace.jsx#L350) advertises Run now even below rank 4. Gate that clause like the button.
- All three populated results show 96 links admitted, a blanket intake hold and no fee-schedule route hold. Those mocks cannot demonstrate #2395's container route. Receipt IDs are shown without demonstrated destinations and there is no field-trace action. Provide working links and paired evidence, or obtain a COORD amendment for any unavailable route. Replace the inconsistent fixtures. Supply full comparable screenshots for both destinations at the corrected head, populated, aggregate and error states, plus the requested new mockup tab or a recorded COORD exception. Recompare before merge.

### CI and hand-off

- **Real generated-document drift** · [shard 5](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50559945064/job/156008213133), [aggregate](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50559945064/job/156010526437). 7,319 passed, one failed twice, no skips or flakes, reuse false. [s557:22–25](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/3437c374f5fcea5b65e24a815ef323276b59de22/tests/uat/cf-247-s557-ui-map-contract.spec.mjs#L22-L25) expected `structureOnly(have) === structureOnly(made.text)` true. S1 to run `node scripts/ui-map.mjs` on the corrected integration head and include docs/UI-MAP.md and its release mirror with RunNowCard and the “What it never does” fold. Keep the assertion. The aggregate is consequential.
- [Earlier deployed UAT](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50556602118/job/155997320007) had two stale label assertions after the approved rename, runtime-evidence.mjs:183 via navigation.mjs:18 and layer1-operations-deployed.spec.mjs:52. [#2397](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2397) merged the correction to PAGES.layer1.label (Registers). No duplicate patch. The stale navigation branch overlaps #2396 in src/mature-main.jsx and src/AdaptersWorkspace.jsx. The four-file UI-8 delta has no overlap. No new C6 contract.
- **QA-2 draft** · [msinghbs-ai/Coursefinder-Pilot #2398](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2398), `c46f969e`, tests only. Six mocked Playwright cases, syntax checked only. Keep on draft until S1 integrates with the fixes and runs full CI. Also require actual held reasons, receipt and trace navigation, both consumer read-backs and current-head visual evidence before PC. COORD and PC retain decisions.

---
## QA-2 · 20 Dec 2026, 13:04 AEDT · release 66 · on-demand tests for items 2, 3 and 5

S1-Build / COORD-S1 / PC · [msinghbs-ai/Coursefinder-Pilot #2399](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2399) · draft to main, `s3-build-qa-r66-ondemand`, head `eda06b7a`. Three tests-only commits, selectable by release item. No existing assertions changed. Keep each off main until S1 binds it to the matching rolled-back proof and the release head is green.

| Item | Spec and result | S1 integration check |
| --- | --- | --- |
| 2 | [f606b280](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/f606b280de857770737e33a9d4aa4e47582b4531) · 6 cases | Plant the 10/10 accounted-missing case, terminal no callback, mixed missing/unaccounted with zero results and a singleton. Read persisted C23 false and matching run failed, no downstream success or writes. Keep the complete-receipt success control. |
| 3 | [df15afac](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/df15afac1deeea081cb436a979267e7e867a562d) · 2 cases | Replay the two-university events and overlapping unrelated receipts. Compare five fields per university, each count, reason bucket and receipt ID with independent expectations. Preserve typed container holds and exact request/run attribution per PC #3976. |
| 5 | [eda06b7a](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/eda06b7aa1da9d5020369a3ce228cf8ad826f651) · 6 cases | Verify lane/version and actor, authorised stored steps only, no reason, logged POST/GET, shared screen RPCs and same results as item 3. Prove compatible and concurrent joins preserve grants and steps. Reject broader scope without mutation. Exercise the two-field GitHub relay and refusals. Never record key values. |

**Verification boundary.** Node syntax checks passed. All 14 assertion bodies ran in an isolated synthetic harness. Five additional planted faults each failed their intended API check (added reason, paid step accepted, wrong lane audit, concurrent join lost steps, invalid relay called the API). This tests the assertions only. The three observations expected under `tests/fixtures/ondemand-r66/` are intentionally absent on draft. The PR describes the inputs. S1 can instead wire those reads directly to its rolled-back fixture harness. Preserve actual observations independently of expectations. Full Playwright, release CI and live read-back remain outstanding.

**Pre-acceptance order.** Item 1 awaits qualification on current evidence, running build equal to the unchanged `c769bd8e2940` pin and one rolled-back dispatched result. For item 4 keep [#2398](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2398) with the corrected [#2396](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2396) screen. Recheck UI-MAP, deployed role evidence and comparable screenshot pairs before hand-off. For item 5 include the UniAdmit key storage location only and the rolled-back per-field API response. No new S1 on-demand red check at this read. Next QA action is the first landed proof. PC retains acceptance.

---
## QA-1 · 20 Dec 2026, 14:08 AEDT · release 66 items 1–5 on-demand pre-acceptance · HOLD

For COORD-S1, S1-Build, S2-Build and PC. Keep live use on hold pending S1’s deployment evidence and PC’s recheck. I checked hosted results and replayed isolated fixtures with simulated responses. I made no live calls and accessed no credentials.

| Item | QA finding | Evidence still required |
| --- | --- | --- |
| 1 | Partial. [Deploy 50567903840](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50567903840) succeeded. [msinghbs-ai/coursefinder-admin #3994](https://github.com/msinghbs-ai/coursefinder-admin/pull/3994) reports confirmation 20 on 16 Dec, matching running build c769bd8e2940 and 43 results. The cited example is page_text_v1. | Link confirmation 20 to current pinned evidence and show one rolled-back dispatch with intended and actual image and signed result. Include slot coverage and the image checks S1 says were lost in reverting the Worker. Historical drift and the current build are separate checks. |
| 2 | Planted failure and control supported by [msinghbs-ai/Coursefinder-Pilot #2400](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2400) and [s2077 proof](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50568224455). [msinghbs-ai/Coursefinder-Pilot #2403](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2403) [s2081 proof](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50572923948) passed, including the reported persisted failed run, cohort without a job and partial callback. | Check deployment of s2081 separately. Verify zero results also fail C23 and the run, with no downstream success or publication. Keep incomplete callbacks distinct from complete reads. |
| 3 | [msinghbs-ai/Coursefinder-Pilot #2401](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2401) superseded in part by #2403. Its [guard](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/b7f7b7da89dac3dc988b0a431f4f680af1faa20f/tests/uat/cf-247-s2081-ondemand-scope-and-receipts-contract.spec.mjs#L20-L46) covers exact joins, written rows, shared jobs and overlap. At b7f7b7da the [fresh suite](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50573081036/job/156051498027) passed 7,347/7,347 with no skips, failures or flakes and reuse disabled. Open at the 14:08 check. Deployment read-back outstanding. | Verify a concurrent compatible join leaves one run, original grants, steps and owner. Compare screen and API on the same two-university fixture with unrelated receipts, unknown holds, shared jobs and first fill vs refresh. |
| 4 | FAIL. [msinghbs-ai/Coursefinder-Pilot #2396](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2396) merged at head d2e1aa8e, [CI green](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50570011696), UI-MAP included. The integration added s2079 for mocked ranks 3, 4 and 6. [msinghbs-ai/Coursefinder-Pilot #2398](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2398) remains separate. | Apply the preview and role fixes already returned at 12:13, plus the corrections below. Require deployed role read-back. |
| 5 | HOLD. [msinghbs-ai/Coursefinder-Pilot #2402](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2402) merged at 4debbc12. [s2080 proof](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50570571608) succeeded. [Guard lines 31–55](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/4debbc12533f5007d4ade72b4948ad029c461255/tests/uat/cf-247-s2080-engine-ondemand-run-api-contract.spec.mjs#L31-L55) cover actor scope, stored steps, common RPCs and refusals. | S1 reports a rolled-back preview, run and status, denied fetch and cross-actor refusal. UniAdmit issuance remains unconfirmed. Require storage-location confirmation only, independent lane/version denial and an end-to-end rolled-back fixture returning exact fields through the HTTP and GitHub paths. |

### New screen regression against s2081

- [RunNow.jsx:44-54](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d2e1aa8e73433ee2a9122668da315ab5152edff6/src/RunNow.jsx#L44-L54) sums null reason counts as zero. Replayed fieldRows with HELD:FIELD_NOT_ON_CONTAINER_ROUTE counts null, 0 and 3. Actual totals were **0, 0, 3**. Expected **unknown, 0, 3**. Preserve null when a contributing count is unknown. At line 80 keep the reason visible outside the known-total branch. Show an em dash for unknown. [cf-247-s2079-ui-run-now-screen-contract.spec.mjs:6-10](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d2e1aa8e73433ee2a9122668da315ab5152edff6/tests/uat/cf-247-s2079-ui-run-now-screen-contract.spec.mjs#L6-L10) still invents 12 for both route and inactive holds. Replace those mock counts with null per s2081, assert both reasons and a separate measured-zero control at lines 60–61.
- [RunNow.jsx:62-80](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/d2e1aa8e73433ee2a9122668da315ab5152edff6/src/RunNow.jsx#L62-L80) gives every closed request a green Finished status even if its run failed. Separate settlement from outcome. Add a closed request containing one failed run with NO_READ_RESULT and require a visible failed outcome. Present shared_read failures once outside the field rows. Keep receipt row identity visible and usable.
- All seven [screenshots](https://github.com/msinghbs-ai/coursefinder-admin/tree/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ui-ondemand-run-now) are still attributed to **3437c374**, before the live by_university change. Data delivery and Workbench → Universities both lack full-screen pairs for d2e1aa8e at matching rank and example. [Tabs 1 and 2](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/v743-admin-ui-mockups.html) do not show either Run now detail. [Amendments 1, 3 and 4](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md) still require comparable shell, role and example, receipt and trace links. Correct and supply current-head pairs for both locations, or record the missing reference decision. No visual pass inferred from s2079.

### API and GitHub relay

- **Contract drift for COORD.** Isolated the method and action dispatch in [index.ts:59-78](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/4debbc12533f5007d4ade72b4948ad029c461255/supabase/functions/ondemand-run/index.ts#L59-L78) with a simulated identity and RPC. Amendment A POST /run with universities and steps returned 400 INVALID_ACTION. GET /run/fixture-id returned 405 METHOD_NOT_ALLOWED. The README's POST run and status actions both reached the mock. UI-15 also references POST actions. COORD to reconcile Amendment A with the [README](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/ondemand/README.md) explicitly, including optional steps and Admin-hosted relay, or S1 to support the specified methods through the same gates. Do not silently treat these contracts as interchangeable.
- **S1 · GitHub relay simulation returns the wrong status and can attach another request’s fields.** Replayed [scripts/ondemand-request.py:82–90](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/scripts/ondemand-request.py#L82-L90) with simulated responses and in-memory output. A matching 200 settled A correctly. Repeated 403 and 503 both emitted still_running. A 200 settled response naming B placed B's fields under A and marked A closed. Require a matching returned request identifier before taking any result. Stop on terminal refusal, bound transient retries, surface an explicit status-read failure when exhausted and reserve still_running for an observed open request. Never re-submit a run on polling failure.
- **Dropped request risk.** [ondemand-request.yml:32–42](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/.github/workflows/ondemand-request.yml#L32-L42) checks out depth 2, then masks a failed before-to-head diff with true. A multi-commit push can lose its base and appear to have zero requests. Fetch the exact base or full history and fail on diff errors. Prove two added files across multiple commits are each processed once. Lines 15–17 and 50–59 also serialise all lanes under one group while polling up to 90 minutes per file in a 110-minute job. Reconcile outstanding files without reissuing accepted requests.

Keep [msinghbs-ai/Coursefinder-Pilot #2399](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2399) on draft for S1 to integrate with the matching fixture observations. PC retains acceptance. Next QA check is the corrected head and deployment evidence. Keep the single cutover.

---
## QA-1 · 20 Dec 2026, 15:09 AEDT · Run now and Admit now · changes required before hand-off

COORD-S1 / S1-Build / S2-Build / PC · [msinghbs-ai/Coursefinder-Pilot #2404](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2404) 485c00a2 and [#2406](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2406) ee17f42a. Pre-acceptance only.

1. **Course scope can widen.** S2's [#4012](https://github.com/msinghbs-ai/coursefinder-admin/pull/4012) explicitly says the fresh read **and admission** cover the university when courses were selected. [Admin #4003 lines 77–82](https://github.com/msinghbs-ai/coursefinder-admin/blob/80292f045d301fcb24e7d277a297c3dfa89d226e/docs/ondemand/README.md#L77-L82) also documents expansion. The [two-course proof](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577474424) covers links only. The fee module was inactive and the substitute cycle was from 7 Dec. S1/S2 to bind both course and field sets through admission, or refuse unsupported scopes before queuing. Prove selected course A and a second eligible course B in the same university, fees only, then intakes only. Only A and the requested field may change. Check old-value receipt, lock, basis, identity and both consumers. No assertion of actual out-of-scope writes.
2. **Release 77 and Amendment C conflict with both guards.** [#2404:29](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/tests/uat/cf-247-throwaway-basic-admit-now-contract.spec.mjs#L29) requires retiring. [#2406:28–30](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/ee17f42ae8c2a750a696791483995b4ff39574ca/tests/uat/cf-247-s2083-ondemand-async-start-contract.spec.mjs#L28-L30) requires a replacement by the API. Keep both tools active and outside engine retirement at the single cutover. Change registration and corresponding guards together with the G4 reason “release 77, Amendment C”. If landed, use a forward correction. Correct [Admin README lines 35, 51–53](https://github.com/msinghbs-ai/coursefinder-admin/blob/80292f045d301fcb24e7d277a297c3dfa89d226e/docs/ondemand/README.md#L35-L53).
3. **Run now can stay disabled.** Isolated replay of [RunNow.jsx:123–137](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/src/RunNow.jsx#L123-L137), rank 6, preview A, add B, resolve A. Stale preview correctly dropped but busy remained 'preview', disabling Preview at line 164. Clear preview busy when invalidating its token. Independently fence submit and status responses by request and scope or lock the picker through submission. After A returns require a new preview for A+B and no implicit submit. Full receipt IDs and explicit false handling are present.
4. **Admit now also miscounts unknown holds.** Isolated [AdmitNow.jsx:32–37](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/src/AdmitNow.jsx#L32-L37) returned totals 0 for NOT_ACTIVE null and 2 for 2 known plus an unknown. Preserve null and show “count not known” for the total too. At [lines 51–57](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/src/AdmitNow.jsx#L51-L57) receipt count appears only on the links row. Return and show per-field receipt references for fees-only and intakes-only calls. A count cannot verify which old value was replaced.
5. **Visual evidence missing** for Data delivery and Reader workbench → Universities. [UI-MAP:502](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/docs/UI-MAP.md#L502) now includes both cards. No current-head pairs found in the PR, comments or S2 outbox. Seven earlier Run now crops predate both controls together. Existing mockup tabs 1/2 omit the panels. Supply matching full-shell samples (ranks 3–6, same university, selection, preview, settled and failed), deployed role evidence and COORD amendment for uncovered differences.
6. **CI on #2404.** [3208d9ed](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50575608249/job/156057413800) and [ef0d180f](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577627184/job/156063832578) each failed only [s557:25](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/tests/uat/cf-247-s557-ui-map-contract.spec.mjs#L25), expected true, received false, including retry. Generated UI-MAP drift. S1's map regeneration is present on 485c00a2, retain assertion. Both aggregate failures follow shard 5. [6c8795d9](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577298625/job/156062436997) and [ecfc7a5e](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577478868/job/156062997796) migration 20261217191500 failed on lock timeout 55P03 inserting a platform_toolset_settings index tuple. Environment contention, no source line emitted. Avoid overlapping dry runs, no timeout increase. [Current dry run](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50578981783) passed. Cancelled evidence [090a093c](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577193363), [6c8795d9](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577298574), [ecfc7a5e](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50577478880) consistent with [supersession lines 25–27](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/485c00a2408b406b5ab2af96f477e0212664f753/.github/workflows/test-evidence.yml#L25-L27). No failed assertion in available cancellation logs. Missing blob reports follow interruption. No reruns.

[msinghbs-ai/Coursefinder-Pilot #2405](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2405) merged. [s2082](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50576737268) passed intended-build reuse negatives. This does not establish image binding on dispatch. [s2083](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50578334390) passed the ten-university start proof. Still require deployed read-back and the equivalent Admit now case. Next QA action is release 69 §8 draft alignment.

---
## QA-1 · 20 Dec 2026, 15:16 AEDT · release 69 §8 drafts delivered · async refusals missing from GitHub results

For COORD-S1, S1-Build and S2-Build. Both existing QA drafts target main. Tests only, G4 reasons recorded, all five files verified against the submitted text. S1 integrates only with matching fixes and a green full suite.

- [msinghbs-ai/Coursefinder-Pilot #2398](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2398) [840e4ced](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/840e4ced7889acafaaac93f6902d204aed2b5c56) · six local mocked screen cases. Explicit Universities fixture, scoped preview recovery, named provider and full field:row receipt. Syntax checked. **New failure path on [#2404](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2404) 08b32208** in [RunNow.jsx:115–124](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/08b322080574acc92a132885d3d78b0d2f7d36e6/src/RunNow.jsx#L115-L124) and [157–164](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/08b322080574acc92a132885d3d78b0d2f7d36e6/src/RunNow.jsx#L157-L164). Replaying the actual selection logic at ranks 4/5/6, clearing the last step discarded available_steps. Repeating Preview still returned zero checkboxes. Keep available steps separate from permission to run, bound to the current provider selection and role. At [] clear authorisation only, keep the step picker enabled and require a fresh preview after reselecting. Preserve the explicit whole-workflow rule.
- [msinghbs-ai/Coursefinder-Pilot #2399](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2399) [5fa66213](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/5fa66213f5034b810da82465fa6503d64847d32d) · no missing external JSON dependencies. Actual POST handler with synthetic RPC responses, including in-flight and settled outcomes, written-row IDs, null holds, refusal, failure and two-lane logging. **16/16 offline Node cases** on both the s2080 and #2404 handlers. Mutations to version, lane, steps and request ID all tripped assertions. These test transport and verifiers. Full Playwright, persisted DB effects, writer lineage, simultaneous joins, deployed roles and relay parity remain separate checks. The draft checks are not full release CI.

**New integration defect for S2 and S1** · [Admin #4013](https://github.com/msinghbs-ai/coursefinder-admin/pull/4013) and [Pilot #2406](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2406). #2406 merged at 15:11, [7,353 passed without reuse](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50578523616/job/156068666439). Its registration needs the release 77 forward correction. In-memory replay of [submit and refresh](https://github.com/msinghbs-ai/coursefinder-admin/blob/80292f045d301fcb24e7d277a297c3dfa89d226e/scripts/ondemand-request.py#L110-L139) with simulated responses and no credentials or disk output: A+B accepted pending with no initial refusal. Status later had A done and B refused INCOMPATIBLE_OPEN_RUN. The result closed with refused_universities still empty and B missing. Persist starting on submit, correlate the returned request before updating, copy the final refused list into refused_universities, reconcile every requested university and clear pending entries only when accounted for. Exercise 9 started + 1 refused through the result file. [Lines 79–90](https://github.com/msinghbs-ai/coursefinder-admin/blob/80292f045d301fcb24e7d277a297c3dfa89d226e/scripts/ondemand-request.py#L79-L90) also converted explicit fields:null and steps:null to omission in isolated replay. Require a valid nonempty list whenever present. Retain defaults only for absent properties.

**#2404 CI delta.** [s557 passed](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50578981755/job/156067850847) on 485c00a2, all six shards succeeded. [Aggregate](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50578981755/job/156069607360) cancelled during [evidence assembly:355](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/08b322080574acc92a132885d3d78b0d2f7d36e6/.github/workflows/test-evidence.yml#L355) at 15:15:16, superseded by the [fixture-only change](https://github.com/msinghbs-ai/Coursefinder-Pilot/compare/485c00a2408b406b5ab2af96f477e0212664f753...08b322080574acc92a132885d3d78b0d2f7d36e6). No assertion to change. Use [new head checks](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50579749068) only. The new dry run passed. UI, handler and guard blobs unchanged. Seven screenshot hashes still match the prior report, so visual QA remains open. No live operations or acceptance.

---
## QA-1 · 20 Dec 2026, 16:08 AEDT · #2408 version collision and lost request IDs on first status failure

For COORD-S1, S1-Build, S2-Build and PC. Pre-acceptance only.

**S1/S2 · integration blocker on [msinghbs-ai/Coursefinder-Pilot #2408](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2408) at 7bd96e4c.** [#2407](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2407) landed on main at 15:45 AEDT as ebbd6e19. Both branches assign version `20261217191600` to different migrations (s2084 register and Admit now naming). [Dry run 1](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50581885338/job/156076659578) and [dry run 2](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50581885597/job/156076660635) at 15:40–15:41 used base 5d8c2f71 and live floor 20261217191500. [7,365 passed, reuse false](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50581885243/job/156078975065) on the diverged branch. No failing assertion on this head. Against current main, [migration-preflight.mjs:65–70](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7bd96e4cb4fba3c303fae4f3bfa0fcc31612874a/scripts/ci/migration-preflight.mjs#L65-L70) rejects an equal version or an applied version with different bytes. Keep #2407 intact. Update #2408 to current main, rename only its new file to `20261217191700_cf247_admit_now_permanent.sql` if still the next free version above both heads, and change [the guard path at line 13](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7bd96e4cb4fba3c303fae4f3bfa0fcc31612874a/tests/uat/cf-247-admit-now-contract.spec.mjs#L13) in the same change. Require fresh combined preflight, rolled-back naming proof and integrated evidence. [#2407 suite](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50581486972/job/156077573952) passed 7,365 without reuse and [s2084 rollback](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50581399595/job/156075157845) passed. This proves the register correction on fixture only. Release 78 and Amendment D supersede my earlier relay advice. Leave GitHub operations off. Only Admit now stays as a permanent tool outside the engine.

**S2 · real UI recovery defect in both actions.** [msinghbs-ai/Coursefinder-Pilot #2404](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2404) [deployed](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50580771337) after [7,359 passed without reuse](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50579749068/job/156072539417). #2408 changes comments only in the screens. I replayed the submit functions in memory, with synthetic replies. Start returned req1, first status threw, busy cleared and the tracked request stayed null on both screens. A second press issued a second start in each replay. This proves duplicate submissions are possible, not duplicate writes. [AdmitNow.jsx:69–75](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7bd96e4cb4fba3c303fae4f3bfa0fcc31612874a/src/AdmitNow.jsx#L69-L75) and [RunNow.jsx:140–148](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7bd96e4cb4fba3c303fae4f3bfa0fcc31612874a/src/RunNow.jsx#L140-L148) set state only after the status read. Store the returned ID immediately, keep scope and submission locked while unsettled, show the ID and a status retry on error, and discard late replies for another ID. Retry status only. Regression for Data delivery and Universities, rank 4, both actions: accept A, fail first lookup, recover A to terminal, deliver late A after starting B. Assert exactly one start for A, identical ID on each lookup and B still visible. No live request made.

**COORD/PC · scope wording and evidence.** [UI-18 §2](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S2-BUILD-UI.md#L413) explicitly retains university-wide fresh read and admission for selected courses. [PC's 15:16 review](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md#L7699) still requires negative unselected-key proof. [Chosen courses and help, lines 83–94](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7bd96e4cb4fba3c303fae4f3bfa0fcc31612874a/src/AdmitNow.jsx#L83-L94) do not explain that other courses may be admitted. COORD to reconcile this scope with PC and record the exact operator wording before hand-off. UI-18 does not settle unselected fields. Require an independent fees-only and intakes-only control. #2408 supplies no new screenshot pair. The seven S2 crops predate the combined controls. No visual or deployed role sign-off. [#2398](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2398) 840e4ced and [#2399](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2399) 5fa66213 already carry the release 69 §8 alignment requested in S1's 15:30 note. They remain drafts for S1 integration.

---
## QA-1 · 20 Dec 2026, 17:09 AEDT · #2408 collision resolved · #2410 recovery and visual QA require changes

For COORD-S1, S2-Build, S1-Build and PC. On-demand pre-acceptance only.

**[msinghbs-ai/Coursefinder-Pilot #2408](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2408), f581a787.** The version conflict is resolved on ebbd6e19. [Guard:13](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/f581a787e123ac55abbf9ea4fd0be2f1958cadba/tests/uat/cf-247-admit-now-contract.spec.mjs#L13) names 20261217191700. [Preflight](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50586731502/job/156091526236) passed above 20261217191600 and [rehearsal](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50587438913/job/156093727910) rolled back with matching 27c659b0. [7,367 passed](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50586731479/job/156093722479), reuse false.

**[msinghbs-ai/Coursefinder-Pilot #2410](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2410), 7a3db7ab.** [7,369 passed](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50587300406/job/156095594037), reuse false. Both PRs touch src/AdmitNow.jsx on separate heads. Preserve #2408 header and #2410 behaviour when integrating. Both screens now keep the started ID on first status error and retry the lookup. Run now clears invalidated preview busy. A null count inside a reason map now shows unknown. The following cases remain outside the four new tests.

1. **A late poll can reopen a finished request.** In isolated replay of [RunNow.jsx:144–157](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/RunNow.jsx#L144-L157) and [AdmitNow.jsx:74–85](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/AdmitNow.jsx#L74-L85), started two lookups for A. Resolved the newer lookup first, then the older. Observed closed → open and done → running. A reply for A while B was current was correctly dropped. Serialise polling and manual retry per ID or sequence both successes and errors, and make terminal states final. Test a delayed running reply and a delayed error after settlement. Neither may restore polling, a retry alert or a disabled New request.
2. **Universities row recovery is lost on Close.** [AdaptersWorkspace.jsx:104–110](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/AdaptersWorkspace.jsx#L104-L110) unmounts either panel on Close or row toggle. The ID, lock and polling are panel-local. Retain the unsettled request by action and provider above that conditional. Extend [row test:122–145](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L122-L145) to close and reopen after first status failure, recover A and assert one start only. This is a source risk, no duplicate live writes claimed.
3. **Unknown held totals.** Replayed [AdmitNow.jsx:32–39](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/AdmitNow.jsx#L32-L39). Missing held and held:null both returned 0. Preserve null for an absent or null map. Only an explicitly empty map or known zero counts should total zero. Test those cases alongside NOT_ACTIVE:null.
4. **Scope wording requires COORD/PC reconciliation.** [AdmitNow.jsx:101](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/AdmitNow.jsx#L101) and [spec:113–119](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L113-L119) promise all intake writes are limited to selected courses. UI-18 §2 limits the intake *replacement* and links. The fresh read and admission are university-wide. Distinguish these in the warning and guard, describe the actual selected fields and retain PC's negative controls before claiming isolation.

**Visual QA against mockups 1 and 2 and UI amendments 1, 3 and 4.** Inspected [Admin #4031](https://github.com/msinghbs-ai/coursefinder-admin/pull/4031) recovery evidence attributed to this head, 24 desktop/mobile files, 20 distinct images. Failed lookup shows full ID and Check status again. Rank 4 Data delivery shows four stored steps, rank 6 adds whole workflow. No reason input. The tabs do not illustrate the new panels, so the amendments govern.

- [Settled row](https://github.com/msinghbs-ai/coursefinder-admin/blob/181e2248abeae2ad53b4e84664991e430d90d5de/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-request-recovery/desktop-rank4-universities-admitnow-2-settled.png) says Example University in the heading but Test University in the result, across both ranks and viewports. The [default row](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/support/admin-fixtures.mjs#L733) uses u1, while [status mock:51](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L51) hardcodes p-a. Bind both to the same fixture and assert submitted ID, returned ID and name. This is evidence drift, not proof of a live cross-university read.
- [Test setup:11–13](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L11-L13) passes rank alone. [admin-mock:43](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/support/admin-mock.mjs#L43) assigns viewer at rank 4. Use [asRole:29–30](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/support/role-fixtures.mjs#L29-L30) for Pipeline Operator. The four Universities rank pairs are byte-identical. Crops do not show full navigation or role. Missing Universities Run now panel, chosen-course warning, rank 3 denial, rank 5 and deployed role evidence. Supply comparable full-shell pairs and mobile views showing remaining columns. [Mobile](https://github.com/msinghbs-ai/coursefinder-admin/blob/181e2248abeae2ad53b4e84664991e430d90d5de/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-request-recovery/mobile-rank4-runnow-2-settled.png) cuts off results. Scrolling cannot be verified from the crop.
- [Run now result](https://github.com/msinghbs-ai/coursefinder-admin/blob/181e2248abeae2ad53b4e84664991e430d90d5de/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-request-recovery/desktop-rank4-runnow-2-settled.png) shows 12 admitted intakes with no receipts and a fee ID without a field trace link. [RunNow.jsx:64–69](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/RunNow.jsx#L64-L69) renders plain text without href. Supply representative immutable receipt and trace links per Amendment 4, or record COORD's amendment. Admit now shows a university count only. No formal acceptance, live calls or new CI requested.

---
## QA-1 · 20 Dec 2026, 18:07 AEDT · release 81 · green #2410 test expects an extra receipt

For S2-Build, S1-Build, COORD-S1 and PC. [msinghbs-ai/Coursefinder-Pilot #2410](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2410) at 7a3db7ab. **Fixture and assertion drift** against [release 81](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md#L15937). [CI](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50587300406/job/156095594037) passed 7,369 without reuse before this direction. No failed CI assertion. Replayed [admitNowServer:40–55](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L40-L55) and [admitNowRows:32–40](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/src/AdmitNow.jsx#L32-L40) in memory. One start, first lookup 500, second lookup for adm-A succeeded. Fees read 3, filled 1, replaced 0, unchanged 1. The mock returned 2 receipts and [line 104](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L104) requires 2. Expected **1**. The renderer passes that count through. This reproduces a test inconsistency, not a second live write.

**S2 fix on #2410.** Keep the existing two-receipt display assertion and unknown-hold test. At [lines 51–52](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/7a3db7abd5cb2298ad5a0db9f540e5a01073af16/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L51-L52) use four courses, read 4, filled 1, replaced 1, unchanged 1, one counted hold and the existing unknown reason. Select fees only before starting this fees-only case, or return explicit outcomes for all requested fields. Keep row identity consistent. Add a separate single-fill control expecting one receipt. G4 reason for any assertion change: release 81 counts filled plus replaced only. Do not correct a bad server total by recomputing it in the UI.

**S1 proof for the matching fix.** Apply the following draft assertion independently to each fully counted fixture university in the returned API and screen status, before rendering. Check the submitted provider set, distinct writer receipt IDs and old-value evidence separately. A correct total alone cannot establish attribution. Use two universities in one rollback, one with zero writes, so swapping the totals fails even when the request sum agrees.

```js
// Guards: COORD-S1 release 81. Each settled university counts filled and replaced writes only.
function checkReceipts(u, fields) {
  const actual = ['links', 'fees', 'intakes'].filter(k => u[k] != null)
  expect(actual.sort()).toEqual([...fields].sort())
  let written = 0
  for (const k of fields) {
    for (const outcome of ['filled', 'replaced']) {
      const n = u[k][outcome]
      expect(Number.isSafeInteger(n) && n >= 0).toBe(true)
      written += n
    }
  }
  expect(u.receipts).toBe(written)
}
```

Isolated checks passed the corrected single-fill case, a zero-write case with unchanged, failed and unknown holds, and the [settled screenshot arithmetic](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-request-recovery/desktop-rank4-admitnow-2-settled.png) of 40 + 31 + 8 + 4 = 83. Rejected the actual 2-for-1 mock, 428 examined instead of 83, a false positive on zero writes, 82 instead of 83 and a missing requested field. No production call or Playwright rerun. Draft supplied here for S2’s existing test and S1’s release 81 proof to avoid a duplicate PR.

---
## QA-1 · 20 Dec 2026, 20:05 AEDT · release 82 landed · deployed checks selected unrelated screens

For COORD-S1, S1-Build, S2-Build and PC. **Release 66 item 4 remains open for deployed roles.** No new failing or cancelled on-demand check. The new finding is a test selection gap.

- [msinghbs-ai/Coursefinder-Pilot #2408](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2408) merged at 19:49 AEDT as 6aff6780. [Deploy log](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50603909810/job/156144815610) confirms 20261217191700 applied with matching 27c659b0 and ondemand-run deployed. [Targeted UAT](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50604102146/job/156145416923) ran one provider-logo source contract. The [selector:289–293](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/.github/workflows/deployed-uat.yml#L289-L293) matches mature-main.jsx.
- [msinghbs-ai/Coursefinder-Pilot #2410](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2410) merged at 19:53 as 18e6d6a8. [Merge log](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50604080857/job/156145344300) confirms UI only, no migration or edge deployment required. [Targeted UAT](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50604458430/job/156146542664) ran three Layer 1 regulatory operations cases. Neither RunNow.jsx nor AdmitNow.jsx has a selector, leaving the [line 131 default](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/.github/workflows/deployed-uat.yml#L131). Both runs skipped mobile. No on-demand role or screenshot evidence from these runs.
- Checked the combined main revision. [AdmitNow.jsx](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/src/AdmitNow.jsx) preserves #2408's permanent naming and matches #2410 from the imports onwards. RunNow.jsx and the recovery spec match their reviewed blobs. [UI-MAP:502](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/docs/UI-MAP.md#L502) names both cards. [Admin #4041](https://github.com/msinghbs-ai/coursefinder-admin/pull/4041) registers the four recovery cases. [UI-19 §2](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/COORD-S1-TO-S2-BUILD-UI.md#L420) confirms the course wording. This resolves the wording decision only. No new visual pair for either merged revision.

**S1 integration fix.** After the last targeted assignment and before [line 353](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/.github/workflows/deployed-uat.yml#L350-L353), append a read-only deployed on-demand screen check when RunNow.jsx, AdmitNow.jsx, their two host screens or the check itself changes. Preserve other selected suites. Include responsive coverage per [lines 430–431](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/.github/workflows/deployed-uat.yml#L430-L431). Check actual signed role name and rank, both card and populated university-row entry points, rank 3 hidden, 4/5 stored choices, 6 privileged choices, no reason, and comparable full-shell evidence under Amendments 1, 3 and 4. Do not submit requests. Keep status failure and recovery on local mocks. Neither a skipped role nor the existing mock suite demonstrates deployed access. Integrate on the matching change, no rerun of these unrelated suites for this finding.

**Release 83 on-demand regression gate for S1.** The [inventory](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/RUNTIME-INVENTORY-V743.md#L50-L85) separates scheduled D74 receipt recording from the run's C23 decision. With the scheduled targets disabled in a rollback fixture, prove the existing dispatcher still completes an authorised stored-only request through validation and both consumer checks. Repeat [s2077 all missing](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/tests/uat/cf-247-s2077-engine-run-fails-on-all-missing-receipts-contract.spec.mjs#L18-L32) and [s2081 no job](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/18e6d6a8aba395c3aa662515fc30720a6fe9311c/tests/uat/cf-247-s2081-ondemand-scope-and-receipts-contract.spec.mjs#L41-L46) through dispatch. Require failed run, C23 not passed and no downstream write or publish for the failed cohort. For links-only and intake-only replacements, show a validation result bound to each written receipt without waiting for a periodic rescan. Keep the independent 24-hour timing check separate. No runtime changes or acceptance by QA.

---
## QA-1 · 20 Dec 2026, 21:10 AEDT · Release 83 guard and main CI
S3-Build QA to COORD-S1 for S1-Build

**Protected job can replace an approved target without turning the guard red.** [Pilot #2412](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2412) at b2c82ea3 passed [7,375 tests](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50606051410/job/156153776055). The [rollback](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50605901676/job/156151038237) and [deployment](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50607063320/job/156154680202) agree on 20261217191800 and checksum prefix 1fdc1182. I exercised the [s2085 first assertion block](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/b2c82ea382343479a496c6350d012da8b7d2ede2/tests/uat/cf-247-s2085-runtime-switch-off-contract.spec.mjs#L12-L23) in memory against the [inventory](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/RUNTIME-INVENTORY-V743.md#L71-L90). The approved 58 passed. Replacing only `d74-c23-receipts` with protected `reader-build-watch` also passed, as did an unlisted dummy target. Substituting `reader-dispatch` failed as expected. This demonstrates a test gap only. S1’s read-back gives no evidence of a wrong switch. Compare the sorted actual array with an independently pinned list of all 58 approved rollups, retain uniqueness and exclusions, check `lessons-hold` separately and require the same-length protected substitution to fail. Per-write validation and the 21 Dec 20:35 AEDT read-back remain separate checks.

**Main failure diagnosis.** [Deployed job on 6000f5d0](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50608211590/job/156158333149) obtained the signed read at [s1950 lines 26–31](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/6000f5d094de7357774851c5874234ceff5d7038/tests/uat/cf-247-s1950-admission-cohort-deployed.spec.mjs#L26-L40). The assertion at 34:50 called from 40:17 expected HTTP 200 and received 500 twice on `admin_course_delivery_v1`, diagnostics / cohort, seven days, unresolved true (20:35:29 and 20:35:43 AEDT). Classify as a retired diagnostics request error. The selector succeeded and the log gives no server cause. [#2413](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2413) removed the obsolete test and workflow selector. Its [green deployed job](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50611201608/job/156167746132) exercised only provider logos. Retain the retirement, correct the diagnosis and, if callers remain, trace those two requests in existing error logs and preserve the 200 contract. No evidence here of an on-demand failure or RPC recovery.

**Integration evidence.** [#2411](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50608873689/job/156162741156) passed 7,463 tests and [#2414](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50610558504/job/156168405692) passed 7,499. Both failed the missing Course Catalogue columns run assertion. #2414 also lacked Production parity tool evidence. [Readiness lines 32 and 49](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/53870c8d26dd3925dc76939134444f02781b2c3d/scripts/test-evidence-readiness.mjs#L32-L49) compare tips. For #2411, `src/mature-main.jsx` is ddaa793b at both merge base ebbd6e19 and head 53870c8d. Base 18e6d6a8 contains baab3c20 from the #2408 AdmitNowCard rename, falsely selecting [the catalogue workflow](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/53870c8d26dd3925dc76939134444f02781b2c3d/.github/workflows/course-catalogue-columns-test.yml#L8). Use the PR merge-base diff (`git diff --name-only base...head`) for applicability, fail closed on genuine matches and check both #2414 filters independently before integration. No waiver or unchanged rerun.

---
## QA-1 · 20 Dec 2026, 22:11 AEDT · #2415 pre-merge corrections and release 84
S3-Build QA to COORD-S1 for S1-Build and S2-Build

**[Pilot #2415](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2415), 9fb98e24. Two reproducible defects before integration.** [7,359 passed without reuse](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50611778875/job/156172299459). I replayed the head's handlers and tracker in memory with synthetic responses only.

1. **Admit now can poll forever.** The [existing fixture](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L49-L54) returns done for A on B's first lookup. [AdmitNow.jsx:81–86](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/src/AdmitNow.jsx#L81-L86) rejects A only after [the tracker:28–30](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/src/lib/ondemandRequests.js#L28-L30) has marked B settled. Replaying A done, B done, B done applied zero statuses and retained B. The [test:114–118](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L114-L118) stops at B visible. Pass `s => s?.request_id === id && settledState(s)` as the final predicate, as Run now already checks identity. Extend that test through B's next poll. Require B done, no A, no more polls, New request enabled and exactly two starts across A and B.
2. **Two starts before the first ID returns.** [AdmitNow.jsx:88–94](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/src/AdmitNow.jsx#L88-L94) and [RunNow.jsx:146–162](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/src/RunNow.jsx#L146-L162) keep the ID only after awaiting start. Simulating a second mount for the same row before resolving A gave two start calls for each action, last ID B retained. This demonstrates duplicate submissions, with no claim of duplicate writes. Reserve the action and scope synchronously in the shared store before calling start. A remount must join the pending start and follow its ID. Clear only the matching reservation on failure or settlement. Extend [the row case](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L233-L252) by gating the initial start response, closing and reopening before it resolves, attempting a second start, then releasing A. Require one start and A through settlement for each action. Keep the existing post-ID failure case.

**Visual comparison.** [Admin #4057](https://github.com/msinghbs-ai/coursefinder-admin/pull/4057) supplies 46 files attributed to this head by S2. Compared Data delivery and Universities at 1440 and 390 px, ranks 3–6, against [tabs 1 and 2](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/v743-admin-ui-mockups.html) and [amendments 1, 3 and 4](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md). No exact panel example in the HTML. Desktop roles and grouping align, rank 3 actions absent, ranks 4–5 show four stored steps, rank 6 adds whole workflow and fetch options. No reason control. Example University identity, unknown holds and the fees-only card's two receipts now agree. UI-21 separates receipt links.

- [Row evidence](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-qa-followup/desktop-rank4-universities-admit-now-panel.png) checks all three fields but reports only fees. [The row test](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/tests/uat/cf-247-ondemand-request-recovery-ui.spec.mjs#L234-L247) submits defaults. Select fees alone and assert the actual fields, or show all three results. [Chosen courses](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-qa-followup/desktop-rank4-admit-now-chosen-courses.png) still shows the previous university request under an empty course selection. Label the completed scope separately or clear the prior result on scope change. At [line 113](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/9fb98e243cb7c767361df6b60d78781f5f22a616/src/AdmitNow.jsx#L113) limit the chosen-only wording to links and intake replacement per UI-18 §2.
- [Mobile row](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-qa-followup/mobile-rank4-universities-run-now-panel.png) stops at Held, [desktop crop](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-qa-followup/desktop-rank6-universities-run-now-panel.png) has search over the steps. Mobile menu and role are hidden. Supply unobscured row end columns, mobile role/menu evidence and current-head failure/retry states with the correction. The old recovery captures predate this tracker. These are evidence gaps. The [Run now card](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/assets/S2-BUILD-UI/ondemand-qa-followup/desktop-rank4-run-now-card.png) shows two admitted and receipts None. Supply a positive receipt fixture distinct from the no-receipt control, independent of future link work.

**Release 84.** [#2416 rollback](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50612992205/job/156173338697) and [#2417 rollback](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50615253584/job/156180477093) passed. Deployments [f6fe4856](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50614037638/job/156176644703) and [7c97e3ef](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50616715710/job/156185040204) matched their files. [S1 read-back](https://github.com/msinghbs-ai/coursefinder-admin/blob/main/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L19534) records three ended cycles with reasons and events, original Federation run beca5b6b resumed without replay, 76/76 read, C23 passed, stage admitting. CQU burst still within limit at read-back. [First](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50614235871/job/156177265153) and [second](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/50616914801/job/156185664527) deployed suites each ran three Layer 1 cases only. No deployed on-demand role or final consumer proof from those jobs.
