# Engine role, step 1: the field check ledger (CF-247 s1902)

Lane S1-Build-Admission, item 6. Record of the approval, the design and the live read-back.

## Approval

- Platform Admin, 11 Dec 2026 19:28 AEDT, by name, in the S1-Build-Admission chat: build the engine role in the v7.2 flow section "Engine role: check the value, ask for proof, track what is missing" (field contracts, proof, relationships, gap requests to UniFinder) as global capabilities driven by configuration, after PR 1 to PR 5.
- Platform Admin, 11 Dec 2026 20:18 AEDT, by name, in the same chat: "build a field check ledger as part of item 6: one row per course, field and year, written on every check (last checked time, evidence id, outcome New / Changed / Same / Absent on page / Held with reason / No page, value before and after, changed by engine, validator or Layer 4). The reader records 'no 2027 value on this page' per course and field so Absent on page is provable. D74 re-confirmations update last checked. New table beside the data, frozen consumer API untouched, global with no university settings. Add a report per university (checked, new, changed, same, absent, held, no page) on the Admin screen. Build first in item 6, before the view-window and year fixes."

Pilot pull request: CF-247 s1902, migration `20261215120000_cf247_s1902_field_check_ledger.sql`. Guard: `tests/uat/cf-247-s1902-field-check-ledger-contract.spec.mjs`.

## Why

Before this change nothing recorded when a course field was last looked at. A value D74 re-confirmed (`FIELD_ALREADY_FILLED`) left no trace, a page that prints no value for the year left no trace at all (the reader read nothing, so D74 had no row to judge), and a lane could not show "absent on page" from the platform's own records.

## What it is

| Part | What it does |
|---|---|
| `pipeline.field_check_ledger` | One row per course, field and reporting year: first and last checked, number of checks, evidence, outcome, held reasons, value before and after, changed by (engine, validator, Layer 4), the source record and its detail. Upserted on every check. Beside the data: no catalogue or consumer object is read into or changed. |
| Outcomes | **New**: a value admitted where the ledger held none. **Changed**: a different value admitted. **Same**: the page re-confirmed the value (D74 `FIELD_ALREADY_FILLED`, or an admitted value equal to the last one); last checked moves. **Absent on page**: the university's page prints no value for the year (the reader's own record). **Held**: with every reason. **No page**: no bound official page (`OFFICIAL_COURSE_BINDING_MISSING`). |
| Writers | Triggers on the existing records, so every current and future writer is covered: D74 row dispositions (engine), validator outcomes (`invalid` holds; anything else moves last checked), Layer 4 decisions on course items (approve and edit-and-approve write the value; reject holds), and reader results (absent on page). Several rows for one course and field in one batch roll up: admitted, then same, then held with every reason. A writer failure is kept in `pipeline.field_check_ledger_errors` and never stops the check. |
| Field names | `pipeline.field_check_fields` lines up the engine's field names with the validator's target tables and Layer 4 field codes. Global rows only. |
| The reader's record | `fields_v1` adds `year_presence`: the target year, the years the page prints (fee text and page text) and, per field, `fees_absent` / `intakes_absent`. A field is absent only when the page is read as the international view, nothing was read for the field, and the target year is printed nowhere in that field's text (intakes: and no month-only start wording, which a calendar may date). A page that prints the year but where nothing was read stays held (an engine gap), never absent. English has no year and gets no absent record from this. |
| Report | `security.field_check_report_v1(since, field)` and `public.admin_field_check_report_v1(hours, field)` (Curator and above): per university, courses, checked, new, changed, same, absent, held, no page, last checked. Window: setting `field_check.report_window_hours` (24). Screen: Layer 2/3 Build & enrich › Universities › fold "Field checks: what each university's last checks found". |
| Seed | At release the ledger is filled from the day's D74 dispositions (since midnight Melbourne): the last batch per course and field, with the number of batches as checks. |

## Not in this change

- The catalogue's own "last checked" columns are not written (the ledger is beside the data; the consumer API is frozen).
- Absent on page is recorded only for pages read after the reader release (the reader's record is new); earlier readings are not re-read for it.
- The engine-role steps that follow, each designed in the lane mailbox first: (a) the international-view check reading only the first ~3,950 characters; (b) intakes printed with no year getting their year from the university's calendar.

## Effects to expect

- The reader container is released with this change, so its build changes. The container-proof comparison (`d74.proof_source = container`) compares per build: jobs fall back to the database proof until the new build has 20 clean jobs per field again. This is the safety design of s1899, not a fault.
- Each D74 batch, validator run, Layer 4 decision and reader result does one extra upsert; rows are written in one lock order.

## Live read-back

- Pilot #2200 merged 11 Dec 2026 21:14 AEDT (admin #1924 first); deploy on merge passed; Cloudflare reader released on build 978a9f23bba1 (run 48762015358).
- Live head `20261215120000`. Triggers `field_check_d74`, `field_check_validator`, `field_check_layer4`, `field_check_reader`. md5: `field_check_apply_v1` 97090f37, `field_check_d74_tg_v1` 24dff58f, `field_check_reader_tg_v1` 28e294c0, `field_check_report_v1` ce9c40d1, `admin_field_check_report_v1` 8acf2d35. Setting `field_check.report_window_hours` 24.
- Seeded 15,260 course-field rows at 57 universities (same 8,705, held 4,962, new 1,187, no page 406). First live writes within minutes (D74 same and held); first reader results on the new build carry `year_presence`; 0 writer errors.

## Step 2: the international-view window (CF-247 s1903)

- Gap (a), put first by COORD-S1 (20:16): with no fee match the reader looked for the view marker in the first 4,000 characters only (a number in the code). Newcastle's markers sit at 3,954 to 5,599 on 75 pages; across all readings of the last 3 days, 167 pages called "not international" print the word first at 4,001 to 8,000 characters and 31 at 8,001 to 16,000.
- Change (Pilot #2201, migration `20261215130000`): the window is the mapping setting `page_view.window_chars` (configuration per university, 1,000 to 16,000, checked by `security.uni_adapter_mapping_check_v1`); a mapping without it keeps 4,000, so nothing changes at release. Not a whole-page read, and the fee pattern does not switch the check off (both outside the 18:40 approval).
- Then: the Newcastle lane sets the window through the existing mapping route and re-presents its captures.
- Guard: `cf-247-s1903-view-window-mapping-setting-contract`. Rehearsal 48762884028 passed rolled back with its self-test.
- Live read-back (11 Dec 2026 21:38 AEDT): Pilot #2201 merged 21:33; live head `20261215130000`; `security.uni_adapter_mapping_check_v1` md5 8e4cdf76 (6,000 accepted, 500 refused); edge reader deployed. The Cloudflare reader release for build 8932310b5ecc stopped twice with wrangler's "Container application settings were not fully applied" (runs 48764953605, 48765199260); readings flow on that build and nothing reads differently until a mapping sets the window, but a clean container release is needed before any university sets `page_view.window_chars`.
- Ledger at 21:38: 128 course fields checked since release (same 89, held 22, no page 8, absent on page 4, the first from the reader's own record: "prints 2022, 2026 only"); 0 writer errors.

## Step 3: field contracts, relationships and gap requests (CF-247 s1904)

- Section text: project doc `claude/engine-role-2026-12-11.md` (Platform Admin 19:25 to 19:28; COORD-S1 22:14). Design posted in the lane mailbox at 22:22.
- Measured first (live, 2027): no fee without amount or currency, no intake date outside its year, no English score outside a known scale. 6 of the 10 tests in `ref.english_tests` have no score scale, so 12,486 English rows cannot be checked against a scale; that is reference data for a person to fill, not code.
- Change (Pilot #2202, migration `20261215140000`):

| Part | What it does |
|---|---|
| `pipeline.field_contracts` | Rows of generic rules (number_range, ref_member, year_equals, date_in_year, scale_range, required, course_bound) per field and part; global only. `security.field_contract_check_v1` returns every breach as `CONTRACT_<RULE>_<PART>`. |
| `ref.fee_periods` | The allowed fee periods, filled from the periods the catalogue already holds. |
| Where it runs | Every value the ledger records as new, changed or same. Step 1 flags and asks; it does not refuse a write. Refusing inside D74 changes the D74 functions (build key) and is a separate proposal. |
| `pipeline.field_gap_requests` | One request per course, field and year while held, no page or a broken contract; closed by a later new, changed, same or absent on page. `pipeline.field_gap_asks` says what to bring. `security.field_gap_requests_v1(provider)` lists them for the university's UniFinder lane. |
| Report | Layer 2/3 › Universities › Field checks adds Open requests and Contract breaches per university. |

- Seed: 5,514 open requests at 54 universities (401 no page). Rehearsal 48773025862 passed rolled back with its self-test. Guard: `cf-247-s1904-field-contracts-gap-requests-contract`.
- Live read-back (11 Dec 2026 22:40 AEDT): Pilot #2202 merged 22:37, deploy on merge passed; live head `20261215140000`; md5 `field_contract_check_v1` b1390ac6, `field_gap_followup_tg_v1` 21439488, `field_gap_requests_v1` 6ecd98b7, `field_check_report_v1` 7d7b91d1; 13 contract rows; English default test IELTS (setting). 5,515 open gap requests (official link or page 2,117; full English block 1,633; international view 462; fee line 366; CRICOS identity 349; fresh capture 234); 0 contract breaches; 0 writer errors.
- `ref.fee_periods` took 8 periods from the catalogue, including two long codes ("current indicative annual international tuition", "registered_total_course") that look like source wording; a person should review the list (reference data, no code).

## No-chat flow: the course page cycle (CF-247 s1905)

- Approvals by name: Platform Admin 11 Dec 2026 22:56 (re-point, UniScout, capture every linked page with no Firecrawl capture in 7 days, read and judge with no chat step) and 23:06 (items 1 to 3 of COORD-S1's 23:07 brief; this is item 3). Platform Admin 22:37: nothing may depend on a chat overnight.
- Measured 23:02: 23,064 linked active international courses at 1,198 providers; 14,367 with a proven binding; 3,930 with a Firecrawl capture of their link in the last 7 days.
- Change (Pilot #2203, migration `20261215150000`): `security.course_page_cycle_tick_v1` on the existing rollup scheduler (target `course-page-cycle`, every 3 minutes, group B), one state row per linked course. Each tick: re-point unproven links (`course_page_refind_v1`; else site-map candidates carrying the course's code captured fresh and their page text read); start UniScout for one university without a proven view; capture proven links with no Firecrawl capture inside `workflow.university.cadence_days` through the declared view, under `fetch.daily_firecrawl_credits_max`; submit stored captures to `fields_v1` so D74 judges them and the ledger records the outcome. Limits are existing settings; new `course_cycle.enabled` and `course_cycle.refind_after_capture_minutes`.
- Throughput: at `fetch.batch_per_tick` 10 every 3 minutes, up to 4,800 captures a day, stopped by the 8,000-credit daily gate; the 19,000 links without a recent capture take about 4 days at that pace (raise `fetch.batch_per_tick` to go faster, a setting).
- The scheduler's one serial lane was busy 521 of 600 seconds at 23:08, so the cycle sits in group B; the second lane is item 2 (s1906).
- s1905 live (11 Dec 2026 23:22 AEDT): Pilot #2203 merged; live head `20261215150000`; `course_page_cycle_tick_v1` md5 55364708; target `course-page-cycle` live in group B; 23,064 state rows, 1,849 matched to a Firecrawl capture of their link this week. It had not run yet at 23:22: the one scheduler lane is full (item 2, s1907).

## Bulk admission route (CF-247 s1906, item 1 of COORD-S1's 23:07 brief)

- Approval by name: Platform Admin 11 Dec 2026 23:06 and 23:07, with the container direction (23:07: "uniscout, unifinder, gold1 and 2 prepare in container and make it ready for bulk import").
- Measured: the containers already emit GOLD2-proven rows (`pipeline.d74_proved_candidates`, 9,557 in 24 h: fees 4,578, English 4,979). The serial writers are the slow part (fees and English 60 s a run, intakes 41 s, proof 29 s, one lane busy 521 of 600 s).
- Change (Pilot #2204, migration `20261215160000`): `security.bulk_admit_v1` checks rows set-based (proof checks as rows in `pipeline.bulk_admit_proof_rules`, field contract, binding to the course's bound official page, active and international, no lock, one value a course) and saves new values only through the existing writers (`native_fee_admit_v1`, `elr_det_record_v1`); same is recorded; a different value is held for the D74 path. Receipts in `pipeline.bulk_admission_receipts`; outcomes in the field check ledger. Rollup target `bulk-admit` (group B, every minute) feeds it from container candidates of jobs whose container proof D74 uses.
- Rehearsal probe on the latest 300 candidates: 20 admitted, 94 same, 4 different (held for D74), 6 duplicates, the rest held with reasons (79 not on the course's bound page, 51 international view, 45 English band checks).
- Phase b, the edge route with its own key, follows.

## Second scheduler lane (CF-247 s1907, item 2 of COORD-S1's 23:07 brief)

- Approval by name: Platform Admin 11 Dec 2026 23:06 and 23:07 (items 1 to 3; item 2 is parallel proof and judgement).
- Why: at 23:08 the one rollup lane was busy 521 of 600 seconds; the course page cycle had not run 4 minutes after release.
- Change (Pilot #2205, migration `20261215170000`): `security.rollup_tick_group_v1(group)`, the live tick copied (md5-checked) with its own lock and a group filter; `security.rollup_tick_v1` keeps group A; cron `rollup-scheduler-b` every minute (active cron jobs 21 to 22), switch `rollup.lane_b_on`. Lane B runs `course-page-cycle`, `bulk-admit`, `d74-verified-intakes` and `gap-controller`; lane A keeps the proof chunks and the fee, English and link writers. A target moves lanes by its `rollup_group` row.
- Live read-back of s1906 and s1907 (11 Dec 2026 23:38 AEDT): Pilot #2204 and #2205 merged; live head `20261215170000`; md5 `bulk_admit_v1` e5d93566, `bulk_admit_tick_v1` 97d59bcb, `rollup_tick_v1` fa1fbdb6, `rollup_tick_group_v1` 3bc794a3; cron `rollup-scheduler-b` runs every minute; lane B runs course-page-cycle, bulk-admit, d74-verified-intakes and gap-controller. Lane A busy 345 of 600 seconds (was 521). No new container candidate since the bulk watermark yet.

## Fixes found on the first live ticks (CF-247 s1908)

- The course page cycle's first tick spent all 45 seconds on 100 re-points (`fetch.batch_per_tick` is 100) and requested 1 capture. Re-pointing now stops at `course_cycle.repoint_share_percent` (50) of the tick.
- `security.field_contract_check_v1` raised "malformed array literal" when a course was not bound (4 errors in `pipeline.field_check_ledger_errors`), so that write's gap requests were lost; the breach is now appended as text and self-tested.
- Pilot #2206, migration `20261215180000`; rehearsal 48784690083 and the gate dry run passed.
- s1908 live 23:50 (head `20261215180000`; cycle md5 54b58241, contract check f163a0c0; no ledger writer error since). The next tick still requested no capture: the "captured this week?" lookup took about 6 seconds a link (it read the whole evidence table). CF-247 s1909 (Pilot #2207, migration `20261215190000`): two index scans; 200 links in 0.32 s in the rehearsal.
- s1909 live 00:00 12 Dec (head `20261215190000`, lookup md5 5be9d6d3): the cycle now captures (10 and 16 a tick; 28 crawls done, 12 stored) but read 0, because synchronous captures used the rest of each tick. CF-247 s1910 (Pilot #2208, migration `20261215200000`): captures stop at `course_cycle.capture_share_percent` (35) after the re-point share, so the read step always runs.
- s1910 live 00:15 12 Dec (tick md5 04cd3118): captures leave the read step its time. CF-247 s1911 (Pilot #2209, migration `20261215210000`), answer to COORD-S1 23:32 (Sydney QUOTE_NOT_ON_PAGE): D74's own proof checks each quote against the page text reading of the stored page. The refused rows had either no page text reading (read with fields_v1 only; the three Sydney evidence ids) or a reading from 5 to 7 Dec cut at 100,000 characters. The cycle now asks for page text first, and `security.page_text_ensure_v1` reads once more a reading marked truncated and shorter than `page_text.max_chars`. The existing quote re-check then judges the rows again. The container's own proof stays unused for reader build 8932310b5ecc until its proof equivalence is clean (unchanged safety gate).
- s1911 live 00:36 12 Dec (page_text_ensure_v1 e4d666eb, tick 1422c7c5); page text asked once for the 463 pages refused QUOTE_NOT_ON_PAGE in the previous 24 hours (18 universities) through the existing route. CF-247 s1912 (Pilot #2210, migration `20261215220000`), answer to COORD-S1 00:15: the cycle stops capturing a (university, host) pair whose last `course_cycle.view_fail_streak` (10) cycle captures inside `course_cycle.view_fail_window_hours` (6) all failed, records those courses held VIEW_FAILS_ON_HOST in the field check ledger, and records courses with no buildable view held NO_BUILDABLE_VIEW; both open gap requests with their asks. A value outcome checked inside the cadence is kept.
- s1912 live 00:49 12 Dec (tick 72e730d5). CF-247 s1913 (Pilot #2211, migration `20261215230000`): the first quote re-checks after s1911 reused stored proofs made before the page text existed (fresh for 720 minutes, key blind to page text), so they came back QUOTE_NOT_ON_PAGE although the quote is printed. The proof claim and ready check now treat a proof as stale when an OK page text reading on the same bytes is newer. Proof keys unchanged (no re-proof wave).
- s1913 live 01:06 12 Dec (claim bc7abc4b, ready e643b42a; proof keys unchanged). CF-247 s1914 (Pilot #2212, migration `20261216000000`), lesson L1 (COORD-S1 00:38 and 01:05): the cycle captures views that are the plain page (type none / not_found) and cookie views; a course with no buildable view no longer takes the 7-day slot and waits only for a mapping change (610 parked rows given back); the mapping check refuses a page_view the capture route cannot build; cookie names may contain '-'; a critical platform alert is raised after `course_cycle.stall_ticks` (5) ticks with no capture and no read while courses are due.
- s1914 live 01:29 12 Dec (tick c009edab; 1,070 parked rows given back). CF-247 s1915 (Pilot #2213, migration `20261216010000`), item 2: the proof runner no longer proves a single claim per run whenever any open claim was cut off before (31 of 36 runs in an hour); one cut-off claim goes first, then claims never cut off fill the run. Rehearsed: 8 claims, 160 pages in 28 s (was 1 claim). Proof keys unchanged.
- s1915 live 01:45 12 Dec (proof runner fills its run). CF-247 s1916 (Pilot #2214, migration `20261216020000`, edge function `ondemand-crawl`): the capture worker accepts hyphenated cookie names (the first cookie captures after s1914 failed COOKIE_INVALID in the worker), and the course page cycle tries a failed, refused or host-held capture again after `course_cycle.retry_failed_hours` (6) instead of the 7-day cadence.
- s1916 live 02:00 12 Dec (tick 66bec950, edge function ondemand-crawl). CF-247 s1917 (Pilot #2215, migration `20261216030000`): defect in s1914 found live: the no-view wait filter was NULL for courses with no capture outcome yet, so the capture step selected nothing from 01:51 (16,832 due). The filter is now NULL-safe, and the stall alarm watches captures on their own while courses are due and the credit gate is open.
- s1917 live 02:15 12 Dec (tick bcef1d8d; captures resumed). CF-247 s1918 (Pilot #2216, migration `20261216040000`), defect in s1905 (COORD-S1 02:25): the cycle's UniScout runs were never attached to a template, so 46 sat in 'planned' and none moved. Each run is now attached to the active university.standard template (UniScout first); the 46 are attached at release; up to `course_cycle.uniscout_starts_per_tick` (5) starts a tick, none while `course_cycle.uniscout_max_open_runs` (60) template runs are open.
- s1918 live 02:57 12 Dec (tick ab1b9be3; 0 unattached runs; 53 university.standard runs planned and dispatchable). CF-247 s1919 (Pilot #2217, migration `20261216050000`): every course at a university with a proven view is captured; the cycle's due count and stall alarm now count only what the capture step can take, so the 8,706 courses held by the UniScout gate do not raise a false stall.
- s1919 live 03:13 12 Dec (tick 95392131). UniScout finding (for COORD-S1, not built): the 1,150 universities behind the UniScout gate have no mapping with a declared view, so their UniScout runs end NO_DECLARED_VIEW; options (A) bootstrap a plain-page view as a draft, (B) start UniScout only where a view is declared and ask UniFinder for a mapping, (C) as now. CF-247 s1920 (Pilot #2218, migration `20261216060000`): defect in s1918: the cycle attaches the template only to a run that is still open, so a run the start closed is kept and its university is not picked every tick.
- s1920 live 03:38 12 Dec (tick 996da608). CF-247 s1921 (Pilot #2219, migration `20261216070000`), COORD-S1 03:30: UniScout probes a candidate international view for a university with no declared view (`uniscout.view_candidates`, default the plain course page), passes it only when every probe page prints `uniscout.default_marker`, the expected sections and the course's own CRICOS or course code, and drafts the proven view into a mapping (draft only; qualification and activation stay separate gates).
