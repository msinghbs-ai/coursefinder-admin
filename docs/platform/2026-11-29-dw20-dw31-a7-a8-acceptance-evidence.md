# DW-20 and DW-31 remaining acceptance: A7 role restrictions and A8 measured 412 px

Recorded by S1-API-Frontend-Delivery, 29 Nov 2026 (Platform Admin 17:39 AEDT: use the existing authenticated deployed Playwright/CI runner; no new credentials, permissions or mock substitution).

## What was run

| Item | Value |
|---|---|
| Runner | `StudySearch Deployed UAT` (existing workflow `deployed-uat.yml`, Pilot), tier `targeted`, live-acting off (read-only) |
| Run | https://github.com/msinghbs-ai/Coursefinder-Pilot/actions/runs/46235512911 (result: success, desktop and phone projects) |
| Commit | `07a128f81638dbb4bbb78c300af082b5fcdf17c7` on branch `s1-api-dw20-31-roles-phone` (Pilot, spec `tests/uat/cf-247-s1385-dw20-31-roles-and-phone-deployed.spec.mjs`) |
| Site | https://coursefinder-pilot.techm.workers.dev (production Admin v2.17.0) |
| Accounts | the existing UAT accounts only: rank 6 Platform Admin, rank 4 Pipeline Operator, rank 2 Counsellor. Ranks 1, 3 and 5 have no authorised account and are **not tested** |
| Phone viewport | the phone project's Chromium device emulation (Pixel 7), measured in the page: `innerWidth` 412, `clientWidth` 412, `scrollWidth` 412, `innerHeight` 839, device pixel ratio 2.625. This is an emulated device in headless Chromium, not a physical phone |
| Evidence | the run summary (role, URL, measured viewport, each assertion) and the artifact `coursefinder-targeted-46235512911-1` (30 days): screenshots `uat-artifacts/chromium-desktop-a7-*.png` and `chromium-mobile-a8-*.png`, per-account `dw20-31-*.md`, traces and the report |

## A7 role restrictions (desktop, 1440 px)

| Rank and role | Menu | Page above the role | Tab above the role | Page search | Guide | Result |
|---|---|---|---|---|---|---|
| 6 Platform Admin | 22 pages offered, 22 expected, none above | none above | none above | 6 checks across 8 search pages (a permitted tab is offered) | "You are signed in at rank 6"; 21 screen entries, 0 marked "needs a higher role" | PASS |
| 4 Pipeline Operator | 20 offered, 20 expected, none above, none missing | Go-live checklist and Users each show the handoff text (who opens it) | 6 tabs above the role each show the handoff notice and are not the shown tab | 11 checks: no tab above rank 4 offered; a permitted tab offered | "You are signed in at rank 4"; 21 entries, 2 marked "needs a higher role" (exactly those above the role) | PASS |
| 2 Counsellor | Separate Counsellor shell by construction: exactly 5 screens (Courses, Universities & Providers, Scholarships, My reports, Guide); 0 operator menu items, role pill or page search | `#platform-health`, `#layer-4-review`, `#layer-2-discovery?tab=operations`, `#environment`, `#scheduled-jobs`, `#users` each leave the Counsellor shell in place: no operator menu, Data Delivery or page search drawn | not applicable (no operator tabs) | not offered to a Counsellor | Guide screen opens | PASS |

Direct API (rank 2): `admin_adapter_measures` (Platform Admin or Operator) answers the signed-in Counsellor with HTTP 403, code 42501.

## A8 measured 412 px (phone project)

| Rank | Menu | Page search | Guide | Data Delivery (Layer 2/3 Operations) | Sideways scroll | Result |
|---|---|---|---|---|---|---|
| 6 | opens; 22 pages, none above | box x 12, width 388; result "Universities" x 17, width 378 (both inside 412); choosing it opened the tab | opens; a screen entry expands | PIM view drawn | none (scrollWidth 412 = clientWidth 412) | PASS |
| 4 | opens; 20 pages, none above | same positions; opened the tab | opens; entry expands | PIM view drawn | none | PASS |
| 2 | Counsellor menu (5 screens) drawn | not offered (operator screen) | Guide screen opens | not offered (operator screen) | none on Courses, Universities & Providers, Scholarships, My reports, Guide | PASS |

## Not covered, and why

- **Ranks 1, 3 and 5:** no existing authorised UAT account. Their limits follow the same menu rules (`src/nav-map.js`, checked here at ranks 6, 4 and 2 by assertion); no account was added.
- **DW-30 (Wix and Zoho consumer UI acceptance):** not an Admin screen, so this runner cannot exercise it. It stays with the website developer, Divya and S1-Build. No mock was substituted.
- **A physical phone:** not available to the lane. The measurement above is the runner's emulated 412 px viewport.

## Reproduce

Re-run the run above from its page in GitHub Actions ("Re-run all jobs"), or touch `.github/dw20-31-acceptance-candidate` in a Pilot commit (the workflow then runs the spec). Counts and positions can differ slightly as the live data moves; the assertions (nothing offered above the role, no sideways scroll at 412 px) do not.

## Findings

No defect found; nothing sent to S1-Build from this run.
