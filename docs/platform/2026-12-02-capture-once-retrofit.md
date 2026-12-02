# Capture once, read many: containment proof and retrofit R1 to R6

**Owner:** S1-Build. **Date:** 2 December 2026, 22:35 to 23:10 AEDT.
**Asked by:** the Platform Admin's prompt "S1-Build — Capture-once retrofit: containment proof, stored-evidence resume list, R1–R6", run at 22:35 AEDT.
**Design inputs:**
- SS-Pilot project: `claude/capture-once-retrofit-review-2026-12-02.md` and `claude/s1-capture-once-prompt-review-2026-12-02.md`
- `docs/platform/2026-11-27-international-course-source-integrity-design.md` (#1271)

## 1. Decisions (Platform Admin, 2 Dec 2026)

| # | Decision |
|---|---|
| 1A | Store the **detected** audience signal on each stored capture, separately from **verified** proof. Proof stays `unknown` until a qualified recipe's positive marker and its domestic negative control both pass on that capture. A signal is used to prioritise work, never to admit. |
| 2A | Recipes reuse `pipeline.uni_adapters.page_view`, the Layer 2 source profile versions (#1271, s1296) and the Firecrawl format overrides. There is one source of truth and one place where the transform is applied. |
| 3A | Acquisition is held and stored-evidence processing resumed, by the Platform Admin from a verified list. **Superseded at 21:58 AEDT:** the Platform Admin resumed every job. At 22:40 AEDT he chose to let the running find-page task continue. |

## 2. Step 1: containment proof (live, 2 Dec 2026 22:45 AEDT)

**State:**
- 139 active cron jobs and 28 enabled lanes. Acquisition is running.
- **Firecrawl since 21:19:** 1,625 calls and 1,716 credits. Of these, 1,623 calls and 1,715 credits came after 21:58, and 1,606 were `find_page`.
- **Firecrawl today (Melbourne day):** 4,333 credits against `firecrawl.daily_budget_total` = 4,000.
- **OpenRouter since 21:19:** about US$0.005; US$49.55 left.

**The lever:** `public.svc_fc_spend` refuses every spend with `budget_zero` once `daily_budget_total = 0`. It checks this before every on-demand exception, so open on-demand requests and manual plan runs are held as well.

| Path | Fetches? | Held by `daily_budget_total = 0`? | Evidence |
|---|---|---|---|
| Worker lanes and crons (read, scholarship read and discover, find_site, link_search, central_find, source_find, logo, provider facts, programme, companion, course list) | Yes | Yes | Every call goes through `useFcWhy`, then `svc_fc_spend`. Recorded usage today (4,351) matches the logged calls (4,333). |
| Task manager Firecrawl runs (`find_page`, `read_page`) | Yes | Yes, at the next batch | Each batch checks `svc_fc_budget_left('fc_read')`, which returns 0 when the total is 0. |
| `course-link-search` database send (`pg_net`) | Dormant | No | `course_link_search_settings.send_via = worker`, so its searches go through the worker check. The direct send would bypass the check if it were switched back. |
| `layer1-destination-geo-loader` | Yes | Yes | It calls `svc_fc_spend` itself. |
| Firecrawl Monitors (27 registered) | Yes, on Firecrawl's side | No | Held only by `monitor_weekly_credits` (160). Next run is Monday 7 Dec, 03:17 AEDT. |
| Adapter Studio capture (`adapter_capture`) and probe (`fc_probe`) | Yes, when a person clicks | No | No spend check in the worker. No cron or lane reaches them. |
| `firecrawl-credit` | No credits | n/a | Calls the account usage endpoint only. |
| `admin-jobs`, `flag-recheck`, `work-continuity-lanes`, `ops-controller`, `firecrawl-targets` | Only by queuing work | Yes | They queue or advance work; any fetch then goes through the worker check. |
| `evidence-link-index`, `retention-worker`, `openrouter-balance` | No | n/a | They index or remove stored files, or read the balance. |

**Recommendation:** to hold acquisition, the Platform Admin sets `daily_budget_total = 0` on Settings. No code is needed. The only remaining gaps are the Monitors (weekly) and the two person-clicked actions. The smallest fix for those two is one `svc_fc_spend` call each. That fix is not built.

**The 12 running tasks (22:36 AEDT):**

| Task | Recommendation |
|---|---|
| Firecrawl run `find_page` (1,757 of 5,215 pages done; 94 found, 791 no results, 866 no title match; 1,932 credits) | Kept, by the Platform Admin's decision (22:40) |
| 10 × "Find course pages" (9 NZ providers and Stanley College) | Acquisition. Keep them, in line with that decision, or pause them if the total is set to 0 |
| "Fill in from website: Australian National Education Institute" | Cancel. Stuck at "reading contacts" (1 of 3) since 06:45, with no Firecrawl calls |

## 3. Step 2: stored-evidence resume list

Not needed: every job was resumed at 21:58 AEDT. If containment is applied later, S1-Build gives the list of jobs that read stored evidence only.

## 4. R1 and R2 (s1540, Pilot #1874)

- **Table `pipeline.evidence_audience_signals`:** one row per stored capture, keyed by its evidence id. It holds:
  - `audience_signal` (international, domestic, toggle, mixed or none)
  - `audience_signals` (the markers)
  - `detector_version` (`audience-signals-s1298-v1`)
  - `signal_at`
  - `audience_proof` (default `unknown`)
- **Proof guard:** the trigger `evidence_audience_proof_guard` refuses any proof value unless the writer sets `audience.proof_writer = qualified_recipe`. Only R3 does that.
- **Why a keyed table and not columns on `pipeline.evidence_artifacts`:** the rollup-scheduler reads that table back to back (runs of 10 to 153 seconds, every minute). Three rolled-back rehearsals of the column version timed out waiting for the exclusive lock, and a longer lock wait would queue every evidence write behind it. The keyed table takes no lock on the evidence table and has no foreign key. Decision 1A is met in full: the signal and the proof belong to the capture and are kept apart.
- **Lane `audience-stamp`:**
  - Runs on the existing lane dispatcher. No new cron job.
  - Uses coverage-sweep worker v1.0.87, mode `audience_stamp`.
  - Reads stored copies only: no fetch, no model, US$0.
  - Batch size is the setting `batch.audience_stamp` (300, range 1 to 1,000).
  - It stamps each new capture after the back-fill.
- **Report:** `security.audience_stamp_report_v1()` gives counts by country and signal. Captures not yet stamped, or whose stored copy could not be read, are counted as unknown.
- **Rehearsal (rolled back, 22:50 AEDT):** 29,375 stored captures of active courses (AU 20,885, NZ 5,007, CA 3,483), all `unknown_not_stamped`; the first batch returns 300.
- **Acceptance: PASS** (live 23:08 AEDT, Pilot #1874). Within 5 minutes of the deploy the lane had stamped 292 captures, 0 unreadable. The first report (174 stamped) shows toggle 69, international 46, none 31, mixed 25 and domestic 3; not yet stamped 29,198, counted as unknown; proof `unknown` for all. The full back-fill takes about 4 hours.

## 5. R3: recipes (S1-Build with S1-Data-Gaps)

**Source of truth:** a recipe is a Layer 2 source profile version (#1271). It is applied in one place only: the Firecrawl format override for the provider and lane (`firecrawl.scrape_profile_overrides`), which the worker sends with the course URL. `uni_adapters.page_view` supplies the URL form (parameter or path) where an adapter already has one.

**What a recipe holds:**
- its mode: `url_param`, `url_path` or `actions`
- a positive marker
- a domestic negative marker
- tested sample courses, both positive and negative

**Order:** feedback providers first, then the largest affected universities, ranked by the R2 counts of `domestic`, `mixed` and `toggle`.

**Activation** is a separate Platform Admin step. A passing qualification never switches a recipe on. A recipe that passes on a capture is the only writer of `audience_proof`.

## 6. R4 and R5: purposeful acquisition (needs Platform Admin approval)

Active courses with no stored course page (live, 22:55 AEDT): **6,788**.

| Country | Active courses | Stored | Missing | No page and no link | Link, not bound | Bound, not stored | Page refused |
|---|---|---|---|---|---|---|---|
| AU | 25,761 | 20,885 | 4,876 | 1,937 | 0 | 1,455 | 1,484 |
| NZ | 6,544 | 5,007 | 1,537 | 0 | 628 | 160 | 749 |
| CA | 3,858 | 3,483 | 375 | 5 | 0 | 161 | 209 |

**First costed slice for approval:** read the 1,776 pages that are already bound but have no stored copy.
- Cost: one credit each with `page_html`, so about 1,776 credits (up to 5 credits each where a stealth proxy is needed).
- That fits inside one day's `daily_budget_total` of 4,000.
- Each page is stamped by R2 as soon as it is stored.

**Next:** S1-Build lists the other reason groups by provider and template, with the central, official and regulator sources already held. Containment is lifted only for an approved scope.

**Note:** the running `find_page` task (94 found from 1,757 searched, about 20 credits per page found) is the blind fetch this step replaces.

## 7. R6: readers use the signal and the proof (S2-Build lane)

- The `fid`, `aer`, `elr` and `struct` det readers gate audience-specific fields on `audience_proof` (international or shared). The per-domain audience checks stay as a second line of defence. The signal is never a gate.
- **Proposed interface for S2-Build:** join `pipeline.evidence_audience_signals` on `evidence_id = coverage_course_pages.evidence_id`.
- S1-Build does not edit reader code. S2-Build agrees the interface before building.

## 8. Production acceptance, 5 to 6 December

| Check | Runs now? | Why |
|---|---|---|
| Consumer APIs (website v2, Zoho), refreshes, `consumer-api-guard` | Yes | All jobs are on; G3 is 75/48 with no drift (22:26 AEDT) |
| New admissions and Layer 4 flow | Yes | Admission was resumed at 21:58 |
| R1/R2 acceptance (stamp counts) | After #1874 deploys | Bounded run within 5 to 10 minutes |
| R3 recipes, R5 acquisition, R6 readers | No | Each needs a Platform Admin decision (activation, spend scope) or S2-Build's agreement |

## 9. Blockers by reason code (2 Dec 2026, 23:00 AEDT)

| Code | Count | Item |
|---|---|---|
| `HELD:PLATFORM_ADMIN_DECISION` | 1 | Containment lever (`daily_budget_total = 0`), or not |
| `HELD:BUDGET_GATE` | 1 | R5 first slice: 1,776 bound pages, about 1,776 credits |
| `HELD:ACTIVATION` | 0 | R3 recipes (none qualified yet) |
| `HELD:LANE_AGREEMENT` | 1 | R6 interface with S2-Build |
| `CANCEL_RECOMMENDED` | 1 | Stuck provider fill task (Australian National Education Institute) |
