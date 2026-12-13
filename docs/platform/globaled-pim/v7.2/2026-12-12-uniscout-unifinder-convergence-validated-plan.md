# UniScout / UniFinder convergence: validated plan

**Status:** proposed, for vetting. Nothing in section 4 marked "Engine" is approved until the Platform Admin approves it by name in the Engine lane (RULE 0).
**Date:** 12 Dec 2026, 10:15 AEDT.
**Author:** COORD-S1.
**Reviews:** the design review at commit 5118d998 (branch pc-aer-scholarship-pilot-review-20261203), `docs/platform/globaled-pim/v7.2/2026-12-12-uniscout-unifinder-delivery-convergence-design.md`.
**Checked against:** live function definitions and settings in Supabase fxcwkweaxjtknorudmwp, and the Engine lane's record, 09:48 to 10:12 AEDT.
**Asked by:** the Platform Admin.
- 09:46: "review this a validate what needs to be changed and where - plan".
- 10:01: "share the plan with me so i can call out like you missed before. dont hold back".
- 10:06: "engine needs to do it, i don't. save the validated plan in the same github admin repo so i can get it vetted."

## 1. Review claims checked live

| Review claim | Live check | Verdict |
|---|---|---|
| UniScout fails a whole university if one section is missing on any probe page | `security.uniscout_stage_v1`: `v_all := v_all and v_ok` across probe pages; setting `uniscout.expected_sections` = fees, intakes, english | Confirmed |
| A university with any active mapping skips UniScout | `security.uniscout_gate_v1` returns null when `uniscout.required_with_active_mapping` < 1; the setting is 0 | Confirmed |
| UniScout tries only the plain page | `uniscout.view_candidates` = `[{"type":"none"}]` | Confirmed |
| The cycle marks a page read when the read is sent, not when it finishes | `security.course_page_cycle_tick_v1`: `read_at = now()` straight after the submit | Confirmed |
| UniFinder sends 12 pages of 12,000 characters | `unifinder.sample_pages` 12, `unifinder.page_chars` 12000, read in `security.unifinder_settings_v1` | Confirmed |
| The UniFinder runner never ran | `pipeline.unifinder_runs`: 0 rows | Confirmed |
| The autobuilder only fills missing patterns and records nothing_mined before reads are ready | `security.mapping_autobuild_tick_v1` | Confirmed |
| D74 judges one job per university per turn, the newest unsettled first | `security.d74_intake_candidates_v1` | Confirmed (it slows admission; section 2) |
| The cycle seeds VET and private providers with universities; the ledger can close a field on one page's absence; UniFinder writes against the latest mapping, not its base version | not re-checked | Taken from the review |

## 2. Inefficiencies seen in COORD-S1's own work today (MEL12, Melbourne intakes)

| What happened | Cost | Fix |
|---|---|---|
| The first rule (v34) was written for the course overview page, which prints the intake month but no year, so it could never be dated | one read of 150 pages wasted | lane rule L1 |
| How to apply addresses were built from course titles | 17 of 184 returned 404 | lane rule L4 |
| Qualification checks quotes against page_text_v1, but only fields_v1 had been read | the same 264 pages read twice | E3 |
| Qualification with the 'admitted' baseline on gap courses compared 0 pages and answered passed for fees | one wasted call; a misleading result | E4 |
| A 28-page qualification job and a 270-page admitting job of the same university went to D74; it took the smaller one first and the larger waits for a later turn | admission delayed | E12 |

## 3. What the Engine lane already has (Platform Admin approval 12 Dec 09:22)

| Item | State | Still needed |
|---|---|---|
| Engine-IntlFeeBlock and Engine-IELTSReader (s1932) | Merged 09:43; edge reader deployed | The reader container deploy did not run: it is a hand-started workflow, and the Engine lane's dispatch was refused by the session permission check. The Platform Admin's ruling (10:06): the engine must do this, not a person. That is E14 |
| UniScout-Vet steps 1 to 4 (s1933) | Open | The verdict must be per field, not per university (review C1); that is E1 |
| The three extras in the 09:22 approval | Answered by COORD-S1 at 10:05 | (b) the container returns its prepared text with the reading, and qualification and D74 prove against that same text; (c) a per-field source order as configuration that the gap controller follows; (a) route-only mapping blocks and section text, last |
| Engine-SelfImprove (s1931) | Live 09:50 | Nothing. The first proposal (UNSW) was refused by the reader's own check, as designed |
| Engine-Screenshots (s1930) | Live 09:33 | A format profile setting (S3) |

## 4. The plan: what changes and where

### 4.1 Lane rules: configuration, in force from 10:05

| # | Rule | Review section |
|---|---|---|
| L1 | Before writing a rule, read 2 or 3 failing snippets and 2 passing ones, and find the page that prints the value with its year | D step 5 |
| L2 | Work real gaps only (`security.field_closure_admitted_v1`), in this order: current value, stored proof, stored reading, stored page, rule repair, other own page, fresh capture, absent | D selector 1 to 8 |
| L3 | Shared facts once per university: fee list, calendar, central English page | D step 6 |
| L4 | Addresses from the site map or a stored link; a built address only as the last resort | D step 7 |
| L5 | One page's missing value is not "absent" until every qualified source for that course is checked | C5 |
| L6 | No paid capture to fix a reading fault; re-read the stored page | E P0 |
| L7 | Qualify with negative cases too (domestic fee, 2026 value, related course) | UniFinder, E |
| L8 | Declare every active fee list in the university's mapping sources, so the weekly change watch (D66) covers it. 21 of 26 active fee lists are not watched today | D step 6 |
| L9 | Qualify a module with no admitted rows with baseline 'sample_only', and run page_text_v1 on the same pages first | found 12 Dec |

### 4.2 Settings: Platform Admin's own session

| # | Setting | Now | Proposed |
|---|---|---|---|
| S1 | `uniscout.view_candidates` | plain page only | add the query-string view and the click view |
| S2 | `unifinder.page_chars` | 12000 | about 3000, around the failing section |
| S3 | Format profile page_html_shot for capture lane course_cycle_retry (`public.admin_fc_profiles_set_v1`) | not set | set, so Engine-Screenshots takes effect |
| S4 | `uniscout.required_with_active_mapping` | 0 | keep 0 until E1 ships |

### 4.3 Engine: generic code, one pull request, needs approval by name

| # | Engine item | What changes | Review section |
|---|---|---|---|
| E1 | UniScout-Vet per field | Inside s1933: the gate and the verdict per field; a profile is reused until a capture-related change, not any mapping change; capture fault, missing source and reading fault are told apart | C1 |
| E2 | Engine-ReadReceipt | read_at is set only from a finished item receipt; only the failed item is retried | C2 |
| E3 | Engine-OnePreparedPage | One read gives the fields and the prepared text; qualification and D74 proof use that same text (inside s1933, as the 09:22 extra b) | C6 |
| E4 | Engine-QualifyHonest | "Not compared" instead of "passed" when nothing was compared | found 12 Dec |
| E6 | Engine-OneRepairPath | The autobuilder, the UniFinder runner and Layer 3 (s1931) become one repair path: exact failing snippets, positive and negative examples, base-version compare-and-set, an explicit no-change answer, a semantic cause fingerprint instead of time-stamped versions. The AI stays off until qualified | C3, C4 |
| E7 | Engine-LedgerTruth | One page's absence never closes a field that has another qualified source or an earlier verified value; checked, verified and admitted times are kept apart | C5 |
| E8 | Engine-CohortFirst | The cycle seeds the authorised cohort (Australian universities first) before VET and private providers, with fair shares | C2 |
| E9 | Engine-StageWatch | Every tick reports eligible, held, in flight and overdue, with the next reason; never "due 0" on its own | D, E |
| E10 | Engine-CreditsPerValue | Each capture carries its request id, so credits per admitted value can be reported (the on-demand close report shows 0 for page captures today) | B, E |
| E11 | Engine-OneOwner | One owner per course, field and source: the cycle, gap controller, workflow runs, auto-wave and brain stop capturing or reading the same page twice; a shared page is acquired once. Duplicates switched off only after parity is shown | D |
| E12 | Engine-JudgeNewest | When two jobs of one university cover the same pages on the same mapping version, D74 judges the larger, newer job and skips the subset | found 12 Dec |
| E13 | Engine-FreshByHash | A page is fresh by its content hash and capture recipe, not by a capture time stamp | C2 |
| E14 | Engine-ReaderAutoRelease | A merged change to the reader releases the reader container itself (the release workflow is started by the merge, not by hand). The new build is then confirmed by the engine when it reads the golden fixtures (the Newcastle audit fixture first) exactly as expected; a failed fixture leaves the previous build confirmed and raises an alert. Replaces the hand-started "Cloudflare reader deploy" and the hand confirmation | Platform Admin 10:06 |

Also waiting for approval: widen `platform_issues_area_check` to allow areas 'Layer 4' and 'boost', so platform-health-consolidated writes its issues again (failing since 9 Dec).

### 4.4 Not adopted, or later

- A new table for semantic states: no. The review itself says to use the existing records.
- The full semantic input digest and the D44 acceptance measures: after E2, E3 and E11, which they depend on.

## 5. Acceptance (from review section E; measured, not promised)

- Every missing key has one action and one reason.
- No paid capture for a page whose usable stored copy already exists.
- No re-read or re-proof after an unrelated change.
- A terminal receipt for every job item.
- Time from proved to admitted: baseline measured first, then a target agreed (the review suggests 10 minutes at the 95th percentile).
- Nothing actionable unexplained for more than 30 minutes.
- No missed value and no unsafe value on the golden fixtures.
- Two unattended cycles with real results on the cohort.
- Credits per retained value reported (E10).
- A reader change reaches the container and a confirmed build with no person (E14).

## 6. Known gaps in this plan

1. D74's one-job-per-university turn is the admission speed limit; the time from read to written has not been measured yet.
2. 18,033 open gap requests (English 7,015, fees 4,833, intakes 4,009, link 2,161): no owner per request type beyond the lane loop until E11.
3. English beyond Engine-IELTSReader: the English own-wording asks (205 at Newcastle) and the 11 refused English policies have no item.
4. Review section A: reports should come from the Field checks screen and paginated summaries, not whole-catalogue joins.
5. The Newcastle recapture of 09:23 (91 stored, 81 failed) is not yet traced.
6. Calendar auto-approval (46 calendars at 40 universities) is a Platform Admin switch outside this plan.
7. E14 changes who confirms a reader build. Until now the confirmation was the Platform Admin's own step (design change 12 Dec, part F). The fixture test that replaces it must be vetted before E14 is approved.

## 7. Status at 14 Dec 2026 09:40 (COORD-S1, PC-V72-20261214-01)

| Item | Status |
|---|---|
| E1 UniScout-Vet per field | Live (s1935) |
| E3 Engine-OnePreparedPage | Live (s1936), effective with each reader release |
| E9 Engine-StageWatch | Partly met by s1947 Admission diagnostics (classes, owner, retry condition); not per tick |
| E2, E4, E6, E7, E8, E10, E11, E12, E13, E14 | Proposed, not built |

Two failures seen since this plan add to it:
- **Skip unchanged work before proof.** 1,457 of 1,781 checks in the 08:00 hour were on filled values.
- **Keep the last valid value while its replacement waits for review.** 66 entry countries were lost this way (E7 family).

A reader fault has no unattended pickup: the rule proposer's AI allowance is 0, and E6 is not built.

Full response: [`coord-s1/2026-12-14/V72-DESIGN-RESPONSE.md`](coord-s1/2026-12-14/V72-DESIGN-RESPONSE.md).

**Time correction (14 Dec, 09:45 AEDT):** the "09:40" label was wrong. Section 7 was written between 09:21:42 (the Coverage measurement) and 09:25:45 (Admin #2150 merged). Read 09:25 as the report time. The content is unchanged.
