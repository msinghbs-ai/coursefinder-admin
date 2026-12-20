# P0 incident register: scheduler recovery and OD3 delivery (single record)

**Owner of this register:** COORD-S1 (independent monitoring, coordination and acceptance). **Engineering owner:** S1-Build (sole integration owner). **Reports to:** the Platform Admin and SS-Programme-Control, through GitHub Admin.
**Opened:** 13 Dec 2026 11:35 AEDT.
**Assignments:**
- Platform Admin via SS-Programme-Control, 12:21: P0 operational recovery, scheduler monitoring and OD3 delivery across all 53 providers.
- Consolidated direction, 13:48: [handover](https://github.com/msinghbs-ai/coursefinder-admin/blob/e0181a9bac17fb0383ab5e1604e6b99b1f559313/docs/platform/nz-enrichment-brief/2026-12-13-au-od3-coordination-handover.md).
- **PC-OD3-20261213-02** (Programme Control 16:24, corrects -01): [seven-field plan](2026-12-13/SEVEN-FIELD-ENGINE-PLAN.md) · [dashboard SQL](2026-12-13/SEVEN-FIELD-DASHBOARD.sql) · [snapshot](2026-12-13/SEVEN-FIELD-SNAPSHOT.csv).
- **PC-OD3-20261213-01** (Platform Admin direction 16:07 through SS-Programme-Control): [brief](https://github.com/msinghbs-ai/coursefinder-admin/blob/456d732694335034bd5f89eab76348244e6c4f9f/docs/platform/globaled-pim/v7.2/coord-s1/2026-12-13/OD3-DELIVERY-BRIEF.md) · [dispatch](../../v7.4/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md) · [queries](2026-12-13/OD3-CANDIDATES-AND-C23.sql).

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

## Platform Admin decision, 15 Dec 2026 (sent to COORD-S1 at 14:10): Torrens hold, CRICOS ENGINE BLOCKED, S2 independence

Verbatim:

> PLATFORM ADMIN DECISION
>
> 1. Torrens
> Hold the 2026 fee schedule. No manual upload for now.
> Continue looking for accessible official 2027 evidence.
> Do not repeatedly attempt blocked URLs.
>
> 2. CRICOS — CORRECTION REQUIRED
> I attempted retirement twice at 13:15 AEDT.
> Both failed with confirmed database statement timeouts.
> 1,041 remain held, zero retirement receipts.
> Stop reporting this as awaiting Platform Admin action.
> Record as ENGINE BLOCKED and escalate to S1-Build.
>
> 3. S2 independence
> The combined export request is an immediate workaround.
> I want a permanent solution allowing S2 lanes to obtain
> their own authorised read-only evidence and diagnostics
> without depending on S1-Build for routine exports.
>
> Prepare a proposal using existing governed routes,
> including stored evidence, mapping configuration,
> binding checks, capture details and admission diagnostics.
>
> 4. Engineering
> Maintain the 14:30 export checkpoint.
> Require actual commits, deliverables or named blockers.
> Do not interrupt reader/admission engineering.
>
> 5. Reporting
> Separate activity from measurable coverage gains.
> Report new fields, newly complete courses, refreshed
> values and unresolved blockers separately.
>
> Continue all independent work.

**Recorded by COORD-S1 at 14:12.**

**CRICOS status: ENGINE BLOCKED** (owner S1-Build).
- The Platform Admin pressed Approve retirement for run `93dd62bd` **twice at 13:15 AEDT**. **Both failed with a database statement timeout.**
- 1,041 courses remain held. **Zero retirement receipts.**
- **Correction:** COORD-S1's 13:01 checkpoint said "not executed; waiting for the Platform Admin", and so did its 14:01 checkpoint (#2445, "Not executed at 14:02:06 … Waiting for the Platform Admin"). From 13:15 that is wrong: the action was taken and the engine failed. The banner still on screen at 14:02 is consistent with the failed attempts. Those lines are withdrawn.
- The register's R1 to R8 checks wait until the retirement succeeds.

**Torrens:** the 2026 fee schedule is held, with no manual upload. S2-Fee continues looking for accessible official 2027 evidence and does not retry blocked URLs.

**Reporting from now on:** activity (checks, receipts) is kept apart from coverage, and these are reported separately:
- new fields;
- newly complete courses;
- refreshed values;
- unresolved blockers.

## Platform Admin CRICOS final decision, 15 Dec 2026 (sent to COORD-S1 at 12:50)

Verbatim:

> PLATFORM ADMIN — CRICOS FINAL DECISION
> 15 December 2026
>
> I approve the full retirement scope of 1,041 courses
> across 487 providers for the following run only:
>
> 93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a
>
> CRICOS edition: 1 December 2026
> Expected course-ID MD5:
> 5c38b798eea9ba5872beed672842a3bc
>
> The 455 historical manual edits are acknowledged.
> Zero active locks must be reconfirmed.
>
> S1-Build: return the fresh fingerprint and current
> membership count immediately. Do not wait for the
> next scheduled checkpoint.
>
> Provided these match, I will execute the retirement
> through my own signed-in Platform Admin session.
>
> Do not execute on my behalf.
>
> The 17 November plan must never be approved separately.
> No automatic successor enrichment transfer.
>
> After execution, independently verify:
>
> - 1,041 course and registration retirements.
> - Website v3 and Zoho exclusion.
> - Search index refresh.
> - Removal from active enrichment demand.
> - Preservation of historical evidence.
> - Review of the 11 providers left without courses.
> - Revised university coverage denominator.
> - No further acquisition spend on retired courses.
>
> Continue v7.4 engineering independently.
>
> The next engineering evidence expected is the working
> branch and first implementation commit for
> Engine-V74-ReaderAdmissionAlignment.
>
> Do not delay implementation for further routine
> diagnostics or the CRICOS execution.

**Recorded by COORD-S1 at 12:52.**

**Status:**
- Approved in scope: run `93dd62bd` only, 1,041 courses.
- **Not executed.** The Platform Admin executes it in their own session once S1-Build's fresh fingerprint and count match.

**Pre-execution checks:**

| # | Check | Owner | State at 12:52 |
|---|---|---|---|
| P1 | Fresh course-id md5 = `5c38b798eea9ba5872beed672842a3bc` and count 1,041 | S1-Build | **requested now**; last reads 11:50 and 12:15–12:22 matched |
| P2 | Zero active locks among the 1,041 | S1-Build, reconfirm | S1-Build 12:25: 0 (`pipeline.manual_locks` 1 row, not in the set) |
| P2a | COORD-S1 signed-screen cross-check (Human Edits & Periodic Audit › All Human Edits, 12:5x) | COORD-S1 | **3 open human-edit locks platform-wide, all descriptions:** Melbourne 093590C course description; a Media Design School course (NZ); Victoria University (Sydney and Brisbane) university description. **None is a departing AU course.** 093590C is "Current" in the register (last seen 1 Dec). Locked field updates waiting: none. S1-Build to reconcile "1 open" (12:25) against the 3 shown |
| P3 | The screen offers only the 2 Dec run | COORD-S1 | 12:42: one banner ("1041 courses left the register"), one Approve retirement button; the 17 Nov plan is not offered |

**After execution, COORD-S1 verifies (R1 to R8):**

| # | Verification | Evidence COORD-S1 will use |
|---|---|---|
| R1 | 1,041 course and registration retirements | Layer 1 Register banner cleared or run state; S1-Build's post-check count by lifecycle and registration status; a sample on the course screen (archived or retired) |
| R2 | Website v3 and Zoho exclusion | Signed read-back of a sample of retired codes (the 10 complete courses first), with keys verified revoked |
| R3 | Search index refresh | Projection or search heads advanced for the retired courses (S1-Build); a sample absent from Courses search with the active filter |
| R4 | Removal from active enrichment demand | Coverage in scope 12,065 → 11,630 (AU International 2027, fixed cohort); Admission diagnostics queue items on retired courses closed |
| R5 | Historical evidence kept | Evidence and receipts counts unchanged for a sample; no physical delete (S1-Build audit counts) |
| R6 | The 11 providers left without courses | List with S1-Build's successor note; each reviewed for lifecycle and provider publication. **No automatic successor transfer** |
| R7 | Revised university denominator | Coverage: university scope and priority complete (4,875 → about 4,865), reported as retirement and not as a gain |
| R8 | No further acquisition spend on retired courses | Hourly export and Firecrawl or capture activity for retired codes over the next two cycles (S1-Build telemetry) |

## Platform Admin direction 15 Dec 2026 12:41 (immediate delivery coordination): product decisions and CRICOS final recommendation (recorded by COORD-S1 at 12:43)

**Product decisions** (Platform Admin, to COORD-S1, 12:41). Words kept:
- "I accept research terms as intake candidates where the course explicitly offers that research period and the applicable official calendar establishes commencement. Rolling commencement remains rolling."
- "I accept externally hosted university documents as first-party evidence when directly linked from the university's official website and their authenticity, current edition, audience and course applicability are established." This applies to the Torrens investigation (S2-Fee).
- "2026 fees remain labelled 2026. Never count them as 2027 coverage."
- These decisions grant no new production write, capture or activation authority.

**What follows from them:**
- Curtin's P5 group (77 research-degree courses, S1-Build 11:50) is no longer blocked on a product question. It still waits for the Curtin recovery, the trimester and calendar staging, and Curtin's resumption.
- COORD-S1 counts 2026 fee fills apart from 2027 coverage in every scorecard.

**CRICOS final recommendation** (decision C; reconciled at 12:43):

| Check | Evidence | Result |
|---|---|---|
| Edition | S2-L1 live check 12:06 ("Updated 01/12/2026"); run evidence `abd3b6da` last modified 1 Dec 08:03 | **Current.** The held run *is* the comparison of the register to the latest edition, so no code can have "returned" since |
| Route and scope | S1-Build 12:25: `layer1_approve_departures(p_run_id, p_reason)` refuses unless the plan is held; retires the plan's `departed_keys` recomputed at approval; never touches the 17 Nov plan; no subset possible | **All or nothing for run `93dd62bd`** |
| What the screen shows (COORD-S1, 12:42:31) | Layer 1 Register › CRICOS Providers, Courses and Locations: **one** banner ("1041 courses left the register…") and **one** Approve retirement button, on the 2 Dec run (24,917 rows, 1,042 departed) | The 17 Nov plan is not offered on this screen |
| Membership digest | S1-Build 11:50 and 12:15–12:22: 1,041, course-id md5 `5c38b798…` | Unchanged between the two reads. COORD-S1 cannot recompute it without SQL. **S1-Build re-reads it immediately before the Platform Admin acts** |
| The 25 "lock" cases | S1-Build 12:25: **0 of 1,041 hold an active lock** (`pipeline.manual_locks` 1 row platform-wide; `human_edit_audit` 1 open; neither in the set); 455 have manual-edit history | **Reconciled:** S2-L1 classified the 25 from the **29 Nov manual-lock exports, which predate D46** (5 Dec 07:15, every manual lock released). They are historical edits, not active locks. Retirement changes only lifecycle and registration status, which the manual-fact guard does not cover. Historical edits do not stop the retirement (Platform Admin 12:41). Escalation (b) does not apply |
| Successor pairs (12) and deferred keys (44) | Layer 4 successor proposals | Separate. No automatic transfer of values |

**Recommendation for the Platform Admin's signed-in session (one action):**
1. S1-Build posts the 1,041 digest re-read at the time (md5 `5c38b798…` expected).
2. Open Layer 1 Register › CRICOS Providers, Courses and Locations › the banner "1041 courses left the register" › **Approve retirement**.
3. Reason (266 characters):

   > PA decision 15 Dec 2026 11:27 (B, C): retire courses absent from current CRICOS edition 1 Dec 2026. Run 93dd62bd, 1,041 courses, md5 5c38b798. 0 active locks; 455 with manual-edit history retired by decision. No successor transfer. 17 Nov plan 802d8928 not approved.

4. **Do not press "Run now" or "Check source"** before or after. A second plan of the same edition would be another held proposal.

**Afterwards:** S2-L1 provides the reconciliation evidence and COORD-S1 verifies (decision E). The cohort projections (11,630 in scope, 4,865 complete) stay **projections** until then.

## Platform Admin decision, 15 Dec 2026 (sent to COORD-S1 at 11:27): Layer 1 CRICOS retirement and CSU containment

Verbatim:

> PLATFORM ADMIN DECISION — 15 DEC 2026
> LAYER 1 CRICOS RETIREMENT AND CSU CONTAINMENT
>
> A. CSU 029254F
>
> Select Withdraw now, I monitor.
>
> I authorise immediate withdrawal of the specific
> reconfirmed receipt 270308 through the governed route.
>
> Monitor for readmission hourly and report any recurrence
> immediately.
>
> Prepare the CSU offshore-campus reader correction in
> parallel using stored evidence and local tests.
>
> Do not activate or qualify a new mapping while the
> mapping-version selection defect remains unresolved.
>
> The permanent protection against readmission of
> withdrawn evidence remains an engineering priority.
>
> B. LAYER 1 CRICOS RETIREMENT
>
> I confirm the following standing business requirement.
>
> Every course confirmed to have departed the authoritative
> CRICOS register must be retired from the active Australian
> catalogue, regardless of its enrichment completeness,
> existing fees, intakes, scholarships or admission status.
>
> This work proceeds independently of Curtin recovery,
> v7.4 engineering and Layer 2 enrichment.
>
> A missing successor is not a reason to retain a course
> which has genuinely departed CRICOS.
>
> Preserve historical records, evidence, audit history
> and successor relationships. No physical deletion of
> canonical course records.
>
> Do not automatically transfer enrichment to a successor
> without separately verified identity.
>
> C. CURRENT HELD RETIREMENT
>
> Programme Control independently verified:
>
> Run ID
> 93dd62bd-90b2-4cfe-a41c-4ea64d05aa5a
>
> Register total 24,917.
> Departed keys 1,042.
> Courses awaiting retirement 1,041.
> Automatic threshold 499.
> Failed 0.
> Rejected 0.
> Conflicted 0.
>
> All 435 previously identified active international
> university courses match this held retirement cohort.
>
> S1-Build and S2-L1 must immediately establish:
>
> 1. Why the latest completed import is 2 December.
> 2. Whether a newer authoritative edition is available.
> 3. Whether any subsequent imports were blocked by
>    the existing retirement hold.
> 4. Whether any departed courses have since returned.
> 5. The full provider and course impact of the latest
>    confirmed retirement population.
>
> Prioritise confirming current edition completeness
> and membership. Do not delay retirement for completion
> of Layer 2 data or successor enrichment.
>
> Return the exact latest safe retirement action for my
> signed-in Platform Admin session.
>
> Do not apply an older held edition or approve overlapping
> retirement runs.
>
> D. PERMANENT SYNCHRONISATION
>
> Investigate the Layer 1 scheduler and all sources shown
> as Needs attention.
>
> Separate:
>
> - Required scheduled registers.
> - Failed or overdue scheduled registers.
> - Manual reference sources.
> - Deliberately paused sources.
> - Obsolete or superseded sources.
> - Sources awaiting configuration.
>
> The CRICOS retirement threshold remains a safety control.
>
> Design the correction so a held retirement decision
> cannot indefinitely prevent subsequent register
> synchronisation or reconciliation.
>
> A newer complete edition must supersede stale departure
> proposals and reinstate genuinely returned registrations
> through the governed lifecycle mechanism.
>
> E. DOWNSTREAM RECONCILIATION
>
> Once retirement is applied, verify:
>
> - Catalogue lifecycle and registration status.
> - Website v3 and Zoho exclusion.
> - Search index refresh.
> - Removal from active enrichment demand.
> - No further capture or reader spend on retired courses.
> - Preservation of historical evidence and receipts.
> - Recalculated coverage denominators.
> - Separate reporting of retirement versus enrichment gains.
>
> S2-L1 owns reconciliation evidence.
> S1-Build owns engineering and governed integration.
> COORD-S1 owns independent verification.
>
> Continue through the existing mailbox.
> Return the first actionable retirement decision immediately.

**Recorded by COORD-S1 at 11:29.**

**A. CSU 029254F.**
- Withdrawal of receipt 270308 is authorised through the governed route (`security.d74_receipt_withdraw_v1`). Executor: S1-Build.
- COORD-S1 monitors hourly for readmission on two signed screens:
  - the course detail for 029254F, where "August 30 2027" must not reappear;
  - hourly-export intake receipts for Charles Sturt.
- **Baseline before withdrawal** (course detail, 10:15): intakes "Session 1 2027", "Session 2 2027", "August 30 2027"; Online; Port Macquarie.

**C. Signed-screen facts read by COORD-S1 at 11:3x** (Layer 1 Register › "CRICOS Providers, Courses and Locations"; read only, nothing clicked except the row):

| Item | Screen |
|---|---|
| Health | **Due** |
| Last run | Completed **2 Dec 2026 06:56** (20 min 59 s) |
| Checked / loaded | **Checked 2 Dec 06:05**, loaded 2 Dec 06:56. **No check since** |
| Schedule | Weekly. **Next 9 Dec 2026 05:36, now 6 days past and not run** |
| Register | 24,917 course rows, 189 evidence, change −1.1% |
| Against the previous register | 59 new, 2,124 changed, 22,734 unchanged, **1,042 departed** |
| Courses applied | 2,183 (59 new, 0 changed, 24,858 unchanged) |
| Held message | "1041 courses left the register, more than the automatic limit of 499. A Platform Admin must approve the retirement." Button: **Approve retirement** |

- **Agrees with Programme Control** on register total, departed keys and courses awaiting retirement. The run ID is not shown on this screen.
- **Also needs attention:** "CRICOS Institutions: institution type" was last run 5 Nov (weekly, next 17 Dec). The Layer 1 list shows Needs attention 20, Due 1, Paused 20, Healthy 16 (input to D).

**COORD-S1 hypothesis for item C1 and C3 (not proven):**
- The source has not even been *checked* since 2 Dec 06:05, so the weekly run due on 9 Dec never started.
- Its timing matches the pipeline-maintenance drain S1-Build reports: DRAINING for 284 h at 07:13 on 15 Dec, so since about 3 Dec 07:00.
- Either the drain or the held retirement may be stopping the schedule. S1-Build to confirm which.

**Public indicator for item C2** (research only, not platform evidence):
- data.gov.au publishes CRICOS "Providers, Courses and Locations" snapshots near the start of each month (for example 2025-12-01, 2026-01-02, 2026-02-02 and 2026-03-02).
- If that holds, the 2 Dec load may still be the latest authoritative edition, and the next one would be due in early January 2027.
- S1-Build / S2-L1 must confirm from the source itself.

**First actionable retirement decision (COORD-S1 view; for the Platform Admin's signed-in session only after both checks below are returned on main):**
1. **Check 1, edition:** S1-Build or S2-L1 shows the newest authoritative CRICOS edition, and that it is the 2 Dec edition loaded by the held run (date and resource identity). If a newer edition exists, **do not approve**: the newer run must supersede the held proposal (decision C, "Do not apply an older held edition").
2. **Check 2, returned courses:** S2-L1 shows that none of the 1,041 is registered again in that edition. Any returned course is listed and must not be retired.
3. **Then the action:** Layer 1 Register › "CRICOS Providers, Courses and Locations" › **Approve retirement**, with a reason quoting this decision and the run ID.
   - S1-Build confirms beforehand that the button applies exactly the 1,041 of run 93dd62bd, and whether it can exclude any returned course.
   - If it cannot exclude a returned course, that course decides whether a subset route is needed first.
4. **No overlapping run.** "Run now" and "Check source" are not pressed while the decision is open, unless S1-Build confirms they do not start a second retirement proposal.

**Denominators (E):**
- The 435 active international university courses in this cohort sit inside the fixed AU cohort of 12,065. After retirement, COORD-S1 reports the cohort before and after.
- Retirement effects are reported separately from enrichment gains. The fixed-cohort baseline in the hourly table is restated, not silently changed.

## Platform Admin consolidated decision, 15 Dec 2026 (sent to COORD-S1 10:39): Curtin P0 and admission recovery

Verbatim:

> PLATFORM ADMIN — CONSOLIDATED DECISION
> 15 December 2026
> Programme Control v7.4 — Curtin P0 and admission recovery
>
> This supersedes the previous unsent decision prompt.
> Continue all existing authorised engineering work in parallel.
>
> A. CURTIN RECOVERY
>
> I accept the full corrective scope of 485 defective evidence
> records, including the 273 pre-release records from 12 December
> and the 104 proposed restorations.
>
> This is approval of corrective scope only. Do not execute
> the bulk withdrawal paste yet.
>
> Programme Control has independently reviewed all 485 records
> and identified three potential date collisions.
>
> CRICOS       Receipt    Date
> 074577B      206889     30 Aug 2027
> 074652G      206919     30 Aug 2027
> 093141F      218751     30 Aug 2027
>
> All three were incorrectly extracted from the application
> opening date for Trimester 1, 2028.
>
> However, their course pages also identify Trimester 3, 2027,
> and Curtin's official academic calendar identifies
> 30 August 2027 as the Trimester 3 commencement date.
>
> S1-Build must immediately establish course, campus,
> international audience and calendar applicability for these
> three records.
>
> Where independently supported, prepare corrected evidence
> and replacement lineage through the governed routes.
>
> Do not retain incorrect evidence simply because a date
> happens to coincide with a genuine commencement.
>
> If these three cannot be resolved promptly, prepare a
> separate recovery manifest for the remaining 482 records,
> retaining the three exceptions for independent resolution.
>
> Rehearse any revised manifest, rollback, preconditions,
> checksums and negative tests again.
>
> COORD-S1 independently verify the final recovery scope.
>
> Return the final paste and execution instructions to me.
> Execution remains reserved for my signed-in session.
> No bulk withdrawal execution is authorised by this message.
>
> The previous 490 versus 485 discrepancy is reconciled by
> Programme Control.
>
> Inactive receipts
> 204047, 204049, 204050, 206874.
>
> Valid active Semester 2 receipt
> 268997.
>
> Record this reconciliation in the existing incident register.
>
> B. CURTIN MAPPING V32
>
> I approve the narrowly scoped configuration correction
> removing the unsafe generic dated pattern.
>
> Preserve all other mapping behaviour.
>
> Curtin remains paused.
>
> Do not activate or qualify the corrected version through
> any route that could unintentionally make it effective
> because of the outstanding max(version) defect.
>
> Where isolation cannot be guaranteed, retain the tested
> configuration staged until the engine correction is proven.
>
> Before resuming Curtin, invalidate and rebuild affected
> pending candidates from corrected evidence.
>
> Include all candidates arriving after the pause.
> No reuse of stale evidence or automatic replay of the
> previously generated 319+ candidates.
>
> C. TEMPORARY ROW RECHECK CONTROL
>
> I approve temporarily changing
>
> admit.row_recheck_per_run = 50 to 0
>
> to contain repeated NO_WRITER_ROW processing.
>
> This protected change must occur through my own signed-in
> Pipeline settings session.
>
> Provide the exact navigation and reason text.
> Do not execute it as service owner, reproduce my session
> or mirror the protected settings route.
>
> Keep admit.presence_wake_per_run at 0.
>
> Record deferred legitimate rechecks and provide a controlled
> recovery plan when the permanent fix is deployed.
>
> D. PERMANENT ENGINE CORRECTION
>
> Continue the existing authorised
> Engine-BoundedIntakePresenceWake work.
>
> The correction must cover both presence wake and the
> NO_WRITER_ROW retry-marker defect.
>
> Mandatory acceptance conditions:
>
> 1. Durable retry state survives re-hold and settlement.
> 2. Each unchanged key is reconsidered only once per
>    relevant evidence or input revision.
> 3. No repeated scanning of exhausted keys.
> 4. Bounded selection, execution time and database work.
> 5. One defective key cannot consume the admission tick
>    or prevent unrelated providers progressing.
> 6. Reproduction against the 13,201 previously checked
>    keys and the 26 repeatedly retried keys.
> 7. Demonstrate recovery of genuinely eligible deferred
>    keys following restoration of settings.
>
> E. MAPPING ACTIVATION DEFECT — PART H
>
> Continue the Part H proposal immediately.
>
> Inventory every production path that selects a qualified,
> tested or maximum mapping version instead of the explicitly
> activated version.
>
> Cover readers, container dispatch, candidate generation,
> replay, validation, admission and recovery paths.
>
> Require a single authoritative active-version selection
> mechanism with auditable version lineage.
>
> Testing or qualification must never implicitly activate
> a mapping.
>
> Reconcile the 633 exposed writes individually against
> their active-version behaviour and stored source evidence.
>
> Prioritise Curtin, CSU, CQU and Murdoch.
> Complete the outstanding CSU 029254F investigation.
>
> Return the consolidated named engine package for approval.
> No separate engine release authority is granted here.
>
> F. UPSTREAM NORMALISATION AND CALENDAR RESOLUTION
>
> The three Curtin exceptions are mandatory regression cases
> for the v7.4 reader and normalisation design.
>
> The reader/container must establish semantic meaning
> before producing writable candidates.
>
> For named teaching periods, resolve dates using verified
> institutional calendars with matching course, year,
> campus, audience and teaching-period applicability.
>
> Preserve both course evidence and calendar evidence.
>
> Application windows, events, orientation, census dates
> and other unrelated dates must never become commencement
> dates solely through date-pattern matching.
>
> A correct-looking value with incorrect evidence does not
> pass acceptance.
>
> G. PRODUCTIVE CYCLE ACCEPTANCE
>
> Cycle 1 reconciliation is accepted for accounting only.
>
> 1,170 opening + 44 new - 239 admitted - 469 held = 506.
>
> Zero courses gained their first 2027 intake.
> 60 admissions require Curtin recovery.
>
> This is not successful coverage acceptance.
>
> Continue the existing cycle monitoring, but distinguish
> queue drainage from actual gap closure.
>
> For the 469 newly held keys, report recoverability and
> responsible module for every reason, particularly:
>
> 250 FIELD_HELD_LEFT_TO_SWEEP
> 120 INTERNATIONAL_VIEW_UNPROVED
> 34 TARGET_YEAR_UNPROVED
> 26 NO_WRITER_ROW
> 25 RULE_B_APPROVED_CALENDAR_REQUIRED
>
> Explain why remaining incomplete courses are not producing
> eligible candidates.
>
> Do not wait for further empty admission cycles before
> investigating upstream supply.
>
> H. COORD-S1 INDEPENDENT ACCEPTANCE
>
> Verify:
>
> - Final recovery manifest and three collision cases.
> - Correct restored values against original evidence.
> - All affected courses on Website v3 and Zoho.
> - No stale Curtin candidates admitted after recovery.
> - No unintended mapping activation.
> - Correct source semantics for admitted values.
> - Genuine first-field and complete-course gains.
> - Two comparable productive post-fix cycles.
> - No regression in existing retained valid data.
>
> Continue existing mailbox and incident register.
> No duplicate design documents or unnecessary CI activity.
>
> Curtin remains paused.
> Production release remains on hold.
>
> Continue independently within existing authority and
> return only genuinely outstanding decisions.

**Recorded by COORD-S1 at 10:42.**

### A. 490 against 485: reconciled (Programme Control)

The 5 receipts PC counted that are not in the recovery manifest are:
- the inactive receipts **204047, 204049, 204050 and 206874**;
- the valid active Semester 2 receipt **268997**.

None of the five belongs in the withdrawal. COORD-S1 checked that none appears in the manifest (`9a70e474…`). The item is closed.

### A. Collision cases: the three named, and a COORD-S1 note that there may be more

**The three named cases** are in the manifest as `insert` / `application_window` / 2027-08-30, with no restore:
- 074577B, receipt 206889;
- 074652G, receipt 206919;
- 093141F, receipt 218751.

**The same three trimester courses also carry 11 Jan 2027 and 17 May 2027 rows**, and so do the Minerals and Energy Economics courses:

| Date | Rows | Courses (receipt) |
|---|---:|---|
| 11 Jan 2027 | 4 | 072466C (206413), 074577B (206885), 074652G (206915), 093141F (218747) |
| 17 May 2027 | 6 | 018030B (206864), 050596G (206849), 072466C (206415), 074577B (206887), 074652G (206917), 093141F (218749) |

Public signs (research only, not platform evidence) that these could be Trimester 1 and Trimester 2, 2027 starts:
- the WA public sector Study Assistance page lists Curtin 2027 application deadlines of 9 Jan (Trimester one) and 8 May (Trimester two);
- Curtin's competitive-offer-rounds page shows the trimester application windows for these courses.

**S1-Build** should check both dates against Curtin's official 2027 academic calendar (trimesters), with the same course, campus and audience applicability, before the final manifest is cut. If they collide, they join the exceptions, so 485 becomes 472 rather than 482.

**Answered by S1-Build at 11:00; COORD-S1's note is withdrawn.** Curtin's stored calendar evidence `cf76e279` gives the 2027 trimesters as 4 Jan, 3 May and 30 Aug. No 2027 period starts on 11 Jan. On 17 May there are only ELB census, last-enrolment and SSAF dates. 10 May is Block Session 4, which the five education courses do not offer. The only collisions are the three 30 Aug rows. They **stay in the withdrawal**, because each row's evidence is the Trimester 1, 2028 application-opening date (decision A). **The final scope is 485, unchanged** (paste `3205ac65…`, row-id md5 `455f064f…`, re-verified live by S1-Build at 10:41).

5 rows dated 10 May 2027 on education courses (004005G, 0101413, 023985G, 098318A, 102809K) should be checked the same way.

**The rule stands either way:** incorrect evidence is never kept just because its date coincides with a real start.

### C. Navigation and reason text for the Platform Admin (`admit.row_recheck_per_run` 50 → 0)

Located read-only on the signed screen at 10:4x. COORD-S1 changed nothing.

**Navigation:**
1. Platform settings › **Settings**.
2. Find the setting in either of two ways:
   - tab **Pipeline steps** › section **D74 checks**, row **"Admission: NO_WRITER_ROW keys offered again per run"** (key `admit.row_recheck_per_run`);
   - or press **/** and search for "NO_WRITER_ROW keys offered again", then open the single result.
3. Confirm the current value reads **50**, set it to **0**, enter the reason below, and save.
4. Leave **"Admission: intake keys offered again per run"** (`admit.presence_wake_per_run`) at **0**.

**Reason text (proposed):**

> P0 containment, Platform Admin decision 15 Dec 2026 part C: temporary 50 → 0 to stop the NO_WRITER_ROW recheck loop (s1957 retry marker dropped on settlement). Deferred rechecks are recorded by S1-Build for controlled recovery after Engine-BoundedIntakePresenceWake is deployed. admit.presence_wake_per_run stays 0.

**After saving:** S1-Build records the deferred keys (`NO_WRITER_ROW`, 26 at 10:04). COORD-S1 confirms the value and the audit event on the screen at the next hourly check.

### B. Mapping v32 and the `max(version)` defect: consequence for the Platform Admin to weigh

- S1-Build's 10:20 entry says v32 is prepared, not applied, and v28 stays active.
- While v31 (with the `dated` pattern) stays the highest qualified Curtin version, every path that reads `max(version)` keeps reading v31. That is why 7 contaminated Curtin candidates arrived after the pause.
- Qualifying v32 would stop that, but it is exactly the implicit activation route that part B rules out.
- The decision text already keeps v32 staged, so the consequence is that contaminated candidates keep arriving while Curtin is paused. Part B already requires them all to be invalidated and rebuilt before Curtin resumes.
- **Recorded as a consequence, not a request.** COORD-S1 counts post-pause Curtin arrivals at each hourly check.

### G. Cycle 1 accounting: checked

- The arithmetic holds: 1,170 + 44 − 239 − 469 = **506**.
- 0 courses gained a first 2027 intake.
- 60 of the 239 admissions are Curtin rows in the recovery manifest.
- **Recorded as accounting only, not coverage acceptance.**

### H. COORD-S1 independent acceptance checklist

| # | Check | Evidence COORD-S1 will use | Status |
|---|---|---|---|
| H1 | Final recovery manifest and collision cases | re-cut manifest md5, the row-id md5 in the paste precondition, the exceptions list (3 named, plus the 11 Jan / 17 May / 10 May check) | **Scope verified at 485 (11:0x).** Files and checksums unchanged since COORD-S1's 10:01 check. The three 30 Aug cases stay withdrawn, per decision A. The extra candidates were checked against the stored Curtin calendar and are not collisions. Still open: the post-execution checks |
| H2 | Restored values against original evidence | the 104 restore targets (all Semester 2, 19 Jul 2027) against their original evidence and receipt | open |
| H3 | All affected courses on Website v3 and Zoho | signed read-back of all 238 courses, with key revocation verified | open |
| H4 | No stale Curtin candidates admitted after recovery | hourly export (Curtin receipts), diagnostics, a key-level list from S1-Build | open |
| H5 | No unintended mapping activation | the qualified-above-active inventory (14 providers, 20 combinations) before and after; Curtin active version unchanged until the engine fix | open |
| H6 | Correct source semantics for admitted values | quote-level sample per provider per cycle; Newcastle 121 and CSU 029254F first | open |
| H7 | Genuine first-field and complete-course gains | fixed cohort (12,065) first-field and complete counts, against a baseline with the Curtin wrong rows removed | open |
| H8 | Two comparable productive cycles after the fixes | cycle reconciliation in the same form as cycle 1, plus H6 and H7 | open |
| H9 | No regression in retained valid data | Curtin 631 → 250 active 2027 rows after the paste; no change outside the manifest | open |

Curtin remains paused. The production release remains on hold. **No bulk withdrawal is authorised.**

## Incident-specific exceptions: protected actions executed outside the Platform Admin's session (P0 Curtin, 15 Dec 2026)

**Platform Admin decision, 15 Dec 2026 10:12 AEDT, to COORD-S1 (verbatim):**

> Platform Admin decision — P0 Curtin incident only.
>
> I retrospectively accept the following two emergency containment actions performed by S1-Build:
>
> 1. admit.presence_wake_per_run from 50 to 0, audit event 269890.
>
> 2. Curtin provider pause, audit event 270691.
>
> Record these as incident-specific exceptions, including the actual execution identity, method, reason and evidence.
>
> This does not establish standing authority to mirror protected Platform Admin operations.
>
> All future protected actions remain subject to the existing authenticated administration requirements.
>
> Preserve and reconcile the original approval wording. Do not represent this retrospective acceptance as prior approval of the execution method.
>
> Continue independent verification and Curtin recovery. No production bulk withdrawal is authorised by this message.

**Status:** each action is **accepted retrospectively by the Platform Admin at 10:12**. The execution method (service-owner mirroring of a protected screen route) was **not approved in advance**.

**Standing authority created: none.** From 10:12, every protected action needs the Platform Admin's own authenticated session.

| # | Action | Executed (AEDT) | Audit event | Execution identity | Method | Reason | Evidence | Original approval wording |
|---|---|---|---|---|---|---|---|---|
| X1 | Setting `admit.presence_wake_per_run` 50 → 0 | 09:08:28 | 269890 | S1-Build, acting as the service owner (as recorded by S1-Build). The actor field of event 269890 has **not been read by COORD-S1** (no SQL) | A direct write mirroring `public.admin_toolsets_write`, used because that route needs the Platform Admin's signed-in session | The s1957 presence wake rescanned 13,201 already-checked intake keys every tick (80 s each, 0 matches), used up the tick budget, and stopped job selection from 08:48 | S1-Build 09:36 entry (main `a1f459a`, `S1-BUILD-TO-COORD-S1.md`): effective value read back as 0; from 09:09, 235 keys written by 09:20; the ready queue fell from 1,170 to 781 | S1-Build cites "Platform Admin approval 09:0x". **The wording is not in GitHub.** To be quoted verbatim by S1-Build and reconciled here |
| X2 | Curtin provider pause in `engine_provider_controls` | 09:26:46 | 270691 | S1-Build, acting as the service owner (as recorded by S1-Build). Actor field not read by COORD-S1 | A direct write mirroring `security.engine_control_v1` `provider_pause` | Containment of wrong Curtin 2027 intake dates (P0 Curtin) | S1-Build 09:34 check: 7 fast-path and 5 `d74-verified-intakes` runs after the pause, 0 Curtin writes, 312 Curtin keys kept `ready`. COORD-S1 hourly export: Curtin 144 / 47 in the 09:00 hour, unchanged from 09:35 to the hour's close; 0 in the 10:00 hour at 10:02 | S1-Build cites "the Platform Admin's written approval". **The wording is not in GitHub.** To be quoted verbatim and reconciled here |

**Still to reconcile (owner S1-Build; COORD-S1 checks):**
- the original approval wording for X1 and X2, quoted verbatim;
- the actor and method recorded in audit events 269890 and 270691;
- the 07:42 and 08:17 approval texts.

Until then, the wording column says "not in GitHub". Neither action is described anywhere as prior approval of the execution method.

### Mapping exposure: qualified mapping newer than the active one (Programme Control investigation 09:56, reconciled by COORD-S1 at 10:16)

**Programme Control found** 13 providers and 20 provider-module combinations where a newer **qualified** mapping sits above the active module version. Since 12 Dec, 633 D74 receipts were written under those newer manifests. These are **exposure records, not confirmed wrong writes.**

| Provider, field | Receipts under a newer qualified manifest | Known so far | Next check (owner) |
|---|---:|---|---|
| Curtin intakes | 490 | P0: 485 wrong rows in the recovery manifest (S1-Build 10:05). PC's 490 against 485: S1-Build to name the 5 | Recovery paste waits for the Platform Admin's decision (S1-Build) |
| Newcastle intakes | 121 | Hourly export: 2 receipts in the 08:00 hour and 117 in the 09:00 hour. One spot check, 029749E, is consistent with commencements (22 Feb and 16 Aug 2027, both Mondays, labelled February 2027 and Semester 2 2027). Not proof for all 121 | Compare the field configuration hash and quotes for all 121 (S1-Build) |
| Melbourne fees | 10 | not checked | Configuration hash and quote (S1-Build) |
| Sydney intakes | 6 | not checked | same |
| UTS fees | 3 | not checked | same |
| Sydney fees | 2 | not checked | same |
| Charles Sturt intakes | 1 | **P0 review: 029254F**, see below | S1-Build |

**Charles Sturt 029254F** (Bachelor of Business Studies; receipt 270308; 30 August 2027; active mapping 11, manifest 15, where version 15 added a broad month/date pattern).
- COORD-S1 read the course detail screen at 10:15. It shows delivery **Online**, campus **Port Macquarie**, and intakes "Session 1 2027", "Session 2 2027" and a separate **"August 30 2027"**.
- Whether that date is a commencement for this course and campus is **unverified**. It may be the row S1-Build flagged at 09:36, a CSU date beside an offshore partner campus (Jilin University).
- The canonical row is active. Owner S1-Build: quote the row's evidence and campus context. COORD-S1 makes no withdrawal recommendation until then.

**Engine cause (generic):** several engine paths read `max(version)` where the state is qualified or active, so a qualified mapping is used without being activated. It is tracked in the v7.4 consolidated direction (Part H). The fix is an engine change and needs a named Rule 0 approval. No configuration workaround is assumed.

**Curtin quarantine:**
- Programme Control saw 319 READY keys at 09:54; COORD-S1 read 319 READY intakes on diagnostics at 10:04.
- 7 keys arrived after the pause, so proofs from the contaminated pattern are still being queued.
- None of the READY keys was selected after the pause.
- Contaminated candidates stay quarantined until the `dated` pattern is removed from Curtin's mapping, and are re-prepared before Curtin is reactivated.

**Intake key cohort, resolved:**
- 82 original keys, + 26 by 08:12, + 26 at 08:22 and 08:28, + 29 at 09:46 = **163 observed**.
- S1-Build's "52 beyond the 82" is the two 26s. COORD-S1's 10:01 "52 against 26" item is closed.
- **Current outcomes of the original 108:**

  | Outcome | Keys |
  |---|---:|
  | not_lacking | 48 |
  | held | 45 |
  | ready | 14 |
  | written | **1** |

- The written key is Canberra **099021K**, receipt 270778, 15 February 2027, with active canonical evidence matched.
- COORD-S1's course detail screen at 10:15 shows it as "Semester 1 2027", consistent with Canberra's Semester 1 2027 start used in scenario 03.


## Hourly control table, 53 providers (12,065 eligible courses)

Baseline 12:27 (where not measured then, the first measurement is named). Previous 14:01 (15 Dec). **Current 15:01 (15 Dec)**, from the Coverage & completeness screen (no SQL), read at 15:02:26 AEDT (completeness snapshot built 14:51) (seven-field and Priority 3 views); fixed cohort baseline PA-P0-ADMISSION-RECOVERY-01 at 12:52: 12,065 / 4,873 / 2,761 / all seven 2,724 / academic entry 5,538, Australia, all 53 providers, International courses, 2027, Priority fields. Closed hours 20:00 and 21:00: **not captured** (the hourly export at 22:03 is still the 20:04:49 measure; the screen still names 19:00 as the last full hour. The two-hourly reading at 21:01 is withdrawn: the measure did not refresh at about 22:04 either), kept separate. Checks, queue items and courses are reported separately. Opening export: [`2026-12-13/AU-OVERNIGHT-OPEN.csv`](2026-12-13/AU-OVERNIGHT-OPEN.csv); closing export: [`2026-12-14/AU-OVERNIGHT-CLOSE.csv`](2026-12-14/AU-OVERNIGHT-CLOSE.csv). Returns for each check are in the COORD-S1 outbox.

| Metric | Baseline | Previous (14:01) | Current (15:01, 15 Dec) | Change | Remaining | Owner |
|---|---:|---:|---:|---:|---:|---|
| Official links | 9,094 (13:05) | 75.4% | 75.4% | 0 | 2,971 | UniFinder |
| International 2027 tuition | 6,207 (13:05) | 51.6% | **51.7%** | +1 course (unattributed) | 5,834 | UniFinder |
| Dated 2027 intakes | 6,411 (13:05) | 53.1% | 53.1% | 0 | 5,653 | UniFinder; S1-Build |
| **All three (courses)** | 4,853 | 4,875 | **4,875** (4,865 after CRICOS retirement: 10 complete courses are departing) | **0 this hour. Total +2 since 12:52 (one overnight, one in the 09:00 hour), neither attributed nor retained** | 7,191 | |
| Priority one short (Priority 3 view) | 2,761 (12:52) | 2,762 | 2,762 | 0 | | |
| Seven-field one short (top card) | 2,590 | 2,592 | 2,592 | 0 | | |
| All seven fields (P0 cohort) | 2,724 (12:52) | 2,724 | 2,724 | 0 | | |
| Academic entry present (P0 cohort) | 5,538 (12:52) | 45.9% | 45.9% | 0 | | |
| Decreases | | 0 | **0** | | | |
| **Closed hour 14:00 (hourly export measured 15:01:47)** | | 13:00: 288 checks, 7 RMIT link receipts (refreshed) | **14:00: activity 610 checks, 47 link receipts on 34 course-fields (QUT 11, UQ 11, Swinburne 10, Adelaide 1, Canberra 1); new fields 0; newly complete 0; refreshed 34 (link share unchanged 75.4%); fees, intakes, English 0 receipts; Curtin 0; Charles Sturt 0.** Earlier: 13:00 | **13:00: 288 checks (links 200, intakes 67, fees 21); 7 official-link receipts on 7 RMIT course-fields; link share unchanged 75.4% (refresh or re-point, no new link); intakes 0; fees 0; Curtin 0; Charles Sturt 0.** Earlier: 12:00 | **12:00: 26 checks (fees 19, intakes 7); 5 intake receipts on 5 course-fields, all CQU (newer-than-active mapping v26 > v20); 0 first-field or complete-course gain; Curtin 0; Charles Sturt 0.** Earlier: 11:00 | **11:00: 53 checks (intakes 32, fees 21); 3 intake receipts on 2 course-fields: CQU 2/1, Murdoch 1/1, all from newer-than-active mappings (Part H exposure); Curtin 0; Charles Sturt 0.** Earlier: 10:00 | **10:00: 19 checks (all fees), 0 receipts; 0 intake checks; Curtin 0.** Earlier: 09:00 | **09:00: 880 checks (intakes 835, fees 43, English 2); intakes 332 receipts / 208 course-fields: Newcastle 117/99, Curtin 144/47 (wrong-date classes; none after 09:35, 0 in the 10:00 hour so far), Torrens 28/22, UniSQ 21/21, Federation 8/7, UQ 4/4, Canberra 4/4, Swinburne 3/2, VU 2/1, CSU 1/1; fees 1 (Swinburne)**. Earlier: 08:00 | **08:00 (first hour after #2258): 225 checks (intakes 208, fees 17); 94 intake write receipts on 44 course-fields** (Curtin 69/20, UniSQ 12/12, UQ 6/6, Newcastle 2/2, Torrens 2/2, ACAP 2/1, Canberra 1/1); fees 0. Priority intake share and complete count unchanged at the 08:54 snapshot, so these fields gain no course on the priority view yet. Earlier: | **06:00: 57 checks (fees 28, English 27, intakes 2), 0 receipts. 07:00: 26 checks (all fees), 1 write receipt (Victoria University (Sydney and Brisbane), fees, 1 course-field)**. Earlier: 05:00 26 checks, 0 admitted. 02:00 hour: 1 fee from 76 checks (S1-Build telemetry); 03:00 and 04:00 hours unknown (coverage fold HTTP 500) | | | S1-Build |
| Passed proof, no write (rolling 24 h, checks) | | 501 | 500 (15:02) | | | S1-Build |
| Lost entry countries (PC-AER-20261214-01) | | 87 (66 replacement waiting, 21 none) | **87, prior approval checked for all 87 (row drawers, 10:12 to 11:06):** **60 never approved** (kept out of the loss total); **27 had an approved Layer 4 item**: CDU 14, Curtin 8, Federation 2, UQ Australia 1, and two deliberate controls (Sydney Australia, RMIT Germany). So **25 loss candidates**; whether each row was ever active is unknown (F2). See the outbox entry of 11:16 | | | S1-Build; Platform Admin; UniFinder |
| Live wrong values (CDU, confirmed 11:12) | | — | **3 active:** Greece "GPA of 1" (page 13 out of 20); Sweden "GPA of 1" (page 11.5 out of 20); USA "980" (one of five alternatives) | | | Curator or Platform Admin |
| F-OPS.07 | | one productive cycle | **one** (02:00 hour); 14:00, 15:00 and 17:00 hours wrote 14, 54 and 216 link receipts with no net link or course gain; nineteen hours since with no net priority gain (20:00 and 21:00 by coverage; their export not refreshed) | | | COORD-S1 |

### Same-cohort scorecard (PC-V73-27), 20:01 (unchanged at 21:01 except where the control table says otherwise)

| Measure | Fees | Intakes | Links | Source |
|---|---|---|---|---|
| Net gap reduction since 12:52 (courses) | 0 (51.6%) | 0 (53.1%) | 0 (75.4%) | Coverage 20:02 |
| Receipts, 18:00 and 19:00 hours | 0 | 0 | 0 | hourly export 20:04:49 |
| Changed values / evidence refreshes / unchanged checks | 0 / unknown / 12 already filled | 0 / unknown | 0 / unknown | hourly export (refresh not split) |
| Holds and errors (diagnostics 20:02, queue items) | binding 44, year 82, band missing 22, native conflict 40, outside band 18, already held left to sweep 4,003 | no row offered 4,149 (oldest 4 days), year 957, calendar 766, binding 549, international view 481, mapping 257, proof not ready 220, quote 115, period 76, campus 20, left to sweep 1,635 | n/a | Admission diagnostics |
| READY (eligible, not yet decided) | 42 (policy exclusions and identity, per S1-Build) | n/a | n/a | diagnostics |
| Offers and writer decisions | unknown (s1954 trace not on a signed screen) | unknown | unknown | |
| Retained values / Website and Zoho parity | no new value to check / unknown (no approved read-only path) | same | same | |

## Admission queue register (PA-P0-ADMISSION-RECOVERY-01; one register, distinct keys)

Source: signed Admission diagnostics cohort export (no SQL). Distinct keys are counted per class; classes are never summed. Each check reconciles closing = opening + new + returned − admitted − newly held, and lists scope corrections separately.

| Class (fixed cohort AU 2027) | Snapshot | Keys | Distinct courses | Identity | Newest arrival | Oldest queued | Admitted | Evidence |
|---|---|---:|---:|---|---|---|---:|---|
| No row offered, intakes | **opening 14:07** | 4,143 | 263 resolved (742 keys); 3,401 keys unresolved | 18% resolved, 82% unresolved | 14 Dec 11:28 AEDT (0 in the last hour) | 13 Dec 19:33 AEDT (s1944 backfill) | 0 | [`2026-12-14/QUEUE-NO-OFFER-INTAKES-1407.csv`](2026-12-14/QUEUE-NO-OFFER-INTAKES-1407.csv) (sha256 `4835165db0ffada4…`) |
| No row offered, intakes | **closing 15:06** | 4,143 | 263 resolved; 3,401 unresolved | unchanged | none since 11:28 | 13 Dec 19:33 AEDT | 0 | re-export 15:06: **identical key set** (count, sum, XOR, min and max all match the 14:07 file). **Opening 4,143 + new 0 + returned 0 − admitted 0 − newly held 0 = closing 4,143** |
| No row offered, intakes | **closing 16:03** | 4,149 | 263 resolved (old) + 3 new resolved courses | old 4,143 unchanged; 6 new keys resolved | **14 Dec 15:30 AEDT** (6 keys: 0100200, 068924E, 000704A, two each), the first arrivals since s1952 went live | 13 Dec 19:33 AEDT | 0 | old part matches 14:07 exactly (count, sum, XOR). **Opening 4,143 + new 6 + returned 0 − admitted 0 − newly held 0 = closing 4,149** |
| No row offered, intakes | **closing 17:03** | 4,149 | unchanged | unchanged | none since 15:30 | 13 Dec 19:33 AEDT | 0 | identical to 16:03 (old 4,143 sum and XOR match; the same 6 new keys). **Opening 4,149 + 0 − 0 − 0 = closing 4,149** |
| No row offered, intakes | **closing 18:0x** (re-export between 18:02 and 18:05) | 4,149 | 267 queued codes; 3,401 keys unresolved | unchanged | none since 15:30 | 13 Dec 19:33 AEDT | 0 | identical to 17:03: old 4,143 sum `tnkiz` XOR `9fd`; new 6 `gvb` to `gvo`, all at stage offer, state judged. **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149**. S1-Build's signed trace: the 6 new keys were each offered once, and the writer's recent batches hold no decision for their pages (first failure offer → writer) |
| No row offered, intakes | **closing 19:03** | 4,149 | 267 queued codes; 3,401 keys unresolved | unchanged | none since 15:30 | 13 Dec 19:33 AEDT | 0 | identical to 18:0x (old sum `tnkiz` XOR `9fd`; new `gvb` to `gvo`). **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149**. s1954 (live 18:38) measured the 6 new keys: same course, would be held TARGET_YEAR_UNPROVED today; closed as NO_ROW_OFFERED (a final state) because the writer returned without a decision at 15:30. **Corrected 20:06: whether an admissible value was lost at 15:30 is unknown (writer response not stored; PC-V73-26 §3).** Older 4,143: verdict counts asked of S1-Build |
| No row offered, intakes | **closing 20:05** | 4,149 | 267 queued codes; 3,401 keys unresolved | unchanged | none since 15:30 | 13 Dec 19:33 AEDT | 0 | identical to 19:03 (sixth identical reading). **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149**. s1955 (Pilot #2257, merged 19:36; live release 20261217140000 at 20:02) applies to new offers only; the historical set is not reopened |
| No row offered, intakes | **closing 21:02** | 4,149 | unchanged | unchanged | none since 15:30 | 13 Dec 19:33 AEDT | 0 | identical to 20:05 (seventh identical reading). **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149** |
| No row offered, intakes | **closing 22:03** | 4,149 | unchanged | unchanged | none since 15:30 | 13 Dec 19:33 AEDT | 0 | identical to 21:02. **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149** |
| No row offered, intakes | **closing 06:05 (15 Dec)** | 4,149 | unchanged | unchanged | none since 15:30 (14 Dec) | 13 Dec 19:33 AEDT | 0 | identical to 22:03 (diagnostics as of 06:04, release 20261217140000). **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149** |
| No row offered, intakes | **closing 07:02** | 4,149 | unchanged | unchanged | none since 15:30 (14 Dec) | 13 Dec 19:33 AEDT | 0 | identical to 06:05. **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149** |
| No row offered, intakes | **closing 08:04** | 4,149 | unchanged | unchanged | none since 15:30 (14 Dec) | 13 Dec 19:33 AEDT | 0 | identical to 07:02. **Opening 4,149 + 0 + 0 − 0 − 0 = closing 4,149**. Separate class on the same screen: intakes `NO_WRITER_ROW` **82, oldest 11 h** (59 at 07:13, S1-Build) |
| No row offered, intakes | **closing 09:02 (screen count only)** | 4,149 | not exported | not exported | n/a | 4 days | 0 | screen count 4,149 at 09:02 (release 20261217160000); the cohort export returned no file twice (09:03, 09:04), so the key set is **not verified** this hour. `NO_WRITER_ROW` no longer listed (108 at 08:22, PC). READY intakes 1,048 (26 h); FIELD_ALREADY_FILLED intakes 5,151 |
| No row offered, intakes | **closing 10:04 (screen count only)** | 4,149 | not exported | not exported | n/a | 4 days | 0 | screen count 4,149. **`NO_WRITER_ROW` intakes back: 26, oldest 1 h** (after the release fix); `NO_WRITER_DECISION` intakes 6 (27 h); READY intakes 319 (13 h; Curtin's 312 paused keys are kept ready); ADMITTED intakes 422 |
| No row offered, intakes | **closing 11:01 (screen count only)** | 4,149 | not exported | not exported | n/a | 4 days | 0 | screen 4,149. `NO_WRITER_ROW` intakes 26 (2 h): the 26 Victoria University keys looping on recheck (S1-Build 10:50; deferred-recheck register); `SUPERSEDE_ROLLED_BACK` intakes 8 (31 h); READY intakes 319 (Curtin 321 per S1-Build 10:56, all from v31 jobs) |
| Queued proofs with no course | 13:42 screen | 4,637 | n/a (unresolved) | unresolved | not shown | not shown | 0 | Admission diagnostics |
| READY fees · English | 13:42 screen | 42 · 24 (52 of 68 never offered) | not exported yet | resolved | not shown | 15 h · 3 days | 0 | S1-Build release 2 |
| Passed proof, no write | 14:04 screen | 944 **checks** (24 h events, not keys) | n/a | n/a | n/a | n/a | 0 | Coverage |

- All 4,143 no-offer keys are reporting year 2027, stage offer, state judged; 3,968 have one attempt, 175 have 2 to 4.
- Most-repeated queued courses: 088597E (19 keys), 105477A, 108446F and 113154J (15 each), 010599C (12).
- Distinct eligible: **not yet proven for any key**. Sample of 197 resolved keys (S1-Build release 2): 104 already filled by the other course, 54 binding missing, 19 year unproved, 15 calendar required, 4 international view, 1 admitted. These are candidates for configuration, not eligible writes.
- Net course gains since 12:52: **0**. Regressions: 0 measured.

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
| **Source correctness of admitted values (Programme Control 09:56, added 15 Dec)** | **No.** Consumer parity is not enough: post-remediation productive cycles must also show that each admitted value is correct against its own source (P0 Curtin) |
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

- File index (GitHub is the primary record from 14:00): [`README.md`](README.md); standing rules: [`MANDATE.md`](MANDATE.md); mailboxes: [`mailbox/`](../../v7.4/coord-s1/mailbox)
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
- 11:45 · Screen 11:42:48: **4,873 complete (0)**. Coursefinder-Pilot #2245 (s1948 step 1) merged and deployed 11:26, signed at 1440 px only; parity 0 of 39. Batch 19 Southern Cross English: 4 rows routed to S1-Build (pins to recheck), 120526E held (quote belongs to another course). UWA Kenya mapping not yet claimed.
- 12:05 (14 Dec) · Hourly (screen): **4,873 complete (0)**; closed hour 11:00: 187 checks, 0 admissions (ninth hour with none). Supabase · UWA Kenya entry table mapping saved as version 2, trial, by S1-UniFinder-Recovery (11:58, existing route; no read, admission or consumer change); an earlier version 1 exists and is not visible. Batch 19 Southern Cross English call held by S1-Build for want of a named executor. Coursefinder-Pilot #2245 and #2246 signed at 1440 and 412 px; parity 0 of 39.
- 12:25 · Screen 12:21:56: **4,873 complete (0)**. Platform Admin 12:11 approved Engine-ValidatorBatchBound and UI-AdmissionDiagnosticsCohort (S1-Build; not started at 12:22). S2-AER started 12:07 on Macquarie entry (held; disclosed 10 unauthorised read-only SELECTs). No active Curator role holder (removed 17 Nov): CDU corrections fall to the Platform Admin. Griffith entry source unowned for capture. Consumer read path for Website and Zoho still missing.
- 12:44 · PC-V73-02 consolidated return: registers match by ID (milestones 59 with RM0G, engagements 421, internal 28 with both IR-017); 0 closures. Layer 1: CRICOS edition held by its departure guard (1,041 departures, 2 Dec); NZQA failed on a progress-write timeout at 400 of 418; no restart. F2: the s1776 release record proves supersession happens only at approval; the full live definition is not in any release record. `platform-health-consolidated` failing again (42 in 24 h).
- 12:47 · Correction: the line above was first headed 12:55, a time not yet reached. It was written at 12:44 (merged 12:46, GitHub).
- 13:02 (14 Dec) · **PA-P0-ADMISSION-RECOVERY-01 received 12:58: admission recovery is the top priority.** Fixed cohort 12:52: 12,065 / 4,873 / 2,761 / all seven 2,724 / entry 5,538, unchanged at 13:00:44. Closed hour 12:00: 153 checks, 0 admissions (tenth hour with none). Backlogs not summed: 1,001 checks passed proof without writing (24 h events), 4,143 no-offer intake items (oldest 4 days), 4,637 proofs without a course (+91). Sample trace ar:180: the proof belongs to a sibling course (identity, not eligible). s1950 and s1951 approved 12:11, no commits at 13:02: escalated.
- 13:24 · s1950 (msinghbs-ai/Coursefinder-Pilot #2247) merged 13:18:39 and deployed (release 20261217040000; Deployed UAT passed); diagnostics only. s1951 first commit 13:12, no PR. Cohort 13:21:50 unchanged (4,873). Live cohort trace of 800 of 4,143 no-offer intake keys: 86% row decided for another course, 9% proof matches no unique course, 4.6% writer made no decision (candidate engine stall). READY fees 42 and English 24 never attempted.
- 13:43 · s1951 (msinghbs-ai/Coursefinder-Pilot #2248) merged 13:36 and deployed; `validator-batch` first success 13:37 (95 of 96 failed in 24 h; last failure timed out inside `website_v2_tuition`). F-OPS.07 pending. Coverage refresh failed twice at 13:42 (last good 13:21:50, 4,873). Backlogs stationary: no-offer intakes 4,143, proofs without course 4,637, READY fees 42 and English 24 never attempted: escalated to S1-Build.
- 14:05 (14 Dec) · Hourly: **4,873 (0)** at 14:04:12; closed hour 13:00: 335 checks (links 300, binding-held 250), 0 admissions (eleventh hour). `validator-batch` succeeded at 13:37 and 13:52 (two in a row); yield not shown. Engine-IntakeRowIdentity approved 13:58. 099434M (ar:6683): Website v3 serves the tuition; Zoho per field not measured; the drawer shows 27 Oct provenance, not the 14 Dec receipt (S1-Build to reconcile).
- 14:23 · Cohort 14:22:33 unchanged (4,873). s1950 release 3 (#2250) live 14:10; s1952 Engine-IntakeRowIdentity in PR (#2251). READY never offered 52: 10 provider type, 42 unexplained (ar:5542 is 2026, never selectable). Decision requested: Engine-ReadySelectionTrace (record per-run selection facts). ar:185 not eligible (intake already held; binding pending).
- 15:07 (14 Dec) · Hourly: 4,873 (0) at 15:05:05. Closed hour 14:00: 837 checks, 14 official-link receipts (QUT 10, Swinburne 4), no change in link share: no net gain. No-offer intake queue 4,143, identical key set to 14:07 (stationary). Validator six consecutive successes 13:37 to 14:52; yield unmeasured. s1952 live 14:45. Correction: the four examples are dated-2027 intake gaps (months only); the candidate values stay unsafe.
- 15:29 · The 263 distinct queued no-offer intake courses were checked one by one on the signed course list (15:24 to 15:29): all 263 lack a dated 2027 intake (229 months only); 117 hold a 2027 fee. Real gaps, not proven eligible. Configuration routed to Recovery, Flinders and RMIT first. Coverage refresh failed twice at 15:22 (last good 15:05:05, 4,873).
- 15:43 · All approved engine scopes live: s1953 Engine-EntryRowPersistence merged 15:29 (live release 20261217100000). All 52 never-offered READY keys explained (42 are 2026, 10 provider type, 0 unexplained); READY escalation closed; Engine-ReadySelectionTrace not needed. Remaining blockers are configuration or protected decisions. Coverage refresh failed again at 15:42 (last good 15:05:05).
- 16:04 (14 Dec) · Hourly: 4,873 (0) at 16:02:21. Closed hour 15:00: 576 checks, 54 official-link receipts (Victoria University 44, Sydney 9, Southern Cross 1), link share unchanged: no net gain. Queue 4,143 → 4,149: old keys unchanged; 6 new resolved keys at 15:30 (first since s1952). Recovery silent since 14:25 with the 69 Flinders and RMIT codes unclaimed: escalated. S2-Admission-Shadow: no return.
- 17:05 (14 Dec) · Hourly: 4,873 (0) at 17:01:48; closed hour 16:00: 137 checks, 0 receipts. Queue 4,149 unchanged. Recovery claimed Flinders (35) then RMIT (34) at 17:03; it runs only on a Platform Admin paste. S2-Admission-Shadow: no pickup (escalated). Griffith source facts read for S2-AER (reading since 29 Oct, 1 try, credits_refused). Correction: the 16:43 CSU reads were at 16:42 to 16:43, not 16:44 to 16:47.
- 18:05 (14 Dec) · Hourly: 4,873 (0) read 18:02 to 18:05. Closed hour 17:00: 648 checks, 216 official-link receipts over 113 course fields (Curtin 79, Western Sydney 24, Flinders 10), link share unchanged: no net gain. Queue 4,149 unchanged (fourth reading). Recovery: 0 of 69 safely actionable (#2274); two causes routed (#2275). S1-Build: C6 live (Pilot #2255, 17:55); s1953 keeps 0; the 6 new keys fail at offer → writer, not at another course. Correction: #2271's trace reads were 17:22 to 17:23; #2275's Layer 1 Register read was about 17:41 to 17:42, not 17:47.
- 19:04 (14 Dec) · Hourly: 4,873 (0), priority one short 2,761, at 19:02:09. Closed hour 18:00 not captured (hourly source last measured 18:02:23; routed to S1-Build). Queue 4,149 unchanged (fifth reading). s1954 live 18:38: six new keys held TARGET_YEAR_UNPROVED, closed NO_ROW_OFFERED by the tick; validator 0 waiting (corrected at 20:06: whether an admissible value was lost at 15:30 is unknown). Platform Admin approved Engine-AdmissionDecisionConsolidation (PC-V73-25); NoDecisionRequeue overlaps it (auto-retry question put to the Platform Admin). Consolidation review #2290 and #2291.
- 20:06 (14 Dec) · Hourly: 4,873 (0), priority one short 2,761, at 20:02:25. Hourly measure resumed (measured 20:04:49): 18:00 hour 40 checks, 0 receipts; 19:00 hour 15 checks, 0 receipts. Queue 4,149 unchanged (sixth). s1955 live (release 20261217140000). Scorecard added (PC-V73-27). Correction: the 19:03 row and 19:04 log line no longer say no eligible value was lost; that is unknown. PC-V73-29 candidate found: 6 Sydney courses with link and intake, fee proved and held only FEE_LEVEL_BAND_MISSING (22 keys).
- 21:03 (14 Dec) · Hourly: 4,873 (0), priority one short 2,761, at 21:02:12. Closed hour 20:00 not captured (hourly measure last refreshed 20:04:49; appears to refresh about every two hours). Queue 4,149 unchanged (seventh). No lane record since 20:22. Sydney routes A (HDR calendar) and B (fee band) wait for a Platform Admin paste to Recovery (text in the 20:21 outbox entry).
- 22:03 (14 Dec) · Hourly: 4,873 (0), priority one short 2,761, at 22:02:31. Closed hours 20:00 and 21:00 not captured: the hourly measure has not refreshed since 20:04:49 (two hours; the 21:01 two-hourly reading is withdrawn). Queue 4,149 unchanged. No lane record since 21:22. Sydney routes still waiting for a Platform Admin paste to Recovery.
- 06:05 (15 Dec) · Resumed on the Platform Admin's 05:36 instruction (23:01 to 05:01 scorecards not taken). Coverage 06:04: **4,874 priority complete (+1, unattributed)**, priority one short 2,762, fees 51.7%. Closed hour 05:00: 26 checks, 0 admitted. Queue 4,149 unchanged. #2258 (s1956 + s1957) release-ready; scenario 29 passed (2,401 updates, 0 unaccounted); scenario 03 blocked on configuration (106359K binding). Routed: scenario 03 rebind, JCU 2027 calendar qualification, Batches 23 and 24 to the integration lane.
- 07:03 (15 Dec) · Hourly: 4,874 (unchanged since 06:04), priority one short 2,762, fees 51.7%, at 07:02:19. Screen still names 05:00 as the last full hour (06:00 not closed on screen). Queue 4,149 unchanged. Consumer read-back (s1958) live: 8 of 8 on Website v3 and Zoho v3 (S1-Build 06:15). #2258 still held by Programme Control (PC-V73-41).
- 08:04 (15 Dec) · Hourly: 4,874 complete (0), priority one short 2,763 (+1: one Victoria University (Sydney and Brisbane) fee receipt in the 07:00 hour, 26 checks); 06:00 hour 57 checks, 0 receipts. Queue 4,149 unchanged; `NO_WRITER_ROW` intakes 82 (oldest 11 h). S1-Build re-bound 106359K in production at about 07:5x under the Platform Admin's conditional release approval of 07:42 (as recorded by S1-Build; the approval text is not in GitHub); scenario 03 passed on the local rebuild; #2258 still open, clearance asked of Programme Control. 95 more Canberra courses with the same `/2027` difference wait for a Platform Admin decision.
- 09:04 (15 Dec) · **Pilot #2258 (s1956 + s1957) merged 08:29:59 (`ad8825b80`) under the Platform Admin's approval of 08:17; Deploy on merge, Security gates and Deployed UAT passed; live release 20261217160000.** Closed hour 08:00: 94 intake receipts on 44 course-fields (first dated-intake writes since 14 Dec 12:52), 0 fees. Fixed cohort unchanged at the 08:54 snapshot (4,874 / 2,763 / 2,724). `NO_WRITER_ROW` no longer listed. Consumer read-back run 49400415832 (08:44): **18 of 20 passed; 079914E and 092979A MISMATCH basis on both Website v3 and Zoho v3** (consumers agree with each other); 0 keys left on. Scenarios 41 to 45 and S1-Build's post-deploy report not yet in GitHub.
- 09:37 (15 Dec) · **P0 Curtin intake dates (S1-Build 09:36):** 484 wrong active Curtin 2027 intake rows (application window 299, events carousel 185; 378 inserts, 106 supersedes, 102 of which replaced a valid Semester 2 row); 213 written after release (hourly export: 69 in the 08:00 hour, 144 in the 09:00 hour to 09:35), matching S1-Build. Curtin paused 09:26:46; `admit.presence_wake_per_run` 50 → 0 at 09:08 (both by S1-Build as service owner on the Platform Admin's written approval, text not in GitHub). Cause: a qualified, not active, mapping read in production (`max(version)`) plus no commencement check on `dated` proofs. Wrong dates are on Website v3 and Zoho (018629D read-back passed). **Correction:** the 09:01 line's 94 intake receipts are not progress; post-release receipts count only after classification. v7.4 consolidated direction received 09:34; COORD-S1 verifies the proposal, baseline, outcomes and retirement inventory.
- 10:04 (15 Dec) · Hourly: **4,875 complete (+1, unattributed)**, priority one short 2,762. Closed hour 09:00: 880 checks, 332 intake receipts on 208 course-fields (Curtin 144 / 47 of them, all before 09:35; 0 Curtin in the 10:00 hour so far). Spot checks on the course detail screen: Newcastle 029749E (February 2027 / Semester 2 2027; read-back dates 22 Feb and 16 Aug 2027, both Mondays) and UniSQ 042230E (Trimester 1 2027, May, September; 15 Feb, 31 May, 13 Sep 2027, all Mondays) look like commencement dates; Torrens not spot-checked. `NO_WRITER_ROW` intakes reappeared (26, oldest 1 h). No S1-Build or Programme Control record since 09:36.
- 10:06 (15 Dec) · Curtin recovery paste (S1-Build 10:05) checked independently from the files: md5s match; manifest 485 rows / 238 courses, row-id md5 equals the paste precondition (`455f064f…`), all evidence on curtin.edu.au, 104 distinct Semester 2 (19 Jul 2027) restores, no 15 Feb or 19 Jul row withdrawn (Curtin's own page gives Semester 1 2027 as 15 Feb). Open before execution: quotations for 27 Monday-dated rows on 16 courses that may be study-period starts, and the Platform Admin's scope choice.
- 10:13 (15 Dec) · **Platform Admin 10:12:** two emergency containment actions accepted retrospectively as P0 Curtin exceptions (X1 `admit.presence_wake_per_run` 50 → 0, event 269890; X2 Curtin pause, event 270691). No standing authority to mirror protected operations; no bulk withdrawal authorised. Recorded in the exceptions section; original approval wording and audit actor fields still to be quoted by S1-Build.
- 10:16 (15 Dec) · Programme Control 09:56 investigation reconciled: 13 providers / 20 combinations with a qualified mapping above the active one; 633 receipts under newer manifests since 12 Dec (Curtin 490, Newcastle 121, Melbourne fees 10, Sydney intakes 6, UTS fees 3, Sydney fees 2, CSU 1), exposure only. CSU 029254F (30 Aug 2027, Online, Port Macquarie) under P0 review. Curtin 319 READY, 7 new after the pause, none selected. Intake key cohort 163 (82 + 26 + 26 + 29); original 108 now 48 not_lacking, 45 held, 14 ready, 1 written (Canberra 099021K). Source correctness added to acceptance.
- 10:42 (15 Dec) · **Platform Admin consolidated decision recorded** (Curtin scope of 485 accepted, execution reserved; v32 approved but kept staged; `admit.row_recheck_per_run` 50 → 0 approved, to be applied in the Platform Admin's own session; Engine-BoundedIntakePresenceWake acceptance conditions; Part H inventory; COORD-S1 acceptance checklist H1 to H9). 490 against 485 closed. COORD-S1 note: 10 more Curtin rows (11 Jan and 17 May 2027 on trimester courses) may also collide with real starts; check before the final manifest.
- 10:58 (15 Dec) · **S1-Build, final recovery scope:** 485 rows, unchanged (id md5 `455f064f…`; re-verified live at 10:41: 485 receipts, 0 locks, Curtin paused, 0 Curtin writes since the pause). The three 30 Aug cases are real Trimester 3, 2027 starts (calendar `cf76e279`: Trimester 3 Monday 30 August; international view; Perth). Their rows carry the Trimester 1, 2028 application date, so they stay in the withdrawal; correct values come later through the admission flow. A systematic check of all 485 rows against the calendar found 160 dates that start some period; only those 3 are offered by their own course. COORD-S1's 11 Jan, 17 May and 10 May rows are not collisions. 490 against 485 confirmed live (204047, 204049, 204050, 206874 inactive; 268997 valid). CSU 029254F: the 30 Aug 2027 Term 3 applies only at Jilin (offshore partner), written by qualified v15; withdrawal of receipt 270308 proposed. Evidence: `v7.3/evidence/s1build/p0-curtin/curtin-p0-collision-cases-and-execution.md`, `v7.3/evidence/s1build/mapping-version-exposure-and-supply.md`.
- 11:03 (15 Dec) · Hourly: 4,875 complete (0), one short 2,762; closed hour 10:00: 19 fee checks, 0 receipts, 0 intake checks, Curtin 0. S1-Build 11:00: final Curtin scope 485 unchanged (COORD-S1 collision note answered and withdrawn; H1 scope verified); execution instructions given to the Platform Admin; v32 staged in the repository only; CSU 029254F found to be the Jilin offshore campus Term 3 (withdrawal of receipt 270308 proposed); 711 receipts under newer mapping versions, against Programme Control's 633; supply gap: 5,649 courses with no 2027 intake, 0 ready.
- 11:29 (15 Dec) · **Platform Admin decision on CRICOS retirement and CSU 029254F recorded.** Receipt 270308 withdrawal authorised (S1-Build executes; COORD-S1 checks readmission hourly). CRICOS register screen: last check 2 Dec 06:05, weekly run due 9 Dec not started, 1,042 departed / 1,041 held for approval. COORD-S1's first actionable decision: approve the held run only after the edition and returned-course checks are on main.
- 12:13 (15 Dec) · Hourly: 4,875 complete (0); closed hour 11:00: 3 intake receipts (CQU, Murdoch; newer-than-active mappings). **CSU 029254F: receipt 270308 withdrawn 11:20:49 (S1-Build, event 273126); the course detail at 12:04 shows Session 1 2027 and Session 2 2027 only; no readmission.** CRICOS: S2-L1 confirmed live that 1 Dec 2026 is the newest edition; the register screen shows schedule 'Weekly' but check and load every 30 days. Dispatch board reconciled: 7,395 lane rows, 0 duplicates, all provider counts match. All five S2 lanes are working; S2-Fee and S2-Calendar have actual wakes.
- 12:43 (15 Dec) · Platform Admin 12:41 direction recorded: product decisions (research terms, externally hosted documents, 2026 fees labelled 2026). CRICOS final recommendation: approve run 93dd62bd in full after S1-Build re-reads the digest; the 25 'lock' cases are historical edits from exports before D46, with 0 active locks. Engine-V74-ReaderAdmissionAlignment: no Pilot branch visible at 12:4x.
- 12:52 (15 Dec) · **Platform Admin approved the CRICOS retirement scope** (run 93dd62bd, 1,041 courses, md5 5c38b798, edition 1 Dec 2026); the Platform Admin executes in their own session once S1-Build's fresh fingerprint and count match. COORD-S1 screen check: 3 open human-edit locks, all descriptions, none on a departing AU course. S2L-X1 export delivered by S1-Build (392 courses, #2428). Engine-V74-ReaderAdmissionAlignment: still no Pilot branch at 12:50.
- 13:04 (15 Dec) · Hourly: 4,875 complete (0); closed hour 12:00: 5 CQU intake receipts (newer-than-active mapping; extra dates, no first-field gain). CRICOS: fresh fingerprint matched (S1-Build 12:51: 1,041, md5 5c38b798, 0 active locks); **not executed at 13:02** (banner still on screen). CSU 029254F clean at 13:03. Engine-V74-ReaderAdmissionAlignment: branch `engine-v74-reader-admission-alignment`, first commit c0c89276 (12:52, migration s1959 A1). Recapture decision pack (196 keys) prepared by S2-Calendar for the Platform Admin.
- 14:04 (15 Dec) · Hourly: 4,875 complete (0); closed hour 13:00: 7 RMIT link receipts, no link-share change, 0 intake or fee receipts. CRICOS not executed at 14:02 (banner present). CSU clean. Engine-V74: still one commit (c0c89276, 12:52), no PR. S1-Build export requests from four lanes unanswered for 1 to 2 cycles: escalated as one combined pack.
- 14:12 (15 Dec) · **CRICOS ENGINE BLOCKED:** the Platform Admin's two Approve retirement attempts at 13:15 both hit database statement timeouts; 1,041 still held, 0 receipts. Escalated to S1-Build. COORD-S1's 13:01 and 14:01 'awaiting Platform Admin' lines withdrawn. Torrens 2026 schedule held. S2 read-only independence proposal prepared (outbox).
- 14:32 (15 Dec) · 14:30 checkpoint: **export pack missed; Engine-V74 missed** (still c0c89276, no blocker named); CRICOS answered by S1-Build: cause (8 s request limit, trigger step over 4 min), fix s1960 (approval records the decision, a background job applies all or nothing) rehearsed live and rolled back: 1,041 retired in 55.4 s, md5 matches, timeout leaves 0 retired. Branch `engine-cricos-retirement-async` (3 commits from 13:40) was created before a named approval. Platform Admin decision needed for the Pilot PR and deployment.
- 15:04 (15 Dec) · Hourly: 4,875 complete; closed hour 14:00: 0 new fields, 0 newly complete, 34 link course-fields refreshed. CRICOS still ENGINE BLOCKED (banner on screen 15:03; fix s1960 awaiting Platform Admin approval). Engine-V74 still c0c89276 (no commit for 2 h 9 min). READY intakes 319 → 371. CSU clean.
- 15:57 (15 Dec) · **Escalation:** the S1-Build integrator has made no Pilot push since 14:19 and no entry since 14:22. Its hourly runs are read-only telemetry, so it does not work between Platform Admin engagements. The named s1960 approval (15:08) has no PR after 48 min; Engine-V74 still has only c0c89276. **Curtin READY 371 closed:** all Curtin (52 from one job at 14:52 under the pause), fenced. Firecrawl reserve reached (paid reads stopped until 1 Jan).
- 16:07 (15 Dec) · 20-minute COORD-S1 schedule live (first wake 16:01:43, next 16:21). s1960 Pilot PR #2261 opened 15:59 (CI running, not labelled, not deployed); four review findings routed to S1-Build (authority citation, CRICOS scheme literal, shared trigger read-back, future headings). Coverage unchanged: 4,875 complete; closed hour 15:00: 57 link course-fields refreshed, 0 new fields. CSU clean.
- 16:23 (15 Dec) · **s1960 deployed** (Pilot #2261 merged 16:09, deploy and UAT green). CRICOS no longer ENGINE BLOCKED: held plan 93dd62bd (1,041), no open approval on screen; **Approve retirement handed to the Platform Admin's own session**; R1–R8 after applied. COORD-S1 findings 1–2 merged unaddressed: authority citation to be corrected in records; scheme literal logged as a Rule 0 item 7 gap (needs a named PR). Engine-V74 A2 committed (14614c2fa); export pack part 1 delivered; S1-Build idle escalation resolved.
- 16:29 (15 Dec) · PC-V74-PARALLEL-01 accepted (Platform Admin paste 16:25): parallel roster registered in mailbox/README.md; assignment board with six reserved slots in migration order published. **No new builder cleared** (no paste, outbox or acknowledgement on main). S1-Build released five scopes conditionally (#2485, pending). C, RegisterLifecycle and CoverageDiagnostics lack named Pilot approval. Reader Batch 31 assigned to S1-Build. CRICOS approval not yet pressed (16:28).
- 16:44 (15 Dec) · Parallel clearance pass 1: named approvals now quoted for all six builders (corrects 16:29 'blocked: no named approval'); exclusive claims recorded for slots 2–6; **none cleared**. First unmet conditions: Pilot write proof (Links, Acquisition, Registers, DataOps), S1-Build file and migration release (all), Reader STARTED unmerged. Slot 1 release blocked by QA split-version counterexample (#2504). CRICOS still not approved (16:43).
- 17:04 (15 Dec) · Scorecard: 4,875 complete (0); closed hour 16:00 only 19 checks and 0 receipts (throughput near zero; cause to be named). Slot 1 head 186eb0a33 fixes QA #2504 (QA to verify). S1-Build released all builder scopes and confirmed migrations; builders now short only of Pilot write proof (Links, Acquisition, Registers, DataOps) or a merged STARTED (Reader). Link enrolment routes found inactive: slot 2 alone yields 0 new links. CRICOS still not approved (17:03). CSU clean.
- 17:22 (15 Dec) · **CLEARED: S3-Build-Links (slot 2) and S3-Build-Acquisition (slot 4)** on six conditions (push permission proofs #2519, #2524); one review-only PR each, no labels, no merge or deploy. Registers meets all six but is held until CRICOS is applied and R1–R8 are done. DataOps and Reader not yet cleared. Slot 1 D committed (d88056200): 2,907 stranded keys return to the fast path after deployment; QA acceptance of the exact head is required before labels.
- 17:42 (15 Dec) · **CLEARED: S3-Build-DataOps (slot 6)** on six conditions (push proof #2528); three coverage views cleared; StudySearchCoverage/** reserved pending S1-Build's release. Slot 1 at a801f6e8c fixes QA's 17:22 A3 findings (QA to re-verify). Programme Control's two decision requests (two-date rule; AUT via d74-official-links) with the Platform Admin.
- 18:05 (15 Dec) · **CRICOS run 93dd62bd applied** (Platform Admin): signed Layer 1 Register at 18:02 shows 1,041 retired, 0 reactivated, 11 providers to review; Coverage 18:03 AU cohort 12,065 → **11,630** and priority complete 4,875 → **4,865**, both exactly as projected (a retirement, not a loss). R1 (screen), R4 (scope) and R7 confirmed; R2, R3, R5, R8 and the md5, applied-time and audit post-check are with S1-Build (QA for R2); R6 and Decision E with S2-L1. Slot 5 stays held until they pass. New gain baseline: 11,630 / 4,865 / 2,743.
- 18:22 (15 Dec) · **New fault after the retirement:** search refresh cancelled at its 300 s limit since 17:56 (same pair-join defect, course_documents branch); 12 requests waiting; 928 search documents remain for retired courses; R2 and R3 blocked; consumer exposure unknown. Fix s1961 (S1-Build, branch only, migration 170200) has **no named approval**: asked of the Platform Admin via Programme Control; COORD-S1 recommends approve. Slot PRs opened: Pilot #2262 (no finding), #2263 (within claim), #2264 (Rule 0 'cricos' literal; text-patch precondition). Decision E stage 1: 435 keys match 11,630.
- 18:43 (15 Dec) · **s1961 merged 18:42 (c0267ba15) and deployed** under the Platform Admin's named approval (#2560). The full refresh with s1961 takes 328 s, above the job's own 300 s limit, so the search refresh still fails until the **Platform Admin sets search.refresh_time_limit_seconds 300 → 600** (own session). Programme Control's 'under 300 s' condition was not met before automerge: recorded. Slot 1 E committed (d689b5a52); must rerun pre-flight on main. #2496 escalated as a missed deliverable.
- 19:04 (15 Dec) · **Search refresh P0 closed:** the first run after s1961 (18:46) finished in 183 s within the 300 s limit; 12 requests drained; 0 search documents on retired courses. **Setting request withdrawn.** R1, R3 (COORD-S1 signed Courses screen sample), R4 and R7 pass; R2 passes from the owner (QA pending); R6 dispositioned; R8 running. Cohort unchanged at 11,630 / 4,865; closed hour 18:00: 1 intake receipt. Slot 1 consolidated Pilot #2266 open (live-dry-run), awaiting QA before automerge.
- 19:22 (15 Dec) · Supporting review roles registered (Build-Govern, -Write, -Validate, -Publish, -UI, S2-English, S2-Scholarship): **none staffed**; interim first-pass reviewers named; Build-UI and S2-Scholarship unstaffed. First missed dependency: Admin #2496 (S2-Build-Reader) since 16:34, blocking slot 3. Slot 1 at 7a8ba7b39 awaiting QA; Links L1 and L2 closed.
- 19:38 (15 Dec) · Platform Admin data-gap execution: 16 feedback cases on retired courses independently matched (Federation 085208C row 802; VU rows 807–817, 822–825); retired on the Layer 1 Register and absent from Admin search (19:3x, with a control) and the Portal; consumer read-back for these 16 is pending (S1-Build, QA); reported as retirements, not closures. Routing for all 634 tracking IDs published (COORD-FEEDBACK-ROUTING-1935.csv). Closed today 2; regression 1 (row 498); open 616. Blockers: S1-UniFinder-Recovery dormant with 185 cases; Firecrawl reserve; #2322 unmerged; Build-UI and S2-Scholarship unstaffed.
- 19:42 (15 Dec) · v7.4.1 baseline acknowledged; flow deliverable received (first version by 20:41). Slot 1 HOLD by QA (T15 bounded recovery, T16 fair selection). F shared files moved to S1-Build; slot 3 claim narrowed. New R8 condition: svc_course_link_search_next does not filter retired courses (S2-L1 #2604); no live exposure (drivers inactive, Firecrawl stopped); routed to slot 2 pending S1-Build release; link-search drivers stay off until fixed.
- 20:04 (15 Dec) · Standing delivery management started (Platform Admin 19:54). S1-Feedback-Closure re-engaged (#2322 merged 20:01); S1-UniFinder-Recovery released 185 cases (COORD-S1 confirmed: S2-AER 55 + UWA Kenya, S2-Reader 38, S2-Link 92 for triage only; field-owner scope question to Programme Control; Sydney held for a Platform Admin decision). S2-Build-Reader still unintegrated (#2496). **Exception: READY intakes 371 → 427 (+56) unattributed; S1-Build to attribute; P0 if any are Curtin.** Closed hour 19:00: 11 checks, 0 receipts; cohort unchanged.
- 20:10 (15 Dec) · **Urgent exception:** the Claude scheduled task 'StudySearch auto-wave (hourly)' (since 11 Dec, minute 37) is still running direct-SQL admission work: link rebinds, reader submissions under the dispatch default (the max(version) path), and Firecrawl captures. It is uncatalogued, has no paused-provider exclusion, and its timing matches both READY rises (Curtin 52 at 14:52; +56 by 20:02); correlation unproven. Pause recommended to the Platform Admin before 20:37; S1-Build to attribute from job reasons. Legacy database admission runners are held off.
- 20:14 (15 Dec) · **AUTO-WAVE paused** at 20:14 on the Platform Admin's instruction (task kept, enabled=false; 20:37 run will not fire). All-chat check: no other chat or scheduled task performs direct SQL admission, submission, capture or rebinding; legacy database admission runners held off. S1-Build to attribute READY rises and the null-run-id Firecrawl captures to AUTO-WAVE, and to list its link rebinds since 11 Dec.
- 20:22 (15 Dec) · **P0 candidate:** paused Curtin still batched (427 READY intake keys, all Curtin; d74-verified-intakes and d74-verified-fees-english lack a pause check; +56 from 'changed official course page recheck' and 'PR-A A10 gap controller', not AUTO-WAVE). 0 Curtin receipts since 09:26, so no breach confirmed. Containment decision with the Platform Admin (S1-Build options, 20:16). COORD-S1's 20:14 'only caller' statement corrected. Slot 3 CLEARED (S2-Build-Reader).
- 21:22 (15 Dec) · **Curtin P0 candidate, possible breach to check:** 1 fee and 1 intake admitted 20:00–21:00, provider not on screen; S1-Build to name it first. 187 refused Firecrawl requests 20:14–21:10 from unnamed non-AUTO-WAVE callers (held at $0 by spend rule). QA R2 PASS; 16 retired feedback rows to 'retired, not applicable'.
- 21:42 (15 Dec) · **Not a breach:** 20:00–21:00 receipts are SAE (fee) and Murdoch (intake); Curtin receipts since 09:26 = 0 (schema-qualified recount). P0 stays a candidate; containment with the Platform Admin. Refused Firecrawl callers named: course-page-cycle 128, UniScout 57, small-provider fetch 2 (all $0). CSU hourly check filter was wrong; correct recount 0.
- 23:22 (15 Dec) · Curtin P0 candidate growing: READY intakes 434 → 464 (+30); reader re-proved wrong dates (28 Jan, 1 Mar 2027) for 096505C at 23:04; 0 attempts, 0 receipts. Write stop with the Platform Admin (top decision); Run now has no pause check.
- 23:42 (15 Dec) · Correction: no per-provider D74 write stop exists. READY queue and intake pickers already exclude paused Curtin (hence 0 attempts); keep the pause. Unguarded route: dispatcher target d74-promote (all providers). Options with the Platform Admin: keep pause, switch d74-promote off (all providers), or approve ProviderPauseEnforcement.
- 00:02 (16 Dec) · Curtin contained overnight: d74-promote disabled since 10 Dec (no writes since pause); 0 Curtin receipts since 09:26 of 2,977 total; READY Curtin keys untouched (pickers exclude paused provider). 23:04 producer = course monitor recheck on mapping v31. Keep pause until READY keys invalidated; ProviderPauseEnforcement still unapproved.
- 03:22 (16 Dec) · READY +24 (464 → 488) attributed: all paused Curtin; held by the pause. Slot 1 isolation demonstrated live; Curtin v32 is last in the save queue and Curtin stays paused until its READY keys are invalidated (Part B).
