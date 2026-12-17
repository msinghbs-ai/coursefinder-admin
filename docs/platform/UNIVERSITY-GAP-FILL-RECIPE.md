# Recipe: fill one university's data gaps

Version 0.6, 17 Dec 2026. Follows [StudySearch v7.4.3](globaled-pim/v7.4/README.md) (PC-V743-AU53-01). Requested by the Platform Admin, 17 Dec 2026, 11:34 AEDT. Written by S2-Build-Reader from the University of Newcastle work.

**Status: in progress.** Every step has been run for Newcastle except parts of step 7 that need an engine change. This file is updated as each step is proved.

**Use it when** a chat takes one university and must get its missing course links, fees, start dates, entry, English and descriptions ready and admitted.

## Automatic maintenance comes first

Run the existing field-specific flow across all eligible providers. A manual per-provider pass is for remaining exceptions. Resolve the active reader and gate together, reuse valid signed evidence, compare narrow changes on stored positives and negatives, qualify independently and fence any authorised activation. Preserve good values. Reconsider only affected keys. Record actual writes, completions and losses separately. Follow MAINT-01–08. The historical Newcastle results below are subject to the five additional exclusions in the current design.

## Rules that apply to every step

- University work is configuration and data. It is never a Pilot pull request (Rule 0).
- Every value comes from the university's own stored page or document. Match by CRICOS code, then the university's own course code, then an exact unique title. Anything less goes to Layer 4.
- If no source proves a value, leave it empty.
- Each fact keeps its own source. Never join two quotes into one proof. A link from one page to another does not prove who the second page is for.
- A setting can change how a page is read. It can never switch off identity, audience, year, lock or review checks.
- Whoever prepares a list cannot be its independent checker. Name the checker before asking for approval to write.
- A chat needs the Platform Admin's direct approval for paid captures, live writes, settings and bulk changes. A note from another chat is not approval.
- Read every write back before reporting it.

## The steps

| # | Step | Finished when |
|---|---|---|
| 1 | Claim the university | No other chat is working on it |
| 2 | Take one baseline | Every active course is in one file, with each field marked held or missing |
| 3 | Sort courses by identity | Every course has one identity state |
| 4 | Create the university's sheet tabs | The gap table adds up to the baseline |
| 5 | Use stored copies first | Every stored central document has been read |
| 5a | Compare a few courses field by field | Every gap has a class and a cause |
| 6 | Capture only what is missing | Each new page is stored and read |
| 7 | Update the reader settings | The mapping passes on stored samples |
| 8 | Admit | Each value has a receipt and is read back |
| 9 | Close and record | Sheet, evidence files and outbox entry agree |

### 1. Claim the university
1. Check the reference sheet (Overview, Changes and the university tabs) and the latest outbox entries.
2. Pick the largest gap nobody holds, and post the claim in your own outbox.

### 2. Take one baseline
1. Query the database once, for this university only. Save the result to a file and work from the file.
2. Record the time of the query. Use the sheet, not new queries, until something is written.

Links held now:

```sql
select count(*) courses,
       count(*) filter (where exists (
         select 1 from catalogue.course_links l
          where l.course_id = c.id and l.link_type = 'official_course' and l.status = 'active')) linked
  from catalogue.courses c
 where c.provider_id = '<provider id>' and c.lifecycle_status = 'active';
```

### 3. Sort courses by identity
Do this before looking for values. At Newcastle, 995 of 1,478 missing values sat in 207 courses that may not be offered at all.

Look for the university's own teach-out page and its full degree list first. Together they settled most of Newcastle's unlinked courses.

| State | What to do |
|---|---|
| Own page prints the CRICOS code | Fill the fields |
| Linked page prints no code, or another course's code | Layer 4 link decision |
| On the fee list only | Keep the fee; confirm there is no page |
| In teach out, closed, or replaced by a new code | Propose as not offered |
| On no source | Confirm whether it is offered |

### 4. Create the university's sheet tabs
Add two tabs to the reference sheet. Do not change another chat's rows.

- **"<University> 2027"**: identity states, then the gap table (missing, in scope decisions, prepared, still open, why), then one row per action with CRICOS code, evidence, next action and course UUID, then reader findings.
- **"<University> entry 2027"**: one row per course and country.
- Add one row to Overview and one to Changes.
- Prepared plus still open plus scope decisions must equal missing for every field.
- The repository is public. Never put the sheet's address, raw pages or private data in it.

### 5. Use stored copies first
1. List what is stored, and read the central documents first: fee lists, calendar, entry tables, prospectus. One document can fill hundreds of courses.
2. Read stored copies in the container. This costs no Firecrawl credit.

```sql
select public.svc_ondemand_submit_v1('<provider id>', 'page_text_v1',
         array['<evidence id>']::uuid[], p_reason => '<who, when, why>');
```

3. Use `page_text_v1` for text and codes, `pdf_tables` for PDF tables, `fields_v1` for course pages, `calendar_v1` for calendars and `description_v1` for descriptions.
4. Check the year printed on each document. Newcastle had 11 fees for 2027 stored as 2026.
5. Check that a `fields_v1` read cannot trigger scheduled admission before you have approval to write.

### 5a. Compare a few courses field by field
Do this before any large read. Nine courses were enough to explain most of Newcastle's gaps.

1. Pick one bachelor, one diploma and one master in the same subject. If an award is not offered, record that and use the nearest one as a comparator.
2. For each field, put the printed words, the reader's output, the proof result and the held value side by side.
3. Give each gap one class. The class decides the next step.

| Class | Meaning | Next step |
|---|---|---|
| A | No stored page has it | Capture that one page |
| B | Stored, never read | Run the reader on the stored copy |
| C | Reader missed it | Change a setting, or prompt S1-Build |
| D | Read as the wrong thing | Correct it, and add a test case |
| E | Refused on proof or identity | Layer 4 |
| F | Proved, not admitted | Find what blocks the writer |
| G | Already held | Nothing |

4. Check class F across the whole university at once. One cause usually covers many courses.
5. A field can look filled and still be incomplete. Check the parts, such as the four IELTS bands.

### 6. Capture only what is missing
1. Check the credit the platform sees: `select security.on_demand_credit_left_v1();`. If it says 0, check the meter before assuming the account is empty. On 17 Dec the meter was wrong.
2. Check the daily limit `firecrawl.ondemand_credits_per_day`. It is enforced and shared by every university.
3. Check whether the site was already crawled. A full crawl has a 30-day cooldown. At Newcastle 3,186 addresses were already on file.
4. Map subdomains separately, such as a pathway college. A map costs 1 credit: `security.ondemand_site_map_v2(provider, host, paths, reason)`.
5. Capture named pages: `security.ondemand_page_capture_v2(provider, url, reason)`. Each reserves up to 5 credits; Newcastle's cost 1 each.
6. Ask for approval with a number: pages, the most it can cost, and what else the change affects.
7. Never pass a robots.txt block or a challenge page.
8. Read each new page with `page_text_v1`.

### 7. Update the reader settings
1. Find why the reader missed the value: wrong page, wrong view, layout, wording or year.
2. If a setting can fix it, change the setting:
   - word lists and patterns: `security.reader_rule_set_v2` (one university where possible);
   - page or table layout: `security.uni_adapter_mapping_save_v1`, which saves a new draft version;
   - a fee list: `security.fee_schedule_register_v1`.
3. Test the draft on stored copies, including one page that must fail: `security.uni_adapter_mapping_qualify_v2`.
4. Record the mapping version and reader build with the result. A pass on one build is not a pass on another.
5. Activation is a separate approval. A pass never switches anything on.
6. Prepare test cases from the stored pages: the expected value, and at least one page that must be held. Newcastle's are in `UON-READER-CASES.json`.
7. If no setting can express the case, write one line to the Platform Admin and stop. The value stays empty. Code changes go to S1-Build after the Platform Admin approves the pull request by name.

### 8. Admit
Work in this order, because later fields depend on the link.

| Order | Field | Route |
|---|---|---|
| 1 | Course link | `security.course_page_refind_report_v1` to preview, `security.course_page_refind_v1` for one course, `security.d74_link_batch_v1` for the university |
| 2 | Tuition | `security.d74_fee_batch_v1` where the course page prints the year; otherwise the fee list (below) |
| 3 | Start dates | `security.d74_intake_batch_v1`; approve the calendar first; never infer a day from a month |
| 4 | Closing dates | `security.d74_deadline_batch_v1`; needs a start date |
| 5 | English | `security.d74_english_batch_v1`, only where the university has an active `english` module. Otherwise by exact key (below) |
| 6 | Academic entry | Entry tables by country, after an independent check |
| 7 | Description | `security.d74_description_batch_v1`; a summary, never copied sentences |

**Fees when the course page prints no year** (`TARGET_YEAR_UNPROVED`):
1. Use the university's registered fee list for that year. Run `fee-schedule-etl` as a dry run on the stored copy and compare it with the live fees.
2. The dry run needs the original PDF or a clean text copy. A web-page rendering of the PDF is refused.
3. Where the list prints no CRICOS code, match by program code. The course's own page must print both its CRICOS code and that program code, and the same amount. Never add a missing zero to a code.
4. Do not take the fee year from the next start date.
5. Write with `security.native_fee_admit_v1`, with a receipt for each row, in one transaction that fails unless every row is admitted.

**IELTS bands when the overall is held but the bands are missing:**
1. List active IELTS rows with no bands.
2. Keep a course only if its own page prints its CRICOS code, every IELTS pair on the page gives the same numbers, the overall equals the held value, and the reader's own proof passes.
3. Hold a page that prints two different minimums. The reader takes the first one without a warning.
4. With approval, write by exact key in one transaction that checks each key again and fails unless all are written. Keep the old row in the receipt.
5. Publish, then validate every receipt on both feeds.

**Closing dates on a central page:**
1. Look for every page on the university's site that gives closing dates, and read who each one is for. Newcastle has a postgraduate page and an international page, and their dates differ by months.
2. Use only a page that names international students as its audience. If two pages for the same audience differ, hold.
3. Bind a date only when the page's term and start date both match what the course's own international page prints.
4. Hold named exceptions, conditional intakes and starts that differ.
5. Never use orientation, payment or arrival dates.
6. Check how many closing dates have already passed, and tell the Platform Admin before writing them.

1. Preview first where the route has a preview.
2. Have a second chat check new kinds of values before the first write.
3. Run one batch and read it back. A batch is finished when its state in `pipeline.d74_field_batches` is `done`.
4. Send doubtful cases to Layer 4 with a recommendation. A person decides them.
5. Courses that are not offered go through `security.course_offering_hold_v1` after the Platform Admin approves. It takes up to 100 courses a call, is reversible, and refuses a course with an active link or a bound page.

### 9. Close and record
1. Update your sheet tabs, Overview row and Changes row with the new numbers.
2. Put evidence files in your evidence folder, and one outbox entry with receipts and findings.
3. Merge the records pull request, then compare the md5 at the merge commit.
4. Report prepared, admitted and still open as separate numbers.
5. Undo any temporary setting, or say plainly that it is still in place.

## Newcastle so far

| Step | Result, 17 Dec 2026 |
|---|---|
| 1 to 4 | 457 courses, 1,478 missing values, two sheet tabs |
| 5 | 8 central documents read. 16 fees, entry for 52 courses and 30 description passages prepared |
| 5a | 9 courses, 99 field checks: 70 held, 29 gaps with a cause |
| 6 | 7 credits. 6 pages and 1 map. 15 more fees and 18 sets of start dates prepared |
| 7 | No missing field can be fixed by a setting alone. 17 test cases are ready. The changes needed are in `UON-BLOCKER-PROMPTS.md` |
| 8 | 34 fees, 45 start dates for 18 programs and 3 descriptions admitted; 79 of 79 fee and date receipts valid on both feeds. Later: 38 links, 31 descriptions in all, IELTS for 17 college programs. 210 courses not offered were archived. 242 of 247 active courses are linked. IELTS bands completed for 158 courses, all valid on both feeds. 157 general closing dates withdrawn before writing; 245 international closing dates checked, not written |
| 9 | Outbox entries -78 to -88 and their evidence files |

## Traps found so far

| Trap | What to do |
|---|---|
| A fee list is offered as a course page | Reject it. It prints many courses |
| A pathway page lists the degrees it leads to | The automatic check calls it a conflict. Send it to Layer 4 |
| Two fees under one code (standard and accelerated) | Hold both until a person decides which applies |
| The link inventory holds only the addresses a site map could classify | Read the full list in `pipeline.site_map_returns` too. Version 0.2 said those addresses were lost; they are kept |
| `page_text_v1` drops links to any other host, including the university's own handbook site | Check the degree list for handbook addresses before saying a course has no page |
| A search guess is stored as a bound page | Do not trust it without a proven identity. At Newcastle many guessed program codes were wrong |
| `official_course_link` items have no decision branch in Layer 4 | They cannot be approved on the screen. 444 were waiting on 17 Dec, none ever decided |
| PTE and TOEFL scores without all four bands are kept as unverified | Expect only IELTS to show |
| A document's label and its file name give different years | Show both to the person deciding |
| The same PDF is stored many times | Count documents by content hash, not by row |
| Scores in a PDF table have sideways headings | Do not use the table until the reader fix is live |
| The newest stored copy is not always the usable one | List every stored copy by type and content hash before asking for a capture |
| The capture cycle re-captures pages that are already stored | Check stored copies first; read them again instead |
| A fee list route waits for an answer that has expired | Check the age of the last step, then run the dry run again |
| Another chat has put a hold on the same values | Read the sheet tab again just before writing |
| A field counts as filled when only part of it is held | Check the parts. 158 courses had an IELTS overall and no bands |
| A proved value is never written and no error shows | Check `pipeline.mapping_module_state` for that field, then `pipeline.admit_ready_items` for the parked reason |
| A page prints two different values for one field | Hold both. Compare every printed value, not only the first |
| A reader with rules has never run | Check `security.maintenance_hold_v1()` and the count of its reads before blaming the rule |
| An advert is read as an entry requirement | Read the quote before trusting a pending item. 41 items came from one scholarship advert |
| Old pending items stop a newer reader | Clear them first. Entry items need the Platform Admin, one at a time, or a registered adapter |
| A fee list prints one code on two awards | Hold the second row. Never match it to the other award |
| The validator says "not showing" for a description | Read the course on Website v3 and Zoho v3. The feed item it checks has no description |
| Two chats use the same migration number | Check open pull requests and the live head just before numbering |
| "Not read" is reported as "missing" | Check the held value first. Two closing dates reported as missed were already held |
| A closing dates page is linked from the international section, but is not for international students | Search the site for a second page before asking for approval. All 157 Newcastle dates from the first page were wrong |
| The person approving is asked to accept a weak proof | Treat that as a warning. Look for stronger proof first |
| A paused job reports success | Count what it read, not its status. One reader had 138 "successful" runs in a day and had never read a page |
| A pause covers far more than the job you need | List what a release would switch on before recommending it |
| A prompt already handed out turns out to be wrong | Replace it, mark the old version as not to be used, and say so in the reply |
