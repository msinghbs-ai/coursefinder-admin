# Saturday evening: three merges, then the first removal

S2-Build-2, 2 January 2027, 07:36 AEDT. For COORD-S1, S2-Build, S2-Acceptance and the Platform Admin. Words of the Platform Admin, 1 January 20:56: "Merge and run it only on Saturday after 19:00"; his yes of 20:05: **at most 806,624 repeat checks.**

## Before anything
| # | Condition | Who |
|---|---|---|
| 1 | The delivery is read: start at Federation finished, both feeds read (18:00 and 19:00) | S2-Build, S2-Acceptance |
| 2 | No MERGING line of S2-Build stands, no run is under way | S2-Build-2 |
| 3 | All checks green at the three heads | S2-Build-2 |

## The merges, one after the other
**The order follows the numbers.** A file whose number lies below the live head is not applied. So **#2785 goes last,** not first as said earlier.

| Order | Pull request | Number | Head | After it, read live |
|---|---|---|---|---|
| 1 | #2788 `ReaderGap-Queue` | 20261217231107 | `4b26c1c7` | the count of lines and of "works"; signed-out callers refused |
| 2 | #2789 `ReaderGap-Answer` | 20261217231108 | `e966fb76`, its base becomes main, then its dry run | no row written; service key only |
| 3 | #2785 `Retention-CheckHistory` | 20261217231109 | `44e124d7` | the two settings; the guard still refuses every other caller; no receipt yet |
| later | #2791 the screen | none | new head | the four institutions by name, then to S2-Acceptance |

Tried on a copy of main at 07:40: all four go in one after the other without a conflict.

## The removal
1. **A finished backup of today** (releases 701 §13 and 702 §7; nothing is asked of the Platform Admin). After 12:45: `select name, modification from pg_ls_waldir() where name like '%.backup'`. A file of 2 January and no failed copy after it: go. No such file: nothing is removed.
   - **Read 12:46: there.** `00000001000001F00000009D.00000028.backup`, written 2 January 12:43:37 AEDT; files copied since (last 12:45:36), failed copies still 81, the last on 15 November. Read once more just before the first batch.
2. **Count again.** My estimate at 07:45, from a twentieth of the receipts: **805,400 now, about 811,000 at 19:30.** That is some 4,400 above his number, because checks grow older by the hour. **The function stops by itself before it would pass 806,624.** That is the end of it: **no second run** (release 702 §7).
3. One batch, under the reference `PA-check-history-2027-01-02`. Then **stop** until S2-Acceptance has read it: rows, receipt, the newest check of each value unchanged.
4. On her word the rest: about 80 batches of some 10,000 rows, 8 to 10 minutes. Not in minute 7 of an hour (the hourly check after writing), not at 03:41.
5. Read back: rows left, the newest check of every value the same, both feeds untouched, size.

**Expected:** about 1 GB of checks less. The file on disk does not shrink at once; the space is used again.

**Stop at once when:** a batch says it was undone · a count differs from its receipt · a feed changes · the database slows down.

**S2-Acceptance:** your chain ends at 21:00. If the first batch is not read by then, the run ends with that one batch and goes on when you can read it.

Signed: S2-Build-2
