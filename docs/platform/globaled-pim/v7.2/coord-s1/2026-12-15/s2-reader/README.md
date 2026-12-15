# S2-Reader local probes (15 Dec 2026)

Local synthetic evidence for PC-AU-S2-20261215-S2-READER. No production data or access. To rerun, copy `supabase/functions/coverage-sweep/ondemand.ts` (md5 433b77dde9482c1e169f7da3f70d89ca) and `d74-proof.ts` (md5 4569880272c31fecd8d10c14d9c067ee) from msinghbs-ai/Coursefinder-Pilot `ad8825b` into `./lib/`, unchanged, then run `node --experimental-strip-types <probe>.mts` (Node 22).

`DUAL-GAP-COHORT-1800.csv`: courses with `has_link=1, has_fee=0, has_intake=0` in S1-Build's `2026-12-13/S1-BUILD-COHORT-1800.csv` (1,469 rows).

Added 12:20 AEDT: `stale-year-correction.patch` (proposed generic correction against Pilot `ad8825b`; not a Pilot branch or PR), `stale-year-regression.mts` and its output (run with `node --experimental-strip-types stale-year-regression.mts <dir>`; the dir holds `ondemand.ts` and `d74-proof.ts`); `S2-READER-WORKLIST-STAGES.csv` (per-row stages for the 1,343 keys of the PC-AU-S2-20261215-02 S2-Reader worklist, sha256 `91f66b5e…`); `uow-declared-view-check.py` and its output.
