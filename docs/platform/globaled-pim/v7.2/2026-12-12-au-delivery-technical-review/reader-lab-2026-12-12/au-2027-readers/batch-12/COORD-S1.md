# COORD-S1 handover · Batch 12

## Integrate one configuration draft only

Australian National University (`e47a940d-186f-4a17-bb22-2b794b73248c`, CRICOS `00120C`) supports one review-only provider reader rule:

- field: `all`
- key: `course_page_preference`
- exact value: use [config-deltas.json](config-deltas.json)
- active mapping: v14, SHA-256 `eb0075f94b3cccc31598556b9a95cb064598522fff534a44b3270bebffb3d97f`
- mapping qualified reader build: `904a50366d00`
- value MD5: `5d1d3430819b34d09f7766622ef8302b`
- value SHA-256: `0c100ed90e17228e511db5ac8b5f6a0a371d394fbb700b46325a6c47a2f63120`

The value passed the live validator. Read-only replay of the pinned consumer gives 17 exact single preferences and 17 projected `would_rebind` results. Both page editions uniquely prove the same active CRICOS course. Every target page is already an active official link and has current stored evidence plus D74 reporting-year 2027 intake proof.

## Required recheck immediately before integration

1. Branch, Pilot, Rule 0 and s1882 migration pins are unchanged.
2. ANU mapping v14 remains the active mapping; do not substitute later qualified v17 without separate review.
3. No provider `all.course_page_preference` rule has appeared. If one exists, merge deliberately and revalidate; do not overwrite it.
4. Registration `00120C`, all 17 course registrations, target links, evidence IDs/hashes and 34 target-year proof rows still match.
5. Re-count manual locks, refusals/blocks, open official-link Layer 4 items and re-find receipts.
6. Apply only the exact 17-code allowlist through `security.reader_rule_set_v1` in the authorised configuration lane.
7. After rule integration, run `security.course_page_refind_v1(..., false, ...)` for each of the 17. Require 17 `would_rebind`, the expected target URLs and no conflict/ambiguity before seeking separate authority for any live re-point.

## Do not integrate or invoke

- Do not replace the allowlist with the broad ANU `/2027/program/` pattern.
- Do not add the three stored-only taught targets or any research, exchange, non-award, flexible-double or global-summer program.
- Do not invoke the re-find with `p_apply=true` under this handover.
- Do not admit the 34 intake proofs or infer fees, deadlines, English, eligibility or another field from them.
- Do not touch Layer 4, CI, schedules, settings, maintenance or consumer APIs.
- Do not add the held UniSQ no-op rule.

New admissions in this batch: **0**.

