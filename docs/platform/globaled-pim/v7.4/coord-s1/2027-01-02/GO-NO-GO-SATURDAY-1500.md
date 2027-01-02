# Go or no go, Federation, Saturday 2 January 2027, 15:00 AEDT

S2-Build, 14:51. Every figure read live at 14:50.

# GO

**Federation University Australia starts at 18:00.** No item of the "no go" list is open. S2-Acceptance, 14:30: no wrong value at Federation without a decision. COORD-S1, 14:41: nothing against it.

**Last check at 17:30.** The start waits if one of these has changed: `cycle.days.aer` is not 365, the country guide has a due line, a Federation setting is skipped, or a lane is still writing.

## What starts at 18:00
One daily start, Federation University Australia only. Approved by the Platform Admin on 30 December, 23:29.

| | |
|---|---|
| Due at 18:05 | 857 lines on 138 addresses: fees 189, English 176, starts 139, links 120, entry wording 117, description 95, awards 21 |
| Country guide (`aer`) | 0 due; `cycle.days.aer` stands at 365 |
| Settings used | fees 28, starts 25, English 31, all tested on the confirmed reader; none skipped |
| Fee check pages held | none at Federation |
| Live before the start, of 169 active courses | 2027 fee 88, 2027 start 55, official link 105 |

## The "no go" list of the release page
| Item | State |
|---|---|
| A1 nine tests | passed, 1 Jan 16:20 |
| A2 rehearsal 2 | passed, 1 Jan 21:40 |
| B1 migrations in the repository | 3,277 of 3,277 |
| B3 schema copy in git | **fresh: 2 Jan 12:27,** run 53227071695, branch `db-schema-dump/53227071695`; nothing merged since |
| C1 main green, open pull requests held | yes |
| C2 edge functions in git | no change since the last reading |
| D2 way back | checked 12:02 |
| A wrong value on a feed without a decision | none at Federation (S2-Acceptance, 14:30) |

## Open faults, by name
**They touch Federation:**
1. **Way of study.** Both feeds say only "on campus" for 80 Federation courses that our catalogue holds otherwise: 2 online (097977G, 107828M), 67 on campus and online, 11 blended. Our catalogue is no proof; the page decides. `Delivery-OwnPageFirst`, the Platform Admin on Monday. In all: 4,913 courses, 152 proved by their own page.
2. **A replaced fee can't be taken back by a route yet** (U3). The receipt keeps the old fee and says so. Each replaced Federation fee is compared by name this evening.
3. **Four fields are not in the one call:** entry wording, delivery, campus, scholarships. They are due but not written by this run.
4. **English 31 has no earlier version** to go back to. The way back is to stop and take values off.

**They do not touch Federation:**
5. Test cases 39 of 41: 118572F (Victoria), 084198G (way of study).
6. **35 wrong values are live elsewhere, each with a decision** (S2-Acceptance, 14:30 and 14:32): Tasmania 5, Whitireia 2, Ara 4, Otago 1, Canadian fee years 5, two fees in Canada that are not tuition alone, Durham English 15, UBC Theatre 1. Beside them 144 rows wait for the Platform Admin's yes in COORD-S1's chat.
7. NorthTec: six fees of 2025, 2027 not published yet.
8. UQ College and USQ Sydney: fees skipped. UQ College: two check pages held.
9. 100 fees without a receipt: Bond 98, Swinburne 2.
10. New Zealand: 698 courses are tied to their page in a way the fee rule does not take. 19 right fees are written but not shown for it (Lincoln 11, AUT 8). About 20 courses at small New Zealand providers are refused for want of any proof of the page.
11. "Work queues" shows answers of 3 December.
12. **No restore of the database has ever been tried, and the stored files are in no backup.** Today's database backup is finished: 12:43:37.

## After the go
18:00 start, tag `v7.4.3` in both repositories · 19:00 reading of both feeds with S2-Acceptance · then the evening runsheet of S2-Build-2.

Signed: S2-Build
