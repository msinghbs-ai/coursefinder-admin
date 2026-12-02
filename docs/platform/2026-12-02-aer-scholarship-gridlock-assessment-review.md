# Review: AER and Scholarship Gridlock Assessment (2 Dec 2026)

- **Date:** 2 Dec 2026, 13:04 AEDT
- **Reviewer:** Claude (S1-RM-Design)
- **Document reviewed:** "AER & Scholarship Gridlock Assessment" (read-only, 2 Dec 2026 about 01:50 UTC)
- **Method:** read-only SQL against production; nothing written
- **Status:** findings for the Platform Admin; two decisions requested (section 5)

## Verdict

Not as written. The numbers mostly hold, but two of the three "smoking guns" are misreads, and the top recommendation for each area would either break standing rules (AER) or target items with nothing to gain (scholarships). Both areas can be unblocked; the levers are different.

## 1. Claim-by-claim check

| Assessment claim | Live check | Verdict |
|---|---|---|
| The AER scheduler idles because Layer 4 is full | Run log: back-pressure off, no refusal, room 800, 0 candidates checked, 500 unchanged. It reads only new or changed pages and there are none. The Layer 4 count is reported, not used as a gate. The 15 reads came from a manual enrichment-plan run. | Wrong cause |
| Layer 4 holds about 1,100 AER items | 1,007 `course_entry_first_read` + 95 `entry_matrix_first_run` pending, oldest 29 Oct; mostly residue of machine declines | Right number, wrong mechanism |
| Machine admission declines 42% | 7,741 is decision rows, repeated on each re-run; about 4,450 distinct items | Overstated |
| AER source discovery dead since 21 Nov | 1,267 of 1,271 no-source providers already requested, 4 never; 897 came back "course pages found" but still show no source | Exhausted, not dead; the break is after discovery |
| 22,251 "directory site" failures are a high-yield fix | Linked to 0 scholarships; 295 distinct aggregator URLs, correctly refused | No yield; clean-up only |
| 2,018 `source_found_unread` is one broken handoff | 916 listing suggestions not accepted, 720 waiting for the candidate reader, 382 waiting for the AI reader | Three separate causes |
| 1,251 `admitted_not_published` is a broken handoff | Publishing checks working as designed: 762 applications closed, 291 no stated award value, 81 both, then citizens-only, newer edition listed, and similar | Not broken; part is a policy decision |
| 8,040 `international_unresolved` | 8,038 at 231 providers | Correct |

## 2. AER: what is holding it up

| What is blocking | Size | What it needs |
|---|---|---|
| One stored page serves several programmes (`gate_incomplete`), plus `identity_unresolved` outcomes | 2,927 declined items; 5,853 course outcomes | A rule for multi-programme pages: admit rows scoped to each programme's own heading or table row |
| Course already has active entry requirements (`active_rows_exist`) | 883 items | Platform Admin decision: machine replacement when a newer read of the same bound page passes every gate |
| Every waiting row fails a row rule (`all_rows_held`) | 527 items | Reader or prompt fix, codified as Boost learnings are |
| Discovery found course pages but the provider still has no entry source | 897 providers | Check why found course pages are not picked up for course-level entry reads |

Lowering the admission bar conflicts with the standing thresholds (0.8 confidence, 8-character quote, zero false positives, never weaken thresholds) and is not needed: fixing shared pages and replacement drains most of the Layer 4 pile at the current bar.

## 3. Scholarships: what is holding it up

1. International eligibility unresolved (8,038 items) is the real gridlock. A ladder is sound; its last rung must stay quote-proven, not inferred. Start with a provider-wide statement on the provider's own page.
2. Admitted but not published (1,251): about 840 closed applications (check the re-read cadence re-opens them for the next round); about 370 have no stated award value (policy decision).
3. Found but unread (2,018): start with the 916 unaccepted listing suggestions and check their dependence on the disabled `scholarship-listing` job; the other 1,102 are reader throughput.
4. Directory sites: mark the 22,251 rows finished so they stop showing as due retries.

## 4. Keep from the assessment

- Alerts for silent queues: a scheduler that keeps running with no reads while Layer 4 is waiting, and coverage states unchanged for more than 7 days (existing `queue_watch` pattern).
- Work finished in substance but retryable in form needs a proper finished state with a reason, not a past-due retry date.

## 5. Decisions requested from the Platform Admin

1. AER: may a newer machine read replace existing entry requirements when every gate passes (883 items)?
2. Scholarships: may scholarships with no stated award value be published as "value not stated" (about 370 items)?

## 6. Next steps

1. The two decisions above.
2. Engineering on the AER shared-page rule (S1-Build).
3. Read-only investigation of the 897 "course pages found, no source" providers and the 916 unaccepted listing suggestions.
4. Close out the 22,251 directory-site rows; add the silent-queue alerts.
