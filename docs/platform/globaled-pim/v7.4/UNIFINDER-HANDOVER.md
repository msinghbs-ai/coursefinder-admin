# UniFinder handover: from a recipe to live values

COORD-S1, 02 Jan 2027, 21:50 AEDT, release 735. Platform Admin, 2 January 2027, 21:42: "where has the these chats left the reader or templates, how the next step going to read to admit". Proved on Loyalist College the same evening.

## The rule
**A recipe written in the register is a note. The engine reads only a saved setting.** A university is handed in when the register row holds (column X) the saved version or rule draft number and (column Z) the test job with its result. Without both it is not handed in, whatever the Status says.

## Where each thing is
| Thing | Where | Who reads it next |
|---|---|---|
| The university's pages | `pipeline.evidence_artifacts`, tied to a course in `pipeline.coverage_course_pages` | The reader |
| Recipe in words, samples, lesson | Register, tabs "Canada 2027" and "New Zealand 2027", columns M to U | People and chats only |
| Setting for fee, start and English | `pipeline.uni_adapter_mapping_versions` (draft, qualified, active) | The test, then the engine |
| Setting for entry text and word rules | `pipeline.reader_rule_drafts`, then `pipeline.reader_rules` | The test, then the engine |
| Test result | `pipeline.reader_jobs`, `pipeline.reader_job_results` | S2-Acceptance |
| What is switched on | `pipeline.mapping_module_state`; register column Y | Run now, Admit now, the daily run |

## The chain, with the calls
1. **Stored first.** Use the stored course pages. Fetch only a page that is missing (calendar, fee list, English policy). Take its address from the site map, never guess it: on 2 January 101 fetches ended in "page not found", 101 credits.
2. **Save the setting** (chat):
```sql
select security.uni_adapter_mapping_check_v1('<mapping>'::jsonb);
select security.uni_adapter_mapping_save_v1('<provider>','<mapping>'::jsonb,'draft',null,'<chat, time, why>','<evidence ids>');
select security.reader_rule_draft_save_v1('<scope>','<provider>',null,'aer','heading_sections','<value>'::jsonb,'<why>','<chat>');
```
3. **Test it on every stored course page** (chat). The draft must be passed in `by_provider`, or the reader runs without it:
```sql
select public.svc_ondemand_submit_v1('<provider>','fields_v1',
 (select array_agg(distinct g.evidence_id) from catalogue.courses c join pipeline.coverage_course_pages g on g.course_id=c.id and g.status='bound'
   where c.provider_id='<provider>' and c.lifecycle_status='active'), null,
 jsonb_build_object('by_provider',jsonb_build_object('<provider>',(select mapping from pipeline.uni_adapter_mapping_versions where provider_id='<provider>' and version=<n>))),
 2027,'<chat, why>',null,null);
```
Then count what was read, and check `security.course_identity_outcome_v2('<provider>', <evidence>)` says `matched`.
4. **Independent check:** S2-Acceptance, every row, against the page. 5. **Switch on:** COORD-S1. 6. **Write:** S2-UniAdmit, Run now or Admit now. 7. **Read back.**

## The worked example: Loyalist College, version 1 (starts only)
- Calendar: `periods` {"Fall":"2027-09-08"}, quote "Wednesday, September 8 Classes begin – All students", evidence `fa7cf652-330b-435d-9581-eaa5d94d8636`.
- Start pattern (kind `row`, period `Fall`): `(?<=Start Date\(s\)\s+(?:[A-Z][a-z]+ \([A-Z][a-z]+\)\s+){0,3})September \(Fall\)(?:(?= {year}\b)|(?! ?20[0-9]{2}))(?=[\s\S]{0,300}?Open to\s+(?:Domestic Students\s+)?International Students)`
- Identity `title`; page view `none`; no fee pattern (the page prints 2025-26 only).
- Test job `8c5035cb-1e4d-403f-934b-512cbbdc9eb8`: 55 pages, 30 seconds, US$0.03, no new fetch. 26 of 55 courses are open to international students, 23 start in September, 23 read, all 55 pages matched by exact title.
- Not live. The course pages are from 23 October to 27 November 2026: fresh copies of the 26 first.

## What was learnt
- The checker refuses a `row` pattern without `{year}`; the year line above is the form it takes.
- "Open to" must name international students. 29 of the 55 courses are for domestic students only, and must get no start.
- One layout serves a whole university: one pattern for a field, not one for a course.
- A month on the page needs the dated calendar. A 2026/27 fee is never written as 2027.
