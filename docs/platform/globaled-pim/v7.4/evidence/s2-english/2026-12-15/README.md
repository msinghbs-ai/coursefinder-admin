# S2-English: 43 English acquisition reviews (15 Dec 2026)

Offline review only. No SQL on the platform, no live change, no capture, no spend. Pilot read at `c0267ba15`; Admin baseline `FEEDBACK-ROUTING-PC-V74-2110.csv` plus a read-only check of the 43 register rows (tracking IDs and facts only are published here).

| File | Use |
|---|---|
| `S2-ENGLISH-43-DISPOSITIONS.csv` | One row per tracking ID: reported gap, value layer, class, first failed transition, correction, owner, blocker |
| `english-corrections-staged.json` | Staged corrections, UNSW decision values, engine gaps |
| `policy-inherit-harness.sh`, `policy-inherit-tests.sql`, `cut_functions.py`, `parse-page.mjs` | Regression on disposable local PostgreSQL. Function bodies are cut from the Pilot checkout when it runs |
| `policy-inherit-output.txt` | Result: 15 controls pass, 9 gaps reproduce, 0 errors |
| `S2-ENGLISH-READY-LIST.csv` | Acceptance state of the 43 and the 10 English items Build-Validate reported: what each still needs, and from whom |
| [`band-phrases/`](band-phrases/README.md) | Band wording: test sentences, settings and suggested engine text for Engine-EnglishBandPhrases |
| `score_english_acceptance.py` | Scores an export against the 43 (`--self-test`: 12/12). It closes nothing |

**Run:** `PILOT_ROOT=<read-only Pilot checkout> PGHOST=/tmp PGUSER=postgres bash policy-inherit-harness.sh`. `GAP` means today's fault still reproduces; when a fix lands, that line fails and is turned into a `PASS` check.

**Limits of the proof**
- Functions are the repository's latest bodies, not a live read. `english_test_named_block_v1` is the s1844 body; later edits were read and do not change the score form or the ranges.
- PostgreSQL 16 was used; CI uses 17. Two lookup hashes (countries, fields of study) differ from the manifest. Every English table and function matches.
- The manual-lock trigger was not exercised.
- Whether each approved policy already holds PTE and TOEFL is not recorded in the repository. Export P1 answers it.

## Export needed from S1-Build (read only, derived values)

- **P1, policies:** approved `english_policy` proposals for UNE, Sydney, La Trobe, UniSC, Monash, UNSW and Melbourne: id, url, evidence id, sha256, caveats; per level and test the overall, four bands and quote (300 characters or fewer); named exceptions with their values.
- **P2, courses:** every English row for the 42 CRICOS codes in the disposition file, in the checker's columns, including unverified and withdrawn rows.
- **P3, blocks:** pending Layer 4 English items and manual locks for the same codes; live `english` reader rules `tests`, `on_filled`, `band_detail`, `sources` and `toefl_ibt_range` (global and these providers).
- **P4, one course:** Sydney 007448M's D74 English disposition and proposed value. The 15 Dec list shows `FIELD_ALREADY_FILLED`, which can hide a differing page value when `on_filled` is `hold`.
