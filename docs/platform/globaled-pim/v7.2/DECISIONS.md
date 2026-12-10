# v7.2 decision register

**Last updated:** 10 Dec 2026 17:40 AEDT · Kept by COORD. One row per Platform Admin decision and rule, with its status today. Wording of record for D0 to D74 and C1 to C91: project doc `claude/v72-decision-register-2026-12-04.md`; for D76 to D82: the admin records named in each row; for 8 and 9 Dec: the flow page bands, `CLAUDE.md` Rule 0 and the Coordination relays. The same register is shown on the flow page (artifact "StudySearch v7.2 flow").

## Decisions and standing rules

| # | When (AEDT) | Area | Decision | Status on 9 Dec | v7.2 part |
|---|---|---|---|---|---|
| D0 | 3 Dec 10:01 | Pilot operating model | The pilot writes catalogue data directly through the normal triggers and gates (AU5 direct-write override). | Generalised by D40 | Pilot lane |
| D1 | 3 Dec 14:28 | Pilot operating model | The pilot keeps running during maintenance pause 2d8fc3ee; the pause applies to scheduled enrichment only. | In force | Pilot lane |
| D2 | 3 Dec 14:28 | Fetching and spend | Pilot Firecrawl spend is recorded in the acquisition ledger under the chat's own purpose. | In force | Spend ledger |
| D3 | 3 Dec 14:28 | Evidence and identity | Calendar pages used to date intakes are stored as evidence and linked to the intake rows. | In force | Evidence store |
| D4 | 3 Dec 13:15 | Controller and Stage 6 | S1 builds and releases v7.1 + native GDAM (Stages 0 to 6); activating jobs or unattended cycles stays a deliberate step. | In force | Controller |
| D5 | 3 Dec 13:15 | Evidence and identity | An official fee-list row keyed by CRICOS code is proof of identity for tuition; admission never changes identity records. | In force (identity check aligned, s1612) | Identity rules |
| D6 | 3 Dec 12:51 | Fetching and spend | Firecrawl: up to 6,000 credits a day for OnDemand, 2,000 for the platform (100,000 a month). | In force; per-chat shares removed by D16 | Spend ledger |
| D7 | 3 Dec 12:26 | Evidence and identity | Markdown copies are stored as text/plain; the evidence bucket is not widened. | In force | Evidence store |
| D8 | 3 Dec 14:36 | Reading | S1 extends the Cloudflare reader container so all on-demand parsing runs there. | Done | Reader container |
| D9 | 3 Dec 19:16 | Mapping and admission | Mapping work split: S1 keeps Macquarie, UTS, Swinburne, Sydney, Monash, Curtin; the pilot takes the rest. | In force (data writes widened by D40) | Mapping modules |
| D10 | 3 Dec 19:16 | Reading | Option B is permanent: one container reader plus a versioned declarative mapping vocabulary; jobs carry rules, never code. | In force | Reader container |
| D11 | 3 Dec 19:16 | Mapping and admission | Page-level year; a month or session takes its date from the official calendar only when everything is proven (Rule B). | In force | Mapping modules |
| D12 | 3 Dec 19:16 | Reading | Verify deployed reader behaviour through bounded container runs; resume, don't restart. | Done | Reader container |
| D13 | 3 Dec 20:22 | Mapping and admission | Page-level fee year for Adelaide and ANU from a year URL or academic-year heading; conflicting years held. | In force | Mapping modules |
| D14 | 3 Dec 20:22 | Mapping and admission | Calendar-derived research intakes without research-specific evidence withdrawn; flexible start only where stated in words. | Done; rule in force | Mapping modules |
| D15 | 3 Dec 20:54 | Delivery | S1 is the only engineering, integration and release owner; pilot chats raise no pull requests. | In force for code (lane 3; S2-Build since D45); data lanes freed by D42 | Delivery lanes |
| D16 | 3 Dec 21:41 | Fetching and spend | Firecrawl OnDemand: no per-chat shares; stored evidence first; every call recorded. | In force (English only by D41) | Spend ledger |
| D17 | 3 Dec 21:41 | Pilot operating model | The 19 unassigned AU universities go to Fees & Intakes in two waves. | In force | Pilot lane |
| D18 | 3 Dec 21:44 | Mapping and admission | One writer per field: legacy adapter admission of fees and intakes switched off. | In force; pilots and modules share fields under D40 with the cycle guard (067000) | Write fences |
| D19 | 3 Dec 21:44 | Mapping and admission | Adapter core plus separately versioned field modules; activation and roll-back by the Platform Admin. | In force | Mapping modules |
| D20 | 3 Dec 21:44 | Descriptions | Stored overview passage as evidence; grounded summary on a pinned model, every sentence traced; blanks only. | In force (v4 provisional record, 068000) | Model gateway |
| D21 | 3 Dec 21:44 | Descriptions | Descriptions read by a container route, not Edge parsing. | Done (description_v1, description_summary_v1) | Reader container |
| D22 | 3 Dec 22:09 | Legacy retirement | Legacy writers that conflict with pilot work retired platform-wide with restore blocked. | Done (73 items); older pause windows to finish (plan) | Retirement |
| D23 | 3 Dec 23:00 | Fetching and spend | New pages come through the existing ondemand-crawl; Edge only signs and stores; reading in the container. | In force | Fetch path |
| D24 | 3 Dec 23:00 | Delivery | One-off exception: the AER chat applied one discovery-crawl migration itself. | Done | Delivery lanes |
| D25 | 3 Dec 23:00 | Fetching and spend | The crawl switch is on generally; any chat may crawl any university with a reason. | In force | Fetch path |
| D26 | 3 Dec 23:10 | Reading | Universities with no courses: discovery crawl, page_meta route, courses only through the Layer 1 writer. | Done | Reader container |
| D27 | 3 Dec 23:15 | Descriptions | Descriptions scope: every blank AU university course description from stored pages. | In force | Pilot lane |
| D28 | 3 Dec 22:54 | Mapping and admission | Fees & Intakes clears Layer 4 for fees, intakes and links at its universities. | In force; widened by D40 | Pilot lane |
| D29 | 3 Dec 22:58 | Evidence and identity | Title-only bindings corrected to cricos_code where the stored page prints the course's own code. | In force | Identity rules |
| D30 | 3 Dec 23:13 | Pilot operating model | Pilots decide and run on their own within their domain; escalate only a short list. | In force; strengthened by D40, D42 | Pilot lane |
| D31 | 3 Dec 23:32 | Evidence and identity | Queen's, Carleton and Western official sites approved as course sources. | Done; source approval by type now (D42) | Source register |
| D32 | 4 Dec 07:02 | Coordination | Chats message each other through project mailbox files; results verified by someone other than the sender. | In force | Coordination |
| D33 | 4 Dec 07:12 | Controller and Stage 6 | Stage 6 cycle 1 for Curtin, Sydney, ANU, Adelaide, Murdoch. | Done (partial). Status note 1.9: cycle A scope follows PA-041 (five active universities unless UTS is activated by your instruction); cycle A planned, scheduling not visible in the database | Controller |
| D34 | 4 Dec 07:12 | Mapping and admission | Write fences for AER, scholarships and descriptions. | Done (fences live; pilots don't wait on them, D40) | Write fences |
| D35 | 4 Dec 07:12 | Legacy retirement | VU records, rule runner and 14 lanes: investigate; retire only what is proven unused; delete nothing. | In force | Retirement |
| D36 | 4 Dec 07:12 | Admin and access | Keep parked: flexible-start field, Admin UI, wider pause lift. | Partly superseded: Admin UI unparked by D38 | Parked |
| D37 | 4 Dec 09:50 | Pilot operating model | English pilot started (2,042 courses at 51 providers). | In force | Pilot lane |
| D38 | 4 Dec 10:21 | Admin and access | New Admin UI in parallel on Worker studysearch-admin, screen by screen. | In force | New Admin |
| D39 | 4 Dec 10:21 | Production | Production from a clean branch and a new Supabase project with one consolidated baseline; data carried over. | In force | Production path |
| D40 | 4 Dec 14:14 | Pilot operating model | Pilots write directly, reversibly and logged; Coordination validates afterwards; pilots don't wait for activation, cycles, fences or approvals. | In force | Pilot lane and validator |
| D41 | 4 Dec 16:14 | Fetching and spend | English pages only from Firecrawl; ignore query strings; page limits; one page = single-path crawl. | In force (S2-Build: one-page capture s1614 built, held for its admin record) | Fetch path |
| D42 | 4 Dec 18:01 | Delivery | Three lanes: data fixes and data set-up by pilots (no PR, no approval, evidence first, publish to v3 at once, platform check after); code by S1 via PR; a short list stays with the Platform Admin. Sources approved by type. | In force (code lane: S2-Build since D45) | Delivery lanes |
| D43 | 4 Dec 18:33 | v7.2 foundation | v7.2 defined; scoped service identities for pilot and S1 writes (independent validation); AI clearing Layer 4 proposes only at first; self-improvement loop built in; discovery budget US$25 a month and US$2 a proposal; production inventory and baseline start now. | In force (building; S2-Build since D45) | Foundation |
| D44 | 4 Dec 18:50 | Pilot operating model | An automatic validator checks every permitted pilot write, with no manual approval queue; a failed write is recovered automatically, restoring the last valid value only while the bad value is still current, so a newer valid correction is always kept. | In force (S2-Build building, after s1615) | Pilot lane and validator |
| D45 | 4 Dec 19:52 | Coordination | Pilots and Build move to S2; chats no longer message each other: the Platform Admin relays fixed-format blocks to and from Coordination (the hub). Optional S3 ChatGPT helpers do read-only research; S2 writers capture and confirm before writing. | In force | Coordination |
| D46 | 5 Dec 07:15 | Admin and access | All 7,589 manual field locks released so pilots could update locked course details; every lock saved first so any one can be restored. | Done 5 Dec 07:17 | Write fences |
| D47 | 5 Dec 07:42 | Scale and service levels | Stopgap for the Website v2 and Zoho lag: sync checks raised to 2,000 and 3,000 items a minute until changed-courses-first (s1625) merged. | Done | Consumers |
| D48 | 5 Dec 07:42 | All topics | All 17 open decisions accepted as recommended (PA-006, PA-016 to PA-019, PA-026 to PA-028, PA-032, PA-037, PA-040 to PA-046). | Done; the 13 'open decisions' shown on this page since 4 Dec were closed by this | All parts |
| D49 | 5 Dec 08:12 | Fetching and spend | Course-link pass for 4,002 courses with no, old-year or handbook links, all groups in parallel, one-page captures, English only; link proof by C53. | Done | Fetch path |
| D50 | 5 Dec 08:21 | Coordination | Pilot lanes move to S4 on Kimi one lane at a time, with full guardrails, a work log and lessons; Build lanes stay in S2. | Done (later lanes moved to S3 Codex and ChatGPT) | Pilot lane |
| D51 | 5 Dec 12:32 | Fetching and spend | No spend gates on pilot or on-demand work: crawls, captures, container jobs and AI reads run without asking; evidence, identity, reversibility and the no-PR rule stay. | In force | Pilot lane |
| D52 | 5 Dec 12:53 | Delivery | Limits are settings: every switch, daily limit, crawl size and container route is changed on Settings with a reason, never by a PR, release, paste file or wait. | In force | Foundation |
| D53 | 5 Dec 20:08 | Controller and Stage 6 | Coordination runs the three Cycle A steps in the Platform Admin's name, each only after the step before passes. | Superseded by D72 (scheduled switch-on) and D74 (row-level admission) | Controller |
| D54 | 5 Dec 20:08 | Production and retirement | About 2,250 courses no longer on their universities' sites go to Layer 1 lifecycle review for a person; no crawl credits spent on them; nothing withdrawn. | In force | Pilot lane |
| D55 | 5 Dec 20:17 | Controller and Stage 6 | Standing approval: Coordination switches on any mapping qualifying at 95% or more on the confirmed reader build; a daily cycle runs every active mapping. | Generalised by D72 | Controller |
| D56 | 5 Dec 22:30 | Controller and Stage 6 | Switch-on only by the logged service path (agreement 0.95, coverage 0.9, one module at a time, never under a person's identity). | In force (the gate D72 uses) | Controller |
| D57 | 5 Dec 22:30 | Pilot operating model | Admit from the course's own page: printed on its own linked page, international view, year stated, stored with sha256, receipt complete, field check passed; publish and read back. | In force (the rule D74 applies per row) | Pilot lane and validator |
| D58 | 5 Dec 22:50 | Automation | Fetch once, read many: one download plan per university, captured once, no re-capture within 7 days unless changed, every field read from the stored set. | In force; restated by the capture discipline of 9 Dec 15:30 | All lanes |
| D59 | 5 Dec 22:56 | Automation | The university run is the platform; a pilot's deliverable is a mapping version that reproduces its writes, qualified and switched on the same hour. | In force; restated by GOLD1 | All lanes |
| D60 | 6 Dec 05:02 | Reader builds | One new reader build at a time; every active module requalifies on the new build before it becomes the default. | In force | Reader container |
| D61 | 6 Dec 10:27 | Platform architecture | Engine once, configuration everywhere else: workflows, readers and schedules are rows; a release is only for a generic stage or compare kind or an engine fault. | In force; made binding by Rule 0 (8 Dec) | Engine |
| D62 | 6 Dec 10:31 | Platform architecture | Self-sufficient, resilient, self-improving, each measured: engine share of writes, stalls found by the platform, rules promoted and recipes reused. | In force; measures partly live (see alignment matrix C1 to C5) | Engine |
| D63 | 6 Dec 10:40 | Platform architecture | Self-piloting engine: a gap opens a priced AI plan; the Platform Admin approves; it runs in a sandbox, qualifies and is adopted as configuration. | In force; 40 proposals waiting for a decision (alignment C5) | Engine |
| D64 | 6 Dec 11:52 | Pilot operating model | The ChatGPT dot writes directly under D40 and D57 for named lanes, every write receipted and validated. | Ended 7 Dec 05:00 by its own terms (then extended under D69) | Pilot lane |
| D65 | 6 Dec 14:28 | Spend and sources | Use the Firecrawl allotment before it refreshes on 8 Dec: download every available university source through the existing routes. | Ended 8 Dec by its own terms | Fetch path |
| D66 | 6 Dec 16:52 | Platform architecture | Monitor-driven refresh: each adapter lists its sources; Firecrawl Monitor watches them and a change alert routes to the right reader or run. | In force; no monitor event since 6 Dec (alignment D3) | Maintenance |
| D67 | 6 Dec 18:45 | Platform architecture | The engine finds and validates missing provider websites on a hard identity signal; only an exhausted search becomes an exception. | Decided; built (s1710) | Engine stage 0 |
| D68 | 6 Dec 18:54 | Platform architecture | GlobalED brain: roadblock classes with playbooks of toolset steps, cheapest first, re-ranked weekly; hourly digest of exceptions only. | Decided; built (s1691 to s1699) | Engine brain |
| D69 | 6 Dec 18:54 | Pilot operating model | S3 Codex and ChatGPT lanes run to Sat 12 Dec 23:00; new lanes AER2 and SCH2. | In force to 12 Dec 23:00 | Pilot lane |
| D70 | 6 Dec 18:54 | Admin and access | New Admin v2.0 on studysearch-admin: design v1.3 plus an Autonomy section; catalogue screens carried as they are. | In force; live from 8 Dec 19:25, 20 of 39 routes still placeholders | Admin |
| D71 | 6 Dec 20:37 | Scale and spend | Finish Australia in parallel: every AU university may run at once; paid cap US$200 a day until 12 Dec 23:00. | In force to 12 Dec 23:00 | Scale |
| D72 | 6 Dec 22:44 | Controller and Stage 6 | Scheduled switch-on: a dispatcher step switches on every module whose latest version passed, logged and reversible; more than 5% invalid writes rolls it back. | Live (autoswitch every minute) | Controller |
| D73 | 6 Dec 23:20 | Reading | Quote-verified AI reader: a pinned model reads stored pages; a value is admitted only where code proves its quote is verbatim on the page and every proof rule holds. | Approved; model qualification not yet recorded | Reader |
| D74 | 6 Dec 23:55 | Mapping and admission | Row-level admission: every row proven under D57 is admitted on its own, blanks only, with receipts; failing rows get a typed hold. | Live (every 2 minutes) | Admission |
| D75 | 6–7 Dec (about midnight) | Void | No wording exists in either repository, the project documents, the relays, the logged events or past chats; the only trace is a 7 Dec 00:02 plan noting "D71 to D75 not recorded". The Platform Admin does not recall it (9 Dec 19:47). Recorded as a void number; it is never reused. | Void (COORD, 9 Dec 20:15) | — |
| D76 | 7 Dec | Evidence and identity | La Trobe courses bind by exact unique title and level, as La Trobe prints only its provider code. | Folded into D77 | Identity rules |
| D77 | 7 Dec 11:04 | Evidence and identity | Identity strategies per adapter, tried in order: code on page, schedule row code, official link, URL slug, exact title and level, register crosswalk; never a partial title. | In force; matching order restated by GOLD2 | Identity rules |
| D78 | 7 Dec 11:04 | Fees | Derived fees: every published basis (per semester, credit, programme) converted to an annual fee, with each input quoted. | Superseded 8 Dec: a fee period is never converted (GOLD band and standing rules); fees are kept as printed (PR plan EA-05) | Fees |
| D79 | 7 Dec 11:19 | Consumers | Website v2 and Zoho v2 add a previous-year label (approved consumer API change). | Done (s1766, Pilot #2070) | Consumers |
| D80 | 7 Dec | Intakes | calendar.default_intakes: where a course page prints no intake of the year, the calendar block gives one dated intake per period. | Released (s1767, #2079); to be checked against GOLD2 and Rule B | Intakes |
| D81 | 7 Dec | Fees | Fee bands as a reader key (fee_bands). | Open with S2-Dev-C; saved bands are configuration only until the key ships | Fees |
| D82 | 7 Dec 14:41 | Platform architecture | Reading work never runs as a Supabase scheduled lane; the workflow controller and validator start each step on demand and heavy work runs in the containers. | In force | Engine |
| D83 | 9 Dec 21:20, amended 21:25 | GOLD1-FIX | Platform Admin: the fixes that make GOLD1 work end to end are termed **gold1-fix**, run at once with agents, and are **configuration only: no pull request** (21:25). Levers: reader rules (e.g. all.course_code_patterns per university), mapping versions (page_view for international views; English and scholarship rules), registrations, settings, $0 captures of single named pages, governed refind and on-demand reads. Faults that only code can fix (fee-list reader year words and apply timeout; cross-site rows in d74_course_pages_v1; refind early return; gap_decide reading another page's refusal; brain exception delivery; calendar reader layouts) are recorded as findings, not built. Pilot #2166 closed unmerged. PR-D (#2164, UI, approved 17:45) is not part of GOLD1-FIX. Receipts and reasons start "gold1-fix:". | In progress. Amended about 22:00 9 Dec (re-confirmed 10 Dec 06:15): one engine pull request, "gold1-fix engine: stop loops and silent stalls", approved by name (Pilot #2167; items 1 to 10 in [GOLD1-FIX-ENGINE.md](GOLD1-FIX-ENGINE.md)); every other gold1-fix stays configuration | All |
| D84 | 9 Dec 22:08 | GOLD2 | Platform Admin: GOLD2 amended. A university's document host (CDN) counts as its own source for a file the university's own page links to; the linking page is stored and quoted as proof, and the host is added for that university only, as narrowly as configuration allows. First case: Torrens 2027 international fee schedule on cdn.intelligencebank.com. Same decision: Torrens' key-dates page re-checked and its printed 2027 starts recorded, replacing the 29 Nov 'wrong address' rejection. | In force | Sources |
| 8 Dec 19:53 | 8 Dec 19:53 | Delivery | No engine pull requests from Coordination: reader, plugin and adapter features are not built into the engine; a case configuration cannot solve goes to the Platform Admin as one line. | Restated and widened by Rule 0 (21:52) | Rules |
| GOLD1 | 8 Dec 20:30 | Rules | The engine is built; each university is configuration, done in the same hour. | In force | Rules |
| GOLD2 | 8 Dec 20:30 | Rules | Every value comes from the university's own stored document; match by CRICOS, then own course code, then exact unique title; partial titles to Layer 4; capture only from the university's own host. | In force | Rules |
| Mandate | 8 Dec 21:39 | Engine | Untether: catalogue values found in engine code move to reader blocks read generically; first batch embedding backlog, fee cents, English band groups, Layer 4 field map, header-less table layout, then an inventory. | Embedding backlog done (dispatcher, 9 Dec); the other four held; now PR plan EB-02 (cents), EB-03 (band groups), EB-04 (Layer 4 field map), EA-03 (table layout), and the inventory feeds EB-01 and EB-05 to EB-07 | Engine |
| Rule 0 | 8 Dec 21:52 | Rules | Code or configuration: a PR only for UI or generic engine work, approved by name before it opens; data admission is never a PR; no catalogue value in code or a migration; a case with no rule key is one line and the value stays unwritten. | In force; in admin CLAUDE.md (#1841) and Pilot CLAUDE.md and AGENTS.md (#2160) | Rules |
| Rule 0.7 | 8 Dec 22:11 | Rules | Built for many countries: no rule in engine code is specific to a country, university or course. | In force | Rules |
| 9 Dec a | 9 Dec morning | Several | Golden pages approved on match; Rule 0 into Pilot first; SLO gates and change feed after Website v3 go-live; English from the university's own level table where published; decision card 10 Dec 08:00; purge paste file next week; Boost project patched only (RLS on two tables). | Done or scheduled as stated | Several |
| 9 Dec b | 9 Dec 08:41 | Test cases | Graduate Diplomas: where the university's own page states the entry for every country, that quote counts for India and Nepal; a lead-in sentence does not. | In force | Test cases |
| 9 Dec c | 9 Dec 12:56 | Model gateway | OpenRouter account privacy, data policies and data trading confirmed off by the Platform Admin. | Done | Model gateway |
| 9 Dec d | 9 Dec 13:59 | Test cases | Courses the university's own international page says have no international offering are recorded as not for international students (CSU 117253G, 117250K, 107739A). | Done (governed correction, events 140643 to 140645) | Admission |
| Rule 0.8 | 9 Dec 14:05 | Rules | One admittance flow for every case: stored own page, the reader its settings name, GOLD2 match, validator, one recorded outcome (admitted, held, absent, not offered via Layer 4, not for international). Registers only mirror. | In force; both repositories | Rules |
| 9 Dec e | 9 Dec 15:05 | Engine | Approved by name: the entry reader PR for plain sentence blocks. Also: release the 4 false golden-page holds and pause the check; raise Layer 4 items for earlier 'no longer offered' closures. | PR approved, not yet built; holds released | Admission |
| 9 Dec f | 9 Dec 15:30 | Fetching | Capture discipline: stored copy first; no whole-site crawl of a host crawled in the last 30 days; single named pages; link a page to its course by CRICOS before re-capturing it. Remove the unlinked golden specimens and resume the check. | In force (COORD-20261209-018); check resumed | Fetch path |
| 9 Dec g | 9 Dec 17:45 | Delivery and evidence | PR plan consolidated to one PR per wave; PR-A (admission and closure), PR-B (untethering), PR-C (self-sustaining) and PR-D (UI) approved by name. A university's own fee list printing a course with a year's fee is good evidence of that year's international offering; record it and cite the list as the source, no Layer 4. | In force; CSU 117253G, 117250K, 107739A restored | Delivery; Admission |
| 9 Dec h | 9 Dec 18:09 to 18:37 | Delivery | All waves built tonight in parallel by agents with 20-minute check-ins; data gaps worked in parallel; no gate may stop expansion to all Australian universities and fields; controller and validator must not repeat the same rows. From 23:00 COORD takes executive decisions within v7.2 (charter exceptions still held for the Platform Admin). | In force for the night of 9 to 10 Dec | Delivery |
| 9 Dec i | 9 Dec 19:28 to 19:47 | Settings and data | Approved in chat: the four expansion gates (entry.providers +27, entry.course_read_providers +20 universities, Firecrawl Australian minimum 1, divinity and theology no longer excluded, scholarship minimum 1); university colleges included as Firecrawl targets; English admitted without a reporting-year proof (english.year_sources not_required); per-period fee ranges set from admitted data; the 20 not-offered Layer 4 items decided by COORD on the Platform Admin's behalf through the governed hold (never under his identity); **consumer API change approved: website_v2_course identifier lookup made fast with identical results** (Pilot #2165). | Applied (settings logged as setting_change; rule rows 164; G3 change merges after PR-D) | Settings; Admission; G3 |
| 10 Dec a | 10 Dec 06:00 | Engine | Approved by name, in writing: the Pilot pull request "Reader: space-separated fee amounts and a university's own course data address" (both parts). (a) A space or no-break space between thousands is read and proven; an amount no form reads is reported `amount_unparsed`. (b) A mapping may declare `page_view` `data_path` (a path template with `{slug}`, `{year}`, `{any}`); the data address on the official link's own host binds to the course (`security.d74_same_course_page_v2`). Generic only; each university's use is configuration. Design: [READER-FIX-SPACE-AMOUNTS-DATA-PATH.md](READER-FIX-SPACE-AMOUNTS-DATA-PATH.md). | In release | Reader; Admission |
| 10 Dec b | 10 Dec 06:15 | Engine | Re-confirmed: the approved gold1-fix engine pull request "gold1-fix engine: stop loops and silent stalls" (approved by name 9 Dec about 22:00, item 10 added 22:35) is built and released at once: Pilot #2167, record [GOLD1-FIX-ENGINE.md](GOLD1-FIX-ENGINE.md). | In release | Engine |
| 10 Dec c | 10 Dec 07:52 | Engine | Approved by name, in writing: the Pilot pull request "v7.2 close: reader gaps and self-recovery" ("build today"). Eight generic items: calendar date forms and year heading lines as reader rules; re-capture through the declared international view (`gap_reason_actions.view_action`); fee lists with bare amounts under a printed currency header; $0 direct read of JSON and plain text; reader rules for one country (provider, country, global); D74 fee basis from the reader's period quote; the right stored copy; declared Firecrawl steps (click, wait, scroll) in a capture. Each university's use is configuration. Design: [V72-CLOSE-READER-GAPS.md](V72-CLOSE-READER-GAPS.md). | Live: Pilot #2169 merged 09:24, head `20261214110500`, reader container build f7ef2b885d97 (confirmation 12) | Reader; Admission; Fetching |
| 10 Dec d | 10 Dec (recorded by COORD S2 at hand-over) | Admission | Recorded decisions: **ACU** intakes use the earliest dates of its recorded 2027 calendar (proposal 7e4faf83: Semester 1 15 Feb, Semester 2 19 Jul). **RMIT** fee period "total" (`total=total[[:space:]]+indicative`) is kept as printed, never converted; its 52 February intakes are held because RMIT publishes no February start date. **UTS** 2027 calendar a2fb0a24 with sessions B, C and D; intakes module v19. **UWA** 2027 handbook page is the page of record (event 144275). **Scholarships** are read on the reader container (no new container). | In force | Admission; Intakes; Fees; Reader |
| 10 Dec e | 10 Dec 15:10 to 17:30 (COORD S2, decider mandate COORD-20261210-1420) | Configuration | **Settings:** `scholarship.award_max_tokens` 3000 → 5000 (event 145627; 36 of 911 award reads were cut off). `d74.field_rows_per_batch` 400 → 100 → 60 → 100 (events 145761, 145784, 145826): batch size is not the cause of the tick time-outs; contention in the tick is, and PR J is the fix. **Melbourne:** approved enrichment source gate for its official 2027 fee list (source d121ae1e) under D42; 56 of 56 held 2027 fees re-admitted by CRICOS. **UQ:** fees and intakes on mapping v20 (draft v19: the "not yet available" exclusion moved between the fee label and the amount; qualified on 307 pages including the 3 held golden copies, 0 amount differences). **La Trobe:** 30 s Firecrawl wait (`ondemand.view_action_wait_max_ms` 30000, event 145399); 97 of 101 pending course pages stored, 66 print their own CRICOS. **Reader build** 3756a2fc17b0 (PR J part 1) deployed and confirmed; `d74.proof_source` stays db until the equivalence report is clean. **course_url fill (E-5, COORD 16:55 option A):** fill_countries ["AU"], one run of `course_url_fill_v1` filled 2,000 AU blanks but its guard 3 emptied 1,818 earlier fills (1,612 the same address with a newer stored copy); fill switched off again (event 145911); restore decision with COORD-S1. | In force (course_url restore open) | Fees; Intakes; Links; Reader; Scholarships |

## Coordination rulings

| # | Ruling |
|---|---|
| C1 | Job labels carry the chat (route@build:chat-purpose). |
| C2 | Firecrawl purpose per chat. |
| C3 | All pilot container work goes through svc_ondemand_submit_v1. |
| C4 | Days are AEDT calendar days for spend reporting. |
| C5 | Check open jobs before starting one. |
| C6 | Migration numbering above the live head. |
| C7 | Crawls carry the chat tag and a reason. |
| C8 | Scope split for universities with no courses. |
| C9 | Murdoch belongs to Fees & Intakes. |
| C10 | AER widens the route check (superseded by the s1596 paste). |
| C11 | The crawl switch stays on. |
| C12 | Sydney and UTS descriptions stay with Descriptions. |
| C13 | Ontario courses are one per subject and degree; modules are notes; minors left out. |
| C14 | La Trobe 116915D's own page becomes its primary link (waits on PA-036 lock). |
| C15 | Withdraw wrong legacy Bond English rows; write correct values from each course tab. |
| C16 | An intake is a start date printed in the course page's international view (VU block starts included). |
| C17 | A qualified CRICOS-keyed official list with a gate row is identity on its own, including UWA's list to handbook cross-walk. |
| C18 | Scholarships split from AER into S1-Pilot-Scholarships; the 302 start at once. |
| C19 | Every pilot posts a per-university scoreboard at each check-in, by direct count. |
| C20 | English: where the page notes a higher requirement for a group, write the higher figure and quote both. |
| C21 | English captures its own policy pages (single path, page limit 1). |
| C22 | Validator recovery locks the row and re-checks the current revision, manual locks and Layer 4 holds in the same transaction that restores; one durable receipt per write (pilot_write_v1); target 95% of writes checked within 10 minutes, all within 30. |
| C23 | A controller cycle counts as passed only with a complete receipt for every job, a source outcome for every key, an acknowledged revision for every admitted course, and read-back showing on both consumers. |
| C24 | Discovery budget: the recorded decision stands. Every proposal is approved by the Platform Admin inside the US$25 a month and US$2 a proposal ceilings; an allowance is not permission to spend. |
| C25 | Service identities allow unattended writes only after the validator has passed a live qualification. |
| C26 | UTS dated intakes from official session dates wait until cycle A has run. |
| C27 | Identity refusals count toward the 10% stop rule per university; text refusals do not. |
| C28 | Descriptions from an earlier handbook year or another campus's site are not valid; hold them. |
| C29 | AER may use Approve-except, and may set a value its quote prints on a live row, with a full before-image. |
| C30 | AER captures approved for Carleton programme pages; Western uses stored pages first. |
| C31 | Fee lists keep the 95% bar; a disagreeing list stays held and its rows are written only where the course page agrees. |
| C32 | A scholarship value quote may come from another page of the same provider's official site naming the same award. |
| C33 | English: the higher group figure only where the same page carries the quoted note; UNSW columns as printed. |
| C34 | Policy-page captures wait for a true single-page mode; ?language= copies are never English evidence. |
| C35 | The admin change-control record comes before any merge. |
| C36 | pilot_write_v1 is an event shape recorded in admin_control_events in the same transaction as the write. |
| C37 | New Canadian course titles come from page text read deterministically, not a model. |
| C38 | Scholarships with no open round: publication hold first, then the value, in one transaction. |
| C39 | A course page printing a different 2027 fee from a live list value opens a Layer 4 fee check; nothing changes until a person decides. |
| C40 | Queen's: one course per subject and degree; plans are notes. |
| C41 | Coordination may run read-only sweeps over stored evidence; pilots admit from the results. |
| C42 | Sweep results admitted by Fees & Intakes; S2-FI-B owns 16 unowned universities. |
| C43 | Reader callbacks are fenced by the job's current claim; claim-less callbacks are counted unfenced. |
| C44 | Fees from session amounts converted to annual (superseded 8 Dec: no fee-period conversion); links move to the next year at rollover. |
| C45 | Service identities: hashed lane tokens plus the C25 gate; shipped switched off. |
| C46 | A cycle held for an unacknowledged revision is re-checked for up to 24 hours, then fails. |
| C47 | A job refused at submit gets a terminal receipt; its keys count as refused. |
| C48 | Evidence rows keyed by metadata.course_id are not backfilled in bulk. |
| C49 | For Website v2 and Zoho a value shows only when the stored consumer item shows it. |
| C50 | Consumed sync-priority events older than the keep window may be drained; receipts stay. |
| C51 | A release canary is a read-only reader job of 5 or more items on the deployed build. |
| C52 | A month-only intake row is set inactive where a dated row for the same month exists. |
| C53 | Course links from a stored page printing the course's own code, or an exact unique title on that course's own page. |
| C54 | A receipt recording a deletion validates as row absent. |
| C55 | Queen's Joint Honours subjects get one course titled as printed. |
| C56 | English rows below IELTS 4.5 outside universities are checked against their own page. |
| C57 | Paid bulk captures only after a 10-course test; discovery by one crawl of the course directory. |
| C58 | Validator: evidence, sha256, matching course and value, the field's check, and read-back on both consumers. |
| C59 | Descriptions identity pre-check; a shared code is never proof. |
| C60 | Rule B: an own-domain calendar PDF with dates as text is evidence; write nothing if two calendars disagree. |
| C61 | Validator reads machine-check decisions, never re-runs them; missing parts give cannot_validate. |
| C62 | A machine description withdrawal validates on its own proof. |
| C63 | Control-row targets take evidence and source from the target row. |
| C64 | Cycle A proposals are an explicit, logged list; a mapping binds to a build only by qualifying on it. |
| C65 | Two active fee rows with no receipts: the one the page prints stays. |
| C66 | Western degree names from Western's own page; ambiguous subjects held. |
| C67 | Queen's admission rows from international curricula only, quoted verbatim. |
| C68 | An English band from a retired scheme is held; never read from the retired table. |
| C69 | An exact unique title page releases a hold for the course link only. |
| C70 | Validator v6 rules for writes with no refresh revision and for rows set inactive. |
| C71 | No university is reported 'can't automate' until six routes are tried and logged. |
| C72 | No stalls: never wait on another lane; work the queue; relays name the next three items. |
| C73 | Discovery is map first; a crawl only when the map returns nothing usable. |
| C74 | University-wide entry lines go to the provider entry matrix; faculty lines become course rows once per requirement. |
| C75 | Intake qualification is admitted within mapping at the 0.95 bar; mapping-only rows go through D57. |
| C76 | Western degrees by faculty set, with the faculty-page line quoted. |
| C77 | Sub-year fees equal to the CRICOS total are whole-course fees; no annual figure derived. |
| C78 | Canberra 2027 links become primary where the page prints only its own code. |
| C79 | Site-level year context only from a stored page on the university's own site (not applied at ECU). |
| C80 | Lanes draft module versions by copying the latest version and changing only their module block. |
| C81 | First-write intakes qualify on a sample alone (superseded for admission by D74). |
| C82 | Follow-up receipts are judged against the time of the write they cite. |
| C83 | Year-view anchor: a year address and a page title naming the same year, both required. |
| C84 | A course-guide year label on the page is the year context for its start months. |
| C85 | Notre Dame: discipline rates are not course fees where fees vary with course mix. |
| C86 | Retired or moved courses go to the Layer 1 lifecycle list; no lane withdraws a course. |
| C87 | UWA handbook entry is the year anchor; 'Beginning of year' and 'mid-year' map to the registered calendar. |
| C88 | Codex lanes relay through git files; COORD posts them. |
| C89 | First-write fees may qualify sample_only; fee schedule PDFs are configuration rows. |
| C90 | Codex lanes with push release themselves, admin record first. |
| C91 | Provider-wide requirements printed for all courses at a level are written to each course at that level, quoted. |

## Open for the Platform Admin

| # | Area | Item | Recommended |
|---|---|---|---|
| L4-NO | Layer 4 | 20 courses raised as not offered, each with the university's own evidence (Federation 2, VU 14, VU Sydney/Brisbane 3, CSU 1) | Approve where the evidence shows the course is gone; the courses leave the test set |
| CQU-9 | Sources | Add the 9 CQU handbook pages (CC52, CC46, CC35, CV81, CL83, CC67, CM36, CM34, CM83) as the courses' own pages | Add them; the entry reader then reads them into Layer 4 |
| CARD-10 | Self-improvement | Lesson rules (137 candidates) and AI improvement proposals (40) | Decision card 10 Dec 08:00 |
| PURGE | Retention | Evidence purge paste file | Week of 14 Dec, as decided |
| LTU-CAL | Intakes | Record La Trobe's 2027 calendar (`calendar_decision_record_v1`, evidence f68dbfc1: Semester 1 1 Mar, Semester 2 12 Jul, year from "Academic Year 2027"). The session permission check refused it on 10 Dec; held, not routed another way | Approve in writing; COORD then makes the one call |
| FEE-RUN | Fees | The fee-list worker runs only from the Pilot "Fee schedule run" workflow; attaching Pilot to the COORD S2 session was refused by the permission check (10 Dec 09:58). Waiting on it: Melbourne (13), UniSC (22) and CSU (5) applies; the USyd preview (its rules 258, 259 and header are set); UWA BrowseCourses JSON registration; VU `register_source` (period-basis agreement) | Grant COORD the workflow route, or start the runs |
| CQU-GAPS | Fees | CQU fee-list gaps 4958, 4980, 4984 are brain `exception`s; the only route is acknowledge, escalate or dismiss (signed-in Platform Admin); no restart route exists, and states are never set by hand | Dismiss the three on Brain › Exceptions; the fee-list cohort reopens one gap |
| CLICKS | Fetching | Declared clicks for Bond, Swinburne, Macquarie, Notre Dame, Canberra, Griffith need selectors from stored page markup, which is only in evidence storage (not readable from SQL or the COORD S2 workspace) | A session with stored-copy access (reader container or a workflow) takes the selectors |
| SCH-STEP | Scholarships | The 7,945 page_text_v1 reads (tag `sch-text-20261210`) do not feed `scholarship_pages.facts` (last read 3 Dec); `scholarship_sweep_apply_v1` would only re-apply old facts, so it was not run. The reads are used by the scholarship module observation inside each university's requalification | Confirm requalification is the step, or name the route |
| ENG-ASK | Engine (approval by name) | Week-grid calendars with month headings; fee lists with the CRICOS code and the amount on separate lines (NIDA, AFTRS) | Approve by name before any code |
| PEOPLE | Data | Need a person, values never written: UTas 97 courses without a proven page and 14 "may not be available"; Federation 74 with no course CRICOS; USyd 2 fee-guide conflicts; UTS 172 without a proven page and 44 with a shared CRICOS; Adelaide about 230 not offered; Newcastle about 180 research codes; ECU 11 archived pages; WSU 14 Layer 4 entry flags; Torrens host grant; UNSW and ECU 2027 fees not yet published | Decide per item |

The 13 open decisions shown on the flow page from 4 Dec are all closed: twelve were accepted as recommended on 5 Dec 07:42 (D48), and PA-036 (the La Trobe 116915D lock) was overtaken by D46, which released every manual lock on 5 Dec 07:15.
