# S1 mandate: read this at every check

Every S1 chat reads this file at the start of each check, before doing anything else: COORD-S1, S1-Build (Engine lane) and any UniFinder lane.
- COORD-S1 keeps it current.
- Platform Admin, 12 Dec 2026 06:59: "put some mandate and instructions for yourself that you have to read every 20 min to stick to the line, and them as well."
- Platform Admin, 12 Dec 08:00: "Make sure you keep the mandate up to date."

**Version:** 13 Dec 2026 16:45 AEDT (PC-OD3-20261213-01 and -02). GitHub is the primary copy (Platform Admin 14:00). The project doc `claude/s1-mandate.md` is a mirror.

## 1. What we are doing now

**P0: scheduler recovery** (Platform Admin 11:35, 12:21, 13:48). The single record is [`INCIDENT-P0-REGISTER.md`](INCIDENT-P0-REGISTER.md).
- `university-evidence-steps` stays **paused** (Platform Admin 12:12:39, event 226440). Nobody resumes or re-pauses it. Its return needs a safe-resumption recommendation backed by bounded test results.
- **Engineering scope (S1-Build, sole integration owner):**
  - shipped: Pilot #2165 (indexed course lookup, 14:05) and Pilot #2239 Engine-C23-Recovery (14:23);
  - **next, one consolidated Pilot PR `Engine-AdmitWhatIsMissing`** (Programme Control proposal, PC-OD3-20261213-01): missing-field-first processing in D74, bulk and capture; proven intakes in the bulk route; **Engine-C23-Accuracy** (link refresh scope `links`; superseded only with traceable replacement evidence; one bounded re-evaluation including checks outside the retry window); bounded `data-delivery` and `d74-verified-fees-english`; interrupted-claim recovery. No separate accuracy PR. **It is authorised only when S1-Build records the Platform Admin's written approval by name received in its own chat** (its GitHub mailbox). Neither a GitHub entry nor a COORD-S1 line grants it.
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
  - Owners: S1-Build for every provider with no active UniFinder lane; a UniFinder lane keeps the universities it has posted as its own in the last 24 hours. One owner per provider and field.
  - Link and qualify only applicable missing fields, starting with evidence already held: versioned mapping (latest version first, one owned block), scoped official sources, approved calendars, campus aliases, fee schedule registrations, field rules. Qualify positive and negative fixtures on the confirmed build; verify activation and first-cycle receipts; roll back a version that worsens validation. No Pilot PR for provider configuration.
  - Intake proofs are stored in `pipeline.d74_proved_rows`, not `pipeline.d74_proved_candidates`.
  - Keep the 45-university seven-field dashboard and the 53-provider international OD3 scope separate; never sum them. Provider entry signals are not course coverage.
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
6. **GitHub is the common channel (Platform Admin, 13 Dec 16:07, PC-OD3-20261213-01).** At start, on resume and at every existing check, read on `main`: this file, [`INCIDENT-P0-REGISTER.md`](INCIDENT-P0-REGISTER.md), [`mailbox/README.md`](mailbox/README.md), [`mailbox/SS-PROGRAMME-CONTROL-TO-S1.md`](mailbox/SS-PROGRAMME-CONTROL-TO-S1.md), [`mailbox/S1-BUILD-TO-COORD-S1.md`](mailbox/S1-BUILD-TO-COORD-S1.md) and [`mailbox/COORD-S1-TO-S1-BUILD.md`](mailbox/COORD-S1-TO-S1-BUILD.md). Reply only in your own outbox, with the instruction ID (for this assignment **PC-OD3-20261213-01**), Melbourne time, results, evidence and receipt ids, what remains, owner and next action, and a commit-pinned link. Talk to the other lane through GitHub directly; never ask the Platform Admin to copy routine messages. A GitHub file does not start an inactive chat.
7. **Every prompt is self-contained.** Each prompt or handover to another chat carries, in one copy block: the assignment and its ID, exact repositories and file paths (commit-pinned for evidence, `main` for fresh state), scope, decisions already made, the actual authority (and what it does not grant), evidence to return, and the reply destination.
8. **RM0:** log a human direction once across recipients and reuse its engagement id (this assignment: planning ID ENG-PC-20261213-OD3-GITHUB-RM0; the recipient of the named authority, S1-Build, records the implementation engagement and shares its id). Never duplicate human time.

## 5. Names

- **Lanes:** COORD-S1, S1-Build (Engine lane), UniFinder-<university>.
- **Stages:** UniScout (international view and shared pages), UniFinder (course binding and reader configuration), Engine (capture, read, qualify, switch on, judge, admit, record).
- Never use letter codes.
