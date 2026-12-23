# Release 148 item 4: untether phase 4 ready to start (S1-Build, 24 Dec 2026 02:45 AEDT)

## 1. Inventory re-run (done)

Hand-started `Untether inventory` run 51370975388 (read-only, load gate green) on Pilot main 1987a214, live migration head 20261217201500. Generated copy replaces `docs/platform/v743-untether/INVENTORY.md` and `.csv` in this change (generator output, not hand-edited).

| | Reviewed copy (19 Dec, head 20261217190500) | Re-run (23 Dec 15:37 UTC, head 20261217201500) |
|---|---:|---:|
| Objects | 10,361 | 10,605 |
| CORE / CONSUMER / ADMIN-READ / REGISTER | 5,683 / 128 / 379 / 96 | 5,661 / 128 / 387 / 96 |
| CONFIG-SOURCE / RETIRE / CORE-GAP / UNPLACED | 211 / 1,604 / 6 / 2,254 | 215 / 2,062 / 6 / 2,050 |
| Allow-list guard (functions, edge functions, jobs outside the kept classes) | | 3,095 of 4,727 (report mode) |

Differences against the reviewed copy: 260 objects added (112 specs, 43 CORE functions, 31 UNPLACED functions, 23 RETIRE functions, 16 settings, 11 screens, 8 CORE tables, others), 16 gone (12 screens, 4 specs), 557 reclassified (mainly CORE → RETIRE for 198 settings and 91 functions, UNPLACED → RETIRE 94, UNPLACED → CORE 71 functions and 44 tables). **55 added functions, edge functions or jobs sit outside the kept classes.** Under phase 5 step 1 any new object stops the cutover, so these need COORD-S1 and PC review (gate A delta) before phase 5; phase 4 does not wait on them.

## 2. Stored evidence set (pinned by definition and digest)

The set phase 4 reads: for each AU53 provider (the `AU53` maintenance cohort, 53 matched), each linked course, scholarship, campus and provider entity, its newest stored copy with a storage path and content hash captured at or before **2026-12-23T15:45:00Z**.

```sql
with au as (select provider_id from security.maintenance_cohort_resolve_v1('AU53') where match_state='matched'),
l as (select l.entity_type, l.entity_id, e.id, e.content_hash,
  row_number() over (partition by l.entity_type, l.entity_id order by e.captured_at desc nulls last, e.id) rn
  from pipeline.evidence_entity_links l join au on au.provider_id = l.provider_id join pipeline.evidence_artifacts e on e.id = l.evidence_id
  where e.storage_path is not null and e.content_hash is not null and e.captured_at <= '2026-12-23T15:45:00Z')
select encode(sha256(convert_to(string_agg(entity_type||'|'||entity_id||'|'||id||'|'||content_hash, E'\n' order by entity_type, entity_id), 'UTF8')), 'hex')
from l where rn = 1;
```

| Measure | Value |
|---|---:|
| Pins (entity → stored copy) | 15,228 (course 12,394; scholarship 2,489; campus 292; provider 53) |
| Distinct stored copies | 10,610 (128 PDF) |
| Newest copy in the set | 2026-12-23 12:28 UTC |
| Set SHA-256 | `f17083e13001537d555e8886778267ed1e710f7535ad69a25541b33017e34cc0` |

The comparison run refuses to start unless this query returns the same digest (the C1 pinned-manifest rule: no run without a complete pin). For scale, all active providers would be 55,176 pins over 22,113 copies.

## 3. Expected duration

Container proof time over the last 7 days: 30,460 pages in 2,974 s (98 ms a page; median 125 ms per page). 10,610 copies at 98 to 125 ms is 17 to 22 minutes of reading; with the storage downloads and the per-provider comparison reads against live canonical values (53 bounded batches), **expected about 45 minutes (30 to 60) in one container slot**, no live writes, nothing captured, no spend.

## 4. Still to build (next S1-Build work run)

The rolled-back comparison run itself (Untether-Equivalence): one runner over the pinned set that dispatches each copy through the C1 operations with the drafted configuration, compares against live canonical values and current reader outputs, and writes the difference report classed (a) configuration gap, (b) old code wrong, (c) design cannot express. It reuses the existing per-operation pinned harnesses in `cloudflare/reader-burst/test/c1/`. Phase 4 itself starts only when Needs PA item 8 (reader switch to build a54dd9609ff0) is given.
