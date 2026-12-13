-- Batch 07 read-only reproduction. Project: fxcwkweaxjtknorudmwp.
-- Do not run against coursefinder-demo. Do not call any writer in this review.

-- 1. Exact mapping states. UTS must not be treated as having a single active mapping.
select p.display_name,m.version,m.state,
       encode(sha256(convert_to(m.mapping::text,'UTF8')),'hex') mapping_sha256
from catalogue.providers p join pipeline.uni_adapter_mapping_versions m on m.provider_id=p.id
where p.id in (
 '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,
 '9109fe0c-9f44-4e2d-a136-eb00dec24701'::uuid,
 '9d22a19e-c3f7-4012-b738-17bc0b481e7f'::uuid
)
and (m.state='active' or m.version=(select max(x.version) from pipeline.uni_adapter_mapping_versions x where x.provider_id=p.id))
order by p.display_name,m.version;

-- 2. Active provider rules relevant to English, deadlines and course identity.
select p.display_name,r.id,r.scope,r.field,r.rule_key,r.value,r.state,md5(r.value::text) value_md5
from catalogue.providers p left join pipeline.reader_rules r on r.provider_id=p.id and r.state='active'
where p.id in (
 '188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,
 '9109fe0c-9f44-4e2d-a136-eb00dec24701'::uuid,
 '9d22a19e-c3f7-4012-b738-17bc0b481e7f'::uuid
)
and (r.field in ('english','deadline','deadlines','application_deadline','all')
     or r.rule_key in ('course_page_preference','course_code_patterns'))
order by p.display_name,r.field,r.rule_key,r.id;

-- 3. Current-hash English availability. This counts field results, not admissions.
with providers(id,name) as (values
 ('188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,'Macquarie'),
 ('9109fe0c-9f44-4e2d-a136-eb00dec24701'::uuid,'UWA'),
 ('9d22a19e-c3f7-4012-b738-17bc0b481e7f'::uuid,'UTS')
), courses as (
 select p.name,c.id from providers p join catalogue.courses c on c.provider_id=p.id
 where c.lifecycle_status='active' and c.open_to_international
), english as (
 select c.name,c.id,
   exists(select 1 from catalogue.course_english_requirements er where er.course_id=c.id and er.status='active') has_english,
   cp.evidence_id,e.content_hash,r.output
 from courses c
 left join lateral (select x.* from pipeline.coverage_course_pages x where x.course_id=c.id and x.status='bound' order by x.evidence_id limit 1) cp on true
 left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
 left join lateral (select x.output from pipeline.reader_job_item_results x where x.evidence_id=e.id and x.evidence_sha256=e.content_hash and x.route='fields_v1' and x.status='ok' order by x.recorded_at desc,x.job_id desc limit 1) r on true
)
select name,count(*) courses,count(*) filter(where not has_english) missing,
 count(*) filter(where not has_english and evidence_id is not null and output is not null) missing_with_current_hash_fields,
 count(*) filter(where not has_english and output->'ielts' <> 'null'::jsonb) missing_with_ielts
from english group by name order by name;

-- 4. Deadline coverage for Macquarie, UWA and UTS.
with providers(id,name) as (values
 ('188103a5-1aba-4f99-bd3e-0416659086d3'::uuid,'Macquarie'),
 ('9109fe0c-9f44-4e2d-a136-eb00dec24701'::uuid,'UWA'),
 ('9d22a19e-c3f7-4012-b738-17bc0b481e7f'::uuid,'UTS')
), courses as (
 select p.name,c.id from providers p join catalogue.courses c on c.provider_id=p.id
 where c.lifecycle_status='active' and c.open_to_international
), fields as (
 select c.name,c.id,r.output
 from courses c left join lateral (select x.evidence_id from pipeline.coverage_course_pages x where x.course_id=c.id and x.status='bound' order by x.evidence_id limit 1) cp on true
 left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
 left join lateral (select x.output from pipeline.reader_job_item_results x where x.evidence_id=e.id and x.evidence_sha256=e.content_hash and x.route='fields_v1' and x.status='ok' order by x.recorded_at desc,x.job_id desc limit 1) r on true
)
select name,count(*) courses,count(*) filter(where output is not null) current_hash_fields,
 count(*) filter(where nullif(output->>'closing_date','') is not null) closing_dates,
 count(*) filter(where output#>>'{closing_date,date}' like '2027-%') closing_dates_2027,
 (select count(*) from catalogue.course_intakes i join courses c2 on c2.id=i.course_id where c2.name=fields.name and i.status='active' and i.intake_year=2027) active_2027_intakes,
 (select count(*) from catalogue.course_intakes i join courses c2 on c2.id=i.course_id where c2.name=fields.name and i.status='active' and i.intake_year=2027 and i.application_deadline is not null) deadline_rows_2027
from fields group by name order by name;

-- 5. UWA exact identity split for the single printed 2027 deadline.
select c.course_code,c.display_title,cp.status,cp.evidence_id,cp.url,cp.identity_basis,
       e.content_hash,e.source_url,r.reader_build,r.settings_sha256,
       r.output->'closing_date' closing_date,r.output->'cricos_codes' cricos_codes,
       r.output#>>'{d74_proof,rules_sha}' rules_sha
from catalogue.courses c
left join pipeline.coverage_course_pages cp on cp.course_id=c.id
left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
left join lateral (select x.* from pipeline.reader_job_item_results x where x.evidence_id=e.id and x.evidence_sha256=e.content_hash and x.route='fields_v1' and x.status='ok' order by x.recorded_at desc,x.job_id desc limit 1) r on true
where c.provider_id='9109fe0c-9f44-4e2d-a136-eb00dec24701'::uuid
and c.course_code in ('058929E','107726F')
order by c.course_code,cp.status;

-- 6. Proof, receipt and ledger absence for the UWA evidence and both course owners.
select d.id,d.evidence_id,d.evidence_sha256,d.field,d.reporting_year,d.portable,d.identity,d.reader_build,d.rules_sha,
       (select count(*) from pipeline.bulk_admission_receipts b where b.candidate_id=d.id) receipts
from pipeline.d74_proved_candidates d
where d.evidence_id='a257a662-cc09-414d-8701-4a8efdba2ea9'::uuid
order by d.created_at desc,d.field;

select c.course_code,l.field,l.reporting_year,l.outcome,l.held_reasons,l.evidence_id,l.last_checked_at
from pipeline.field_check_ledger l join catalogue.courses c on c.id=l.course_id
where c.id in ('d50323d6-ced9-45d7-b34a-83d74b5bb686'::uuid,'0f16d2b5-0c30-4040-a000-3fe891467f35'::uuid)
and l.field in ('deadline','deadlines','application_deadline')
order by c.course_code,l.reporting_year desc;
