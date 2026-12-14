truncate pipeline.admit_ready_items, pipeline.bulk_admission_receipts;
insert into pipeline.admit_ready_items(id, field, reporting_year, state, updated_at) select g, 'intakes', 2027, 'held', timestamptz '2026-12-14 08:12:00+11' from generate_series(1,60) g;
insert into pipeline.admit_ready_items(id, field, reporting_year, state, updated_at) select g, 'intakes', 2027, 'held', timestamptz '2026-12-14 08:40:00+11' from generate_series(61,110) g;
insert into pipeline.admit_ready_items(id, field, reporting_year, state, updated_at) select g, 'fees', 2027, 'held', timestamptz '2026-12-14 09:05:00+11' from generate_series(111,140) g;
insert into pipeline.admit_ready_items(id, field, reporting_year, state, updated_at) select g, 'english', 2027, 'held', timestamptz '2026-12-14 07:00:00+11' + (g-140)*interval '1 minute' from generate_series(141,160) g;
insert into pipeline.bulk_admission_receipts select g, 'fees', 2027, null, 'same', null, timestamptz '2026-12-13 20:00:00+11' + g*interval '2 minutes' from generate_series(1,40) g;
