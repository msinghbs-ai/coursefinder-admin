-- AU university field and reader export. One SELECT only. No service writes.
-- Check volatility of security.aer_covered_courses_v1 and security.uniscout_verdict_v1 before use.
-- Run as a single query for a consistent statement snapshot. Set yr explicitly for a new cycle.
with params as (select 2027::int as yr),
p as materialized (
  select p.id,coalesce(nullif(btrim(p.display_name),''),p.canonical_name) as name,pt.code as typ,
    p.website,p.address_line1,p.email,p.phone,p.description,p.logo_url,p.enrols_international
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  join ref.provider_types pt on pt.id=p.provider_type_id
  where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active'
    and exists (select 1 from catalogue.courses c where c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international)
), c as materialized (
  select c.id,c.provider_id,c.duration_value,c.duration_unit,c.study_level_id,c.primary_field_id,c.delivery_mode,
    nullif(btrim(c.description),'') is not null has_description,c.study_load,c.empty_reason_code,c.course_code,c.open_to_international
  from catalogue.courses c join p on p.id=c.provider_id where c.lifecycle_status='active' and c.open_to_international
), aer(id) as materialized (select * from security.aer_covered_courses_v1()),
fees as (
  select f.course_id,bool_or(f.fee_type='tuition') reg,bool_or(f.fee_type='provider_current_tuition') any_fee,
    bool_or(f.fee_type='provider_current_tuition' and f.fee_year=yr and f.audience='international' and f.amount>0) yfee,
    bool_or(f.fee_type='provider_current_tuition' and f.fee_year=yr and f.audience='international' and f.amount>0
      and f.basis in ('annual','indicative_annual','current indicative annual international tuition')) annual,
    bool_or(f.fee_type='provider_current_tuition' and f.fee_year=yr and f.audience='international' and f.amount>0
      and f.basis in ('total','total_indicative')) total_fee
  from catalogue.course_fees f join c on c.id=f.course_id cross join params
  where f.status='active' and f.fee_type in ('tuition','provider_current_tuition') group by 1
), dates as (
  select i.course_id,bool_or(i.intake_year=yr) year_label,
    bool_or(i.intake_year=yr and i.start_date>=make_date(yr,1,1) and i.start_date<make_date(yr+1,1,1)) dated,
    bool_or(i.application_deadline is not null) deadline,bool_or(i.intake_year=yr and i.application_deadline is not null) year_deadline
  from catalogue.course_intakes i join c on c.id=i.course_id cross join params where coalesce(i.status,'active')='active' group by 1
), eng as (
  select e.course_id,bool_or(t.code='IELTS' and e.overall_score is not null) ielts,
    bool_or(t.code='IELTS' and coalesce(e.component_scores::text,'') not in ('','{}','[]','null')) bands,
    bool_or(t.code='PTE') pte,bool_or(t.code='TOEFL_IBT') toefl
  from catalogue.course_english_requirements e join c on c.id=e.course_id left join ref.english_tests t on t.id=e.english_test_id
  where e.status='active' group by 1
), cc as (
  select k.course_id,bool_or(nullif(btrim(h.city),'') is not null) city from catalogue.course_campuses k
  join c on c.id=k.course_id left join catalogue.campuses h on h.id=k.campus_id group by 1
), direct_entry as (
  select distinct r.course_id from catalogue.course_entry_requirements r join c on c.id=r.course_id
  where r.status='active' and r.audience in ('international','all')
  and r.kind in ('minimum_grade','prior_qualification','subject_prerequisite','override')
  and r.evidence_id is not null and nullif(btrim(r.quote),'') is not null
), facts as materialized (
  select c.*,fees.reg,fees.any_fee,fees.yfee,fees.annual,fees.total_fee,dates.course_id is not null has_intake,dates.year_label,
    dates.dated,dates.deadline,dates.year_deadline,eng.course_id is not null has_english,eng.ielts,eng.bands,eng.pte,eng.toefl,
    cc.course_id is not null has_campus,cc.city,aer.id is not null as aer_covered,
    direct_entry.course_id is not null direct_aer,
    (aer.id is not null or exists(select from catalogue.course_academic_options o where o.course_id=c.id)) academic,
    exists(select from catalogue.course_links l where l.course_id=c.id and l.status='active' and l.link_type='official_course') official,
    exists(select from pipeline.coverage_course_pages pg join pipeline.evidence_artifacts e on e.id=pg.evidence_id
      where pg.course_id=c.id and pg.provider_id=c.provider_id and pg.status='bound' and e.storage_path is not null
        and nullif(e.content_hash,'') is not null) stored
  from c left join fees on fees.course_id=c.id left join dates on dates.course_id=c.id
    left join eng on eng.course_id=c.id left join cc on cc.course_id=c.id
    left join direct_entry on direct_entry.course_id=c.id left join aer on aer.id=c.id
), totals as (
  select provider_id,count(*) courses,count(*) filter(where official) official_url,count(*) filter(where stored) stored,
    count(*) filter(where reg) registered_tuition,count(*) filter(where any_fee) provider_tuition,count(*) filter(where yfee) fee_y,
    count(*) filter(where annual) annual_y,count(*) filter(where total_fee) total_y,
    count(*) filter(where has_intake) intakes,count(*) filter(where year_label) intake_y,count(*) filter(where dated) dated_y,
    count(*) filter(where deadline) deadline,count(*) filter(where year_deadline) deadline_y,
    count(*) filter(where has_english) english,count(*) filter(where ielts) ielts,count(*) filter(where bands) bands,
    count(*) filter(where pte) pte,count(*) filter(where toefl) toefl,
    count(*) filter(where academic) academic_entry,count(*) filter(where aer_covered) aer,count(*) filter(where direct_aer) direct_aer,
    count(*) filter(where has_description) description,count(*) filter(where duration_value is not null) duration,
    count(*) filter(where duration_value is not null and nullif(btrim(duration_unit),'') is not null) duration_unit,
    count(*) filter(where has_campus) campus,count(*) filter(where city) campus_city,
    count(*) filter(where study_level_id is not null) level,count(*) filter(where primary_field_id is not null) field_of_study,
    count(*) filter(where nullif(btrim(delivery_mode),'') is not null) delivery,count(*) filter(where open_to_international is not null) international,
    count(*) filter(where study_load is not null) v3_study_load,count(*) filter(where not has_campus and empty_reason_code is not null) v3_empty_reason,
    count(*) filter(where nullif(btrim(course_code),'') is not null) course_code,
    count(*) filter(where stored and yfee is not true) stored_fee_gaps,
    count(*) filter(where stored and dated is not true) stored_date_gaps,
    count(*) filter(where stored and not has_english) stored_english_gaps,
    count(*) filter(where stored and not aer_covered) stored_aer_gaps,
    count(*) filter(where stored and not has_description) stored_desc_gaps,
    count(*) filter(where stored and year_deadline is not true) stored_deadline_gaps
  from facts group by 1
), aw as (
  select s.provider_id,count(*) awards,
    count(*) filter(where s.award_amount is not null or s.award_percentage is not null) s_award_value,
    count(*) filter(where s.application_close_date is not null) s_close_date,
    count(*) filter(where exists(select from scholarship.course_mappings m where m.scholarship_id=s.id)) s_course_links,
    count(*) filter(where s.publication_status='published') s_published,
    count(*) filter(where s.application_open_date is not null) s_open,
    count(*) filter(where s.application_required is not null) s_apply,
    count(*) filter(where s.application_required=false) s_auto,
    count(*) filter(where s.academic_year is not null) s_year,
    count(*) filter(where s.audience is not null and s.audience::text not in ('unknown','')) s_audience,
    count(*) filter(where s.evidence_id is not null) s_evidence,
    count(*) filter(where s.source_url is not null and btrim(s.source_url)<>'') s_url,
    count(*) filter(where s.award_duration_basis is not null) s_duration,
    count(*) filter(where exists(select from pipeline.scholarship_pages sp where sp.scholarship_id=s.id and sp.evidence_id is not null)) s_detail,
    count(*) filter(where exists(select from scholarship.coverage v where v.scholarship_id=s.id)) s_components,
    count(*) filter(where exists(select from pipeline.scholarship_round_states rs where rs.scholarship_id=s.id and rs.state='closed_round') and s.publication_status='published') s_closed_published
  from scholarship.scholarships s join p on p.id=s.provider_id where s.lifecycle_status='active' group by 1
), inst as (
  select p.id, (nullif(btrim(p.website),'') is not null)::int p_website,(nullif(btrim(p.address_line1),'') is not null)::int p_address,
    (nullif(btrim(p.email),'') is not null or nullif(btrim(p.phone),'') is not null)::int p_contact,
    (nullif(btrim(p.description),'') is not null)::int p_description,1::int p_type,(p.enrols_international is not null)::int p_international,
    (nullif(btrim(p.logo_url),'') is not null or exists(select from catalogue.provider_assets a where a.provider_id=p.id and a.asset_type='logo'))::int p_logo,
    exists(select from catalogue.campuses k where k.provider_id=p.id)::int p_campuses,
    exists(select from catalogue.campuses k where k.provider_id=p.id and k.status='active')::int active_campus,
    exists(select from catalogue.campuses k where k.provider_id=p.id and k.status='active' and k.is_primary)::int v3_campus_primary,
    exists(select from catalogue.provider_accreditations k where k.provider_id=p.id and k.status='active')::int v3_accreditations,
    exists(select from catalogue.provider_registrations k where k.provider_id=p.id)::int p_registrations,
    (select count(*) from catalogue.provider_entry_matrix m where m.provider_id=p.id and m.status='active') matrix_rows
  from p
), active_maps as (
 select m.provider_id,jsonb_object_agg(m.module,jsonb_build_array(m.active_version,b.version_tested,b.bound,b.reader_build,b.state,
 to_char(m.updated_at at time zone 'Australia/Melbourne','YYYY-MM-DD HH24:MI'))) as active
 from pipeline.mapping_module_state m join p on m.provider_id=p.id left join pipeline.mapping_qualification_binding_v1 b on b.provider_id=m.provider_id and b.version=m.active_version
 group by 1
), rules as (
 select provider_id,jsonb_object_agg(field,keys) overrides from (
 select r.provider_id,r.field,string_agg(distinct r.rule_key,', ' order by r.rule_key) keys from pipeline.reader_rules r join p on p.id=r.provider_id
 where r.state='active' and r.scope='provider' group by 1,2) k group by 1
), latest as (
 select provider_id,jsonb_object_agg(field,jsonb_build_array(outcome,reason,to_char(last_judged_at at time zone 'Australia/Melbourne','YYYY-MM-DD HH24:MI'))) judgements
 from (select distinct on(j.provider_id,j.field) j.provider_id,j.field,j.outcome,j.reason,j.last_judged_at
 from pipeline.d74_job_judgements j join p on p.id=j.provider_id cross join params where j.reporting_year=yr
 order by j.provider_id,j.field,j.last_judged_at desc,j.job_id desc) g group by 1
), config as (
 select (select build from pipeline.reader_build_confirmations where superseded_at is null order by confirmed_at desc limit 1) confirmed,
   (select jsonb_object_agg(module,jsonb_build_array(reader_route,state,fields)) from pipeline.module_registry) registry
), numbered as (
 select p.id,p.name,p.typ,row_number() over(order by p.name,p.id) rn from p
)
select n.id,n.name,n.typ,yr,to_char(statement_timestamp() at time zone 'Australia/Melbourne','YYYY-MM-DD HH24:MI:SS') stamp,
 (to_jsonb(t)-'provider_id') || (to_jsonb(i)-'id') || coalesce(to_jsonb(a)-'provider_id','{}'::jsonb) metrics,
 cfg.confirmed,case when n.rn=1 then cfg.registry end as registry,am.active,r.overrides,l.judgements,
 security.uniscout_verdict_v1(n.id) as scout,
 (select string_agg(x.state||' v'||x.version::text,', ' order by x.version,x.id) from pipeline.aer_table_mappings x where x.provider_id=n.id) as aer_tables,
 (select jsonb_build_array(x.discovery_status,x.candidates,x.candidates_read,x.disposition,to_char(x.refreshed_at at time zone 'Australia/Melbourne','YYYY-MM-DD HH24:MI'))
    from pipeline.scholarship_provider_coverage x where x.provider_id=n.id) as scholarship
from numbered n join totals t on t.provider_id=n.id join inst i on i.id=n.id left join aw a on a.provider_id=n.id
left join active_maps am on am.provider_id=n.id left join rules r on r.provider_id=n.id
left join latest l on l.provider_id=n.id cross join config cfg cross join params
order by n.rn;
