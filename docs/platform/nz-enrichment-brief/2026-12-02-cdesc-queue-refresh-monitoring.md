# Course description queue refresh — monitoring and cancellation review
**Checkpoint:** 2 December 2026, 22:02:30 AEDT. SS-Programme-Control. Read-only.
## Identification and result
Job 484, `cdesc-queue-refresh`, schedule `13,28,43,58 * * * *`, invokes `security.cdesc_queue_refresh_v1()` (live md5 ff420a921ea5d9c1222a42c8d4b75786). This builds the Layer 4 review summary/cards in pipeline.cdesc_queue_snapshot; it is not a description generator or admission job. It checks rules and stores derived output, with a nonblocking advisory lock. No external fetch or AI in this function. Separate course-description-machine job 390 performs admission/settlement.
- Run 2508183, 20:58:00.342–20:58:30.466 AEDT, failed, exact return_message "job canceled"; maintenance pause 20:58:27.807 AEDT. Timing is consistent with maintenance cancellation, not proof of a separate validator failure. Maintenance resumed 21:19:07.633; 139 active crons at this audit. No operational change made.
- Latest run 2508603, 21:58:00.522–21:59:46.322, succeeded, 105.8 s. Previous run 20:43 succeeded 47.81s. Rolling 24h: 93 completed runs, one failed, mean 44.1s, p95 60.6s, max 105.8s. A succeeded cron message "1 row" is not the result payload.
- Snapshot id1 refreshed_at 21:58:00.522 (transaction start), run_ms 105720; 166 pending, 148 ready cards (148 array elements), 18 page_changed, 2 additionally waiting behind provider cap. AU49 pending/45 ready; CA9/8; NZ108/95. Ready means ready for a decision, not admitted. Oldest pending 3 November. Summary includes historical machine/human/admission and website measures; do not interpret them as new gains.
## UI monitoring
1. Scheduled jobs > Automations (#scheduled-jobs), expand Course descriptions: last run, duration, result, 24h failure count, active/paused. Job 484, rank6. Do not trigger another run just to read the output.
2. Layer 4 Review > Inbox (#layer-4-review), Course descriptions summary and Ready to decide, Review pack (by university), Trust-policy sample, All waiting. This is the queue refresh output. Re-open/refresh screen to read latest snapshot.
3. Layer 2/3 Build & enrich > Enrich fields (#layer-2-discovery?tab=enrich), Course descriptions card: reconciliation and held reasons. Use actual proposal/evidence to assess stale and failed validation; no blanket approval.
4. Supabase SQL Editor authorised read-only query below; for historical failures use cron.job_run_details, not the summary. No manual call to mutating refresh is needed. Snapshot max-age setting cdesc.queue_snapshot_max_age_minutes=35. Older snapshot causes live rule computation and potentially slower UI; no change recommended solely on one cancellation. Monitor fresh timestamp and duration. If repeated slow/failed runs or stale snapshot, S1-Build trace exact function phases and query plans in rehearsal; don't increase frequency or timeout without proof. Function sets statement_timeout 180s internally; effective caller limit not established. A proposed UI improvement (not approved): show last successful snapshot time, age, run_ms, pending/ready/stale counts and cancellation reason directly next to job, no duplicate screen/cron.
```sql
begin read only;
set local statement_timeout='5s';
select refreshed_at at time zone 'Australia/Melbourne' as refreshed_aedt,
       round(run_ms/1000.0,2) as seconds,
       summary->>'pending' as pending,
       summary->'by_class' as reason_counts,
       summary->'by_country' as countries,
       jsonb_array_length(items) as ready_cards
from pipeline.cdesc_queue_snapshot where id=1;
select start_time at time zone 'Australia/Melbourne' as started_aedt,
       status, return_message, end_time-start_time as duration
from cron.job_run_details where jobid=484
order by start_time desc limit 20;
rollback;
```
**Sources:** live cron and snapshot/definition SELECTs, maintenance state, Pilot docs/UI-MAP.md, src/CourseDescriptionPanel.jsx, prior reviewed AOM. UI labels/routes checked in code, not authenticated UI interaction this turn. No production writes, paid calls or settings change. No claim of CPU attribution or actual new description output.