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
), last_gap as materialized (
  select *,case when not fee then 'fees' when not intake then 'intakes' else 'official_link' end as field
  from au where link::int+fee::int+intake::int=2
), flagged as materialized (
 select a.*,mm.active_version,lc.outcome,lc.held_reasons,lc.evidence_id last_evidence,lc.last_checked_at,
    exists(select from pipeline.manual_locks ml where ml.entity='course' and ml.entity_id=a.id and (ml.field='all' or ml.field ~* case a.field when 'fees' then 'fee|tuition' when 'intakes' then 'date|intake|start' else 'url|link' end)) protected,
    exists(select from pipeline.layer4_review_items ri where ri.entity_id=a.id and ri.status='pending' and ri.field_code ~* case a.field when 'fees' then 'fee|tuition' when 'intakes' then 'date|intake|start' else 'url|link' end) pending
 from last_gap a left join pipeline.mapping_module_state mm on mm.provider_id=a.pid and mm.module=a.field
 left join pipeline.field_check_ledger lc on lc.course_id=a.id and lc.reporting_year=2027 and lc.field=a.field
), by_type as (
 select case when grouping(provider_type)=1 then 'ALL' else provider_type end cohort,
 count(*) n,count(distinct id) courses,count(distinct pid) providers, count(*)filter(where link) linked, count(*)filter(where fee) tuition, count(*)filter(where intake) dated,
 count(*)filter(where link and fee and intake) all_three,
 count(*)filter(where link and fee and intake and fee_review) flagged,
 count(*)filter(where link and fee and intake and bound_equal and stored and not fee_review and provider_active and intl) strict_screen,
 count(*)filter(where link and fee and not intake) needs_intake,
 count(*)filter(where link and intake and not fee) needs_fee,
 count(*)filter(where not link and fee and intake) needs_link,
 count(*)filter(where not link and not fee and not intake) missing_three,
 count(*)filter(where not intl) other_scope,count(*)filter(where not provider_active) provider_exception,
 count(*)filter(where bound_url is not null) bound, count(*)filter(where au.stored) stored,
 count(*)filter(where not link and au.stored) missing_link_has_copy,
 count(*)filter(where old_only) old_only from au group by grouping sets ((),(provider_type))
), gaps as (
 select coalesce(field,'ALL') as field, count(*) n,count(*) filter(where stored) stored, count(*)filter(where protected or pending) protected_or_pending,
 count(*)filter(where outcome='held') held, count(*) filter(where not protected and not pending and outcome is null and stored and intl and provider_active) unassessed_store,
 count(*)filter(where active_version is not null) active_map, count(*)filter(where stored and bound_equal) bound_stored
 from flagged group by grouping sets ((),(field))
), by_pair as (
 select pid,provider,field,active_version,count(*) n,count(*) filter(where stored) stored,
 count(*)filter(where protected or pending) protected_or_pending, count(*)filter(where outcome='held') held,
 count(*)filter(where outcome='held' and last_evidence=eid) held_same_eid,
 count(*)filter(where not protected and not pending and outcome is null and stored and intl and provider_active) unassessed_store,
 count(*)filter(where not provider_active or not intl) scope_check
 from flagged group by 1,2,3,4
), module_reach as (
 select case when provider_type in ('university','university_college') then 'University and university college' else 'Other AU providers' end cohort,
 count(*) courses,count(distinct pid) providers,
 count(distinct pid) filter(where fm.active_version is not null) with_fee_module,
 count(distinct pid) filter(where im.active_version is not null) with_intake_module,
 count(*)filter(where not fee and stored) fee_gap_stored,count(*)filter(where not intake and stored) dated_gap_stored
 from au left join pipeline.mapping_module_state fm on fm.provider_id=au.pid and fm.module='fees'
 left join pipeline.mapping_module_state im on im.provider_id=au.pid and im.module='intakes' group by 1
)
select now() at time zone 'Australia/Melbourne' measured,
 (select json_agg(x order by x.n desc) from by_type x) cohorts,
 (select json_agg(x order by x.n desc) from gaps x) one_missing,
 (select json_agg(x order by x.n desc,x.pid,x.field) from by_pair x) pairs,
 (select json_agg(x order by x.providers) from module_reach x) modules;
