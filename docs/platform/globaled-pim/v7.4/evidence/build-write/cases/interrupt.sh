#!/bin/bash
# A worker is killed mid-job; a commit whose reply is lost; two workers at once. $1 = patch or empty
export PGHOST=127.0.0.1 PGPORT=5544 PGUSER=postgres; cd .; db=bwi_$$; psql -qd postgres -c "create database $db template bw_s1959"; q(){ psql -X -qAt -d $db "$@" 2>&1 | grep -v NOTICE; }
q -v ON_ERROR_STOP=1 -f t/fixture.sql; [ -n "$1" ] && q -v ON_ERROR_STOP=1 -1 -f $1 >/dev/null
q >/dev/null <<'E'
select fx.provider('SUP','supersede_if_differs'); select fx.job('SUP','i1');
select fx.course('SUP','I'||i) from generate_series(1,120) i; select fx.level(fx.u('course-SUPI'||i)) from generate_series(1,120) i;
select fx.intake('SUP','i1','I'||i,'i'||i,1,'2027-03-01','March'), fx.fee('SUP','i1','I'||i,'i'||i,(20000+i)::text) from generate_series(1,120) i;
create view fx.n as select (select count(*) from catalogue.course_intakes)||' intakes, '||(select count(*) from catalogue.course_fees)||' fees, '||(select count(*) from pipeline.admin_control_events where action='pilot_write_v1')||' receipts, '||(select count(*) from pipeline.d74_field_batches)||' batches' n;
E
J="security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-i1')"
for f in intakes fees; do
 psql -X -q -d $db -c "set application_name='victim'; select $J,'$f',fx.yr(),40,clock_timestamp()+interval '5 minutes')" >/dev/null 2>&1 & sleep 1
 q -c "select 'killed mid-'||'$f'||': '||count(pg_terminate_backend(pid)) from pg_stat_activity where application_name='victim' and state='active'"; wait
 echo "after the kill: $(q -c 'select n from fx.n')"
 q -c "select $J,'$f',fx.yr(),40,clock_timestamp()+interval '5 minutes')" >/dev/null; echo "after the re-run: $(q -c 'select n from fx.n')"
 q -c "select $J,'$f',fx.yr(),40,clock_timestamp()+interval '5 minutes')" >/dev/null; echo "reply lost, sent again: $(q -c 'select n from fx.n')"
done
echo "-- two workers on one job (new pages, same values changed for all 120)"
q >/dev/null <<'E'
select fx.job('SUP','i2'); select fx.intake('SUP','i2','I'||i,'j'||i,1,'2027-03-08','March'), fx.fee('SUP','i2','I'||i,'j'||i,(30000+i)::text) from generate_series(1,120) i;
E
J="security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-i2')"
for w in 1 2; do (echo "worker $w: $(q -c "select string_agg(f||' '||(r->>'batches')||' '||(r->>'state'),', ') from unnest(array['intakes','fees']) f, lateral $J,f,fx.yr(),40,clock_timestamp()+interval '5 minutes') r")") & done; wait
q -c "select n from fx.n"; q -c "select 'live per course: intakes '||(select string_agg(distinct c::text,',') from (select count(*) c from catalogue.course_intakes where status='active' group by course_id) x)||', fees '||(select string_agg(distinct c::text,',') from (select count(*) c from catalogue.course_fees where status='active' group by course_id) x)||'; receipts whose row is live as written: '||(select count(*) from pipeline.admin_control_events e where action='pilot_write_v1' and (exists(select from catalogue.course_intakes i where i.id::text=e.detail->>'row_id' and i.status='active') or exists(select from catalogue.course_fees f where f.id::text=e.detail->>'row_id' and f.status='active')))"
psql -qd postgres -c "drop database $db"
