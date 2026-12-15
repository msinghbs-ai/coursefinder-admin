#!/bin/bash
export PGHOST=127.0.0.1 PGPORT=5544 PGUSER=postgres; cd .; t=bwt_$2; psql -qd postgres -c "drop database if exists $t" -c "create database $t template bw_s1959" 2>/dev/null
q(){ psql -X -qAt -d $db "$@" 2>&1 | grep -v NOTICE; }
db=$t; q -v ON_ERROR_STOP=1 -f t/fixture.sql; [ -n "$1" ] && q -v ON_ERROR_STOP=1 -1 -f $1 >/dev/null
q >/dev/null <<'E'
select fx.provider('SUP','supersede_if_differs'); select fx.job('SUP','i1');
select fx.course('SUP','I'||i) from generate_series(1,120) i; select fx.level(fx.u('course-SUPI'||i)) from generate_series(1,120) i;
select fx.intake('SUP','i1','I'||i,'i'||i,1,'2027-03-01','March'), fx.fee('SUP','i1','I'||i,'i'||i,(20000+i)::text) from generate_series(1,120) i;
select security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-i1'),f,fx.yr(),40,clock_timestamp()+interval '5 minutes') from unnest(array['intakes','fees']) f;
select fx.job('SUP','i2'); select fx.intake('SUP','i2','I'||i,'j'||i,1,'2027-03-08','March'), fx.fee('SUP','i2','I'||i,'j'||i,(30000+i)::text) from generate_series(1,120) i;
E
for n in $(seq 1 $3); do db=${t}_r; psql -qd postgres -c "drop database if exists $db" -c "create database $db template $t" 2>/dev/null
 J="security.d74_job_batches_v1(fx.u('provider-SUP'),fx.u('job-i2')"
 for o in "'intakes','fees'" "'fees','intakes'"; do q -c "select string_agg(f||' '||(r->>'state'),', ') from unnest(array[$o]) f, lateral $J,f,fx.yr(),40,clock_timestamp()+interval '5 minutes') r" >> race_$2.log & done; wait
 echo "run $n: $(q -c "select string_agg(x,' | ') from (select b.field||' '||d.reason||coalesce(' ['||left(d.writer_reason,110)||']','')||' '||count(*) x from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id where b.job_id=fx.u('job-i2') group by b.field,d.reason,d.writer_reason order by 1) z")"; done
psql -qd postgres -c "drop database if exists ${t}_r" -c "drop database $t"
