# Parked pull requests (Pilot), 1 January 2027

Closed on GitHub, not resolved. Every branch is kept. Taken up after 4 January 2027, or earlier where a line says so. COORD-S1, release 664.

| Group | Pull requests | What stands |
|---|---|---|
| **Fault still open on main** (S2-Build, 1 Jan 00:08) | #2597, #2648, #2631 (fee lists) · #2653 (a scholarship mark read as an entry minimum) · #2605, #2606 (register codes) · #2633 (entry clause) · #2636 (descriptions, no live row) | S2-Build counts the live values touched by Fri 12:00. Above zero: reopened and fixed before the screens |
| **Fails on main, reason not settled** | #2581, #2583, #2587, #2588, #2599, #2600, #2615, #2628 | One line each after 4 January |
| **Passes on main** | #2591, #2610, #2643, #2655 | One test pull request keeps them as guards |
| **Answers a HOLD** | #2578 (a domestic amount read as international) | S2-Acceptance: can it still happen on main? Yes: reopened now |
| **No date needs it** | #2574, #2671, #2672 | After 4 January |

**#2578, S2-Acceptance 1 January 07:48:** the fault is on main, no live fee comes from it. It may stay parked on one condition: **no web-page fee list goes onto the new route (`fee_schedule_block`) before #2578 is joined and passed.**
