# Overnight fees and intakes build: morning pack (3 Dec 2026)

**Chat:** S1-Build, overnight fees and intakes build (assignment `2026-12-03-overnight-fees-intakes-build.md`, OVERNIGHT MODE from 00:31 AEDT).
**Written:** 3 Dec 2026 04:45 AEDT. All figures come from rolled-back live probes (no interactive SQL) unless marked otherwise.

## 1. Summary

- **Stage 0 is done.** There is one route per folded job, admin #1519 is merged and the temporary probe function is deleted.
- **Track W:** seven releases are live. They make the fee writers safe and start next-year fee reads. Two more (F4, F6) are built, rehearsed and recorded, but HELD.
- **Track C (capture pipeline) was not started.** It is several days of engineering. See section 5.
- **§7 safety stop at 04:23.** Active cron jobs read 137, above the 136 line. This build added no cron job; none is double-routed, retiring or retired. Releases stopped there.
- **GitHub fault from about 03:50.** Pull request events were not delivered, so no checks started for the held pull requests. Run lookups by commit returned nothing, so a parity check failed with "parity outcome missing" although every check passed.

## 2. What is live

| Change | Pilot PR | Live (AEDT) | What it does | Read-back |
|---|---|---|---|---|
| s1541 | #1875 | 00:03 | Folded cron rows `fee-reader` and `fid-det-sweep` marked retiring and switched off | cron 139 → 137 |
| s1542 | #1876 | 00:51 | P0 intake recovery: calendar re-read lane, calendar-only selector, typed holds, coverage model | acceptance BLOCKED (no eligible cohort, see §4) |
| s1543 | #1877 | 01:14 | One route per folded job on every switch-on path; lane `fold-guard`; bounded audience-stamp pick | fold-guard running |
| s1544 | #1878 | 01:58 | F7: fee completeness scope v2 carries the fee type | capture trigger v2 |
| s1544b | #1879 | 02:18 | F7: next-year provider tuition (international) seeded as a missing scope | 115,927 v2 scopes |
| s1545 | #1880 | 02:43 | F2 and F3: no assumed audience (`not_stated` → `audience_unproven`); one fee edition per course; worker v1.0.88 | `svc_fee_ai_record` `912a8e8b…`; worker v1.0.88 live |
| s1546 | #1881 | 02:58 | F8: year-aware fee page enqueue | reader queue 0 → 410 |
| s1547 | #1882 | 03:06 | Exposure: `fee_admitted_recheck_v2` (takes adapter values) and `pipeline.fee_exposure_cohort` | 84 re-checks raised |

## 3. Outcomes overnight

- **Fee reads (F8 effect), 01:20 to 04:05 AEDT:**
  - 337 reader rows: admitted 23, unchanged 67, review 35, not yearly 49, domestic 150 (correctly not admitted), audience_unproven 13 (F2 working).
  - Years: 2027 79, 2026 130, older 119. 108 items were still queued at 04:23.
- **Next-year provider tuition scopes covered:** 4,337 at 04:05, the baseline. The ledger has not yet picked up the new admissions.
- **Exposure (F2, F3, F4):** 212 admitted fees exposed.
  - By type: F3 205, F4 7, F2 0.
  - By provider: Canterbury 102, Otago 58, Victoria University 11, Selkirk 7, Flinders 7, others 27.
  - Re-check items raised: 84. These include the Swinburne fixtures 092703G, 098002K and 111769E, which are adapter values that v1 refused.
  - Not raised: 116 (the course holds a manual value, or already has an item). Listed for you: 15.
- **Intakes:** checkpoint `p0-2026-12-02`, cohort 36,163.
  - Net new dated intakes: 0. One new course has an undated retained intake.
  - Calendar approvals by policy ran overnight (for example Lead College and Le Cordon Bleu, 02:05 to 02:35), but nothing new has reached the planner yet.
- **Spend:**
  - AI: US$0.31 today, against the US$10 ceiling.
  - Firecrawl: 45,773 credits left at 04:15, down about 150 an hour since 03:00. The `find_page` run (`18f00bf0`) is finished, so the earlier burn of about 2,900 an hour has stopped.
- **Guardrails at 04:23:**
  - Locks 7,589.
  - G3 75/48 with no drift.
  - Layer 4 pending 1,989, with no bulk settle.
  - `intake_evidence.fc_credits_day` 60, `month_unique_match` 0, `fees.respect_holds_on` 1 (none changed).

## 4. Held

| Item | State | Why held |
|---|---|---|
| s1548 (F4: adapter fee year from the page row; a same-year different amount raises a re-check, at most 20 a run) | Pilot #1885 (replaces #1883), rehearsed md5 `9de58ca6`, admin #1548 | §7 stop; GitHub started no checks |
| s1549 (F6: a row's own year note overrides the heading year; worker v1.0.89) | Pilot #1884, all checks passed except the parity read | §7 stop; GitHub parity lookup fault |
| D1 (no Firecrawl caps until 8 Dec) | not applied | no capture wave ran tonight (Track C not built) |
| D2 (AI ceiling US$10 → US$30, combined US$25 → US$30) | not applied | nothing tonight needs it (US$0.31 used); a time-bound setting needs a revert mechanism that does not exist yet |
| s1542 acceptance | BLOCKED | the planner has 0 due candidates; 135 held calendars (93 providers) need decisions |
| U1 (UTS URL recipe in served links) | not changed | it changes consumer output (G3 shape unchanged, but values served change) |
| Branch `db-schema-dump/46901958036` | not deleted | the session proxy refuses deleting a workflow-made branch |

## 5. Not done, and the plan

- **F5 (generic discipline rows never bind; "domestic students only" pages go to Layer 4).** Needs the binding rule for provider-level fee schedules, where rows are matched by title (fixture 063365E). A blanket "CRICOS or exact title" rule would also stop the course-page reads, which are bound by the page itself. Design: apply it only to rows from a document that is not the course's own bound page. Estimate: 1 release.
- **F9 (a same-year change inserts and supersedes; a field change ledger for `catalogue.courses`; cited evidence immutable).** Estimate: 2 releases (fees first, then the ledger).
- **F10 (edition status current / next / historical).** A proposal only; the bulk change is held for your decision.
- **Track C (recipes as data, discovery, qualification, the two capture lanes, webhook, batch capture).** Several days of engineering. Proposed order:
  1. Recipe table and the two proven recipes (Swinburne container, UTS view).
  2. Capture-submit and capture-collect lanes on the existing dispatcher (no new cron).
  3. Discovery and qualification.
  4. Rotation across providers.
  D1 and D2 apply once step 2 is live.

## 6. Decisions required

1. **§7 cron stop:** accept 137 active (none added by this build; the count moved between 135 and 137 overnight), or name the jobs to switch off. Then re-add `automerge` to Pilot #1885 and #1884.
2. **135 held calendars (93 providers):** approve or reject in Layer 4 › Locked bulk / calendar proposals. They decide whether intake fills move.
3. **Exposure remainder:** 15 listed values (`pipeline.fee_exposure_cohort`, state `listed`). Raise them as re-check items, or leave them.
4. **F10 edition status:** the assignment counts 225 active past-year and 110 active 2028–2030 rows (not re-read tonight). Approve the proposal before any bulk change.
5. **D2 timing:** apply the US$30 ceiling only when Track C starts.
6. **U1:** approve changing the served UTS link.

## HANDOVER and Next Actions

- If the cron stop is cleared: re-add `automerge` to Pilot #1885 (s1548) and #1884 (s1549), pushing an empty commit if no checks start. Then verify live (`adapter_overwrite_v1` edited, worker v1.0.89) and record them.
- Watch the 84 re-check items and the fee reader queue. Read next-year coverage again once the ledger catches up.
- Build F5, then F9, then the F10 proposal. Then Track C in the order of section 5.
- Check my M3 Chats document for the latest instructions, execute them, record outcomes and continue eligible work.
