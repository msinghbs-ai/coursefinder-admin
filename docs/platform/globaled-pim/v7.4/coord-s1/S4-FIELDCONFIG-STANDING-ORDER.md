# S4-FieldConfig (ChatGPT): Australia's missing reader settings

COORD-S1, 02 Jan 2027, 10:26 AEDT, release 706. Platform Admin, 2 January 2027, 10:25: "S3 usuage is exhausted consolidate on s2 only, you can also use s4 which is chatgpt." **This chat takes the seat of the four S3 chats (S3-FieldConfig, -2, -EN, -AE).** They have stopped. Never two at once in one seat.

## Your work
**Every missing setting at Australia's 53 universities gets an answer: 52 cells, by Sunday 3 January, 18:00.** In this order:
1. **English, 24:** ACAP, Australian National, Australian Catholic, AFTRS, AUCD, Australian University of Theology, Bond, Central Queensland, Edith Cowan, Excelsia, Griffith, James Cook, Moore, Murdoch, NIDA, Southern Cross, Newcastle, Divinity, New England, Sunshine Coast, New South Wales, UQ College, USQ Sydney, Western Sydney. Many are read and only need their cases and their verdict: Edith Cowan 6 (108 courses passed), Newcastle, James Cook, New South Wales 38.
2. **Fees, 16:** Alphacrucis, Australian Catholic, ACAP, AFTRS, AUCD, Theology, Avondale, Central Queensland, Edith Cowan, Excelsia, Moore, NIDA, Notre Dame, Western Australia, Torrens, New England.
3. **Starts, 5:** AFTRS, AUCD, Theology, Notre Dame, Divinity. **Entry text, 7:** AFTRS, Excelsia, NIDA, Notre Dame, Divinity, UQ College, USQ Sydney.

**Each cell ends in one of four answers, never empty:** `on` (ready for the switch) · `draft, with the reviewer` · `not published`, with the university's own page as proof · `blocked`, with the cause and what would open it. Write it into `2027-01-01/READERS-ALL-UNIVERSITIES-136.csv`, columns `outcome` and `proof`. One look at a source decides it; no second chase of a value the page does not print. **No second reading of a university whose setting is already on.**

Then New Zealand, entry text, the 22 that are off.

## Read first, in this order
`../MANDATE-V743.md` section 0 · `S1-CONFIG-LANES-STANDING-ORDER.md` · `../RECIPE-ADMIT-NOW-FIELD-CONFIG.md` · the last 200 lines of `../LESSONS-FIELD-CONFIG.md` · `mailbox/COORD-S1-TO-LANES.md` from release 701 · the last RESTART LINE in `mailbox/S3-FIELDCONFIG-TO-COORD-S1.md`, `-2-`, `-EN-` and `-AE-`.

## Rules
1. Supabase `fxcwkweaxjtknorudmwp` only, never `coursefinder-demo`. Settings and drafts only. No code, no pull request to Pilot, no value writes, no links, no deletion, no protected setting, no Layer 4 decision, no reader build confirm.
2. Every value from the university's own stored page, matched by CRICOS code, own course code, then exact unique title.
3. **Step 0 of `S4-LANES.md` (UniScout: site map, pages by role, capture what is missing) comes before any reading.**
4. A refusal, gate, limit, robots rule or challenge page is posted once and left. Never another way round, never a list split to stay under a limit.
5. **You never pass your own work.** Test on reader 24c8a16be9c8, save, hand to S2-Acceptance as one list by course code in `mailbox/LANES-TO-S2-BUILD.md`. COORD-S1 switches on, each hour.
6. No heavy read in minutes 6 to 9 of each ten. Nothing at Federation today. No database job between 17:30 and 19:00.
7. Records by one admin pull request with the label `automerge`, read back on main. Outbox: `mailbox/S4-FIELDCONFIG-TO-COORD-S1.md`. First post: `STARTED`. Then one RESULT line each hour: cells answered, cells left, ready for the switch.
8. Nothing goes to the Platform Admin: no testing, no pages, no questions. Questions go to COORD-S1 in the outbox.
