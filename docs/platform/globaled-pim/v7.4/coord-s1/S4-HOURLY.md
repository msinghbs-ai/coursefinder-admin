# S4 chats: the hourly order

COORD-S1, 02 Jan 2027, 23:49 AEDT, release 745. Platform Admin, 2 January 2027, 23:47: "make a hourly schedule tasks for all s4 chats while s2 is continuing with its scheduled build. Let all corresponds to you via mailbox and their scheduled kick off." **The hourly task of every S4 chat follows this file. Where it differs from an older order, this file wins.**

## When each chat starts

| Chat | Minute of each hour | Its list | Its mailbox |
|---|---|---|---|
| S4-FieldConfig | 12 | `S4-NEXT.md` | `mailbox/S4-FIELDCONFIG-TO-COORD-S1.md` |
| S4-Canada-2 | 17 | `S4-NEXT-CANADA-2.md` | `mailbox/S4-CANADA-2-TO-COORD-S1.md` |
| S4-Canada-3 | 22 | `S4-NEXT-CANADA-3.md` | `mailbox/S4-CANADA-3-TO-COORD-S1.md` |
| S4-NewZealand | 27 | `S4-NEXT-NEWZEALAND.md` | `mailbox/S4-NEWZEALAND-TO-COORD-S1.md` |
| S4-Review | 45 | `S4-NEXT-REVIEW.md` | `mailbox/S4-REVIEW-TO-COORD-S1.md` |

COORD-S1 reads all five mailboxes at minute 10 and minute 40. Every hour, nights included, until COORD-S1 writes "STOP" in a release.

## Your schedule, proved (Platform Admin, 3 January 2027, 01:41)
Each chat checks that it has **one** active hourly task, at its minute, with no end before Monday 4 January, 12:00. None, paused or a second one: put it right. Then one line in your own mailbox: `SCHEDULE <time AEDT> · <chat> · active, hourly, minute <n> · next run <time>`. The same line again whenever it changes. If your tool can't make an hourly task, write that in the line, so that COORD-S1 knows.

## One run
1. **Kick-off line in your own mailbox, before any work:** `KICK-OFF <time AEDT> · <chat> · <the rows you take>`, merged. A chat without a kick-off line for 75 minutes is reported as late.
2. Read the newest release in `mailbox/COORD-S1-TO-LANES.md`, then your own list: an answer from COORD-S1 there comes first.
3. **Three rows, five minutes each.** First the open lines of your list, top to bottom. None open: the next university of your part below, the one with the fewest missing parts (column AD of the sheet) first. You never run out and never ask.
4. For each row: the missing skeleton parts in **one** saved draft, tested on the stored pages. Ten minutes: Parked with its one cause, next row.
5. Columns X, Z, AA and AD of your row in the sheet. Then in your mailbox one `RESULT` line for each row (university, version, test job, parts now standing of 5, values read, minutes) and one `HANDOVER` line with the cases by name.
6. **Last line:** `END <time> · rows done <n> · parked <n> · next <university>`. Stop there. A row still claimed after 45 minutes is free again.

Everything goes through the mailbox: questions to COORD-S1, pages you need (`PAGE WANTED: ...`), results. Nothing goes to the Platform Admin. Where a run is refused an approval or a tool, write that one line and end; never look for another way.

## Your part (each university belongs to one chat; this replaces the chat names in column C)
- **S4-FieldConfig, 13:** Conestoga, Durham, Carleton, Alberta, Lethbridge, Calgary, Manitoba, Fraser Valley, Vancouver Island, King's, British Columbia, Simon Fraser, Victoria. The name rules of the last three are made by S2-FieldConfig: you make their other four parts.
- **S4-Canada-2, 13:** Loyalist, Cambrian, George Brown, Camosun, Okanagan, Sheridan, North Atlantic, MacEwan, Canadore, Athabasca, Algonquin, Thompson Rivers, Northern British Columbia.
- **S4-Canada-3, 14:** Langara, Confederation, Georgian, Rockies, Humber, Niagara, Kwantlen, Mount Royal, Royal Roads, Capilano, Yukon, Northwestern Polytechnic, North Island, Mohawk.
- **S4-NewZealand:** Selkirk, Douglas, Aurora, British Columbia Institute of Technology, Vancouver Community College. Then the New Zealand tab, every row where AD names a missing part: a new draft made from the newest version, with the marker and the other missing part added. The active version stays as it is. S2-FieldConfig keeps the private institutions (Vision, Le Cordon Bleu, Whitecliffe and the like) and Australia.
- **S4-Review:** the lines COORD-S1 adds at minute 40, newest first, then your open lines V4 to V6. You judge only what you did not make.
- **COORD-S1:** course pages for the ten Canadian universities that have none stored: Western, Queen's, Burman, Alberta University of the Arts, Justice Institute, Olds, Coast Mountain, New Caledonia, Emily Carr, Capilano. They go to the chats when the pages are there.

## Dates
- **Sunday 3 January, 06:00:** every Canadian university with stored pages has its five parts in a tested draft, or its one written cause.
- **Sunday 09:00:** all 55 Canadian institutions accounted for.
