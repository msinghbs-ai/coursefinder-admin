-- D22 NO_WRITER_ROW recovery: three intake keys are put in the state the 38 live keys are in (held NO_WRITER_ROW after one offer, measured on
-- another proof source). The next runs offer each once more; the writer records its own outcome; nothing is offered a third time.
update pipeline.admit_ready_items set state = 'held', reason = 'NO_WRITER_ROW', settled_by = 'no_decision', run_id = null, offers = 1,
  settle_detail = '{"match": "none", "offers": 1, "writer": {"state": "done", "reason": "NO_STRUCTURED_INTAKE_ROWS", "batches": 0}, "max_offers": 3, "current_row": "absent"}'
 where id in (6746, 6747, 21808);
select 'before', id, state, reason from pipeline.admit_ready_items where id in (6746, 6747, 21808) order by id;
\i common_run.sql
\i common_run.sql
select 'after', id, state, reason, settled_by, settle_detail->>'row_recheck' from pipeline.admit_ready_items where id in (6746, 6747, 21808) order by id;
select 'no_writer_row_left', count(*) from pipeline.admit_ready_items where reason = 'NO_WRITER_ROW';
