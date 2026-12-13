# COORD-S1 coordination register, 12 Dec to 13 Dec 12:01 (SUPERSEDED)

> **Superseded at 13 Dec 12:21 by [`../INCIDENT-P0-REGISTER.md`](../INCIDENT-P0-REGISTER.md).** Copied from the SS-Pilot project doc `claude/coord-s1-wave-register-2026-12-12.md` (last updated 13 Dec 12:01) on 13 Dec 14:05, as history. Its open items that are still open are carried into the P0 register under "Other open items".

Last updated: Sun 13 Dec 2026 12:01 AEDT. The 12 Dec 07:57 wave tables are superseded. The Engine lane's own history is in `claude/mailbox/s1-build-admission.md`.

## P0: scheduler recovery, lane A (Platform Admin 13 Dec 11:35)

**Approved by the Platform Admin:**
- pause **only** the target `university-evidence-steps`;
- keep every other target running;
- do not reduce `brain.batch_size` globally;
- remediate permanently with the engineering owner (S1-Build, Engine lane);
- register, coordinate and track as P0.

| Step | Owner | Status (12:01) |
|---|---|---|
| Pause `university-evidence-steps` | Platform Admin (Settings › Engine control › Scheduler targets › Pause, with a reason) | **Not paused.** COORD-S1's direct write to `pipeline.rollup_target_controls` was refused twice by the session safety check (11:38, and 11:43 after the Platform Admin's "Yes") and was not retried any other way. The only service route, `security.engine_control_v1`, needs the Platform Admin's signed session |
| Root-cause measurement in `page_moved_proof_v1` | S1-Build | Relayed 11:45; paste prompt given to the Platform Admin 11:43 |
| Design for the six points | S1-Build | Relayed 11:45. Design in its mailbox first |
| Build and release | S1-Build, after the Platform Admin's approval by name in the S1-Build chat | Waiting for design |
| Re-enable progressively after controlled testing | Platform Admin and S1-Build | Not started |

### Baseline and trend

| Measure | 11:36 baseline (1 h) | 11:53 (15 min) |
|---|---|---|
| Lane A runs | 32: 17 succeeded, 14 failed | 8: 3 failed |
| Lane A, successful run time | 105.5 s average | 110.0 s average |
| Consecutive successful lane A runs | – | 1 |
| Pending page_moved | 499 | 502 |
| Pending mapping_incomplete | 64 | 64 |
| Pending calendar_missing | 45 | 45 |

Lane B at baseline: 59 of 60 succeeded, average 42.3 s.

## OD3: AU three-field on-demand delivery (Platform Admin 13 Dec 11:21)

**Registered:**
- a master plan lane row and status log line (admin PR #1966, merged and read back);
- engagement row `ENG-S1-20261213-OD3-REGISTER-RM0`;
- relayed to S1-Build 11:26; S1-Build acknowledged it at 11:40.

### Scope: 53 universities (corrected 12:01)

- SS-PC's 45 are the catalogue's provider type `university`.
- The 8 `university_college` providers are the rest of the 53: Alphacrucis, ACAP, AFTRS, Australian University College of Divinity, Excelsia, Moore College, NIDA and SAE.

### Items

| Item | What | Authority | Status (12:01) |
|---|---|---|---|
| OD3-A | s1939 patch on candidate 0594e95a (now 05c01c2b); rolled-back rehearsal | Preparation: PA 07:16. Release: new approval by name in S1-Build chat | Prepared; tests pass; release waits for the PA |
| OD3-L | Official links, one provider at a time, existing link writer | RULE 0 data; proven means go | Queued |
| OD3-F | 2027 international tuition | Two prepared rows need specific authority; CQU, Torrens and JCU are qualification work | CQU next; two rows wait for PA |
| OD3-I | Dated 2027 intakes, each registration paired with its own proof | As OD3-L | Queued |
| OD3-M | Cohort IDs in and out against the baseline; outcomes kept apart | COORD-S1, read-only | Baseline taken |

### OD3 baseline

| Group | Providers | Courses | All three |
|---|---:|---:|---:|
| Universities (catalogue type university), 11:23 | 45 | 11,794 | 4,825 |
| University colleges, 12:01 | 8 | 282 | 29 |
| **All 53** | **53** | **12,076** | **4,854** |

For the 45 at 11:23:

| Field | Missing | Only missing field |
|---|---:|---:|
| Link | 2,946 | 5 |
| Fee | 5,614 | 1,404 |
| Start | 5,554 | 1,226 |

All AU providers: 4,874 of 25,749 (11:53).

### De-duplication

| Same item seen twice | Ruling |
|---|---|
| S1-Build's 1,322 to 1,430 "queued, no job" pairs; SS-PC's 1,323 skipped records | One item. Never marked filled; each target stays skipped_unresolved |
| COORD-S1's 126 "proved but never judged" intake courses; SS-PC intake-binding.csv | One item. Most proofs belong to sibling courses sharing the URL. Pair per registration |
| JCU calendar | No approved JCU 2027 calendar record; approval through the calendar route |
| Auto-wave, course page cycle, gap controller | Keep running; OD3 takes stored evidence first |
| UniFinder lanes | Their mappings stay theirs |
| P0 and the earlier lane A findings (S1-Build 12 Dec 20:21 onwards) | Same cause, `page_moved_proof_v1`. P0 supersedes the earlier options; `brain.batch_size` stays as it is |

## Waiting on the Platform Admin (at 12:01)

| # | Decision | Since |
|---|---|---|
| 1 | P0: pause `university-evidence-steps` (done 12:12:39) | 11:38 |
| 2 | Paste the S1-Build prompt: P0 design and optional build approval, s1939 release, two fee rows (done) | 11:43 |
| 3 | Fee flip-flop (QUT 096577J, 096565B; SAE 9 courses) | 13 Dec early |
| 4 | Other open items: ANU non-award fees and mis-dated 2026 rows; RMIT "total" wording; UTas 0100808; CDU IELTS gaps; capture routing (Melbourne, La Trobe, Monash); #2165; UNSW add_missing_term; provider-specific paid pause | 12 to 13 Dec |

**Decided:** s1936 (PA, recorded by S1-Build at 11:41). Main is not released; build 8932310b5ecc stays; s1936 stays dormant.

## Log

- 13 Dec 11:26 · OD3 relayed to S1-Build.
- 13 Dec 11:31 · Admin PR #1966 merged (OD3 registered).
- 13 Dec 11:38 · P0 pause attempt refused by the session safety check; not retried.
- 13 Dec 11:40 · S1-Build acknowledged OD3.
- 13 Dec 11:41 · S1-Build: s1939 candidate 05c01c2b ready; s1936 decision recorded.
- 13 Dec 11:43 · P0 pause refused again after the PA's "Yes"; S1-Build paste prompt given to the PA.
- 13 Dec 11:45 · P0 relayed to S1-Build, with the baseline.
- 13 Dec 11:52 · Admin PR #1967 merged (P0 registered).
- 13 Dec 12:01 · OD3 scope corrected to 53 (45 universities plus 8 university colleges).
