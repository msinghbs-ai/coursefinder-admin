-- UNSW Sydney | English policy increment 01 | 12 December 2026
-- One read-only statement. Result is a rehearsal, never a write manifest.
-- Use the authorised Pilot diagnostic role. Stop on drift. No HTTP or jobs.
with
cfg as (select '22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid provider, 'https://www.unsw.edu.au/study/how-to-apply/english-language-requirements' policy_url),
bases as materialized (
 select v.version,v.mapping from pipeline.uni_adapter_mapping_versions v cross join cfg
 where provider_id=cfg.provider and (
 (v.version=14 and v.state='active' and encode(sha256(convert_to(v.mapping::text,'UTF8')),'hex')='e667d8a502b1d0ee93b612bc8fa873b7ed4b11ac915ab3e005aa4127be084c7b')
 or (v.version=20 and v.state='draft' and encode(sha256(convert_to(v.mapping::text,'UTF8')),'hex')='e081ac979d583f5c976837ff43b50333efe65b8407831b8db45bebc86cf653e8'))
),
pins(eid,sha) as (values
 ('c13ca6bf-dc19-4cec-a9bd-ad011f1a50c0'::uuid,'e414bf525adab41f45dc35e6dbb1cabd08f7c7bf769d14202d6e425aaa263fea'),
 ('e372da37-2cee-401a-bddb-7b36642dd6aa'::uuid,'b4c98896936b0709476fcdcaa7ab5938f7a24542573a19f62f097eb844e0b095')),
policy as materialized (
 select p.eid,p.sha,a.captured_at,r.txt from pins p cross join cfg
 join pipeline.evidence_artifacts a on a.source_url=cfg.policy_url
 join lateral (
   select output->>'text' txt from pipeline.reader_job_results r
   where r.evidence_id=a.id and r.evidence_sha256=a.content_hash and r.status='ok'
     and r.route='page_text_v1' and r.output->>'text_truncated'='false'
   order by recorded_at desc,reader_version desc limit 1
 ) r on true
 where a.id=p.eid and a.content_hash=p.sha and a.storage_path is not null and md5(r.txt)='49f23e8530f4843011e20a24c40a998a'
),
latest as materialized (
 select * from policy order by captured_at desc limit 1
),
-- Parse one central copy. Match a named test section and the exact
-- undergraduate column. Stop at postgraduate coursework, before other tests.
tests(test,heading,normal,exception) as (values
  ('IELTS','IELTS (International', '6.5 overall (min. 6.0 in each subtest)', null),
  ('TOEFL_IBT','TOEFL iBT (Test of E', '90 overall (min. 23 in writing, 22 in reading, listening and speaking)', 'The following programs require 94 overall (min. 27 in writing, 24 in reading and listening, and 23 in speaking)'),
  ('PTE','PTE (Pearson Test of', '64 overall (min. 54 in each subtest)', 'The following programs require 65 overall (min. 65 in each subtest)')),
lines as materialized (
 select n,trim(both E'\r' from s) s from latest cross join lateral regexp_split_to_table(txt,E'\n') with ordinality x(s,n)
),
fac as materialized (
 select l.n,(select l2.s from lines l2 where l2.n=l.n+1) normal,
   (select string_agg(s,E'\n' order by n) from lines x where x.n>l.n+1 and x.n<
     (select min(n) from lines where n>l.n and s='Postgraduate coursework')) exceptions
 from lines l where l.s='Arts, Design & Architecture Undergraduate'
),
matrix as materialized (
 select t.*,f.n,f.exceptions from tests t join fac f on t.normal=f.normal
 where exists(select from lines h where h.n between f.n-22 and f.n-1 and left(h.s,length(t.heading))=t.heading)
   and (t.exception is null or position(t.exception in f.exceptions)>0)
),
scope(code,cid,eid,sha,title,printed,policy_name,url) as (values
  ('001916C','a3077057-0faf-4008-a8c8-1029054bcda9'::uuid,'3d011b7c-56e8-40d7-be89-b2b22aedb4b0'::uuid,'fb71aa52deccfa1e03cff921e83d0f9d22bfeaf1681777a7f081aeefce954982',
   'Bachelor of Arts','Bachelor of Arts','Bachelor of Arts','https://www.unsw.edu.au/study/undergraduate/bachelor-of-arts'),
  ('074888J','99fbf4f6-da2e-4037-9f07-f0c774a35560'::uuid,'12cf01ec-ef22-4b2c-ac12-86865cb07ec4'::uuid,'7fb3e5f154e3057849f6328feaff49a5a7fa4a841c0f6673625a86c9dce32e9f',
   'Bachelor of Social Work (Honours)/Bachelor of Arts','Bachelor of Social Work (Honours) / Arts','Bachelor of Social Work/Arts','https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-arts'),
  ('082207F','df2569f0-3924-4040-bc06-7cdaf974571f'::uuid,'b41dc7c9-af3c-4b5f-a7e6-ef3ce4d8d457'::uuid,'8f93405ba211f8e28b00f8c5cfe24c6b85a139ae078a1cbc94c993e0427db870',
   'Bachelor of Social Work (Honours)/Bachelor of Criminology and Criminal Justice','Bachelor of Social Work (Honours) / Criminology & Criminal Justice','Bachelor of Social Work/Criminology & Criminal Justice','https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-honours-criminology-and-criminal-justice'),
  ('110659H','b935db91-7ca8-4abd-a402-8ce056912667'::uuid,'f1d79081-28bd-4df3-8cb0-e5255c6be1a3'::uuid,'fd0154aa445bda36b7b56998f8b3d3884e858c0e0d1f6b8ade1131ec72197570',
   'Bachelor of Social Work (Honours)/Bachelor of Social Sciences','Bachelor of Social Work (Honours) / Social Sciences','Bachelor of Social Work/Social Sciences','https://www.unsw.edu.au/study/undergraduate/bachelor-of-social-work-honours-social-sciences')
),
verified as materialized (
 select s.*,r.txt from scope s cross join cfg
 join catalogue.courses c on c.provider_id=cfg.provider
 join ref.study_levels sl on sl.id=c.study_level_id
 join pipeline.coverage_course_pages b on b.course_id=c.id and b.provider_id=c.provider_id and b.status='bound'
 join pipeline.evidence_artifacts a on a.id=b.evidence_id and a.storage_path is not null
 join lateral (
   select output->>'text' txt,output->>'title' page_title,output->'links' links from pipeline.reader_job_results
   where evidence_id=a.id and evidence_sha256=a.content_hash and route='page_text_v1' and status='ok'
     and output->>'text_truncated'='false' order by recorded_at desc,reader_version desc limit 1
 ) r on true
 where c.id=s.cid and c.course_code=s.code and c.canonical_title=s.title and c.lifecycle_status='active'
   and c.open_to_international and sl.code=case when s.code='001916C' then 'bachelor' else 'bachelor_honours' end
   and a.id=s.eid and a.content_hash=s.sha and a.source_url=s.url and b.url=s.url
   and r.page_title=s.printed and position('CRICOS code '||s.code in r.txt)>0
   and exists(select from jsonb_array_elements(r.links) u where u->>'href'=cfg.policy_url)
   and position(E'\nArts, Design & Architecture\nSeek and solve' in r.txt)>0
   and not exists(select from pipeline.manual_locks ml where ml.entity='course' and ml.entity_id=c.id)
),
named as materialized (
 select v.code,v.policy_name,m.test,m.n,m.exception from verified v cross join matrix m
 where v.code<>'001916C' and m.test in ('PTE','TOEFL_IBT')
 and v.policy_name=any(string_to_array(split_part(m.exceptions,m.exception||E'\n',2),E'\n'))
),
guard as (
 select (select count(*)=2 from bases) and
 (select max(version)=20 from pipeline.uni_adapter_mapping_versions,cfg where provider_id=cfg.provider) and
 (select count(*)=2 from policy) and
 (select eid='e372da37-2cee-401a-bddb-7b36642dd6aa'::uuid from latest) and
 (select id='e372da37-2cee-401a-bddb-7b36642dd6aa'::uuid from pipeline.evidence_artifacts,cfg where source_url=policy_url and storage_path is not null order by captured_at desc limit 1) and
 (select count(*)=3 and count(distinct test)=3 from matrix) and
 (select count(*)=4 and count(distinct cid)=4 from verified) and
 (select count(*)=6 and count(distinct (code,test))=6 from named) as ok
)
-- English is independent of the fee test. Only the BA control is added to
-- the in-memory mapping. Hold all Social Work results outside the mapping.
, extension as (
 select jsonb_build_object('rule_id','UNSW-ADA-001916C-UG','precedence',1,
   'match',jsonb_build_object('course_codes',jsonb_build_array('001916C')),
   'level','UNSW_ADA_BA_001916C') rule,
 '{"IELTS":{"overall":6.5,"min_each":6},"PTE":{"overall":64,"min_each":54},
   "TOEFL_IBT":{"overall":90,"bands":{"writing":23,"reading":22,"listening":22,"speaking":22}},
   "quote":"Arts, Design & Architecture Undergraduate","scope":"Bachelor of Arts 001916C only"}'::jsonb level,
 (select jsonb_build_object('course_id',cid,'course_code',code,'page_title',printed,
    'source_url',url,'evidence_id',eid,'sha256',sha) from verified where code='001916C') scope_ref,
 (select jsonb_build_object('id',eid,'url',policy_url,'sha256',sha) from latest,cfg) policy_ref
),
-- Do not overwrite the draft with the active mapping or the reverse.
candidates as materialized (
 select b.version,b.mapping as original,
 jsonb_set(b.mapping,'{english}',(b.mapping->'english') || jsonb_build_object(
  'rules',jsonb_build_array(x.rule) || (b.mapping#>'{english,rules}'),
  'levels',(b.mapping#>'{english,levels}') || jsonb_build_object('UNSW_ADA_BA_001916C',x.level),
  'evidence',(b.mapping#>'{english,evidence}') || jsonb_build_array(x.policy_ref),
  'course_scope_evidence',(b.mapping#>'{english,course_scope_evidence}') || jsonb_build_array(x.scope_ref))) as proposed
 from bases b cross join extension x cross join guard where guard.ok
),
checks as (
 select version, security.uni_adapter_mapping_check_v1(proposed) ck,
 (original-'english'=proposed-'english' and
 (proposed#>'{english,rules}')-0=original#>'{english,rules}' and
 (proposed#>'{english,levels}')-'UNSW_ADA_BA_001916C'=original#>'{english,levels}' and
 (proposed#>'{english,evidence}')-(-1)=original#>'{english,evidence}' and
 (proposed#>'{english,course_scope_evidence}')-(-1)=original#>'{english,course_scope_evidence}') preserved
 from candidates
),
-- Recheck active control scores including all bands, never propose duplicate writes.
control as (
 select count(distinct t.code)=3 and count(*)=3 and bool_and(coalesce(
   r.overall_score=(x.level->t.code->>'overall')::numeric and
   (select bool_and(coalesce((r.component_scores->>band)::numeric=
     coalesce(x.level->t.code->'bands'->>band,x.level->t.code->>'min_each')::numeric,false))
    from unnest(array['writing','reading','listening','speaking']) band),false)) ok
 from catalogue.course_english_requirements r join ref.english_tests t on t.id=r.english_test_id
 join verified v on v.cid=r.course_id cross join extension x
 where v.code='001916C' and r.status='active' and t.code in ('IELTS','TOEFL_IBT','PTE')
),
review as (
 select n.code,n.test,n.policy_name,n.n as faculty_line,n.exception as source_line,v.eid as course_evidence,
 case n.test when 'PTE' then '{"overall":65,"min_each":65}'::jsonb
 when 'TOEFL_IBT' then '{"overall":94,"bands":{"writing":27,"reading":24,"listening":24,"speaking":23}}'::jsonb end observation,
 exists(select from catalogue.course_english_requirements r join ref.english_tests t on t.id=r.english_test_id
   where r.course_id=v.cid and t.code=n.test and r.status='active') already_present,
 exists(select from bases b cross join lateral jsonb_array_elements(b.mapping#>'{english,rules}') z
  where b.version=20 and z->>'rule_id'='UNSW-HOLD-DOUBLE-EXC' and z#>'{match,course_codes}' ? n.code) draft_hold
 from named n join verified v on n.code=v.code
),
result as (
 select coalesce(guard.ok and control.ok and (select count(*)=2 and bool_and(ck->>'ok'='true' and preserved) from checks)
 and (select count(*)=6 and bool_and(draft_hold and not already_present) from review),false) ok from guard,control
)
-- Show the rest of the direct-link cohort. Never default to one faculty.
, c as (select c.id,c.course_code,c.canonical_title from catalogue.courses c where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and c.lifecycle_status='active' and c.open_to_international), e as (select c.id,c.course_code,c.canonical_title,count(r.id) as total,count(*) filter(where r.source_requirement_key like '%:eng-policy-faculty:%') as faculty, count(*) filter(where r.notes ilike '%aa02adf3%') ns, max(r.overall_score) filter(where t.code='IELTS' and r.source_requirement_key like '%:eng-policy-faculty:%') as ielts from c left join catalogue.course_english_requirements r on c.id=r.course_id and r.status='active' left join ref.english_tests t on t.id=r.english_test_id group by c.id,c.course_code,c.canonical_title) , d as (select e.*,a.id as eid,t.fulltext,t.code,t.linked from e left join pipeline.coverage_course_pages b on b.course_id=e.id and b.status='bound' and b.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' left join pipeline.evidence_artifacts a on a.id=b.evidence_id and a.storage_path is not null and nullif(a.content_hash,'') is not null left join lateral (select true as fulltext,strpos(r.output->>'text',nullif(e.course_code,''))>0 as code,exists(select from jsonb_array_elements(r.output->'links') l where l->>'href'='https://www.unsw.edu.au/study/how-to-apply/english-language-requirements') linked from pipeline.reader_job_results r where r.evidence_id=a.id and r.evidence_sha256=a.content_hash and r.status='ok' and r.route='page_text_v1' and r.output->>'text_truncated'='false' and nullif(trim(r.output->>'text'),'') is not null order by recorded_at desc,reader_version desc limit 1)t on true where e.total=0),
linked as (
 select distinct course_code,
 case when course_code in (select code from review) then 'REVIEW_NAMED_PTE_TOEFL_ONLY'
 when course_code='110654B' then 'HOLD_ADA_POSTGRADUATE_CONFLICT'
 when exists(select from bases b cross join lateral jsonb_array_elements(mapping#>'{english,rules}') z
   where b.version=20 and z->>'rule_id'='UNSW-HOLD-DOUBLE-EXC' and (z#>'{match,course_codes}') ? d.course_code) then 'HOLD_DOUBLE_OR_EXCEPTION'
 else 'HOLD_REVIEW_SCOPE' end verdict
 from d where linked and code
)
select case when result.ok then 'REHEARSAL_ONLY' else 'STOP_RECHECK_INPUTS' end as decision,
 (select count(*) from verified) as verified_courses,(select count(*) from matrix) as test_sections,
 (select ok from control) as ba_unchanged,
 (select jsonb_agg(to_jsonb(c) order by version) from checks c) as parent_checks,
 case when result.ok then (select to_jsonb(x) from extension x) end as ba_increment,
 case when result.ok then (select jsonb_agg(to_jsonb(r) order by code,test) from review r) end as held_do_not_import,
 case when result.ok then (select jsonb_object_agg(course_code,verdict order by course_code) from linked) end as course_dispositions
from result;
