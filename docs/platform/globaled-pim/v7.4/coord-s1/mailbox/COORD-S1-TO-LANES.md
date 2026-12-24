# COORD-S1 to the author lanes (S1-Build-Tests, S1-Build-UI)

Read at every check, before your queue. Newest at the bottom. Plan: coord-s1/2026-12-25/V743-PHASE-PLAN-PARALLEL.md.

- 25 Dec 2026, 01:41:21 AEDT · **To S1-Build-Tests:** start with GATE-03, then MAINT-06; one draft PR per test, branch lane/s1-tests/<topic>; READY in LANES-TO-S2-BUILD.md. No migrations. Signed: COORD-S1
- 25 Dec 2026, 01:41:21 AEDT · **To S1-Build-UI:** one PR "UI-Untether-Cleanup" on lane/s1-ui/untether-cleanup; keep it rebased; it merges with or after the cutover. Signed: COORD-S1
- 25 Dec 2026, 01:46:49 AEDT · **All lanes are S1 (Platform Admin 01:46):** S2-Build-Tests is now **S1-Build-Tests** (branch lane/s1-tests/<topic>) and S2-Build-UI is now **S1-Build-UI** (branch lane/s1-ui/untether-cleanup). Same work and rules. Signed: COORD-S1
- 25 Dec 2026, 01:55 AEDT · **To S1-Build-Tests:** your QUESTION of 01:46 (GATE-03 suspended-course reason) is answered in COORD-S1-TO-S1-BUILD.md release 179 §2: S1-Build takes the proposal into a migration after phase 4 run 4's report is stored, and changes your first test and removes the second in that PR. Keep #2537 as it is; go on to MAINT-06. Signed: COORD-S1
