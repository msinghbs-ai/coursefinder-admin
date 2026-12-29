# On-demand admission mandate (v7.4.3)

Written 20 Dec 2026, about 15:05 AEDT, at the Platform Admin's request (14:58): a mandate for the on-demand job, aligned with the v7.4.3 design and not dependent on any chat's memory.

**Sources.** This file is built **only** from:
- the design documents named in section 2;
- the Platform Admin's own words in section 1.

It does not rely on any chat's memory. Where they differ, the Platform Admin's later words win, and the general mandate (`MANDATE-V743.md`) still applies.

The design is v7.4.3 (`globaled-pim/v7.4/`).

## 0. THE LOOP: do exactly this, in this order (Platform Admin, 21 Dec 2026 19:33: "complete data gap filled before moving on … clear for any dumb model to follow")

Read this section first. If anything later in this file or in another file seems to say otherwise, this section wins. `<p>` is the university's provider id; `<key>` is your lane key (§3 of `ONDEMAND-PIPELINE-V743.md`).

**One university at a time.** Do not start another university, and do not hand this one to another chat, until step 9 says CLOSED.

**What "complete" means.** Take every course the university **advertises today**: its current course page is proved to be the course's own by step 1, 2 or 3 of [Course identity in every country](README.md#course-identity-in-every-country). Each one has all three of:
- an official link;
- a 2027 international fee;
- a 2027 start date.

The only alternative is a recorded outcome for that field (admitted, held in Layer 4, absent on the page, not offered, or not for international students).

A course is **archived** only when it is removed from **both** the CRICOS register **and** the university's own site (Platform Admin 21 Dec 2026 20:32: "If courses are removed from cricos and uni, it should be archived"). A course still active on CRICOS is **never** archived by a lane, even when no current page prints its code: it stays active and is listed for the Platform Admin (correction 24 Dec 2026 08:40, after 59 La Trobe courses still on CRICOS were archived on the website check alone and restored). Coverage counts only courses that are not archived.

| Step | Do this | Exact call | Done when |
|---|---|---|---|
| 1 | **Measure.** Write the "before" line. | `select * from security.gap_closure_summary_v1('<p>')`: admitted and held per field. Then list the codes printed on the university's current course pages (stored `fields_v1` reads of its course-page addresses) and split the courses into **advertised today** and **not advertised**. | Both counts are in your log line. |
| 2a | **Stored first (Platform Admin 26 Dec 2026 01:14: "We have reading firecrawl repeatedly for same stored value").** Never capture a page that already has a good copy younger than the setting `ondemand.page_identity_max_age_days` (30 days). | `select u from unnest(array['<url>', …]) u where not exists (select 1 from pipeline.ondemand_crawls c where c.page_url = u and c.state = 'done' and c.refused is null and c.created_at > now() - make_interval(days => security.pipeline_num_v1('ondemand.page_identity_max_age_days', 30)::int))` gives the addresses that still need a copy; read everything else from the stored copy (`svc_ondemand_submit_v1` on the stored evidence). Re-capture a page with a young copy only when the stored copy is proved faulty (challenge page, empty text, wrong course) or the university says the page changed for a new year; write the reason. | Every capture call in your log is for an address the query returned, or carries its fault reason. |
| 2 | **Fresh copies.** | `security.on_demand_open_v1('claude_session', '<reason>', array['<p>'::uuid], '{"direct_reads":N}', null, null)`, then for each course page `security.ondemand_page_capture_v3('<p>', '<url>', '<reason>', 'claude_session', 'direct_first', null, null)`. This costs $0; Firecrawl is used only if the site refuses a plain read. | Pages are stored. A 404 is recorded as "page gone". |
| 3 | **Look at one live page** in the browser. | Read the page's markup and course data. Note where each field really is: in the visible text, in hidden blocks, or in the page's own course data (JSON). | You can name, for each field, where it sits. |
| 4 | **Reader configuration**, only if a field has no switched-on reader or the reader is wrong. | `security.uni_adapter_mapping_save_v1` (draft). Read the fresh copies with `public.svc_ondemand_submit_v1('<p>', 'fields_v1', …)` **and** `'page_text_v1'`. Then `security.uni_adapter_mapping_qualify_v2('<p>', <draft>, '<job>', '<reason>', 'sample_only')`. | Every `sample[].verdict` is `ok` or `ok_calendar`, and 0 are contradicting. Then `security.mapping_module_activate_service_v1(…, 'coordination')`. If any verdict is `no_page_text`, run `page_text_v1` and qualify again. |
| 5 | **ADMIT NOW, straight away.** Never skip this; never use another writer first. | `select public.ondemand_api_v1('<key>', 'admit_now', '{"universities":["<p>"],"fields":["links","fees","intakes","deadline"]}')`. Then every 5 minutes `public.ondemand_api_v1('<key>', 'status', '{"request":"<id>"}')`. | The status shows `settled` or `done`, with counts per field: filled, unchanged, held. |
| 6 | **Fix each held course** with the table below, then go back to step 5. | | |
| 7 | **Repeat steps 5 and 6** until a run fills 0 and every course still open has a reason from the table that only a person or S1-Build can act on. | | |
| 8 | **Check the consumers.** | Open three courses on the Website and in Zoho and confirm the new values are there. | The values match. |
| 9 | **CLOSED line** in your log, through a records PR with automerge. | Before and after per field. The open courses grouped by reason. Lessons go into `LESSONS-FIELD-CONFIG.md`. | Merged and read back. |

**Held course: what to do (step 6)**

| What you see | What it means | Do this yourself, now |
|---|---|---|
| The course is linked to an old handbook year, a research-centre page, a VET or pathway page, or an address that returns 404 | Wrong link | Find the university's current page for the course: by its register code, then the university's own code, then the exact name in the title or heading. Capture it (step 2), then `security.course_page_rebind_v2('<course>', '<current url>', '<cricos_code, own_code or exact_title>', '<reason>')`; the platform proves the identity itself from the stored copy. Then step 5. If the name is only close, send COORD-S1 the attributes that agree and any that do not. |
| No current page matches the course by code or exact name | Not advertised on the site, but check the register (CRICOS in Australia) | **Still active on CRICOS: do not archive.** Leave it active, do not fill it from another course's page, and list it in the CLOSED line under **"Not advertised, still on CRICOS"** for the Platform Admin. **Gone from CRICOS and the site:** archived by the CRICOS or university course sync (Platform Admin 21 Dec 2026 20:32). Coverage counts only courses that are not archived. |
| `NO_INTAKE_ROW`, `evidence_pending`, `queue_read` | Not read yet | Step 5 again after a switch-on or a rebind. If it is still held, check the course is linked to the current page. |
| `fee_list` | The fee is in a central fee list | Run the registered list: `pipeline.svc_pilot_submit_nonce('fee-schedule-etl', '{"mode":"dry_run","schedule":"<key>","provider_id":"<p>"}')`, then the same with `"apply"`. |
| The fee is printed with **no year** (for example "Indicative annual fee") and the year's fee list does not have the course | The year is proved by the university's own fee list for that year, stored as evidence (Platform Admin 21 Dec 2026 21:41) | Register the year's fee list and set the university's rule that course-page fees are validated against it (release 115b). The page amount must appear in that list; the fee keeps both evidences and is marked indicative. Until release 115b is LIVE, list the courses with the amount, the page and the matching list amount. |
| `identity_unresolved` | The page is not proved to be this course | Rebind, as in the first row. |
| A call is refused by a safety check, or something only code could fix | Engine fault | One line to S1-Build (`COORD-S1-TO-S1-BUILD.md`), marked P0. Carry on with the other courses. Never work around the check. |

**Never:** wait for another chat; hand the university on; build engine code; write a value whose year or identity is not proved; stop to ask the Platform Admin before steps 1 to 8 are done.

## 0a. LOOK BEHIND THE PAGE before saying a value is not there (Platform Admin, 29 Dec 2026)

His words: 22:00 "Can t we use site map and ai to find more about that or read it on course pages itself. We need to identify where each of these uni display for courses." 22:36 "Load the pages by selecting global, India and nepal". 22:39 "You you need go do this with firecrawl and store it as evidence once you have supported reader." 22:40 "Learn from this and put this in your mandate, i want solutions like this from you rather putting your heads against wall over and over again."

This applies to every field, university and country. "Not found", "absent on the page" or "blocked" may be recorded only after steps 1 to 4.

1. **Search what we hold.** All stored course pages, the central pages and the stored site map (`pipeline.site_map_returns`), for the value itself, not only the usual heading.
2. **Open the live page and use it as a student would.** Choose the country, qualification, course or student type; open tabs and panels. For entry requirements choose **Global, India and Nepal**.
3. **See where the page gets the value.** A list box is filled from somewhere: a data address (JSON), a spreadsheet, a PDF or a hidden block. Write that address down. One address usually holds the whole university.
4. **Capture that address with Firecrawl and store it as evidence** (`security.ondemand_page_capture_v3`, the university's own site), once, then read it with a reader that supports its form. If the page has no such address, capture the page with the choice made.
5. **No reader supports the form?** One `ENGINE` line the same hour with the stored evidence, the university, the number of courses and the form (JSON rows, spreadsheet, list box). COORD-S1 gives it an owner and a time in the next run.
6. **The same reason twice means change the method.** A blocker is never recorded a third time in the same words. The lane tries another way, or COORD-S1 takes it.
7. **An address the university's robots file closes is not read,** by any route. Look for another document of theirs that prints the same value.

Worked example: [`coord-s1/2026-12-29/INDIA-NEPAL-BEHIND-THE-LIST-BOX.md`](coord-s1/2026-12-29/INDIA-NEPAL-BEHIND-THE-LIST-BOX.md).

## 1. What the Platform Admin asked for (verbatim, in order)
| Time (AEDT) | Words |
|---|---|
| 7 Dec 18:46 | "When one university has to be updated we don't need to fire the whole system, and we can override to get it going. Any regular function of the controller or validator can be run on demand, as we have access to the container and toolset." |
| 20 Dec 11:15 | "i dont need automatic job just need ondemand to call to admit the data which uniadmit is refusing." |
| 20 Dec 11:20 | "approve(remove the reason requirement), and update design v7.4.3 ondemand and make sure it uses container route." |
| 20 Dec 12:48 | "why again S1 build is doing and resolving uni admissions, according to v7.4.3 this is not engine's job … there should be route in calling the OnDemand, it can be used by chats without opening the browser. make sure configuration and container first is used." |
| 20 Dec 13:19 | "i want data admission for basic fields overwriting existing with new fields." |
| 20 Dec 13:31 | "it can be called by chat, button in ui with no reason requirement." |
| 20 Dec 13:33 | "will it able to bulk write whole uni, multiple or single courses basic fields? make sure its calling mechanism is clear" |
| 20 Dec 14:47 | "you are again doing ondeamdn throwar script and tieing it to engine." |
| 20 Dec 14:56 | Overwriting is the one thing requested from the start. |

## 2. What the v7.4.3 design says (quoted, with location)
| Design text | Where |
|---|---|
| "Admit separately. Hand only changed eligible keys to the established signed reader, field-specific proof and canonical writer. Do not launch discovery, capture or a university planning run for a qualified stored key." | `v7.4/README.md`, One maintenance cycle, step 6 |
| "UniRead performs extraction, source joins and rule evaluation in the existing D82 container." | `v7.4/README.md`, Missing map and execution |
| "Bound work in D82 containers and keep database checks small." | `v7.4/S1-Build.md`, Configuration-first delivery cycle, stage 5 |
| "Demonstrate the automatic and authorised exact-key paths reaching the same field proof, UniAdmit, UniGovern, UniWrite, UniValidate and UniPublish." | `v7.4/S1-Build.md`, stage 6 |
| "The assigned owner may submit through an existing permitted UniAdmit control for one exact row or an exact field manifest … Use the same signed proof, validator and writer for both paths." | `v7.4/FIELD-CONFIGURATION.md`, Workbook and scoped submission |
| "UniAdmit owns execution." "UniAdmit executes. Build handles shared engineering only." | `v7.4/COORD-S1.md` |
| "Any correction to committed data requires its own governed receipt and authority." | `v7.4/README.md`, Resolution and lifecycle, step 4 |
| "Fees … Preserve first-year, annual, semester, whole-course and range semantics. No inferred conversion." | `v7.4/README.md`, Retained gate contract |
| "Intakes and deadlines … Deadlines, orientation, rankings and fee years never establish commencement." | `v7.4/README.md`, Retained gate contract |
| "No new schedules, competing queue, shadow writer or full rescan on each tick." | `v7.4/README.md`, step 8 |

## 3. The on-demand job: what it must do
1. **Purpose.** Admit a university's or a course's basic fields (official link, fees, intakes) **when asked**, without starting the whole system, without a schedule and without anyone resolving data by hand.
2. **Who runs it.** The **S3-UniAdmit** chat, which runs the UniAdmit module (and any authorised operator), and a configuration chat that the Platform Admin has given its own lane key (S3-FIELDCONFIG-2, `ondemand-v1-fieldconfig2`, 21 Dec 2026 12:19). This job is stage 8 (admit) of the on-demand pipeline ([`ONDEMAND-PIPELINE-V743.md`](ONDEMAND-PIPELINE-V743.md)); after a switch-on the lane uses `run`, which re-reads the university on the switched-on versions before admitting. S3-UniAdmit has the built-in browser and the Supabase connector. **Never S1-Build.** S1-Build only builds and fixes the mechanism.
3. **How it is called** (both give the same result; **no reason field anywhere**; **no GitHub**, Platform Admin 20 Dec 15:14: "no github involvement is required … why are we dependant on development platform for operations?"):
   - the **button** in the admin (rank 4+);
   - the **API**, from chats, using their own lane key: either the `ondemand-run` web address, or through the Supabase connector with `select public.ondemand_api_v1('<lane key name>', '<action>', '<body>'::jsonb)` (the same server function the web address uses);
4. **Scope per call:** one course, several chosen courses, one university, several universities, or all.
5. **Overwrite.** A new value proved from the course's **own stored page** replaces the existing value, unless the field is manually locked. This is the Platform Admin's authority for the correction, given on 20 Dec at 13:19 and 14:56. Each replacement writes a receipt that keeps the old value, as the design requires ("its own governed receipt").
6. **Compute.** Reading happens in the **reader container**, on stored pages, with the university's **current configuration** (re-read fresh before admitting). No page fetch, no AI and no spend in this job. No database or edge-function page parsing.
7. **What it keeps** (from the design):
   - the course identity order;
   - fee basis (annual, semester or credit) never converted;
   - deadlines never used as start dates;
   - manual locks;
   - the validator;
   - Website and Zoho checked after writing.
8. **Result per call:** per university and field, the counts filled, replaced, held (with reason) and unchanged, plus the receipts. A call whose writes all fail ends as **failed**.

## 4. Engine and the on-demand tools are kept apart, and both stay
**Platform Admin, 20 Dec 2026 15:03:** "i'm not retiring it i'm keeping this ondemand script".

| Part | Class | Lives in | At the UNTETHER-01 cutover |
|---|---|---|---|
| On-demand server function and API (`ondemand-run`), lane keys, container read | **Engine (v7.4.3 core)** | Pilot | Kept |
| Admit now (overwrite action and button) | **On-demand tool**, permanent, not engine | Pilot | **Kept, not retired** |

- The on-demand tools are kept separate from the engine: no engine change is made to suit a tool.
- They are **not** marked `retiring`, and they are not in the UNTETHER-01 retirement list.
- They are kept working after the cutover, calling the core engine.
- **Operations never depend on GitHub** (Platform Admin, 20 Dec 15:14). The GitHub request workflow is switched off and is not an operations route.

## 5. Rules for every chat working on this job
- **Read this file and `MANDATE-V743.md` before acting.** Do not rely on memory or earlier chat.
- **Configuration for Admit now** follows `RECIPE-ADMIT-NOW-FIELD-CONFIG.md`, starting with the field picture (`FIELD-PICTURE.sql`).
- **Do not add** new items, names, layers, approvals or questions for anything this file already answers.
- **S1-Build** builds and fixes the mechanism only. **S2-Build** builds the on-demand tools and screens it is asked for. **S3-UniAdmit** runs the job. **COORD-S1** checks results and fixes the one thing that breaks.
- **Before saying something works, check it live.** Before saying something is missing, look for what already exists.
- **Admit now first (Platform Admin, 21 Dec 2026 16:56: "Ondemand uniadmit was built for this purpose only … acting like admitting data through normal route which requires engine development").** For the basic fields (official link, fees, intakes), a gap is closed by **configuration, then Admit now**, never by waiting for engine work:
  1. no reader for the field at that university → build and switch on its configuration (the chat's own work, gated), then run Admit now for the whole university the same hour;
  2. the stored page is the wrong copy or view → capture or bind the right copy, then Admit now;
  3. only when **Admit now itself** cannot write a value it has read (a missing Admit now capability) is it a P0 item for S1-Build, ahead of all other build work.
  A university is not handed on while configuration or Admit now can still gain for its basic fields.
EOF