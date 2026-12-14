# AU 2027 readers · Batch 21

**Role:** SS-Programme-Control

**Prepared:** 14 December 2026 21:53 AEDT

**Review baseline:** `ad5fb3d9fb51af75dbe54ec752b35e328160c7ec`

**Pilot pin:** `907fecdfba501c9c0b1deb8e695bea480858d938`; fields reader `8932310b5ecc`

## Material changed blocker

The latest Charles Sturt University (CSU) read exposes one 2027 intake `ROW_SUPERSEDES` result for CRICOS `120702E`, Master of Nursing (Pre-Registration). The candidate is Session 1 on 28 February 2027 from official stored evidence `ea1aec98...49e8`, captured on 3 December 2026 AEDT.

It must **not** replace the current row. The same official course page has newer stored evidence `2b981679...880b`, captured on 12 December 2026 AEDT, and the active canonical row is Session 1 on 1 March 2027. The newer evidence was read by job `056218bc-8ee2-4519-9f07-1e338fb348a9` on the same reader and current rules and returns `FIELD_ALREADY_FILLED`. The apparent replacement is therefore a stale-evidence regression, not a supported configuration delta.

| Check | Result |
|---|---:|
| Candidate `ROW_SUPERSEDES` | 1 |
| Candidate-job filled / target-year negative controls | 1 / 1 |
| Current-row proof on newer evidence | 1 `FIELD_ALREADY_FILLED` |
| Candidate evidence age relative to current evidence | 8 days 16 hours older |
| Active CSU intake mapping | v11, `0dfd11b5...78b6d6` |
| Candidate job mapping | qualified v15, `be56e2ec...d20646` |
| Candidate/current rules SHA equal | yes, `cad68c91...32b39e` |
| Manual locks / open locked updates / open Layer 4 | 0 / 0 / 0 |
| Candidate-job intake receipts | 0 |
| New admissions | 0 |

Qualified v15 is bound to the current intended reader build and its stored qualification names both fees and intakes. That does not make an older evidence artefact eligible to supersede a newer active row. No mapping activation or intake writer service was invoked. The active v11 intake mapping and the 1 March 2027 row remain unchanged.

## Bounded pass

- Fresh active-mapping reads for RMIT, Federation, Western Sydney, UWA, Wollongong, Canberra and Alphacrucis produced only filled rows or existing proof refusals.
- Fresh qualified-mapping reads for ANU, CQU, Curtin, Sydney, Flinders and Murdoch produced only filled rows or existing proof refusals.
- SAE's fee replacement remains the unchanged Batch 17 hold; its later reads do not provide the missing active fee mapping or fee-module qualification.
- The two original CSU older-only intake cases (`075523G` and `103019K`) remain closed with no course-applicable 2027 international intake. This new `120702E` result is a distinct course and does not alter those outcomes.
- No distinct Deakin intake, explicit-deadline, AER, scholarship or course-link route became ready in this bounded window.

## Files

- [config-deltas.json](config-deltas.json) — empty delta sets and the exact stale-evidence hold.
- [tested-output.md](tested-output.md) — positive/negative proof results, evidence ordering and unchanged before/after counts.
- [cases.csv](cases.csv) — exact course, registration, evidence IDs/hashes, mapping pins and decision.
- [checks.sql](checks.sql) — read-only reproducibility queries.
- [COORD-S1.md](COORD-S1.md) — concise Claude handover.
- [CHECKPOINT.csv](CHECKPOINT.csv) — tried, held and next cursors.
- [ENGAGEMENT.md](ENGAGEMENT.md) — scope and no-write record.

All live qualification, activation and canonical writes remain with the authorised integration lane.
