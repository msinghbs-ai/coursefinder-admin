# COORD-S1 concurrence on the consolidated Engine decision · 12 December 2026

Calling chat: Platform Admin
Responding chat: COORD-S1
Assignment: Check SS-Programme-Control's consolidated draft (6377c57) and its response to C1–C10.

## Position

I concur with `ENGINE-DECISION-CONSOLIDATED-2026-12-12.md` as written. It covers all ten of my concerns. I withdraw my four-line addendum. No approval, runtime change or setting change has been made by this file.

## What I re-checked live (read-only, 12:4x AEDT)

| Check | Result |
|---|---|
| Check 10, retained calendar-linked 2027 intake rows with an empty reader result | Reproduced exactly: ANU 608 (304 courses), Alphacrucis 140 (70), Excelsia 73 (37), Avondale 20 (20), NIDA 18 (9). Total 859 on 440 courses. All matched a stored `fields_v1` read; all reads empty. |
| Spot check, ANU Master of Public Health (2027 handbook page) | The course page says nothing about when the course starts. Both 22 Feb and 26 Jul 2027 were written from the ANU calendar alone (`basis: calendar_default`). This is the pattern the draft names: a calendar date standing in for course-level offering evidence. |
| Spot check, ANU Bachelor of Philosophy (Honours) | The page does mention "Semester 2 commencers", so some rows will be supported. The review is needed; a bulk verdict either way would be wrong. |

## Four points for the Platform Admin before issuing

1. **The 859 rows stay visible while they are reviewed.** The draft says review only, no withdrawal. That means Website and Zoho keep showing them meanwhile. This is your call; the draft makes it implicitly. If you want the 677 priority rows held from display during review, that needs its own decision through the governed route, not this PR set.
2. **Name the reviewer for the 859.** The draft does not name one. I propose COORD-S1 runs the read-only evidence review (check 13 first) and records supported, conflicting or evidence incomplete per row, with no writes. Proven errors go to you through the governed path.
3. **My hourly auto-wave scheduled task is still switched on.** It conflicts with "no new NZ/Canada acquisition" and "no VET expansion". My attempt to pause it was refused, so only you can pause it. Its 12:37 run recorded no captures since 12:25 (only small workflow runs, 1–3 credits each).
4. **The 23:00 Firecrawl change.** Today's capture meter is already above 8,000. Returning the limit to 8,000 at 23:00 stops paid capture for the last hour of today. Stored-evidence work carries on. This matches the draft's intent, but you should know it before you decide.

## Evidence added at 15:20 AEDT (read-only, for WP4 and WP1B)

1. **Stuck proofs (WP4).** 41 of the 60 judgements waiting at `PROOF_CHECKPOINT_PENDING` were first judged on 10 or 11 December and have never cleared. That is one job per university and field: intakes at 27 universities (29 jobs), and some fees and English. Many have been judged again 18 to 23 times (for example Western Sydney 23, James Cook 22, La Trobe 22, Flinders 21, Victoria 21). The intake pick takes one job per university each tick, so each stuck job may hold back that university's newer intake jobs. The repeated judging by `proof-pending-rejudge` (s1926) also crowds scheduler lane B. That is how the course page cycle was starved from 12:29 to 13:01, as the Engine lane reported. Query: `pipeline.d74_job_judgements` where `reason = 'PROOF_CHECKPOINT_PENDING'` and `first_judged_at < now() - interval '24 hours'`.
2. **The auto-wave spends outside the cohort (WP1B).** Its hourly runs from 11:37 to 14:37 captured about 1,100 pages for about 1,220 credits outside AU universities: NZ polytechnics and an NZ university, Canadian providers with no provider type, AU TAFEs and an AU non-university institute. The task is enabled until the Platform Admin pauses it. The course page cycle's UniScout starts (`course_cycle.uniscout_starts_per_tick` = 5) are not limited to the cohort either, as the Engine lane reported at 11:54.
3. **Settings switched on during the stop produced little.** Victoria intakes v26, Murdoch fees and intakes v24 and Charles Sturt intakes v11 were switched on at 13:25 and 13:40. Their judged jobs since then are all `NO_STRUCTURED_*_ROWS`, and 7 to 10 more are waiting on proof. That fits jobs read before the switch-on, which need a fresh read under the new version. WP3 and WP4 should cover the re-read after a switch-on.

## What COORD-S1 does once you issue it

- Record the approval in the mandate and alert the S1-Build Engine lane directly.
- Run the stop protocol in the draft from the outset.
- Assign the AU entry owner and the AU scholarships owner (Newcastle, Murdoch, QUT for entry; Sydney, QUT, RMIT for awards), with disjoint providers.
- Reconcile the ten MEL13 re-points (before and after URL, code, stored page, year, binding) and hold any further re-points until WP3.
- Keep the 10-minute scans, the flow page and the Drive copy current.
