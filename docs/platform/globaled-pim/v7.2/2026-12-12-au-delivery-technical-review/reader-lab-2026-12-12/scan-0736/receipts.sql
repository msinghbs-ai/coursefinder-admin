-- Read only. AU, 2027. Use fxcwkweaxjtknorudmwp only. No activation or admission.
-- Melbourne midnight to 07:36 exclusive on 13 Dec 2026. Change both UTC bounds and the final 15 minute boundary together.
with t as(select '2026-12-12 13:00Z'::timestamptz a, '2026-12-12 20:36Z'::timestamptz b), rr as materialized (select a.id as receipt_id,'bulk' as src,a.course_id,a.provider_id,a.reporting_year,a.evidence_id,a.field,a.value as v,a.received_at as stamp from pipeline.bulk_admission_receipts a,t where a.received_at>=t.a and a.received_at<t.b and outcome='admitted' union all select d.receipt_id,'d74',d.course_id,b.provider_id,b.reporting_year,d.evidence_id,b.field,d.proposed_value,b.created_at from pipeline.d74_field_batches b join pipeline.d74_row_dispositions d on d.batch_id=b.id,t where b.created_at>=t.a and b.created_at<t.b and d.reason='ADMITTED'), tested as (
  select r.src,r.field,r.stamp,r.receipt_id,r.course_id,r.provider_id,c.course_code,
    case when src='bulk' then 'bulk admitted' else e.detail->>'write' end as write_kind,
    case when src='d74' then e.action='pilot_write_v1' and e.detail->>'by'='D74' and e.detail->>'course_id'=r.course_id::text and e.area=r.field
          and e.created_at>=t.a and e.created_at<t.b else true end as receipt_matches,
    case r.field
      when 'fees' then exists(select from catalogue.course_fees f where f.course_id=r.course_id and f.audience='international'
        and f.fee_type='provider_current_tuition' and f.fee_year=r.reporting_year and f.status='active' and f.evidence_id=r.evidence_id and f.amount=(v->>'amount')::numeric)
      when 'intakes' then exists(select from catalogue.course_intakes i where i.course_id=r.course_id and i.intake_year=r.reporting_year
        and i.start_date=(v->>'start_date')::date and i.campus_id is not distinct from (v->>'campus_id')::uuid and i.status='active' and i.evidence_id=r.evidence_id)
      when 'english' then exists(select from catalogue.course_english_requirements h where h.course_id=r.course_id and h.evidence_id=r.evidence_id
        and h.status='active' and h.overall_score=(v->>'overall_score')::numeric and h.component_scores=v->'component_scores')
    end as matches_now,
    r.field='fees' and not exists(select from catalogue.course_fees f where f.course_id=r.course_id and f.fee_year=r.reporting_year
        and f.fee_type='provider_current_tuition' and f.audience='international' and f.created_at<t.a) as no_fee_history
  from rr r join catalogue.courses c on c.id=r.course_id
  left join pipeline.admin_control_events e on r.src='d74' and e.id=r.receipt_id cross join t
)
select coalesce(src,'all') as route,field,write_kind,count(*) n,count(distinct (src,receipt_id)) distinct_receipts,count(distinct course_id) courses,
 count(distinct (course_id,field)) pairs,count(*)filter(where receipt_matches) matched_event,
 count(*)filter(where matches_now) active_match, count(*)filter(where no_fee_history) no_earlier_fee,
 count(*)filter(where stamp>='2026-12-12 20:21Z') as last_15m,
 string_agg(course_code||'/'||receipt_id::text,', ' order by receipt_id) filter(where stamp>='2026-12-12 20:21Z') as last_15m_references
from tested group by grouping sets ((),(src,field,write_kind)) order by 1,2,3;
