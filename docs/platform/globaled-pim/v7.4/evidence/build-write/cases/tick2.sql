select fx.provider('SUP','supersede_if_differs'), fx.provider('PAU','supersede_if_differs') \g /dev/null
select fx.job('SUP','t1'), fx.job('PAU','t2'), fx.job('PAU','t3') \g /dev/null
select fx.course('SUP','T'||i) from generate_series(1,5) i \g /dev/null
select fx.course('PAU','U1'), fx.course('PAU','U2') \g /dev/null
insert into pipeline.engine_provider_controls(provider_id,paused) values (fx.u('provider-PAU'),true);
select fx.intake('SUP','t1','T'||i,'t'||i,1,'2027-03-01','March') from generate_series(1,5) i \g /dev/null
select fx.intake('PAU','t2','U1','u1',1,'2027-03-01','March'), fx.intake('PAU','t3','U2','u2',1,'2027-03-01','March') \g /dev/null
delete from pipeline.admit_ready_items; select fx.item('SUP','t1','intakes',id) from pipeline.d74_proved_rows where stored_by_job=fx.u('job-t1') \g /dev/null
select fx.item('PAU','t2','intakes',id) from pipeline.d74_proved_rows where stored_by_job=fx.u('job-t2') \g /dev/null
insert into pipeline.work_resource_claims(resource_key,resource_kind,state,claim_id,generation,owner,claimed_at,lease_until,physical_state,updated_at) values('course:'||fx.u('course-SUPT3')||':intakes','canonical_field','active',gen_random_uuid(),7,'other-owner',now(),now()+interval '10 minutes','none',now());
create function fx.later(secs int) returns void language plpgsql as $$ begin update pipeline.admit_ready_items set next_at=next_at-make_interval(secs=>secs), checked_at=checked_at-make_interval(secs=>secs), updated_at=updated_at-make_interval(secs=>secs); update pipeline.d74_row_judgements set judged_at=judged_at-make_interval(secs=>secs); update pipeline.work_resource_claims set lease_until=lease_until-make_interval(secs=>secs) where owner='other-owner'; end $$;
create function fx.q() returns text language sql as $$ select string_agg(x,' | ' order by x) from (select (select case stable_key when 'bw-SUP' then 'active' else 'paused' end from catalogue.providers p where p.id=i.provider_id)||' '||state||' '||coalesce(reason,'-')||' x'||count(*)||' offers '||max(offers) x from pipeline.admit_ready_items i group by provider_id,state,reason) z $$;
\echo == T1. tick 1: one of five leased; a key of a paused provider is ready
select security.admit_ready_tick_v1() \g /dev/null
select fx.q();
\echo -- 61 s later, lease still held
select fx.later(61) \g /dev/null
select security.admit_ready_tick_v1() \g /dev/null
select fx.q();
\echo -- the lease ends; 61 s later
update pipeline.work_resource_claims set lease_until=now()-interval '1 second' where owner='other-owner';
select fx.later(61) \g /dev/null
select security.admit_ready_tick_v1() \g /dev/null
select fx.q(), (select count(*) from catalogue.course_intakes where status='active')||' live intakes';
\echo == T2. the batch called directly for a paused provider, nothing live yet (plain insert; not part of this change)
select security.d74_intake_batch_v1(fx.u('provider-PAU'),fx.u('job-t3'),fx.yr(),40)->>'written' written;
