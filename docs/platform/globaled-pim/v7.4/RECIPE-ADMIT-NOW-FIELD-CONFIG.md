# Recipe: field configuration for Admit now (v7.4.3)

COORD-S1, 20 Dec 2026. For the chat that prepares university configuration so that **Admit now** can fill fees, intakes and course links. Read `MANDATE-V743.md` and `MANDATE-ONDEMAND-V743.md` (same folder) first.

**The job in one line:** for each university, find out per course and field whether the value is admitted, extracted but not admitted, stored but not extracted, or not stored at all. Then fix only the configuration that moves the biggest group, and run Admit now.

## Rules
- Configuration only: reader rules, mapping versions, fee lists, calendars, page bindings and captures. No code, no branch, no pull request.
- Values come only from the university's own stored pages (GOLD2). Match a course by CRICOS code, then the university's own course code, then its exact unique title. A partial title goes to Layer 4.
- Manual locks and Layer 4 holds stay as they are.
- If configuration cannot express a case, write one line to COORD-S1 and move on. The value stays empty.
- Questions and results go to COORD-S1 (`COORD-S1` mailbox, your outbox file). Not to the Platform Admin.

## Step 1. Take the field picture

Run `FIELD-PICTURE.sql` (same folder) through the Supabase connector. Put the university ids in `prm.pids` (one or many). It only reads. The target year is next year in Melbourne time, and "current reader" is the platform's intended reader build.

Every active course lands in exactly one class per field:

| Class | Meaning | What to do |
|---|---|---|
| 1 admitted (target year) | The value for the target year is in the catalogue | Nothing. A re-run of Admit now replaces it if a newer proved value differs |
| 2 extracted on current reader, not admitted | The reader proved the value on the current build, but no write yet | Step 2: run Admit now |
| 3 extracted on an older reader only | Proved, but on an older build | Step 2: Admit now does a fresh read first |
| 4 stored page bound, nothing extracted | The course's own page is stored and bound, but the reader found no value | Step 3: reader configuration |
| 5 evidence linked, no bound page | Stored evidence is linked to the course, but no page is bound to it | Step 4: bind the page |
| 6 no stored evidence | Nothing stored for the course | Step 5: capture from the university's own site |

Work the biggest class first. One fix usually moves hundreds of courses.

## Step 2. Classes 2 and 3: run Admit now

```sql
select public.ondemand_api_v1('ondemand-v1-uniadmit', 'admit_now',
  '{"universities":["<provider id>"],"fields":["links","fees","intakes"]}'::jsonb);
select public.ondemand_api_v1('ondemand-v1-uniadmit', 'status', '{"request":"<request id>"}'::jsonb);
```

S3-UniAdmit normally runs this. A configuration chat may run it for its own university to test a fix.

If a whole field is held as `NOT_BOUND_TO_BUILD`, the university's mapping was last checked on an older reader build. Post one line to COORD-S1 with the university and field. COORD-S1 carries the qualification forward to the current build. Then run Admit now again.

## Step 3. Class 4: the reader found nothing on a stored page

1. **Read the stored page text** for 3 to 5 courses in class 4. Pick different levels (bachelor, master, diploma).

   ```sql
   select r.output->>'text' from pipeline.reader_job_results r
    where r.evidence_id = '<evidence id>' and r.route = 'page_text_v1' and r.status = 'ok'
    order by r.recorded_at desc limit 1;
   ```

   If there is none, read it in the container. This uses only the stored copy and costs nothing:

   ```sql
   select public.svc_ondemand_submit_v1('<provider id>', 'page_text_v1', array['<evidence id>']::uuid[], p_reason => '<chat, date, why>');
   ```

   The evidence id of a course's bound page is in `pipeline.coverage_course_pages` (`status = 'bound'`).

2. **Is the value printed on the page?**
   - **Not printed:** the university publishes it somewhere else, such as a fee list, an international fees page or an academic calendar. Find that document among the university's stored evidence. Register a fee list with `security.fee_schedule_register_v1(provider, url, fee_year, basis, fee_period, label, reason, state, format)`. If it is not stored, go to step 5.
   - **Printed, but missed:** compare the printed words with the reader output (`output->'d74_proof'` and `output->'fee'` / `output->'intakes'` of the `fields_v1` result for the same evidence). Name the cause: wrong section, layout, wording, year or audience.

3. **Change the configuration:**
   - **A word list or pattern:** use a reader rule for the one university.
     ```sql
     select security.reader_rule_set_v2('provider', '<provider id>', null, '<fees|intakes|english|aer>', '<rule key>', '<value>'::jsonb, '<chat, date, why>');
     ```
     The allowed keys and value shapes are in `pipeline.reader_rule_keys` (`field`, `rule_key`, `value_kind`, `allowed`, `help`).
   - **A page or table layout:** save a new draft mapping version, starting from the active one.
     ```sql
     select x.version, x.mapping from pipeline.uni_adapter_mapping_versions x
       join pipeline.mapping_module_state s on s.provider_id = x.provider_id and s.active_version = x.version
      where x.provider_id = '<provider id>' and s.module = '<fees|intakes>';
     select security.uni_adapter_mapping_save_v1('<provider id>', '<new mapping>'::jsonb, 'draft', null, '<chat, date, why>', '<evidence ids used>');
     ```

4. **Test on stored pages** in the container: at least 5 pages that should give a value, and 1 that must give nothing.
   ```sql
   select public.svc_ondemand_submit_v1('<provider id>', 'fields_v1', array[<evidence ids>]::uuid[],
     p_mapping => jsonb_build_object('by_provider', jsonb_build_object('<provider id>', '<new mapping>'::jsonb)),
     p_reason => '<chat, date, why>');
   ```
   Check the results in `pipeline.reader_job_results` for that job. Every expected value must match the printed words, and the negative page must give nothing.

5. **Hand over to COORD-S1** in one message: the university, field, mapping version or rule key, test job id, expected and actual values, and the class 4 count it should move. COORD-S1 qualifies it on the current build (`security.uni_adapter_mapping_qualify_v2`) and activates it (`security.mapping_module_activate_service_v1`) the same hour. Nobody approves their own configuration.

6. After activation, run Admit now (step 2) and take the picture again.

## Step 4. Class 5: evidence is stored but no page is bound

```sql
select security.course_page_refind_report_v1('<provider id>');   -- preview, changes nothing
select security.course_page_refind_v1('<course id>', '<chat, date, why>', true, '<chat name>');
```

The re-find binds a course only to its own stored page, proved by its CRICOS code or its own course code. A page that proves neither stays unbound. Send it to Layer 4 if a person must decide. After binding, run Admit now.

## Step 5. Class 6: nothing stored

Capture the course page or the central document from the university's own website only:

```sql
select security.ondemand_page_capture_v3('<provider id>', '<url on the university site>', '<chat, date, why>', '<chat name>', 'page_text', null, null);
```

- Never pass a robots.txt block or a challenge page. A third-party site is never a source.
- Capture central documents first (fee list, calendar). One document can fill hundreds of courses.
- Then bind (step 4) and read (step 3).

## Report

After each university, post to COORD-S1:

1. The field picture before and after, with class counts.
2. Admit now request ids, and the admitted counts per field.
3. Configuration changed: rule keys or mapping versions, with their test job ids.
4. Gaps left, with their class and the one-line reason.

## Picture on 20 Dec 2026 18:30 AEDT (six universities, target year 2027)

| University | Field | Admitted | 2 Extracted, not admitted | 3 Older reader | 4 Stored, not extracted | 5 Linked, not bound | 6 Nothing stored |
|---|---|---|---|---|---|---|---|
| UNSW Sydney | fees | 276 | 2 | 0 | 218 | 152 | 0 |
| UNSW Sydney | intakes | 442 | 3 | 1 | 51 | 151 | 0 |
| UNSW Sydney | links | 405 | 53 | 0 | 40 | 150 | 0 |
| The University of Sydney | fees | 320 | 3 | 4 | 70 | 252 | 0 |
| The University of Sydney | intakes | 343 | 0 | 0 | 54 | 252 | 0 |
| The University of Sydney | links | 324 | 50 | 0 | 1 | 274 | 0 |
| Monash University | fees | 328 | 0 | 1 | 161 | 47 | 0 |
| Monash University | intakes | 302 | 1 | 30 | 156 | 48 | 0 |
| Monash University | links | 341 | 55 | 0 | 94 | 47 | 0 |
| UTS | fees | 295 | 5 | 0 | 44 | 60 | 0 |
| UTS | intakes | 263 | 0 | 2 | 77 | 62 | 0 |
| UTS | links | 300 | 37 | 0 | 1 | 66 | 0 |
| RMIT University | fees | 382 | 0 | 0 | 27 | 98 | 0 |
| RMIT University | intakes | 266 | 36 | 4 | 103 | 98 | 0 |
| RMIT University | links | 109 | 282 | 0 | 18 | 98 | 0 |
| Adelaide University | fees | 202 | 3 | 0 | 43 | 251 | 0 |
| Adelaide University | intakes | 220 | 0 | 0 | 28 | 251 | 0 |
| Adelaide University | links | 243 | 6 | 0 | 1 | 249 | 0 |

**What the picture says:**
- Class 2 for links at RMIT (282) is the quickest win: Admit now fills it.
- The largest gaps are class 4 (stored, reader finds nothing) and class 5 (stored, not bound). Most of them need configuration, not new captures.
- Nothing needs capturing for these six universities yet.
