-- Read only. No jobs submitted. Check current scope, inputs, spend, and controls before any service request.
-- Read only. AU, 2027. Use fxcwkweaxjtknorudmwp only. No activation or admission.
with links as materialized (
  select course_id, array_agg(distinct url) urls
  from catalogue.course_links
  where link_type='official_course' and status='active' and (audience='international' or audience is null)
    and url ~* '^https?://' and (valid_from is null or valid_from <= (now() at time zone 'Australia/Melbourne')::date)
    and (valid_to is null or valid_to >= (now() at time zone 'Australia/Melbourne')::date)
  group by course_id
), fees as materialized (
  select course_id, bool_or(fee_year=2027 and amount>0 and currency_code='AUD' and basis is not null and evidence_id is not null) fee,
         bool_or(fee_year<2027) old_fee, bool_or(fee_year>=2027) this_or_later
  from catalogue.course_fees
  where status='active' and fee_type='provider_current_tuition' and audience='international'
  group by course_id
), dates as materialized (
  select course_id, bool_or(intake_year=2027 and start_date>=date '2027-01-01' and start_date<date '2028-01-01' and evidence_id is not null) intake
  from catalogue.course_intakes where status='active' group by course_id
), au as materialized (
  select c.id, c.course_code code, p.id pid, p.display_name provider, coalesce(pt.code,'unclassified') provider_type,
    c.open_to_international is true intl, p.lifecycle_status='active' provider_active,
    l.course_id is not null link, coalesce(f.fee,false) fee, coalesce(d.intake,false) intake,
    coalesce(f.old_fee and not f.this_or_later,false) old_only, cp.url bound_url, cp.evidence_id eid, e.content_hash sha, (e.storage_path is not null and nullif(e.content_hash,'') is not null) stored,
    coalesce(cp.url=any(l.urls),false) bound_equal,
    coalesce(p.id='141c895b-9fd5-4c10-9427-bf457593de37' or
      (p.id='e47a940d-186f-4a17-bb22-2b794b73248c' and c.course_code in ('048422D','048424B','048425A')),false) fee_review
  from catalogue.courses c
    join catalogue.providers p on p.id=c.provider_id join ref.countries co on co.id=p.country_id and co.iso_alpha2='AU'
    left join ref.provider_types pt on pt.id=p.provider_type_id
    left join links l on l.course_id=c.id left join fees f on f.course_id=c.id left join dates d on d.course_id=c.id
    left join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.provider_id=c.provider_id and cp.status='bound'
    left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
  where c.lifecycle_status='active'
) , scope as materialized (
 select a.*,v.field,v.attr,(a.link::int+a.intake::int+a.fee::int=2) last_field
 from au a cross join lateral (values ('official_link','official_url',a.link),('fees','provider_tuition',a.fee),('intakes','intakes',a.intake)) v(field,attr,done)
 where a.provider_type in ('university','university_college') and not v.done
), targets as materialized (
 select a.*,g.action,g.outcome_class,g.reason,g.checked_at,g.inputs->>'page_sha256' page_sha,g.inputs->>'read_build' read_build,g.inputs->>'intended_build' intended_build,
   g.inputs->>'mapping_version' selected_map, g.inputs->>'read_mapping' read_map,mm.active_version,h.outcome,h.held_reasons,
   h.evidence_id previous_evidence,h.last_checked_at,coalesce(ec.paused,false) paused,
   exists(select 1 from pipeline.manual_locks l where l.entity='course' and l.entity_id=a.id and (l.field='all' or l.field~*case a.field when 'fees' then 'fee|tuition' when 'intakes' then 'date|intake|start' else 'url|link' end)) protected,
   exists(select 1 from pipeline.layer4_review_items l where l.entity_id=a.id and l.status='pending' and l.field_code~*case a.field when 'fees' then 'fee|tuition' when 'intakes' then 'date|intake|start' else 'url|link' end) pending
 from scope a left join pipeline.gap_controller_state g on g.course_id=a.id and g.attribute=a.attr and g.reporting_year=2027 and g.resolved_at is null 
 left join pipeline.field_check_ledger h on h.course_id=a.id and h.field=a.field and h.reporting_year=2027
 left join pipeline.mapping_module_state mm on mm.provider_id=a.pid and mm.module=a.field
 left join pipeline.engine_provider_controls ec on ec.provider_id=a.pid
), plan as materialized (
 select t.*,
 case when paused then 'PROVIDER_PAUSED'
      when not intl or not provider_active then 'SCOPE_CHECK'
      when protected or pending or action='held' then 'LOCK_OR_REVIEW'
      when field='fees' and fee_review then 'DISPUTED'
      when field='official_link' then case when stored then 'VERIFY_COURSE_LINK' else 'FIND_COURSE_LINK' end
      when not link then 'AWAIT_COURSE_LINK'
      when action in ('fee_list','fee_list_wait') then 'CHECK_FEE_SCHEDULE'
      when action='calendar_decision' then 'CHECK_CALENDAR'
      when action='refind_page' or not bound_equal then 'VERIFY_BINDING'
      when not stored then 'FIND_STORED_COPY'
      when action='rule_needed' or active_version is null then 'CHECK_MAPPING_OR_CENTRAL_SOURCE'
      when outcome='held' and previous_evidence=eid then 'CHECK_CHANGED_INPUTS'
      when action='queue_read' and sha=page_sha and (read_build is distinct from intended_build or read_map is distinct from selected_map)
      and selected_map=active_version::text then 'CHECK_READ_CONTRACT'
      when outcome_class='not_published_for_year' or outcome_class='not_on_this_page' then 'ALTERNATE_SOURCE_OR_EDITION'
      when action='recapture_declared_view' or outcome_class='identity_unresolved' then 'VERIFY_INTERNATIONAL_VIEW'
      else 'CHECK_PROOF_AND_DECISION' end next_action
 from targets t
), ranked as (
 select plan.*,row_number() over (partition by pid,field,next_action order by last_field desc,checked_at nulls first,id) turn from plan
)
, candidate as materialized (
 select t.*, v.version, e.entity_id, e.source_url,security.read_needed_v1(e.id,'fields_v1')->>'decision' as need
 from ranked t join pipeline.evidence_artifacts e on e.id=t.eid and e.content_hash=t.sha
 join lateral (select version from pipeline.uni_adapter_mapping_versions m where m.provider_id=t.pid and m.state in ('active','qualified') order by version desc limit 1) v on v.version=t.active_version
 where t.provider_type='university' and next_action='CHECK_READ_CONTRACT' and t.intended_build=security.toolset_setting('pipeline','cycle.intended_reader_build')#>>'{}' and pipeline.evidence_provider_v1(e.entity_id,e.metadata,e.id)=t.pid
), assessment as materialized (
 select c.*,case when c.entity_id is distinct from c.id then 'CHECK_SHARED_COPY'
 when c.source_url is distinct from c.bound_url then 'CHECK_URL'
 when c.need not in ('needed','reread_due') or c.need is null then 'PAGE_SKIP_UNRESOLVED'
 when exists(select from pipeline.reader_job_items it join pipeline.reader_jobs j on j.id=it.job_id where it.evidence_id=c.eid and j.route='fields_v1' and j.state not in ('failed','done','refused')) then 'IN_FLIGHT'
 when exists(select from pipeline.reader_job_results r join pipeline.reader_job_manifests m on m.job_id=r.job_id where r.evidence_id=c.eid and r.route='fields_v1' and r.status='ok' and r.evidence_sha256=c.sha and r.reader_build=c.intended_build and m.fee_year=2027 and m.mappings @> jsonb_build_array(jsonb_build_object('provider_id',c.pid::text,'mapping_version',c.version))) then 'ALREADY_READ'
 when exists(select from pipeline.reader_job_manifests m where m.route='fields_v1' and m.created_at>now()-interval '6 hours' and m.items @> jsonb_build_array(jsonb_build_object('evidence_id',c.eid))) then 'RECENT_SUBMISSION'
 else 'PREVIEW_ONLY' end as result from candidate c
), pages as (
 select pid,eid,sha,version,intended_build,result,bool_or(last_field) as priority, array_agg(distinct code) as codes,array_agg(distinct field) as fields from assessment group by 1,2,3,4,5,6
)
select pid as provider_id, version, intended_build, result, count(*) as pages, count(*) filter(where priority) as last_field_pages,
 case when result='PREVIEW_ONLY' then jsonb_build_object('p_provider',pid,'p_route','fields_v1','p_evidence',(array_agg(eid order by priority desc,eid))[1:15],'p_fee_year',2027,'p_reason','AU three-field on-demand stored-page review 2027') end as request,
 case when result='PREVIEW_ONLY' then (array_agg(jsonb_build_object('eid',eid,'sha256',sha,'codes',codes,'fields',fields) order by priority desc,eid))[1:15] end as audit
 from pages group by pid,version,intended_build,result order by result,4,1;
