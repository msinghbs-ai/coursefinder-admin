# F-CDESC #3241 / D82: why the RMIT description preview times out, and the proposed fix

Chat S2-CF Course Module, 16 Dec 2026, from SS-Programme-Control assignment "P0 F-CDESC #3241 / D82". Status: **diagnosis complete and measured; the fix waits for Rule 0 approval by name** (no Pilot branch or pull request exists). Nothing was written to the live database. Spend: $0 (no AI, no Firecrawl).

## Trace
`src/CourseDescriptionOnDemand.jsx` (`RunPanel`) calls `public.admin_enrich_fields('preview', {mode, course_ids})`, which dispatches to `security.cdesc_on_demand_v1`, which reads `security.cdesc_state_v1` and then builds the answer. Live bodies read 16 Dec (md5 of `prosrc`: `cdesc_on_demand_v1` 7be9df01f6953e4e81062c09a77bb7c7, `cdesc_state_v1` 9f02a1c1faa213d75c342aa9a00638d7, `admin_enrich_fields` 3816bb6522f77764445e7e212ab4cd83). Live migration head 20261217170300.

## Measured stages (live, read-only EXPLAIN ANALYZE, the five RMIT courses)
| Stage | Time | Buffers read | Depends on the courses? |
|---|---|---|---|
| `security.cdesc_state_v1` for the five courses (flags, items, pages, locks, Layer 4, machine ledger) | 165 ms | 228 | yes, indexed |
| `security.enrich_unit_costs_v1()`, used only for the "AI cost" line | **7,881 ms** | 33,518 | no (30-day scan of `coverage_vendor_usage` and `field_enrich_items`) |
| day capacity: `count(*)` of description items in the last day | **978 ms** | 21,223 | no (sequential scan, no `created_at` index) |
| Total in one preview | about 9 s | | over the Admin request limit (8 s, per the function's own comment) |

So the timeout is not in the eligibility decision. It is two course-independent reads inside the preview. This matches the signed UI failure ("The database took too long").

## Proposed fix (Engine-ContainerExecutionBoundary, item F-CDESC; S1-Build's scope table says "only if no other lane owns it": S2-CF owns it by this assignment)
One migration, one function replaced in place (body md5 guarded), no table, setting, cron, queue, cache or timeout change, no row written:
1. Cost per item: average of the newest 500 settled **description** items by primary-key range. Measured 4 ms.
2. Day count: newest primary-key range of `field_enrich_items` (16,000 ids, about 2,000 rows). Measured 24 ms warm. If the range does not reach back a full day the room is 0 (fail closed, shown as "daily capacity"), never more room than there is.
Start keeps its gate (rank, reason, idempotency key, locks, item write) unchanged; it shares these two reads and gets faster too. Expensive eligibility refresh is not needed: the state read is already indexed. Preparation and extraction already run in the container (description route `description_v1`, `page_text_v1`); the preview only queues the existing `enrich_fields` job.
Proposed spec s1969 (next free after open s1968), migration `20261217172000` (above head and above open #2273 `20261217171800`). Full text is in the appendix. Change in meaning: the cost line becomes description-only instead of all-fields; the label on the screen is unchanged.

## State of the five courses today (read-only, `cdesc_state_v1`)
All five: active, not hidden, not locked, no description, same stored page evidence (read 2 Nov), source ready.
| Course | Last machine outcome (job date) | Fill | Recheck |
|---|---|---|---|
| 121298D | held: copied sentence (25 Nov) | recent_attempt | allowed |
| 077509A | held: copied sentence (25 Nov) | recent_attempt | allowed |
| 093570G | held: unsupported sentence 0.50 (5 Dec) | recent_attempt | allowed |
| 077512F | skipped: insufficient verified course facts (25 Nov) | recent_attempt | allowed |
| 079596C | held: unsupported sentence 0.43 (25 Nov) | recent_attempt | allowed |
Stored metadata is not proof a description is admissible. Recheck re-reads unchanged evidence, so it can hold for the same reason again; no admission is predicted or claimed.

## Not done, and why
- Fix not shipped: RULE 0 (Pilot PR only with the Platform Admin's written approval by name); configuration cannot express it (the estimate and count are code). No branch or PR opened.
- Five courses not started: Start goes through the same function and needs the fix, a Pipeline Operator (rank 4) and a reason; no interactive database mutation by this session.
- Website/Zoho read-back, duplicate-processing check and admitted IDs: nothing admitted, so none. After the fix, the existing `verify` action (Website API v2 and Zoho item) reads them back.

## After approval (order)
1. Open the Pilot PR (guard `// Guards: F-CDESC #3241 / D82`), pre-flight, rehearsal, `live-dry-run`, Admin first.
2. Read the five previews live (expect well under 1 s); record before/after.
3. A Pipeline Operator starts Recheck for the five with one reason; confirm one `enrich_fields` job, items only for courses with a changed or never-read evidence, container reads, outcomes.
4. `verify` the admitted IDs on Website and Zoho; a second identical request must return `repeat: true` with no new items.

## Appendix: proposed migration (not applied)
```sql
-- CF-247 s1969 F-CDESC #3241 / D82: the Enrich fields "Fill / Recheck description" preview answers from bounded, indexed, persisted state.
--   Authority: SS-Programme-Control P0 PC-CONTAINER-BOUNDARY-20261216-01 point 3 (F-CDESC #3241 preview must answer from bounded indexed persisted state,
--   never increase a timeout to conceal the defect) and the F-CDESC / D82 assignment to S2-CF Course Module, 16 Dec 2026 14:01 AEDT.
-- Measured live 16 Dec 2026 (read-only): for the five RMIT courses (121298D, 077509A, 093570G, 077512F, 079596C) the per-course state read
--   security.cdesc_state_v1 takes 165 ms. Two reads inside security.cdesc_on_demand_v1 do not depend on the courses and made the preview time out:
--   (a) security.enrich_unit_costs_v1(), only for the "AI cost" line, rescans 30 days of pipeline.coverage_vendor_usage and pipeline.field_enrich_items
--       (7,881 ms, 33,518 buffer reads); (b) the day's capacity count was a sequential scan of pipeline.field_enrich_items (978 ms, 21,223 reads).
-- 1. The cost per item is the average cost of the newest 500 settled description items (primary-key range, 4 ms). Description only, so it is the
--    figure the preview is about; null stays "not known" on the screen.
-- 2. The day's count reads the newest primary-key range of pipeline.field_enrich_items (about 24 ms). If that range does not reach back a full
--    day, the room is 0 (fail closed): the request is held as "daily_capacity", never shown as more room than there is.
-- Nothing else changes: quotas, identity, evidence, locks, held outcomes, the item rows, the job, the start gate and every result key are as before.
-- No timeout, setting, cron, queue, cache or table is added or changed; no row is written by this migration; no spend.
-- Replaces: security.cdesc_on_demand_v1 (body: two reads, in place, guarded by the body md5)
-- Retires: the call to security.enrich_unit_costs_v1() and the day-count sequential scan inside security.cdesc_on_demand_v1
set local lock_timeout = '5s';  -- fixed: lock wait for the function replace

do $m$
declare v_src text; v_def text; v_new text; v_n int;
  v_old1 constant text := $o1$  v_used int; v_room int;$o1$;
  v_new1 constant text := $n1$  v_used int; v_made int; v_oldest timestamptz; v_room int;$n1$;
  v_old2 constant text := $o2$  select v_cap - count(*) into v_used from pipeline.field_enrich_items e where e.field = 'description' and e.created_at > now() - interval '1 day'; -- fixed: the cap is a day's$o2$;
  v_new2 constant text := $n2$  -- s1969: the newest primary-key range only (ids rise with time; about 2,000 rows), never a scan of the table. A range that does not reach back a full day leaves no room (fail closed).
  select count(*) filter (where e.field = 'description' and e.created_at > now() - interval '1 day'), min(e.created_at) into v_made, v_oldest
    from pipeline.field_enrich_items e where e.id > (select max(f.id) - 16000 from pipeline.field_enrich_items f); -- fixed: the id range read for the day's count
  v_used := case when v_oldest > now() - interval '1 day' then 0 else v_cap - v_made end; -- fixed: the cap is a day's$n2$;
  v_old3 constant text := $o3$  v_usd := nullif((security.enrich_unit_costs_v1()->>'enrich_usd_per_item')::numeric, 0);$o3$;
  v_new3 constant text := $n3$  -- s1969: the cost of a description item is the average of the newest settled description items, read by primary-key range (not the 30-day usage scan of enrich_unit_costs_v1)
  v_usd := nullif((select round(avg(coalesce(z.cost_usd, 0)), 5) from (select e.cost_usd from pipeline.field_enrich_items e
                    where e.id > (select max(f.id) - 20000 from pipeline.field_enrich_items f) and e.field = 'description' and e.state in ('filled', 'skipped', 'review', 'failed')
                    order by e.id desc limit 500) z), 0); -- fixed: the id range and the number of items averaged$n3$;
begin
  select p.prosrc into v_src from pg_proc p where p.oid = to_regprocedure('security.cdesc_on_demand_v1(text,jsonb,integer,uuid)');
  if v_src is null then raise exception 's1969: security.cdesc_on_demand_v1 is missing'; end if;
  if md5(v_src) = 'DONE' then return; end if;
  if v_src like '%s1969:%' then raise notice 's1969: security.cdesc_on_demand_v1 already carries the bounded reads'; return; end if;
  if md5(v_src) <> '7be9df01f6953e4e81062c09a77bb7c7' then raise exception 's1969: security.cdesc_on_demand_v1 is not the reviewed body (md5 %)', md5(v_src); end if;
  v_def := replace(pg_get_functiondef('security.cdesc_on_demand_v1(text,jsonb,integer,uuid)'::regprocedure), chr(13), '');
  v_n := (length(v_def) - length(replace(v_def, v_old1, ''))) / length(v_old1);
  if v_n <> 1 then raise exception 's1969: declaration found % times, expected once', v_n; end if;
  v_n := (length(v_def) - length(replace(v_def, v_old2, ''))) / length(v_old2);
  if v_n <> 1 then raise exception 's1969: day count found % times, expected once', v_n; end if;
  v_n := (length(v_def) - length(replace(v_def, v_old3, ''))) / length(v_old3);
  if v_n <> 1 then raise exception 's1969: cost estimate found % times, expected once', v_n; end if;
  v_new := replace(replace(replace(v_def, v_old1, v_new1), v_old2, v_new2), v_old3, v_new3);
  execute v_new;
  select p.prosrc into v_src from pg_proc p where p.oid = to_regprocedure('security.cdesc_on_demand_v1(text,jsonb,integer,uuid)');
  if v_src like '%enrich_unit_costs_v1%' or v_src not like '%s1969: the newest primary-key range%' then raise exception 's1969 read-back: the bounded reads are not in place'; end if;
  raise notice 's1969: security.cdesc_on_demand_v1 now reads the cost and the day count by bounded primary-key range (body md5 %)', md5(v_src);
end $m$;
```
