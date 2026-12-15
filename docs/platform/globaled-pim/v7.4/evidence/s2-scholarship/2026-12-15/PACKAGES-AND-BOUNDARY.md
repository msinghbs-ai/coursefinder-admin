# Scholarship corrections: two separate packages, the UI boundary and the acceptance list

Programme Control #2737 · 15 Dec 2026 · follows [README](README.md) (#2732). Offline only. Nothing is built, approved or live.

## 1. The split

| | **Package 1: year display** | **Package 2: link corrections** |
|---|---|---|
| Proposed name | `Engine-ScholarshipYearDisplay` | `Engine-ScholarshipLinkCorrections` |
| What it changes | Which linked awards a course shows, and the year beside them | Which courses an award is linked to |
| Stored data changed | None | Course links, so also the Website and Zoho course scholarships |
| Functions | `public.portal_course_scholarships_v1`, `public.portal_scholarships_v1` | `security.scholarship_sweep_apply_v1`, `security.scholarship_mapping_decision_guard`, `security.scholarship_ai_facts_v1`, `security.scholarship_page_kind_v1` |
| Requirements | REQ-5 (label half), REQ-6, REQ-9, REQ-10, REQ-11 | REQ-1, REQ-2, REQ-3, REQ-4, REQ-8 |
| Feedback items | SCH-A 25; SCH-C where a link exists | SCH-B 21; SCH-C where no link exists |
| Order | First. Needed before 1 January | Second. Needs a before-and-after link list first |

**They are independent.** Scratch edits on the throw-away copy were run one at a time, and are not published. Package 1 alone passed every year, date and payload test and changed no link result. Package 2 alone passed every database link and page test and changed no year result. Neither lost a passing test.

**A third, separate item: the page reader** (`coverage-sweep/scholarship.ts`). It keeps only the first start year, adds coursework to some PhD awards, and stores marks needed to keep an award as marks needed to win it. It needs its own owner and approval, because it changes what is read from pages.

## 2. Rules fixed by this split

**Year display**
1. Compare the award's year with the course's **next intake on or after today**. This keeps today's labels and removes the 1 January fault.
2. Show an award one year older, marked with its year, only when no newer edition of the same award is published.
3. An award that states several years or a range has stated its scope. It is **not** carried past its last year (Y05).
4. An award that states no year is never marked.
5. Where a course has no dated intake, the current setting still applies. Moving that setting at the new year is S1-Build's rollover question, not part of this package.

**Links**
1. **A missing level is never read as "all levels".** REQ-1 links across the university only when the page's own scope sentence is proved.
2. A research-only award links to research courses only.
3. A person's decision is never overridden.

**Ruling needed (COORD-S1).** Today an award that names a field but no level links to every level in that field. Test L07 in #2732 kept that behaviour. It conflicts with "never infer eligibility from a missing level" in #2737. On 28 Nov this covered 123 awards at 34 providers. **Recommendation:** make no new links of this kind, leave the existing ones in place, and review them by university. Removing them together would be a bulk withdrawal.

## 3. Tests for the split

| Area asked for in #2737 | Tests | Result on current code |
|---|---|---|
| Wrong links | L02, L06, L08, L09, S05, P01, P02, R08, R09, R11 | L06, L08, L09, P01, P02, R08, R11 fail |
| Missing links | L04, L05, S04, S05 | L04, S04 fail |
| Year rollover | P1-01, P1-04, P1-05, P1-06 | P1-01, P1-04 fail |
| Preserved year labels | P1-02, P1-03, P1-07, Y07, Y08, Y12 | All pass, and must stay passing |

- New suites: [rollover and labels](harness/results-rollover-label.csv) 5 pass, 2 fail. [Marks](harness/results-marks.csv) 3 pass, 4 fail.
- The earlier 63 cases are unchanged.

## 4. Boundary with Build-UI

This follows what Build-UI posted at 22:40 (#2734) and 22:51 (#2743). **Build-UI still needs to confirm the two lines marked ★.**

| Part | Owner |
|---|---|
| What the two Portal reads return: which awards, year, earlier-edition mark, status, nationality, payment duration, the mark's own sentence | **S2-Scholarship**, package 1 |
| All of `portal/src`: wording, layout, "Not recorded", filters, list and phone views | **Build-UI** |
| ★ `portal/src/lib/courseScholarshipsFormat.js` (the year wording). It is in neither reservation today | **Build-UI** |
| ★ Scholarships "Eligible intake" filter: the value sent and the reset fault | **Build-UI**. The list of intakes the server returns stays unchanged |
| Card and details fee year (#2268) | S1-Build. No shared file with either package |

**Order:** the read adds fields first. An older screen ignores them, so the two releases do not depend on each other. No fields are removed or renamed.

**Build-UI's question: is a mark for winning or for keeping the award?**
- **FB-4B.3-04 (Victoria University): keeping it.** `CURRENT-STATE.md` records 50, 70 and 80 as continuation marks for the 10%, 20% and 30% discounts. Do not show them as entry marks.
- **The other seven: not on record.** [`marks-read-request.sql`](harness/marks-read-request.sql) returns each stored sentence.
- **The fault is general.** The reader stored a keep mark as a minimum in all four such cases (M02, M03, M04, M06). Until it is fixed, show the sentence and never the number alone.

## 5. Acceptance list for S1-Feedback-Closure

File: [`SCHOLARSHIP-51-ACCEPTANCE-LIST.csv`](SCHOLARSHIP-51-ACCEPTANCE-LIST.csv).

| State | Items |
|---|---:|
| **Ready for acceptance** | **0** |
| Exact course, waiting for one stored-value read | 41 |
| Course identity open | 10 |

**The read could make some of the 41 ready without any release.** The evidence for most of them is a group finding, not a check of each course. An item is ready when the read shows all three:
1. the main international award is `LISTED`;
2. it has the right year, or is correctly marked with the earlier one;
3. no listed award carries a flag.

S1-Feedback-Closure then compares the screen, and S3-Release-QA confirms.

## 6. Read request for Build-Validate

[`live-read-request.sql`](harness/live-read-request.sql): one read-only SELECT, one row per course, for the 41. **S2-Scholarship has not run it and has no authority to.** #2737 lets Build-Validate run bounded SELECTs for assigned IDs, so COORD-S1 needs to assign these.

It was tested on made-up data: its `LISTED` set matched the Portal's own function on all 7 courses (43 awards), and all 9 classification cases were right ([results](harness/results-live-read-selftest.csv)).

| Outcome | Meaning | Goes to |
|---|---|---|
| `LISTED`, no flag | Shown correctly | S1-Feedback-Closure |
| `LISTED` with a flag | Possible wrong link: check the sentence | Package 2 |
| `HIDDEN_ONE_YEAR_BACK`, `HIDDEN_SECOND_YEAR` | Year rule | Package 1 |
| `NO_LINK_SCOPE_PROVED`, `NO_LINK_SYSTEM_NONE` | Missing link | Package 2 |
| `NO_LINK_OTHER` | The page proves no scope: stays unlinked | Page review |
| `NOT_PUBLISHED` | See its hold reason | Publication or acquisition |

The flags are word checks. They point to awards to look at; they do not prove a fault.

## 7. Identity update from S2-L1 (#2744)

| Item | Finding | Next |
|---|---|---|
| FB-9.C11-04 | Newcastle registers the dual Master of Public Health / Master of Health Management and Policy, and a single Master of Public Health | S1-Feedback-Closure confirms the dual degree |
| FB-11C.C08-02 | No Software Engineering registration at Sydney; three Master of Professional Engineering variants exist | S1-Feedback-Closure names the variant, or asks the reporter |
| FB-9.C04-05 | Three distinct SCU registrations, by campus | Bind by the campus the feedback names |
| FB-11C.C04-02 | 019184J (208 weeks) or 107969J (156 weeks) | Bind by the length the feedback names |
