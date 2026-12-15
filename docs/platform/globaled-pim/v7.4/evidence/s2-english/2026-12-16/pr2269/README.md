# Pilot #2269 band wording: next-line cases (S2-English, 16 Dec 2026)

Offline only: #2269 read from a read-only checkout, both readers run, the SQL readers rebuilt in a scratch database. The starting SQL bodies match the two md5 guards in the pull request's migration. No save, deployment, platform SQL or Pilot push.

**69 cases:** S2-English 37, S2-Reader 4, and 28 new ones where a band score follows on another line. The new ones include QA3 and QA12 word for word. QA9 is written to QA's description ("genuine uniform 6"), because QA's text for it is not published.

With settings A and S2-Reader's B set (`c73b1d3860c8`):

| Code | As wanted | Held, value missed | Wrong value |
|---|---|---|---|
| `7613938a0` (held by QA) | 50 | 1 | 18 |
| **`0d1fd7d93` (corrected head, pushed 06:45)** | 60 | 2 | **7** |
| `0d1fd7d93` with `suggested-on-0d1fd7d93.patch` | 65 | 2 | 2 |

**On the corrected head**
- QA3, QA12 and QA2 are held, and QA9 reads 6 in every band, in both readers. That holds for the pull request's own QA9 text too.
- **Wrong, PTE and TOEFL next line (X1, X2, X3, X4).** X1 to X3 appear only once the B set is on; X4 is also wrong with today's settings.
- **Wrong, IELTS after an empty line (N2).** Page preparation normally removes empty lines. A page with Windows line ends and an empty item keeps them, and then Writing 7 is read as 6 (`page-check.txt`).
- **Wrong, outside QA's "next line only" limit (N10):** one unrelated line sits between the rule and "Writing 7.0".
- **Wrong, older separate gap (QA7):** two Writing scores that disagree.
- **Held:** R-N1b, a known gap, and K3, an unrelated line about writing workshops in "week 7".

The patch fixes N2 and X1 to X4 and leaves N10 and QA7. `suggested-next-line.patch` was written for the earlier head and is superseded.

**Existing reader specs (28 files):** 132 passed and 2 failed on the corrected head, the same with the patch. The 2 are the `s1808` calendar and JSON-LD tests that also failed here on 15 Dec.

**Not covered:** stored university pages. How many pages the next-line guard would newly hold is not measured. `security.d74_proof_snapshot_v1` and `security.d74_english_proofs_v2` are not rebuilt here.

**Run:** `PILOT_ROOT=<#2269 checkout> PGHOST=/tmp PGUSER=postgres bash run.sh <output folder>`. The B set is read from S2-Reader's file; there is no copy in this folder.
