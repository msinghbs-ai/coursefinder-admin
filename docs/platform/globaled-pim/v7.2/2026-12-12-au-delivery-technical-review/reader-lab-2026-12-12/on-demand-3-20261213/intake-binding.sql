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
) , pending as materialized (
select a.*,r.job_id,r.reader_build, r.output->>'international_view' intl_view, r.output->'intakes' intakes
from au a join lateral (select job_id,reader_build,output from pipeline.reader_job_results r where r.route='fields_v1' and r.status='ok' and r.evidence_id=a.eid and r.evidence_sha256=a.sha order by r.recorded_at desc limit 1) r on true
where a.stored and a.link and a.fee and not a.intake and not exists(select 1 from pipeline.field_check_ledger x where x.course_id=a.id and x.field='intakes' and x.reporting_year=2027)
 and not exists (select 1 from pipeline.manual_locks ml where ml.entity='course' and ml.entity_id=a.id and (ml.field='all' or ml.field ~* 'date|intake|start'))
), dated as materialized (
select p.*,exists (select from jsonb_array_elements(p.intakes) f where f->>'kind'='month') month_kind from pending p
where jsonb_typeof(p.intakes)='array' and exists(select from jsonb_array_elements(p.intakes) f where f->>'date' like '2027-%')
), proof as materialized (
select distinct on (a.id) a.id,pc.job_id,pc.proved_at,pc.proof_rows from dated a left join pipeline.d74_proof_checkpoints pc on pc.evidence_id=a.eid and pc.evidence_sha256=a.sha and pc.reporting_year=2027 and pc.kind='intakes' order by a.id,pc.proved_at desc nulls last
), d as materialized (
select distinct d.course_id from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id where b.field='intakes' and b.reporting_year=2027 and d.course_id in (select id from dated)
), checks as (
select a.pid, a.id, a.code, a.eid,a.job_id as reading, pr.job_id proving, a.month_kind, a.reader_build,a.bound_equal,di.course_id is not null as judged, a.intl_view,
 not a.month_kind and a.reader_build=(select value#>>'{}' from pipeline.platform_toolset_settings where toolset_key='pipeline' and key='cycle.intended_reader_build') and a.intl_view='true' and a.bound_equal and a.intl and a.provider_active and di.course_id is null and not exists (select 1 from pipeline.layer4_review_items r where r.entity_id=a.id and r.status='pending' and r.field_code ~* 'date|intake|start') as first_check, 
 array(select distinct x->>'reason' from jsonb_array_elements(pr.proof_rows) x where x->>'course_id'=a.id::text order by 1) own_reasons,
 array(select distinct x->>'reason' from jsonb_array_elements(pr.proof_rows) x order by 1) page_reasons,
 exists(select from pipeline.d74_proved_rows rr where rr.evidence_id=a.eid and rr.field='intakes' and rr.reporting_year=2027 and rr.evidence_sha256=a.sha and rr.portable) has_portable
 from dated a join proof pr on pr.id=a.id left join d di on di.course_id=a.id)
select ch.code, ch.first_check, ch.judged, ch.own_reasons, ch.page_reasons, 
(select count(distinct g.course_id) from pipeline.coverage_course_pages g where g.evidence_id=ch.eid and g.status='bound') bound_count, 
(select count(distinct g.course_id) from catalogue.course_links g where g.url=a.bound_url and g.status='active' and g.link_type='official_course') as linked_count,
(select count(*) from jsonb_array_elements(pr.proof_rows) v where v->>'course_id' is null) no_id, 
(select count(*) from jsonb_array_elements(pr.proof_rows) v where v->>'course_id' is not null and v->>'course_id'<>a.id::text) other_id,
(select count(*) from pipeline.d74_proof_checkpoints ck cross join lateral jsonb_array_elements(ck.proof_rows) v where ck.kind='intakes' and ck.reporting_year=2027 and ck.evidence_id=ch.eid and ck.evidence_sha256=a.sha and v->>'course_id'=ch.id::text) prior_matches
from checks ch join proof pr on pr.id=ch.id join au a on a.id=ch.id order by ch.first_check desc nulls last,ch.code;
