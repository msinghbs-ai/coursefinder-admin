-- Disposable fixture. Synthetic identities only. Everything from the candidate rows onwards is the repository's own code:
-- proofs_from_candidates, the writers, triggers, constraints, fences, receipts, judgements, validator, the admission tick.
-- Stubbed (upstream of the writer, owned by the reader and admission lanes): proof source choice, page identity and binding.
create schema fx;
set session_replication_role = replica;
insert into ref.countries(id,iso_alpha2,iso_alpha3,name) values ('a0000000-0000-0000-0000-000000000001','AU','AUS','Testland');
insert into ref.provider_types(id,code,name) values ('a0000000-0000-0000-0000-000000000002','university','University');
insert into ref.currencies(code,name) values ('AUD','Dollar') on conflict do nothing;
update pipeline.platform_toolset_settings set value='["AU"]' where key='d74.countries';
create function fx.u(p text) returns uuid language sql immutable as $$ select md5('bw-'||p)::uuid $$;
create function fx.yr() returns int language sql stable as $$ select security.d74_reporting_year_v1() $$;
create function fx.provider(p text, p_on_filled text) returns uuid language plpgsql as $$
declare v uuid := fx.u('provider-'||p); s uuid := fx.u('source-'||p);
begin
  insert into pim.entity_registry(id,entity_type,stable_key) values (v,'provider','bw-'||p);
  insert into catalogue.providers(id,stable_key,canonical_name,country_id,provider_type_id,website) values (v,'bw-'||p,'Synthetic '||p,'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002','https://'||lower(p)||'.example');
  insert into pipeline.sources(id,source_type,provider_id,url,status) values (s,'provider_course_page_sweep',v,'https://'||lower(p)||'.example','active');
  insert into search.enrichment_source_gates(projection_code,domain_code,source_id,gate_status,approval_ref) values ('courses','provider_current_tuition',s,'approved','fixture');
  insert into pipeline.uni_adapter_mapping_versions(provider_id,version,mapping,state,reason) values (v,1,jsonb_build_object('rules',jsonb_build_object('intakes',jsonb_build_object('on_filled',p_on_filled),'fees',jsonb_build_object('on_filled',p_on_filled))),'active','fixture');
  insert into pipeline.mapping_module_state(provider_id,module,active_version) values (v,'fees',1),(v,'intakes',1);
  return v;
end $$;
create function fx.job(p text, p_job text) returns uuid language plpgsql as $$
declare j uuid := fx.u('job-'||p_job);
begin
  insert into pipeline.reader_jobs(id,route,reader_version,slot,items_total,state,requested_by,reason,finished_at,reader_build) values (j,'fields_v1','v1','fixture',1,'done','fixture','fixture',now(),'build1');
  insert into pipeline.reader_job_manifests(job_id,route,domains,reader_version,fee_year,mappings,items,items_count,settings_json_sha256)
  values (j,'fields_v1','{}','v1',fx.yr(),jsonb_build_array(jsonb_build_object('provider_id',fx.u('provider-'||p),'mapping_version','1')),'[]',1,'x');
  return j;
end $$;
create function fx.course(p text, c text) returns uuid language plpgsql as $$
declare v uuid := fx.u('course-'||p||c);
begin
  insert into pim.entity_registry(id,entity_type,stable_key) values (v,'course','bw-'||p||c);
  insert into catalogue.courses(id,stable_key,provider_id,canonical_title,course_code,duration_value,duration_unit,open_to_international) values (v,'bw-'||p||c,fx.u('provider-'||p),'Course '||c,c,3,'years',true);
  return v;
end $$;
create function fx.page(p text, e text) returns uuid language plpgsql as $$
declare v uuid := fx.u('page-'||p||e);
begin
  insert into pipeline.evidence_artifacts(id,evidence_type,source_url,storage_path,content_hash,metadata) values (v,'provider_course_page_text','https://'||lower(p)||'.example/'||e,'fx/'||e,md5(p||e),jsonb_build_object('provider_id',fx.u('provider-'||p))) on conflict do nothing;
  return v;
end $$;
create table fx.binding(id bigint, kind text, course_id uuid, primary key(kind,id));
create function fx.intake(p text, p_job text, c text, e text, n int, p_date text, p_label text, p_campus uuid default null) returns bigint language plpgsql as $$
declare v bigint; pg uuid := fx.page(p,e); nm text := (select name from catalogue.campuses where id=p_campus);
begin
  insert into pipeline.d74_proved_rows(evidence_id,route,reader_version,stored_by_job,provider_id,field,ordinal,reporting_year,evidence_sha256,portable,value,quote,checks,reader_build)
  values (pg,'fields_v1',p_job,fx.u('job-'||p_job),fx.u('provider-'||p),'intakes',n,fx.yr(),md5(p||e),false,
    jsonb_strip_nulls(jsonb_build_object('kind','dated','date',p_date,'period',p_label,'campus',nm,'quote',p_label||' starts '||p_date)),p_label||' starts '||p_date,
    '{"international_view":true,"target_year":true,"quote_on_page":true,"date_in_quote":true}','build1') returning id into v;
  insert into fx.binding values (v,'r',fx.u('course-'||p||c)); return v;
end $$;
create function fx.fee(p text, p_job text, c text, e text, p_amount text, p_period text default 'year') returns bigint language plpgsql as $$
declare v bigint; pg uuid := fx.page(p,e);
begin
  insert into pipeline.d74_proved_candidates(evidence_id,route,reader_version,stored_by_job,provider_id,field,reporting_year,evidence_sha256,portable,value,quote,checks,year_source,reader_build)
  values (pg,'fields_v1',p_job,fx.u('job-'||p_job),fx.u('provider-'||p),'fees',fx.yr(),md5(p||e),false,jsonb_build_object('amount',p_amount,'period',p_period),
    fx.yr()||' annual fee A$'||p_amount,'{"international_view":true,"target_year":true,"quote_on_page":true,"aud_value":true,"period_allowed":true,"basis_proved":true}','quote','build1') returning id into v;
  insert into fx.binding values (v,'c',fx.u('course-'||p||c)); return v;
end $$;
create function fx.item(p text, p_job text, p_field text, p_row bigint) returns bigint language sql as $$
  insert into pipeline.admit_ready_items(provider_id,job_id,field,reporting_year,evidence_id,source,source_row_id,ordinal,course_id,course_checked,proof_at)
  select fx.u('provider-'||p),fx.u('job-'||p_job),p_field,fx.yr(),x.e,case p_field when 'fees' then 'candidate' else 'proved_row' end,p_row,x.o,
    (select course_id from fx.binding where id=p_row and kind=case p_field when 'fees' then 'c' else 'r' end),true,now()
  from (select evidence_id e,ordinal o from pipeline.d74_proved_rows where id=p_row and p_field='intakes' union all select evidence_id,null from pipeline.d74_proved_candidates where id=p_row and p_field='fees') x returning id $$;
set session_replication_role = origin;
create or replace function security.d74_proof_source_v1(p_provider uuid,p_job uuid,p_field text,p_year int) returns text language sql stable as $$ select 'candidates'::text $$;
create or replace function security.d74_proof_ready_v1(p_provider uuid,p_job uuid,p_field text,p_year int) returns boolean language sql stable as $$ select true $$;
create or replace function security.d74_candidate_rows_pages_v1(p_provider uuid,p_job uuid,p_field text,p_year int)
 returns table(evidence_id uuid,content_hash text,source_url text,storage_path text,evidence_sha256 text,printed_exists boolean,course_id uuid,bound boolean,cand pipeline.d74_proved_rows) language sql stable as $$
 select e.id,e.content_hash,e.source_url,e.storage_path,r.evidence_sha256,true,b.course_id,true,r from pipeline.d74_proved_rows r join pipeline.evidence_artifacts e on e.id=r.evidence_id join fx.binding b on b.id=r.id and b.kind='r'
  where r.stored_by_job=p_job and r.field=p_field and r.reporting_year=p_year $$;
create or replace function security.d74_candidate_pages_v1(p_provider uuid,p_job uuid,p_field text,p_year int)
 returns table(evidence_id uuid,content_hash text,source_url text,storage_path text,evidence_sha256 text,printed_exists boolean,course_id uuid,bound boolean,cand pipeline.d74_proved_candidates) language sql stable as $$
 select e.id,e.content_hash,e.source_url,e.storage_path,r.evidence_sha256,true,b.course_id,true,r from pipeline.d74_proved_candidates r join pipeline.evidence_artifacts e on e.id=r.evidence_id join fx.binding b on b.id=r.id and b.kind='c'
  where r.stored_by_job=p_job and r.field=p_field and r.reporting_year=p_year $$;
insert into pipeline.pilot_write_validator_qualifications(validator_md5,validator_version,cases,passed,failed,verdict,results) select security.pilot_write_validator_md5_v1(),'fixture',1,1,0,'pass','[]';
create function fx.live(c uuid) returns text language sql as $$ select coalesce(string_agg(intake_label||' '||start_date||' '||status||coalesce(' @'||left(campus_id::text,4),''),' | ' order by start_date,status,intake_label),'(none)') from catalogue.course_intakes where course_id=c $$;
create function fx.fees(c uuid) returns text language sql as $$ select coalesce(string_agg(amount||' '||basis||' '||status,' | ' order by amount,status),'(none)') from catalogue.course_fees where course_id=c $$;
create function fx.disp(c uuid) returns text language sql as $$ select string_agg(b.field||'#'||d.row_number||' '||d.reason||coalesce(' ['||d.writer_reason||']','')||case when d.receipt_id is not null then ' receipt' else '' end,' ; ' order by b.created_at,d.row_number) from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id=d.batch_id where d.course_id=c $$;
set session_replication_role = replica;
insert into ref.study_levels(id,code,name) values ('a0000000-0000-0000-0000-000000000003','fxlevel','Fixture level');
insert into pipeline.platform_toolset_settings(toolset_key,key,label,help,kind,value,unit,sort,section,used_by,reason) values ('pipeline','d74.fee_level.fxlevel.min','a','a','number','1000','a',1,'D74 checks','fixture','fixture'),('pipeline','d74.fee_level.fxlevel.max','a','a','number','90000','a',1,'D74 checks','fixture','fixture');
create function fx.level(c uuid) returns void language sql as $$ update catalogue.courses set study_level_id='a0000000-0000-0000-0000-000000000003' where id=c $$;
set session_replication_role = origin;
