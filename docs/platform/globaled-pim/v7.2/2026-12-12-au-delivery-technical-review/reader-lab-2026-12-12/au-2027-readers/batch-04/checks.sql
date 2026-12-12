-- SS-Programme-Control / Batch 04. SELECTs only, fxcwkweaxjtknorudmwp.
-- Use serially as required. Stop on drift. Never submit rows to a writer.
-- A single row with a successful mapping check and no rule validation error is required.
-- The validator for year_sources returns void on success.

-- 1. trialValidate
with config as materialized (select m.provider_id,m.version,m.mapping,
  encode(sha256(convert_to(m.mapping::text,'UTF8')),'hex') as mapping_hash, r.id as rule_id,
  security.d74_proof_snapshot_v1(m.provider_id,2027,m.mapping->'year_context') as baseline,
  security.d74_rules_sha_v1(m.provider_id,2027) as active_snapshot
 from pipeline.uni_adapter_mapping_versions m join pipeline.reader_rules r on r.provider_id=m.provider_id and r.scope='provider' and r.field='fees' and r.rule_key='year_sources' and r.state='active' and r.id=248 and r.value='["quote","mapping_year_context"]'::jsonb
 where m.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and m.version=12 and m.state='qualified'
 and (select max(t.version) from pipeline.uni_adapter_mapping_versions t where t.provider_id=m.provider_id)=m.version
 and not exists (select from pipeline.mapping_module_state s where s.provider_id=m.provider_id and s.module='fees' and s.active_version is not null)),
 delta as (select $patch${"patterns":{"fee_page_year":"International\\s+Fees\\s+Units\\s+x\\s+Costs\\s+\\(\\$AUD\\)(?:\\s+[1-9][0-9]?\\s+x\\s+\\$[1-9],[0-9]{3}){1,2}\\s+Annual\\s+Course\\s+Fee\\s+\\(Indicative\\)\\*?\\s+\\(based\\s+on\\s+1\\.0\\s+EFTSL\\)\\s+\\$\\s?([1-9][0-9],[0-9]{3})\\s+AUD"},"fee":{"year_rule":"The start date supplies intake context only. This panel yields a candidate amount only. Require an explicit fee year in the fee quote before any promotion. Preserve all historical amounts."}}$patch$::jsonb as d),
 trial as (select c.*,
  jsonb_set(jsonb_set(mapping,'{patterns,fee_page_year}',d#>'{patterns,fee_page_year}',false),'{fee,year_rule}',d#>'{fee,year_rule}',false) as proposed,
  jsonb_set(baseline - 'registrations' - 'rules_sha','{fees,year_sources}','["quote"]'::jsonb,false) as proposed_proof
 from config c cross join delta where mapping_hash='fa56cd281f12f23a14b6a0cf9c5f1029c005f4c1f370f8366a721229bffc21db' and baseline->>'rules_sha'='0e4409cdcc1ca8e1bcd23aaa9e5151519254fe89eae4df5745bbf6f7d694f489' and active_snapshot='50768b09a1d3eda94ed98b4f8658a5c92881bcb6a73d51a62db0bb7a9deda183')
select version,rule_id,mapping_hash,active_snapshot,baseline->>'rules_sha' as v12_snapshot,
  encode(sha256(convert_to(proposed_proof::text,'UTF8')),'hex') as trial_rules,
  encode(sha256(convert_to(proposed::text,'UTF8')),'hex') as trial_map,
  security.reader_rule_check_v1('fees','year_sources','["quote"]'::jsonb,provider_id) as rule_check_void,
  security.uni_adapter_mapping_check_v1(proposed) as mapping_check,
  (proposed #- '{patterns,fee_page_year}' #- '{fee,year_rule}')=(mapping #- '{patterns,fee_page_year}' #- '{fee,year_rule}') as siblings_equal,proposed<>mapping as changed
from trial;

-- 2. saetest
select k.allowed,k.min_items,k.used_by,r.id,r.state,r.value,security.reader_rule_check_v1('fees','year_sources','["quote"]'::jsonb,r.provider_id) as checked_void, security.reader_rule_v1(r.provider_id,'fees','year_sources',null) as current_sources,security.reader_rule_v1(r.provider_id,'fees','on_filled',null) as existing_value_policy,security.d74_rules_sha_v1(r.provider_id,2027) current_rules from pipeline.reader_rules r join pipeline.reader_rule_keys k using(field,rule_key) where r.scope='provider' and r.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and r.field='fees' and r.rule_key='year_sources' and r.state='active';

-- 3. saeRuleId
select r.id,r.field,r.rule_key,r.value,r.state from pipeline.reader_rules r where r.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and r.field='fees' and state='active';

-- 4. saeHist
select f.fee_year,f.status, count(*) n, count(distinct f.course_id) courses, count(distinct f.amount) amounts, min(f.amount),max(f.amount) from catalogue.courses c join catalogue.course_fees f on f.course_id=c.id where c.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and f.fee_type='provider_current_tuition' and f.audience='international' and c.lifecycle_status='active' and c.open_to_international group by 1,2 order by 1,2;

-- 5. liveSAE
select c.course_code,c.id as course_id, f.id fee_id,f.fee_year,f.status,f.updated_at, f.amount,f.basis,f.evidence_id,e.content_hash,e.source_url,r.job_id as field_job,r.reader_build,r.settings_sha256,r.output->>'international_view' as intl,r.output->'cricos_codes' as codes, r.output#>>'{d74_proof,rules_sha}' rules_sha, r.output#>>'{fee,year_quote}' year_quote, cp.evidence_id as currently_bound, l.outcome, d.candidates as proof_count,d.receipts as bulk_count
from catalogue.courses c join catalogue.course_fees f on f.course_id=c.id and f.audience='international' and f.fee_type='provider_current_tuition' and f.fee_year=2027 and f.status in ('active','superseded') join pipeline.evidence_artifacts e on e.id=f.evidence_id
left join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound'
left join pipeline.field_check_ledger l on l.course_id=c.id and l.field='fees' and l.reporting_year=2027
left join lateral (select r.job_id,r.reader_build,r.settings_sha256,r.output from pipeline.reader_job_item_results r where r.evidence_id=e.id and r.evidence_sha256=e.content_hash and r.route='fields_v1' and r.status='ok' order by r.recorded_at desc,r.job_id limit 1)r on true
left join lateral (select count(distinct p.id) candidates,count(distinct b.id) receipts from pipeline.d74_proved_candidates p left join pipeline.bulk_admission_receipts b on b.candidate_id=p.id where p.evidence_id=e.id and p.provider_id=c.provider_id and p.field='fees' and p.reporting_year=2027 and p.evidence_sha256=e.content_hash) d on true
where c.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and c.lifecycle_status='active' and c.open_to_international order by c.course_code,f.created_at;

-- 6. saeproofs
select d.reader_build,d.rules_sha,d.year_source,d.checks->>'target_year' as target,count(*) records,count(distinct d.evidence_id) copies, count(*) filter(where b.id is not null) receipts from pipeline.d74_proved_candidates d left join pipeline.bulk_admission_receipts b on b.candidate_id=d.id and b.field=d.field where d.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and d.field='fees' and d.reporting_year=2027 group by 1,2,3,4 order by 5 desc;

-- 7. saelist
select c.course_code,c.id,c.publication_status,cr.status registration,l.outcome,l.held_reasons, l.evidence_id as ledger_eid,cp.evidence_id as bound_eid,cp.url as bound_url,cp.identity_basis,
(select count(*) from pipeline.manual_locks ml where ml.entity='course' and ml.entity_id=c.id and (ml.field='all' or ml.field ~* 'fee|tuition')) locks,
(select count(*) from pipeline.layer4_review_items i where i.entity_id=c.id and i.status='pending' and i.field_code ~* 'fee|tuition') pending,
(select count(*) from pipeline.bulk_admission_receipts b where b.course_id=c.id and b.reporting_year=2027 and b.field='fees') as bulk_receipts
from catalogue.courses c left join catalogue.course_registrations cr on cr.course_id=c.id and upper(cr.registration_code)=c.course_code left join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound' left join pipeline.field_check_ledger l on l.course_id=c.id and l.field='fees' and l.reporting_year=2027 where c.provider_id='141c895b-9fd5-4c10-9427-bf457593de37' and c.lifecycle_status='active' and c.open_to_international order by 1;

-- 8. anuaudit
select c.course_code,c.id course_id,c.open_to_international,c.publication_status, c.duration_value,c.duration_unit, f.id fee_id, f.source_fee_key, f.status, f.amount,f.fee_year, f.basis, f.updated_at at time zone 'Australia/Melbourne' updated_aedt, f.evidence_id, e.content_hash, e.source_url, f.notes like '%COORD-20261205-016%f1_per_unit_fee%' prior_f1, b.id receipt, b.candidate_id, b.outcome, d.reader_build,d.rules_sha, d.evidence_sha256=e.content_hash receipt_hash_matches,d.portable,d.value, d.identity->>'kind' identity_type, t.amount cricos_tuition,t.basis cricos_basis,t.fee_year cricos_edition, t.evidence_id cricos_evidence,te.content_hash cricos_hash,cp.evidence_id as binding, (select string_agg(distinct ml.field,',') from pipeline.manual_locks ml where ml.entity='course' and ml.entity_id=c.id) locks,(select count(*) from pipeline.layer4_review_items i where i.entity_id=c.id and i.status='pending' and i.field_code ~* 'fee|tuition') pending_fee
from catalogue.courses c join catalogue.course_fees f on f.course_id=c.id and f.audience='international' and f.fee_type='provider_current_tuition' and f.fee_year=2027
join pipeline.evidence_artifacts e on e.id=f.evidence_id
left join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound'
left join catalogue.course_fees t on t.course_id=c.id and t.status='active' and t.audience='international' and t.fee_type='tuition' and t.basis='registered_total_course'
left join pipeline.evidence_artifacts te on te.id=t.evidence_id
left join pipeline.bulk_admission_receipts b on b.course_id=c.id and b.evidence_id=f.evidence_id and b.field='fees' and b.reporting_year=2027 and b.detail#>>'{writer,fee_id}'=f.id::text
left join pipeline.d74_proved_candidates d on d.id=b.candidate_id
where c.provider_id='e47a940d-186f-4a17-bb22-2b794b73248c' and c.course_code in ('048422D','048424B','048425A') order by 1,f.status;

-- 9. scu
select c.course_code,c.duration_value,c.duration_unit,s.name,l.outcome,l.held_reasons,l.source_kind,l.evidence_id,b.id, b.candidate_id,b.value,d.rules_sha, d.reader_build,d.evidence_sha256,f.id fee_id,f.status,f.amount,f.basis from catalogue.courses c join ref.study_levels s on s.id=c.study_level_id left join pipeline.field_check_ledger l on l.course_id=c.id and l.field='fees' and l.reporting_year=2027 left join pipeline.bulk_admission_receipts b on b.course_id=c.id and b.field='fees' and b.reporting_year=2027 left join pipeline.d74_proved_candidates d on d.id=b.candidate_id left join catalogue.course_fees f on f.course_id=c.id and f.fee_type='provider_current_tuition' and f.audience='international' and f.fee_year=2027 where c.course_code in ('0101395','117713F','082684K') order by 1;

-- 10. rcOut
with prior(batch,cid,code,eid,job) as (values
('02','23b0a6cc-14e4-4c87-934a-1820a66c266a'::uuid,'082266F','9e5f5a18-d8c6-4d5f-8ddc-b0e90f29b174'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','3848fe3d-9ec8-44d2-9358-ee5650cb6ce1'::uuid,'082272G','95522562-8353-4c8a-a352-808859f7289a'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','02d33663-8b3e-497b-a202-82fb93121ef8'::uuid,'082273G','d1c7b8b9-6bae-41f0-b902-09f52af074f5'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','759f1085-4f53-4d57-b137-6efa5993f789'::uuid,'082301G','87f06863-155b-422e-9afb-7f14419573ca'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','b4ab16a8-7edd-4c80-b6c2-6f0f7f34d7f0'::uuid,'082306C','595aecc3-329c-4602-9fd4-fd59fa1d70c1'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','b7c1754c-78db-4fea-8267-30a711afd760'::uuid,'082307B','5ef17112-c8c7-4853-8672-7cdac2071fba'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','fe6324bd-a715-4e6a-9b26-70f4c06a3b11'::uuid,'082345G','84870970-ec16-4bd2-ad8c-95b68b70ed4d'::uuid,'51511e74-1e7c-47f7-bd31-ef0d0c0d4134'::uuid),
('02','1ebf5aac-afbb-42ed-825d-c224de85950c'::uuid,'082356D','eb21a654-9f55-4ef9-9f84-81dd11394bf1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f179f6da-387d-4606-9616-ca11af16980c'::uuid,'082373C','67ac0990-e99a-4ca5-b9e1-e407f0c92c42'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','d65e431b-f0f0-4a73-a276-ec1b89ee49e9'::uuid,'091188G','be6d120a-e409-431b-bb98-d31a9c9acba5'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','05dcfb08-0464-4fa9-993a-5c7e6ded876d'::uuid,'096437K','49fadd3e-7efe-4006-b26e-480bf205df02'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','70cc0dde-fd30-4139-b154-81fd454ee5be'::uuid,'096442B','2fb2c063-3232-45ce-99f6-06c1b6414ac7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','91151017-cb66-45fe-a392-8ed3ce406fa0'::uuid,'099472E','8dfea4c4-8b70-489a-bbc5-41fb42109482'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','08ae39fe-70db-45d1-a539-12ee4e1f2ffa'::uuid,'103373C','d93849e9-3503-4c98-95cb-91103fa6a0d1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','aafd0e99-e1e9-451e-9bf0-bbb14a12fc21'::uuid,'108331F','3310abb6-5838-4a49-b3e5-fbc8c4f7d469'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','d64de488-3a4e-4e9d-8643-cdca60f6aa9f'::uuid,'119825D','62aefe7c-a4ce-4151-b8d3-2cb830ca66a7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f4fde4f0-e9ed-4f31-a243-2834ec21075c'::uuid,'029749E','678d2b25-19b6-47e1-8cbd-0bd0539142d3'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','0dd19929-6f55-461a-8da5-ac23b7cc0467'::uuid,'032796E','b889e956-9734-40a2-8b68-ebb4f13bc4be'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','b5d0f4e8-793b-4e34-8909-93b1824837eb'::uuid,'111333M','084a067e-2d94-4637-8bc0-06c14b850991'::uuid,'732ddf18-c3c2-4ee7-b684-02eaa5cf1307'::uuid),
('02','8d1edfa6-4036-4b17-ae06-bdd7c6fcfed3'::uuid,'113784A','cd755b2d-1602-44eb-b493-1067679424d3'::uuid,'ca62fa84-18f4-4b68-b129-d0e2aa2deee2'::uuid),
('02','a07dc9a2-bb6a-43a4-8cc0-dbffc6dd7844'::uuid,'115617M','a1c508ef-e09c-43b3-be82-f16e49e242be'::uuid,'4fb63bfa-55a6-44ea-9c39-59ba705cd9e1'::uuid),
('02','442a6349-ceb3-454d-9df7-b49038c06e9b'::uuid,'063370G','a03dcfd0-a25c-48f2-95c4-0804f6be6502'::uuid,'172ade5e-9079-41d1-93a9-54e7dcf5bf92'::uuid),
('03','a9c35bb4-112f-4969-a6e5-280e03a7eb30'::uuid,'002996A','5687342c-50d1-4320-a02d-9e6c6ffa08b8'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349'::uuid,'0101673','c3d513ae-2872-4767-ba2a-9ea006cd5889'::uuid,'3e308dde-5abd-4956-b08d-7451d2cc38bb'::uuid),
('03','fa19c3e4-2f67-4b29-b35c-efe584230a4e'::uuid,'0101766','b92e9e92-c803-4f6b-b569-b6131d17fcba'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','ee5b6925-a6a8-48b8-afa4-f4cc641cdde4'::uuid,'030196A','93ab4e73-14e3-4aca-8465-d59db59b61cf'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','e5fa00ec-a1cf-4f3f-a6df-6353ddf8b28f'::uuid,'084237F','bcbb715f-5968-43bc-946b-c112fbe32bf1'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','0b844d1e-7efa-4108-9303-f81463476f17'::uuid,'085578K','97d71d57-f108-4ec1-bdec-41020dc1c5f3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid,'089239G','96d7dded-c58f-4627-a6b2-d6d6875bd2c3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','fc4f9d36-7f2b-49e5-a1be-9d1623f3dc77'::uuid,'103900G','8c8c2868-c48b-4c5c-ae35-9bde91cd9c4c'::uuid,'afc30442-6127-4fb1-9954-b1c7c9f04d89'::uuid),
('03','3df5ad76-c522-43a3-887e-9cf7808ef9ac'::uuid,'110546F','2b82e251-4279-483a-b17f-fce9a8f88326'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','77989c61-9060-4882-a664-935340b5be9a'::uuid,'0101395','f736ec5e-b549-4cd7-b681-b643816de88f'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','9f35cf58-415b-4b3d-855b-e4dce644a138'::uuid,'022342G','3169a13e-effa-4ebd-b82b-1dcd864aa0a9'::uuid,'d95c6e7f-fb7f-4f80-a15d-a5488b483df0'::uuid),
('03','4977257e-3b79-4648-b048-67c309f73966'::uuid,'110584M','08310379-5d69-491e-9076-341cf8d4a9f9'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','df39813f-6f1d-4d04-84b9-be3ae9ca1667'::uuid,'110585K','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','1e177b62-1798-4797-94c0-f7bc873141e4'::uuid,'110586J','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','49509241-3cc7-417a-b8cd-57288215c9e7'::uuid,'110587H','211fd2fe-17b1-40b8-b676-7a2459ce2c69'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','a209d9a0-faf2-473f-81e0-b75a00be0f0e'::uuid,'110588G','ae962906-e507-4b3b-afea-98cc6b5d71d4'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','5e14e2c2-b0f9-434d-96e2-15e7b009a646'::uuid,'115298K','c46d1d52-8152-46b6-bc35-79a0f62a71fa'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','e5822674-6fca-47a7-980f-dce5b054859d'::uuid,'115300K','71073913-69ec-4521-9b3d-fa246e89cb6f'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','9395c564-1a91-43d4-b1d3-bcc130d32f77'::uuid,'117713F','fe968657-e555-4f1a-bffa-40c203c3b49b'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','72bb5000-f10d-486c-b2b4-7fbf7d5a3dc4'::uuid,'117756F','2050dcd1-31a9-4101-9e52-0e6b08783f2f'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','f2dc9cdc-534c-439d-88c4-ea727dd9a0b9'::uuid,'117759C','fa933b07-b041-4eda-be38-63886c54772e'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','69edc739-7bdd-42dd-9974-84787ca3753b'::uuid,'117764F','40950e4b-5647-40fd-98e9-df982f609cf7'::uuid,'72c5da35-e8c6-4e83-9037-8ebdc5f97ffd'::uuid)), providers as materialized (select distinct c.provider_id from prior x join catalogue.courses c on c.id=x.cid),
pins as materialized (select p.provider_id, s.active_version,v.version as latest,encode(sha256(convert_to(m.mapping::text,'UTF8')),'hex') as active_hash,security.d74_rules_sha_v1(p.provider_id,2027) as rules from providers p left join pipeline.mapping_module_state s on s.provider_id=p.provider_id and s.module='fees' left join pipeline.uni_adapter_mapping_versions m on m.provider_id=s.provider_id and m.version=s.active_version left join lateral (select version from pipeline.uni_adapter_mapping_versions where provider_id=p.provider_id order by version desc limit 1)v on true)
select x.batch,x.code,c.course_code=x.code code_ok,c.provider_id,c.lifecycle_status,c.open_to_international, reg.n registrations, c.display_title, e.content_hash, e.source_url, cp.url bound_url,cp.identity_basis,cp.status='bound' and cp.evidence_id=x.eid bound,p.active_version,p.latest,p.active_hash,p.rules, r.reader_build, r.settings_sha256,r.evidence_sha256=e.content_hash same_hash, r.output#>>'{d74_proof,rules_sha}' as proof_rules,r.output->>'cricos' primary_code, r.output->'cricos_codes' printed_codes,r.output->>'international_view' intl, r.output#>>'{fee,year}' as yr, r.output#>>'{fee,amount}' as amt, r.output->>'fee_period' period,
 l.outcome,l.held_reasons,l.evidence_id as ledger_eid,l.last_checked_at, (select count(*) from catalogue.course_fees f where f.course_id=x.cid and f.audience='international' and f.status='active' and f.fee_year=2027 and f.fee_type='provider_current_tuition') active_2027,
 (select count(*) from pipeline.manual_locks ml where ml.entity='course' and ml.entity_id=x.cid and (ml.field='all' or ml.field ~* 'fee|tuition')) locks,
 (select count(*) from pipeline.layer4_review_items i where i.entity_id=x.cid and i.status='pending' and i.field_code ~* 'fee|tuition') pending,
 (select count(*) from pipeline.bulk_admission_receipts b where b.course_id=x.cid and b.reporting_year=2027 and b.field='fees') bulk_receipts,
 (select count(*) from pipeline.d74_proved_candidates d where d.evidence_id=x.eid and d.reporting_year=2027 and d.field='fees' and d.provider_id=c.provider_id and d.evidence_sha256=e.content_hash and d.rules_sha=p.rules and d.portable and d.reader_build=r.reader_build) matched_proofs
from prior x join catalogue.courses c on c.id=x.cid
join pins p on p.provider_id=c.provider_id
left join lateral (select count(*) n from catalogue.course_registrations reg where reg.course_id=x.cid and upper(reg.registration_code)=x.code and reg.status='active') reg on true
left join pipeline.evidence_artifacts e on e.id=x.eid
left join pipeline.coverage_course_pages cp on cp.course_id=x.cid
left join pipeline.reader_job_item_results r on r.evidence_id=x.eid and r.route='fields_v1' and r.job_id=x.job
left join pipeline.field_check_ledger l on l.course_id=x.cid and l.field='fees' and l.reporting_year=2027
order by x.batch,x.code;

-- 11. otherids
with prior(batch,cid,code,eid,job) as (values
('02','23b0a6cc-14e4-4c87-934a-1820a66c266a'::uuid,'082266F','9e5f5a18-d8c6-4d5f-8ddc-b0e90f29b174'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','3848fe3d-9ec8-44d2-9358-ee5650cb6ce1'::uuid,'082272G','95522562-8353-4c8a-a352-808859f7289a'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','02d33663-8b3e-497b-a202-82fb93121ef8'::uuid,'082273G','d1c7b8b9-6bae-41f0-b902-09f52af074f5'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','759f1085-4f53-4d57-b137-6efa5993f789'::uuid,'082301G','87f06863-155b-422e-9afb-7f14419573ca'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','b4ab16a8-7edd-4c80-b6c2-6f0f7f34d7f0'::uuid,'082306C','595aecc3-329c-4602-9fd4-fd59fa1d70c1'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','b7c1754c-78db-4fea-8267-30a711afd760'::uuid,'082307B','5ef17112-c8c7-4853-8672-7cdac2071fba'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','fe6324bd-a715-4e6a-9b26-70f4c06a3b11'::uuid,'082345G','84870970-ec16-4bd2-ad8c-95b68b70ed4d'::uuid,'51511e74-1e7c-47f7-bd31-ef0d0c0d4134'::uuid),
('02','1ebf5aac-afbb-42ed-825d-c224de85950c'::uuid,'082356D','eb21a654-9f55-4ef9-9f84-81dd11394bf1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f179f6da-387d-4606-9616-ca11af16980c'::uuid,'082373C','67ac0990-e99a-4ca5-b9e1-e407f0c92c42'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','d65e431b-f0f0-4a73-a276-ec1b89ee49e9'::uuid,'091188G','be6d120a-e409-431b-bb98-d31a9c9acba5'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','05dcfb08-0464-4fa9-993a-5c7e6ded876d'::uuid,'096437K','49fadd3e-7efe-4006-b26e-480bf205df02'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','70cc0dde-fd30-4139-b154-81fd454ee5be'::uuid,'096442B','2fb2c063-3232-45ce-99f6-06c1b6414ac7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','91151017-cb66-45fe-a392-8ed3ce406fa0'::uuid,'099472E','8dfea4c4-8b70-489a-bbc5-41fb42109482'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','08ae39fe-70db-45d1-a539-12ee4e1f2ffa'::uuid,'103373C','d93849e9-3503-4c98-95cb-91103fa6a0d1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','aafd0e99-e1e9-451e-9bf0-bbb14a12fc21'::uuid,'108331F','3310abb6-5838-4a49-b3e5-fbc8c4f7d469'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','d64de488-3a4e-4e9d-8643-cdca60f6aa9f'::uuid,'119825D','62aefe7c-a4ce-4151-b8d3-2cb830ca66a7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f4fde4f0-e9ed-4f31-a243-2834ec21075c'::uuid,'029749E','678d2b25-19b6-47e1-8cbd-0bd0539142d3'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','0dd19929-6f55-461a-8da5-ac23b7cc0467'::uuid,'032796E','b889e956-9734-40a2-8b68-ebb4f13bc4be'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','b5d0f4e8-793b-4e34-8909-93b1824837eb'::uuid,'111333M','084a067e-2d94-4637-8bc0-06c14b850991'::uuid,'732ddf18-c3c2-4ee7-b684-02eaa5cf1307'::uuid),
('02','8d1edfa6-4036-4b17-ae06-bdd7c6fcfed3'::uuid,'113784A','cd755b2d-1602-44eb-b493-1067679424d3'::uuid,'ca62fa84-18f4-4b68-b129-d0e2aa2deee2'::uuid),
('02','a07dc9a2-bb6a-43a4-8cc0-dbffc6dd7844'::uuid,'115617M','a1c508ef-e09c-43b3-be82-f16e49e242be'::uuid,'4fb63bfa-55a6-44ea-9c39-59ba705cd9e1'::uuid),
('02','442a6349-ceb3-454d-9df7-b49038c06e9b'::uuid,'063370G','a03dcfd0-a25c-48f2-95c4-0804f6be6502'::uuid,'172ade5e-9079-41d1-93a9-54e7dcf5bf92'::uuid),
('03','a9c35bb4-112f-4969-a6e5-280e03a7eb30'::uuid,'002996A','5687342c-50d1-4320-a02d-9e6c6ffa08b8'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349'::uuid,'0101673','c3d513ae-2872-4767-ba2a-9ea006cd5889'::uuid,'3e308dde-5abd-4956-b08d-7451d2cc38bb'::uuid),
('03','fa19c3e4-2f67-4b29-b35c-efe584230a4e'::uuid,'0101766','b92e9e92-c803-4f6b-b569-b6131d17fcba'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','ee5b6925-a6a8-48b8-afa4-f4cc641cdde4'::uuid,'030196A','93ab4e73-14e3-4aca-8465-d59db59b61cf'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','e5fa00ec-a1cf-4f3f-a6df-6353ddf8b28f'::uuid,'084237F','bcbb715f-5968-43bc-946b-c112fbe32bf1'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','0b844d1e-7efa-4108-9303-f81463476f17'::uuid,'085578K','97d71d57-f108-4ec1-bdec-41020dc1c5f3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid,'089239G','96d7dded-c58f-4627-a6b2-d6d6875bd2c3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','fc4f9d36-7f2b-49e5-a1be-9d1623f3dc77'::uuid,'103900G','8c8c2868-c48b-4c5c-ae35-9bde91cd9c4c'::uuid,'afc30442-6127-4fb1-9954-b1c7c9f04d89'::uuid),
('03','3df5ad76-c522-43a3-887e-9cf7808ef9ac'::uuid,'110546F','2b82e251-4279-483a-b17f-fce9a8f88326'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','77989c61-9060-4882-a664-935340b5be9a'::uuid,'0101395','f736ec5e-b549-4cd7-b681-b643816de88f'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','9f35cf58-415b-4b3d-855b-e4dce644a138'::uuid,'022342G','3169a13e-effa-4ebd-b82b-1dcd864aa0a9'::uuid,'d95c6e7f-fb7f-4f80-a15d-a5488b483df0'::uuid),
('03','4977257e-3b79-4648-b048-67c309f73966'::uuid,'110584M','08310379-5d69-491e-9076-341cf8d4a9f9'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','df39813f-6f1d-4d04-84b9-be3ae9ca1667'::uuid,'110585K','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','1e177b62-1798-4797-94c0-f7bc873141e4'::uuid,'110586J','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','49509241-3cc7-417a-b8cd-57288215c9e7'::uuid,'110587H','211fd2fe-17b1-40b8-b676-7a2459ce2c69'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','a209d9a0-faf2-473f-81e0-b75a00be0f0e'::uuid,'110588G','ae962906-e507-4b3b-afea-98cc6b5d71d4'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','5e14e2c2-b0f9-434d-96e2-15e7b009a646'::uuid,'115298K','c46d1d52-8152-46b6-bc35-79a0f62a71fa'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','e5822674-6fca-47a7-980f-dce5b054859d'::uuid,'115300K','71073913-69ec-4521-9b3d-fa246e89cb6f'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','9395c564-1a91-43d4-b1d3-bcc130d32f77'::uuid,'117713F','fe968657-e555-4f1a-bffa-40c203c3b49b'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','72bb5000-f10d-486c-b2b4-7fbf7d5a3dc4'::uuid,'117756F','2050dcd1-31a9-4101-9e52-0e6b08783f2f'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','f2dc9cdc-534c-439d-88c4-ea727dd9a0b9'::uuid,'117759C','fa933b07-b041-4eda-be38-63886c54772e'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','69edc739-7bdd-42dd-9974-84787ca3753b'::uuid,'117764F','40950e4b-5647-40fd-98e9-df982f609cf7'::uuid,'72c5da35-e8c6-4e83-9037-8ebdc5f97ffd'::uuid)) select x.code, cr.registration_code printed, count(distinct c.id) filter(where c.lifecycle_status='active' and c.open_to_international) active_matches, string_agg(distinct c.course_code,',') as registrations, bool_or(c.id=x.cid) as includes_same_course
from prior x join catalogue.courses old on old.id=x.cid join pipeline.reader_job_item_results r on r.job_id=x.job and r.evidence_id=x.eid and r.route='fields_v1' left join catalogue.course_registrations cr on cr.registration_code=r.output->>'cricos' and cr.status='active' left join catalogue.courses c on c.id=cr.course_id and c.provider_id=old.provider_id
group by 1,2 order by 1;

-- 12. scopeOut
with prior(batch,cid,code,eid,job) as (values
('02','23b0a6cc-14e4-4c87-934a-1820a66c266a'::uuid,'082266F','9e5f5a18-d8c6-4d5f-8ddc-b0e90f29b174'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','3848fe3d-9ec8-44d2-9358-ee5650cb6ce1'::uuid,'082272G','95522562-8353-4c8a-a352-808859f7289a'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','02d33663-8b3e-497b-a202-82fb93121ef8'::uuid,'082273G','d1c7b8b9-6bae-41f0-b902-09f52af074f5'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','759f1085-4f53-4d57-b137-6efa5993f789'::uuid,'082301G','87f06863-155b-422e-9afb-7f14419573ca'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','b4ab16a8-7edd-4c80-b6c2-6f0f7f34d7f0'::uuid,'082306C','595aecc3-329c-4602-9fd4-fd59fa1d70c1'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','b7c1754c-78db-4fea-8267-30a711afd760'::uuid,'082307B','5ef17112-c8c7-4853-8672-7cdac2071fba'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','fe6324bd-a715-4e6a-9b26-70f4c06a3b11'::uuid,'082345G','84870970-ec16-4bd2-ad8c-95b68b70ed4d'::uuid,'51511e74-1e7c-47f7-bd31-ef0d0c0d4134'::uuid),
('02','1ebf5aac-afbb-42ed-825d-c224de85950c'::uuid,'082356D','eb21a654-9f55-4ef9-9f84-81dd11394bf1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f179f6da-387d-4606-9616-ca11af16980c'::uuid,'082373C','67ac0990-e99a-4ca5-b9e1-e407f0c92c42'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','d65e431b-f0f0-4a73-a276-ec1b89ee49e9'::uuid,'091188G','be6d120a-e409-431b-bb98-d31a9c9acba5'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','05dcfb08-0464-4fa9-993a-5c7e6ded876d'::uuid,'096437K','49fadd3e-7efe-4006-b26e-480bf205df02'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','70cc0dde-fd30-4139-b154-81fd454ee5be'::uuid,'096442B','2fb2c063-3232-45ce-99f6-06c1b6414ac7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','91151017-cb66-45fe-a392-8ed3ce406fa0'::uuid,'099472E','8dfea4c4-8b70-489a-bbc5-41fb42109482'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','08ae39fe-70db-45d1-a539-12ee4e1f2ffa'::uuid,'103373C','d93849e9-3503-4c98-95cb-91103fa6a0d1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','aafd0e99-e1e9-451e-9bf0-bbb14a12fc21'::uuid,'108331F','3310abb6-5838-4a49-b3e5-fbc8c4f7d469'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','d64de488-3a4e-4e9d-8643-cdca60f6aa9f'::uuid,'119825D','62aefe7c-a4ce-4151-b8d3-2cb830ca66a7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f4fde4f0-e9ed-4f31-a243-2834ec21075c'::uuid,'029749E','678d2b25-19b6-47e1-8cbd-0bd0539142d3'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','0dd19929-6f55-461a-8da5-ac23b7cc0467'::uuid,'032796E','b889e956-9734-40a2-8b68-ebb4f13bc4be'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','b5d0f4e8-793b-4e34-8909-93b1824837eb'::uuid,'111333M','084a067e-2d94-4637-8bc0-06c14b850991'::uuid,'732ddf18-c3c2-4ee7-b684-02eaa5cf1307'::uuid),
('02','8d1edfa6-4036-4b17-ae06-bdd7c6fcfed3'::uuid,'113784A','cd755b2d-1602-44eb-b493-1067679424d3'::uuid,'ca62fa84-18f4-4b68-b129-d0e2aa2deee2'::uuid),
('02','a07dc9a2-bb6a-43a4-8cc0-dbffc6dd7844'::uuid,'115617M','a1c508ef-e09c-43b3-be82-f16e49e242be'::uuid,'4fb63bfa-55a6-44ea-9c39-59ba705cd9e1'::uuid),
('02','442a6349-ceb3-454d-9df7-b49038c06e9b'::uuid,'063370G','a03dcfd0-a25c-48f2-95c4-0804f6be6502'::uuid,'172ade5e-9079-41d1-93a9-54e7dcf5bf92'::uuid),
('03','a9c35bb4-112f-4969-a6e5-280e03a7eb30'::uuid,'002996A','5687342c-50d1-4320-a02d-9e6c6ffa08b8'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349'::uuid,'0101673','c3d513ae-2872-4767-ba2a-9ea006cd5889'::uuid,'3e308dde-5abd-4956-b08d-7451d2cc38bb'::uuid),
('03','fa19c3e4-2f67-4b29-b35c-efe584230a4e'::uuid,'0101766','b92e9e92-c803-4f6b-b569-b6131d17fcba'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','ee5b6925-a6a8-48b8-afa4-f4cc641cdde4'::uuid,'030196A','93ab4e73-14e3-4aca-8465-d59db59b61cf'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','e5fa00ec-a1cf-4f3f-a6df-6353ddf8b28f'::uuid,'084237F','bcbb715f-5968-43bc-946b-c112fbe32bf1'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','0b844d1e-7efa-4108-9303-f81463476f17'::uuid,'085578K','97d71d57-f108-4ec1-bdec-41020dc1c5f3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid,'089239G','96d7dded-c58f-4627-a6b2-d6d6875bd2c3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','fc4f9d36-7f2b-49e5-a1be-9d1623f3dc77'::uuid,'103900G','8c8c2868-c48b-4c5c-ae35-9bde91cd9c4c'::uuid,'afc30442-6127-4fb1-9954-b1c7c9f04d89'::uuid),
('03','3df5ad76-c522-43a3-887e-9cf7808ef9ac'::uuid,'110546F','2b82e251-4279-483a-b17f-fce9a8f88326'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','77989c61-9060-4882-a664-935340b5be9a'::uuid,'0101395','f736ec5e-b549-4cd7-b681-b643816de88f'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','9f35cf58-415b-4b3d-855b-e4dce644a138'::uuid,'022342G','3169a13e-effa-4ebd-b82b-1dcd864aa0a9'::uuid,'d95c6e7f-fb7f-4f80-a15d-a5488b483df0'::uuid),
('03','4977257e-3b79-4648-b048-67c309f73966'::uuid,'110584M','08310379-5d69-491e-9076-341cf8d4a9f9'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','df39813f-6f1d-4d04-84b9-be3ae9ca1667'::uuid,'110585K','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','1e177b62-1798-4797-94c0-f7bc873141e4'::uuid,'110586J','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','49509241-3cc7-417a-b8cd-57288215c9e7'::uuid,'110587H','211fd2fe-17b1-40b8-b676-7a2459ce2c69'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','a209d9a0-faf2-473f-81e0-b75a00be0f0e'::uuid,'110588G','ae962906-e507-4b3b-afea-98cc6b5d71d4'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','5e14e2c2-b0f9-434d-96e2-15e7b009a646'::uuid,'115298K','c46d1d52-8152-46b6-bc35-79a0f62a71fa'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','e5822674-6fca-47a7-980f-dce5b054859d'::uuid,'115300K','71073913-69ec-4521-9b3d-fa246e89cb6f'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','9395c564-1a91-43d4-b1d3-bcc130d32f77'::uuid,'117713F','fe968657-e555-4f1a-bffa-40c203c3b49b'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','72bb5000-f10d-486c-b2b4-7fbf7d5a3dc4'::uuid,'117756F','2050dcd1-31a9-4101-9e52-0e6b08783f2f'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','f2dc9cdc-534c-439d-88c4-ea727dd9a0b9'::uuid,'117759C','fa933b07-b041-4eda-be38-63886c54772e'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','69edc739-7bdd-42dd-9974-84787ca3753b'::uuid,'117764F','40950e4b-5647-40fd-98e9-df982f609cf7'::uuid,'72c5da35-e8c6-4e83-9037-8ebdc5f97ffd'::uuid)), j as (select distinct job from prior where code not in ('029749E','032796E','111333M','113784A','115617M')), hits as (
select r.job_id,r.evidence_id,g.course_id,c.course_code,upper(r.output->>'cricos')=upper(c.course_code) and r.output#>>'{fee,year}' is not null and jsonb_typeof(r.output->'fee')='object' and r.status='ok' as selected,x.code,l.outcome
from j join pipeline.reader_job_item_results r on r.job_id=j.job
join pipeline.coverage_course_pages g on g.evidence_id=r.evidence_id and g.status='bound'
join catalogue.courses c on c.id=g.course_id left join prior x on x.cid=c.id and x.job=j.job and x.eid=r.evidence_id
left join pipeline.field_check_ledger l on l.course_id=g.course_id and l.field='fees' and l.reporting_year=2027)
select j.job,(select count(*) from pipeline.reader_job_item_results where job_id=j.job) job_results,count(*) bound_rows,count(*) filter(where code is not null) listed,count(*) filter(where selected) writer_inputs,count(*) filter(where selected and code is null) outside_list,count(*) filter(where selected and outcome='held') ledger_held, count(*) filter(where selected and code is not null) listed_selected, count(*) filter(where selected and code is not null and outcome='held') listed_selected_held, string_agg(distinct course_code,',') filter(where selected and course_code in ('048422D','048424B','048425A')) prior_f1
from j join hits h on h.job_id=j.job group by j.job order by j.job;

-- 13. ledgerRel
with prior(batch,cid,code,eid,job) as (values
('02','23b0a6cc-14e4-4c87-934a-1820a66c266a'::uuid,'082266F','9e5f5a18-d8c6-4d5f-8ddc-b0e90f29b174'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','3848fe3d-9ec8-44d2-9358-ee5650cb6ce1'::uuid,'082272G','95522562-8353-4c8a-a352-808859f7289a'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','02d33663-8b3e-497b-a202-82fb93121ef8'::uuid,'082273G','d1c7b8b9-6bae-41f0-b902-09f52af074f5'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','759f1085-4f53-4d57-b137-6efa5993f789'::uuid,'082301G','87f06863-155b-422e-9afb-7f14419573ca'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','b4ab16a8-7edd-4c80-b6c2-6f0f7f34d7f0'::uuid,'082306C','595aecc3-329c-4602-9fd4-fd59fa1d70c1'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','b7c1754c-78db-4fea-8267-30a711afd760'::uuid,'082307B','5ef17112-c8c7-4853-8672-7cdac2071fba'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','fe6324bd-a715-4e6a-9b26-70f4c06a3b11'::uuid,'082345G','84870970-ec16-4bd2-ad8c-95b68b70ed4d'::uuid,'51511e74-1e7c-47f7-bd31-ef0d0c0d4134'::uuid),
('02','1ebf5aac-afbb-42ed-825d-c224de85950c'::uuid,'082356D','eb21a654-9f55-4ef9-9f84-81dd11394bf1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f179f6da-387d-4606-9616-ca11af16980c'::uuid,'082373C','67ac0990-e99a-4ca5-b9e1-e407f0c92c42'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','d65e431b-f0f0-4a73-a276-ec1b89ee49e9'::uuid,'091188G','be6d120a-e409-431b-bb98-d31a9c9acba5'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','05dcfb08-0464-4fa9-993a-5c7e6ded876d'::uuid,'096437K','49fadd3e-7efe-4006-b26e-480bf205df02'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','70cc0dde-fd30-4139-b154-81fd454ee5be'::uuid,'096442B','2fb2c063-3232-45ce-99f6-06c1b6414ac7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','91151017-cb66-45fe-a392-8ed3ce406fa0'::uuid,'099472E','8dfea4c4-8b70-489a-bbc5-41fb42109482'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','08ae39fe-70db-45d1-a539-12ee4e1f2ffa'::uuid,'103373C','d93849e9-3503-4c98-95cb-91103fa6a0d1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','aafd0e99-e1e9-451e-9bf0-bbb14a12fc21'::uuid,'108331F','3310abb6-5838-4a49-b3e5-fbc8c4f7d469'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','d64de488-3a4e-4e9d-8643-cdca60f6aa9f'::uuid,'119825D','62aefe7c-a4ce-4151-b8d3-2cb830ca66a7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f4fde4f0-e9ed-4f31-a243-2834ec21075c'::uuid,'029749E','678d2b25-19b6-47e1-8cbd-0bd0539142d3'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','0dd19929-6f55-461a-8da5-ac23b7cc0467'::uuid,'032796E','b889e956-9734-40a2-8b68-ebb4f13bc4be'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','b5d0f4e8-793b-4e34-8909-93b1824837eb'::uuid,'111333M','084a067e-2d94-4637-8bc0-06c14b850991'::uuid,'732ddf18-c3c2-4ee7-b684-02eaa5cf1307'::uuid),
('02','8d1edfa6-4036-4b17-ae06-bdd7c6fcfed3'::uuid,'113784A','cd755b2d-1602-44eb-b493-1067679424d3'::uuid,'ca62fa84-18f4-4b68-b129-d0e2aa2deee2'::uuid),
('02','a07dc9a2-bb6a-43a4-8cc0-dbffc6dd7844'::uuid,'115617M','a1c508ef-e09c-43b3-be82-f16e49e242be'::uuid,'4fb63bfa-55a6-44ea-9c39-59ba705cd9e1'::uuid),
('02','442a6349-ceb3-454d-9df7-b49038c06e9b'::uuid,'063370G','a03dcfd0-a25c-48f2-95c4-0804f6be6502'::uuid,'172ade5e-9079-41d1-93a9-54e7dcf5bf92'::uuid),
('03','a9c35bb4-112f-4969-a6e5-280e03a7eb30'::uuid,'002996A','5687342c-50d1-4320-a02d-9e6c6ffa08b8'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349'::uuid,'0101673','c3d513ae-2872-4767-ba2a-9ea006cd5889'::uuid,'3e308dde-5abd-4956-b08d-7451d2cc38bb'::uuid),
('03','fa19c3e4-2f67-4b29-b35c-efe584230a4e'::uuid,'0101766','b92e9e92-c803-4f6b-b569-b6131d17fcba'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','ee5b6925-a6a8-48b8-afa4-f4cc641cdde4'::uuid,'030196A','93ab4e73-14e3-4aca-8465-d59db59b61cf'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','e5fa00ec-a1cf-4f3f-a6df-6353ddf8b28f'::uuid,'084237F','bcbb715f-5968-43bc-946b-c112fbe32bf1'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','0b844d1e-7efa-4108-9303-f81463476f17'::uuid,'085578K','97d71d57-f108-4ec1-bdec-41020dc1c5f3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid,'089239G','96d7dded-c58f-4627-a6b2-d6d6875bd2c3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','fc4f9d36-7f2b-49e5-a1be-9d1623f3dc77'::uuid,'103900G','8c8c2868-c48b-4c5c-ae35-9bde91cd9c4c'::uuid,'afc30442-6127-4fb1-9954-b1c7c9f04d89'::uuid),
('03','3df5ad76-c522-43a3-887e-9cf7808ef9ac'::uuid,'110546F','2b82e251-4279-483a-b17f-fce9a8f88326'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','77989c61-9060-4882-a664-935340b5be9a'::uuid,'0101395','f736ec5e-b549-4cd7-b681-b643816de88f'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','9f35cf58-415b-4b3d-855b-e4dce644a138'::uuid,'022342G','3169a13e-effa-4ebd-b82b-1dcd864aa0a9'::uuid,'d95c6e7f-fb7f-4f80-a15d-a5488b483df0'::uuid),
('03','4977257e-3b79-4648-b048-67c309f73966'::uuid,'110584M','08310379-5d69-491e-9076-341cf8d4a9f9'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','df39813f-6f1d-4d04-84b9-be3ae9ca1667'::uuid,'110585K','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','1e177b62-1798-4797-94c0-f7bc873141e4'::uuid,'110586J','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','49509241-3cc7-417a-b8cd-57288215c9e7'::uuid,'110587H','211fd2fe-17b1-40b8-b676-7a2459ce2c69'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','a209d9a0-faf2-473f-81e0-b75a00be0f0e'::uuid,'110588G','ae962906-e507-4b3b-afea-98cc6b5d71d4'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','5e14e2c2-b0f9-434d-96e2-15e7b009a646'::uuid,'115298K','c46d1d52-8152-46b6-bc35-79a0f62a71fa'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','e5822674-6fca-47a7-980f-dce5b054859d'::uuid,'115300K','71073913-69ec-4521-9b3d-fa246e89cb6f'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','9395c564-1a91-43d4-b1d3-bcc130d32f77'::uuid,'117713F','fe968657-e555-4f1a-bffa-40c203c3b49b'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','72bb5000-f10d-486c-b2b4-7fbf7d5a3dc4'::uuid,'117756F','2050dcd1-31a9-4101-9e52-0e6b08783f2f'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','f2dc9cdc-534c-439d-88c4-ea727dd9a0b9'::uuid,'117759C','fa933b07-b041-4eda-be38-63886c54772e'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','69edc739-7bdd-42dd-9974-84787ca3753b'::uuid,'117764F','40950e4b-5647-40fd-98e9-df982f609cf7'::uuid,'72c5da35-e8c6-4e83-9037-8ebdc5f97ffd'::uuid)) select x.code,l.evidence_id as ledger_id,e.content_hash as ledger_hash,e.source_url as ledger_url,t.content_hash=e.content_hash as same_hash,t.source_url=e.source_url as same_url from prior x join pipeline.field_check_ledger l on l.course_id=x.cid and l.field='fees' and l.reporting_year=2027 join pipeline.evidence_artifacts t on t.id=x.eid left join pipeline.evidence_artifacts e on e.id=l.evidence_id order by 1;

-- 14. yearOld
with prior(batch,cid,code,eid,job) as (values
('02','23b0a6cc-14e4-4c87-934a-1820a66c266a'::uuid,'082266F','9e5f5a18-d8c6-4d5f-8ddc-b0e90f29b174'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','3848fe3d-9ec8-44d2-9358-ee5650cb6ce1'::uuid,'082272G','95522562-8353-4c8a-a352-808859f7289a'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','02d33663-8b3e-497b-a202-82fb93121ef8'::uuid,'082273G','d1c7b8b9-6bae-41f0-b902-09f52af074f5'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','759f1085-4f53-4d57-b137-6efa5993f789'::uuid,'082301G','87f06863-155b-422e-9afb-7f14419573ca'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','b4ab16a8-7edd-4c80-b6c2-6f0f7f34d7f0'::uuid,'082306C','595aecc3-329c-4602-9fd4-fd59fa1d70c1'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','b7c1754c-78db-4fea-8267-30a711afd760'::uuid,'082307B','5ef17112-c8c7-4853-8672-7cdac2071fba'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','fe6324bd-a715-4e6a-9b26-70f4c06a3b11'::uuid,'082345G','84870970-ec16-4bd2-ad8c-95b68b70ed4d'::uuid,'51511e74-1e7c-47f7-bd31-ef0d0c0d4134'::uuid),
('02','1ebf5aac-afbb-42ed-825d-c224de85950c'::uuid,'082356D','eb21a654-9f55-4ef9-9f84-81dd11394bf1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f179f6da-387d-4606-9616-ca11af16980c'::uuid,'082373C','67ac0990-e99a-4ca5-b9e1-e407f0c92c42'::uuid,'58df3dd1-b254-4411-a49b-5a516426a3b1'::uuid),
('02','d65e431b-f0f0-4a73-a276-ec1b89ee49e9'::uuid,'091188G','be6d120a-e409-431b-bb98-d31a9c9acba5'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','05dcfb08-0464-4fa9-993a-5c7e6ded876d'::uuid,'096437K','49fadd3e-7efe-4006-b26e-480bf205df02'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','70cc0dde-fd30-4139-b154-81fd454ee5be'::uuid,'096442B','2fb2c063-3232-45ce-99f6-06c1b6414ac7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','91151017-cb66-45fe-a392-8ed3ce406fa0'::uuid,'099472E','8dfea4c4-8b70-489a-bbc5-41fb42109482'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','08ae39fe-70db-45d1-a539-12ee4e1f2ffa'::uuid,'103373C','d93849e9-3503-4c98-95cb-91103fa6a0d1'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','aafd0e99-e1e9-451e-9bf0-bbb14a12fc21'::uuid,'108331F','3310abb6-5838-4a49-b3e5-fbc8c4f7d469'::uuid,'412a1d01-23b7-4455-bff1-299b7a10280d'::uuid),
('02','d64de488-3a4e-4e9d-8643-cdca60f6aa9f'::uuid,'119825D','62aefe7c-a4ce-4151-b8d3-2cb830ca66a7'::uuid,'8000b4e9-195e-499a-841d-66674dcb7c7e'::uuid),
('02','f4fde4f0-e9ed-4f31-a243-2834ec21075c'::uuid,'029749E','678d2b25-19b6-47e1-8cbd-0bd0539142d3'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','0dd19929-6f55-461a-8da5-ac23b7cc0467'::uuid,'032796E','b889e956-9734-40a2-8b68-ebb4f13bc4be'::uuid,'cc87e9f5-5bac-42ec-99b1-d262bd80174e'::uuid),
('02','b5d0f4e8-793b-4e34-8909-93b1824837eb'::uuid,'111333M','084a067e-2d94-4637-8bc0-06c14b850991'::uuid,'732ddf18-c3c2-4ee7-b684-02eaa5cf1307'::uuid),
('02','8d1edfa6-4036-4b17-ae06-bdd7c6fcfed3'::uuid,'113784A','cd755b2d-1602-44eb-b493-1067679424d3'::uuid,'ca62fa84-18f4-4b68-b129-d0e2aa2deee2'::uuid),
('02','a07dc9a2-bb6a-43a4-8cc0-dbffc6dd7844'::uuid,'115617M','a1c508ef-e09c-43b3-be82-f16e49e242be'::uuid,'4fb63bfa-55a6-44ea-9c39-59ba705cd9e1'::uuid),
('02','442a6349-ceb3-454d-9df7-b49038c06e9b'::uuid,'063370G','a03dcfd0-a25c-48f2-95c4-0804f6be6502'::uuid,'172ade5e-9079-41d1-93a9-54e7dcf5bf92'::uuid),
('03','a9c35bb4-112f-4969-a6e5-280e03a7eb30'::uuid,'002996A','5687342c-50d1-4320-a02d-9e6c6ffa08b8'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','9f9ba9eb-e5d8-4c13-97b9-dc0c25dce349'::uuid,'0101673','c3d513ae-2872-4767-ba2a-9ea006cd5889'::uuid,'3e308dde-5abd-4956-b08d-7451d2cc38bb'::uuid),
('03','fa19c3e4-2f67-4b29-b35c-efe584230a4e'::uuid,'0101766','b92e9e92-c803-4f6b-b569-b6131d17fcba'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','ee5b6925-a6a8-48b8-afa4-f4cc641cdde4'::uuid,'030196A','93ab4e73-14e3-4aca-8465-d59db59b61cf'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','e5fa00ec-a1cf-4f3f-a6df-6353ddf8b28f'::uuid,'084237F','bcbb715f-5968-43bc-946b-c112fbe32bf1'::uuid,'5ed10466-00a4-4057-a805-3e0871143ef9'::uuid),
('03','0b844d1e-7efa-4108-9303-f81463476f17'::uuid,'085578K','97d71d57-f108-4ec1-bdec-41020dc1c5f3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','3cf2b6e0-1ce9-4dad-8b23-2eeadda9be0d'::uuid,'089239G','96d7dded-c58f-4627-a6b2-d6d6875bd2c3'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','fc4f9d36-7f2b-49e5-a1be-9d1623f3dc77'::uuid,'103900G','8c8c2868-c48b-4c5c-ae35-9bde91cd9c4c'::uuid,'afc30442-6127-4fb1-9954-b1c7c9f04d89'::uuid),
('03','3df5ad76-c522-43a3-887e-9cf7808ef9ac'::uuid,'110546F','2b82e251-4279-483a-b17f-fce9a8f88326'::uuid,'bbccd289-83d0-4467-8b8c-d010328c0692'::uuid),
('03','77989c61-9060-4882-a664-935340b5be9a'::uuid,'0101395','f736ec5e-b549-4cd7-b681-b643816de88f'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','9f35cf58-415b-4b3d-855b-e4dce644a138'::uuid,'022342G','3169a13e-effa-4ebd-b82b-1dcd864aa0a9'::uuid,'d95c6e7f-fb7f-4f80-a15d-a5488b483df0'::uuid),
('03','4977257e-3b79-4648-b048-67c309f73966'::uuid,'110584M','08310379-5d69-491e-9076-341cf8d4a9f9'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','df39813f-6f1d-4d04-84b9-be3ae9ca1667'::uuid,'110585K','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','1e177b62-1798-4797-94c0-f7bc873141e4'::uuid,'110586J','b147b762-f485-4f6a-ba57-3805bbf218c8'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','49509241-3cc7-417a-b8cd-57288215c9e7'::uuid,'110587H','211fd2fe-17b1-40b8-b676-7a2459ce2c69'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','a209d9a0-faf2-473f-81e0-b75a00be0f0e'::uuid,'110588G','ae962906-e507-4b3b-afea-98cc6b5d71d4'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','5e14e2c2-b0f9-434d-96e2-15e7b009a646'::uuid,'115298K','c46d1d52-8152-46b6-bc35-79a0f62a71fa'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','e5822674-6fca-47a7-980f-dce5b054859d'::uuid,'115300K','71073913-69ec-4521-9b3d-fa246e89cb6f'::uuid,'c019cd47-7b88-435e-bd62-6928934fcea5'::uuid),
('03','9395c564-1a91-43d4-b1d3-bcc130d32f77'::uuid,'117713F','fe968657-e555-4f1a-bffa-40c203c3b49b'::uuid,'e0bc0fbe-5935-464c-ad31-3c26d923f24a'::uuid),
('03','72bb5000-f10d-486c-b2b4-7fbf7d5a3dc4'::uuid,'117756F','2050dcd1-31a9-4101-9e52-0e6b08783f2f'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','f2dc9cdc-534c-439d-88c4-ea727dd9a0b9'::uuid,'117759C','fa933b07-b041-4eda-be38-63886c54772e'::uuid,'e9057919-ccc2-4837-8ca9-caa2b52c6c46'::uuid),
('03','69edc739-7bdd-42dd-9974-84787ca3753b'::uuid,'117764F','40950e4b-5647-40fd-98e9-df982f609cf7'::uuid,'72c5da35-e8c6-4e83-9037-8ebdc5f97ffd'::uuid)) select c.course_code,f.fee_year,f.amount,f.basis,f.id,f.source_fee_key,f.evidence_id,e.source_url,e.content_hash, (r.output->>'text') ~* 'Academic Year[[:space:]]*2027' heading_2027, (r.output->>'text') ~* 'Academic Year[[:space:]]*2026' heading_2026, r.reader_build from prior x join catalogue.courses c on c.id=x.cid join catalogue.course_fees f on f.course_id=x.cid and f.audience='international' and f.fee_year=2026 and f.status='active' and f.fee_type='provider_current_tuition' left join pipeline.evidence_artifacts e on e.id=f.evidence_id left join lateral (select output, reader_build from pipeline.reader_job_item_results r where r.evidence_id=e.id and r.evidence_sha256=e.content_hash and r.route='page_text_v1' order by recorded_at desc limit 1) r on true where c.provider_id='e47a940d-186f-4a17-bb22-2b794b73248c' order by 1;

-- 15. evidlock
select c.course_code, i.id item_id,i.field_code,i.status,i.evidence_id from pipeline.layer4_review_items i join catalogue.courses c on c.id=i.entity_id where c.course_code in ('063370G','022342G','089239G','103900G') and i.status='pending' and i.field_code ~* 'fee|tuition';

-- 16. newpins
select p.id as pid,mm.active_version, v.version,v.state, encode(sha256(convert_to(v.mapping::text,'UTF8')),'hex') latest_hash,encode(sha256(convert_to(m.mapping::text,'UTF8')),'hex') active_hash,security.d74_rules_sha_v1(p.id,2027) rules_sha, (select string_agg(r.id::text||'/'||r.rule_key,',' order by r.id) from pipeline.reader_rules r where r.provider_id=p.id and r.field='fees' and r.state='active') provider_rules
from catalogue.providers p left join pipeline.mapping_module_state mm on mm.provider_id=p.id and mm.module='fees'
left join pipeline.uni_adapter_mapping_versions m on m.provider_id=p.id and m.version=mm.active_version
join lateral (select version,mapping,state from pipeline.uni_adapter_mapping_versions x where x.provider_id=p.id order by version desc limit 1) v on true
where p.id in ('42ea5eb7-d243-4e4d-a780-22858a090377','62e61a02-9fcb-4c5e-bb11-1c43bed6eee6','1719c3ba-1ddf-483e-935e-c750124ba99c','bac82321-ded7-4e10-a71d-b18f3ae4d1c7','de2201a1-69ee-40ff-b6aa-0e54e535e6c0','9cc8ef21-52ec-4c18-849a-598ba1072459','141c895b-9fd5-4c10-9427-bf457593de37','6f5cb7f7-7c70-4c06-970f-f368c3a786e2','f34fae5e-b5b9-4c82-a6ca-44bf0803020e','4f86e09a-557c-4544-a0a3-3eb5dc8468a9','e47a940d-186f-4a17-bb22-2b794b73248c') order by 1;

-- 17. next
with base as materialized (select c.id,c.provider_id pid,c.course_code as code,c.display_title,cp.url,cp.evidence_id eid,cp.identity_basis,e.content_hash as sha,
(select count(*) from pipeline.manual_locks l where l.entity='course' and l.entity_id=c.id and (l.field='all' or l.field ~* 'fee|tuition')) as locked,
(select count(*) from pipeline.layer4_review_items i where i.entity_id=c.id and i.status='pending' and i.field_code ~* 'fee|tuition') as pending,
l.outcome,l.held_reasons, l.evidence_id as ledger_eid,
(select count(*) from pipeline.bulk_admission_receipts a where a.course_id=c.id and a.field='fees' and a.reporting_year=2027) as receipts
from catalogue.courses c left join pipeline.coverage_course_pages cp on cp.course_id=c.id and cp.status='bound' left join pipeline.evidence_artifacts e on cp.evidence_id=e.id
left join pipeline.field_check_ledger l on l.course_id=c.id and l.field='fees' and l.reporting_year=2027
where c.provider_id in ('42ea5eb7-d243-4e4d-a780-22858a090377','62e61a02-9fcb-4c5e-bb11-1c43bed6eee6','1719c3ba-1ddf-483e-935e-c750124ba99c','bac82321-ded7-4e10-a71d-b18f3ae4d1c7','de2201a1-69ee-40ff-b6aa-0e54e535e6c0','9cc8ef21-52ec-4c18-849a-598ba1072459','141c895b-9fd5-4c10-9427-bf457593de37','6f5cb7f7-7c70-4c06-970f-f368c3a786e2','f34fae5e-b5b9-4c82-a6ca-44bf0803020e','4f86e09a-557c-4544-a0a3-3eb5dc8468a9') and c.lifecycle_status='active' and c.open_to_international
and exists(select 1 from catalogue.course_fees f where f.course_id=c.id and f.status='active' and f.audience='international' and f.fee_type='provider_current_tuition' and f.fee_year<2027)
and not exists(select 1 from catalogue.course_fees f where f.course_id=c.id and f.status='active' and f.audience='international' and f.fee_type='provider_current_tuition' and f.fee_year>=2027)
), screened as materialized (select b.*, r.reader_build,r.job_id, r.output->>'international_view' as intl, r.output->>'fee_status' as fee_status,r.output->'fee' as fee, r.output->'cricos_codes' printed, r.output#>>'{d74_proof,rules_sha}' as rules_sha,
t.txt from base b left join lateral (select output,reader_build,job_id from pipeline.reader_job_item_results r where r.evidence_id=b.eid and r.evidence_sha256=b.sha and r.status='ok' and r.route='fields_v1' order by r.recorded_at desc,r.job_id limit 1) r on true
left join lateral (select output->>'text' as txt from pipeline.reader_job_item_results t where t.evidence_id=b.eid and t.evidence_sha256=b.sha and t.status='ok' and t.route='page_text_v1' order by t.recorded_at desc,t.job_id limit 1) t on true ) select pid,code,id,eid,sha,url,identity_basis,locked,pending,outcome,held_reasons,receipts,reader_build,job_id, intl,fee_status,fee->>'year' as fee_year,printed,rules_sha, length(txt) chars, txt ~* '(2027.{0,145}[$]|[$].{0,145}2027)' near_price, strpos(upper(txt),code)>0 own_code from screened order by pid,code;

-- 18. roles
select p.oid::regprocedure::text p, pg_get_function_arguments(p.oid) as args,md5(prosrc) definition_md5,provolatile from pg_proc p where pronamespace='security'::regnamespace and proname in ('uni_adapter_mapping_save_v1','uni_adapter_mapping_check_v1','native_fee_admit_v1','bulk_admit_v1','bulk_admit_tick_v1','reader_job_admit_fees_v1','reader_job_admit_fees_governed_v1','d74_rules_sha_v1');

-- Clock, reader confirmation and active cron count.
select now() at time zone 'Australia/Melbourne' as melbourne,(select count(*) from cron.job where active) crons,(select build from pipeline.reader_build_confirmations where superseded_at is null order by confirmed_at desc limit 1) build;
