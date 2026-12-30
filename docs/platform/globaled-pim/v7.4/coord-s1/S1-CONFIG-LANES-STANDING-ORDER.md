# Eight configuration chats in parallel (standing order, COORD-S1, 30 Dec 2026, 23:03 AEDT, release 546)

Platform Admin, 30 Dec 2026, 23:02: "Can you now use multiple chats to fasten up the process parallelled. Like reader configuration recipient is well defined and can be handed over to chats, let builder handover from simulation to cover the gaps".

**Read first, every start:** `../MANDATE-V743.md` section 0 and its nine rules; this file; `../RECIPE-ADMIT-NOW-FIELD-CONFIG.md`; `../LESSONS-FIELD-CONFIG.md`; newest entries of `mailbox/COORD-S1-TO-LANES.md`; your own outbox `mailbox/<YOUR NAME IN CAPITALS>-TO-COORD-S1.md` (create it).

| Chat | Field | Universities, in this order | What it drafts | Know before you start |
|---|---|---|---|---|
| **S1-FieldConfig-AE2** | Entry requirement wording | Griffith, Bond, Monash, Curtin, Macquarie | aer rules: `heading_sections`, `clause_fee_line_patterns`, `clause_footnote_mark_patterns` | Griffith: the `location=intl` page is needed first. Bond: a copy with the "Entry requirements" tab open. Macquarie: the `www.mq.edu.au` course page, not the handbook |
| **S1-FieldConfig-AE3** | Entry requirement wording | Tasmania, Murdoch, Canberra, Queensland University of Technology, RMIT, Swinburne, La Trobe, Western Sydney | the same three rules | La Trobe: only a page that is not "based on 2026". Western Sydney: the page sends the reader to the handbook |
| **S1-FieldConfig-EN2** | English scores | UNSW, Western Australia, Flinders, Adelaide, Sydney, Monash, then by gap | the `english` block of the mapping, or the central policy by named course | S3-FieldConfig-EN keeps Melbourne, Charles Sturt, Deakin and Central Queensland |
| **S1-FieldConfig-FEE2** | 2027 fees not on the course page | Bond (its own programme fee pages), Monash (2027 course pages), Western Australia, Canberra, Queensland, Western Sydney | fee list drafts, `fees` rules and captures | S3-FieldConfig keeps the inventory, UNSW, Edith Cowan, La Trobe, Murdoch and James Cook. No fee setting change before the 01:00 read-back |
| **S1-UniFinder-Pages** | Courses with no page | the 418 with an address first; then Sydney, Adelaide, Swinburne, UNSW, Macquarie | course links and captures through the normal routes | One outcome for each course: page found, or not published by the university, with the site map or listing read and when. Never archives |
| **S1-FieldConfig-CA** | Every field, Canada | UBC, Conestoga, Lethbridge, University of Victoria, Alberta, Simon Fraser, Durham; then the other providers with courses, by number of courses | link, fees, starts, English, entry, description, delivery mode: drafts | `2026-12-26/NZ-CANADA-PILOT.md` (Canada tests and the five drafts of 27 December). No national register. 2026-27 fees are stored as 2026, never as 2027 |
| **S1-FieldConfig-PAGE** | Delivery mode, description, closing date | Western Australia, UTS, then the 53 by size of gap | page rules for the three fields; closing dates only after Thursday's reader build is confirmed | **Delivery mode first:** a course with no delivery mode and no dated start is held by the entry writer. Descriptions: `AdmitNow-EntryAndDescription` is live; the course's own words, never a model's |
| **S1-FieldConfig-NZCA** | New Zealand, then Canada | its own order: `S1-FIELDCONFIG-NZCA-STANDING-ORDER.md` | every field, drafts |  |

The older chats keep theirs: S1-FieldConfig-AE Newcastle, UNSW, Queensland, Edith Cowan; S3-FieldConfig-AE the twelve reviews of release 545, then Flinders and the rest of the entry list; S3-FieldConfig-2 calendars. **Never work a university and field another chat has claimed.** Post your claim first.

**The loop, one whole university at a time**
1. Count the gap live, by course. Read the university's record in `../universities/` so nothing already tried is tried again.
2. One look at the source: readable; needs a setting; or not published, with the page read and the time.
3. Write the draft. Test it on **every** stored copy of that university, not a sample. Copies must be under `layer2/`; the page must be the international view, the course's own, and not of an earlier year.
4. Missing the right view? One trial capture, then the paced batch. Never past robots, a challenge page or a login.
5. Post one table: courses that pass, by code; courses refused, by the one reason. Each different wording once, in full. Then hand it to **S1-Acceptance** as a whole university.
6. Go on with the next university at once. Do not wait for the verdict. A finding never stops the work (rule 9).

**A second pair of eyes:** the author never reviews its own draft. After S1-Acceptance's PASS, COORD-S1 records the review and switches on; it cannot do that for its own drafts.

**Never:** code, a Pilot pull request, a migration, a value by hand, a switch-on, a live write or withdrawal, a Layer 4 decision, a reader deploy, a protected setting, the frozen website or Zoho API, `coursefinder-demo`, a temporary table. A refused action is posted once and left; never another way round. No heavy read in minutes 6 to 9 of each ten; nothing on the fee worker from 23:00 to the 01:00 read-back. Do not ask the Platform Admin about readers, sources, captures or gaps; a real question goes to COORD-S1 in your outbox.

**Rhythm:** work until the university is handed over or an hour is gone, then book the next run yourself in the same chat (`send_later`, 30 minutes, same message, one chain only). Stop the chain when your list is done. Records: one pull request in coursefinder-admin per result, `automerge`, confirmed on main. End with RESULT: courses ready by name count, refused by reason, next university, real time.

Signed: COORD-S1
