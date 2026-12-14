# COORD-S1 handover — Batch 21

## Hold the stale CSU intake replacement

CSU job `fb5a7170-4c41-4627-a306-d0dbff4f0e93` on reader `8932310b5ecc` and qualified mapping v15 (`be56e2ec...d20646`) returns one intake `ROW_SUPERSEDES` for CRICOS `120702E`: Session 1 on 28 February 2027 from evidence `ea1aec98...49e8` / `5b8c2071...65b`.

Do **not** activate CSU intake mapping v15 or invoke `security.d74_intake_batch_v1` for this job. The candidate evidence was captured on 3 December AEDT. The current active row is Session 1 on 1 March 2027 and cites newer evidence from the same official course URL, `2b981679...880b` / `6dd14896...8f5`, captured on 12 December AEDT. Current-evidence job `056218bc-8ee2-4519-9f07-1e338fb348a9`, on the same reader and rules SHA, returns that row as `FIELD_ALREADY_FILLED`.

Identity, registration and the usual protection gates pass; candidate-job receipts are zero. The hold is solely evidence succession: an older artefact must not supersede the newer active value. Active CSU intakes remain on mapping v11 (`0dfd11b5...78b6d6`).

Reconsider only after an official stored capture newer than 12 December 2026 proves a different course-applicable 2027 date. Then rerun the proof, evidence ordering, active mapping, rules, protection and receipt checks before any authorised integration.

The original two CSU older-only intake cases remain unchanged and closed; `120702E` is a distinct course.

New admissions: **0**.
