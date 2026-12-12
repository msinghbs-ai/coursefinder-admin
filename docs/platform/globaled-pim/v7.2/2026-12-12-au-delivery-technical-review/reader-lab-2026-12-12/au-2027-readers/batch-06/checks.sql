-- Batch 06 read-only reproduction. Project: fxcwkweaxjtknorudmwp.
-- Do not run against coursefinder-demo. Do not call the writer in this review.

-- 1. Exact active rules, mappings and service contract.
select p.display_name,r.id rule_id,r.value,md5(r.value::text) value_md5,
       m.version,encode(sha256(convert_to(m.mapping::text,'UTF8')),'hex') mapping_sha256,
       md5(pg_get_functiondef('security.reader_rule_set_v1(text,uuid,text,text,jsonb,text)'::regprocedure)) writer_md5
from catalogue.providers p
join pipeline.reader_rules r on r.provider_id=p.id and r.scope='provider'
  and r.field='aer' and r.rule_key='heading_sections' and r.state='active'
join lateral (
  select x.* from pipeline.uni_adapter_mapping_versions x
  where x.provider_id=p.id order by x.version desc limit 1
) m on true
where p.id in (
  '030992c3-72c6-452d-8a3b-10ceb0fd77f2'::uuid,
  'bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid
);

-- 2. Validate the proposed values without saving them.
with proposed(provider_id,value) as (
 values
 ('030992c3-72c6-452d-8a3b-10ceb0fd77f2'::uuid,
  '["start=Entry requirements","stop=View transparency admission information","stop=Applicants with higher education study","stop=Applicants with recent secondary education","or=OR","kind:prior_qualification=Bachelor degree","skip=English Language Proficiency","skip=Admission to Coursework Programs Policy","skip=Police and/or Working with Children","audience=all","kind:prior_qualification=Graduate Certificate"]'::jsonb),
 ('bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid,
  '["start=Entry requirements","start=Admission criteria","stop=Credit for skills","stop=English language requirements","stop=How to apply","stop=Special entry programs","or=OR","and=PLUS","kind:work_experience=work experience","kind:prior_qualification=bachelor degree","kind:prior_qualification=graduate certificate","skip=does not guarantee","skip=IELTS","skip=TOEFL","skip=PTE:","skip=ISPLR","audience=all","skip=When assessing your application","skip=You may also be eligible for course","skip=To be considered for postgraduate study"]'::jsonb)
)
select provider_id,md5(value::text) proposed_value_md5,
       security.aer_heading_section_mapping_v1(value) proposed_mapping,
       security.reader_rule_check_v1('aer','heading_sections',value,provider_id) validation_void
from proposed;

-- 3. Cohort exposure only; this is not an admission forecast.
with latest as (
 select distinct on (cp.course_id) c.id,c.provider_id,r.output->>'text' t
 from catalogue.courses c
 join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound'
 join pipeline.evidence_artifacts e on e.id=cp.evidence_id
 join pipeline.reader_job_item_results r on r.evidence_id=e.id and r.evidence_sha256=e.content_hash
 where c.lifecycle_status='active' and c.open_to_international
   and r.route='page_text_v1' and r.status='ok'
   and c.provider_id in (
     '030992c3-72c6-452d-8a3b-10ceb0fd77f2'::uuid,
     'bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid
   )
 order by cp.course_id,r.recorded_at desc,r.job_id
)
select provider_id,count(*) pages,
 count(*) filter(where t ~* 'When assessing your application') generic_assessing,
 count(*) filter(where t ~* 'You may also be eligible for course') generic_credit,
 count(*) filter(where t ~* 'To be considered for postgraduate study') generic_postgraduate,
 count(*) filter(where t ~* '(^|\n)c\.[[:space:]]+successfully completed a Graduate Certificate') acu_labelled_alternative
from latest group by provider_id;

-- 4. Pending and protected checks for the exact test registrations.
select c.course_code,
 count(distinct er.id) filter(where er.status='active') active_entry_rows,
 count(distinct l.id) filter(where l.status in ('pending','waiting','claimed','in_review')) pending_layer4,
 count(distinct ml.entity_id) manual_locks
from catalogue.courses c
left join catalogue.course_entry_requirements er on er.course_id=c.id
left join pipeline.layer4_review_items l on l.entity_id=c.id
  and l.field_code in ('course_entry_first_read','entry_requirements','aer')
left join pipeline.manual_locks ml on ml.entity_id=c.id
  and ml.field in ('entry_requirements','aer','course_entry_requirements')
where c.provider_id in (
  '030992c3-72c6-452d-8a3b-10ceb0fd77f2'::uuid,
  'bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid
) and c.course_code in (
  '089310F','111751D','006759D','0101340','012133K','064447F',
  '075216G','077582C','105141C','115012G','116633C','116634B'
)
group by c.course_code order by c.course_code;
