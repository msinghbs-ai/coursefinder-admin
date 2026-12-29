# v7.4.3 to the exit criteria: phases and parallel build lanes (COORD-S1, 25 Dec 2026)

Platform Admin 25 Dec 01:33: "Plan the phases one by one; can multiple chats create code PRs and Build 1 merges it?" Basis: UNTETHER-01 §5 to §8 (approved names Untether-Inventory, Untether-ConfigExtract, Untether-Core, Untether-Equivalence, Untether-Cutover, UI-Untether-Cleanup); MANDATE-V743.md; Pilot CLAUDE.md (Keep Main Green, migration pre-flight, auto-merge).

## 1. Lanes
| Lane | Writes | Merges | Touches only |
|---|---|---|---|
| **S1-Build** (integrator) | migrations, dispatch, cutover, container code it owns | **all PRs** | everything, as integrator |
| **S1-Build-Tests** (author) | offline acceptance specs and fixtures | never | `tests/uat/` specs for MAINT, T, GATE; `tests/fixtures/`; the test register regeneration |
| **S1-Build-UI** (author) | Admin screens for v7.4.3 | never | `src/` screens, `src/guide/`, `docs/UI-MAP.md` regeneration |
| **COORD-S1** | configuration, captures, reviews, releases | records PRs (admin repo) only | database configuration through service routes; admin repo |
| **SS-Programme-Control** | independent acceptance (gate C, exit tests) | never | admin repo acceptance records |

## 2. Rules for author lanes (S1-Build-Tests, S1-Build-UI)
1. Work only on branches named `lane/<lane>/<topic>`; open the PR as a draft with the approved name in the title (for example "Untether-Equivalence: GATE-03 offline case"). Never add the `automerge` or `live-dry-run` label; never merge; never push to main.
2. **No migrations.** A change that needs a database object is written as a proposed SQL file under `tests/fixtures/proposed-sql/` and a QUESTION to S1-Build; S1-Build writes the migration (version numbers must be strictly above main, so only the integrator numbers them).
3. Stay inside the lane's paths (§1). A PR that touches another path is closed by S1-Build and the change moved.
4. Every spec starts with `// Guards: <rule or decision>`; regenerate the test register or UI map in the same PR.
5. Run the affected specs and the governance guards (s42, s57, s120, s557, s980) locally before marking the PR ready.
6. Post READY in `coord-s1/mailbox/LANES-TO-S2-BUILD.md` with the PR number; S1-Build picks it up.

## 3. Integrator duty (S1-Build)
On each READY: rebase on main, run the required checks, review against the release, then mark ready and add `automerge` (and `live-dry-run` for its own migrations). One merge at a time (Keep Main Green: no deployed UAT of main running, the last one passed). Post LIVE. A PR that fails review gets one REVIEW line with what to change.

## 4. Phases
| Phase | Work | Lane | Done when |
|---|---|---|---|
| **4 Equivalence** (now) | re-pin at 24 Dec 2026 07:30:00Z, then phase 4 run 4 and its report into the repo and database (release 162 item 1; run 3 was done 24 Dec 18:15, re-pin a027dbbd; release 179 §1); difference review | S1-Build; COORD-S1 reviews | every difference classed; zero run faults; **SS-Programme-Control accepts gate C** |
| 4 (parallel) | release 148 item 2 remainder: GATE-03, MAINT-06, GATE-01, GATE-05, GATE-04, T04, T06 to T10, T12 to T14, T17 to T20 | **S1-Build-Tests** | all pass on main |
| 4 (parallel) | UI-Untether-Cleanup prepared on a branch: v7.4.3 module navigation, no Layer 2/3, Enrich or Adapter wording, guides | **S1-Build-UI** | PR ready, merged only with or after the cutover |
| Reader | reader build a54dd9609ff0: deploy and canary (needs the Platform Admin's own line), then his confirm | S1-Build; Platform Admin | confirmed build |
| **5 Cutover** | one release: inventory re-run matches; dispatch through CORE; non-core cron off; RETIRE and CONFIG-SOURCE marked retiring (retire_after 14 days); their settings removed; phase 7 guards switched to failing | **S1-Build** | live; first CORE cycle result-bearing |
| 5 (with it) | UI-Untether-Cleanup merged | S1-Build merges S1-Build-UI's PR | screens show only v7.4.3 modules |
| **6 Retire** | after 14 days with no use: the drop paste file for retired objects | S1-Build prepares; Platform Admin runs (drops are never in an applied migration) | inventory clean |
| **7 Guards** | allow-list and literal guards failing on CI and live | S1-Build (in cutover) | guards green |
| **Exit** | two unattended result-bearing CORE cycles measured; blind onboarding on unseen fixture universities by a non-developer; acceptance record | S1-Build measures; SS-Programme-Control (or the Platform Admin) runs the blind test | §8 criteria 1 to 5 pass |

Earliest sign-off: about 14 days after the cutover (phase 6 window).

## 5. Control (Platform Admin, 25 Dec 01:40: "You control these chats with our mandate and gh mailbox")
- COORD-S1 directs every lane through MANDATE-V743.md, this plan and the mailbox; nothing from chat memory.
- **Lane inbox:** `coord-s1/mailbox/COORD-S1-TO-LANES.md`. S1-Build-Tests and S1-Build-UI read it at every check, before their own queue; a line addressed to a lane overrides its queue order. S1-Build keeps its own inbox `COORD-S1-TO-S1-BUILD.md`.
- **Lane outbox:** `coord-s1/mailbox/LANES-TO-S2-BUILD.md` (STARTED, READY, QUESTION, RESULT). COORD-S1 answers every QUESTION within the hour; S1-Build answers REVIEW on the PR.
- **Liveness:** a lane with no line for 90 minutes is listed once in COORD-S1-LOG.md; its work moves to S1-Build if it stays silent for a day.
- On-demand admission (UniAdmit) runs alongside, one university at a time: fees and start dates (track 1), India and Nepal entry (track 2).

**Lane accounts (Platform Admin, 25 Dec 2026 01:46: "Everyone should be s1").** Every lane runs on the S1 account: COORD-S1, S1-Build, S1-Build-Tests and S1-Build-UI. No S2 or S3 chat takes part. (S1 weekly usage resets Monday 3 PM; if it runs low, S1-Build-Tests continues first, S1-Build-UI pauses, and its PR waits for the cutover.)

## 6. Timeline to sign-off (COORD-S1, 25 Dec 2026 14:55; Platform Admin 14:50 "When is it going to finish? Give me pending phases and plans")
| # | Phase | Left | Who | Target |
|---|---|---|---|---|
| 1 | Close phase 4 | read-only line on the 16 review rows; post-run-5 change set and the six drafts (T14, T17, T18, T19, T20, T08 setting); COORD-S1's 19 configuration cases | S1-Build, S1-Build-Tests, COORD-S1 | 25 Dec |
| 2 | Gate C acceptance | independent review of run 5 (27,370 cases, 0 run faults, every difference classed) | **S1-Acceptance** | 26 Dec |
| 3 | Reader build | canary a54dd9609ff0 (approved, admin #5141), then the confirm | S1-Build; COORD-S1 or the Platform Admin | 25–26 Dec |
| 4 | Phase 5 cutover | inventory re-run; one release (dispatch through CORE, non-core cron off, retiring marks, settings removed, guards failing); UI-Untether-Cleanup with it | S1-Build | 27 Dec |
| 5 | Two unattended cycles | result-bearing CORE cycles, database and container time measured | S1-Build | 27–28 Dec |
| 6 | Blind onboarding | a non-developer onboards unseen fixture universities with permitted controls (one source change, one profile change, a rollback, an unsupported layout held) | **S1-Acceptance** or the Platform Admin | 29–30 Dec |
| 7 | Retention window | 14 days, no use of retired objects | all | 27 Dec – 10 Jan |
| 8 | Phase 6 retire | drop paste file prepared by S1-Build, run by the Platform Admin | S1-Build; Platform Admin | ~10 Jan |
| 9 | Exit sign-off | inventory clean; §8 criteria 1 to 5 | **S1-Acceptance** | ~10–11 Jan |

**Independent acceptance lane (decision, COORD-S1):** **S1-Acceptance**, a fresh S1 chat that never builds, configures or admits. It reviews only from the repository and the live system (read-only) and records verdicts in `coord-s1/acceptance/`. Its inbox: `coord-s1/mailbox/COORD-S1-TO-ACCEPTANCE.md`. It replaces SS-Programme-Control for gate C, the blind onboarding test and exit sign-off (all lanes on S1, Platform Admin 25 Dec 01:46). Its verdict is its own; COORD-S1 and S1-Build do not edit it.

## Amendment, 28 Dec 2026, 01:11 AEDT: the cutover runs in steps (Platform Admin, 28 Dec 2026, 01:11)
- Phase 5 (switch) runs one reading family at a time, not as one release. Step 1 is the fee-list reader for four proved lists (ACU, Charles Sturt on-campus, NIDA, Newcastle undergraduate), earliest 30 December. Every other list and family stays on today's reader until its own step, each with its own proof, S1-Acceptance clearance and rollback.
- Phase 6 retires only what a finished step has replaced; `fee-schedule-etl` stays while it holds the dispatcher (release 322 §2). Exit items 3 and 4 are signed after the last step.
- Approval: V743-DECISION-AUTHORITY.md, same time.
Signed: COORD-S1

## Amendment, 29 Dec 2026, 18:29 AEDT: a second build lane (COORD-S1; Platform Admin 18:27 "I want to fasten up the build")
- **S1-Build-2** is an author lane beside S1-Build-Tests and S1-Build-UI. It writes general engine changes, migration files included, as drafts; S1-Build numbers, merges and deploys. This changes §2 rule 2 for this lane only. Standing order: `coord-s1/S1-BUILD-2-STANDING-ORDER.md`.
- Its hourly run is scheduled at :38, first at 19:38 on 29 December.
- Not in force: making S1-Build's :44 run a second work run. It waits for the Platform Admin's own yes (release 428 §3).
Signed: COORD-S1
