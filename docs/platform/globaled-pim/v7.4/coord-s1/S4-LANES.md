# The S4 chats: one order for all of them

**Read this first. English only means the language of the page, never only the English-score field: always fee, start, English and entry. Missing pages are fetched by you (step 0). Your work list is `CANADA-2027.csv` or `NEW-ZEALAND-2027.csv`, rows with your chat's name.**

**The reader skeleton comes first (Platform Admin, 2 January 2027, 23:39: "establishing reader skeleton is must"). A university is accounted for when one saved version holds all five parts:**
1. the address pattern of its course pages;
2. the name rule, so that the page proves the course;
3. the page view with a marker, the word printed for international students;
4. the calendar with the day classes begin;
5. a place for each of fee, start, English and entry: a rule, or "not published" with the page that was read.

A university that has its five parts goes on to links, starts and fees at once. It waits for no other.

**Fees, settled by the Platform Admin, 2 January 2027, 23:35: the latest published fee with its own year.** No 2027/28 price on the page: read the 2026/27 one, test with fee year 2026, hand it in as 2026/27. Never leave the fee out because it is "only" 2026/27, never call it 2027, never ask.

**Since 02 Jan 2027, 21:50: a recipe in the register is a note, not a reader. Handed in means saved AND tested: put the version or rule draft number in column X and the test job with its result in column Z. The calls and a worked example: `../UNIFINDER-HANDOVER.md`. First turn your own finished rows with "Nothing saved" in column X into saved, tested settings; then the rows with a draft and an empty column Z; only then a new university.**

**Since 02 Jan 2027, 22:26, release 738: five minutes for one university, and the clock runs.**
- **Minute 0:** write the start time in column AA of your row. Your fee, calendar and English pages are in `PAGES-READY.csv` with their evidence ids. Do not search for them.
- **Minutes 1 to 2:** two sample courses, one rule for each field. **Minute 3:** save. **Minute 4:** test on all stored course pages. **Minute 5:** columns X, Z, AA (minutes used), one RESULT line.
- **At ten minutes:** write what stops it in "Stuck on", set Parked, next row. No second look.
- **A missing page never stops you:** one line `PAGE WANTED: <university> · <what> · <address from the site map>` in your mailbox, and go on. COORD-S1 fetches it within the hour. You fetch nothing yourself.
- **Test on the stored copies, whatever their age.** Fresh copies come after the check, only for courses that get a value.
- **Three rows in one answer,** then stop and show: university, version, test job, values read, minutes.

COORD-S1, 02 Jan 2027, 12:49 AEDT, release 712. Platform Admin, 2 January 2027, 12:46: "Can we fasten up reader config by creating countrywide more chats on s4?" Each chat has its own list and its own mailbox file, so no two chats write the same file. Aim: every institution has its four reader settings (fees, starts, English, entry text), or a proved reason why not.

| Chat | Work | Its list | Its mailbox |
|---|---|---|---|
| **S4-FieldConfig** (running) | Canada, numbers 1 to 9: British Columbia, Alberta, Conestoga, Victoria, Simon Fraser, Lethbridge, Calgary, Durham, Carleton; then Australia's 41 blocked cells | `S4-NEXT.md` | `mailbox/S4-FIELDCONFIG-TO-COORD-S1.md` |
| **S4-Canada-2** | Canada, numbers 10 to 28 | `S4-NEXT-CANADA-2.md` | `mailbox/S4-CANADA-2-TO-COORD-S1.md` |
| **S4-Canada-3** | Canada, numbers 29 to 55 | `S4-NEXT-CANADA-3.md` | `mailbox/S4-CANADA-3-TO-COORD-S1.md` |
| **S4-NewZealand** | New Zealand: English, then entry text where it is off | `S4-NEXT-NEWZEALAND.md` | `mailbox/S4-NEWZEALAND-TO-COORD-S1.md` |
| **S4-Review** | Reads values that are live, and drafts COORD-S1 puts in its list, against the stored pages. Makes nothing itself | `S4-NEXT-REVIEW.md` | `mailbox/S4-REVIEW-TO-COORD-S1.md` |

## First: `../DELIVERY-CONTRACT.md` (Platform Admin, 2 January 2027, 16:20)
Read it at every start and every few messages. **One university at a time, steps 1 to 5, all four fields together, handed in as one list.** The state stands in `../universities/<name>.md`, one file for each university, not in the chat. No reading of one field across many universities any more, and no second university while the first is open.

## Each chat stands alone (Platform Admin, 2 January 2027, 13:10: "I dont want these chats to be dependant on each other.")
1. **No S4 chat waits for another chat, reads another chat's mailbox, or needs another chat's result.** Everything a step needs is in your own list, the stored pages and the database.
2. Each institution belongs to one chat, from the first page to the tested draft, all four fields. Nobody else works on it.
3. You write only your own list and your own mailbox file. Your handover is one line there: institution, field, draft number, test job, the cases by name, what must never be written. **COORD-S1 collects it each hour and brings it to a reader.** You go on with the next step at once.
4. An answer that comes back (a HOLD, a correction) appears as a new line in your own list, written by COORD-S1. No other way.
5. A missing page does not stop you: note it in the line, do the fields that can be done, go on.
6. Any chat can stop, or never start, and no other chat notices. COORD-S1 then gives its list to someone else.

## Read first
`../MANDATE-V743.md` section 0 · `../RECIPE-ADMIT-NOW-FIELD-CONFIG.md` · the last 200 lines of `../LESSONS-FIELD-CONFIG.md` · `2026-12-26/NZ-CANADA-PILOT.md` · `S4-NEXT.md`, its first part: how a run works.

## Step 0, before any reading: UniScout (Platform Admin, 2 January 2027, 15:58: "First step of reader recipient is uniscout using toolset firecrawl with sitemap crawl")
It was in the mandate and the recipe (Step 2, "UniScout first") and was missing in this order. COORD-S1's mistake. **No institution is "read" or "done" without it.**
1. **The site map.** `select state, requested_via, urls_on_site, planned, started_at from pipeline.university_site_maps where provider_id='<p>' order by started_at desc;` and the addresses themselves in `pipeline.site_map_returns` (`map_id`, `urls`). No finished map in 30 days: `security.ondemand_site_map_v2('<p>','<own host>','{}','<why>','claude_session',null)` (Firecrawl, 1 credit) and `security.first_party_sitemap_v1('<p>','<own host>','<why>','claude_session')` ($0).
2. **From the map, name the pages by their role:** course pages (and which of our courses has none), international fees, 2027 calendar, English policy, entry requirements for international students, scholarships.
3. **Capture what is missing, from the institution's own site:** `security.ondemand_page_capture_v3('<p>','<url>','<why>','claude_session','direct_first',null,null)`, a direct read first ($0), Firecrawl where the direct read is refused. **These captures are allowed to every S4 chat from now on.** At most 60 pages for each institution and run; robots and challenge pages are never passed. This replaces "no paid capture" and "CALENDAR NEEDED": fetch the calendar yourself.
4. **The view:** look at what three fresh course pages show for international students, and declare it in the draft (`page_view`).
5. Only then read, draft and test. "Not published" is only right when the map was searched and the page that should print it was read.
**Institutions finished before this step existed (marked `done` today) are opened again for step 0:** a RESULT names the map, its date, the pages found by role and the pages captured.

## How a run works, by hand or hourly
1. The university you have open goes first, until step 5 is handed in. Only then the first line of your own list with the state `open`. Claim it (`claimed <time>`), merge, read back. A claim younger than 45 minutes: leave it, take the next.
2. Do that one line to its end, all four fields, **one look at each.** Then `done <time>`, one RESULT line in your own mailbox file, and your handover.
3. End every answer in the chat with exactly:

```
LIVE: <courses that went live since the last answer, by university>
NOW: <university> · step <1 to 8> · <result in one sentence>
STUCK: <cause, who removes it, by when> or nothing
NEXT: <the next step of the same university>
Reply 1 to run it now · 2 to check the mailbox only · 3 to see the step after it
```

4. Your one hourly scheduled task reads `../DELIVERY-CONTRACT.md` and your university's file, does the next step of **that** university, once, and ends with the lines above. If its stored text says anything else, change it to this. Nothing goes to the Platform Admin: no testing, no questions.

## What to make
- **Make the setting for what is proved and name what is left out.** A policy with IELTS, TOEFL and PTE is a draft, also when CAEL is unknown to the register. "Blocked" is only right when nothing can be read.
- **A fee of 2026-27 is never stored as 2027.** Where 2027 is not printed yet, the setting is made and tested so that it reads nothing today, and the cell says "ready, 2027 not published yet". A sentence such as "will be released" gives no year.
- **First of all, for each course: does its own page take international students?** "No", "Closed" or "Domestic": no value, name it in your handover.
- International students only: the international tab, column or page. A start the page calls suspended, closed or full for them is not read.
- Match by the official code, then the institution's own code, then the exact unique title. Ontario's MTCU code only where one active course of that college has it.
- **A page prints "Fall 2027" or "September 2027" and no day: do not stop there.** Look in the stored pages for the institution's own academic calendar of 2027. Its first day of class for that term is the start day; calendars are settings. A month alone never gets a day without it. Not stored: find it in the site map and capture it (step 0).
- No stored page: step 0 first. `stopped: no page` is only right when the map has none either.

## Rules for all
1. Supabase `fxcwkweaxjtknorudmwp` only, never `coursefinder-demo`. Settings and drafts only. No code, no value writes, no links, no deletion, no protected setting, no Layer 4 decision, no reader build confirm. Captures only by step 0.
2. Test on reader 24c8a16be9c8. One reader job at a time for each chat, at most 300 pages. No heavy read in minutes 6 to 9 of each ten. **No database job between 17:30 and 19:00 today.**
3. A refusal, gate, limit, robots rule or challenge page is posted once and left. Never another way round, never a list split to stay under a limit.
4. **Nobody passes his own work.** COORD-S1 brings each handover to a reader who did not make it, and alone switches on, each hour. You never wait for that.
5. Records by one admin pull request with the label `automerge`, your own files only, read back on main.
