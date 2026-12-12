-- Rehearsal only, no capture or setting change. Use the earlier official How to apply route only for original overview URLs.
with cfg as materialized (
 select provider_id, mapping from pipeline.uni_adapter_mapping_versions where provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' and version=56 and state='active'
), src as materialized (
 select c.id course_id,c.course_code, o.page_url as base_url, o.created_at, p.evidence_id, o.page_actions,
 regexp_replace(o.page_url,'/+$','')||'/how-to-apply' as candidate,
 cfg.mapping, cfg.provider_id, t.output->>'text' as current_text
 from cfg join pipeline.ondemand_crawls o using(provider_id) join pipeline.ondemand_crawl_pages p on p.crawl_id=o.id
 join catalogue.courses c on c.id=substring(o.reason from 'capture of course ([0-9a-f-]{36}) through')::uuid and c.provider_id=cfg.provider_id
 left join lateral (select j.output from pipeline.reader_job_results j where j.evidence_id=p.evidence_id and j.evidence_sha256=p.sha256 and j.route='page_text_v1' and j.status='ok' order by recorded_at desc limit 1) t on true
 where o.created_at>=timestamptz '2026-12-13 00:00:00+11' and o.created_at<timestamptz '2026-12-13 00:55:00+11' and o.requested_via='course_cycle' and o.state='done' and o.mapping_version=56
), alt as materialized (
 select s.*,b.eid,b.source_url,b.body,b.sha,b.built,b.at_time
 from src s left join lateral (
 select a.id eid,a.source_url,j.output->>'text' body,a.content_hash sha,j.reader_build built,a.captured_at at_time
 from pipeline.evidence_artifacts a join pipeline.reader_job_results j on j.evidence_id=a.id and j.evidence_sha256=a.content_hash
 join pipeline.ondemand_crawl_pages p on p.evidence_id=a.id and p.sha256=a.content_hash join pipeline.ondemand_crawls o on o.id=p.crawl_id
 where o.provider_id=s.provider_id and o.page_actions=s.page_actions and o.page_url in (s.candidate,s.candidate||'/') and a.source_url in (s.candidate,s.candidate||'/')
 and s.base_url ~ '^https://study[.]unimelb[.]edu[.]au/find/courses/[^/?#]+/[^/?#]+/?$'
 and a.storage_path is not null and a.captured_at<s.created_at and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false'
 order by a.captured_at desc,j.recorded_at desc limit 1) b on true
)
select alt.course_id,course_code,base_url, alt.evidence_id, security.declared_view_url_v1(provider_id,base_url,2027)->>'url'=base_url as resolver_returns_overview,
 case when current_text is not null then security.capture_vet_v1(course_id,current_text,mapping) end as overview_check,
 source_url as prior_tab_url,eid as prior_evidence,sha as prior_hash,built as prior_reader,at_time as prior_capture,
 case when eid is not null then security.d74_same_course_page_v2(provider_id,base_url,source_url) end as same_course,
 case when eid is not null then security.capture_vet_v1(course_id,body,mapping) end as earlier_tab_check,
 case when eid is not null then body ~* 'You are considered an international student' end as marker,
 case when eid is not null then body like '%2027%' end as mentions_2027,
 fr.output->>'intake_status' as intake_status, fr.output->>'intake_month_only_seen' as month_only_seen, fr.job_id as prior_fields_job, fr.reader_build as field_build, fr.output->>'cricos' as fields_code, 
 array(select distinct v->>'date' from jsonb_array_elements(case when jsonb_typeof(fr.output->'intakes')='array' then fr.output->'intakes' else '[]'::jsonb end) v where v->>'date' ~ '^2027-[0-9]{2}-[0-9]{2}$' order by 1) as read_dates,
 array(select distinct k.start_date::text from catalogue.course_intakes k where k.course_id=alt.course_id and k.intake_year=2027 and k.status='active' and k.start_date is not null order by 1) as active_dates,
 array(select distinct k.start_date::text from catalogue.course_intakes k where k.course_id=alt.course_id and k.intake_year=2027 and k.status='active' and k.start_date is not null and k.evidence_id=alt.eid order by 1) as from_prior_copy,
 (select string_agg(distinct concat_ws(' ',ll.outcome, ll.held_reasons::text),',') from pipeline.field_check_ledger ll where ll.course_id=alt.course_id and ll.field='intakes' and ll.reporting_year=2027) as current_check
 from alt left join lateral(select j.job_id,j.reader_build,j.output from pipeline.reader_job_results j where j.evidence_id=alt.eid and j.evidence_sha256=alt.sha and j.route='fields_v1' and j.status='ok' order by j.recorded_at desc,j.job_id desc limit 1) fr on true order by 2,3;
