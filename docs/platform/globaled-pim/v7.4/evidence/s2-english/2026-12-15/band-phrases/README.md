# English band wording: tests, settings and suggested engine text (S2-English, 15 Dec 2026)

Offline only. Reader code: Pilot #2266 head `f5dc000f6`, read-only. The two SQL readers were rebuilt in a scratch database from the migrations, and every live-body md5 guard in those migrations passed. The setting values are the recorded ones (`rules.sql`), not a live read. Sentences are written for the test; G1 is the VU 042907J page sentence. Nothing here was saved, deployed or opened as a Pilot pull request.

| Setup | As wanted | Held, value missed | Wrong value |
|---|---|---|---|
| #2266 today | 16 | 11 | **10** |
| #2266 with settings A | 19 | 10 | **8** |
| Suggested engine text, settings as today | 24 | 13 | 0 |
| Suggested engine text with settings A | 29 | 8 | 0 |
| Suggested engine text with settings A and B | 37 | 0 | 0 |

37 sentences: 27 IELTS, 10 PTE and TOEFL. On IELTS the TypeScript and SQL readers give the same answer every time. Per sentence: `band-results.csv`.

The 27 existing reader specs give 126 passed and 2 failed with and without the suggested text. The same two tests fail both times (`s1808`, calendar and JSON-LD).

**The fault.** A minimum stated for some bands is applied to all four: "no band below 6.5 in writing" becomes 6.5 everywhere, and "no band below 6.5. Writing must be at least 7.0." loses the 7.0.

| File | Use |
|---|---|
| `band-cases.json` | Sentences and wanted results, for S1-Build's spec |
| `config-values.json` | Settings A (existing keys). Settings B (new key `english.every_band_patterns`) are S2-Reader's `every-band-patterns-staged.json`; the set first kept here was withdrawn on 16 Dec 2026 |
| [`../../2026-12-16/pr2269/`](../../2026-12-16/pr2269/README.md) | The later run on Pilot #2269, with next-line cases |
| `candidate-ts.patch`, `candidate-twin.sql` | Suggested text for both readers; not a migration |
| `on-filled.sql`, `on-filled-output.txt` | How `english.on_filled` treats a row with no bands |
| `run.sh` | Runs everything: `PILOT_ROOT=<#2266 checkout> PGHOST=/tmp PGUSER=postgres bash run.sh` |

**Not covered**
- The wording on the stored pages of the 31 band cases of #2723 has not been tested. Those pages are not in either repository.
- `security.d74_proof_snapshot_v1` needs the same `every` line as `security.ielts_block_rules_v1`. `security.d74_english_proofs_v2` needs the mixed-band refusal that the patch adds to `englishChecks`. Neither was rebuilt here.
- The PTE and TOEFL reader does not have the "scored in the next sentence" guard; it already reads to the end of the line.
- A phrase after a semicolon ("overall 6.5; no sub-band below 6.0") stays held, because the block ends at the semicolon.
