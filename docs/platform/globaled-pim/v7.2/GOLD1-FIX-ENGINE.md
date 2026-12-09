# gold1-fix engine: stop loops and silent stalls

**Last updated:** 10 Dec 2026 07:10 AEDT · LIVE · COORD helper (build), for COORD
**Approval:** Platform Admin, by name, 9 Dec 2026 about 22:00 AEDT ("gold1-fix engine: stop loops and silent stalls"); item 10 added on his instruction of 22:35 ("this is readers job fix with configuration and if in engine remove or retire it"); re-confirmed 10 Dec 2026 06:15 AEDT ("implement it straight away"). This is the one engine pull request D83 now allows; everything else in GOLD1-FIX stays configuration.
**Pilot:** #2167, branch `coord/gold1-fix-engine-loops` · **Migrations:** `20261214100000` to `20261214100500` (renumbered from `100000`–`100500` because the reader fix, `090000` and `090100`, merged first; bodies unchanged) · **Guards:** `cf-247-gold1-fix-engine-loops-contract` (items 1 to 9), `cf-247-gold1-fix-aer-minimum-rules-contract` (item 10)

Generic engine work only (Rule 0 items 1, 5 and 7). No university, address, course code, pattern, amount, year or phrase is written into code or a migration. Every replaced function is checked against its live body (md5) before it is replaced, and every edit point must be found exactly once.

## What changes

| Item | Problem found on 9 Dec | Change | Migration |
|---|---|---|---|
| 1 D74 pick speed | Picking the next reader jobs took 12 to 38 s against the tick's fixed 15 s cut-off, so the intake and fee/English ticks ended "succeeded" with nothing batched | Both pick functions read the look-back jobs once, keep the existing priority order, run the costly row test last and stop at n. A tick that has work but runs out of time now records `pipeline.d74_tick_stalls`, raises one platform alert per tick per hour and returns `timed_out`. The country scope the old code held is the new list setting `d74.countries` (seeded with today's scope) | `100000` |
| 2 Judge once | 98,944 intake judgements for 46,291 pages in three days: each new reader job was judged again on the same pages | `pipeline.d74_job_judgements` keeps each job's verdict with the inputs it was judged on (mapping state, calendar decisions, reader rules, D74 build and settings). A finished or held job is not picked again until an input changes; a pending official-link re-check still goes first | `100000` |
| 3 Own-site pages | Jobs that carry several universities put other universities' pages into a batch, which D74 then refused | `d74_course_pages_v1` returns only pages on the university's own site; on a host another active university shares, only pages matching the mapping's own address pattern | `100100` |
| 4 Stuck brain items | 1,238 items in state `exception` reached no one; the hourly digest is sent nowhere | `brain_exception_notify_v1` (from the brain tick) surfaces, once an hour, items whose playbook gave up or that are still queued too long: one platform alert per class and one relay to COORD with counts by class and university and the backlog left. New settings `brain.exception_alert_after_minutes` (60) and `brain.exception_alert_batch` (200) | `100200` |
| 5 Superseded stalls | A stall stayed open after a newer run of the same university and template finished | A newer finished non-sandbox run counts as progress; a stall whose run ended while a newer gap is open is closed as `superseded` | `100200` |
| 6 Page re-find | About 2 minutes a course at large universities; exited early on a binding whose link was not the stored page | Checks the active link against the newest stored own page first, stamps the proof on the binding, includes pages tied by `metadata.course_id`, reads hosts, rules, code patterns and registrations once a call | `100300` |
| 7 Stale refusals | The gap controller used a D74 refusal judged on a different page | A D74 reason counts only when it was judged on the page the active link names | `100300` |
| 8 Calendar recorder | Only the newest capture was read; document-host copies were refused | Takes the newest capture that prints every quote, or a named capture of the same source; accepts a calendar document the university's own stored page links to (D84). The year bases (quote, heading, page title) are unchanged | `100400` |
| 9 Held stage class | A held plan stage was classed `plan_gate_failure`, whose test can never pass for it | Classed `stall`; `NO_COURSE_PAGE_PATTERN` stays `plan_gate_failure` | `100400` |
| 10 Grade patterns | The entry minimum list was written in reader code; it read "an overall GPA of 60%" as GPA 6 | The list is removed from `entry-cells.ts`. The readers take two global reader rules (below), read numbers whole and keep the printed scale. With no rule row no minimum is read (a gap, never a wrong value) | `100500` and code |

G1: no new job. G2: the two brain thresholds and the D74 country list are settings; the 15 s cut-off stays a fixed safety margin. G3: no consumer object. Nothing is dropped or deleted. Retires nothing in the component register (the code list is removed in the same change).

## New reader rule keys (item 10)

| Key | Form | Used by |
|---|---|---|
| `aer.minimum_patterns` | one line per pattern, `<scale>=<regex>` (scale: percentage, points, aggregate, gpa, letter or rank; `<scale>/<flags>=` for other flags) | coverage-sweep entry modes; reader container `entry-tables-v1` |
| `aer.grade_scale_patterns` | `percentage=<regex>` or `out_of=<regex>` (first group is N), read right after the number | same |

The values (general wording only) are in the Pilot pull request description and the fixture `tests/fixtures/aer-minimum-rules.mjs`. They are set as global rows with `security.reader_rule_set_v1` after deploy. The reader container then needs a redeploy (workflow Cloudflare reader deploy) to carry the new `entry-cells.ts`.

## New settings

| Key | Value | Used by |
|---|---|---|
| `d74.countries` | the countries D74 has batched (today: one) | `d74_intake_candidates_v1`, `d74_field_candidates_v1` |
| `brain.exception_alert_after_minutes` | 60 | `brain_exception_notify_v1` |
| `brain.exception_alert_batch` | 200 | `brain_exception_notify_v1` |

## Evidence before release

- Rehearsal after renumbering, run 48389432619 (live head `20261214090100`, each file alone, rolled back): all six passed; pick 0.11 s (intakes) and 0.57 s (fees and English) with `100000` applied, against 4 to 8 s for the old functions in the same run.
- First rehearsal (before the reader fix merged), run 48385461622, 10 Dec 2026 06:25 AEDT: all six files passed. With `100000` applied, picking 2 intake jobs took 0.13 s and 2 fee/English jobs 0.37 s (look-back 1 day). The old functions in the same run took about 5.0 s and 4.8 s.
- Earlier rehearsals of the same files: 48294005136 and 48295928075 (9 Dec).
- Local: both guard specs, s32, s42, s57, s120, s980, s616 and 827 tests in the specs that read the changed code pass; `npm run build` passes; migration pre-flight passes above `20261214040500`.

## Live (read back 10 Dec 2026 07:05 AEDT)

- Pilot #2167 merged 07:00:45 AEDT (merge `45a0b7ea`); Deploy on merge and Deployed UAT (targeted) on the merge head passed. Live head `20261214100500`; the six history md5s equal the files (`ad89763b`, `f8b6c850`, `da420a7a`, `7c92b73e`, `d6e4e1aa`, `83188a9e`).
- Every function the files write whole has a live `prosrc` md5 equal to its body in the file (21 of 21); `course_page_refind_v1` `eb7a1ac8` and `gap_decide_v1` `d30d035a` equal the migration's own read-back; the seven edited bodies carry their gold1-fix edits. Settings: `d74.countries` ["AU"], `brain.exception_alert_after_minutes` 60, `brain.exception_alert_batch` 200. G3 75/48 with no drift; active cron 21.
- Live pick time at 10 jobs (the setting), look-back 1 day: `d74_intake_candidates_v1` **0.26 s**, `d74_field_candidates_v1` **0.55 s** (was 12 to 38 s).
- First ticks after deploy: 14 judgements recorded (10 batched, 4 finished), no timed-out tick.
- The two `aer.*` global rules were set at 07:05 with the general wording of the fixture (`reader_rule_set_v1`, rows 227 and 228; values byte-equal to `tests/fixtures/aer-minimum-rules.mjs`), so the coverage-sweep entry modes read minimums with the corrected patterns.
- Still to do (COORD): `d74.intake_lookback_days` back to 7; redeploy the reader container (Cloudflare reader deploy) so it carries the new `entry-cells.ts` (the last deploy, 06:58, was before this merge); re-read the sources named in the Pilot pull request. The first brain notice runs with the brain tick at 07:39 AEDT.

## Alert delivery (checked, not changed)

Platform alerts are written but not sent. 104 alerts wait in `pending` with no delivery attempt (oldest 1 Dec 06:10 AEDT); the last one sent was 26 Nov 22:59 AEDT. The settings are right (`alerts.delivery_enabled` on, `alerts.webhook_enabled` off) and job `platform-alerts` runs every 10 minutes. Nothing collects them: delivery is the Claude scheduled task "Work queue alerts" (`trig_01Eo7QrJXR24e774gNzLUvTi`, hourly at :59 UTC, RECOVERY-RUNBOOK section G), which was switched off at the end of November and was due to be switched on again after s1493 (1 Dec). It is not running: no pending alert has had a delivery attempt since then, and the task does not appear among the scheduled tasks this session can see. The Platform watchdog workflow fails at every run for the same reason. This is not a code fault: switching the scheduled task back on is the fix (the Platform Admin's account). The new brain notice also posts a relay to COORD, so stuck brain items reach COORD even while alert delivery is off.

## After merge

1. Done: live bodies read back and pick times measured (above).
2. COORD sets `d74.intake_lookback_days` back to 7.
3. Done: the two `aer.*` global rules set. COORD redeploys the reader container.
4. Re-read the sources named in the Pilot pull request so the corrected entry rows replace the wrong ones.
