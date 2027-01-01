-- Hourly simulation, all universities, every step a whole-university run goes through. Read only, asks no page, writes nothing. COORD-S1, every hour.
-- Each line must be empty or nought. A line that is not is a fault: one owner, one hour, in PENDING-V743.md, and first in the report.
set transaction read only; set local statement_timeout='110s';
with b as (select value #>> '{}' build from pipeline.platform_toolset_settings where key='cycle.intended_reader_build'),
pl as materialized (select p.id, left(p.canonical_name,40) nm, c.iso_alpha2 cc, security.mdg_cycle_module_plan_v1(p.id,(select build from b))->'skipped' sk
  from catalogue.providers p join ref.countries c on c.id=p.country_id
  where p.lifecycle_status='active' and exists (select 1 from pipeline.mapping_module_state s where s.provider_id=p.id and s.module in ('fees','intakes') and s.active_version is not null)),
cut as materialized (select pl.*, k.m, pl.sk->>k.m why, (select count(*) from catalogue.courses c where c.provider_id=pl.id and c.lifecycle_status='active') courses
  from pl cross join (values ('fees'),('intakes')) k(m) where pl.sk->>k.m is not null and pl.sk->>k.m <> 'NOT_ACTIVE')
select to_char(now() at time zone 'Australia/Melbourne','DD Mon HH24:MI') at,
 -- 1 a setting is on, but a whole-university run would skip it (fault U1)
 (select jsonb_object_agg(m,n) from (select m, count(*) n from cut group by 1) q) s1_on_but_skipped,
 (select string_agg(cc||' '||nm||' '||m||' '||split_part(why,':',1)||' '||courses, '; ' order by courses desc) from cut) s1_by_name,
 -- 1b any other setting that is on without a passed test on the confirmed reader (English, awards; S2-Build-2, 1 Jan 2027). Its writers go on, so this is "untested", not "stopped"
 (select jsonb_build_object('n', count(*), 'by_name', string_agg(left(p.canonical_name,30)||' '||s.module||' v'||s.active_version, '; ' order by p.canonical_name)) from pipeline.mapping_module_state s join catalogue.providers p on p.id=s.provider_id, b
   where s.active_version is not null and s.module not in ('fees','intakes') and not exists (select 1 from pipeline.mapping_module_qualifications q where q.provider_id=s.provider_id and q.version=s.active_version and q.module=s.module and q.reader_build=b.build and coalesce((q.result->>'passed')::boolean,false))) s1b_on_but_untested,
 -- 2 a field the mandate names that the one call does not take
 (select jsonb_agg(f) from unnest(array['links','fees','intakes','deadline','aer','english','entry_wording','description','delivery','campus','scholarships']) f
   where not exists (select 1 from pipeline.platform_toolset_settings s where s.key in ('admit_now.university_fields','admit_now.named_course_fields') and s.value ? f)) s2_not_in_one_call,
 -- 3 a field the reader's gate does not know (fault of 15:44)
 (select jsonb_agg(distinct d) from (select security.untether_op_field_v1(o) d from unnest(array['english_policy','english_policy_table','entry_clause','course_entry_rank','course_country_rows']) o) q
   where (select prosrc from pg_proc where proname='svc_cloudflare_reader_v1') !~ ('''' || d || '''') and d <> 'all') s3_gate_unknown,
 -- 4 readings that failed or stand still
 (select jsonb_build_object('failed_items_1h', coalesce(sum(items_failed) filter (where created_at>now()-interval '1 hour'),0), 'open_over_30min', count(*) filter (where finished_at is null and state not in ('done','refused','stopped','failed','cancelled') and created_at between now()-interval '2 days' and now()-interval '30 minutes'),
   'refused_24h', count(*) filter (where refused is not null and created_at>now()-interval '1 day')) from pipeline.reader_jobs where created_at>now()-interval '2 days') s4_readings,
 -- 5 fees of the last day without a receipt (fault F2). S2-Build, 1 Jan 21:00: a receipt is known by its contract, not by its action: an update cycle files the same receipt as mdg_cycle_write (#2774)
 (select count(*) from catalogue.course_fees f where f.created_at>now()-interval '24 hours' and f.status='active'
   and not exists (select 1 from pipeline.admin_control_events e where e.detail->>'contract'='pilot_write_v1' and e.created_at>now()-interval '25 hours' and e.detail->>'table'='catalogue.course_fees' and e.detail->>'row_id'=f.id::text)) s5_fees_without_receipt,
 -- 6 a whole-university run that ended with a field neither read nor explained (fault U2): newest runs of the day
 (select jsonb_agg(jsonb_build_object('bundle',left(x.id::text,8),'skipped',x.skipped)) from (select id, skipped from pipeline.admit_now_bundles where created_at>now()-interval '24 hours' order by created_at desc limit 5) x) s6_runs,
 -- 7 the platform's own jobs: failed, or said "succeeded" while their queue did not move
 (select jsonb_agg(target_code||' '||last_status) from pipeline.rollup_targets where enabled and last_status is distinct from 'succeeded') s7_jobs_not_ok,
 (select count(*) from cron.job_run_details where status='failed' and start_time>now()-interval '1 hour') s7_cron_failed_1h,
 (select jsonb_build_object('last_saved', to_char(max(saved_at) at time zone 'Australia/Melbourne','HH24:MI'), 'still_wanted', (select count(*) from pipeline.uni_adapter_mapping_versions v, b where v.state='active' and security.mapping_requalify_wanted_v1(v.provider_id,v.version)
    and not exists (select 1 from pipeline.mapping_module_qualifications x where x.provider_id=v.provider_id and x.version=v.version and x.reader_build=b.build))) from pipeline.mapping_module_qualifications) s7_carry_over,
 -- 8 a check page that did not pass holds back every replacement and switch-off of that field at its university (S2-Build, release 699 item 5)
 (select jsonb_agg(x order by x) from (select left(p.canonical_name,40)||' '||g.module||' '||coalesce((select k.outcome from pipeline.module_canary_checks k where k.specimen=g.id and k.checked_at is not null order by k.checked_at desc limit 1),'never checked')||' '||coalesce(to_char(g.last_checked_at at time zone 'Australia/Melbourne','DD Mon HH24:MI'),'') x
   from pipeline.module_golden_pages g join catalogue.providers p on p.id=g.provider_id where g.held and g.retired_at is null) q) s8_held_check_pages;
