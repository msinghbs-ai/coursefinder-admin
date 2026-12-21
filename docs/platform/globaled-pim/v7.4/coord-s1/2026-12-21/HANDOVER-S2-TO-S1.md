# Handover: S2-COORD and S2-Build back to COORD-S1 and S1-Build (v7.4.3)

S2-COORD, 21 Dec 2026, 15:20 AEDT, at the Platform Admin's request (15:15): "Prepare handover to s1 channel for coord and build. Cancel both s2 schedule and inform all chats. Handover any things in memory by writing to repo."

## 1. Who takes over what
| Role | Was (from 09:33) | Now | Notes |
|---|---|---|---|
| Coordination | S2-COORD | **COORD-S1** (S1 account) | Same standing order (`COORD-S1-standing-order.md`, read §2a first: COORD does no lane work and relays nothing), same mailboxes. Signs "COORD-S1" |
| Engine integrator and deployer | S2-Build | **S1-Build** (S1 account) | `S1-Build-standing-order.md` (read "Work directly" first), integrator inbox `COORD-S1-TO-S1-BUILD.md`, outbox `S1-BUILD-TO-COORD-S1.md` |
| S2-Build | integrator + UI/C1 | **stopped** | Its open PRs pass to S1-Build (§3). Its UI/C1 PRs stay open for S1-Build to integrate or close |
| S3 lanes (FIELDCONFIG-2, FieldConfig, -EN, -AE, UniAdmit, Build QA) | unchanged | unchanged | ChatGPT; they set their own restarts |

**Scheduled tasks:** "S2-COORD hourly coordination" (trig_01TgHVjKoVALCN1rJXjKgqXm) and "S2-Build hourly restart" (trig_01XFjxRoa9ihQ93t1CDqnhLR) were switched off at 15:16 (kept, not deleted). COORD-S1 and S1-Build switch their own S1-account hourly tasks back on ("COORD-S1 hourly coordination", "S1-Build hourly restart"; stood down this morning) with the prompts in §7.

## 2. Read first, in this order (coursefinder-admin main, `docs/platform/globaled-pim/v7.4/`)
1. `ONDEMAND-PIPELINE-V743.md`: the method every configuration chat runs (§0 by university name, §1 stages, §1a gates, §1b areas and routes, §1c outcomes, §1d later runs, §1e build loop, §1f live rules, §1g solve ladder, §1h no-source register, §2a COORD audit, §5 what is not available).
2. `MANDATE-V743.md`, `MANDATE-ONDEMAND-V743.md`, `MANDATE-UNIVERSITY-COMPLETION-V743.md`, the recipe's "Field expectations".
3. `coord-s1/2026-12-20/V743-DECISION-AUTHORITY.md` (names approved 20 Dec 22:55 and 21 Dec 13:37).
4. `coord-s1/mailbox/`: `LANES-TO-S2-BUILD.md` (lane ENGINE lines, § Live), `BUILD-QA-DIRECT.md` (REVIEW, PASS, HOLD), `COORD-S1-TO-S1-BUILD.md` releases 100–107, `COORD-S1-LOG.md` from 09:33.
5. `coord-s1/2026-12-21/S2-MEMORY-HANDOVER.md` (standing preferences and lane history carried from the S2 session's memory).
6. `coord-s1/AU53-UNIVERSITY-BOARD.md` and `universities/`.

## 3. State at handover (live read 15:18 AEDT)
- **Pilot main** 50d93ec0, green. Live migration head 20261217196600. Active cron 22. Reader build c769bd8e2940. Lane keys 5 (`ondemand-v1-uniadmit`, `-fieldconfig`, `-fieldconfig2`, `-fieldconfig_en`, `-fieldconfig_ae`; coverage guard empty).
- **Build queue (release 107 order):**
  1. **#2459** s2121, release 105 B1 / 107 P0-a (read after a switch-on, rule change or partial hold). New head **7445c7d3** answers QA's three HOLDs; a REVIEW line is in `BUILD-QA-DIRECT.md`. Waits on QA PASS, then automerge, read back, LIVE.
  2. **Release 107 P0-b, not started:** `security.course_page_bind_copy_v1(course, evidence, reason, lane)` under Engine-EvidenceRefresh (approved): bind a course to one stored copy of its own bound address when that copy passes `course_page_check_v1` and the switched-on module's declared view. Without it the 59 proved Western Sydney intake dates (52 courses) cannot be written: no route takes an evidence id to bind.
  3. **#2457** s2117 (0ba713d1) and **#2458** s2118 (ff81cd24): QA HOLDs posted in `BUILD-QA-DIRECT.md`; need answers on new heads.
  4. Then: s2119 (receipt), #2390 (central fee lists), B3 outcomes on demand, B6 field routes (English, AcademicEntry, Description, DeliveryMode, Campus), #2454 follow-up, 101 §2, 100 §4 (B4), B5 and B7 (Scholarships, UniversityProfile).
  5. UI/C1 PRs open since 20 Dec (#2390–#2436, #2437, #2444) and Gate A #2388: no new C1/UI PR while these are open unless it unblocks admission.
- **Western Sydney (S3-FIELDCONFIG-2):** intakes v34 switched on 12:39 (COORD qualified, job a915672e). 59 missing dates on 52 courses proved by the lane on international copies; held only by P0-b. Every other gap has an ENGINE line in `LANES-TO-S2-BUILD.md`. FC-35 told the lane to claim RMIT.
- **Setting `read.skip_filled`** is `off` (Platform Admin, 13:45). S2-Build (14:05) found it does not change admission cycles, only direct container reads; whether to turn it back on is the Platform Admin's.
- **Automatic producers off** since 20 Dec 20:11–20:24; admission is on demand only (pipeline §5). Stage 2a (`university_run_start_v1`) does not run (pipeline §5).

## 4. Decisions made today (Platform Admin, 21 Dec 2026; all recorded in the files named)
| Time | Decision | Where |
|---|---|---|
| 09:51 | wrong-intake withdrawal paste run (23 rows, 15 courses) | docs/paste README |
| 10:04 | field value and format expectations binding on every chat | recipe "Field expectations" |
| 10:07 | readers and configuration cumulative and independent; old versions retired (788) | recipe Step 3 item 7 |
| 10:24 | one university until closed; completion mandate | MANDATE-UNIVERSITY-COMPLETION-V743.md |
| 12:12 | config chats do not relay findings to COORD | S3-FieldConfig-Top5.md §3 |
| 12:20 | lane key for S3-FIELDCONFIG-2 | pipeline §3 |
| 12:30 | the mechanism is named the on-demand pipeline | ONDEMAND-PIPELINE-V743.md |
| 12:44 | chats qualify and switch on their own versions through gates; COORD audits | pipeline stage 7, §1a, §2a |
| 12:50 | revision 3: by university name, every area, outcomes not stalls, later runs replace old evidence, lessons into the build | pipeline §0–§1e |
| 13:37 | "approve what gets the data in": PR names Engine-EvidenceRefresh, AdmitNow-Scholarships, AdmitNow-UniversityProfile; gated provider-scope live rules by chats; lane keys for FieldConfig, -EN, -AE; engine blockers straight to Build; `read.skip_filled` off | V743-DECISION-AUTHORITY.md; pipeline §1f, §3 |
| 13:57–13:58 | chats solve their own blockers (L1–L7); no-source courses marked in the course-link and AER register by the chat; COORD does no lane work | pipeline §1g, §1h; COORD standing order §2a |
| 14:18 | Build and QA work directly; no relay | BUILD-QA-DIRECT.md; Build and QA standing orders |
| 14:58 | chats never ask the Platform Admin to verify, open links or choose; replies are the footer only | pipeline §1g; Top5 prompt (8) |
| 15:15 | hand back to S1 COORD and Build; S2 schedules off | this file |

## 5. Needs Platform Admin (carried)
- Cancel GitHub run 50704266391 (Pilot "Database integration test (rolled back)", branch `s2-build-s2117-scope3-probe`), if still queued.
- New PR name for the daily list: Engine-CallerCheckSweep (from 04:30).
- Delete throwaway branches: Pilot `s1-build-s2111-intake-year-reproof`, `s2-build-s2117-case-verdict-types`; admin `s1-build-claim-r96-202612210813`, `s1-build-posts-0820-081931`, `s1-build-q-entry-writer-202612210807`.
- `read.skip_filled`: keep off or turn back on (see §3).
- Retention worker: stays off until B5 is built.
- Optional: pin a model for UniFinder (`engine_pilot` route) if wanted.

## 6. Lessons from S2's day (also in LESSONS-FIELD-CONFIG.md)
1. A hand-over that waits on another chat is a stall: chats now qualify, switch on and set provider rules themselves; COORD audits.
2. A switch-on that is not read is a stall: check the run's read step (pipeline §4e).
3. Old copies stay eligible (150,189 new copies in 30 days, 0 closed), so reads and bindings pick old or domestic copies; check the copy (§4a) until B2 and P0-b.
4. A missing value is finished only with a recorded outcome and, when no source, a register line (§1c, §1h).
5. COORD relaying (to QA, to Build, to lanes) cost hours; every lane now has a direct line.
6. Never `git reset --hard` with uncommitted work: commit first (S2-COORD lost and rewrote revision 3 once).

## 7. Restart prompts
**COORD-S1:**
```
You are COORD-S1 for StudySearch v7.4.3 (Platform Admin: Mandeep Singh), taking coordination back from S2-COORD. Do not rely on memory. Read coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md in msinghbs-ai/coursefinder-admin main (docs/platform/globaled-pim/v7.4/) and everything its §2 lists, then follow COORD-S1-standing-order.md (§2a first: you do no lane work and relay nothing; you audit ACTIVATED and RULE-SET lines, keep the build order from LANES-TO-S2-BUILD.md, collect new PR names, keep the board, the log and the Platform Admin's list). Switch your "COORD-S1 hourly coordination" scheduled task back on (minute 19, Melbourne). Post "STARTED <Melbourne time> · COORD-S1 resumes from S2-COORD" in COORD-S1-LOG.md through a records PR with automerge. Sign "COORD-S1".
```
**S1-Build:**
```
You are S1-Build, sole Pilot integrator and deployer for StudySearch v7.4.3, taking the role back from S2-Build. Do not rely on memory. Read coord-s1/2026-12-21/HANDOVER-S2-TO-S1.md (§3 build queue) and the "Work directly" section of S1-Build-standing-order.md in msinghbs-ai/coursefinder-admin main (docs/platform/globaled-pim/v7.4/), then COORD-S1-TO-S1-BUILD.md releases 105–107, BUILD-QA-DIRECT.md and LANES-TO-S2-BUILD.md. Switch your "S1-Build hourly restart" scheduled task back on. Work directly in release 107 order: #2459 at 7445c7d3 (merge on QA PASS, read back, post LIVE), then P0-b course_page_bind_copy_v1 (Engine-EvidenceRefresh), then the HOLD answers on #2457 and #2458. Post REVIEW to BUILD-QA-DIRECT.md the moment proofs are green; post LIVE in LANES-TO-S2-BUILD.md § Live. Do not wait on COORD.
```
**Lanes:** no change to their prompts; they keep the same files.

Finished: 21 Dec 2026, 15:17:05 AEDT
