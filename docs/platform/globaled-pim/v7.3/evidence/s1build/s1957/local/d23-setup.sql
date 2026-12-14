-- D23 2,400 updates across universities (scenarios 29, 32, 33, 34, 40): up to 721 queue keys of each of the four universities in the local copy
-- local benchmark only: the no-decision retry wait is shortened to 30 s so retries fall inside the run (production keeps its setting)
update pipeline.platform_toolset_settings set value = to_jsonb(30) where toolset_key = 'pipeline' and key = 'admit.no_decision_backoff_seconds';
-- are offered at once (2,401 in all: Canberra holds 238). For up to 120 courses of each university the 2027 fee or one dated 2027 intake is removed first, so
-- the run writes as well as judges. Runs: tick and prover alternately until nothing is waiting. Every key is accounted for; every write has a
-- receipt equal to the stored row; no course holds two active values for one slot.
\timing off
create table pick as
  select x.* from (select i.*, row_number() over (partition by i.provider_id order by i.field, i.id) rn from pipeline.admit_ready_items i
                    where i.field in ('fees', 'intakes') and i.source in ('candidate', 'proved_row')) x where x.rn <= 721;
create table gone_fee as select f.* from catalogue.course_fees f
  join (select distinct on (provider_id, course_id) provider_id, course_id from pick where field = 'fees' and course_id is not null) c on c.course_id = f.course_id
  where f.fee_year = 2027 and f.status = 'active' and f.audience = 'international' and f.fee_type = 'provider_current_tuition'
    and (select count(*) from pick p2 where p2.provider_id = c.provider_id and p2.field = 'fees' and p2.course_id < c.course_id) < 120;
create table gone_intake as select distinct on (x.course_id) x.* from catalogue.course_intakes x
  join pick i on i.course_id = x.course_id and i.field = 'intakes' join pipeline.d74_proved_rows r on r.id = i.source_row_id and r.value->>'kind' = 'dated'
   and pg_input_is_valid(r.value->>'date', 'date') and (r.value->>'date')::date = x.start_date
  where x.intake_year = 2027 and x.status = 'active' order by x.course_id, x.start_date desc;
delete from gone_intake g where (select count(*) from gone_intake h join catalogue.courses c on c.id = h.course_id join catalogue.courses gc on gc.id = g.course_id
                                 where c.provider_id = gc.provider_id and h.course_id < g.course_id) >= 120;
create table ev0 as select id from pipeline.admin_control_events;
create table fee0 as select id from catalogue.course_fees; create table int0 as select id from catalogue.course_intakes;
set session_replication_role = replica;
delete from catalogue.course_fees where id in (select id from gone_fee);
delete from catalogue.course_intakes where id in (select id from gone_intake);
update pipeline.admit_ready_items i set state = 'ready', reason = null, settled_by = null, run_id = null, next_at = null, offers = 0, settle_detail = null
  where i.id in (select id from pick);
set session_replication_role = origin;
select 'setup', count(*) filter (where true), count(distinct provider_id), (select count(*) from gone_fee), (select count(*) from gone_intake) from pick;
select 'per_university', coalesce(p.short_name, p.display_name), count(*) from pick k join catalogue.providers p on p.id = k.provider_id group by 2 order by 2;
create table t0 as select clock_timestamp() t;
