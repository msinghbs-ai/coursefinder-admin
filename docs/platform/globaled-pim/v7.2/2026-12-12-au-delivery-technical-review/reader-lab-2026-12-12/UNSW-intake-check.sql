-- Read only. UNSW 12 December 2026 decisions to 19:20 AEDT vs the current catalogue.
-- These are missing term candidates. Do not import. Recheck live offering, campus and year before any decision.
with d as materialized (select b.id,b.job_id,b.created_at,b.completed_at,b.field,b.reporting_year,b.state,dp.evidence_id,dp.row_number,dp.course_id,dp.reason,dp.writer_reason,dp.proof_ok,dp.receipt_id,dp.proposed_value,dp.quote, o.state as verified,o.receipt_at, o.action, o.target_table, o.target_field, o.consumer from pipeline.d74_field_batches b join pipeline.d74_row_dispositions dp on dp.batch_id=b.id left join lateral (select v.* from pipeline.pilot_write_outcomes v where v.receipt_event_id=dp.receipt_id order by v.id desc limit 1)o on true where b.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b') , dx as materialized(select distinct c.course_code code,c.id cid,d.reason,d.proposed_value->>'start_date' as missing_date,d.evidence_id as eid, e.source_url as url,d.quote,d.job_id,d.created_at, d.proposed_value->>'intake_label' label,d.row_number,d.id batch,d.proof_ok from d join catalogue.courses c on d.course_id=c.id join pipeline.evidence_artifacts e on d.evidence_id=e.id where d.created_at>='2026-12-12 00:00+11' and d.created_at<'2026-12-12 19:20+11' and d.field='intakes' and not exists(select from catalogue.course_intakes i where i.course_id=d.course_id and i.start_date=(d.proposed_value->>'start_date')::date and coalesce(i.status,'active')='active'))  , checked as (select dx.*,c.canonical_title as title,l.name as study_level,
 (select array_agg(distinct i.start_date order by i.start_date) from catalogue.course_intakes i where i.course_id=dx.cid and i.intake_year=2027 and coalesce(i.status,'active')='active') current_starts,
 (select string_agg(distinct i.status,',') from catalogue.course_intakes i where i.course_id=dx.cid and i.start_date=dx.missing_date::date) prior_status,
 exists(select from pipeline.manual_locks k where k.entity='course' and k.entity_id=dx.cid and k.field in ('intake','intakes','course_intakes')) locked,
 exists(select from catalogue.course_links k where k.course_id=dx.cid and k.status='active' and k.link_type='official_course' and k.url=dx.url) same_url,
 exists(select from pipeline.coverage_course_pages cp where cp.course_id=dx.cid and cp.evidence_id=dx.eid and cp.status='bound') is_bound,
 (select string_agg(distinct cc.name,',') from catalogue.course_campuses cp join catalogue.campuses cc on cc.id=cp.campus_id where cp.course_id=dx.cid) campuses,
 (select count(*) from pipeline.course_intake_date_events k where k.course_id=dx.cid and k.outcome='withdrawn') withdraw_events,
 exists(select from pipeline.d74_source_changes k where k.course_id=dx.cid and k.field='intakes' and k.reporting_year=2027) change_flag,
 a.source_url=e2.source_url as current_url_match, e2.id as binding_id,
 (select string_agg(distinct cc.city,',') from catalogue.course_campuses cp join catalogue.campuses cc on cc.id=cp.campus_id where cp.course_id=dx.cid) campus_cities,
 position('2027 Indicative First Year Fee' in t.output->>'text')>0 has2027fee,
 security.d74_rule_b_v1('22657140-1cb0-4fa7-91df-90518ea8b35b',2027,v.fact->>'kind',dx.label,dx.quote,dx.missing_date::date) as rule_b,
 x.output->>'cricos' as printed_code, x.output->>'international_view' intl,
 v.fact->>'year_quote' year_quote, v.fact->>'kind' kind,
 a.content_hash=x.evidence_sha256 same_hash,a.captured_at,
 t.output->>'text_truncated' trunc,
 position(upper(dx.code) in upper(t.output->>'text'))>0 text_code,
 position(dx.quote in t.output->>'text')>0 exact_quote,
 position(v.fact->>'year_quote' in t.output->>'text')>0 exact_year,
 substring(t.output->>'text' from '(?i)Commencing Terms.{0,68}') raw_terms
 from dx join catalogue.courses c on c.id=dx.cid join ref.study_levels l on l.id=c.study_level_id
 left join pipeline.coverage_course_pages bp on bp.course_id=dx.cid left join pipeline.evidence_artifacts e2 on e2.id=bp.evidence_id join pipeline.evidence_artifacts a on a.id=dx.eid join pipeline.reader_job_item_results x on x.job_id=dx.job_id and x.evidence_id=a.id and x.route='fields_v1'

 left join lateral(select output from pipeline.reader_job_results j where j.evidence_id=a.id and j.evidence_sha256=a.content_hash and route='page_text_v1' and status='ok' order by recorded_at desc limit 1)t on true
 left join lateral(select f fact from jsonb_array_elements(x.output->'intakes')f where f->>'date'=dx.missing_date limit 1)v on true
) 
select distinct on (code,missing_date) code,title,missing_date,current_starts,label,campus_cities,study_level,raw_terms,year_quote,rule_b->>'calendar_quote' calendar_quote,rule_b->>'proposal_id' calendar_proposal,code=printed_code as same_code,url,cid,eid,job_id,batch,reason,created_at 
from checked where reason='FIELD_ALREADY_FILLED' and proof_ok is true and is_bound and same_url and same_hash and text_code and code=printed_code and exact_year and intl='true' and trunc='false'
 and not locked and prior_status is null and withdraw_events=0 and not change_flag and kind='session'
 and rule_b->>'reason' is null and rule_b->>'calendar_date'=missing_date and rule_b->>'proposal_id'='03a3de9e-99a0-4551-9a92-ac39e929074f'
 and label in ('term 1','term 2','term 3') and position(right(label,1) in split_part(raw_terms,E'\n',2))>0
 and campus_cities in ('Kensington','Kensington,Paddington') and study_level in ('Bachelor','Bachelor Honours Degree','Masters Degree (Coursework)')
 order by code,missing_date,created_at desc, job_id;