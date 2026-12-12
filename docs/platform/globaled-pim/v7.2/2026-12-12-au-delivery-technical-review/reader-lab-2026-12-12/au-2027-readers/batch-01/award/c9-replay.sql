-- Read only. Verify this pinned copy and base draft. No writer, job or model invocation.
with v as (
select m.provider_id,m.mapping as base,m.mapping || $delta${"scholarships":{"rules":[{"rule_id":"ECU-KICKSTART-C9-FIXED","applies_to":"fixed_amount","section_heading_regex":"^At a glance$","component_label_regex":"^Bursary value[ ]*:[ ]*AUD[ ]+[$][0-9,]+$","amount_regex":"^Bursary value[ ]*:[ ]*AUD[ ]+[$]([0-9]{1,3}(?:,[0-9]{3})*)$","currency":"AUD","duration_basis":"total","edition_regex":"(?:^|\\n)([0-9]{4}) ECU Kickstart Bursary[ \\r]*(?:\\n|$)"}]}}$delta$::jsonb as candidate
from pipeline.uni_adapter_mapping_versions m where m.provider_id='fac03540-a412-4c76-a5ab-cd338d7760db' and m.version=3 and md5(m.mapping::text)='7fe185df750015513514e4a6e92982fc' and not m.mapping ? 'scholarships'
), source as (
select v.*, j.output, $expected${"award_name":"2027 ECU Kickstart Bursary","stable_key":"scholarship:AU:first-party:fac03540a4124c76a5abcd338d7760db:be7ec5c02a5a469726a63e4052aa04bd","component":"fixed_amount","basis":"total","academic_year":2027,"amount":5000,"currency":"AUD","is_maximum":false}$expected$::jsonb as expected, a.id eid
from v join scholarship.scholarships s on s.provider_id=v.provider_id
join pipeline.evidence_artifacts a on a.entity_id=s.id and a.source_url=s.source_url
join lateral(select j.output from pipeline.reader_job_results j where j.evidence_id=a.id and j.evidence_sha256=a.content_hash and j.route='page_text_v1' and j.status='ok' and j.output->>'text_truncated'='false' and j.reader_build='45a0b7eabcb9' order by j.recorded_at desc limit 1) j on true
where s.id='e4766cf0-bc75-5d64-a94f-952edb8fba8e' and a.id='915bfe58-4020-4c31-bea6-f00d0b2e0690' and a.content_hash='963343a8697e5b642befde05f53db7921dd7cc733654a53a4b6ab88292d6ae47' and a.evidence_type='scholarship_page'
), probe as (
select *,jsonb_populate_record(null::pipeline.module_comparison_cases,jsonb_build_object('expected',expected,'provider_id',provider_id,'module','scholarships','evidence_id',eid)) fixture from source
), cases as (
select x.*, t,case when t='base' then base else candidate end cfg,case t
when 'untitled' then output - 'title' - 'headings'
when 'range' then jsonb_set(output,'{text}',to_jsonb(replace(output->>'text','Bursary value : AUD $5,000','Bursary value : AUD $5,000 to $7,000')))
when 'other_year' then jsonb_set(output,'{text}',to_jsonb(replace(output->>'text','2027 ECU Kickstart Bursary','2026 ECU Kickstart Bursary')))
when 'dual_year' then jsonb_set(output,'{text}',to_jsonb((output->>'text')||chr(10)||'2026 ECU Kickstart Bursary'))
when 'no_denomination' then jsonb_set(output,'{text}',to_jsonb(replace(output->>'text','Bursary value : AUD $5,000','Bursary value : $5,000')))
else output end as doc from probe x cross join unnest(array['base','candidate','untitled','range','other_year','dual_year','no_denomination']) t
), observed as (select *,security.engine_module_observation_v1(fixture,cfg,doc,'page_text_v1') obs from cases)
select t,(security.uni_adapter_mapping_check_v1(cfg)->>'ok')::boolean as mapping_ok,obs,security.engine_module_comparison_v1('component_compare',expected,obs) verdict from observed order by 1;
