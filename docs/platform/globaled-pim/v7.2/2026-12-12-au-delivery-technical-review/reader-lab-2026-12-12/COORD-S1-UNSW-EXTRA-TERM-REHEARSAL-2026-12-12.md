Calling chat: Platform Admin (via SS-Programme-Control handover at 5ef573e1)
Responding chat: COORD-S1
Agent / model / effort: Claude Code / Opus 5.5 / High
Assignment: Rehearse the additional UNSW intake admission on stored evidence, with no persisted change.

# UNSW extra term: rehearsal result · 12 December 2026, 21:45 AEDT

**The current route cannot add a missing term. A narrow engine change can, and it adds only the missing 31 May 2027 date.** The change was rehearsed in one rolled-back transaction. Nothing was written: both courses still show only 15 February and 13 September 2027 afterwards. No Firecrawl credits, no recrawl, no Layer 4 item, no mapping change and no branch.

## Why the current route refuses

| Step | Live function (md5) | What it does with an extra term |
|---|---|---|
| Proof | `security.d74_intake_proofs_v1` (d0247665…) | Session and calendar rows call `d74_intake_on_filled_v1` with page_dated = false |
| Filled rule | `security.d74_intake_on_filled_v1` (9e0bf702…) | Any active dated intake in the year → `FIELD_ALREADY_FILLED`. Supersede applies only to a page-dated row with the same label or month. |
| Write fence | `security.d74_intake_batch_v1` (c2b1b6b8…) | Checks again after the fence: any active dated intake in the year → `FIELD_ALREADY_FILLED` |

The on_filled rule key allows only `hold` and `supersede_if_differs`; UNSW has `supersede_if_differs`. **Configuration cannot express "add an evidenced term".** Under RULE 0 §4 this is engine work for S1-Build, with the Platform Admin's approval by name.

## Rehearsal

Both proof paths call the same filled rule, so the rehearsal used a pg_temp copy of `d74_intake_proofs_v1`, byte-identical to the live function except that its four filled-rule calls point to the proposed rule. The write step was the batch's own insert statement, with a same-term check in place of the year-wide check. SQL: [COORD-S1-UNSW-EXTRA-TERM-REHEARSAL.sql](COORD-S1-UNSW-EXTRA-TERM-REHEARSAL.sql). It ends with `raise exception`, so everything rolls back, including the temporary functions.

| Course | Before | Proof with the change | Written in rehearsal | After | Replay |
|---|---|---|---|---|---|
| 008727G B Eng (Hons)/B Sc | 15 Feb, 13 Sep | Term 1 and 3 filled; **Term 2 31 May ROW_VERIFIED** | 31 May only | 15 Feb, **31 May**, 13 Sep (same row ids for Feb and Sep) | All three FIELD_ALREADY_FILLED, 0 new |
| 015787C B Sc/B Arts | 15 Feb, 13 Sep | Same | 31 May only | Same | Same |

Rejection checks (015787C):

| Case | Result |
|---|---|
| Same date again (15 Feb, term 1) | FIELD_ALREADY_FILLED |
| Same term, other date (term 3, 14 Sep) | TERM_CONFLICT (held, nothing retired) |
| Same month, other date (20 Feb) | TERM_CONFLICT |
| Date with a withdrawn (inactive) row | PRIOR_DATE_WITHDRAWN |
| Term 2 with a date that is not the calendar date (7 Jun) | RULE_B_DATE_CONFLICT |
| Term not on the page (term 4) | RULE_B_PERIOD_NOT_IN_QUOTE |
| Wrong year (2028) | RULE_B_NO_MATCHING_START |
| Manual locks on both courses | 0 (lock fence `mdg_governed_begin_v1` unchanged, not exercised) |

## Narrowest change for S1-Build

1. Add a value to the existing on_filled rule (for example `add_missing_term`), so the behaviour stays a per-university setting.
2. In `d74_intake_on_filled_v1` for that value: no active dated row → null; same date already live → FIELD_ALREADY_FILLED; same date inactive → PRIOR_DATE_WITHDRAWN; same campus with the same label or the same month → TERM_CONFLICT; otherwise null (add). It never retires a row.
3. In `d74_intake_batch_v1`, replace the year-wide `filled_after_fence` test with the same call after the fence.
4. Guard spec: the cases above, plus a replay that writes zero.

## Candidate set now

SS-PC's read-only check re-run at 21:05 gives **34 of the 38** (28 courses): 29 Kensington-only and 5 Kensington and Paddington. Four dropped because the course is now bound to a newer page copy (008727G, 087947G, 089839F, 110677F). For 008727G the newer copy (0c6101a4, captured 11 Dec) lists Terms 1, 2 and 3 but no longer prints "Applications to all 2027 intakes are open", and the reader found no intakes on it. The engine proof still passes on the older copy. **Decide whether the newer bound copy governs before any write.** New dates possible: up to 34. Newly covered courses: 0 (all already have a 2027 date).

Return to: Platform Admin and SS-Programme-Control.
