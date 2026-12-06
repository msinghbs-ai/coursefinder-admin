# Gap closure plan v1.0: getting the GlobalED loop to actually close

COORD, 07 Dec 2026 00:05 AEDT. Based on the live database at 23:54 to 00:02, 06 Dec. Decisions: the Platform Admin's 23:55 ruling (row-level, quote-verified admission) and D67 to D74.

## 1. What the live system shows (not the design)

| # | Gap | Live evidence | Effect |
|---|---|---|---|
| G1 | The admission gate needs a person-reviewed baseline and a 100% sample | 256 university runs in 24 h, 200 refused at requalify. Reasons: MODULE_DID_NOT_QUALIFY; "No reviewed baseline receipts" (30, `svc_module_compare_submit_v1`); NO_COURSE_PAGE_PATTERN (13) | The 19 remaining universities can never pass |
| G2 | The brain has no working fix steps | 17 roadblock classes and 33 playbook steps; only 5 step kinds have an executor in `security.brain_governed_work_v1` (stored_read, requalify, observe_plan_gate, observe_dispatcher, mapping_activation_handoff). The rest are off, and 10 kinds (course_code_filter, hold_cohort_read, registration_row, year_context_read, registry_website_lookup, adapter_root_read, schedule_apply, official_source_lookup, mapping_draft and others) have no code at all | 74 gaps opened in 24 h: 10 solved, 24 exceptions, 40 queued (page_moved 20, plan_gate_failure 14, qualification_dispatch_blocked 6) |
| G3 | The workflow retries a refused run into the same wall | The same universities were refused 5 or more times at the same stage for the same reason | Wasted cycles; no escalation to a fix |
| G4 | 11 universities have no module; 14 have intakes but no fees; 2 have fees but no intakes (FI-20261206-131) | Course page pattern is unknown for 13 runs, although 27,418 site-map URLs are stored for the 19 | No mapping, no reads, no rows |
| G5 | Stale links and old fees | Old-year links: Melbourne 180, JCU 94, WSU 46, La Trobe 30, Canberra 13. Old fees still current: ECU 144, SAE 42, Excelsia 36, ACAP 21 | Wrong data shown as current |
| G6 | Screens and the Flow page show the design as if it were live | The Flow animation shows a self-fixing loop that does not exist | The Platform Admin was misled |

## 2. Design rules for every fix

1. **Row-level admission on exact evidence (D74, approved 23:55).** A value is admitted only when it appears word for word on the SHA-bound stored official 2027 international page, with an exact active official course link. The receipt keeps the quote, page hash and method `row_verified`. A failing row is held with a reason code. Expanded-title matches go to Layer 4.
2. **Brain steps do the work.** Every playbook step kind has an executor that changes something: fetch, map, draft, read, admit or relink. Observe-only steps are allowed only as a step's success test.
3. **Every step goes live in the PR that adds its executor** (Standing Mandate). There is no off-by-default switch, shadow run or next-day cutover.
4. **Bounded retries.** A run refused twice for the same reason at the same stage parks, and the brain opens a gap of the matching class. After its playbook runs out, the gap becomes an exception with the evidence attached.
5. **Spend.** Tier 1 is $0 HTTP or the stored copy first. Tier 2 paid work stays inside `budgets.paid_daily_cap_usd` (US$200 until 12 Dec, then 25). Each executor logs its estimated and actual cost.
6. **Guards unchanged:** G1 to G4, G3 consumer API frozen, no drop or delete by migration, robots and challenge pages respected, page text fenced, data_collection deny, cron at or below 140, admin record before the Pilot merge (C90).

## 3. Lane plan (three Codex lanes, parallel)

### S3-DEVC: admission and fees (owns G1, G3, G5 fees)

| Order | Item | Done when |
|---|---|---|
| D-1 | D74 live: intakes on the row fence (COORD-307) | Live head moves; Canberra's 3 rows admitted with row_verified receipts; read back |
| D-2 | D74 fees and English on the same fence; remove "No reviewed baseline receipts" as a blocker (admit by row) | 14 fees-off universities produce fee rows or reason-coded holds |
| D-3 | G3 bounded retries in the workflow: 2 identical refusals park the run and open a brain gap | No university_run refused more than twice for the same reason |
| D-4 | Executors for `fee_year_missing` and `fee_schedule_source_missing` / `fee_list_missing`: registration_row, year_context_read, schedule_preview, schedule_apply (through `svc_fee_schedule_apply`) | ECU, SAE, Excelsia and ACAP old fees replaced by 2027 fees or held with a reason |
| D-5 | Run the 19 universities: Melbourne, WSU and La Trobe first | Per-university relay: admitted, held by reason, already filled |

### S3-BUILD: brain executors and readers (owns G2, G4, G5 links)

| Order | Item | Done when |
|---|---|---|
| B-1 | Finish #2033 (s1717 map store, crawl roots) | Merged and live |
| B-2 | Executor for `page_moved`: map (`ondemand_site_map_v2` / stored maps), then course_code_filter (new), then course_relink (`course_relink_order_v1`). Steps on in the same PR | The 20 queued page_moved gaps are solved or turned into exceptions with evidence; old-year links at Melbourne, JCU, WSU, La Trobe and Canberra relinked to 2027 pages |
| B-3 | Executor for `mapping_draft` / NO_COURSE_PAGE_PATTERN: derive the course-page pattern from the 27,418 stored site-map URLs, then draft a mapping and qualify by row (D74) | All 11 universities with no module have a draft mapping and a read job |
| B-4 | D73 AI quote reader as the `reader_gap` executor (ai_plan) with pinned models; each value must quote the stored page or it is dropped | reader_gap gaps run end to end |
| B-5 | Executors for `missing_website`, `bad_crawl_root` and `challenge_page` (registry_website_lookup, adapter_root_read, official_source_lookup; a challenge is never bypassed) | NZ and university-college onboarding works with no person in the loop |

### S3-UI: honest live screens (owns G6)

| Order | Item | Done when |
|---|---|---|
| U-1 | Autonomy › Roadblocks shows each class, its steps, whether the step is on, **whether an executor exists**, and gaps queued, solved and in exception, all read live | A missing executor shows as "Not built", never as working |
| U-2 | Per-university funnel screen: pages stored, read, rows ok, admitted, held by reason, already filled; runs refused by reason | Matches the database for the 19 universities |
| U-3 | Finish #2029 (s1721) and #2015 (s1720) on these reads | Merged and live |

### COORD (this chat)

- Relabel the Flow page: each stage shows **Live**, **Partly live** or **Designed, not built**, from the database, and is updated when each executor lands.
- Verify every release against the live system. Post the git relays (C88). Report the funnel and gains every 30 minutes.

## 4. Order of value tonight

D-1 (intake rows live), then B-3 (modules for the 11), then D-2 (fees for 14), then B-2 (links), then D-3 (bounded retries). The rest follows.

7 December 2026, BUILD s1741, Pilot #2046. The page_moved playbook enables map, course_code_filter and course_relink on deploy. La Trobe and Western Sydney share the first wave. A retained, mapped, owned international course URL must prove the target edition and a unique course CRICOS. Existing maps and signed reader requests are reused. The native official-link writer publishes and validates a D57 receipt. DEVC s1737 owns the subsequent D74 row reconsideration. Unproved and domestic pages stay held.

7 December 2026, BUILD s1751, Pilot #2046. COORD-322 supersedes COORD-320 and the provisional BUILD s1741 record. The page_moved playbook enables all three registered steps at deploy. The exact stored URL, signed course CRICOS, target edition and international status precede the native writer and D57. The D74 consumer owns row rechecks. Earlier behavioural rollback passed (6c979ee9). Numbered rehearsal 47668532026 passed (2b451c4a).
