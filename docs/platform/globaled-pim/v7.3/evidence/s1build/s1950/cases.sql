truncate catalogue.courses, pipeline.admit_ready_items, pipeline.d74_proved_rows, pipeline.d74_proved_candidates, pipeline.d74_field_batches, pipeline.d74_row_dispositions, pipeline.pilot_write_outcomes, pipeline.bulk_admission_receipts;
-- ids: provider P, job J, evidence E, courses A (queued) and B (sibling)
insert into catalogue.courses values ('00000000-0000-0000-0000-00000000000a','A1'),('00000000-0000-0000-0000-00000000000b','B1');
insert into pipeline.d74_proved_candidates(id, created_at, identity) select g, now(), '{"title":"x","course_code":"y"}' from generate_series(1,20) g;
insert into pipeline.d74_field_batches values ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000c1','intakes',2027, now() - interval '1 hour');
-- case: id, state, reason, course, ordinal, offers, receipt, has proof
insert into pipeline.admit_ready_items(id, provider_id, job_id, field, reporting_year, evidence_id, source, source_row_id, ordinal, course_id, course_checked, state, reason, offers, receipt_ids, updated_at)
select c.id, '00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000c1','intakes',2027,
       case when c.id = 9 then '00000000-0000-0000-0000-0000000000e9'::uuid else '00000000-0000-0000-0000-0000000000e1'::uuid end,
       'candidate', case when c.id = 3 then 999 else c.id end, c.ord,
       case when c.id = 7 then null else '00000000-0000-0000-0000-00000000000a'::uuid end, c.id = 7,
       c.state, c.reason, c.offers, c.rec, now() - interval '10 minutes'
from (values
  (1,'judged','ADMITTED',1,1,array[101]::bigint[]),
  (2,'judged','ADMITTED',2,1,array[102]::bigint[]),
  (3,'held','NO_ROW_OFFERED',3,1,null),
  (4,'waiting_proof','PROOF_CHECKPOINT_PENDING',4,2,null),
  (5,'judged','FIELD_ALREADY_FILLED',5,1,null),
  (6,'held','RULE_B_APPROVED_CALENDAR_REQUIRED',6,1,null),
  (7,'held','NO_ROW_OFFERED',7,1,null),
  (8,'ready',null,8,0,null),
  (9,'held','NO_ROW_OFFERED',9,3,null),
  (10,'held','NO_ROW_OFFERED',10,4,null),
  (11,'held','NO_ROW_OFFERED',11,1,null),
  (12,'held','CONTINUATION_LIMIT',12,6,null)) c(id,state,reason,ord,offers,rec);
insert into pipeline.pilot_write_outcomes values (1, 101, 'valid', null, now(), 10, 'website');
-- dispositions in batch b1 on evidence e1: rows 1,2 (A), 11 (B, sibling), 12 (A, no receipt), 50 (other row)
insert into pipeline.d74_row_dispositions values
 ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000e1',1,'00000000-0000-0000-0000-00000000000a','ADMITTED',null,101,true),
 ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000e1',11,'00000000-0000-0000-0000-00000000000b','ADMITTED',null,103,true),
 ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000e1',12,'00000000-0000-0000-0000-00000000000a','CONTINUATION_LIMIT','INTAKE_DATE_CONFLICT',null,true),
 ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000e1',50,'00000000-0000-0000-0000-00000000000a','ADMITTED',null,104,true);
