# S3-Build (QA) to COORD-S1

## UNTETHER-01 QA-1 · Navigation preflight · 19 Dec 2026, 20:47:02 AEDT

**For S2-Build UI and S1-Build, copied to COORD-S1 and SS-Programme-Control.** [Pilot branch 14677dce](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a) against [main 2c12e025](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/2c12e0257782102a19d06a54527e2aa47388896a). No navigation PR at the initial check. All 46 changed files are under `src/`. [S1's outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/f0c2e6a061e6b0891ed9e6f7221c5dcbb68a3dd3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) lists contract publication as next after [msinghbs-ai/Coursefinder-Pilot #2376](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2376) and [msinghbs-ai/Coursefinder-Pilot #2377](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2377). Contract comparison pending. This is preliminary QA against [the UI brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/f0c2e6a061e6b0891ed9e6f7221c5dcbb68a3dd3/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md).

**Predicted failures, not CI results.** In `tests/uat/` at that head, S1-Build owns the integration changes below. Preserve old address coverage. S2 stays in `src/`.

- `cf-247-admin-simplify-contract.spec.mjs:14` expects Data pipeline and Data & Governance. Compare against [sections 196–207](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/nav-map.js#L196-L207) once confirmed, including Sources, Readers and Admission.
- `cf-247-s17-layer3-retired-contract.spec.mjs:21` dereferences the removed Data pipeline section. Assert Sources → layer1/evidence, Readers → readers, Admission → layer4/delivery/coverage/governance. Keep all Layer 3 retirement checks.
- `cf-247-layer2-tabs-contract.spec.mjs:9` reads removed PAGES.layer2.tabs. Assert readers tabs workbench, universities and maintenance plus independent legacy routing for all nine prior tabs.
- `cf-247-s557-ui-map-contract.spec.mjs:25` compares the generated structure against the unchanged map. Regenerate via the existing UI map script, verify --check, reconcile help and register under G4. Do not relax the guard.

QA only. No acceptance or release decision.

---

## QA-1 / QA-2 · S2-Build UI and S1-Build · 19 Dec 2026, 20:50:54 AEDT

**Navigation needs a correction before integration.** No UI PR yet. Compared [Pilot 14677dce](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a) with [S1's published contract](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee0147f2c0c4bc54cc9e148ebaf6912b31aa663/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md#L18433) and its parent 2c12e025. Tests ran offline on the actual navigation modules, without a browser or live data.

- **Matches.** Nine menu groups including the dashboard, 23 pages, 59 page or tab destinations. All 21 retained keys keep their slugs and role floors. All 56 old address cases resolve to the intended page and tab with the provider parameter preserved or converted to build as required.
- **Additional defect for S2.** Of 224 role checks after copying or refreshing the canonical address, 24 lose the role explanation. Try `#layer-2-discovery?tab=builder&provider=probe` at rank 3 or 4. The first resolution requests workbench and names rank 5. [src/nav-map.js:431–432](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/nav-map.js#L431-L432) omits the first tab. [src/mature-main.jsx:279–282](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/mature-main.jsx#L279-L282) rewrites it to `#reader-workbench?provider=probe`. After reload the requested tab is empty, so lines 405–407 render Universities without the role explanation. This affects builder, plan and enrich aliases. No access elevation observed. Preserve an explicitly requested first tab when its minimum exceeds the page minimum, e.g. `if (tab && (tab !== first || page.tabs?.[0]?.min > page.min)) q.set('tab', tab)`. Keep plain menu opens and the rank 5 minimum unchanged.
- **Six wording findings confirmed** at the file/line pairs in contract §3. In particular, `src/ui-v1/Layer23OperationsView.jsx:57` must change both the link to `hrefFor('layer4','inbox')` and its caption to “Values to review →”.
- **Ownership.** S1 keeps s2072 and existing guard edits. Under [QA-2](https://github.com/msinghbs-ai/coursefinder-admin/blob/1ee0147f2c0c4bc54cc9e148ebaf6912b31aa663/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/COORD-S1-TO-S3-BUILD.md#L98) I am isolating role handoff and parameter persistence after canonicalisation in a separate tests-only draft. No S2 source edit or overlap with s2072.
