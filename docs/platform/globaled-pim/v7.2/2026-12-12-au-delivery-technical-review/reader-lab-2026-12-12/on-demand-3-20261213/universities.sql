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
) , p as materialized (select pid,provider,provider_type,count(*) as n,count(*) filter(where intl) intl_count,count(*) filter(where link and fee and intake) as complete,count(*)filter(where not link) as links_gap,count(*)filter(where not fee) as fees_gap,count(*)filter(where not intake) as dates_gap,count(*)filter(where not link and fee and intake) as only_link,count(*)filter(where link and not fee and intake) as only_fee,count(*)filter(where link and fee and not intake) as only_date,count(*)filter(where stored and not (link and fee and intake)) as stored_gap from au where provider_type in ('university','university_college') group by 1,2,3), cl as (select provider_id, count(distinct url) filter(where approved_at is not null and withdrawn_at is null) as cals from (select *,source_url as url from pipeline.calendar_qualify_decisions where edition_year=2027) a group by provider_id), fl as (select p.pid, count(distinct l.url) as fee_regs, count(distinct l.url) filter(where l.usable) as usable_schedules from p left join lateral security.field_closure_year_lists_v1(p.pid,2027) l on true group by 1),fd as (select provider_id,count(*)filter(where status='read' and links_found>0 and read_at>now()-interval '45d') as recent_finder, (array_agg(url order by (status='read' and links_found>0) desc nulls last,read_at desc nulls last))[1] as finder from pipeline.provider_course_lists group by 1)
select p.*, coalesce(cl.cals,0) as cal,fl.fee_regs,fl.usable_schedules,coalesce(fd.recent_finder,0) as finder_count,fd.finder from p join fl using(pid) left join fd on fd.provider_id=p.pid left join cl on cl.provider_id=p.pid order by p.provider_type,p.only_fee+p.only_date+p.only_link desc, p.provider;
