-- D14 whole row and two fields (scenarios 02 and 03): the course holds none of its 2027 fee, 2027 intakes or English requirement (removed locally);
-- every key of the course is offered in the same runs. :course is the CRICOS code.
select id as c from catalogue.courses where course_code = :'course' \gset
set session_replication_role = replica;
delete from catalogue.course_fees where course_id = :'c' and fee_year = 2027;
delete from catalogue.course_intakes where course_id = :'c' and intake_year = 2027;
delete from catalogue.course_english_requirements where course_id = :'c' and :'action' = 'whole_row';
update pipeline.admit_ready_items set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, settle_detail = null
 where course_id = :'c' and (field <> 'english' or :'action' = 'whole_row');
set session_replication_role = origin;
select 'missing', f, security.admit_field_missing_v1(:'c', f, 2027) from unnest(array['fees','intakes','english']) f;
\i common_run.sql
\i common_run.sql
select 'key', id, field, state, reason, receipt_ids from pipeline.admit_ready_items where course_id = :'c' order by field, id;
select 'fee', amount, status from catalogue.course_fees where course_id = :'c' and fee_year = 2027;
select 'intake', start_date, status from catalogue.course_intakes where course_id = :'c' and intake_year = 2027 order by 2;
select 'english', count(*) filter (where status = 'active') from catalogue.course_english_requirements where course_id = :'c';
select 'receipts', e.area, count(*) from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'course_id' = :'c' group by 2;
