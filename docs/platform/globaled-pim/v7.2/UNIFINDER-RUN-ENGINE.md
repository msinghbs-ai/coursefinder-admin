# v7.2 UniFinder run engine (Pilot migration `20261215050000`)

- **Approved by name (Rule 0.1):** Platform Admin, 11 Dec 2026 about 11:19 AEDT, relayed by COORD-S1 at 11:20: "Approve: UniFinder run engine PR".
- **The Platform Admin's intent:** "can this be done by engine with unifinder. Its just request to firecrawl for expected scrape and extracted outcome, uni pages showcase same design and firecrawl needs to be guided what to find and scrapped agent should only help in vetting few and handover".
- **Owner:** S1-Build-Writers. This pull request comes after the writers' part 1 (Pilot #2191).
- **End state:** an agent declares a university's view and fields and vets a few pages. The engine then maps, captures, reads, proves and admits the whole university.

## What changed

All of it is generic. No university value is written in code.

| Item | Before | Now |
|---|---|---|
| E19: capture through the declared view | The run's fetch stage captured each course page with a plain scrape. It ignored the mapping's `page_view`. | A course page is captured through the university's declared view: query, data path, international address or declared steps (`security.declared_view_url_v1`, then `security.ondemand_page_capture_v3`). The view comes from the active mapping, or a qualified one for a first run. A page with no buildable view is captured as before. |
| Pacing | Captures in flight were not limited. On 10 Dec, 397 were sent at once, and Firecrawl answered 500 or nothing. | At most `fetch.max_in_flight_per_university` (15) captures of one university are in flight at once. |
| Transient faults | Failed at once. | Firecrawl 500 or no answer, not recorded, a time-out and a store failure are planned again once, after `fetch.transient_retry_minutes` (20). A second fault fails the page. |
| Refusal reasons | 241 failed plans carried no reason. `NOT_RECORDED` crawls stored no reason. | Every failed or retried plan keeps its reason in `fetch_refusal`. The capture worker (`ondemand-crawl`) keeps the database's own answer when it cannot record a page. A course page whose page text lacks the view's marker records `INTL_MARKER_MISSING`. |
| E8 and E9 | (In part 1, Pilot #2191.) | The read stage waits for the page text of the run's captures. It reads every module that is active and bound, records what it skipped, and never refuses the whole university. |
| Qualification | The `admitted` baseline compared only pages that admitted values were written from, so a run's new captures were never compared. | A page with no admitted value of its own is bound through the run's fetch plan (plan, course, evidence). It is compared with that course's admitted value. |

D74 already sees a capture at the course's own link address (`security.d74_same_course_page_v1`). The link writer binds the latest own-site copy with page text (E5, part 1).

## Edits

- `security.workflow_stage_v1`: five exact edits, md5-guarded against `dbbbe41bafe5f61247dabf9259dc25c9`, the live body after part 1.
- `security.uni_adapter_mapping_qualify_v2`: two exact edits, md5-guarded against `b1b47fb742386361eb0d9c1dd686cce7`.
- `supabase/functions/ondemand-crawl/index.ts`: the record step keeps the database's error. It is deployed by Deploy on merge.

## Rehearsal (rolled back, run 48681100007)

- The migration passed and was read back.
- 2,007 course pages are planned. 29 of them have a declared view today; the rest have no `page_view` in an active or qualified mapping.
- 241 failed plans carry no reason. From now on, every failure keeps one.

## Left (one line each)

- A university with no declared `page_view` is captured as a plain page. Declaring the view is configuration (the mapping), not code.
- The marker check reads the declared view's `marker`. A university whose international view prints no marker records nothing.
