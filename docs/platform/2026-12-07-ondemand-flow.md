# StudySearch OnDemand flow v1.0 (7 Dec 2026)

COORD, 18:55 AEDT. Platform Admin, 18:46–18:48: "Have you created an on-demand job feature like I requested? When one university has to be updated we don't need to fire the whole system, and we can override to get it going. Any regular function of the controller or validator can be run on demand, as we have access to the container and toolset. If the Platform Admin runs it, it warns, records and, if accepted, lets it go."

## 1. What exists today, honestly

| Piece | State |
|---|---|
| Old Admin "Run now" on enrichment plans (EnrichPlan, AdaptersWorkspace) | Runs the old Supabase lanes, which are paused and retiring (D82). Not the new engine. |
| `security.university_run_start_v1` | Creates a run but attaches no workflow, so the run never moves on its own (COORD's mistake at 10:27). |
| `security.workflow_attach_v1` | Attaches the standard workflow; the controller then runs every step. |
| Start + attach together | Works. Used by COORD by hand at 18:46–18:50 for Sydney, RMIT, ANU, VU, UNSW, Monash, Adelaide, UNE and La Trobe; the platform picked each up and runs it. |
| A single "Run now" for the new engine, with warning and record | **Missing.** This document is its design. |

## 2. The rule

Every regular step of the controller and validator can be run **on demand** for a chosen scope, outside its schedule. The Platform Admin asks; the platform **warns**, **records** and, once accepted, **runs it** on the containers and toolset like any other run. The schedule stays the default; on demand adds runs, it never replaces the controller.

## 3. Flow

| Step | What happens | Who |
|---|---|---|
| 1 Ask | Pick a scope (country, university, a list of courses, or a module or field) and the steps (whole workflow, or chosen steps) | Platform Admin (Pipeline Operator for read-only steps) |
| 2 Warn (preview) | The platform shows: pages and courses in scope; container items and minutes; Firecrawl credits; AI calls and US$; which schedules, caps or settings this run goes past; open runs it would join or replace; anything it will not do (section 5) | Platform |
| 3 Accept | One confirm. No reason box (routine action) | Platform Admin |
| 4 Record | A request row with who, when, scope, steps, preview figures, overrides used; an on-demand window for the toolset spend | Platform |
| 5 Run | The controller starts the run with the chosen steps, outside the cadence, on the containers and toolset; it joins an open run for the same university instead of starting a second one | Platform |
| 6 Watch | Live progress on Jobs and Workflow & automations: step, state, items, cost | Platform |
| 7 Result | Rows admitted, rows held by reason, notes closed (currency validator), cost against the preview; the window closes | Platform |

## 4. Steps that can be run on demand

| Step | Runs on | Typical use |
|---|---|---|
| Discover and map the site | Fetcher (HTTP, then Firecrawl) | New or moved website; extra domain approved |
| Plan the fetch list | Database | After a mapping change |
| Capture pages (international view) | Fetcher | Links that open the local view (1,758 AU now) |
| Page text | Reader container | Before any read or proof |
| Read fields (fees, intakes, English, entry) | Reader container | A university's data is stale |
| Read a fee schedule or calendar | Reader container | A new edition is published |
| Qualify a mapping draft | Database plus reader | A draft was saved |
| Switch a mapping on (D56) | Database | Platform Admin only; autoswitch does the rest |
| Prove and admit (D74), including held rows | Database | After page text lands |
| Relink courses | Database plus fetcher | Old-year or missing links |
| Currency validator | Database | Check a university after a fix |
| Brain playbook action for a roadblock | As the action requires | A typed gap is stuck |

## 5. What on demand may override, and what it never overrides

| May override (warned, recorded) | Never overrides |
|---|---|
| The cadence (days between a university's runs) | robots.txt and crawl delay; challenge pages are never bypassed |
| Per-tick batch sizes and open-run caps | Consumer API v2 and Zoho v2 (G3 frozen) |
| Daily toolset limits and spend alerts (D51, D52: limits are settings; on demand is reported, not blocked) | The 7,585 manual locks |
| The order of the queue (this university first) | D74 row proof and its quote-on-page check |
| | Layer 4 for expanded titles and ambiguous matches |
| | Account limits: Firecrawl plan, OpenRouter credit floor |
| | Mapping switch-on (D56) stays a Platform Admin step, or autoswitch |

## 6. Build (S1-Build, one release)

1. `pipeline.ondemand_requests` (comment, RLS closed to the app; catalogue row G1): id, requested_by, scope (country, provider, course ids, module), steps, preview (jsonb), overrides (jsonb), accepted_at, run_ids, window_id, result (jsonb), closed_at.
2. `public.admin_ondemand_run_v1(p_scope jsonb, p_steps text[], p_mode text)`, Platform Admin (rank 6) for writes, rank 4 for preview. `p_mode = 'preview'` returns the warning (section 3 step 2) and records nothing; `p_mode = 'run'` records the request, opens the on-demand window, and for each university calls `university_run_start_v1` then `workflow_attach_v1` with the chosen steps and an `on_demand` trigger and override flag. It joins an open run instead of starting a second.
3. The controller honours the override flag: no cadence check, its own queue position first, and the per-tick caps raised for that run only. The step subset is a template option (no new template per subset).
4. Result: when the run closes, the request gets rows admitted and held by reason, notes closed, actual cost; the window closes.
5. New Admin: a "Run now" button on University funnel, Universities & mappings and Maintenance & freshness (per university, per note code), opening the preview, then Confirm. Shows on Jobs and Workflow & automations.
6. Defect 14 in the same release: the scheduled start counts only `university.standard` runs in its cadence window, so test, refused and on-demand runs no longer block the daily cycle.
7. Defect 15 in the same release: Swinburne and UQ runs have sat in mapping and fetching since 6 Dec 20:42 with no hold. A run in one state past `workflow.stage_error_minutes` gets a typed gap and is closed or retried, like s1765.
8. Tests with Guards lines, register regenerated (G4); pre-flight, rehearsal, live-dry-run, automerge.

## 7. Prompt for S1-Build

```
You are S1-Build for StudySearch v7.2 (Supabase fxcwkweaxjtknorudmwp). Read admin docs/platform/2026-12-07-ondemand-flow.md (this document) and the mailbox (COORD-20261207-382 and later).
Build sections 6.1 to 6.8 as one release, after any release you have labelled now: the on-demand request table and admin_ondemand_run_v1 (preview and run), the controller override flag with step subsets, the result write-back, the Run now button with preview and confirm in the new Admin (coordinate the screen with S1-Admin-UI), defect 14 (cadence counts only university.standard runs) and defect 15 (stuck runs past the stage error time).
Acceptance: preview then run for one university from the new Admin, signed in as the UAT Platform Admin; the run passes through every step on the containers with no hand action; the request shows admitted and held rows, notes closed and actual cost. Relay to COORD as 'S1-Build'.
```
