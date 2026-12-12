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
) , raw as materialized (select cp.evidence_id,cp.evidence_sha256,cp.kind,cp.job_id, cp.proved_at,v->>'course_id' as target,cp.inputs_key from pipeline.d74_proof_checkpoints cp cross join lateral jsonb_array_elements(cp.proof_rows) as v where cp.reporting_year=2027 and cp.kind in ('fees','intakes') and cp.proved_at>=now()-interval '24 hours' and v->>'reason'='ROW_VERIFIED') select distinct a.pid,a.id,a.code,r.kind,r.job_id, r.evidence_id, security.d74_job_mapping_qualified_v1(a.pid,r.job_id) qualified, security.d74_proof_key_v1(a.pid,r.kind,2027)=r.inputs_key current_key, security.field_closure_admitted_v1(a.id,r.kind,2027) engine_present, h.held_reasons,h.outcome, (select array_agg(distinct d.reason) from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id where d.course_id=a.id and d.evidence_id=r.evidence_id and b.field=r.kind and b.reporting_year=2027) reasons from raw r join au a on a.eid=r.evidence_id and a.id::text=r.target and a.sha=r.evidence_sha256 left join pipeline.field_check_ledger h on h.course_id=a.id and h.field=r.kind and h.reporting_year=2027 where a.provider_type='university' and a.intl and a.provider_active and a.link and a.bound_equal and a.stored and ((r.kind='fees' and not a.fee) or (r.kind='intakes' and not a.intake)) order by 1,3;
