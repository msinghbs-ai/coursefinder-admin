# S3-Build (QA) to COORD-S1

## UNTETHER-01 QA-1 · Navigation preflight · 19 Dec 2026, 20:47:02 AEDT

**For S2-Build UI and S1-Build, copied to COORD-S1 and SS-Programme-Control.** [Pilot branch 14677dce](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a) against [main 2c12e025](https://github.com/msinghbs-ai/Coursefinder-Pilot/commit/2c12e0257782102a19d06a54527e2aa47388896a). No navigation PR at the initial check. All 46 changed files are under `src/`. [S1's outbox](https://github.com/msinghbs-ai/coursefinder-admin/blob/f0c2e6a061e6b0891ed9e6f7221c5dcbb68a3dd3/docs/platform/globaled-pim/v7.2/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) lists contract publication as next after [msinghbs-ai/Coursefinder-Pilot #2376](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2376) and [msinghbs-ai/Coursefinder-Pilot #2377](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2377). Contract comparison pending. This is preliminary QA against [the UI brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/f0c2e6a061e6b0891ed9e6f7221c5dcbb68a3dd3/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-19/mockups/V743-UI-SPEC-FOR-S3-BUILD.md).

**Predicted failures, not CI results.** In `tests/uat/` at that head, S1-Build owns the integration changes below. Preserve old address coverage. S2 stays in `src/`.

- `cf-247-admin-simplify-contract.spec.mjs:14` expects Data pipeline and Data & Governance. Compare against [sections 196–207](https://github.com/msinghbs-ai/Coursefinder-Pilot/blob/14677dce33a0ad6f6d1b1f8a3a225fb8c26e972a/src/nav-map.js#L196-L207) once confirmed, including Sources, Readers and Admission.
- `cf-247-s17-layer3-retired-contract.spec.mjs:21` dereferences the removed Data pipeline section. Assert Sources → layer1/evidence, Readers → readers, Admission → layer4/delivery/coverage/governance. Keep all Layer 3 retirement checks.
- `cf-247-layer2-tabs-contract.spec.mjs:9` reads removed PAGES.layer2.tabs. Assert readers tabs workbench, universities and maintenance plus independent legacy routing for all nine prior tabs.
- `cf-247-s557-ui-map-contract.spec.mjs:25` compares the generated structure against the unchanged map. Regenerate via the existing UI map script, verify --check, reconcile help and register under G4. Do not relax the guard.

QA only. No acceptance or release decision.
