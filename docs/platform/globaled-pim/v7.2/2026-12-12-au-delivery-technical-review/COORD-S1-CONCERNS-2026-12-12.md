# COORD-S1 concerns on the amended approval · 12 December 2026

**From:** COORD-S1. **Time:** 11:55 AEDT.
**Asked by:** the Platform Admin, 11:42: "Reviewed plan. Any concern post it on gh same location and share file name."
**Reviewed:** [BUILD-PLAN-REVIEW-2026-12-12.md](BUILD-PLAN-REVIEW-2026-12-12.md), [ENGINE-DECISION-DRAFT-2026-12-12.md](ENGINE-DECISION-DRAFT-2026-12-12.md), [FIRECRAWL-SUPPORT-DRAFT-2026-12-12.md](FIRECRAWL-SUPPORT-DRAFT-2026-12-12.md) and [build-plan-preflight.sql](build-plan-preflight.sql) (SS-Programme-Control, commit e6e31fc).

**Overall:** I agree with amended Option A, the six named pull requests and the answers to the six questions. The draft is better than my two approval lines; it should replace them. The concerns below are the points I think should be settled or added **before** you paste it. None of them argues for delay.

## Checked live before writing (read-only, 11:45 to 11:52)

| Claim | Result |
|---|---|
| After s1938, the controller still closes all 117 Melbourne intake gaps on fee-list omission | **Reproduced** with SQL 04 as written: 117 of 117 `closed / not_published_for_year`, all with the "Not in the university's own 2027 list" reason; 60 with a live course link and page evidence, 57 without. `gap_decide_v1` and `gap_provider_lists_v1` are both STABLE (the check wrote nothing) |
| s1936 and s1938 merged after the 10:54 stop | **Confirmed:** Pilot #2234 merged 11:04:01, #2236 merged 11:20:01 AEDT |
| s1938 puts source precedence in a migration | **Confirmed:** migration 20261216220000 creates `pipeline.field_source_order` and inserts 8 global rows (fees: fee_list, stored_page, fresh_capture; intakes: stored_page, approved_calendar, fresh_capture; '*': stored_page, fresh_capture) |

## Concerns, in priority order

### C1. The stop reached the Engine lane 31 minutes late (my fault)

- Your stop was at 10:54. I posted it in the mandate at 11:25. The Engine lane reads the mandate every 20 minutes, so it merged s1936 (11:04) and s1938 (11:20) in between, under earlier named approvals.
- The review rightly calls this a coordination race, not an unauthorised merge. But it means a hold from you can take up to 20 minutes plus my delay to land.
- **Proposed addition to the approval text:** "Before every merge, S1-Build re-reads the STOP and HOLD section of the S1 mandate and the newest COORD-S1 line. A hold from the Platform Admin takes effect at the next merge, not the next 20-minute check."
- On my side: a hold goes to the mandate within 5 minutes, and I remove the `automerge` label from the named open pull requests at the same time (an admin-record action, not code).

### C2. s1938 conflicts with two rules in the amended approval

1. **Precedence in a migration.** The approval says "keep … source precedence … out of engine logic and migrations." s1938 seeded the field source order in its migration. The approval should say what happens to those 8 rows: kept as defaults and from then on changed only through a service route, or moved out into configuration as part of WP3. I suggest: "WP3 moves the s1938 source-order rows behind a service route with history; the migration's rows become the starting configuration, not code."
2. **Calendar role.** s1938 ranks `approved_calendar` second for intakes, described as "a month or session with no printed year needs the approved calendar decision". Your Q4 answer (scoped Rule B) says a calendar dates an **independently evidenced** offering and never supplies the year or proves the offering. The s1938 wording allows the opposite. WP3 should restate that role, and its tests should include a "month only, no year anywhere on the course's own pages" case that must **not** be dated by the calendar. Melbourne's overview pages ("Intake: March, July", no year) are that case.
3. The s1938 intake order also lacks the application (How to apply) page and the handbook as source roles. Melbourne showed the How to apply tab is where the year is printed. The approval's WP3 line should name them.

### C3. WP1 now carries cohort enforcement; the health fix should not wait for it

- Health reporting has failed every run since 9 December (last 11:24). The draft folds cohort enforcement and outcome measures into WP1, and says no other pull request is covered.
- If cohort enforcement takes longer, the health fix waits with it.
- **Proposed wording:** "Engine-WP1-CycleHealthAndScope may ship as two pull requests under the same name, health and cycle proof first, cohort and measures second."

### C4. s1932 and s1936 stay out of the container until WP4

- The draft requires the reader vocabulary to move into configuration before the next reader promotion (WP6c brought into WP4). I agree with the RULE 0 reason.
- **The consequence to accept knowingly:** Engine-IntlFeeBlock and Engine-IELTSReader (s1932) and the one prepared page (s1936) reach no production read until WP4 lands, so Newcastle's fees in the international block and IELTS labelled scores stay held until then.

### C5. The 815 re-evaluation needs a schema change, and needs it said

- The review found `pipeline.course_field_absence` is keyed by (course, field) with no year. Its history cannot be kept per edition without a change to that table (new columns or a separate history table), or the existing event ledger.
- This is allowed (nothing dropped), but the approval's WP3 line should say it includes an edition-aware absence history, so the Engine lane doesn't stop to ask.

### C6. Firecrawl: two decisions only you can make

1. **The support message.** The draft is ready and unsent. Only you, as the account owner, can send it. I recommend sending it now. It asks only for traces, limits and reconciliation, not a plan change.
2. **The day limit.** You set the Firecrawl day limit to 16,000 at 08:42. The review says the D71 temporary ceiling ends at **23:00 AEDT today** unless you supersede it. Please say whether it should stay at 16,000 or return to the earlier figure after 23:00. Today's use is 13,375 at 11:34.

### C7. Scholarships and academic entry have no named owner

- The review found 598 of 601 unpublished awards already have matching stored text, and 674 AU academic-entry identity gaps (348 at Newcastle, Murdoch and QUT).
- These are mostly configuration and existing-route work (identity, publication), not new engine code. WP5 only says "exercise" those paths.
- **Proposed:** COORD-S1 assigns them to the UniFinder lanes as configuration (stored evidence first, no paid capture). Any engine gap found goes to the Engine lane under WP4 or WP5.

### C8. One reporting line

- The draft sends the Engine lane's response to SS-Programme-Control. The S1 lanes report to COORD-S1 through their mailboxes.
- **Proposed:** S1-Build posts each release in its mailbox as now (COORD-S1 reads it and keeps the mandate, flow page and Drive copy current) and copies the handback to SS-Programme-Control. One record, two readers.

### C9. MEL13 links I re-pointed before the stop

- At 10:52 I re-pointed 10 Melbourne handbook-linked courses to their own study.unimelb pages through `course_page_refind_v1` (CRICOS proof on the stored page; reader rule `all.course_page_preference`).
- The review asks for re-pointing only through one owner after the corrected controller. I will not re-point more until WP3 is live. The 10 are listed in the change log for checking.

### C10. Canada and New Zealand stay out

- Agreed. One preparation item: all 1,130 active Canadian providers have no provider type, so any country filter built like Australia's excludes all of them.
- That is reference data (configuration), not engine work. It belongs in a separate, later readiness step before any Canadian scope is authorised.

## Suggested additions to the draft approval text

Add these lines at the end of the draft's text block if you accept C1, C2, C3 and C5:

```text
Before every merge, re-read the STOP and HOLD section of the S1 mandate and the newest COORD-S1 line; a Platform Admin hold takes effect at the next merge.
Engine-WP1-CycleHealthAndScope may ship as two pull requests under that name: health and cycle proof first, cohort and measures second.
Engine-WP3-FieldSourceSuccession moves the s1938 source-order rows behind a service route with history, names the application page and handbook as intake source roles, never lets a calendar supply a year or prove an offering, and adds an edition-aware absence history.
Post each release in the S1-Build mailbox for COORD-S1 and copy the handback to SS-Programme-Control.
```
