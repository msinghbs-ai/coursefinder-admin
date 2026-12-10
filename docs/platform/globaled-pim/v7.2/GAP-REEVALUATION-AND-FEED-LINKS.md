# Gap re-evaluation and feed-proven links (Pilot PR G, E-3)

- **Approved by name:** Platform Admin, 10 Dec 2026 15:28 AEDT (RULE 0), relayed in COORD-20261210-1530-APPROVED-E1E3.
- **Owner:** S2-Build.
- **Status:** built and rehearsed (migration `20261214160000`, rolled-back rehearsal run 48476004856).

## (a) Gap re-evaluation

### Problem (10 Dec 2026)

- 2,268 gaps were open.
- 1,468 of them were brain items that gave up (`pipeline.brain_gap_progress` state `exception`). They stayed given up even when their cause changed.
- 195 had been solved by their playbook, but the gap stayed open.
- A plain requeue would have failed again at once, because each step counted every earlier attempt and its wait timer from the start.

### Change (no new job; it runs inside the hourly brain tick)

**Cause change.** `security.gap_cause_changed_at_v1(provider, module)` gives the latest change to what a gap depends on:

- the university's mapping versions, qualifications and active modules;
- its calendar decisions and intake calendar sources;
- the reader rules for the gap's module (the university's own, its country's and global);
- the confirmed reader build.

**The run.** `security.gap_reevaluate_v1`, called by `security.brain_tick_v1` with up to `brain.reevaluate_batch` items (a new setting, 50):

- closes an open gap whose playbook solved it;
- requeues a given-up item whose cause changed after it gave up, or after its last requeue: progress goes back to `queued`, to run now;
- records every action as a receipt in the existing recovery action ledger (rule `gap_reevaluate`), with its reverse.

**Counting after a requeue.** The playbook steps count from the latest requeue (guarded edits of `brain_tick_v1` and `brain_governed_classes_v1`):

- attempts against `max_attempts`;
- the wait timer;
- earlier advances, so the item starts again from its first step.

Each attempt keeps its running number, so the unique attempt index is unchanged.

**Not closed for being quiet.** A gap is never closed only because its cause went quiet. The playbook decides, through its existing actions.

**Effect.** The rehearsal found that every given-up item's cause has changed since it gave up (a build was confirmed and rules were set on 10 Dec). So the first runs requeue up to 50 an hour, oldest first, until all 1,468 have run their playbook once more. Some playbook steps are paid actions, such as a page-moved map. These stay under the toolset limits and settings that apply to scheduled work.

## (b) Feed-proven links (Mandate M2)

### Problem

`security.official_link_admit_v1` admitted a course's official link only from stored pages captured for that course. A university's own data feed proves a course by its printed CRICOS code but was never used. For example, La Trobe's 205 stored `/courses/data/<year>/international/...` copies are captured for the university, not the course.

### Change (runs after official_link_admit_v1, in the same official-link-admit target)

`security.feed_link_admit_v1` admits a course's official link from any own-site stored copy captured for the university when all of these hold:

- the copy's `page_text_v1` reading on the same bytes prints exactly one CRICOS code;
- exactly one active course of the university holds that code;
- the course has no active official link yet;
- the copy is on the university's own host and is not a domestic address.

**The link address:**

- **A page:** if the copy has a title or headings, the link is the copy's own address.
- **A data copy:** if the copy has no title and no headings, the link is made by the university's reader rule `all.feed_page_template` (`[pattern, replacement]`, applied to the address without its query string). The rule is registered with no value; COORD sets it per university. The result must stay on the university's own host and must not be domestic.
- **A data copy with no rule** attaches nothing. It stays a gap; a data address is never used as the link.

**Bounded scan.** Each run checks only new readings, oldest first, `batch.feed_link_scan` at a time (a new setting, 500). It resumes from `pipeline.feed_link_scan_state`. A new index, `reader_job_results_route_recorded_idx`, keeps each run short. The rehearsal checked 5,000 readings and would have admitted 5 links.

**Records.** Every link is logged (`pilot_write_v1`, basis `feed_cricos_code`, with its evidence) and is reversible. Title-only matches from these copies are not used, because a listing page could match.

## Open question to S2 COORD (S2BUILD-20261210-1606)

Should the link for a data copy be the data address itself, or a human course page made by a per-university rule? Built as the rule (option 2) unless S2 COORD says otherwise.

## Guards

- `tests/uat/cf-247-gap-reevaluation-feed-links-contract.spec.mjs` (3 tests).
- The existing `s1831` (official link admit) and gold1-fix engine loop specs still pass.
- Central guards: `s42`, `s32`, `s57`, `s980`.
