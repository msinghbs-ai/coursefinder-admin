# On-demand admission mandate (v7.4.3)

Written 20 Dec 2026, about 15:05 AEDT, at the Platform Admin's request (14:58): a mandate for the on-demand job, aligned with the v7.4.3 design and not dependent on any chat's memory.

**Sources.** This file is built **only** from:
- the design documents named in section 2;
- the Platform Admin's own words in section 1.

It does not rely on any chat's memory. Where they differ, the Platform Admin's later words win, and the general mandate (`MANDATE-V743.md`) still applies.

The design is v7.4.3 (`globaled-pim/v7.4/`).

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