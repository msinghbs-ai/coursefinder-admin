# Independent Build PR and main CI triage — 16 Dec 2026 AEDT

Requested by Platform Admin: help S1-Build with tests and unnecessary rehearsals while keeping main green. Scope: read-only GitHub inspection, no production or spend changes. Operating model v1.32, permanent test-run efficiency rule and S1-Build no-wait rule apply. S1-Build remains the sole integrator.

## Actual main result

Pilot main at inspection: `da540469e2badf3bfeee08ff4f6a4cd949d9d860` (s1973, PR #2278). [Run 49782202903](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49782202903) cancelled at Checkout; the deployed desktop/mobile steps did not run. Nevertheless, its always() status publisher posted failure to `coursefinder/deployed-uat//chromium-desktop` and `...//chromium-mobile` (empty tier). [Run 49782204776](https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/49782204776) then resolved targeted tier on that SHA: 3/3 passed, desktop success; mobile not requested. The correctly named targeted desktop status is success. Main has malformed failure contexts, not an observed assertion failure. Do not declare all main statuses green or fabricate a green mobile outcome.

Root cause is `.github/workflows/deployed-uat.yml`, status publication at lines 480–501: always() executes on cancellation prior to tier resolution and interprets absent steps as failure. Proposed scoped CI-only remediation (review-required): prevent publication of malformed contexts on unresolved tier/cancelled runs; preserve the cancelled workflow result and legitimate failures, publish actual completed requested tier outcomes only, leave live-acting default off and existing required gates unchanged. Validate stopping before checkout completes, actual failure after tier resolution, successful targeted desktop, and requested mobile failure. Do not rerun the cancelled run merely to repair malformed contexts; the same-head valid targeted run has already passed. Do not post a synthetic success to obsolete contexts.

## Open Build PRs

Eight open Pilot PRs, all drafts at inspection. Four current Build PRs below are each nine main commits behind. Original migration timestamps precede s1973 (20261217173300); S1-Build must reconcile monotonic numbering and exact live md5 before final qualified head.

| PR / head | Evidence | Next action |
|---|---|---|
| #2274 / 897265856 | Security and frontend green; test evidence 49711951429 cancelled; dry-run 49711951404 skipped. Earlier rehearsal 49711317403 cited in comment is at c0be5004f, not current exact head. | ECB-2 is a real migration, not test-only. Rebase/renumber once, confirm md5 and actual course safety-scan/priority-queue/other-entity outcomes, one required final suite and one exact-head dry run. PR baseline 53,000 DB seconds/day across sync routes; saving is projected, not verified. |
| #2276 / 08c38e33a | Security/frontend green; test evidence 49713856461 cancelled at checkout, not a failing test; dry-run 49713856473 skipped. | ECB-5 backoff is real migration, not test-only. Before activation verify time-due backoff boundary and an event/recovery path or explicit bounded wake so previously parked rows can reopen on newly qualified rules; do not re-prove 18,453 parked rows without the approved dependency/fingerprint correction. No direct canonical gain from backoff itself. |
| #2271 / b4441041f | Security/frontend/typecheck/provider-description isolated acceptance green; test evidence 49713618995 cancelled at checkout; dry run skipped. Part 1 only; functions have no callers/activated providers yet. | Finish existing Part 2 submit/proof/admission/replay wiring, independent QA and verified fee/intake scope only. Do not rerun stale draft or treat Part 1 as data admission. |
| #2270 / 7d7ae7f1d | Review-only PR, part 1 classification; part 2 shared-page identity evidence still to follow. | Keep review hold. No merge/deploy or new release labels without named authority. |
| #2268 | Review-only card fee year. | Respect existing review-only authority. |
| #2262, #2264, #2263 | S3 acquisition, link and diagnostics scoped drafts. | Preserve existing ownership, independently complete under their approved scope; S1-Build integrates only qualified slices. |

Later Pilot PRs #2275, #2277, #2278, #2279, #2280, #2281 have merged; #2275/#2278/#2279/#2281 have successful exact-head Test evidence and rolled-back migration checks in workflow history. #2272 (first-year fee basis) and #2273 (AER53) are also merged. No claim of actual live admission, deployment parity or two-cycle acceptance is made from GitHub.

## Engineering acceleration, no extra rehearsal loop

An independently qualified slice must use its existing targeted fixtures and central guards; fix actual failing assertions only. Draft cancellation is not a test failure. Finalise an integrated compatible head against current main once; if #2274 and #2276 are independently QA-passed, policy-compatible and migration guards do not overlap, batch per operating model one full governed CI and one release-boundary exact-head rolled-back rehearsal (not a new rehearsal on every draft). Existing QA evidence is reused only for same head/fingerprint as permitted. Preserve mandatory zero-red/zero-skipped release suite, G1–G4, live hashes and approved scope. After release run bounded verification and move to next work, monitoring two unattended cycles separately. No new job/cron/queue, spend cap, policy, canonical write, merge or deployment from this independent QA session.

Next executable action: S1-Build confirm current head and existing release sequencing for #2274/#2276; complete #2271 admission wiring. COORD-S1 independently track current head evidence and avoid asking Build to rerun passed tests. Proposed narrow workflow status-publication repair can be isolated with S1-Build's file ownership clearance and reviewed before integration.
