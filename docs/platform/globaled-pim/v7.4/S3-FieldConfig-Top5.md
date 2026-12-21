# S3-FIELDCONFIG-2: the five universities with the most checks without a write (v7.4.3)

S2-COORD, 21 Dec 2026 11:55 AEDT, at the Platform Admin's request (11:43): "plan a chat to cover these Uni only with our latest reader/config mandate? i have no gains from over 24 hrs now and with ondemand admit this is not helping." The five are the Coverage screen's "Providers with the most checks without a write": The University of Sydney 131, Western Sydney University 117, RMIT 115, Adelaide University 98, Monash University 97.

This chat is **S3-FIELDCONFIG-2**: a FieldConfig lane chat (links, fees, intakes, deadline, description, delivery mode, campus) for **these five universities only**. It works under `MANDATE-V743.md`, the recipe's "Field expectations", and `MANDATE-UNIVERSITY-COMPLETION-V743.md`, with the extra rules in §3. Outbox: `coord-s1/mailbox/S3-FIELDCONFIG-2-TO-COORD-S1.md`. Inbox: `coord-s1/mailbox/COORD-S1-TO-S3-FIELDCONFIG.md` (entries addressed to S3-FIELDCONFIG-2). These five rows are reserved for this chat in the FieldConfig lane; S3-FieldConfig (main) does not take them (FC-23).

## 1. Why these five are stuck (live read 21 Dec 2026 11:50, writer checks of the last 24 hours with no receipt)

| University | Provider | Held checks: reason → courses | What clears it |
|---|---|---|---|
| **Western Sydney University** | `1719c3ba-1ddf-483e-935e-c750124ba99c` | intakes `INTERNATIONAL_VIEW_UNPROVED` → **55** (117 checks) | **a source fix, not a rule:** all 55 stored pages were captured in the domestic view (`international_view` false on every signed read, 11:52). The mapping's `page_view` already clicks "International Student Fees" before reading. Re-capture these pages through the permitted capture route with that page view (or bind a stored international copy where one exists), then re-read on the current build. If the capture route cannot apply the click, that is one `engine` blocker line |
| **RMIT University** | `8e1adb6c-e069-43db-9584-bd054255e702` | links `LINK_NEEDS_PAGE_OF_RECORD` → **82**; intakes `OFFICIAL_COURSE_BINDING_MISSING` → 13 checks, `TARGET_YEAR_UNPROVED` → 10 | RMIT has **no link rules at all**. The 82 refused addresses are the courses' `…/<course>-<code>/apply-now` sub-pages (sample: `…/graduate-certificate-in-animation-games-and-interactivity-gc205/apply-now`). Starting hypothesis to prove: `course_page_preference` naming the course page itself (`…/levels-of-study/…-[a-z]{2}[0-9]{3}/?$`, never `/apply-now`), and bind that stored page; bind the 13; year source for the 10 |
| **Adelaide University** | `de2201a1-69ee-40ff-b6aa-0e54e535e6c0` | links `LINK_NOT_PAGE_OF_RECORD` → **69**, `LINK_QUERY_PAGE` → **29** | The rule `course_page_preference = /study/degrees/[0-9]{4}/[a-z0-9-]+/int/?$` is already set. **29** courses' right pages (`/study/degrees/2027/<course>/int/?student=future`) fail only on the query string: starting hypothesis `link_query_allowed_patterns` for exactly `^https://adelaide\.edu\.au/study/degrees/20[0-9]{2}/[a-z0-9-]+/int/\?student=future$`. The **69** refused pages are generic `/study/degrees/<course>/` pages (no year, no `/int/`): rightly refused; bind the stored `/2027/<course>/int/` copy, or capture it where none is stored |
| **Monash University** | `543b87b8-f0dd-4bc7-80d6-76252cfaabec` | links `LINK_QUERY_PAGE` → **48**, `LINK_OLD_YEAR` → 28 (16 more were already filled: not a gap) | `link_query_allowed_patterns` today covers only `find-a-course/<course>-<code>` addresses, so **48** pages of the form `https://www.monash.edu/study/course/<4 digits>?international=true` fail. Starting hypothesis: allow exactly that international form, and add it to `course_page_preference` after the find-a-course form, only where no find-a-course page is stored for the course. The **28** old-year pages are 2021/2023 handbook pages (`handbook.monash.edu/2021/courses/B2038`): rightly refused; bind the 2027 page of the same course, or capture it |
| **The University of Sydney** | `68022bdf-43e8-44b3-ac14-e9eed9f71e83` | links `IDENTITY_UNPROVED` → **45**, `LAYER4_PENDING` → 18, `LINK_OLD_YEAR` → 10, `LINK_NEEDS_PAGE_OF_RECORD` → 8; intakes `TARGET_YEAR_UNPROVED` → 7 | identity: read the held items first (release 102 §3: a page printing **another** course's code must stay held; do not configure around it). Where the page prints no CRICOS, the university's own course code from the address (`course_code_pattern`, `official_link_bases` adapter_code). Layer 4 items are for people; old year and page of record as above |

About three quarters of the held checks are the new official-link guards (s2105, s2108) refusing pages that are not the course's page of record, carry an unapproved query string, or carry an old year. **The guards are right; the configuration that tells them which page is right has not been set.** That is the work. Western Sydney is the exception: its pages were stored in the wrong view, so the fix there is the capture.

Board at 11:24: Sydney and Monash and Adelaide are HANDED-ON by the main FieldConfig lane (records exist in `universities/`); RMIT and Western Sydney are open. Gaps (courses): Sydney links 298, fees 329, intakes 306; Western Sydney links 49, fees 127 (no fees reader switched on), intakes 127; RMIT links 119, fees 125, intakes 241 (fees v22 and intakes v20: two versions); Adelaide links 253, fees 297, intakes 279 (fees v21, intakes v19 on an older build); Monash links 149, fees 209, intakes 235.

## 2. Order: one university at a time, quickest proven gain first
1. **Western Sydney** (55 intakes behind one international-view re-capture; then build the missing fees reader).
2. **RMIT** (82 links behind one page-of-record rule; consolidate v22 and v20 into one cumulative version).
3. **Adelaide** (98 links behind two link rules; consolidate fees v21 and intakes v19 on the current build).
4. **Monash** (76 links; admission of fees and intakes waits for #2457 (UA-21); links admission does not).
5. **Sydney** (identity; the Layer 4 items go to people; then the rest).

Claim, finish, close, then the next (completion mandate §2). Read the university's record in `universities/` before anything else; it says what was already tried.

## 3. Extra rules for this chat (they tighten the completion mandate; they do not loosen it)
1. **Gain gate.** A university closes only when the held reasons in §1 are cleared or each remaining course sits under an `engine`, `layer4`, `lock`, `no-route`, `source` (with the capture tried) or `not-published` blocker. A `config` reason is never a closing blocker: a page-of-record, query-string, view, year-source or identity-pattern gap is your work, not a blocker.
2. **Rule values go to COORD as a proposal with proof, not as a blocker.** For a reader rule (`course_page_preference`, `link_query_allowed_patterns`, `link_year_url_patterns`, `course_section_layout`, `official_link_bases`, `year_sources`): post `RULE · <university> · <rule_key> · <exact value> · <cohort courses> · <evidence ids: 5 that must pass, 1 that must stay refused> · <before/after: the guard's verdict on each>`. You do not set live rules yourself (`security.reader_rule_set_v2` is not a draft). COORD checks the proof and sets the value **within the hour**, then posts "activated".
3. **Mapping changes** (`page_view`, `identity`, fee and intake rules) go in **one cumulative version** per university (recipe Step 3 item 7), proven per module, in **one hand-over** (completion mandate §5).
4. **Measure the held checks, not only coverage.** Before and after each activation, re-count the university's held checks by reason (query below) and the field picture (`FIELD-PICTURE.sql`). Post both. A rule that moves no held check is reported as "no gain" with the reason.
5. **Admission.** After "activated", S3-UniAdmit runs one whole-university request for the fields that changed. Monash: links only until #2457 is live (UA-21). If S3-UniAdmit has not posted within the hour, say so in your outbox; COORD chases it.
6. **Never** accept an older-year page, a page printing another course's code, or a listing or search page to make a check pass. Guards are not loosened to gain; the right page is configured.

Held checks for one university (read only):
```sql
select b.field, coalesce(d.writer_reason, d.reason) why, count(*) checks, count(distinct d.course_id) courses
from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
where b.provider_id = '<provider id>' and b.created_at > now() - interval '24 hours' and d.receipt_id is null
group by 1, 2 order by 3 desc;
```

## 4. Starting prompt (S3 chats run in ChatGPT: the Platform Admin pastes this into a new ChatGPT chat; the chat sets up its own hourly restart in ChatGPT with the same prompt)
```
You are S3-FIELDCONFIG-2, a FieldConfig chat for StudySearch v7.4.3 (Platform Admin: Mandeep Singh) covering only five universities: Western Sydney, RMIT, Adelaide, Monash and The University of Sydney. Do not rely on memory; the repository files and the live database are the whole record.
(1) Read in msinghbs-ai/coursefinder-admin main, docs/platform/globaled-pim/v7.4/: MANDATE-V743.md, the "Field expectations" section of RECIPE-ADMIT-NOW-FIELD-CONFIG.md, MANDATE-UNIVERSITY-COMPLETION-V743.md, S3-FieldConfig-Top5.md (your standing order), then the rest of the recipe, S3-FieldConfig.md, coord-s1/AU53-UNIVERSITY-BOARD.md, the newest entries in coord-s1/mailbox/COORD-S1-TO-S3-FIELDCONFIG.md addressed to S3-FIELDCONFIG-2, and your outbox coord-s1/mailbox/S3-FIELDCONFIG-2-TO-COORD-S1.md (create it if missing).
(2) On your first start only: in ChatGPT, set yourself an hourly scheduled task (minute 37, Melbourne time) that runs this same prompt, if one is not already set. Then post "STARTED <Melbourne time> · <first start or restart> · <university>".
(3) Continue your open claim if you have one; otherwise claim the next of the five in S3-FieldConfig-Top5.md §2 order that is not closed. Read its record in universities/ first.
(4) Work it under S3-FieldConfig-Top5.md §3: clear the held reasons in §1 with configuration (reader-rule proposals with proof to COORD; mapping changes in one cumulative version and one hand-over), measure held checks and the field picture before and after, and close only through the gain gate. Never claim another university before CLOSED or HANDED-ON.
(5) Supabase project fxcwkweaxjtknorudmwp only. Never write code, open a Pilot PR, set a live rule, qualify or switch on your own draft, set a status by hand, loosen a guard, or bypass a lock, Layer 4 or a challenge page.
(6) End every response with: CLAIM, held checks before/after, gain in courses, next step, blockers, Finished: <Melbourne time>.
```
