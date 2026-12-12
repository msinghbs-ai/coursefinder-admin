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
),
f as (
 select c.provider_id,count(*) fee_rows,count(*) filter(where nullif(btrim(f.currency_code),'') is not null) f_currency,
 count(*) filter(where nullif(btrim(f.basis),'') is not null) f_basis,count(*) filter(where f.fee_year is not null) f_year
 from c join catalogue.course_fees f on f.course_id=c.id and f.status='active' and f.audience='international'
 and f.fee_type='provider_current_tuition' group by 1
), e as (
 select c.provider_id,count(*) test_rows,count(*) filter(where e.english_test_id is not null) test_id,count(*) filter(where e.overall_score is not null) test_score,
 count(*) filter(where coalesce(e.component_scores::text,'') not in ('null','[]','{}','')) test_bands,
 count(*) filter(where nullif(btrim(e.score_grade::text),'') is not null) test_grade,
 count(*) filter(where coalesce(e.subtest_grades::text,'') not in ('null','[]','{}','')) test_subgrades
 from c join catalogue.course_english_requirements e on e.course_id=c.id and e.status='active' group by 1
), r as (
 select c.provider_id,count(*) intake_rows,count(*) filter(where i.intake_year is not null) i_year,
 count(*) filter(where nullif(btrim(i.intake_label),'') is not null) i_label,
 count(*) filter(where i.start_date is not null) i_date
 from c join catalogue.course_intakes i on i.course_id=c.id and coalesce(i.status,'active')='active' group by 1
), a as (
 select x.provider_id,count(*) entry_rows,count(*) filter(where nullif(btrim(x.country_code),'') is not null) a_country,
 count(*) filter(where nullif(btrim(x.qualification_name),'') is not null) a_qualification,
 count(*) filter(where nullif(btrim(x.min_grade),'') is not null) a_grade,
 count(*) filter(where nullif(btrim(x.grade_scale),'') is not null and x.grade_scale<>'none') a_scale,
 count(*) filter(where coalesce(x.routes::text,'') not in ('null','[]','{}','')) a_routes
 from catalogue.provider_entry_matrix x join p on p.id=x.provider_id where x.status='active' group by 1
), s as (
 select s.provider_id,count(*) award_rows,count(*) filter(where nullif(btrim(s.stable_key),'') is not null) a_key,
 count(*) filter(where s.award_amount is not null) a_amount,count(*) filter(where s.award_percentage is not null) a_pct,
 count(*) filter(where s.award_amount is not null and nullif(btrim(s.award_currency_code),'') is not null) a_currency,
 count(*) filter(where s.award_value_is_maximum is not null) a_maxflag,
 count(*) filter(where nullif(btrim(s.award_fee_basis),'') is not null) a_basis,
 count(*) filter(where s.award_value_text is not null and btrim(s.award_value_text)<>'') a_text
 from scholarship.scholarships s join p on p.id=s.provider_id where s.lifecycle_status='active' group by 1
), raw as (
 select k.provider_id,count(*) course_rows,count(*) filter(where nullif(btrim(t.course_url),'') is not null) raw_url
 from c k join catalogue.courses t on t.id=k.id group by 1
)
select p.id,to_char(statement_timestamp() at time zone 'Australia/Melbourne','YYYY-MM-DD HH24:MI:SS') stamp,
  (to_jsonb(raw)-'provider_id')||coalesce(to_jsonb(f)-'provider_id','{}')||coalesce(to_jsonb(e)-'provider_id','{}')
  ||coalesce(to_jsonb(r)-'provider_id','{}')||coalesce(to_jsonb(a)-'provider_id','{}')||coalesce(to_jsonb(s)-'provider_id','{}') metrics
from p join raw on raw.provider_id=p.id left join f on f.provider_id=p.id left join e on e.provider_id=p.id
left join r on r.provider_id=p.id left join a on a.provider_id=p.id left join s on s.provider_id=p.id order by p.name,p.id;
