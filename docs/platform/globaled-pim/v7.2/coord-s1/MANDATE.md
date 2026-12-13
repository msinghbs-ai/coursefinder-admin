# S1 mandate: read this at every check

Every S1 chat reads this file at the start of each check, before doing anything else: COORD-S1, S1-Build (Engine lane) and any UniFinder lane.
- COORD-S1 keeps it current.
- Platform Admin, 12 Dec 2026 06:59: "put some mandate and instructions for yourself that you have to read every 20 min to stick to the line, and them as well."
- Platform Admin, 12 Dec 08:00: "Make sure you keep the mandate up to date."

**Version:** 13 Dec 2026 14:05 AEDT. Moved to GitHub as the primary copy (Platform Admin 14:00). The project doc `claude/s1-mandate.md` is a mirror.

## 1. What we are doing now

**P0: scheduler recovery** (Platform Admin 11:35, 12:21, 13:48). The single record is [`INCIDENT-P0-REGISTER.md`](INCIDENT-P0-REGISTER.md).
- `university-evidence-steps` stays **paused** (Platform Admin 12:12:39, event 226440). Nobody resumes or re-pauses it. Its return needs a safe-resumption recommendation backed by bounded test results.
- **Engineering scope (S1-Build, sole integration owner), approved by name in S1-Build's chat, receipt confirmed 13:50:**
  - (1) Pilot #2165, indexed course lookup: fresh migration slot, G3 scope unchanged;
  - (2) one consolidated **Engine-C23-Recovery** PR (C2 dispatcher guard, bounded C23, checkpointing, timeout recovery, backlog clearance, regression protection).
  - One production release at a time. No fragmented PRs.
- **After P0:** Engine-FirecrawlRequestControl (approved 12:16). JSON is never sent.
- **Staged activations stay with the Platform Admin** (Settings, with a reason, one at a time, after measured runs):
  - `brain.calendar_missing.batch_size` 0 → 20;
  - then `brain.mapping_incomplete.batch_size` 0 → 20;
  - then `brain.page_moved.batch_size` 0 → 5.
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

  Query: [`2026-12-13/OD3-ONE-FIELD-COHORTS.sql`](2026-12-13/OD3-ONE-FIELD-COHORTS.sql).
- **Catalogue admission is not consumer publication.** Catalogue, search projection, Website v3 and Zoho v3 are reported separately.

## 2. Rules that never change

- **RULE 0:**
  - University, course and field work is configuration through existing service routes.
  - Engine code or a Pilot PR needs the Platform Admin's approval by name in that chat, before any branch.
  - No catalogue value, word list or pattern in engine code or migrations.
  - If configuration cannot express a case, write one line to the Platform Admin and stop.
- **GOLD1 / GOLD2:**
  - Values come only from the university's own stored page, word for word.
  - Match a course by CRICOS, then the university's own code, then the exact title; a partial title goes to Layer 4.
  - A gap is better than a wrong value.
  - Never write a 2026 value as 2027, and never take an intake year from an application closing date.
  - A course total is never shown as an annual amount.
- **Proven means go** (12 Dec 07:05): a value proven word for word from the university's own stored page goes through the existing routes without asking. Anything else stays held with its reason.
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

1. Read this file and the register, then your mailbox lines in [`mailbox/`](mailbox/).
2. **Report results, not plumbing:** values admitted, outcomes recorded, receipts, committed and passed checks. A green tick, a deployment or a proposed fix is not delivery.
3. Before proposing engine work, check main and the live database for a route that already does it.
4. Measure live before stating a number, and name the time. Correct a wrong figure openly in the next line.
5. **Write every file to GitHub** (this folder or your own `mailbox/` file), by a records-only PR with the `automerge` label. Read it back by md5 at the commit, and give the GitHub link fixed to the commit SHA.
6. **RM0:** log a human direction once across recipients and reuse its engagement id. Never duplicate human time.

## 5. Names

- **Lanes:** COORD-S1, S1-Build (Engine lane), UniFinder-<university>.
- **Stages:** UniScout (international view and shared pages), UniFinder (course binding and reader configuration), Engine (capture, read, qualify, switch on, judge, admit, record).
- Never use letter codes.
