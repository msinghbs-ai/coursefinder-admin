# Recipe companion: Monash University worked example

Version 0.2, 17 Dec 2026 17:04 AEDT (v0.1 16:35). Written by S2-Reader at the Platform Admin's request (17 Dec 2026, 16:28 AEDT: "create a gap fill document recipe").

This is a companion to the main recipe, `docs/platform/UNIVERSITY-GAP-FILL-RECIPE.md` (owned by S2-Build-Reader). It follows the same nine steps for a second university, records exactly which service routes were used, and lists the traps Monash added. The traps are proposed to S2-Build-Reader for the main recipe's trap table; this file does not change it.

The register's address and raw pages are not in this file, because the repository is public.

## Monash at a glance (live, 17 Dec 2026)

| | Value |
|---|---|
| Provider | Monash University, CRICOS 00008C |
| Active courses | 584 |
| Missing values (7 fields) | 1,848 at 15:20 AEDT |
| Of which | 1,091 in the 182 unlinked courses (scope), 479 absent on the page, 278 open on linked courses |
| Admitted today | Description +8 (311 → 319), intakes +1 (301 → 302) |
| After holds (17:03) | 537 active, 402 linked, 135 in Layer 4; missing values 1,566 |

## The steps, with the routes used

| # | Step | Monash result | Route or tool |
|---|---|---|---|
| 1 | Claim | Claimed in Admin #3428 | Outbox entry |
| 2 | Baseline | 584 courses, 7 fields, per course | `security.gap_closure_summary_v1(provider)`, `security.gap_closure_course_v1(course)` |
| 3 | Identity sort | 182 unlinked: R 76, D 17, N 5, P 6, O 9, C 69 | Stored page text (`reader_job_results`, route `page_text_v1`), `security.course_page_refind_report_v1(provider)` |
| 4 | Sheet tabs | "Monash 2027", Overview and Changes rows, Course gaps columns N–O | Sheets connector; read back |
| 5 | Stored copies first | 2,082 stored current course pages, 421 codes; no new link provable from them | `public.svc_ondemand_submit_v1` (routes `fields_v1`, `description_summary_v1`), skip filter off with `set_config('ondemand.skip_filled','off',true)` for re-proves |
| 6 | Capture | Limit restored 300 → 40,000 (Platform Admin 16:48). 34 credits: 3 research-degree pages stored; 24 bound `/study/course/<code>` pages return 404 or the Monash sign-in, while live codes redirect to a find-a-course page | `security.ondemand_page_capture_v2(provider, url, reason, 'claude_session', 'direct_first', null)`; page text with route `page_text_v1` |
| 7 | Reader settings | Not started: the v27 intake wording needs verified 2027 trimester and term dates | `uni_adapter_mapping_save_v1`, `uni_adapter_mapping_qualify_v2` (activation is a separate approval) |
| 8 | Admit | 8 descriptions admitted, 34 to Layer 4 | `security.d74_description_batch_v1(provider, year, limit)`, read back with `security.d74_batch_readback_v1(batch)` |
| 8a | Offering holds | 47 research degrees held as not offered through a course page; 46 refused only because a page is bound | `security.course_offering_hold_v1(ids, {"course_lists": [...]}, reason, approved_by)` |
| 8b | Link decisions to Layer 4 | 97 courses added to the Course page needed list; all 135 unlinked Monash courses are now open there | `security.course_page_needed_add_v1(course, url, reason, lane, evidence, item)` |
| 9 | Record | Admin #3428, #3429 and this entry; Course gaps columns N–O for 180 Monash rows | Outbox; md5 at the merge commit |

## Identity states used for unlinked courses

| Code | State | Outcome route |
|---|---|---|
| R | Joint or partner research degree with no course page (cotutelle, "X – Monash" PhD or MPhil) | `security.course_offering_hold_v1` once a stored research-degree list exists and no page is bound |
| D | Single research degree with no current page | Same |
| N | Non-award (exchange, study abroad) | Layer 4. Study Abroad is offered as a non-award program, so a "not offered" hold is wrong |
| P | Partner or double award (coursework) | Layer 4 |
| O | Coursework bound to an old handbook or course-finder edition | Capture the current own page |
| C | Coursework with no proven current page | Capture the current own page |
| S | Superseded code: the university's own page prints a different CRICOS code | Layer 4. A duplicate if that code is another linked course; a code correction if it is not in the catalogue |

## What the hold route checks (read before proposing holds)

`security.course_offering_hold_v1(course_ids, evidence, reason, approved_by)`:

- refuses a course that has an active official link, or **any page bound in `coverage_course_pages`**, even one whose identity is not proven;
- needs `evidence.course_lists`: stored copies of the university's own course lists that have page text;
- refuses a course whose code, or whose title, is printed on one of those lists;
- takes at most `courses.offering_hold_max` courses per call (100);
- sets the course to `suspended`, logs the event, and can be reversed with `security.course_offering_release_v1`.

## New traps from Monash

| Trap | What to do |
|---|---|
| The university's own page prints a different CRICOS code from the catalogue course (12 at Monash: 6 diplomas, 6 other courses) | Do not link it. Check whether that code is another catalogue course. If it is, and that course is already linked, this course is a duplicate: Layer 4. If not, it is a code correction: Layer 4 |
| The hold route refuses courses whose bound page is the wrong page (`identity_mismatch`, `blocked`, `fetch_failed`) | 105 of the 182 Monash courses have such a page. Ask S1-Build for a generic way to release an unproven bound page; do not edit the table directly |
| The on-demand capture is refused with "spend ondemand_allowance" before any direct read | The daily on-demand credit limit (`ondemand_credits_per_day`) counts across all chats. Check today's use first; raising it is a setting for the Platform Admin |
| The course-link search queue has eligible requests but no search has run since 2 Dec | Check `coverage_vendor_usage` for purpose `course_link_search` before waiting on the queue |
| A course said to be "bound by hand" | Check `pipeline.manual_locks` before asking for a lock override. At Monash there were none; only one binding had basis `manual` |
| An AI summary read is not a $0 stored read | Route `description_summary_v1` reports an estimated cost. Say so in the reason text and the outbox |
| Joint research degrees are often really offered | Monash advertises joint PhD programs. Record "not offered through a course page of its own", not "not offered" |
| A multi-course guide PDF (66 codes) makes the refind report show conflicts | Ignore guides as course pages; S1-Build P0 item 5 |
| Monash's own course search finds nothing by CRICOS code, even for a linked course (control 0101140: 0 results) | A "0 results" search page is not evidence that a course is not offered. Run a control with a known live code first |
| An old course URL returns 404 | Check a live code on the same URL pattern first. At Monash, live `/study/course/<code>` addresses redirect to `/study/courses/find-a-course/<slug>-<code>`; the 24 bound ones did not |
| A hold is approved but the route refuses it for a bound page | Put the course on the Layer 4 Course page needed list with the approval and the evidence, so a person can record no page |
| Times typed into reason texts | Read the clock (`TZ=Australia/Melbourne date`) for every reason text, heading and finish line |

## Still open at Monash

1. Done: the on-demand limit was restored by the Platform Admin's approval (16:48).
2. S1-Build: a generic release of unproven bound pages (blocks holds for 105 courses), the global link-search queue, and the stale intake dispositions.
3. Layer 4 (a person decides): 95 unlinked Monash courses are open on the Course page needed list. S2-Reader added 15 of them on 17 Dec through `security.course_page_needed_add_v1`: 9 superseded codes, 3 partner awards and 3 non-award registrations, each with its bound page, its stored copy and the reason. The other 8 superseded, partner and non-award courses (3, 3 and 2) were already open there. 34 descriptions are also in Layer 4.
4. Reader settings v27 (term and trimester wording) after verified 2027 dates are stored.
