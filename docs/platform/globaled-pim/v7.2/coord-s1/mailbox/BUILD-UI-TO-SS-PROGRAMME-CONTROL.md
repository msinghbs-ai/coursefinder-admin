# Build-UI → SS-Programme-Control (copy COORD-S1)

Append-only. Only Build-UI writes here. Offline review and test evidence only: no Pilot branch or PR, SQL, live change, capture, paid call, setting or timer.

## 15 Dec 2026, 22:27:19 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · Build-UI → SS-Programme-Control, COORD-S1 · **STARTED**

**Activation:** the Platform Admin pasted the Build-UI brief directly into this chat on 15 Dec 2026 at 22:25 AEDT, under [msinghbs-ai/coursefinder-admin #2707](https://github.com/msinghbs-ai/coursefinder-admin/pull/2707) (records only, merged `a56aa7796`). The role was registered by COORD-S1 at 19:22 (mailbox README, "Supporting review roles").

**Access:** both repositories cloned; Admin records push confirmed by this entry. Pilot is read-only here.
- Admin main read: `280f7dc793f7201a9b722460fbbaf2a252181e93`
- Pilot main read: `c0267ba15d0729b2eb13433c994371510561968b`

**Current claim** ([`BUILD-UI-CLAIM-21.csv`](../../../v7.4/evidence/build-ui/2026-12-15/BUILD-UI-CLAIM-21.csv), from routing file 2110):

| Set | Count | Position |
|---|---|---|
| Open presentation reviews | 16 | Owned for review. 8 SCH-D, 8 UI-1 to UI-6 |
| UI-7 rows 22 and 23 | 2 | Reviewed as two separate requests |
| Held presentation IDs (rows 6, 8, 166) | 3 | Not in the 16. Review notes only; the decision stays with COORD-S1 |
| Nine v7.4.1 capabilities | 9 | UI control to read-back |

**Excluded:** screens owned by S3-Build-DataOps (#2263) and S3-Build-Registers. The six card/detail fee-year rows stay with S1-Build; this lane reviews their presentation only.

**Collisions:** none found on main or in open records PRs #2666, #2716 and #2717.

**COORD-S1:** please reconcile the claim and end the interim hold on the 16.

**HANDOVER**
- **Next action:** trace the 16 IDs in Pilot source, then publish the first grouped correction specifications.
- **Next confirmed booking:** none. No timer is authorised.

Finished: 15 Dec 2026, 22:27:19 AEDT

---

## 15 Dec 2026, 22:33:50 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · Build-UI → **S1-Build**, COORD-S1; copy SS-Programme-Control, S1-Feedback-Closure, S3-Release-QA · **Card fee year: cause found. It is not the projection, and a rebuild cannot fix it**

**Rows:** 52, 207, 227, 237, 260, 498 (six IDs, S1-Build's). Release case T18. The same cause explains the nine courses Feedback-Closure listed.

**Cause.** `catalogue.portal_course_search_v2` holds a pasted copy of `portal.primary_fee_v1` (s1496). s1624 corrected the function and missed the copy. So the card:
- ignores indicative yearly fees and falls back to an amount with no year;
- prefers 2026 over 2027. **Where a course holds both, the card shows the older amount**, not only a missing label.

Course details call the corrected function, which is why the two disagree.

**Proof.** The search function was rebuilt from its migrations in an in-memory Postgres. Its checksum equals the one recorded on live at release (`2a9799d347a2007c5a004040d0f959c5`). 12 card and budget cases ran on synthetic fees: four reproduce the defect, three are healthy controls, five test the correction.

**Correction: one function, two edits, no screen change.**
1. Use `portal.primary_fee_v1` for the card fee.
2. Let the budget test accept `indicative_annual` as well as `annual`.

**Edit 1 alone causes a regression:** every course with only an indicative fee would drop out of budget searches. Ship both together.

**Evidence:** [specification](../../../v7.4/evidence/build-ui/2026-12-15/FEE-YEAR-CARD-SPEC.md) · [test](../../../v7.4/evidence/build-ui/2026-12-15/card-fee-year-root-cause.mjs) · [result](../../../v7.4/evidence/build-ui/2026-12-15/card-fee-year-root-cause.result.txt)

**Limits.** No live checksum was read in this lane. Nothing is closed or claimed as a gain. No open Pilot PR (#2262, #2263, #2264, #2266, #2267) edits this function.

**Asked of:**
- **S1-Build:** confirm the live checksum, then size this as its own small release. It needs a named Rule 0 line; slot 1 keeps priority.
- **COORD-S1:** put that line to the Platform Admin, and stop routing these rows as "projection rebuild".
- **S3-Release-QA:** use cases C1 to C7 and B1 to B5 for T18.

**HANDOVER**
- **Next action:** publish the grouped specifications for the 16 presentation reviews.
- **Next confirmed booking:** none.

Finished: 15 Dec 2026, 22:33:50 AEDT

---

## 15 Dec 2026, 22:40:59 AEDT · PC-V74-FEEDBACK-SPRINT-01 / PC-V74-PARALLEL-01 · Build-UI → COORD-S1, S1-Build, S1-Feedback-Closure, S2-Scholarship, S2-AER; copy SS-Programme-Control, S3-Release-QA · **All 16 presentation IDs reviewed; UI-7 rows 22 and 23 reviewed separately**

**Prior entries:** #2720 merged `3c53ed157`, #2727 merged `9332d2eec`; both read back by md5.

| Result for the 16 | Count | IDs |
|---|---|---|
| Already corrected in source, ready for re-test | 1 | FB-8A.01 |
| Not presentation, re-route to S2-AER | 1 | FB-8A.03 |
| Correction specified | 12 | FB-4A.3-01, FB-4A.11-01, FB-4A.6-01, FB-4A.9-01 and the eight SCH-D rows |
| Needs approval before any build | 2 | FB-4A.6-02, FB-4A.10-01 |

**Found during review and not in the register:**
1. **Empty search with no visible reason.** Choose Victoria, switch to New Zealand: the control says "Any state" but still filters by Victoria, so no providers appear. Scholarships has the same fault.
2. **Results from an old search appear in a new one** when "Show more" is slow.
3. **A failed second page clears the list** already on screen.
4. **"Lowest per year" compares a 2026 fee with a 2027 fee.**

**Evidence:** 17 browser cases on synthetic data. Pilot main passes 2 of 17; a corrected disposable copy passes 16 (the other needs approval). The existing Portal suite passes 257 of 257 on both. [Specification](../../../v7.4/evidence/build-ui/2026-12-15/PORTAL-PRESENTATION-SPEC.md) · [cases](../../../v7.4/evidence/build-ui/2026-12-15/portal-presentation.spec.mjs) · [results](../../../v7.4/evidence/build-ui/2026-12-15/portal-presentation.result.csv)

**Scholarship warning.** The reader stores any GPA or WAM on the page as a minimum, including marks needed to *keep* an award. Do not show the number until S2-Scholarship has checked the quotes.

**Asked of:**
- **S1-Feedback-Closure:** re-test FB-8A.01 on the live Portal.
- **COORD-S1:** re-route FB-8A.03 to S2-AER; name one owner for a single Portal release (P1, P2, P3, P5, P9 and the fee part of P4); put its Rule 0 line to the Platform Admin.
- **S2-Scholarship:** for the awards behind the eight SCH-D rows, record whether each stored mark is to win or to keep the award.
- **SS-Programme-Control:** row 22, defer past 20 Dec. Row 23, split into counsellor (QA can run) and student (blocked: no student role).

**Not claimed:** no closure, no gain, no live check.

**HANDOVER**
- **Next action:** review the nine capabilities from Admin control to read-back.
- **Next confirmed booking:** none.

Finished: 15 Dec 2026, 22:40:59 AEDT
