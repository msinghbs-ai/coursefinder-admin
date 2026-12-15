# S2L-X1: stored-evidence export for S2-Link (S1-Build, 15 Dec 2026 13:00 AEDT)

Read-only; no capture. Read live at 12:50–12:58 AEDT.

## Keys
- **119** workable rows of `S2-LINK-B2-CLASSIFIED.csv`: excludes classes `EXCLUDED_CLAIM`, `EXCLUDED_HUMAN_REVIEW`, `PROTECTED_LOCK` and `SHARED_LIST_PAGE_NONAWARD`.
- **296** rows of `S2-LINK-B3-WORKLIST-PARTITION.csv` in classes `SEARCH_FOUND_NO_SAMPLE` (141), `CANDIDATE_SAMPLE_UNPROVED` (113) and `NO_PAGE_REJECTED_NEEDS_PAGE` (42).
- QUT 056390G.

That is 416 requested keys, which deduplicate to **392 distinct courses**: 23 appear in both files, and QUT 056390G is already among them. The list is in `keys.csv`.

## `S2L-X1-EXPORT.csv` (md5 `85cfdbafe181868bcefbef16c3b87714`, 392 rows, one per course)

| Column | Content |
|---|---|
| `pages_json` | Every stored page whose CRICOS index (`pipeline.page_cricos_index`) lists the course's code: evidence id, sha256, URL, `captured_at`, **number of distinct codes printed**, and page host |
| `view_url_heuristic` | **A URL heuristic only.** It does not establish the view: for example, Torrens' "master-of-international-hotel-management" contains "international" as part of the title |
| `active_official_link` | Active `official_course` or `official` links |
| `active_lock` | Active `pipeline.manual_locks` on the course |
| `url_manual_edits` | Count of `manual_edit_log` entries on `official_url` or `course_url` |

Own-host status is shown by `page_host`. Compare it with the provider's site, for example `bluelotus.edu.au` against Southern Cross University.

## Headline

| Measure | Courses |
|---|---:|
| With any stored page printing their code | 17 of 392 |
| With a page printing **exactly one code, their own** | **1**: AUT 054670D, evidence `24872000…`, https://aut.edu.au/course/BMIN20/, captured 6 Dec 2026 |
| With an active official link | 0 |
| With an active lock | 0 |

Most hits are multi-code fee lists, which are audience and fee evidence, not binding evidence. For example, UNE `course-fees-2027` prints 99 codes and `course-fees-2026` prints 117.

## Not yet in this export (due at the next material update)
- **Title or heading presence** (a page-text scan).
- **Last outcome and held reasons of `official_link_admit_v1` and `feed_link_admit_v1`.** Both write `pipeline.admin_control_events`; the per-course join timed out within the delivery window.
- **Pending Layer 4 link items** (`pipeline.layer4_review_items`, `field_code` like link).
- **`all.feed_page_template` per provider.**

Each will be a bounded follow-up query. None changes the headline: only one stored copy prints exactly its own code.
