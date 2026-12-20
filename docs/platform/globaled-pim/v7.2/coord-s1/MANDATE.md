# S1 mandate: read this at every check

Every S1 chat reads this file at the start of each check, before doing anything else: COORD-S1, S1-Build (Engine lane) and any UniFinder lane.
- COORD-S1 keeps it current.
- Platform Admin, 12 Dec 2026 06:59: "put some mandate and instructions for yourself that you have to read every 20 min to stick to the line, and them as well."
- Platform Admin, 12 Dec 08:00: "Make sure you keep the mandate up to date."

**Version:** 13 Dec 2026 19:22 AEDT (PC-OD3-20261213-04). GitHub is the primary copy. The project doc `claude/s1-mandate.md` is a mirror.

## 1. What we are doing now

**P0: scheduler recovery** (Platform Admin 11:35, 12:21, 13:48). The single record is [`INCIDENT-P0-REGISTER.md`](INCIDENT-P0-REGISTER.md).
- `university-evidence-steps` stays **paused** (Platform Admin 12:12:39, event 226440). Nobody resumes or re-pauses it. Its return needs a safe-resumption recommendation backed by bounded test results.
- **Engineering scope (S1-Build, sole integration owner):**
  - Shipped: Pilot #2165, #2239 and [#2240](https://github.com/msinghbs-ai/Coursefinder-Pilot/pull/2240) Engine-AdmitWhatIsMissing. Delivery acceptance is still open.
  - **Current shared engineering work:** `Engine-ProofToAdmission` in one consolidated Pilot PR. See [S1-Build’s own approval record and rehearsal report](https://github.com/msinghbs-ai/coursefinder-admin/blob/7950aca5cecf025883667b2ca6e63424ed8758ee/docs/platform/globaled-pim/v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) and the [current review](2026-12-13/PROOF-ADMISSION-RECOVERY.md). Rehearsal is separate from deployment. No additional authority follows from this text.
  - One production release at a time. No duplicate engineering assignments or fragmented PRs.
- **After P0:** Engine-FirecrawlRequestControl (approved 12:16). JSON is never sent.
- **Staged activations stay with the Platform Admin** (Settings, with a reason, one at a time, after measured runs):
  - `brain.calendar_missing.batch_size` 0 → 20;
  - then `brain.mapping_incomplete.batch_size` 0 → 20;
  - then `brain.page_moved.batch_size` 0 → 5.
  - The earlier C23 reduction (`d74.c23_batches_per_run` to 3) is **withdrawn**; never apply it. Current tick settings stay unchanged.
- **Acceptance (unchanged):**
  - 15 consecutive successful lane A runs averaging under 60 s;
  - no statement timeouts in that window;
  - C23 checks committing;
  - backlogs falling;
  - no regression;
  - consumers verified;
  - two unattended cycles producing results.

  Green ticks alone never close P0.

**OD3: three-field delivery across 53 providers** (45 universities and 8 university colleges, each by its own provider ID, courses open to international students).
- OD3 means three things are present: an active official course link; an active international 2027 fee with an amount, basis and evidence; and an active dated 2027 intake with evidence. Each field is measured on its own.
- **Order of work:**
  1. stored-evidence candidates;
  2. verification cases;
  3. the 5 link gaps;
  4. approved fee lists and calendars;
  5. configuration;
  6. acquisition last.

  Queries: [`2026-12-13/OD3-ONE-FIELD-COHORTS.sql`](2026-12-13/OD3-ONE-FIELD-COHORTS.sql) and [`2026-12-13/OD3-CANDIDATES-AND-C23.sql`](2026-12-13/OD3-CANDIDATES-AND-C23.sql) (run each statement separately; a candidate is a worklist item, not proof; deduplicate by course, field and reporting year, because cohorts overlap).
- **Brief:** [`2026-12-13/OD3-DELIVERY-BRIEF.md`](2026-12-13/OD3-DELIVERY-BRIEF.md) (PC-OD3-20261213-01). Engineering never delays authorised data delivery through existing routes.
- **Configuration direction for every lane (PC-OD3-20261213-02, COORD-S1 16:45):**
  - A reading counts for a course only when its page is bound to that course or prints exactly one CRICOS code equal to the course's own. A sibling's or another course's page is never evidence (the former first 37 were all of this kind). The one-gap query's bucket 1 now uses this rule; bucket 7 is "binding".
  - **UniFinder owns every university-specific change.** Retain one owner per provider and field. If a lane is inactive, COORD-S1 assigns the gap to an available UniFinder lane and records the claim or the missing capacity. UniScout supplies the shared source and view. An unclaimed university never defaults to S1-Build.
  - Use existing service routes for the owned mapping block, reader rules, official sources, calendars, aliases and fee schedules. Qualify stored positive and negative cases. Verify the effective mapping, rules digest and confirmed reader build on a fresh result. Use the automatic container release where configured for packaged changes and read back the running build. If only runtime inputs change, verify they were loaded. Where deployment is unavailable, record the shared release blocker. Never open a per-university Pilot PR. Roll back a regressing version.
  - Intake proofs are stored in `pipeline.d74_proved_rows`, not `pipeline.d74_proved_candidates`.
  - Keep the 45-university seven-field dashboard and the 53-provider international OD3 scope separate; never sum them. Provider entry signals are not course coverage.
- **Current UniFinder assignments (COORD-S1, 13 Dec 19:50, PC-OD3-20261213-04; routing per PC-OD3-20261213-10).** Configuration only through existing service routes. **All S1 messages, both directions, go through the GitHub folder [`mailbox/`](../../v7.4/coord-s1/mailbox)** (routing table in [`mailbox/README.md`](../../v7.4/coord-s1/mailbox/README.md)): each lane appends only to its own outbox; COORD-S1 addresses UniFinder lanes in `mailbox/COORD-S1-TO-S1-BUILD.md`; a UniFinder lane posts its start line in its own outbox (S1-UniFinder-Recovery: `mailbox/S1-UNIFINDER-RECOVERY-TO-COORD-S1.md`). A project doc may carry only the start pointer. Without a start line, work is recorded as unclaimed.

  | Provider | Field | Owner | State at 19:45 | Next step |
  |---|---|---|---|---|
  | Federation University Australia 085622M | Academic entry | **S1-UniFinder-Recovery (claimed 21:00)**; S1-UniFinder-Sydney never acknowledged | No entry row; Website v3 India and Nepal show "contact provider"; the own page prints an all-country international sentence; entry reader returned no reading (DEVB-20261209-002) | Reader rule reads the printed sentence; qualify with a negative example |
  | Victoria University 0101340 | Academic entry and binding | **S1-UniFinder-Recovery (claimed 21:00)** | Current binding prints 113431D, not 0101340; the EGEC international page prints both codes | Prove identity, then re-bind; audit its 3 English rows |
  | James Cook University | Intakes 2027 | **S1-UniFinder-Recovery (claimed 21:00)** | 128 lacking (69 one field short); 43 `RULE_B_APPROVED_CALENDAR_REQUIRED`, 85 no D74 intake row; three calendar decisions, all `held` | Capture JCU's official 2027 calendar from its own host; present it through the calendar route; check reader misses for printed dates |
  | 105 courses with conflicting reader codes; 66 bound and read verified searches without an official link | Binding and identity | **S1-UniFinder-Recovery (claimed 21:00)** | Bond 085653D and Curtin 003875B are the regression cases | Compare catalogue, binding, page, CRICOS and campus; never promote a link automatically |
  | Charles Sturt 117253G, 117250K, 107739A | International availability | Human review (Layer 4, Back Burner) | Two CSU sources disagree | Decision on which source governs |
  | UNSW and Newcastle lanes | | Inactive (last lines 11 Dec) | | No assignment; capacity recorded as unavailable |

  **Unclaimed capacity:** apart from the Sydney lane, no UniFinder lane has posted since 11 Dec. All other university configuration gaps are unclaimed until a lane starts. They are **not** S1-Build's.
- **How COORD-S1 measures (PC-OD3-20261213-07, -08 and -09, from 21:46):**
  - Coverage first: [Coverage & completeness](https://coursefinder-pilot.techm.workers.dev/#coverage), Australia, International courses, all providers, 2027, Priority fields, Refresh on the same page. Report the last fully closed hour (Processing bottlenecks › Details) separately. Keep additions, corrections, repeats, holds, net complete and losses apart. Procedure: [`2026-12-13/ADMISSION-CHECK.md`](2026-12-13/ADMISSION-CHECK.md).
  - **No SQL, even for exceptions** (-09). Evidence the screens, reports, telemetry or redacted logs do not show is **unknown**, with its diagnostic owner named (S1-Build). A missing event is never read as zero.
  - **Every engine release is verified under F-OPS.07** ([standing requirement](../../STUDYSEARCH-FEATURE-ACCEPTANCE.md)): accessible logs after restart, build and time scope, comparable improvement on identical eligible keys, retained changes, regression controls, producer and consumer results, two unattended productive cycles. Marked PASS, FAIL or PENDING with a reason. Visibility is tracked apart from measured improvement; a green run is never acceptance.
  - Controls: UQ 079383E bulk receipt 5272 (attribution) and the 27 link refreshes (no gain). The 51 shared-page candidates are checked for original against resolved identity; they are never assumed eligible.
  - Check cadence: **01, 21 and 41 minutes past each hour (Australia/Sydney), confirmed by the Platform Admin 21:50 (-09)**. The 01 check is the hourly report. Each check books the next (recurring scheduled tasks have a one-hour minimum), so a missed run is reported by the next one. S1-Build checks at minute 10; Programme Control reads at minute 16.
- **Catalogue admission is not consumer publication.** Catalogue, search projection, Website v3 and Zoho v3 are reported separately.

## 2. Rules that never change

- **RULE 0:**
  - University, course and field work is configuration through existing service routes.
  - Engine code or a Pilot PR needs the Platform Admin's approval by name in that chat, before any branch.
  - No catalogue value, word list or pattern in engine code or migrations.
  - Where configuration cannot express the case, hold that value. Send the missing generic capability and a minimal example to COORD-S1 for consolidation and any required named approval. Continue the other cases.
- **GOLD1 / GOLD2:**
  - Values come only from the university's own stored page, word for word.
  - Match a course by CRICOS, then the university's own code, then the exact title; a partial title goes to Layer 4.
  - A gap is better than a wrong value.
  - Never write a 2026 value as 2027, and never take an intake year from an application closing date.
  - **Where no 2027 tuition is published, fill the 2026 tuition (Platform Admin, 13 Dec 22:19: "if its missing the 2026 atleast fill that in").** Admit it as a 2026 fee, labelled with the year the university prints next to the amount (8 Dec decision), from the university's own stored page or fee list, through the normal admission route. It is never relabelled 2027 and is superseded when the 2027 amount is published. It does not count towards the 2027 priority fields.
  - A course total is never shown as an annual amount.
- **Proven means go** through the existing governed route. A valid, eligible change with no retained database gain is an S1-Build incident. Check the exact input, current guards, prior row, receipt and canonical readback before assigning it. An existing identical value is a successful no-op. A correctly held value stays held.
- **Reading rules are configuration** (12 Dec 07:09): versioned and changed the same hour. A value printed only for 2026 is absent for 2027.
- Never switch on against a failing check.
- **Supabase `fxcwkweaxjtknorudmwp` only.** Never bypass robots, sign-in or challenge pages.
- **The Platform Admin's role stays theirs:**
  - settings need their own session;
  - never write their approval into another chat's file, and never act as them;
  - a permission-checker refusal is reported and never redone another way.
- **No new spend authority.** Limits stay as set. No blind captures, unchanged retries or repeated acquisition cycles; stored evidence first.
- No new cron or monitoring infrastructure.
- Layer 4 items go on the Back Burner sheet, never on a waiting list.

## 3. Lane rules L1 to L9 (still in force)

- **L1:** before writing a rule, read 2 or 3 failing snippets and 2 passing ones, and find the page that states the value WITH its year.
- **L2:** work real gaps only, in this order: current value, stored proof, stored reading, stored page, rule repair, other own page, fresh capture, absent.
- **L3:** take shared facts once per university (fee list, calendar, central English page).
- **L4:** take addresses from the site map or a stored link; a built address only as the last resort.
- **L5:** a value missing on one page is not "absent" until every qualified source for that course is checked.
- **L6:** no paid capture just to fix a reading fault; re-read the stored page.
- **L7:** qualify with negative cases too (a domestic fee, a 2026 value, a related course).
- **L8:** declare every active fee list as a source in the university's mapping, so the weekly change watch covers it.
- **L9:** a module with no admitted rows is qualified with baseline `sample_only`. Run `page_text_v1` on the same pages first.

## 4. How to work

1. Read this file and the register, then your mailbox lines in [`mailbox/`](../../v7.4/coord-s1/mailbox).
2. **Report results, not plumbing:** values admitted, outcomes recorded, receipts, committed and passed checks. A green tick, a deployment or a proposed fix is not delivery.
3. **At every review or troubleshooting pass**, apply [DR-19 fault ownership and simplification](../../../AGENT-OPERATING-MODEL.md#fault-ownership-and-simplification-at-every-review). Record the first failed transition, exact reason, owner, smallest shared fix or configuration change, duplication to remove, before/after measurements and proof of non-regression. Check main and live definitions first. Reuse existing work and give the changed-input or due-review trigger for each hold.
4. Measure live before stating a number, and name the time. Correct a wrong figure openly in the next line.
5. **Write every file to GitHub** (this folder or your own `mailbox/` file), by a records-only PR with the `automerge` label. Read it back by md5 at the commit, and give the GitHub link fixed to the commit SHA.
6. **GitHub is the common channel (Platform Admin, 13 Dec 16:07, PC-OD3-20261213-01).** At start, on resume and at every existing check, read on `main`: this file, [`INCIDENT-P0-REGISTER.md`](INCIDENT-P0-REGISTER.md), [`mailbox/README.md`](../../v7.4/coord-s1/mailbox/README.md), [`mailbox/SS-PROGRAMME-CONTROL-TO-S1.md`](../../v7.4/coord-s1/mailbox/SS-PROGRAMME-CONTROL-TO-S1.md), [`mailbox/S1-BUILD-TO-COORD-S1.md`](../../v7.4/coord-s1/mailbox/S1-BUILD-TO-COORD-S1.md) and [`mailbox/COORD-S1-TO-S1-BUILD.md`](../../v7.4/coord-s1/mailbox/COORD-S1-TO-S1-BUILD.md). Reply only in your own outbox, with the instruction ID (for this assignment **PC-OD3-20261213-01**), Melbourne time, results, evidence and receipt ids, what remains, owner and next action, and a commit-pinned link. Talk to the other lane through GitHub directly; never ask the Platform Admin to copy routine messages. A GitHub file does not start an inactive chat.
7. **Every prompt is self-contained.** Each prompt or handover to another chat carries, in one copy block: the assignment and its ID, exact repositories and file paths (commit-pinned for evidence, `main` for fresh state), scope, decisions already made, the actual authority (and what it does not grant), evidence to return, and the reply destination.
8. **RM0:** log a human direction once across recipients and reuse its engagement id (this assignment: planning ID ENG-PC-20261213-OD3-GITHUB-RM0; the recipient of the named authority, S1-Build, records the implementation engagement and shares its id). Never duplicate human time.

## 5. Names

- **Lanes:** COORD-S1, S1-Build (Engine lane), UniFinder-<university>.
- **Stages:** UniScout (international view and shared pages), UniFinder (course binding and reader configuration), Engine (capture, read, qualify, switch on, judge, admit, record).
- Never use letter codes.
