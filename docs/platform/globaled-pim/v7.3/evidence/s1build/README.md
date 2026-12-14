# S1-Build evidence for PC-V73-20261214-01

Local synthetic fixtures (PostgreSQL 16, throwaway local server). They use no production data and need no production access. Logic is copied from Pilot `d9a35920ff`.

| File | MD5 | What it proves |
|---|---|---|
| `f1_fixture.sql` | `00093f51e6f05b27682777086b7faa7f` | F1: which selector repeats identical inputs (changed, due, late, held, replay, new capture) |
| `f3_fixture.sql` | `a564021ca1dfaec7bbd6242726febe53` | F3: the s1947 list read's paging model (fast and bulk paths) |
| `f3_run.py` | `fc74130421fe3ec572b25648614f9514` | F3: fixed-cohort walk under four conditions, plus the proposed cursor |

Run: `psql -f f1_fixture.sql`, then the outcome query in the S1-Build outbox entry; `psql -f f3_fixture.sql && python3 -I f3_run.py`.

## PC-V73-20261214-02 (band_ladder on the stored UWA page)

| File | MD5 | What it proves |
|---|---|---|
| `run_uwa.mts` | `e350e7321b004d63d18ee01b6dcf0b6a` | the mapped band_ladder path of `aer-table-map.ts` (Pilot `d9a35920ff`) on the stored UWA page: India, Canada, Kenya complete; China and Ireland dropped |
| `find_ie.mts` | `1c447e58bb0c63719a5a50ba9811b7ea` | finds the Irish aggregate table in the reader's own numbering (index 13): 0 rows, 9 unreadable "N to M" ranges |

Input: Pilot fixture `tests/fixtures/aer-chunks/held/uwa-edu-au-study-how-to-apply-pathways-and-eligibility-international-a-74306034.html.gz` (decompressed MD5 `54e3be9dd3ae343bf99acc75d67aa9ce`). Run: `node --experimental-strip-types run_uwa.mts` beside a copy of `supabase/functions/coverage-sweep/` at `d9a35920ff` and `uwa.html`.
