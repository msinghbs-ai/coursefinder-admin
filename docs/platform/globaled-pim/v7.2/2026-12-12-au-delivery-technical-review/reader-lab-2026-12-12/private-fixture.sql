-- SELECT only. Return one JSON value for the local test. Keep private and ephemeral.
-- Never post the result to GitHub, an external service, a shared console or CI logs.
with t as (select i.evidence_id as ev, i.evidence_sha256 as h,i.output->>'international_view' as intl,i.output->>'intake_status' as result,i.output->'intakes' as original,e.source_url as url from pipeline.reader_job_item_results i join pipeline.evidence_artifacts e on e.id=i.evidence_id and e.content_hash=i.evidence_sha256 where i.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' and i.route='fields_v1'), c as (select t.*, p.reader_version,p.reader_build,p.output->>'text_truncated' cut,p.output->>'text' as txt from t left join lateral (select r.reader_version,r.reader_build,r.output from pipeline.reader_job_results r where r.evidence_id=t.ev and r.evidence_sha256=t.h and r.route='page_text_v1' and r.status='ok' order by r.recorded_at desc,r.reader_version limit 1) p on true), m as (
 select jsonb_build_object('patterns', jsonb_build_object('intakes',mapping#>'{patterns,intakes}'),
   'year_context',mapping->'year_context','calendar',mapping->'calendar','page_view',jsonb_build_object('marker',mapping#>>'{page_view,marker}'),
   'intake_locations',mapping->'intake_locations') as config,encode(sha256(convert_to(mapping::text,'UTF8')),'hex') sha
 from pipeline.uni_adapter_mapping_versions where provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' and version=52
), a as (select e.id, e.content_hash, t.job_id, t.reader_build, t.output->>'text' as txt
from pipeline.evidence_artifacts e cross join lateral (select r.output,r.job_id,r.reader_build from pipeline.reader_job_results r where r.evidence_id=e.id and r.evidence_sha256=e.content_hash and r.route='page_text_v1' and r.status='ok' order by r.recorded_at desc limit 1) t
where e.id in ('319e662b-1585-4553-b9d4-3462c5291df5','0f84dfc0-ce28-4350-93bb-31018c79fe3a') order by e.id)
select jsonb_build_object('melbourne',jsonb_build_object('base_hash',(select sha from m),'m',(select config from m),
 'pages',(select jsonb_agg(to_jsonb(s) order by ev)
 from (select ev,h,intl,result as outcome,original,url,cut,txt from c) s)),
 'sydney',(select jsonb_agg(to_jsonb(a) order by id) from a)) as fixture;
