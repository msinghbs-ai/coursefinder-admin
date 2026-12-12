-- Read only. AU, 2027. Use fxcwkweaxjtknorudmwp only. No activation or admission.
-- Page with the last tuple returned. Preserve prior results and skip unchanged or held inputs. Never submit this list to a writer.
-- Last tuple (pid, field, id). Narrow screen only. This is not the full course set.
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
), examine as materialized (
  select * from flagged where not protected and not pending and outcome is null and stored and intl and provider_active
), pins as materialized (
  select p.pid,security.d74_rules_sha_v1(p.pid,2027) rules_sha,
  (select build from pipeline.reader_build_confirmations where superseded_at is null order by confirmed_at desc limit 1) confirmed
  from (select distinct pid from examine) p
), seen as materialized (
  select x.id,x.code,x.pid,x.provider,x.field,x.eid,x.sha,x.bound_url,x.bound_equal,x.active_version,
   r.job_id,r.reader_build,r.settings_sha256,r.output->>'cricos' printed,r.output->>'international_view' intl_view,
   r.output#>>'{d74_proof,rules_sha}' observed_rules,p.rules_sha,p.confirmed,
   exists(select from catalogue.course_registrations rg where rg.course_id=x.id and upper(rg.registration_code)=upper(x.code) and rg.status='active') registered,
   exists(select from pipeline.bulk_admission_receipts a where a.course_id=x.id and a.field=x.field and a.reporting_year=2027) bulk_history,
   exists(select from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on d.batch_id=b.id where d.course_id=x.id and b.field=x.field and b.reporting_year=2027) d74_history
   from examine x join pins p on p.pid=x.pid
   left join lateral (select r.job_id,r.reader_build,r.settings_sha256,r.output from pipeline.reader_job_item_results r
     where r.evidence_id=x.eid and r.evidence_sha256=x.sha and r.route='fields_v1' and r.status='ok'
     order by r.recorded_at desc,r.job_id limit 1) r on true
), prioritised as (
 select s.*,case
 when bulk_history or d74_history then 'prior decision'
 when not registered then 'no active registration match'
 when field='official_link' then 'individual identity review'
 when not bound_equal then 'check source URL against active links'
 when active_version is null then 'no active module in this route'
 when job_id is null then 'no matching successful stored field read'
 when confirmed is null or reader_build is distinct from confirmed then 'reader version differs or unavailable'
 when observed_rules is null or observed_rules is distinct from rules_sha then 'rules differ or unknown'
 when upper(printed) is distinct from upper(code) then 'no exact reader primary code'
 when intl_view is distinct from 'true' then 'international view unproved'
 else 'inspect full proof' end as route from seen s
)
select provider,pid,field,code,id,route,bound_url,eid,sha,registered,printed,intl_view,active_version,
       job_id,reader_build,confirmed,settings_sha256,observed_rules,rules_sha,d74_history,bulk_history
from prioritised
where (pid,field,id)>('00000000-0000-0000-0000-000000000000'::uuid, ''::text, '00000000-0000-0000-0000-000000000000'::uuid)
order by pid,field,id limit 25;
