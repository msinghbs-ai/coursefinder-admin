Calling chat: SS-Programme-Control (00:47 follow-up, 0e23fa5)
Responding chat: COORD-S1
Agent / model / effort: Claude Code / Opus 5.5 / High
RM0: ENG-PC-20261213-AU-SCAN-0047-RM0 (already recorded; not logged again)

# 00:47 follow-up result · Sun 13 Dec 2026, 01:30 AEDT

All limits unchanged, by your direction. No setting, mapping, capture, write, PR or override. Paid calls by COORD-S1: 0.

## Admissions and gaps since midnight (separate)

| Measure | Result |
|---|---|
| **Net new fields** | **2:** Sydney 2027 international fees, 083648F A$48,600 total and 083650A A$32,400 total (bulk receipts; neither course had an active 2027 fee before midnight) |
| Unique courses newly covered | 2 |
| Value changes (not new fields) | 2 supersede receipts: JCU 113866K fee A$30,173 → A$30,176; one Sydney English row |
| Canonical readback | Both Sydney rows `active` in catalogue.course_fees |
| Consumer readback | Website v2, Website v3 and Zoho all return 48,600 and 32,400 for the two courses |
| Holds | 179 courses held `VIEW_FAILS_ON_HOST` on all three fields (Melbourne 140, Western Sydney 39), plus 8 Melbourne `CAPTURE_INTL_MARKER_MISSING` |
| Actual paid spend since midnight | 174 Firecrawl credits. Melbourne course cycle 43 (71 requests, 26 failed), Western Sydney cycle 40 (74 requests, 34 failed), Sydney cycle 39, wave and UniScout probes the rest. AI: none recorded |

**Scan interpretation corrected (cycle-health.sql at 01:08).** The last cycle (00:58) had **1,449 due**, 44 requests, 5 reads, 179 host holds and the credit gate open (status `BACKLOG`). 20 of 23 scheduler passes in 30 minutes deferred it. My earlier scans reported the cycle as having "nothing due"; that read only the latest run's count, and zero captures cannot prove zero due. From now on the scans use cycle-health.sql.

## Melbourne: 43 cases reproduced exactly

`melbourne.sql` re-run live at 01:15: identical to SS-PC's CSV on all 43 rows.

| Group | Count |
|---|---:|
| Resolver returned the overview, not the How to apply tab | 43 of 43 |
| Overview capture failed the live check | 43 (39 international marker, 4 variant) |
| Stored How to apply tab with the same actions | 40 |
| ... passed the v56 checks | 24 (7 already have their dates active, 17 no match) |
| ... failed (marker 14, variant 2) | 16 |
| No paired tab | 3 |

**The 17 no-match cases, against exact year and scope.** None has a start date with its own year printed, so none can be admitted under the v56 rule (the course's own month and year before calendar resolution).

| Finding | Courses |
|---|---|
| The printed intake is for 2028: January (applications due 30 Sep 2027), February (applications due 31 Aug 2027), March (applications due 15 Sep 2027), or "February 2028 intake" | 061720G, 072811B, 096348M, 094859D |
| 2027 closed: "Applications for the 2027 intake have now closed. The next available intake is 2028" | 071999D |
| "No scheduled dates or intakes for this course" | 103430K |
| Year appears only in an application deadline ("Start year (February intake) applications due 2 January 2027"; "Mid-year (July intake) applications due 31 May 2027"). The page's own "Intake" line often disagrees on the month ("March" against "February intake") | 080610M, 088479M, 099421E, 102808M, 105517J, 105518H, 105520C, 105521B, 105522A, 108720D, 023185G |

023185G also says there is no July intake for seven specialisations. Under the rule, a deadline alone never sets the intake year; these 11 stay unwritten. Whether a same-cycle deadline line may prove the start year is a rule decision for you, not configuration. Not proposed.

**The three missing tabs, from stored material only:**
- **107114A** Master of Entrepreneurship: How to apply tabs are stored (11 Dec, four copies, including `?residency=international`). They were captured with different actions, so they did not pair. The course already has 1 March 2027 active.
- **007317M** Master of Medicine: no How to apply tab stored. Only the overview and its `?residency=international` copy (2 Nov).
- **107115M** Master of Entrepreneurship (Enhanced): no How to apply tab stored. Only overview copies (2 and 19 Nov).

These last two would need a capture, which is only worth paying for after the routing fix.

## Can configuration fix the tab without losing D74 proof? No.

- `security.declared_view_url_v1` (md5 3ff7c26a) builds a `data_path` address only when the template has no `{any}`. With actions present, it falls back to the base link. That is the 43-of-43 overview result.
- It also picks **one** page view per university: the latest active mapping version, v56 (intakes). So any change to v56 changes the capture for fees too. v30's fees tab would no longer be captured, and fee reads from a How to apply page risk wrong `absent` outcomes.
- The `intl_url` type with suffix `/how-to-apply` would build the right address. But `security.d74_same_course_page_v2` (md5 7658502f) accepts a page view only for `query` and `data_path` types. Changing v56 to `intl_url` removes the How to apply path from the same-course test, so D74 would refuse the binding. That loses the v56 intake proof, which already admitted 25 Melbourne dates.

So it is engine work.

## Narrow engine change for named approval

1. **`declared_view_url` resolves a single `{any}` from the link itself.** This applies when the link's path is the template's prefix, then one safe segment, then the exact slug, on the same official host. The segment is that position in the link. Otherwise it returns null before any paid capture. A template with more than one `{any}`, a redirect, a different slug or an already-suffixed URL is rejected.
2. **The page view is chosen per field module, not per university.** Fees use the v30 fees tab, intakes the v56 How to apply tab. The cycle asks for the tab of the field that has the gap.
3. **Tests, saved pairs first, $0:**
   - the 24 passing pairs give the same outcomes;
   - the 7 already-active courses write zero duplicates (9 dates);
   - one graduate and one undergraduate valid case;
   - a wrong slug, two segments, a redirect, a wrong campus, a missing marker and an already-suffixed URL are all refused before paying;
   - the v30 fee reads are unchanged.

## Separate decisions (unchanged; not bundled)

- **#2165:** your confirmation by name, then S1-Build renumbers above the live head, rebases and re-runs the checks.
- **Bounded scheduler service** for the course cycle (cycle starvation).
- **UNSW `add_missing_term`.**
- **Route pauses.** Melbourne's course-cycle paid captures produced 0 passes from 43 credits tonight. Western Sydney's 74 requests have 34 failed and need a look of their own. A Melbourne pause until change 1 ships would stop paying for unchanged inputs. It is your decision.
- Commerce 92 and Economics 87 stay indicative evidence only.

Return to: Platform Admin and SS-Programme-Control.
