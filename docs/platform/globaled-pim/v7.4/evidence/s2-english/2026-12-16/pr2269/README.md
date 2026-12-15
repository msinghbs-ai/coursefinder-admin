# Pilot #2269 band wording: next-line cases (S2-English, 16 Dec 2026)

Offline only: #2269 read from a read-only checkout, both readers run, the SQL readers rebuilt in a scratch database. The starting SQL bodies match the two md5 guards in the pull request's migration. No save, deployment, platform SQL or Pilot push.

**69 cases:** S2-English 37, S2-Reader 4, and 28 new ones where a band score follows on another line. The new ones include QA3 and QA12 word for word. QA9 is written to QA's description ("genuine uniform 6"), because QA's text for it is not published.

With settings A and S2-Reader's B set (`c73b1d3860c8`):

| Code | As wanted | Held, value missed | Wrong value |
|---|---|---|---|
| #2269 `7613938a0` (the head QA held) | 50 | 1 | **18** |
| With `suggested-next-line.patch` | 66 | 2 | **1** |

- **The 18 on the held head** include QA3 and QA12, and the same fault in PTE and TOEFL (X1 to X4). Three of them (QA2, QA7, X4) are also wrong with today's settings; the other 15 appear only once the B set is on.
- **The 1 that remains** is QA7: two Writing scores that disagree. QA recorded it as an older, separate gap.
- **The 2 held** are R-N1b, a known gap, and K3, an unrelated line about writing workshops in "week 7". Neither gives a value.
- **Existing reader specs (28 files):** the same result with and without the patch, 131 passed and 2 failed. The 2 are the `s1808` calendar and JSON-LD tests that also failed here on 15 Dec.

**Not covered:** stored university pages. How many pages the next-line guard would newly hold is not measured. `security.d74_proof_snapshot_v1` and `security.d74_english_proofs_v2` are not rebuilt here.

**Run:** `PILOT_ROOT=<#2269 checkout> PGHOST=/tmp PGUSER=postgres bash run.sh <output folder>`. The B set is read from S2-Reader's file; there is no copy in this folder.
