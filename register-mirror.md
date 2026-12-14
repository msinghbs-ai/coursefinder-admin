# P0 incident register: scheduler recovery and OD3 delivery (single record)

**Owner of this register:** COORD-S1 (independent monitoring, coordination and acceptance). **Engineering owner:** S1-Build (sole integration owner). **Reports to:** the Platform Admin and SS-Programme-Control, through GitHub Admin.
**Opened:** 13 Dec 2026 11:35 AEDT.
**Assignments:**
- Platform Admin via SS-Programme-Control, 12:21: P0 operational recovery, scheduler monitoring and OD3 delivery across all 53 providers.
- Consolidated direction, 13:48: [handover](https://github.com/msinghbs-ai/coursefinder-admin/blob/e0181a9bac17fb0383ab5e1604e6b99b1f559313/docs/platform/nz-enrichment-brief/2026-12-13-au-od3-coordination-handover.md).
- **PC-OD3-20261213-02** (Programme Control 16:24, corrects -01): [seven-field plan](2026-12-13/SEVEN-FIELD-ENGINE-PLAN.md) · [dashboard SQL](2026-12-13/SEVEN-FIELD-DASHBOARD.sql) · [snapshot](2026-12-13/SEVEN-FIELD-SNAPSHOT.csv).
- **PC-OD3-20261213-01** (Platform Admin direction 16:07 through SS-Programme-Control): [brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/456d732694335034bd5f89eab76348244e6c4f9f/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/OD3-DELIVERY-BRIEF.md) · [dispatch](mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [queries](2026-12-13/OD3-CANDIDATES-AND-C23.sql).

**Status: OPEN.** It does not close on green scheduler ticks alone (see Acceptance).

Last updated: **13 Dec 20:05 AEDT** (read live, read-only; hourly checkpoint).

## Fixed facts

**The pause**
- `university-evidence-steps` was paused by the Platform Admin at **12:12:39** (Settings › Engine control, audit event 226440).
- It stays paused. Its return needs a separate safe-resumption recommendation backed by bounded test results.
- Staged activation authority, caps and safeguards stay as they are. No new cron or monitoring infrastructure.

**Scope:** all 53 catalogue providers (45 universities and 8 university colleges), each by its own provider ID. They are not merged by parent brand.

**OD3 means** an active official course link, an active international 2027 fee with an amount, and an active dated 2027 intake, for courses open to international students. Each field is measured on its own.
- Swinburne 063365E has all three but is flagged closed to international students, so it is excluded.
- Catalogue admission is not consumer publication. Projection, Website v3 and Zoho v3 results are kept separate.

**Acceptance window:** excludes the lane A run that started at 12:12:00, before the pause.

## Engineering scope

| Scope | Owner | State at 16:15 |
|---|---|---|
| Pilot #2165, indexed course lookup (G3 speed-only) | S1-Build | **Live 14:05:35**; Deployed UAT passed; `website_v2_course` 1,254 → 67 ms |
| Pilot #2239, **Engine-C23-Recovery** (s1941) | S1-Build | **Live 14:23:19**; C23 in lane B every 2 min; durability and overlap shown live (S1-Build 14:34); first-pass backlog cleared by 16:00 |
| Pilot #2240, **Engine-AdmitWhatIsMissing** (s1943, approved by name in S1-Build's chat 16:06; includes Engine-C23-Accuracy) | S1-Build | **Live 17:04** (merged `7efce480`; Deploy on merge and Deployed UAT passed). Live head `20261216233000`; D74 build key `3ebbad94` unchanged (S1-Build read-back 17:11). New settings registered by the migration: `admit.unchanged_skip_hours` 72, `admit.job_default_seconds` 20, `d74.c23_recheck_minutes` 60, `data_delivery.unit_default_seconds` 10 (not a person's change). **C23 re-evaluation done (verified 17:18):** of 293 failed, 253 passed (links), 26 superseded with proven lineage, 14 still failed; now 725 passed, 26 superseded, 14 failed of 765. **Already-filled share since release: 66% (869 of 1,317 judged rows, 17:05 to 17:27)**; the 17% at 17:11 was an early unrepresentative sample (corrected by S1-Build 17:25 and confirmed). Cause: `d74.rejudge_unchanged_after_hours` is 3, so unchanged filled rows are re-judged every 3 hours (382 of 383 fee rows since release had been judged filled within 72 h); the row-level re-judge sits inside D74's own functions, which s1943 does not change (decision 7). Intake ticks now judge 5 to 7 jobs each. **Admissions since release: 0** (held: intakes `INTERNATIONAL_VIEW_UNPROVED` 73, fees `TARGET_YEAR_UNPROVED` 17, English binding 11). `data-delivery`: **1 success in 14 ticks since release** (17:14, 48 s); deferred otherwise by the scheduler's estimate; the last complete snapshot (16:55) is kept until all parts are fresh. Release checks not yet shown (S1-Build 17:25): a valid positive case through both consumers (none exists in live data: only 4 courses missing an intake have a container intake fact on their own bound single-code page, all held: La Trobe 3 `INTERNATIONAL_VIEW_UNPROVED`, Flinders 107691A binding missing), and named rehearsals of the guards inside the unchanged D74 writer |
| Post-P0: Engine-FirecrawlRequestControl (approved 12:16) | S1-Build | Held until after P0 |

## Workstreams (reconciled 16:12)

| | Workstream | Owner | Status 16:12 | Blocker | Next action |
|---|---|---|---|---|---|
| A | Main scheduler (lane A) | S1-Build; COORD-S1 monitors | **Streak 17 (15:41 to 16:06).** Last 15 runs: 0 failed, average **93.4 s**, p95 **101.9 s**. Since the pause: 17 timeouts (12 C23 before 14:23; `d74-verified-fees-english` 13:41, 14:42; `data-delivery` 14:15, 15:00, 15:39). Longest streak 23 (15:02 to 15:37) | Ticks fill `rollup.tick_budget_seconds` 100; two targets overrun after starting, which the s1941 guard cannot stop | Bounding inside `Engine-AdmitWhatIsMissing` (after approval); protected settings only if still needed (decision 4) |
| B | C23 (platform-wide) | S1-Build | **First-pass backlog cleared** (0 never checked at 16:09). 763 committed: 469 passed, 294 failed. Of the failures: 253 link batches refresh-only (read-back passed); 41 fee and intake batches read-back failed on rows no longer active (inactive alone does not prove a replacement); **241 inside the 48 h retry window, 53 outside it** (a normal retry would miss them) | Accurate verification needs Engine-C23-Accuracy (inside `Engine-AdmitWhatIsMissing`) | Backlog clearance is reported separately from accurate verification |
| C | Moved pages | Platform Admin (decision 3) | 513 queued; batch size 0 | Staged after calendar and mapping steps | Decision 3 |
| D | Missing calendars | Platform Admin (decision 1) | 44 queued; batch size 0 | Awaiting decision 1 | Decision 1 |
| E | Incomplete mappings | Platform Admin (decision 2) | 64 queued; batch size 0 | Staged after decision 1 | Decision 2 |
| F | OD3 delivery, 53 providers | S1-Build (existing routes); COORD-S1 measures | 4,855 complete; no new course complete since 13:18. **The first 37 are not admissible** (S1-Build 16:10): each reading is of a page bound to a sibling or another course (Flinders award pages with three CRICOS codes; RMIT Honours; UNE non-award; Sydney 7 other-course pages and 5 unbound). **COORD-S1 16:25:** of the 161 candidate fields, 10 are on the course's own single-code page (all already held with a real reason), 23 sibling-shared, 11 other-course, 117 not determinable | Course binding: each course's own page | Sydney 12: refind previews (S1-Build); worklist counts only own-page readings from now; Curtin 4 and Monash 1 `NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING` to examine |
| G | Consumer verification | S1-Build | Projection shows all three for 4,820 of 4,855 complete (16:03); 35 gaps (tuition 4, link 8, dated intake 31, as at 13:50); Website v3 and Zoho v3 **HTTP not verified** | Six tuition cases need D42 (decision 5) and UQ College holds (decision 6) | S1-Build verifies Website v3 and Zoho v3 by HTTP for newly completed courses |
| H | Spend | COORD-S1 reports | Firecrawl 7,598 credits today (16:03); last hour 277 captures, 219 credits; AI US$0.00; container spend not measured (no source) | | |

## Lane A runs since the pause (summary)

| Window | Runs | Failed | Cause |
|---|---:|---:|---|
| 12:14 to 14:23 | 76 | 14 | 12 C23 (before it moved to lane B), `d74-verified-fees-english` 13:41, `data-delivery` 14:15 |
| 14:23 to 15:00 | 22 | 1 | `d74-verified-fees-english` 14:42 |
| 15:00 to 16:00 | 37 | 2 | `data-delivery` 15:00 and 15:39 |
| 16:00 to 16:12 | 6 | 0 | |

Oldest deferred work at 16:12: `course-field-readiness` (due 15:45), `course-completeness-build` (15:52), `d74-descriptions` (15:52), `layer2-onboarding-snapshot` (15:53).
**Stalled proof claims over 20 minutes: 36 at 17:27** (interrupted by the 16:49 timeout; draining one a run by design, S1-Build 17:25), after 0 at 17:03 (60 at 15:32, 53 at 15:45, 34 at 16:03); oldest claimed 14:56, all just before the 15:00 `data-delivery` failure. Interrupted-claim recovery is inside `Engine-AdmitWhatIsMissing`.

## Hourly control table, 53 providers (12,065 eligible courses)

Baseline 12:27 (where not measured then, the first measurement is named). Previous 10:01. **Current 11:01 (14 Dec)**, from the Coverage & completeness screen (no SQL), refreshed 11:07:57 AEDT at the second attempt (the first ended "Refresh incomplete"; the scope reset to all countries and was set back to Australia), Australia, all 53 providers, International courses, 2027, Priority fields. Closed hour 10:00 to 11:00 from the hourly export, kept separate. Checks, queue items and courses are reported separately. Opening export: [`2026-12-13/AU-OVERNIGHT-OPEN.csv`](2026-12-13/AU-OVERNIGHT-OPEN.csv); closing export: [`2026-12-14/AU-OVERNIGHT-CLOSE.csv`](2026-12-14/AU-OVERNIGHT-CLOSE.csv). Returns for each check are in the COORD-S1 outbox.

| Metric | Baseline | Previous (10:01) | Current (11:01) | Change | Remaining | Owner |
|---|---:|---:|---:|---:|---:|---|
| Official links | 9,094 (13:05) | 9,094 | 75.4% (as 10:01) | 0 | 2,971 | UniFinder |
| International 2027 tuition | 6,207 (13:05) | 6,230 | 51.6% (as 10:01) | 0 | 5,835 | UniFinder |
| Dated 2027 intakes | 6,411 (13:05) | 6,412 | 53.1% (as 10:01) | 0 | 5,653 | UniFinder; S1-Build |
| **All three (courses)** | 4,853 | 4,873 | **4,873** | 0 | 7,192 | |
| One short (courses) | 2,777 | 2,761 | 2,761 | 0 | | |
| Decreases | | 0 | **0** | | | |
| **Closed hour 10:00 to 11:00 (checks)** | | 09:00 hour: 143 checks, 0 admissions | **126 checks, 0 receipts, 0 admissions.** Intakes 103, fees 23, links 0, English 0. Already filled 64, calendar 30, conflict 23 (proved but held 23), evidence 9. Most checks: Murdoch 40, SAE 30, Sunshine Coast 25, Wollongong 15, UniSQ 12 | | | |
| Lost entry countries (PC-AER-20261214-01) | | 87 (66 replacement waiting, 21 none) | **87, prior approval checked for all 87 (row drawers, 10:12 to 11:06):** **60 never approved** (kept out of the loss total); **27 had an approved Layer 4 item**: CDU 14, Curtin 8, Federation 2, UQ Australia 1, and two deliberate controls (Sydney Australia, RMIT Germany). So **25 loss candidates**; whether each row was ever active is unknown (F2). See the outbox entry of 11:16 | | | S1-Build; Platform Admin; UniFinder |
| Live wrong values (CDU, confirmed 11:12) | | — | **3 active:** Greece "GPA of 1" (page 13 out of 20); Sweden "GPA of 1" (page 11.5 out of 20); USA "980" (one of five alternatives) | | | Curator or Platform Admin |
| F-OPS.07 | | one productive cycle | **one** (02:00 hour); eight closed hours since with no admissions | | | COORD-S1 |

**Overnight AU admission, 13 to 14 Dec: one claim table for all lanes (PC-OD3-20261213-11).** Common worklist: Programme Control's [`2026-12-13/AU-OVERNIGHT-WORKLIST.csv`](2026-12-13/AU-OVERNIGHT-WORKLIST.csv) (53 providers, from the 22:01:52 opening). Ordered by courses one short on that single field. Each lane claims in its own outbox before starting; COORD-S1 keeps this table current at each check. Updated 23:05.

| # | Provider, field | One short | Owner | State | First failing stage | Reopen trigger |
|---|---|---:|---|---|---|---|
| 1 | UNSW Sydney, tuition | 442 | S1-UniFinder-Recovery | **Held for 2027 (22:11); 2026 already filled for 298 courses; fee pattern repaired and qualified as fees v23 (22:39, not switched on)** | Source: pages print only "2026 Indicative first year full fee"; no 2027 fee list | A stored UNSW page with a 2027 amount (tie the module to the international block, 2026 page as negative) |
| 2 | Edith Cowan, tuition | 149 | S1-UniFinder-Recovery | **Held for 2027 (22:12); 2026 already filled for 144 courses** | Source (year): amounts carry no year; ECU's own calculator says 2026 | A stored ECU page or list stating 2027 |
| 3 | Bond, tuition | 131 | S1-UniFinder-Recovery | **Held 22:15** | Read (audience): rendered fee tabs print two blocks with no domestic or international label; only 2 stored copies show 2027 | Three probe captures of `/program/{slug}/fees` selecting International and 2027 (paid capture allowed under D51/D52, COORD-S1 22:30), then one captured set and a `semester` fee module |
| 4 | Melbourne, start date | 241 | S1-UniFinder-Recovery | **Held 22:19** | Bind: 146 one-short courses are bound to a 2026 handbook page; read: 50 stored How to apply tabs print the month with only an application due date (never an intake year) | Governed re-find of the 2026-handbook bindings to 2027 pages (COORD-S1 22:30); tabs printing the intake with its year |
| 5 | Flinders, start date | 154 | S1-UniFinder-Recovery | **Held** | Shared pages (30, S1-Build); no year label or no start section (the rest) | Shared-page correction; pages printing the 2027 start |
| 6 | UWA, start date | 130 | S1-UniFinder-Recovery | **Held** | Source: Handbook 2027 prints no intake period for 112; one course provable (0101919) | A 2027 page printing the intake period |
| 7 | RMIT, start date | 122 | S1-UniFinder-Recovery | **Held 22:25** | Source: "Next intake:" blank (66) or a month without a year (51; the fee year is not an intake year); 4 say no upcoming intakes | A stored page printing the next intake with its year |
| 8 | Torrens, tuition | 111 | S1-UniFinder-Recovery (offered 22:45) | Next | | |
| 9 | Central Queensland, tuition | 71 | S1-UniFinder-Recovery (offered 22:45) | Next | | |
| 10 | Alphacrucis College, tuition | 70 | S1-UniFinder-Recovery (offered 22:45) | Next | | |
| 11 | La Trobe, start date | 53 | Unclaimed | Next | | |
| 12 | UTS, start date; Griffith, start date; Sydney, tuition | 52 each | Unclaimed | Next | | |
| 13 | ANU, tuition | 43 | Unclaimed | Next | | |
| 14 | Canberra, tuition | 38 | Unclaimed | Next | | |
| | James Cook, start date | 69 | Held (calendar layout, capability gap) | Not worked overnight | | Reader for month-heading layout |

**Platform Admin 22:19: where 2027 tuition is missing, fill the 2026 tuition** (labelled 2026, never as 2027; superseded when 2027 is published; not counted in the 2027 priority fields). Rows 1 and 2 reopen for this: UNSW (314 stored pages print a "2026 Indicative first year full fee" with an amount) and Edith Cowan (amounts with no printed year; the year must be proven from ECU's own stored document before admission).

**Pattern so far (22:20):** both tuition blocks worked tonight stop at the source, because the university's own pages still print 2026 fees. Before working a tuition block, check first whether any stored page or fee list for that provider prints a 2027 amount; if none does, record it held with that trigger and move to the next block. Start-date blocks (rows 4 to 7, 11, 12) depend on approved 2027 calendars and may yield more tonight.

**Correction (21:05):** at 20:58 I recorded the UQ 079383E change as having no receipt. That was wrong. Bulk-admit receipt 5272 (`bulk:94262371…`, outcome admitted, 20:43:01) admitted the existing fee row and set its verification time. The trace request to S1-Build is withdrawn. Open point for S1-Build only: the row's `updated_at` stayed at 11 Dec although its admission state changed.

**SAE University College 105478M (exception, not OD3):** six 2027 international fee rows since 11 Dec, alternating A$29,640 and A$27,960; the 20:51 receipt made A$27,960 active again. Two values from the same provider for the same course and year. Owner: UniFinder (which page and basis governs, unclaimed); S1-Build to say why the writer keeps superseding.

**One-gap cohorts, corrected 16:40 (PC-OD3-20261213-02).** `2026-12-13/OD3-ONE-FIELD-COHORTS.sql` now puts a reading in bucket 1 only when its page prints exactly one CRICOS code equal to the course's own and no ledger outcome exists yet; a reading from any other page is bucket 7 (binding). Earlier bucket 1 figures (118 at 13:05 and 15:56) were page overlaps and are withdrawn.

| Bucket (16:40) | Fee | Intake | Link | Total |
|---|---:|---:|---:|---:|
| 1 Ready: own page, value read, no outcome yet | 0 | 0 | 0 | **0** |
| 2 Read, needs verification (held for a value check) | 57 | 41 | 0 | 98 |
| 3 Fee list or approved 2027 calendar available, or calendar required | 268 | 1,097 | 0 | 1,365 |
| 4 Configuration | 739 | 58 | 5 | 802 |
| 5 Acquisition or capture vet | 232 | 27 | 0 | 259 |
| 6 Evidenced absence | 248 | 2 | 0 | 250 |
| 7 Binding: value read from a page not proven to be the course's own, no outcome | 1 | 0 | 0 | 1 |
| **Total** | **1,545** | **1,225** | **5** | **2,775** |

**Overlap signals reconciled (Programme Control 16:24 and COORD-S1 16:25, two methods, kept separate):**
- Programme Control, by D74 disposition: of 161 raw overlaps, 83 have matching dispositions (a disposition can be a rejection), 2 are code-only leads for review, 66 point to another course, 10 have unresolved identity. The former 37: 32 wrong course, 5 unbound, **0 ready**.
- COORD-S1, by the CRICOS index of the same page: 10 own single-code (all already held), 23 sibling-shared, 11 other course, 117 not determinable.
- Neither is an admission queue. Never submit an overlap.

**Intake proofs (verified 16:31, rolling 24 h, build `8932310b5ecc`, `d74-proof-v2`):** `pipeline.d74_proved_rows` holds 13,356 intake facts, all portable and populated, 12,049 with a 2027 label and a date, on 5,258 pages from 288 jobs. `pipeline.d74_proved_candidates` holds fees (3,865) and English (3,110) only, by design. So S1-Build's design item 3 ("the container emits no intakes") was read from the wrong store; Programme Control's correction stands. **Yield calibration:** of the 5,654 courses missing a dated 2027 intake, **12** (8 of them one field short) have a dated 2027 intake proof on a page that prints only their own CRICOS code (a lower bound: the index covers only pages with a stored page-text reading). Proof volume is not admissions.

**Seven-field dashboard (Programme Control 16:16, separate scope):** 45 universities, all active courses: 11,794 courses, 2,708 with all seven fields. Not comparable with the 53-provider three-field OD3 counts above; never summed.

## PC-OD3-20261213-03: independent verification (COORD-S1, 18:29 to 18:36)

Read-only. Statements from [PROOF-ADMISSION-TRACE.sql](2026-12-13/PROOF-ADMISSION-TRACE.sql) re-run by COORD-S1; no write, setting or gate change.

| Check | Programme Control figure | COORD-S1 result | Agrees |
|---|---|---|---|
| Frozen cohort (statement 1 against `S1-BUILD-COHORT-1800.csv`, md5 cfd6ab28) | 53 of 53 provider digests match at 18:13 | **53 of 53 match at 18:35**; 12,065 courses, 4,867 complete. No course gained or lost a flag since 18:00:35 | Yes |
| Macquarie bulk vs D74 (statement 6) | 11 courses; proof 17:47:13, bulk held 17:47:18, D74 batch 17:53:55; median 399 s; ranked 0, bulk-bound 0, D74 link 11 | Same, every figure | Yes |
| Native-key conflicts since release (statement 12) | 57 attempts, 11 courses | 57 attempts, 11 courses | Yes |
| Same, seven days, still-missing fees (statement 18) | 1,250 attempts, 22 keys | 1,250 attempts, 22 keys (1,489 attempts on 84 courses before excluding filled ones) | Yes |
| Skipped-candidate retry loop (statement 14) | First 400: 1,830 to 1,893 checks each; rest 4,294 at one check | First 400: **1,836 to 1,899** checks; rest 4,294 at one check. **None of the 4,694 targets a missing OD3 field** | Yes (counts have moved on) |
| Repeats of already-filled rows (statement 13) | 871 aged 3 to 24 h at 18:15 | **899** aged 3 to 24 h at 18:29 (896 same course, hash and quote); 635 within 3 h; 1,022 with none in 24 h; 2,556 in all | Yes (window longer) |

**What the retry loop is spending effort on (new detail).** Of the 4,694 skipped candidates, 4,496 are English and 198 are fees. All 198 fee candidates' courses already hold an active 2027 international fee; 4,484 of the 4,496 English candidates' courses already hold an active English row. The 400 heavily retried rows are 394 English and 6 fees. So the loop is repeat load on filled fields. **The 141 fee candidates that now pass their source test are not a recovery: their courses already have a fee.** Counted as 0.

**The 11 conflicts, by action (statement 12 at 18:33):**

| Action | Courses | Would complete the course if filled |
|---|---|---|
| Same evidence and terms: check identity first | La Trobe 017544F, 024379M, 029305M, 110240B | No (each also lacks link or intake) |
| Evidence changed, same terms | James Cook 081132F; Murdoch 089239G | James Cook no; Murdoch yes |
| Held total vs proposed annual: keep held | Curtin 014167F, 018030B, 074652G, 107665C; UniSQ 067687K; ANU 118565E | Yes, all six, but only by a period decision; equal numbers do not prove equal periods |

Correction to the dispatch's list: the period-conflict group has **four** Curtin courses (107665C is the fourth), matching decision 6.

**James Cook original fees (statement 19 at 18:34).** All four original rows are `unverified`, stored, own-page identity true, no competing proven amount or basis, no manual lock, fee missing. Agreeing evidence IDs: 074894M 5, 076291M 5, 081132F 4, 085458G 5. **None of the four would complete its course** (each still lacks link or intake). If S1-Build re-verifies them through `security.fee_identity_reverify_v1`, they count as **+4 fees, +0 complete**. Owner: S1-Build (governed route, one row first, then read back both consumers).

**Kept separate, now (18:36):**

| Measure | Since 18:00:35 |
|---|---|
| Accepted rows (D74 receipts) | 0 |
| Bulk admissions | 0 |
| Unique OD3 fields newly filled | 0 |
| OD3 courses newly complete | 0 |
| Newly published (consumer-visible) | 0 |
| Regressions (flags lost) | 0 |

**New finding, not from the dispatch.** Scheduler target `platform-health-consolidated` has **failed on every run that was not deferred for 24 hours** (67 failed, 227 deferred, no success since 12 Dec 18:34). Error: a new `platform_issues` row breaks `platform_issues_area_check` (allowed areas: scheduled jobs, edge functions, coverage sweep, admission, Layer 3, scholarships, budgets, search/API, storage/DB). The health monitor therefore cannot raise issues. My lane A "0 failures" figures count scheduler ticks, not targets inside a tick; this target failure sat inside successful ticks. Owner: S1-Build (generic engine; a schema change needs the Platform Admin's named approval). Added to escalations.

## PC-OD3-20261213-04: fault ownership and routing (COORD-S1, 19:50)

Platform Admin direction through SS-Programme-Control, 19:29 (pasted to COORD-S1 at 19:37). RM0 `ENG-PC-20261213-ROUTING-RM0`.

**Fallback withdrawn.** COORD-S1's earlier lines naming S1-Build as configuration owner "where no UniFinder lane is active" are withdrawn. That covers the 16:45 outbox item 4 and the 19:30 and 19:45 owner lines for Federation, VU and La Trobe. University configuration belongs to UniFinder; S1-Build owns only the shared engine. Assignments are in [MANDATE.md](MANDATE.md) section 1.

**Routing (live 19:40 to 19:48)**

| Item | First failed step | Distinct course-fields | Owner | Simplest reusable remedy |
|---|---|---|---|---|
| Federation 085622M and VU 0101340 entry | Read: the deterministic entry reader returned no reading of the printed all-country sentence | 2 course-fields; India and Nepal show "contact provider" in Website v3 | S1-UniFinder-Sydney (claim unconfirmed) | One reader-rule entry per university, through `security.reader_rule_set_v1`; qualified on stored positives and a negative |
| JCU intakes 2027 | Qualify: no approved 2027 calendar (three decisions, all `held`), so Rule B holds 43 courses; 85 courses have no D74 intake row | 128 course-fields (69 complete the course) | S1-UniFinder-Sydney (unconfirmed) | Capture and present JCU's official 2027 calendar through the existing calendar route. 150 JCU intake proofs are already queued in the new fast path, so no new capture is needed for those |
| Charles Sturt 117253G, 117250K, 107739A | Evidence conflict between two CSU sources | 3 courses | Human review (Layer 4, Back Burner) | Decision only |

**Pilot #2241 (`Engine-ProofToAdmission`, s1944) against Programme Control's receipt regression**
- **Merged 19:33:06** (squash; live migration head `20261217000000`, file md5 `ab4f7e3e`). The shipped matcher (lines 474 to 502) still ranks any receipt first: `order by i.id, (d.receipt_id is not null) desc, (d.row_number = i.ordinal) desc`, joined on evidence and course only.
- That ordering lets a held, already-filled or untouched intake ordinal take another ordinal's receipt. Programme Control's historical replay found 99 already-filled and 2 campus-held items wrongly credited out of 122, against 21 correct receipts.
- **Production impact at 19:37:41: none yet.** `pipeline.admit_ready_items` holds 1,284 items (intakes: 868 ready, 173 judged, 58 waiting for proof; fees 157 ready; English 24 ready, 4 not lacking). 3 runs so far. 0 items carry a receipt, so there are 0 ordinal mismatches and 0 reused receipts.
- **Risk:** an untouched or held ordinal marked `written` leaves the queue and is never processed. That is a silent loss of work, and admissions would be over-counted.
- **Engine fault:** S1-Build. The correction is one consolidated global change (exact proof identity including the intake ordinal and course; no cross-position ranking). #2241 is merged, so this needs the Platform Admin's named approval before a branch.
- **COORD-S1 controls until then:**
  - receipts are not counted as admissions from `admit_ready_items`; only D74 receipts joined on exact course, field, evidence and row number count;
  - every check reports mismatched ordinals and reused receipts.

## Six tuition projection exceptions (verified 13:50)

For all six, the catalogue holds a provider fee, but the search projection shows **no provider tuition** (`has_provider_current_tuition` false). Consumers therefore read the main tuition from the regulatory record. The cause is the same in each case: **the fee row's source has no `provider_current_tuition` gate** in `search.enrichment_source_gates`. There are 480 such gates for other sources.

| Course | Catalogue provider fee (2027) | Regulatory total in the projection | Source and gate | All three | Path or hold |
|---|---|---|---|---|---|
| CSU 117609F Bachelor of Engineering (Honours) | A$39,440 annual (13:17) | A$152,000 total (shown as about A$38,000 a year) | 562e80c1: no gates at all | Yes | Hold `PROJECTION_SOURCE_NOT_GATED` until a tuition gate is decided for this source |
| CSU 0101014 Bachelor of Agriculture | A$39,040 annual (10 Dec) | A$111,120 total | 562e80c1: no gates | No | As above |
| CSU 109133D Master of Agriculture | A$38,400 annual (10 Dec) | A$55,560 total | 562e80c1: no gates | No | As above |
| UniSC 084896D Diploma in General Studies | A$21,000 annual (13:17) | A$21,000 total | 76de61b3: no gates | Yes | As above |
| UQ College 110742B Standard Foundation Program | A$36,280 **total** | A$36,280 total | a3d0ae48: gated for English, link and intake only | Yes | As above. A total is never shown as an annual amount |
| UQ College 110743A Accelerated Foundation Program | A$24,940 **total** | A$24,940 total | a3d0ae48: same | Yes | As above |

- The authorised path is a source-gate decision (configuration, no pull request) after a source eligibility check. A missing gate alone does not mean a gate is warranted.
- Fee history (superseded rows) was not re-read here. SS-PC recorded the CSU 117609F history at 13:28.
- **S1-Build trace, 14:18:** 562e80c1 is `provider_fee_schedule` csu_intl_2027_oncampus and 76de61b3 is usc_intl_2027, each the university's own official 2027 list on its own domain, holding exactly these 3 and 1 fees; both fall under D42 (Platform Admin 4 Dec 2026 18:30, source gate by type for the university's own official 2027 fee list), as do the nine existing D42 gate rows. a3d0ae48 is a course-page coverage sweep with TOTAL amounts: not covered by D42, held. S1-Build's insert of the two D42 gate rows was **refused by its session's permission check** and not retried. After the gates, the 4 courses are republished with `security.gdam_publish_v1` and Website v3 / Zoho v3 read back.

## Acceptance (unchanged): the incident stays OPEN until all hold in the same window

| Criterion | Status 16:12 |
|---|---|
| 15 consecutive successful lane A runs | Reached three times (14:17 to 14:40; 15:02 to 15:37, 23; 15:41 to 16:06, 17 and continuing) |
| …averaging below 60 s in that window | **No:** 93.4 s (p95 101.9 s) over the last 15 |
| No statement timeouts in the window | Holds for the current streak; 17 since the pause |
| C23 checks committing | **Yes** (763 committed; first-pass backlog cleared). Accurate verification pending Engine-C23-Accuracy |
| Backlogs falling | C23 yes; moved pages no (513, held at batch size 0); stalled claims 28 |
| No regression in existing data | None seen (no withdrawals recorded; QUT flip-flop held for decision 6) |
| Consumers verified (Website v3 and Zoho v3 HTTP) | **No** |
| Two unattended result-bearing cycles | **No:** no OD3 value admitted since 13:18 |

## Platform Admin decisions: one consolidated list (PC-OD3, 16:15)

**Already granted (not asked again):** the pause (12:12:39); P0 s1940 (11:43); s1939 (11:43); the UniSC and CSU fee rows (11:43); Engine-FirecrawlRequestControl (12:16, after P0); #2165 and Engine-C23-Recovery (receipt confirmed by S1-Build 13:50; both live).

**Withdrawn:** `d74.c23_batches_per_run` 1,000 → 3 (do not apply). The separate Engine-C23-Accuracy request (folded into `Engine-AdmitWhatIsMissing`). COORD-S1's 15:32 recommendation of a new exact-title rule for QUT (Programme Control: no new identity policy; see 6).

**Outstanding (one list):**

| # | Decision | Measured basis | Where |
|---|---|---|---|
| 1 | **Calendar recovery:** `brain.calendar_missing.batch_size` 0 → 20, with a reason | 44 queued; rehearsed 20 records in 0.43 s (S1-Build 12:32); intake calendar route for about 1,000 one-gap intakes | Settings › Pipeline settings |
| 2 | **Mapping recovery**, after 1 is measured: `brain.mapping_incomplete.batch_size` 0 → 20 | 64 queued; rehearsed 20 in 0.22 s | Settings |
| 3 | **Moved pages**, after 2 is measured: `brain.page_moved.batch_size` 0 → 5 | 513 queued, rising; index current | Settings |
| 4 | **Protected scheduler settings, only if still necessary** (`rollup.tick_budget_seconds`, `rollup.tick_finish_by_seconds`) | Last 15 runs average 93.4 s; failures come from two targets that overrun after starting, which bounding in `Engine-AdmitWhatIsMissing` addresses. COORD-S1 recommends **no change now**; re-measure after that release | Settings |
| 5 | **D42 source gates** for 562e80c1-1801-4f7b-9463-ab619055e768 (CSU, csu_intl_2027_oncampus) and 76de61b3-59ac-4b8f-9c54-02a21298ec83 (UniSC, usc_intl_2027), then republish CSU 117609F, 0101014, 109133D and UniSC 084896D | S1-Build's insert was refused by its permission check (not retried) | Platform Admin's session |
| 6 | **Holds and blocking rows:** (a) Curtin 074652G, 018030B, 014167F, 107665C each hold an `unverified` 2027 fee row with basis `total` that blocks the proven annual row (the page says "Indicative year 1 fee"), and Monash 121128M likewise (its new quote lacks the amount, so it stays held anyway): a person's decision (Layer 4 or a data correction) is needed, not configuration (S1-Build 17:03). (b) UQ College 110742B and 110743A total fees stay held (a total is never an annual amount); **QUT 096577J and 096565B** shared CRICOS across single and double degrees: keep disputed values held for Layer 4 (Back Burner), no last-read-wins changes | Active QUT values are now the single-degree amounts (A$41,600, A$42,800, since about 16:28; fifth switch). **S1-Build 16:40: no configuration route can stop D74 superseding these two; only the Platform Admin can hold them (a manual lock or a Layer 4 decision)** | Platform Admin: apply the QUT hold (manual lock or Layer 4); confirm UQ College |
| 7 | **Re-judge interval for unchanged D74 rows:** `d74.rejudge_unchanged_after_hours` 3 → 24 (or another value), with a reason. **Measured:** since #2240 went live, 66% of D74 judged rows (869 of 1,317) were already filled; 382 of 383 fee rows had been judged filled within the previous 72 hours. **Trade-off:** the Platform Admin set 3 on 10 Dec 19:25 so that refused rows whose cause was fixed are re-judged within 3 hours; but the setting applies only when every judged input is unchanged (document, quote, course rows, links, reader rules, mapping version, band settings, calendar decision), so a real fix changes the inputs and is judged anyway. **COORD-S1 recommends 24.** Not changed by any lane | Settings › Pipeline settings (D74) |
| 8 | **La Trobe international view (S1-Build, verbatim):** "La Trobe prints its international view statement only near the end of its rendered course pages, outside the reader's maximum view window, and its declared data-address view cannot be built by the capture cycle; decide whether to approve a generic engine change (a marker anywhere on a page bound to an international view address, or a buildable data-address step), or leave these held." Affects La Trobe 062549E, 069561G and 110457G now (held `INTERNATIONAL_VIEW_UNPROVED`) and any university with the same layout | S1-Build's chat, by name, if approved |
| 9 | **Fifteen wrong bindings (S1-UniFinder-Recovery 21:22):** courses bound to a sibling page, 10 with a different active link and 5 with no link (for example Curtin 003875B, 056083G, 114385H; Federation 109400A; UNSW 085780G; RMIT 0100711, 079778G). The governed re-find gave `no_proven_page` or `conflict`, so no lane may rebind them. `security.binding_remediation_apply_v1` is the Platform Admin's route and needs an approval reference | **Lists ready (21:58):** [`2026-12-13/UNIFINDER-BINDING-REMEDIATION-LISTS.md`](2026-12-13/UNIFINDER-BINDING-REMEDIATION-LISTS.md): 14 recommended (Curtin 3, Federation 1, Flinders 3, La Trobe 1, RMIT 5, UNSW 1), 1 for a person's review (Monash 052603J); 2 at medium confidence (La Trobe 083527D, UNSW 085780G). No admitted value cites the bound pages, and no official link changes. Nothing is applied until the Platform Admin approves a batch | Platform Admin's session, one university batch at a time |
| 10 | **Victoria University 0101340 Layer 4 item, pending since 7 Dec** (field `official_course_url`, proposed page `…/graduate-diploma-in-early-childhood-education-egec/international`). Stored EGEC international copy `781cbab7` prints both 0101340 and 113431D, with City, Sydney and Brisbane campuses; the Sydney copy `ed8de0c1` prints only 113431D. UniFinder recommends "Use the new page". After the decision, a re-read of the stored copy (no capture) lets the proof route see 0101340 | Layer 4 decision by a person (Back Burner) | Layer 4 Review |

**Tracked:** `Engine-ProofToAdmission` (one consolidated global engine PR, P0): S1-Build recorded at 18:38 that the Platform Admin's named approval was received in S1-Build's own chat at 18:34 (RM0 `ENG-PC-20261213-PROOF-ADMISSION-RM0`, reused); it also carries the `platform-health-consolidated` fix. Not asked again. **Tracked:** `Engine-AdmitWhatIsMissing` named approval was given in S1-Build's chat and recorded by S1-Build at 16:06 (admin #2000). Not asked again.

## Other open items carried from the earlier register (not P0)

These were open on the 12 Dec register (now [`2026-12-12/WAVE-REGISTER.md`](2026-12-12/WAVE-REGISTER.md)). They are carried here so there is one list. No decision is asked for them until they are re-measured.

| Item | Since | Next |
|---|---|---|
| **Fee flip-flop, still alternating (fifth switch about 16:28: D74 superseded both back to the single-degree values, 096577J A$41,600 and 096565B A$42,800):** QUT 096577J A$41,600 ↔ A$41,400 and 096565B A$42,800 ↔ A$43,700 (2027 international annual). Rows created 12 Dec 03:31, 12 Dec 16:25/16:49, 13 Dec 07:47, **13 Dec 14:33** (D74 supersede; now 41,400 and 43,700 active). **Cause (S1-Build 15:21, correcting 14:57):** QUT prints the Bachelor's CRICOS on its double-degree (Bachelor plus Master) pages too, with different fees; both pages prove the course by CRICOS and the latest reading wins. 096577J single A$41,600 / double A$41,400 (active); 096565B single A$42,800 / double A$43,700 (active). No mapping key picks the exact-title page. SAE, 9 courses (not re-measured) | 12 Dec | **Blocked: decision 5.** Side finding (S1-Build): the s1940 CRICOS index pattern misses a code printed on the line after "CRICOS code" (QUT's layout); affects only page_moved proofs (batch size 0); for the next approved engine change |
| ANU non-award fees and mis-dated 2026 rows; RMIT "total" wording; UTas 0100808; CDU IELTS gaps; UNSW add_missing_term | 12 to 13 Dec | OD3 queue (S1-Build), configuration only |
| Capture routing for Melbourne, La Trobe and Monash; provider-specific paid pause | 12 to 13 Dec | Engine-FirecrawlRequestControl, after P0 |

## Escalations (recurrent failure, unchanged backlog, unproductive retry)

| Issue | Cause | Owner | Corrective action | Evidence of recovery |
|---|---|---|---|---|
| C23 fails almost every run (9 of 10 failures) | Unbounded batch selection (1,000) and a per-row consumer readback; each run is cut off at 120 s and rolls back | S1-Build | Engine-C23-Recovery | First recorded and passed C23 checks; outstanding batches falling every hour |
| Targets cut off at the tick limit: writer (13:41, 14:42); **`data-delivery` three times (14:15, 15:00, 15:39), now the main recurring lane A failure** | `d74-verified-fees-english` alone averages 59.7 s (max 69 s, S1-Build 14:34) and can still start late in a 100 s tick. #2239 added `rollup.timeout_margin_seconds` 10, yet the 14:42 run was cut off at 120 s | S1-Build (explain whether C2 dispatcher protection in #2239 should have prevented 14:42); Platform Admin (protected tick settings) | S1-Build: one line on C2's behaviour at 14:42. S1-Build says bounding this writer is outside current approvals; the alternative is the tick settings (decision 2b) | No statement timeout in 15 consecutive runs |
| Moved-page queue rising (499 → 508) | New records arrive while the class is held at batch size 0 | Platform Admin (staged steps), S1-Build | Steps 2 to 4 | Queue falling per hour |
| **Intakes: no admission since 07:56** (14:08). The intake writer (`d74-verified-intakes`) succeeds every 2 minutes (25 to 37 s). In the last 6 hours it made no write: 3,712 rows `FIELD_ALREADY_FILLED`, 538 `TARGET_YEAR_UNPROVED`, 453 `OFFICIAL_COURSE_BINDING_MISSING`, 94 `RULE_B_APPROVED_CALENDAR_REQUIRED`. Today: 47 inserts and 18 supersedes, all before 08:00 (31 courses newly dated in the 07:00 hour). | The writer's picks are mostly courses whose intake is already filled, so its time goes on re-confirming rather than filling. The intake-only cohort (1,225) is not reached: 1,033 of it waits on an approved-calendar route, and the calendar class is held at batch size 0 | S1-Build (OD3-I; candidate selection is generic engine, so a finding only, not a new PR without approval); Platform Admin (step 2) | (1) S1-Build processes the 65 stored-evidence intake candidates (JCU 37, Flinders 20 and others) through existing routes now; (2) step 2 `brain.calendar_missing.batch_size` 0 → 20; (3) S1-Build measures why filled courses dominate the intake picks and reports | Dated 2027 intakes above 6,411; ledger `new` intake outcomes each hour |
| **Bulk route re-offers unbound rows** (hour to 14:07: Murdoch 12 held `BULK_NOT_BOUND_OFFICIAL_PAGE`, 12 refused as duplicates, 12 same; **14:20 to 14:36: no Murdoch rows, but UTas 43 held `BULK_NOT_BOUND_OFFICIAL_PAGE`**, plus Sydney 1 same) | The candidates are not bound to Murdoch's official course pages, and they are offered again each pass | S1-Build (bulk route); UniFinder configuration for Murdoch's course binding | Stop re-offering unbound rows until the binding changes; bind Murdoch's courses through the existing re-find route | No Murdoch refusals in the next hour |
| **Proof claims stalled after lane A failures** (15 at 14:36; peak 23 at 14:21) | Claims taken just before a run that is cut off at 120 s | S1-Build (Engine-C23-Recovery: safe recovery of interrupted work) | Interrupted claims released or retried automatically | Stalled claims over 30 minutes at 0 |
| **CLOSED 19:34:** **`platform-health-consolidated` fails every run since 12 Dec 18:34** (found 18:33; fixed by s1944, 3 succeeded from 19:34, 0 failed since) | Its new `platform_issues` row has an `area` outside the table check list; the health monitor cannot raise issues | S1-Build | Identify the area value; one generic fix within the next approved engine release (named approval) | A succeeded run and a new `platform_issues` row |
| #2165 idle since 9 Dec with automerge on (closed 14:05: released) | Stopped on the then-red main; now stale | S1-Build | Refresh slot, guards and baseline; one release | Live hashes change; comparison repeated |

## Links

- File index (GitHub is the primary record from 14:00): [`README.md`](README.md); standing rules: [`MANDATE.md`](MANDATE.md); mailboxes: [`mailbox/`](mailbox/)
- S1-Build's P0 design, COORD-S1 review: `2026-12-13/P0-DESIGN-REVIEW.md`
- Firecrawl capture audit: `2026-12-13/FIRECRAWL-CAPTURE-AUDIT.md`
- One-field cohort query: `2026-12-13/OD3-ONE-FIELD-COHORTS.sql`

## Log

- 12:12:39 · `university-evidence-steps` paused by the Platform Admin (event 226440).
- 12:14 · Lane A failed in C23 readback (`entry_label_levels_v1`). COORD-S1 at first attributed it to `course-coverage-build`; corrected 12:25 from the full error context.
- 12:21 · Assignment received; register opened with workstreams A to H.
- 12:27 · Cohorts ranked; C23 figures confirmed live (744 batches, 6,947 rows, 0 receipts).
- 12:3x · S1-Build released P0 s1940 (Pilot #2237, admin #1970) under the 11:43 approval after COORD-S1's 12:28 confirmation. C1, C3 to C6 met; C2 not built. Read back live 12:41: head 20261216225000, step md5 f7fe3c3b as rehearsed, class batch sizes 0.
- 12:33 · Lane A failed again in C23.
- 12:41 · Checkpoint: 2 in a row; C23 still 0 receipts.
- 12:44 · S1-Build posted s1940 LIVE (every check passed, including the live dry run).
- 12:47 · Lane A failed a third time in C23.
- 12:49 · CRICOS index caught up (93,359 readings): P0 step 1 complete.
- 12:53 · Checkpoint: 2 in a row; C23 still 0; RMIT stuck claims cleared.
- 12:53, 13:00 · Lane A failed in C23 (fourth and fifth).
- 12:54 · S1-Build: P0 step 1 measured done; step 2 is the Platform Admin's. S1-Build attributed 12:33 and 12:47 to other targets; corrected by COORD-S1 at 13:05 from the stacks (all C23).
- 13:01 · s1939 released (Pilot #2238).
- 13:05 · Hourly table: no net OD3 movement in the hour.
- 13:08 · Lane A failed in C23 (sixth).
- 13:18 · s1939 release complete (two unattended checks passed). OD3-F: UniSC 084896D A$21,000 and CSU 117609F A$39,440 admitted for 2027 through `svc_fee_schedule_apply_verified_v1` (receipts 227417 and 227418, published), under the Platform Admin's 11:43 admission authority; both courses now have all three (+2). Lane A at 5 successes in a row. Bulk route 12 fee receipts, all same.
- 13:19 · Lane A failed in C23 (seventh); streak ended at 6. Finding: with C23 unchanged, the 15-run acceptance cannot be met.
- 13:30 · Checkpoint: 5 in a row again; no data written since 13:18; UNE intakes 2 proof claims stuck since 12:54; gap controller 13:26 succeeded (20 s, v2).
- 13:29, 13:38 · Lane A failed in C23 (eighth and ninth).
- 13:41 · Lane A failed in `d74-verified-fees-english` (first non-C23 failure since the pause; C2 case).
- 13:42 · Checkpoint: page_moved queue grew 502 → 508; no data written since 13:18; UNE claims cleared; no new S1-Build line since 13:18.
- 13:48 · Consolidated direction received (SS-Programme-Control handover e0181a9). Register restructured: engineering scope, delivery table (baseline, previous, current), six exceptions verified, one decision list, escalations.
- 13:50 · C23 reconciled with SS-PC: 745 batches (744 done plus 1 stopped), 6,948 receipts, 0 recorded, 0 passed. #2165 confirmed not in production.
- 13:50 · S1-Build: named approvals for #2165 and Engine-C23-Recovery received in its chat; plan started; measured relief `d74.c23_batches_per_run` 1,000 → 3 put to the Platform Admin. S1-Build's 13:18 database read-back of the two new fees: Website (`website_v2_course`) provider_current 2027 annual 21,000 and 39,440; Zoho (`zoho_edge_course_lookup_v1`) per_year 21,000 and 39,440. The search projection still shows no provider tuition for them (source gates, see the six exceptions).
- 13:51 · Auto-wave 13:37 relayed (on time).
- 13:52 · Lane A failed in C23 (eleventh failure since the pause).
- 14:05:35 · Pilot #2165 merged (`2e0c56e6`) and deployed: live head `20261216231000`; `website_v2_course` hashes now `179346ca` and `c2756290`. Deployed UAT running at 14:07.
- 14:07 · Hourly: no net OD3 change since 13:50; +2 complete since the 12:27 baseline. Lane A failed in C23 at 13:52 and 13:58 (12 failures since the pause: 11 C23, 1 writer). 17 proof claims stalled from 13:33 to 13:36. The bulk route repeated 12 Murdoch fee rows (held, then refused as duplicates). No setting changed.
- 14:08 · Intakes stalled: no D74 intake write since 07:56; the writer re-confirms filled courses (3,712 of about 4,800 picks in 6 h). Dated 2027 intakes 6,411 of 12,065 (53%), unchanged since 13:05. Escalated to S1-Build and the Platform Admin.
- 14:05 · Platform Admin 14:00: GitHub admin repository is the primary file store. Added the folder index (`README.md`), `MANDATE.md` (moved and updated), `mailbox/` (COORD-S1 to S1-Build lines; S1-Build asked to export its own mailbox byte for byte), and the superseded 12 Dec register. The project docs are mirrors from now on.
- 14:21 · Exceptions: #2165 Deployed UAT passed (14:07 run); S1-Build measured `website_v2_course` 1,254 → 67 ms. Lane A still failed in C23 at 14:08 (entry path) and, for the second non-C23 time, in `data-delivery` at 14:15 (`pim_refresh_v1`). Engine-C23-Recovery opened as Pilot #2239 (s1941). Stalled proof claims 17 → 23. Six exceptions traced by S1-Build: CSU and UniSC sources fall under D42; its gate insert was refused; decision 3 narrowed to two D42 gate rows, UQ College held. No data admitted 14:07 to 14:21; no setting changed; queues unchanged (508 / 44 / 64).
- 14:23:19 · Engine-C23-Recovery (Pilot #2239, s1941) merged; C23 moved to lane B every 2 minutes; three settings registered by the migration.
- 14:36 · Exceptions: first C23 receipts at 14:24 (68 by 14:36; 67 passed; the 1 failure is a check fault on since-superseded CSU intake rows). Lane A: 9 successes in a row (14:17 to 14:31), stalled claims 23 → 15. D74 superseded two QUT fees at 14:33, the fourth alternation of the QUT flip-flop (raised to S1-Build). Bulk route: UTas 43 held unbound (Murdoch repeats stopped). No new course complete; no intake write; queues unchanged (508 / 44 / 64).
- 14:34 · S1-Build: #2239 live read-back; durability and overlap shown live; lane A heaviest target `d74-verified-fees-english` averages 59.7 s. OD3 priority 1 recount: most stored candidates already held by D74 with a reason (JCU 37 intakes need the approved 2027 calendar; Newcastle 17 fees year or view unproved); Flinders 20 and RMIT 4 intakes and about 10 Sydney fees not judged yet.
- 14:40 · Lane A reached 15 successful runs in a row for the first time (14:17 to 14:40).
- 14:42 · Lane A failed in `d74-verified-fees-english` (statement timeout; third non-C23 failure since the pause).
- 14:45 · D74 re-pointed 12 ACU course URLs (`catalogue.courses`; official link count unchanged) and superseded one Swinburne fee (108357G, A$42,600 active). No course newly complete.
- 14:50 · C23: 139 batches committed (130 passed), 609 to go, about 4 hours (COORD-S1's 14:36 estimate of 17 hours corrected). Stalled claims 6. Moved-page queue 512.
- ~14:55 · S1-Build: s1941 guard defers late targets but cannot stop an overrun; QUT flip-flop cause found (double-degree pages bound to single courses), fixing by configuration; D42 gate write still blocked; byte-for-byte mailbox export to GitHub not possible from its session (explained in the GitHub file).
- 15:03 · Hourly: no OD3 value added in the hour (4,855 complete, unchanged since 13:18). C23 271 of 749 batches checked (252 passed), about 2 h to clear. Lane A 36 runs, 3 failed, longest streak 15, now 10, average 97.7 s. Stalled claims 0. Moved pages 512. Firecrawl 7,281 today; AI US$0. Decision 2(a) withdrawn.
- 15:00 · Lane A failed in `data-delivery` (`pim_norm_v1`, statement timeout; fourth non-C23 failure). Streak 10 ended.
- 15:18 · C23 515 committed (362 passed, 153 failed), 238 never checked. COORD-S1 classified all 153 failures as check-side: 30 fee and intake batches fail only on rows superseded since (150 rows, all inactive); 123 official-link batches fail only on a missing refresh revision while the consumer read-back passes. Raised to S1-Build. No data admitted; bulk route 89 rows all same; QUT still double-degree values; stalled claims 0; queues unchanged (512 / 44 / 64); no setting changed.
- 14:57, 15:21 · S1-Build began writing its mailbox in GitHub (`mailbox/S1-BUILD-TO-COORD-S1.md`, admin #1991 and #1994; the earlier history stays in the project doc). 15:21: C23 failures all check-side (confirmed); Engine-C23-Accuracy put to the Platform Admin; QUT corrected and blocked (decision 5); OD3 counts 0.
- 15:32 · Lane A 17 successes in a row (15:02 to 15:27). C23 706 committed, 48 never checked. Stalled claims 60 (claimed 14:56 to 14:58); the 15:18 figure 0 was carried, not measured. No data admitted (D74 wrote 7 course URL re-points; bulk route 60 same, 3 held). Queues unchanged (512 / 44 / 64). No setting changed.
- 15:39 · Lane A failed in `data-delivery` (`pim_excluded_gaps_v1`), its third timeout (about every 40 minutes); streak ended at 23 (15:02 to 15:37).
- 15:45 · C23 backlog cleared: 755 committed (469 passed, 286 failed, all check-side), 4 new batches waiting. Stalled claims 53. Moved pages 513. No data admitted (bulk 52 same, 1 held); QUT unchanged; no setting changed; no new S1-Build line since 15:21.
- 15:46 · S1-Build: C23 failures still all check-side (0 consumer gaps); OD3 priority 2 measured (62): RMIT, Adelaide and Sydney intakes correctly held (month or period with no year printed); **ACU 14 intakes are a reader configuration fault** (label and value on separate lines joined into a quote not on the page); Adelaide, ANU, Deakin and Macquarie fees (year conflict, 18) next. OD3 counts 0.
- 16:03 · Hourly: no OD3 value added for the second hour running (4,855 complete). C23 backlog cleared (763 checked; 469 passed; 294 failed, all check-side). Lane A 37 runs, 2 failed (`data-delivery` 15:00, 15:39), longest streak 23, now 12, average 95.7 s. Stalled claims 34. Moved pages 513. Firecrawl 7,598 today; AI US$0. COORD-S1 answered S1-Build: S1-Build drafts the ACU intake pattern fix.
- 16:07 · PC-OD3-20261213-01 received (Platform Admin direction through SS-Programme-Control): GitHub common channel; next PR `Engine-AdmitWhatIsMissing` (with Engine-C23-Accuracy and bounding); first 37 final-field opportunities; ACU ownership; one decision list of six.
- 16:15 · Register reconciled: stale 14:07 summary rows replaced by 16:09 to 16:12 readings; hourly control table adds Blocker and Next action, already-filled share (D74 55%, bulk 68%), capture yield, C23 retry-window split (53 aged out), p95 and oldest deferred. ACU 14 intakes: no active ACU UniFinder owner (last human mapping lane MAP2 ended 7 Dec; recent ACU versions are automated Layer 3 drafts and requalification), so **S1-Build is the one writer** (confirmed in COORD-S1's mailbox). Decision list re-cut to the six items; 2(a) and the QUT tie-break recommendation withdrawn.
- 16:06 · S1-Build recorded the Platform Admin's named approval of `Engine-AdmitWhatIsMissing` (with Engine-C23-Accuracy in the same PR) received in its chat; RM0 `ENG-S1-20261213-ADMITWHATISMISSING-RM0`. ACU: its qualified mapping v25 already quotes "February 2027"; ACU's approved 2027 calendar starts in March and August, so a quote fix alone moves the hold to a calendar mismatch, not an admission.
- 16:10 · S1-Build: the first 37 are sibling or wrong-page readings; none admissible; nothing written.
- 16:28 · COORD-S1 confirmed independently (CRICOS index): 10 of 161 candidate fields are own-page readings, all already held with a reason. End-to-end review corrected (step A yields close to nothing; course binding is the lever). Lane A streak 23 (15:41 to 16:17; correction: 20 at 16:12, not 22). No data admitted; no setting changed; queues unchanged.
- 16:12 · S1-Build posted the `Engine-AdmitWhatIsMissing` design (admin #2003): no `security.d74_%` function edited (build key unchanged); 12 items.
- 16:24 · Programme Control PC-OD3-20261213-02: intake proofs live in `pipeline.d74_proved_rows`; design item 3 corrected; the former 37 withdrawn as a queue; seven-field dashboard published (separate scope).
- 16:28 · QUT flip-flop, fifth switch: two D74 supersedes put the single-degree values back (096577J A$41,600; 096565B A$42,800). Held for decision 6; values keep changing until a hold is applied.
- 16:45 · COORD-S1: intake proof store verified (13,356 facts, 12,049 dated 2027; candidates table holds fees and English only); own-page intake yield 12 courses (8 one short). One-gap query corrected (bucket 1 now 0; bucket 7 binding added); register cohort table replaced. Mandate carries the configuration direction to all lanes. Stalled claims 15. No OD3 admission; no setting changed; queues unchanged.
- 16:40 · S1-Build: `Engine-AdmitWhatIsMissing` rehearsals under way (four, rolled back). **Intake stall cause found:** the intake candidate pick takes 24 s against a 15 s tick, so many intake ticks time out before judging any job (explains much of the stall since 07:56); fixed in the build. QUT hold needs the Platform Admin (no configuration route). Lane A 35 in a row since 15:39 (average 94.3 s).
- 16:50 · Stalled claims 3. Moved pages 517 (+4). Bulk route 42 held, 2 same. No OD3 admission; QUT single-degree values unchanged since 16:28; no setting changed.
- 16:49 · Lane A failed in `d74-verified-fees-english` (`d74_course_field_state_v1`, statement timeout; 18th since the pause). The streak ended at 43 (15:41 to 16:47).
- 16:56 · Pilot #2240 `CF-247 s1943: Engine-AdmitWhatIsMissing` opened (labels live-dry-run and automerge).
- 17:03 · Hourly: no OD3 value added for the fourth hour running (4,855 complete). D74 already-filled 52%; bulk 68 held of 70. C23 765 committed (472 passed, 293 failed), 6,201 evaluations in the hour. Stalled claims 0. Moved pages 517. Firecrawl 7,688 today; AI US$0.
- 17:03 · S1-Build: Sydney 12 refind previews all `no_proven_page` (acquisition needed); Curtin 4 and Monash 1 blocked by existing unverified rows (person's decision; added to decision 6); ACU's stored 2027 calendar has no February or July teaching period, so the 14 ACU intakes stay held (Rule B).
- 17:04 · Pilot #2240 `Engine-AdmitWhatIsMissing` merged and deployed; 17:11 S1-Build live read-back (hashes as rehearsed, build key unchanged).
- 17:20 · COORD-S1 verified live: C23 725 passed, 26 superseded, 14 failed of 765; already-filled 17% since release; no OD3 admission yet; lane A 13 in a row since 16:49 (no failure since); stalled claims 0; queues unchanged; QUT single-degree values unchanged.
- 17:35 · PC-OD3-20261213-02 COORD-S1 status posted in the outbox: all items done except the first-cycle consumer check of a new admission (none yet). Consumer check of the last two completions: 0 of 2 show the admitted 2027 provider fee as main tuition (D42 gates, decision 5). Reversions since 12:12: 0 withdrawals.
- 17:25 · S1-Build: first hour of s1943 measured; already-filled 76% of 755 rows (17% at 17:11 was not representative); cause `d74.rejudge_unchanged_after_hours` 3; release checks returned against the dispatch (positive case not possible in live data today: 4 candidate courses, all held); next La Trobe international view binding.
- 17:32 · COORD-S1: already-filled 66% (869 of 1,317) since release; `data-delivery` 1 success in 14 ticks; stalled claims 36 draining; decision 7 added (re-judge interval 3 → 24, recommended). No OD3 admission; lane A 21 in a row since 16:49; queues unchanged; QUT unchanged; no setting changed by a person.
- 17:34 · **First OD3 admission since 13:18 (first after #2240):** D74 inserted two dated 2027 intakes for **Flinders 107691A** (Master of Business Administration (Business Analytics)): Semester 1 starting 1 Mar 2027 (receipt **229803**) and Semester 2 starting 26 Jul 2027 (receipt **229804**), each with evidence. The course already had its official link and a 2027 international fee, so it is **newly complete (+1; net complete 4,856)**. **Consumer check 17:44 (database functions, not HTTP):** Website v3 and Zoho v3 both show the official link, main tuition A$46,400 annual 2027 (`provider_current`, not derived), and both 2027 intakes as known dates; the search projection shows all three (publication status `unpublished`). Both consumers also still list three older month-only rows (March, July, October, no year, `not_yet_read`); not wrong, but the October row has no 2027 counterpart: noted for S1-Build. **Consumer-visible: 1 of 1.**
- 17:45 · D74 re-pointed 104 course URLs (`catalogue.courses` updates, 17:27 to 17:40); official link count to be re-measured at 18:00. No lane A failure (streak 29 since 16:49); no setting changed by a person; queues unchanged; QUT unchanged; no new S1-Build or Programme Control line.
- 17:48 · S1-Build: Flinders 107691A confirmed; La Trobe view blocked (decision 8 added); `data-delivery` mostly deferred by its own estimate, snapshot age 10 to 20 min; 24 interrupted claims, no abandoned lease.
- 17:53 · Macquarie: 11 international 2027 annual fees admitted (receipts 230028 to 230038); all 11 courses already had link and intake: **+11 complete**.
- 18:05 · Hourly: **net complete 4,867 (+12 in the hour, first gain since 13:18)**; fees 6,220 (+11); intakes 6,412 (+1); projection 4,832 (+12); consumers verified 4 of 4 sampled (database functions). Lane A 0 failures in the hour, streak 43. C23 735 of 775. Already-filled still 52% (decision 7). Stalled claims 15. Queues unchanged. No setting changed by a person.
- 18:36 · **PC-OD3-20261213-03 verified independently** (section above): cohort 53 of 53 unchanged since 18:00; Macquarie, 57/11 and 1,250/22 reproduced exactly; retry loop 1,836 to 1,899 checks on the first 400, all 4,694 skipped candidates on already-filled fields; 141 fee candidates counted as 0 recovery; 11 conflicts classified (Curtin is four, not three); James Cook four would be +4 fees, +0 complete. Since 18:00: 0 receipts, 0 admissions, 0 new fields, 0 completions, 0 regressions. New escalation: `platform-health-consolidated` failing every run for 24 h (check constraint). Lane A ticks all succeeded 18:15 to 18:26; stalled claims 0; no setting changed by a person (last change 17:04, the release).
- 18:45 · **James Cook four original 2027 international annual fees activated by S1-Build** (existing audited route `security.fee_identity_reverify_v1`, one row first), verified independently by COORD-S1: 074894M A$45,712, 076291M A$47,952, 081132F A$40,520, 085458G A$44,600; each now the single active 2027 international `provider_current_tuition` row, annual, with evidence; audit events 230323 (18:36:54) and 230324 to 230326 (18:37:18), each `unverified` to `active`; Website v3 and Zoho v3 (database functions, not HTTP) both show `provider_current` annual 2027, not derived. **Counted: +4 fees (6,220 to 6,224), +0 complete** (each has its link; none has a dated 2027 intake). Audit `by` field still carries a fixed old label (`S2-Dev-B s1826`); the reason field names this assignment; generic fix in Engine-ProofToAdmission (S1-Build). Since 18:00:35: 0 D74 receipts, 0 bulk admissions. Lane A no failure since 18:27 (one run in progress at 18:42); no other target failure; stalled claims 0; no setting changed by a person; QUT unchanged (41,600 / 42,800).
- 18:47, 18:51 · Lane A failed twice (statement timeouts: a function-dependency walk; then the D74 row-unchanged check). 19 and 20 since the pause.
- 19:00 · Programme Control PC-FB-20261213-01 (feedback register reconciliation under RM0G) received in its outbox; acknowledged by COORD-S1 at 19:05; separate from P0.
- 19:05 · Hourly: **net complete 4,867 (0 in the hour)**; fees 6,224 (+4, James Cook, audited re-verification route); intakes 6,412; links 9,094. Cohort: 52 of 53 providers unchanged, James Cook exactly +4 fee flags. D74 0 receipts; bulk 0 rows. Already-filled 61% (worse; decision 7). Lane A 2 timeouts in the hour. C23 736 of 776. Stalled claims 15. Queues unchanged. No setting changed by a person (last change 17:04).
- 19:23 · D74 admitted one English row (Adelaide 115722K, IELTS 6.5 overall, receipt 231198). English is outside OD3; OD3 counts unchanged.
- 19:33 · Pilot #2241 s1944 `Engine-ProofToAdmission` merged and live (head 20261217000000); its fast-path queue holds 1,284 proof items. The intake receipt matcher still ranks receipts before the exact ordinal (Programme Control regression); 0 receipts attributed so far.
- 19:50 · PC-OD3-20261213-04 executed: the S1-Build configuration fallback is withdrawn; Federation and VU entry and JCU intakes assigned to S1-UniFinder-Sydney (unconfirmed; lane silent since 11:39); the CSU three held for human review; #2241 receipt fault sent to S1-Build for a named-approval correction.
- 19:54 to 19:56 · S1-Build recorded the Platform Admin's named approval of Engine-ProofToAdmission-Correction (one global PR; RM0 ENG-S1-20261213-PROOFTOADMISSION-CORRECTION-RM0) and of UI-CoverageCompleteness (PC-COVERAGE-20261213-01, paused behind the P0 correction).
- 20:05 · Hourly: **net complete 4,867 (0 in the hour)**; no OD3 field added; cohort unchanged since 19:02 (only the four JCU fees against 18:00). Fast path: 28 runs, 0 written. Already-filled 49% (better). Lane A 39 runs, 0 failed, streak 44. `platform-health-consolidated` fixed (19:34). **Stalled proof claims 53, new since s1944** (oldest 19:32); `d74-proof-chunks` deadlock 19:36: raised to S1-Build. C23 741 of 781. Queues unchanged.
- 20:20 · PC-OD3-20261213-05: the Sydney UniFinder lane has not acknowledged, so Federation and VU entry and JCU intakes are recorded with **no active owner** (capacity gap); an activation prompt is published (`2026-12-13/UNIFINDER-ACTIVATION-PROMPT.md`). JCU first failures are source selection (Brisbane page chosen) and reading (`calendar-v1.2.0` 0 rows; month-from-heading capability gap filed). Federation: entry start pattern does not match. VU: binding identifies 113431D, not 0101340 (identity first; 3 English rows flagged for audit). Stalled claims 48 at 20:10 (oldest 19:32), clearing about one a run.
- 20:40 · Database CPU (Platform Admin 20:23), see `2026-12-13/DB-CPU-2026-12-13-2030.md`: scheduled database work, not container traffic. Lane A 41%, lane B 28%, website sync check 18% (batch 2,000 every minute), health 5%, Zoho sync 4%, API about 2%. `validator-batch` times out every run (about 50 failures today): S1-Build. Pilot #2242 merged (head 20261217010000); fast path now holds or judges across fees, English and intakes (0 receipts); 150 link receipts on 75 courses already linked; OD3 unchanged; stalled claims 35.
- 20:58 · PC-OD3-20261213-06 acknowledged and answered. No UniFinder owner (all items unclaimed). Nothing eligible to integrate: Federation and VU are held per the package and JCU fails date proof. `maintenance_hold_v1()` is true, so the entry sweep sends nothing. Bond and Curtin binding regressions confirmed live. `NO_ROW_OFFERED` and identity suppression sent to S1-Build for a read-only reproduction. The 142 missing source gates join decision 5. **UQ 079383E became complete between 20:02 and 20:51** (fee row 751eb94a, A$56,800 annual 2027, created 11 Dec; both consumers show it) with no receipt, audit or update time: sent to S1-Build to trace. Net complete 4,868.
- 21:05 · Hourly: **net complete 4,868 (+1: UQ 079383E fee by bulk-admit receipt 5272 at 20:43, consumers show it)**; cohort shows only the 4 JCU fees and UQ against 18:00, losses 0. Fast path 60 runs, 0 written. Already-filled 24% (better). Lane A 40 runs, 0 failed; 0 target failures. `validator-batch` 4 of 4 timed out. Stalled claims 12 (from 33). **S1-UniFinder-Recovery started 21:00** and claimed Federation, VU, JCU, the 105 and the 66. Correction: the 20:58 "no receipt" for UQ was wrong. SAE 105478M fee alternates between two values.
- 21:22 · PC-OD3-20261213-07 received (one admission check from the Coverage screen, no routine SQL by university); screen access confirmed; applied from the 22:01 report. 21:18 check: no OD3 change, 0 losses, `validator-batch` timed out at 21:07, stalled claims 4.
- 21:35 · Screen check (PC-OD3-07, Coverage & completeness 21:31:55, AU, international, 2027, priority fields): 12,065 courses, **4,868 complete (0 change)**, 2,766 one short; last full hour 20:00: 80 admitted from 1,748 checks (all four fields, includes corrections). 0 target failures; `validator-batch` timed out at 21:22; stalled claims 0. **S1-UniFinder-Recovery first pass (21:22): no change made, nothing eligible tonight.** Conflicting-identity class now 160 courses: **51 share one page with siblings and lose their rows to the first printed code (engine: S1-Build; 23 would complete; same correction as 20:58 items b and c; also explains SAE 105478M)**, 109 have no page proving their registration (people or Platform Admin). Decisions 9 (15 bindings) and 10 (VU Layer 4) added. Federation scope gap filed (a heading-section rule cannot be scoped to one course). JCU registration step prepared, held until the reader reads the month-heading layout.
- 21:50 · PC-OD3-20261213-08 (engine release evidence, F-OPS.07) and -09 (20-minute read-only checks at 01, 21, 41; no SQL even for exceptions) received. No SQL from now; the last database read was at 21:44, before -09 was read. Screen 21:44:25: 12,065 courses, **4,868 complete (0)**, 2,766 one short; 1,288 checks passed proof but did not write (1,222 at 21:31). Schedule change awaits the Platform Admin. F-OPS.07: no new engine release since #2242, so nothing to mark; #2242 is **PENDING** (no comparable improvement, 0 written in 89 runs).
- 22:05 · Hourly (screen, no SQL): **4,868 complete (0)**, 2,766 one short, no decrease. Closed hour 21:00: 878 checks, 3 write receipts, 2 admissions (links only); fees, intakes and English 0. Opening overnight export committed (`2026-12-13/AU-OVERNIGHT-OPEN.csv`). Decision 9 lists ready (14 recommended, 1 for review). PC-OD3-10 (GitHub folder for all S1 messages) and -11 (overnight AU admissions) received. Fast path, claims, scheduler and `validator-batch` now unknown (owner S1-Build). Check schedule 01/21/41 running.
- 22:15 · Platform Admin 22:09: focus on the big gaps, no prompts overnight, unknowns to the build lane with a UI that gives full visibility. Visibility needs sent to S1-Build under Engine-AdmissionObservability (`2026-12-13/COORD-S1-VISIBILITY-NEEDS.md`). Overnight UniFinder work unclaimed: S1-UniFinder-Recovery is idle and its check-in could not be re-armed (permission check refused; not retried).
- 22:20 · Correction: S1-UniFinder-Recovery is **not idle**. Programme Control restarted it at 22:08 under -11; it claimed UNSW tuition (held 22:11, pages print 2026 only), Edith Cowan tuition (held 22:12, no year; calculator says 2026) and Bond tuition (claimed 22:13). My 22:15 "unclaimed" line is withdrawn. One claim table for all lanes added above.
- 22:25 · Platform Admin 22:19: where a 2027 fee is missing, fill the 2026 fee (labelled 2026; never as 2027). Rule added to the mandate; UNSW and Edith Cowan tuition reopened for 2026 fees; routed to S1-UniFinder-Recovery (configuration) and S1-Build (2026 fee admission through the normal route and consumer labelling).
- 22:30 · Screen 22:22:08: **4,868 complete (0)**, 2,766 one short; last closed hour still 21:00 (2 admissions). Claim table: Bond tuition held (audience not printed; probe captures allowed under D51/D52), Melbourne intakes held (145 bound to 2026 handbook pages; governed re-find next), Flinders intakes claimed. S1-Build 22:15: database timeout banner on Coverage, Platform health and Scheduled jobs; Queues & yield HTTP 500; `rollup-scheduler` 268 failures in 24 h; edge drift check failing daily (live `ondemand-crawl/page.ts` differs from git; `fc-extract-trial-probe` deployed but not in git). Eight Melbourne courses open to international in the catalogue but "not available to student visa holders" on their own international tab.
- 22:45 · Screen 22:42:17: **4,868 complete (0)**, 2,766 one short. S1-UniFinder-Recovery finished the first seven blocks: all held at the source (the universities' pages do not yet print 2027 values), 0 admitted; found 2026 tuition already in the catalogue (UNSW 298, Edith Cowan 144); qualified UNSW fees v23 (repaired pattern, not switched on). S1-Build: Engine-AdmissionObservability (s1947, Pilot #2244) live 22:32; new screen Coverage › Courses › Admission diagnostics; shared-page trace confirmed (Southern Cross, Torrens decided for the sibling; SAE control held); minimal option set out, needs a separate named approval. F-OPS.07 for s1947: diagnostics PASS pending COORD-S1 verification; improvement and two productive cycles PENDING. Held for the morning (no prompts overnight): UNSW v23 switch-on, Bond probe captures, Melbourne governed re-find apply, 12 Layer 4 outcome items, the shared-page correction approval.
- 23:05 · Hourly (screen, no SQL): **4,868 complete (0)**; closed hour 22:00: 521 checks, 0 receipts, 0 admissions. Admission diagnostics read: the largest classes are intakes no row offered 743 (S1-Build), calendar required 345 and binding missing 295 (UniFinder). F-OPS.07 for s1947: visibility PASS (independent read); restart survival, improvement and two productive cycles PENDING. Melbourne other-year handbook count corrected to 146 (Recovery). Next blocks routed by size: calendars and the no-row-offered class.
- 23:25 · Screen 23:21:32: **4,868 complete (0)**, 2,766 one short; closed hour still 22:00 (0 admissions). S1-Build 23:15: diagnostics 23:12 shows inflow (unresolved-identity proofs 927 to 1,185; binding missing 295 to 351; 185 new ready intake items), no row offered 743 unchanged; the 42 UNSW 2026 fee items still undecided after 41 minutes; database timeout banner on a second hourly check. "+43 intakes" was the all-courses, any-year panel, not the 2027 view (resolved). S1-UniFinder-Recovery has not claimed the calendar block routed at 23:05 (last entry 22:39).
- 00:05 (14 Dec) · Hourly (screen): **4,868 complete (0)**; closed hour 23:00: 247 checks, 0 admissions (second hour with none). The 21 UNSW 2026 fee items are re-checked each hour and held as conflicts (repeat work on unchanged keys). Binding missing grew to 379; no row offered 749. S1-UniFinder-Recovery silent since 22:39; calendar block (345) unclaimed.
- 00:25 · Screen 00:21:38 (renders for COORD-S1): **4,868 complete (0)**, 2,766 one short; closed hour still 23:00 (0 admissions). S1-Build 00:14: the database timeout banner persists for the third hourly check and its own Coverage capture did not render (monitoring failure, not zero coverage; restoration owned by S1-Build). The 21 hourly fee re-checks are 32 items held for a Layer 4 decision yet re-checked every hour without it (engine fault; stopping it needs engine code, so a named Pilot approval: added to the morning list). 42 READY fee items still undecided after 2 hours. Inflow at 23:12 was classified (not a stall). Bulk "equivalence not clean" fees 509 (UniFinder). Morning list now: UNSW fees v23 switch-on; Bond probes; Melbourne re-find apply; shared-page correction (approval); retry-condition fix (approval); 12 Layer 4 outcomes; decisions 1 to 10.
- 01:05 (14 Dec) · Hourly (screen): **4,868 complete (0)**; closed hour 00:00: 87 checks, 0 admissions (third hour with none; work is mostly re-checking filled values). No row offered 768 (+19). No new mailbox entries since 00:20. Nothing routed (no repeat of standing instructions).
- 01:45 · Screen 01:41:42: **4,868 complete (0)**. Programme Control 01:18: returns belong in the COORD-S1 outbox (accepted; 00:21 and 01:01 summarised there). Two small reader handoffs (Sydney 036741K and 108335B re-find dry run; UniSQ 089812F deadline) recorded unclaimed: no active UniFinder.
- 02:05 (14 Dec) · Hourly (screen): **4,868 complete (0)**; closed hour 01:00: 97 checks, 0 admissions (fourth hour with none). Return in the outbox.
- 02:25 · Screen 02:21:49: **4,868 complete (0)**. Firecrawl "Other" group over its daily limit (223 of 200 at 02:01; the guard did not stop calls; consumer unknown): control finding, owner S1-Build. Reader Batch 15 (four deadlines) recorded unclaimed. S1-Build: its Coverage card recovered at 02:12; timeout banner and Queues & yield 500 persist.
- 03:05 (14 Dec) · Hourly (screen): **4,873 complete (+5)**: five University of Canberra 2027 international fees admitted in the 02:00 hour (tuition 6,225 → 6,230; one short 2,766 → 2,761). First admissions since 21:00. Writer and consumer read-back not visible on the screens (S1-Build to confirm). Calendar-required class grew to 424, no row offered to 844.
- 03:25 · Screen 03:21:56: **4,873 complete (unchanged since 03:02)**, 2,761 one short. Canberra fees confirmed fast path, receipts about 02:38 (S1-Build 03:14); consumer read-back and commit time not recorded. F-OPS.07: **one** unattended productive cycle (s1947 / #2242 fast path); a second is needed. Firecrawl "Other" over its daily limit and rising (472 of 200 at about 03:00; guard failing; consumer unknown; S1-Build to propose containment with the named authority it needs; total 472 of 40,000 units, AI US$0). Deterministic fee, intake and deadline reader: 6 of 11 failed, marked stuck (S1-Build).
- 04:05 (14 Dec) · Hourly (screen): **4,873 complete (+5 since the opening)**; closed hour 03:00: 538 checks, 0 admissions. No row offered 896, calendar required 442, binding missing 393 (all growing with inflow).
- 04:45 · Coverage refresh incomplete twice at 04:41 (last good 04:21:41: 4,873 complete). One intake supersede rolled back at about 03:43 (Curtin 095949E; no loss visible; S1-Build). Firecrawl "Other" 1,045 of 200 at 04:32 and rising; consumer unknown; containment needs named authority (S1-Build alerted the Platform Admin). Reader Batch 16 (Adelaide English) recorded unclaimed.
- 05:05 (14 Dec) · Hourly (screen): **4,873 complete (+5 since opening)**; closed hour 04:00: 853 checks, 0 admissions. Calendar-required intake holds jumped to 736 (+294 in the hour) and year-unproved to 502: the overnight intake sweep is reaching courses whose universities have no approved 2027 calendar. S1-Build's 04:10 check did post (04:22).
- 05:25 · Screen 05:21:50: **4,873 complete (+5)**. **Correction (Programme Control 05:10):** the Firecrawl "Other" figures were mostly on-demand use (1,028 of 1,045 at 04:32), excluded from the automatic share; automatic use midnight to 05:00 was 17 of 200; refusals were directory sites. No breach; earlier "overrun" lines in this log are superseded. Calendar class: 43 one-short courses lack only the date (unclaimed, no UniFinder). No row offered: 114 one-short courses (S1-Build to split by cause).
- 05:45 · Screen 05:41:46: **4,873 complete (+5)**. **Correction (Programme Control 05:36):** the calendar ranking at 05:05 is withdrawn: the 294 calendar checks in the 04:00 hour were all SAE University College, whose one-short course needs tuition; 736 is a queue-item count, not courses. Publication waits and unproved availability are logged, not reported as faults. Academic-entry priority (India and Nepal): Newcastle 71, Murdoch 26, UniSQ 22, unclaimed. Firecrawl Monitor manifest and F1 to F3 update after the 07:01 close.
- 06:05 (14 Dec) · Hourly (screen): **4,873 complete (+5 since opening)**; closed hour 05:00: 424 checks, 0 admissions, 0 calendar checks. Overnight close at 07:01.
- 06:45 · Coverage refresh failed on four attempts in a row (06:21 and 06:41); last good 06:02:30 (4,873 complete). The 07:01 close will retry to 07:29, then record "not captured" with the nearest evidence if needed. Batch 17 (SAE 105478M tuition) recorded as a held configuration candidate, unclaimed.
- 07:05 (14 Dec) · **Overnight close (PC-OD3-11):** refresh succeeded at 07:01:47; closing export committed (sha256 matches the page). 22:01 to 07:01: **+5 complete (4,868 → 4,873), all University of Canberra 2027 international fees (02:00 hour)**; universities +5, colleges 0; one provider changed; no priority decrease anywhere. Closed hour 06:00: 842 checks, 0 admissions. Outside the priority fields: UNSW fee reader and fee rule now show as on (v23 or another change; owner to confirm; UNSW fees still 0).
- 07:45 · Coverage 07:26:49 unchanged (4,873 complete). Firecrawl Monitor manifest prepared (260 URLs, 228 clean; universities 30 of 45 full; not active; existing watches unknown). F1 to F3 updated in TEST-CASES (19 reviews and CSU 107934J shown separately; Newcastle 71, Murdoch 26, UniSQ 22 entry unclaimed). UNSW fees v23 activation not proven.
- 07:55 · PC-AER-20261214-01 received. CSU country losses traced from the matrix screen: 17 of 20 education countries have no active row; all 17 have replacements waiting in Layer 4 (60 rows); active rows were superseded on 8 Dec by re-reads before approval. Suspected generic persistence fault (S1-Build to reproduce); Layer 4 decisions for the Platform Admin, one by one. Coverage 07:41:39 unchanged.
- 08:05 (14 Dec) · Hourly (screen): **4,873 complete (0 since the close)**; closed hour 07:00: 731 checks, 0 admissions (fifth hour in a row with none). Programme Control 07:55 accepted the overnight report; COORD-S1 continues CQU and UniFinder ownership under PC-AER-20261214-01.
- 08:15 · CQU traced: 15 withdrawn matrix rows, all "case by case" (no published minimum), 8 Dec; 6 countries have no row (Brunei, Ghana, Italy, Nigeria, Uzbekistan, Zimbabwe); Nepal undergraduate active, Diploma withdrawn (route stays closed). Intentional withdrawal, not a lost value; outside the 87 banner.
- 08:40 · 08:21 Coverage refresh incomplete twice (last good 08:01:39). Lost countries traced at 7 universities: 53 of the 87 (CSU 17, UWA 16, Canberra 12, ACU 5, ANU, RMIT, Adelaide 1 each); 43 superseded with replacements waiting in Layer 4, 10 with no replacement. Remaining 34 at about 8 providers next. Timestamp correction recorded (08:25 entry written 08:14).
- 09:00 · All 87 lost entry countries reconciled at the 15 universities (screen only): 66 superseded while replacements wait in Layer 4, 21 with no replacement (including Melbourne India). Classes routed: S1-Build reproduce (persistence), Platform Admin (one generic correction by named approval, or Layer 4 row decisions), UniFinder re-read (unclaimed). 08:41 Coverage refresh incomplete twice.
- 09:05 (14 Dec) · Hourly (screen): **4,873 complete (0)**; closed hour 08:00: 1,781 checks (mostly re-checks of filled intakes: 1,457), 0 admissions (sixth hour in a row with none). No new Programme Control entry since 08:19.
- 10:02 (14 Dec) · Hourly (screen): **4,873 complete (0)**; closed hour 09:00: 143 checks, 0 admissions (seventh hour in a row with none; check volume fell from 1,781). No new entry addressed to COORD-S1 since 09:29.
- 11:13 (14 Dec) · Hourly (screen): **4,873 complete (0)**; closed hour 10:00: 126 checks, 0 admissions (eighth hour with none). All 87 lost entry countries checked for prior approval: 60 never approved (out of the loss total), 25 loss candidates (CDU 14, Curtin 8, Federation 2, UQ 1), 2 deliberate controls. CDU Greece, Sweden and USA live wrong values confirmed and routed to the Platform Admin.
- 11:22 · Screen 11:21:59: **4,873 complete (0)**, 2,761 one short. s1948 step 1 ready for merge (not merged). No new claim.
