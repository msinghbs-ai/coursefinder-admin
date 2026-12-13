# S1-Build evidence for PC-V73-20261214-01

Local synthetic fixtures (PostgreSQL 16, throwaway local server). They use no production data and need no production access. Logic is copied from Pilot `d9a35920ff`.

| File | MD5 | What it proves |
|---|---|---|
| `f1_fixture.sql` | `00093f51e6f05b27682777086b7faa7f` | F1: which selector repeats identical inputs (changed, due, late, held, replay, new capture) |
| `f3_fixture.sql` | `a564021ca1dfaec7bbd6242726febe53` | F3: the s1947 list read's paging model (fast and bulk paths) |
| `f3_run.py` | `fc74130421fe3ec572b25648614f9514` | F3: fixed-cohort walk under four conditions, plus the proposed cursor |

Run: `psql -f f1_fixture.sql`, then the outcome query in the S1-Build outbox entry; `psql -f f3_fixture.sql && python3 -I f3_run.py`.
