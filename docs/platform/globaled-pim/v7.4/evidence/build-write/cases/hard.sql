select fx.provider('SUP','supersede_if_differs'), fx.provider('PAU','supersede_if_differs'), fx.provider('GOL','supersede_if_differs') \g /dev/null
\set P 'fx.u(\'provider-SUP\')'
select fx.job(p,p||i) from unnest(array['SUP','PAU','GOL']) p, generate_series(1,12) i \g /dev/null
create function fx.run(p text,j text) returns text language plpgsql as $$ declare a text; b text; begin
 begin a:=(security.d74_intake_batch_v1(fx.u('provider-'||p),fx.u('job-'||p||j),fx.yr(),40))->>'written'; exception when others then a:='BATCH ABORTED: '||left(sqlerrm,60); end;
 begin b:=(security.d74_fee_batch_v1(fx.u('provider-'||p),fx.u('job-'||p||j),fx.yr(),40))->>'written'; exception when others then b:='BATCH ABORTED: '||left(sqlerrm,60); end;
 return 'intake '||coalesce(a,'-')||', fee '||coalesce(b,'-'); end $$;
create function fx.c(p text,c text) returns text language sql as $$ select fx.live(fx.u('course-'||p||c))||'  //  '||fx.fees(fx.u('course-'||p||c))||'  //  last: '||(select string_agg(x,' ; ') from (select distinct on (b.field) b.field||' '||d.reason||coalesce(' ['||left(d.writer_reason,60)||']','') x from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id where d.course_id=fx.u('course-'||p||c) order by b.field,b.created_at desc,b.id) y) $$;
create function fx.both(p text,j text,c text,e text,d text,a text) returns void language plpgsql as $$ begin perform fx.intake(p,p||j,c,e,1,d,'March'); perform fx.fee(p,p||j,c,e,a); end $$;
select fx.course(p,c), fx.level(fx.u('course-'||p||c)) from unnest(array['SUP','PAU','GOL']) p, unnest(array['S1','S2','S3','L1','A1','OK']) c \g /dev/null
\echo == R1. failed replacement: the new row is refused; the live value must stay
select fx.both('SUP','1','S1','s-1','2027-03-01','40000') \g /dev/null
select fx.run('SUP','1');
create function fx.boom() returns trigger language plpgsql as $$ begin if new.course_id=fx.u('course-SUPS1') and (new.status in ('active')) and current_setting('fx.boom',true)='insert' then raise exception 'fixture: insert refused'; end if; if tg_op='UPDATE' and new.course_id=fx.u('course-SUPS1') and current_setting('fx.boom',true)='retire' then raise exception 'fixture: retire refused'; end if; if new.course_id=fx.u('course-SUPS1') and current_setting('fx.boom',true)='lock' then raise exception 'fixture: lock wait' using errcode='55P03'; end if; return new; end $$;
create trigger zz before insert or update on catalogue.course_intakes for each row execute function fx.boom(); create trigger zz before insert or update on catalogue.course_fees for each row execute function fx.boom();
select fx.both('SUP','2','S1','s-2','2027-03-08','41000') \g /dev/null
set fx.boom='insert'; select fx.run('SUP','2'), fx.c('SUP','S1');
\echo == R2. failed replacement: the new row lands but the old one cannot be retired
select fx.both('SUP','3','S1','s-3','2027-03-08','41000') \g /dev/null
set fx.boom='retire'; select fx.run('SUP','3'), fx.c('SUP','S1');
\echo == R3. replacement hits a lock wait: bounded retry, then written once when it clears
select fx.both('SUP','4','S1','s-4','2027-03-08','41000') \g /dev/null
set fx.boom='lock'; select fx.run('SUP','4'), fx.c('SUP','S1');
set fx.boom=''; update pipeline.d74_row_judgements set judged_at=judged_at-interval '2 minutes'; select fx.run('SUP','4'), fx.c('SUP','S1');
\echo == R4. receipt for each admitted change, replacement receipts carry the earlier row
select detail->>'write' w, area, count(*), count(*) filter (where detail->'before'->0 is not null) with_before from pipeline.admin_control_events where action='pilot_write_v1' group by 1,2 order by 1,2;
\echo == L. manual lock: live value kept, unlocked sibling written
select fx.both('SUP','5','L1','l-1','2027-03-01','40000') \g /dev/null
select fx.run('SUP','5') \g /dev/null
insert into pipeline.manual_locks(entity,entity_id,field,mode) select 'course',fx.u('course-SUPL1'),f,(select m from (select (regexp_matches(pg_get_constraintdef(oid),$$'([a-z_]+)'$$))[1] m from pg_constraint where conrelid='pipeline.manual_locks'::regclass and pg_get_constraintdef(oid) like '%mode%' limit 1) z) from unnest(array['intakes','tuition']) f;
select fx.both('SUP','6','L1','l-2','2027-03-08','41000'), fx.both('SUP','6','OK','l-3','2027-03-08','42000') \g /dev/null
select fx.run('SUP','6'), fx.c('SUP','L1'); select fx.c('SUP','OK');
\echo == P. paused provider: no replacement
select fx.both('PAU','1','A1','p-1','2027-03-01','40000') \g /dev/null
select fx.run('PAU','1') \g /dev/null
insert into pipeline.engine_provider_controls(provider_id,paused) values (fx.u('provider-PAU'),true);
select fx.both('PAU','2','A1','p-2','2027-03-08','41000') \g /dev/null
select fx.run('PAU','2'), fx.c('PAU','A1');
select fx.intake('PAU','PAU3','A1','p-3',1,'2027-03-01','March'), fx.intake('PAU','PAU3','A1','p-3',2,'2027-03-22','March') \g /dev/null
\echo -- paused, page prints the live date and a second one (the W2 path)
select fx.run('PAU','3'), fx.c('PAU','A1');
\echo == G. golden-page hold on one module of a provider
select fx.both('GOL','1','A1','g-1','2027-03-01','40000') \g /dev/null
set session_replication_role=replica; insert into pipeline.module_golden_pages select (jsonb_populate_record(null::pipeline.module_golden_pages, jsonb_build_object('id',case when (select data_type from information_schema.columns where table_schema='pipeline' and table_name='module_golden_pages' and column_name='id')='uuid' then to_jsonb(gen_random_uuid()) else to_jsonb(row_number() over ()) end,'provider_id',fx.u('provider-GOL'),'module',m,'held',true,'fee_year',fx.yr(),'evidence_id',fx.u('page-GOLg-1'),'course_id',fx.u('course-GOLA1'),'evidence_sha256',md5('g')||md5('h'),'sha256',md5('g'),'expected','{"value":1,"status":"read"}'::jsonb,'reason','fixture','created_at',now(),'enrolled_at',now()))).* from unnest(array['intakes','fees']) m; set session_replication_role=origin;
select fx.run('GOL','1'), fx.c('GOL','A1');
set session_replication_role=replica; update pipeline.module_golden_pages set held=false; set session_replication_role=origin;
\echo -- hold lifted: the same job is picked again by the existing wake rule
select fx.run('GOL','1'), fx.c('GOL','A1');
\echo == A. two pages of one course disagree and are re-read in turn (older page O, newer page N)
select fx.both('SUP','7','A1','a-O','2027-03-01','27960') \g /dev/null
update pipeline.evidence_artifacts set captured_at=now()-interval '9 days' where source_url like '%/a-O';
select fx.run('SUP','7') \g /dev/null
select fx.both('SUP','8','A1','a-N','2027-03-08','29640') \g /dev/null
select fx.run('SUP','8') \g /dev/null
select fx.both('SUP','9','A1','a-O','2027-03-01','27960') \g /dev/null
select fx.run('SUP','9') \g /dev/null
select fx.both('SUP','10','A1','a-N','2027-03-08','29640') \g /dev/null
select fx.run('SUP','10') \g /dev/null
select fx.both('SUP','11','A1','a-O','2027-03-01','27960') \g /dev/null
select fx.run('SUP','11') \g /dev/null
select fx.c('SUP','A1');
