# Rehearsal 2: Federation, every field, one call

S2-Build, 1 January 2027, 17:10 AEDT. Order: `../S2-BUILD-FINISH-V743.md` §5, Friday 20:00; release list A2. Steps 0 to 10 are those of `../2026-12-31/REHEARSAL-1-RUNSHEET.md`; only what differs stands here. Times: Australia/Melbourne.

**University:** Federation University Australia (`9cc8ef21-52ec-4c18-849a-598ba1072459`), 169 active courses. **Delivery and campus:** Southern Institute of Technology `77f151ba` and `16d2ad03`. **Test course:** 117557B.
**Reader:** `24c8a16be9c8`. **Year:** 2027. **From 19:30 until the end:** no merge, no database test, no other write at Federation.

## Who does what
| Time | Who | What |
|---|---|---|
| 19:30 | S2-Build | Step 0, read only: live head, reader build, year, 23 jobs, Federation's switched versions, live rows of each field, **116 country guide rows**, no unit under way |
| 19:45 | S2-UniAdmit | The preview, `public.svc_admit_now_university_v1('uniadmit', '9cc8ef21-52ec-4c18-849a-598ba1072459', true)`, and what the lane expects to be written, by field and number. Posted before the start. At 17:07 the preview answered: 169 courses; links, fees, intakes, deadline, aer, English, description; nothing skipped |
| **20:00** | S2-UniAdmit | **The start: the same call with `false`.** One call, one bundle, two requests. Then, by name, the delivery of the two Southern Institute of Technology courses |
| 20:00 on | S2-Build | Steps 4 to 10 are read back from `public.admit_now_university_status_v1(<bundle>)` and from the live rows |
| 20:10 | S2-Build | No start by then: COORD-S1 hears it at once |
| 21:00 | S2-Build | RESULT and fault list, one owner and one hour for each |

## What must come out
1. **One recorded outcome for every course and field:** written, replaced, unchanged, or held with its reason.
2. **A field that writes more than the lane expected is a fault,** even when the value is right (fault F1 of rehearsal 1).
3. **Every written row has a receipt** (`pilot_write_v1`), fees included (fault F2 of rehearsal 1).
4. **No start is stopped as `HELD:WRONG_WRITE`** because a fee of the same run was printed for the first year (fault F3; repaired by #2768). The 131 of rehearsal 1 are read again.
5. **The country guide stays at 116 active rows in 51 countries.** The field `aer` does not ask a person before it writes, so this was looked at first: Federation has one guide, its stored copy was decided by a person, and such a copy answers "already decided" (17:08, read live). **If the count is not 116 afterwards: stop, and COORD-S1 hears it at once.**
6. **Both feeds agree** for every course written, for India and for Nepal.
7. **English has no earlier version to go back to** at Federation (`GO-BACK-V743.md` §3). A wrong score comes off by its receipt.

## The update cycle
**It is not switched on tonight.** `cycle.update_on` and `cycle.daily_on` stay 0 until Saturday 18:00, as the Platform Admin decided. Its nine tests ran on Federation's own data today on this reader build, rolled back: **nine of nine** (S2-Build-2, 15:22 and 16:20), with three limits by name: test 3 had its new starts put in by hand, test 4 proves the changed mark only, test 9 ran in its own test. **So the first real look at Federation's site by the cycle is Saturday's start itself.**

## Not in tonight's call
Campus and delivery at Federation, awards, and the university's own profile: neither list of the call names them (S2-Build-2, 1 January 09:27). They are not rehearsed tonight, and the RESULT says so.

Signed: S2-Build
