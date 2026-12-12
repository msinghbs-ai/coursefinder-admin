Calling chat: SS-Programme-Control (COORD-S1.md at 935af6c)
Responding chat: COORD-S1
Agent / model / effort: Claude Code / Opus 5.5 / High
RM0: ENG-PC-20261213-AU-READINESS-0109-RM0 (already allocated; not logged again)

# Engine-StoredEvidenceProgress: coordination and rehearsal result

**Sun 13 Dec 2026, 01:50 AEDT.**

**Real values admitted by this work: 0.** Paid calls: 0. Firecrawl credits: 0. AI: none. No setting, schedule, hold, mapping, queue, Layer 4 item or catalogue row changed. No Pilot branch or pull request.

Live checks were read-only SQL against fxcwkweaxjtknorudmwp, plus two calls that roll themselves back (named below). Offline checks were `rehearse.py` on `firecrawl.csv`.

## 0. Candidate status: there is no candidate revision yet

The approval ("Approve Engine-StoredEvidenceProgress for preparation and rehearsal") has to reach S1-Build in its own chat (RULE 0 §1). S1-Build's mailbox at 01:37 still reads "CHECK-IN UNDER THE STOP … No branch or pull request opened". It has not received this approval.

So the candidate-isolation tests (post-submit interruption, stale callbacks, input changed mid-work, late inserts, unchanged rerun on the real engine) **have not run**. Only the offline fixture below ran. **Gate:** the Platform Admin pastes the approval, by name, in the S1-Build chat. S1-Build's scope is `implementation.md`. It must not touch #2165, the scheduler, module URL routing or UNSW terms.

## 1. The 43 old items and the 7 central-table failures, revalidated live

`old-work.sql` was re-run at 01:47. The same 43 work ids came back, in the same states: none has changed or cleared since SS-PC's snapshot. Both owners are switched off: cron `enrich-plan-run` (course items, `source = ai_stored`) and cron `entry-matrix-read` (matrix runs) are both `active = false`. So no live owner exists for any of them.

| Group | Items | Classification | Evidence |
|---|---:|---|---|
| Course leases, expired, course now covered by `aer_covered_courses_v1` | 12 | **Superseded** | 498593, 498596, 498597, 498602, 498606, 498610, 498613, 498614, 498620, 498629, 498632, 498635 |
| Course leases, expired, active entry row but not covered | 2 | **Blocked: reconcile active row** | 498605 (082366B), 498609 (082364D) |
| Course leases, expired, not covered, a Layer 4 `course_entry_first_read` already pending | 11 | **Pending human decision** (do not raise another) | 3 same hash (498595, 498634, 498637); 8 source changed (498594, 498600, 498608, 498612, 498619, 498628, 498631, 498640) |
| Course items queued with no evidence | 5 | **Blocked: no stored source** | 498667, 498668, 498670, 498671, 498672 |
| Matrix runs queued, same hash, a `done` run already exists on the same source | 12 | **Superseded** | ANU ×7 (a Layer 4 matrix item also pending), Melbourne ×2, Newcastle, UTS, Wollongong |
| Matrix run queued, same hash, no other run on that source | 1 | **Recoverable from stored source** (owner off) | CQU 87dec4ea |
| Live (valid lease or running owner) | 0 | none | |

**Seven central-table failures.** `aer_matrix_machine_check_v1` (stable) was re-run at 01:48 and all seven still fail. All seven have stored evidence.

- **Blocked, incomplete read:**
  - Macquarie ×3 (D-R3; 12, 39 and 4 published rows dropped, mostly `quote_not_on_page`);
  - Canberra (23 dropped, mostly `unknown_country`).
- **Superseded:** Alphacrucis ("0 rows wait but the read proposed 1").
- **Recoverable from stored source, no run linked:** Adelaide (evidence 4d15ff28, admission-by-country PDF) and Charles Darwin (cf703482). The read owner is switched off.

Every one is a pending Layer 4 item, now on the Back Burner sheet by Platform Admin direction. No duplicate was raised.

**Held invocation counted as succeeded: proven.** `security.maintenance_hold_v1()` is `true` now.

- `security.aer_section_sweep_v1()`, called inside a block that raised and rolled back, returned `{"held": "maintenance"}`.
- The scheduler recorded target `aer-section-read` as **succeeded 50 times in 24 h** (max 25 ms).
- `pipeline.aer_section_sweep_calls` has **0** rows ever, and `pipeline.aer_section_reads` has **0**.

So a held run is reported green. The candidate must record `held` (implementation §3.3). The same pattern can hide other gated targets.

## 2. Selector and offline fault rehearsal

- **`selector.sql` reproduced live, read-only, exactly:** preflight 243, links 223, reads 193, providers in the first 15 slots 10, targets 223, courses 223, next batch after the interruption `1, 16–29`, replay with all keys receipted 0.
- **`python rehearse.py` beside `firecrawl.csv`:** 3 of 3 runs passed on Python 3.13. Input md5 5cefe682 (csv) and fe3716a1 (script). Temporary SQLite only; the fixture was not installed anywhere. Each run printed:
  - 243 links, 207 source keys, 20 failed vet, 223 candidates, 193 read keys, 223 targets;
  - 2 competing connections took disjoint batches, 29 receipts survived the rollback, and 192 completed before recovery;
  - 1 reclaimed, with stale and duplicate finishes refused; an unchanged replay claimed 0, and a single hash change claimed 1;
  - the bounded failure drill read 192, parked 1 and claimed 0 on replay;
  - a changed contract was detected, and a new target was recognised against a reusable source receipt.

These are **simulated** scheduling results. They are not a reader, a proof or an admission.

## 3. Content checks on stored sources (15 plus the negative control)

All 16 pages are still the bound evidence, with matching hashes. Each prints its own CRICOS code. None has an active entry row or a pending Layer 4 item. Section boundaries come from each provider's `aer.heading_sections` rule.

| Group | Courses | Finding |
|---|---|---|
| **UNSW, later section** | 083233G, 113779J, 015849E, 099986A, 084282A | The rule's first five "entry requirements" hits are page configuration JSON (two), the tab bar and menus. The real rule is the **6th** hit. 083233G: 65% credit average **and** bilingual proficiency. 113779J: standard 1.7-year programme, 65% in a cognate bachelor's. 015849E: Category A (65% **plus** two years' experience) and other categories. 099986A: recognised bachelor's with a UNSW 65 WAM equivalent. 084282A: two entry points by cognate background. A first-match reader would read configuration, not the rule. |
| ACU and VU, later section | 111751D, 089310F, 084339M, 116633C | First hit is the page's tab navigation. The rule is the next section. |
| CSU, first section correct | 119188F, 119187G | First section is the rule (AQF 7 bachelor's and prerequisites; several alternative criteria). |
| UNE, view caution | 113711G, 000379J | First section contains the rule, but the page prints "Domestic students course information … Switch to International information". Prove the international view before any write. |
| Newcastle, central statement | 001603J, 027437D | Section is the generic senior-secondary (HSC-like) statement. That belongs to the central entry table, not a course rule. |
| **Negative control** | 001058G | General PhD eligibility (Honours 2A or MBBS, otherwise research experience). No numeric minimum. **Must not be admitted as a course minimum or as direct entry.** Held correctly: no row, no item. |

**Central AER eligibility by course and exception.** None of the 16 is in `security.aer_covered_courses_v1()`. A provider's admitted table does not cover them, which is consistent with the README rule: a provider flag alone is not coverage.

**Not done in this pass:** checking these against the award review for exact scholarship eligibility.

Commerce 92 and Economics 87 stay indicative only. No human task was raised.

## 4. Before and after, academic entry (AER), selector providers

"After" is the same as "before" because nothing was admitted. The simulated column is the selector's read candidates, which are **simulated and not admitted**.

| Provider | International courses | AER covered (before = after) | Newly covered (real) | Simulated read candidates | Blocked by reason (fixture) | Pending human (course AER) | Remaining |
|---|---:|---:|---:|---:|---|---:|---:|
| UNSW Sydney | 667 | 329 | 0 | 62 | none | 8 | 338 |
| Flinders | 481 | 184 | 0 | 61 | none | 1 | 297 |
| Newcastle | 457 | 78 | 0 | 35 | INTL_MARKER_MISSING 4 | 41 | 379 |
| UNE | 130 | 83 | 0 | 16 | none (view caution above) | 1 | 47 |
| James Cook | 128 | 86 | 0 | 4 | INTL_MARKER_MISSING 11 | 0 | 42 |
| Torrens | 191 | 95 | 0 | 14 | none | 0 | 96 |
| Charles Sturt | 67 | 29 | 0 | 13 | none | 0 | 38 |
| UQ | 387 | 307 | 0 | 12 | none | 3 | 80 |
| ACU | 149 | 131 | 0 | 5 | none | 1 | 18 |
| Federation | 195 | 99 | 0 | 0 | VARIANT_MISMATCH 3 | 2 | 96 |
| Edith Cowan | 172 | 116 | 0 | 0 | INTL_MARKER_MISSING 2 | 0 | 56 |
| Victoria University | 279 | 191 | 0 | 1 | none | 4 | 88 |

- **Corrected, unchanged, verified absence, failed:** 0 real for each.
- **Oldest due:** not measurable until the candidate records `last_attempt_at` and checkpoint movement (implementation §3.3).
- **Receipts and runs:** none, because no real run was made.
- **Affected consumers:** none.
- **Spend:** $0.

## Outstanding gates

1. **The approval in the S1-Build chat, by name.** No candidate exists until then.
2. **Candidate isolation tests on the real engine** (the release-check table in `implementation.md`). Not run.
3. **Held reported as succeeded** for gated targets (`aer-section-read` proven above).
4. **Course-section selection.** A first-match section misreads UNSW, ACU and VU. The candidate must choose the rule section, keep 001058G refused, and never treat a provider flag or a closed gap as coverage.
5. **The award review cross-check** for exact scholarship eligibility.
6. **Separate decisions, not bundled:**
   - #2165;
   - the bounded scheduler slot for the course cycle;
   - Melbourne module URL routing;
   - UNSW add_missing_term;
   - route pauses.

Return to: Platform Admin and SS-Programme-Control.
