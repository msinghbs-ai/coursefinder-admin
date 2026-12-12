# University of Canberra · intake reader rehearsal

13 December 2026 AEDT · 0e1532b8-de30-4761-87fe-460684608633 · proposed configuration only

**Result** — UC v13 reads semester, trimester and term rows. It misses Period 1 and ELICOS Module 1–9. The extra patterns recover 12 explicit international campus starts on two courses. All ten distinct course/date combinations are already live as month-labelled records with null campus. **Zero new dates, zero writes.** Do not overwrite or duplicate existing intakes. The benefit is recovering the campus and period on repeat reads.

| CRICOS | Baseline | Proposed | Evidence |
|---|---:|---:|---|
| 049512E Master of Clinical Psychology | 0 | 1 | Bruce, Canberra · 25 January 2027 |
| 059330F English Language Intensive Course for Overseas Students | 0 | 11 | 9 UC College Bruce starts and 2 UC College Acton starts. May and November occur on both campuses. |
| 110293M, 098024D, 114088F, 103874D | 0 | 0 | Domestic-only or unconfirmed rows stay out. |

## Claude integration

1. Run `checks.sql` read-only. Stop on version drift, a different baseline fingerprint from `2cafcc4a525340719642e07e68d21643`, changed aliases, lock, pending decision or evidence drift. Version 13 was latest and active. The live mapping checker passed and all unrelated keys compared equal. Provider alias validation returned without error. The effective alias object was empty.
2. In the existing mapping service trial, replace only the **patterns.intakes** array on a copy of the current mapping with the array in `intakes.patch.json`. The file contains the two existing expressions plus two extra dated patterns. Never submit the fragment as a full mapping. Reconcile other proposed module edits first. Both new expressions require the target year twice and explicit international admission on the same line.
3. `campus-aliases.json` is the proposed value of provider reader rule `intakes.campus_aliases` through the existing reader rule service. Compare all three names and IDs against campus evidence first. UC College Bruce is separate from the university Bruce campus. Each campus is active but its accepts_international flag is null. Never infer eligibility from the alias alone.
4. Hold activation. Trial the raw stored artefacts through the normal qualified container route with existing controls. Both original fields jobs reported international view true. The independent text-only replay returned false for that page-level check, even though the individual lines explicitly say international admissions are open. The check must pass on the new raw run. Preserve the existing view gate. Confirm one canonical outcome per course, campus and period, with a safe reconciliation of unscoped dates and consumer readback. If that is unsupported leave held.

## Evidence and reproducibility

Used Pilot `1b4c5c8510ded675b32105a357dc9633ee3821d8`, coverage-sweep/ondemand.ts readFields and readIntakesV2 and d74-proof.ts intakeChecks. No code changes to Pilot. Stored fields reader build 8932310b5ecc. All 12 proposed dates passed the four printed-date and quote checks. The 140-page table-line replay preserved 182 prior rows and produced 194 total, changes only on the two target courses. This is a table-level regression check, separate from six full prepared-text replays. Seven synthetic checks covered domestic-only, international closed, stale year, mixed years, adjacent-line status, cancellation suffix and duplicate rows. No new captures, paid jobs or service mutations.

Run `tables.sql` for the table-line sample and `fixtures.sql` for the six full prepared texts. Keep exports private. See `results.json` for identifiers, SHA-256, record-level results and view discrepancy. Keep date formats and year sources at current settings. No calendar dates were inferred.
