select 'outcome', coalesce(p.short_name, p.display_name), i.state, count(*) from pipeline.admit_ready_items i join catalogue.providers p on p.id = i.provider_id
 where i.id in (select id from pick) group by 2, 3 order by 2, 4 desc;
select 'unaccounted', count(*) from pipeline.admit_ready_items where id in (select id from pick) and (state in ('ready', 'claimed', 'waiting_proof') or reason is null);
select 'values_back', (select count(*) from gone_fee g where exists (select from catalogue.course_fees f where f.course_id = g.course_id and f.fee_year = 2027 and f.status = 'active' and f.audience = 'international')),
  (select count(*) from gone_fee), (select count(*) from gone_intake g where exists (select from catalogue.course_intakes x where x.course_id = g.course_id and x.intake_year = 2027 and x.start_date = g.start_date and x.status = 'active')),
  (select count(*) from gone_intake);
select 'receipts_new', count(*) from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1';
select 'readback_mismatch', count(*) from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1' and not exists (
  select from catalogue.course_fees f where e.detail->>'table' = 'catalogue.course_fees' and f.id = (e.detail->>'row_id')::uuid and f.status = 'active' and f.amount = (e.detail->'after'->>'amount')::numeric
  union all select from catalogue.course_intakes x where e.detail->>'table' = 'catalogue.course_intakes' and x.id = (e.detail->>'row_id')::uuid and x.status = 'active' and x.start_date = (e.detail->'after'->>'start_date')::date);
select 'writes_without_receipt', (select count(*) from catalogue.course_fees f where f.id not in (select id from fee0) and not exists (select from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'row_id' = f.id::text))
  + (select count(*) from catalogue.course_intakes x where x.id not in (select id from int0) and not exists (select from pipeline.admin_control_events e where e.action = 'pilot_write_v1' and e.detail->>'row_id' = x.id::text));
select 'two_active_tuition_2027', count(*) from (select course_id from catalogue.course_fees where fee_year = 2027 and status = 'active' and audience = 'international' and fee_type = 'provider_current_tuition' group by 1 having count(*) > 1) x;
select 'written_but_missing', count(*) from pipeline.admit_ready_items i where i.id in (select id from pick) and i.state = 'written' and security.admit_key_missing_v1(i.course_id, i.field, i.reporting_year, i.source, i.source_row_id);
select 'counts', count(*) filter (where state = 'written') written_keys,
  count(*) filter (where state in ('already_filled', 'not_lacking')) no_op_keys,
  count(*) filter (where state = 'held') held_keys,
  count(*) filter (where offers > 1) retried_keys, max(offers) max_offers,
  count(*) filter (where reason ~ 'TIMEOUT|TRANSIENT|WRITER_ERROR|AFTER_RETRIES') timeout_or_error_keys
  from pipeline.admit_ready_items where id in (select id from pick);
select 'receipt_parity', (select count(*) from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1') receipts,
  (select count(*) from catalogue.course_fees where id not in (select id from fee0)) + (select count(*) from catalogue.course_intakes where id not in (select id from int0))
  + (select count(*) from catalogue.course_fees f where f.id in (select id from fee0) and exists (select from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1' and e.detail->>'row_id' = f.id::text)) rows_written;
select 'duplicate_receipts_per_row', count(*) from (select e.detail->>'row_id' from pipeline.admin_control_events e where e.id not in (select id from ev0) and e.action = 'pilot_write_v1' group by 1 having count(*) > 1) x;
select 'held_reasons', reason, count(*) from pipeline.admit_ready_items where id in (select id from pick) and state = 'held' group by 2 order by 3 desc;
