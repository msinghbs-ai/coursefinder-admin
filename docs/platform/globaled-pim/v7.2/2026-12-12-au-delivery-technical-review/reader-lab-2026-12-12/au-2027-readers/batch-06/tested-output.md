# Tested output · Batch 06

The offline replay imported the real Pilot `aerHeadingSectionRead` and its dependencies from commit `1b4c5c8510ded675b32105a357dc9633ee3821d8`; `aer-table-map.ts` blob `50d86552eef882ef97ecd2f9109b947f025a3216`. Inputs were the current stored `page_text_v1` results whose evidence IDs and SHA-256 values are in [cases.csv](cases.csv). The review repository contains no page bodies.

## ACU AER

| Registration | Current | Trial | Result |
|---|---:|---:|---|
| 089310F | 2 | 3 | Adds only the labelled alternative “successfully completed a Graduate Certificate in Public Health”. Bachelor and bachelor-plus-experience alternatives are unchanged. |
| 111751D | 1 | 1 | Negative control unchanged; its one line already contains the complete alternative set. |

The current provider rule accepts only `Bachelor degree`. Adding `Graduate Certificate` to the same `prior_qualification` kind does not invent a level, score, eligibility rule or default. The stored page is the 2027 international course view. Across current ACU prepared pages, three contain the exact labelled alternative; one is uncovered and is the positive case above.

## Victoria University AER

Ten course bindings (nine distinct evidence hashes) were replayed. The current rule returned 47 rows; the trial returned 23. The 24 removed rows are only the three generic explanatory sentence classes:

- assessment may consider education, work experience, skills and attributes;
- course credit may be available for prior study or work experience;
- postgraduate applications may consider non-academic research/work experience.

All course-specific prior-qualification and work-experience rows returned by the trial were already present in the current output and are byte-for-byte unchanged. Controls:

- 0101340 stays 1 → 1 and proves an Entry requirements-only layout is preserved.
- 064447F changes 3 → 0 because all three current rows are generic prose; the actual research-degree requirement is not expressed by this rule and remains held.
- 075216G changes 6 → 4; the page lacks the normal `/international` address and remains an audience check, not a replay candidate.
- 116633C and 116634B both resolve to evidence `fea9ad53-91ae-47b2-b065-d9dd6b4ccbd4`; the draft does not resolve that identity collision.
- 064447F and 077582C already have pending Layer 4 items and must not receive duplicates.

The cohort exposure check found 164 current VU prepared pages; 66/54/48 contain the respective generic phrases. These counts are not projected rows or admissions.

## Torrens English

Two current missing-English readings on official international pages contain IELTS 6.5 and “no skills band less than 6.0”. Their pinned `8932310b5ecc` results hold with `block_incomplete=true` and `band_range=false`. Pilot main already contains the generic full-stop band-score fix in `20261215010000_cf247_d74_fixes_11dec.sql`. A provider rule would encode an engine-version defect, so none is proposed. Re-read is outside this review.

## Counts

| Measure | Before | After review |
|---|---:|---:|
| Active AER rows | unchanged | unchanged |
| New canonical admissions | 0 | 0 |
| New Layer 4 items | 0 | 0 |
| Saved provider rules | 0 | 0 |
| Review-only configuration drafts | 0 | 2 |
| Paid calls / new captures | 0 | 0 |

The local runner was Node 24.24.0 with built-in TypeScript stripping. It is a pure-function replay, not CI, an authenticated service invocation or production UAT.
