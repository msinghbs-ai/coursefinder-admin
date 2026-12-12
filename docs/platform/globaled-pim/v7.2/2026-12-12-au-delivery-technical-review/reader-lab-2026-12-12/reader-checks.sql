-- RM0 | Read-only evidence, 12 December 2026, times in AEDT unless otherwise shown.
-- Run SELECTs separately under the approved diagnostic role. Check live helper volatility and definitions first.
-- Stop if signatures, permissions or source versions differ. Dynamic results change with new jobs and rules.
-- No statement here activates settings, reoffers a candidate or admits data.

-- 1. Reader and proof helper definitions. Use the hash inventory in proof-stall.sql too.
select p.proname,p.provolatile from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname='security' and p.proname in ('d74_domestic_course_url_v2','d74_course_pages_v1','d74_rule_b_v1','gdam_printed_v1','field_closure_held_v1','d74_intake_on_filled_v1','reader_rule_v1','d74_write_stop_v1','aer_heading_section_mapping_v1','aer_heading_section_problem_v1','d74_proof_source_v1');

-- 2. Construct both appends in memory. Require the frozen base hash, latest=52 and an empty error list.
with x as (select v.version, v.mapping, encode(sha256(convert_to(v.mapping::text,'UTF8')),'hex') as base_hash,
  (select max(v2.version) from pipeline.uni_adapter_mapping_versions v2 where v2.provider_id=v.provider_id) latest
  from pipeline.uni_adapter_mapping_versions v where v.provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' and version=52),
 y as (select x.*,jsonb_set(jsonb_set(mapping,'{patterns,intakes}',(mapping#>'{patterns,intakes}')||$re$[{"kind":"dated","re":"(?:^|\\n)[ \\t]*(?<period>Start[- ]year)[ \\t]+intake[ \\t]+study[ \\t]+period[ \\t]+begins[ \\t]+(?<day>[0-9]{1,2})[ \\t]+(?<month>January|February|March|April|May|June|July|August|September|October|November|December)[ \\t]+(?<year>{year})(?=[ \\t]*(?:\\r?\\n|$))"},{"kind":"month","re":"(?:^|\\n)[ \\t]*(?=(?:{year}[ \\t]+)?(?:Start[ -]year(?:[ \\t]+{year})?[ \\t]*\\(March|Mid[ -]year(?:[ \\t]+{year})?[ \\t]*\\(July))(?:{year}[ \\t]+(?:Start|Mid)[ -]year|(?:Start|Mid)[ -]year[ \\t]+{year})[ \\t]*\\((?<month>March|July)[ \\t]+intake\\)(?=[ \\t]*[:\\-]?[ \\t]*(?:Late[ \\t]+)?applications[ \\t]+(?:due|close|being accepted)\\b)(?![^\\r\\n]*\\r?\\n[ \\t]*(?:Please[ \\t]+note|Except|Exclud|No[ \\t]+|Not[ \\t]+|Only[ \\t]+))"}]$re$::jsonb),
  '{year_context}',(mapping->'year_context')||$yc$[{"source":"text","re":"(?:^|\\n)[ \\t]*(?=(?:{year}[ \\t]+)?(?:Start[ -]year(?:[ \\t]+{year})?[ \\t]*\\(March|Mid[ -]year(?:[ \\t]+{year})?[ \\t]*\\(July))(?:{year}[ \\t]+(?:Start|Mid)[ -]year|(?:Start|Mid)[ -]year[ \\t]+{year})[ \\t]*\\((?:March|July)[ \\t]+intake\\)(?=[ \\t]*[:\\-]?[ \\t]*(?:Late[ \\t]+)?applications[ \\t]+(?:due|close|being accepted)\\b)(?![^\\r\\n]*\\r?\\n[ \\t]*(?:Please[ \\t]+note|Except|Exclud|No[ \\t]+|Not[ \\t]+|Only[ \\t]+))"}]$yc$::jsonb) proposed from x)
select version,latest,base_hash,security.uni_adapter_mapping_check_v1(proposed) as validation,
  security.uni_adapter_mapping_check_v1(mapping) as prior_validation from y;

-- 3. Original Melbourne job. Missing cache state means unknown.
select count(*) as matched_rows, count(distinct f.scrape_id) receipts, count(*)filter(where f.request ? 'actions') with_actions,count(*) filter(where f.request?'maxAge') age_supplied,count(*) filter(where f.request->'formats'='["rawHtml","markdown"]'::jsonb) both_formats,
 count(*)filter(where f.meta->>'cacheState'='hit') hits,count(*) filter(where f.meta->>'cacheState'='miss') misses,
 count(*)filter(where f.meta->>'cacheState' is null) unknown_cache, sum(f.credits_used) as credits
 from pipeline.reader_job_item_results r join pipeline.evidence_artifacts e on e.id=r.evidence_id and r.evidence_sha256=e.content_hash
 join pipeline.firecrawl_calls f on f.scrape_id=e.metadata#>>'{firecrawl,scrape_id}' and f.provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2'
 where r.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' and r.route='fields_v1' and f.at>='2026-12-12 00:00+11' and f.at<'2026-12-12 10:34+11' and f.use_case='ondemand_page_capture';

-- 4. Sydney sample only. Check the parsed heading configuration and current setting.
with x as (select security.aer_heading_section_mapping_v1($j$["start=Qualifications","stop=International qualifications","stop=Recognition of prior learning","stop=English Language Requirements","kind:prior_qualification=For admission to this course, you should have a bachelor's degree or higher","audience=international","max_lines=4"]$j$::jsonb) m)
select m,security.aer_heading_section_problem_v1(m) as problem,security.reader_rule_v1('68022bdf-43e8-44b3-ac14-e9eed9f71e83','aer','heading_sections',null) as current_rule from x;

-- 5. Binding and live entry coverage. The negative replay uses a separate stored artefact, not necessarily the current binding.
select c.id course_id,c.canonical_title, p.id provider_id, c.lifecycle_status,c.open_to_international, cp.status as binding, cp.evidence_id,
  exists(select from catalogue.course_links l where l.course_id=c.id and l.link_type='official_course' and l.status='active' and l.url=e.source_url) exact_link,
  exists(select from catalogue.course_entry_requirements r where r.course_id=c.id and r.status='active') has_active_entry,
  exists(select from pipeline.manual_locks m where m.entity='course' and m.entity_id=c.id and m.field in ('all','entry_requirements')) locked
from catalogue.courses c join catalogue.providers p on p.id=c.provider_id
left join pipeline.coverage_course_pages cp on cp.course_id=c.id
left join pipeline.evidence_artifacts e on e.id=cp.evidence_id
where c.id in ('1cffbfd1-1b33-452c-8cf8-13456cc3664f','f3d9ada3-05c1-413a-9c0b-449d23b537f2');

-- 6. 25 read-only leads. Recheck the sample at the time of qualification. Reject missing, changed, held or ineligible evidence. See report for remaining controls.
with leads as (
 select * from jsonb_to_recordset($candidate$[{"ev":"0e7c2fac-ac7f-4aaa-a958-873465af7ffe","sha":"0066b87a5d08292e25db9a780dc556604344d82904eafbe590b5679172dc986a","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"15b0a8d7-e60c-4d11-884b-bf6db91da53e","sha":"3c273e969994f1c51394204edd77e8d714d52272fadfc159fde339c04bd80b78","period":"semester 1","kind":"month","quote":" 2027 Start Year (March intake)","dt":"2027-03-01"},{"ev":"15b0a8d7-e60c-4d11-884b-bf6db91da53e","sha":"3c273e969994f1c51394204edd77e8d714d52272fadfc159fde339c04bd80b78","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"24a098cb-57ff-4ae3-afc1-c1fe97c0c757","sha":"1d95a6bf98f12bb8da7ddca33ef9ad6c7ce8bf0d0dd78bf33c4658dcb76aeca0","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"2e4c4968-3c17-42f0-91ba-17bd6faa572a","sha":"39d5770be1c383c07d22af50797d12b0cefd9985f0afc0a8e04d88d7f5486c88","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"30b01f96-8800-4264-b070-ddcdbf3e28fd","sha":"d75cc15293b669f3d338893c5cbda9c95c52a748d886fd6bef252755c455f258","period":"Start-year","kind":"dated","quote":" Start-year intake study period begins 22 February 2027","dt":"2027-02-22"},{"ev":"70127712-6718-48de-8541-f93d50ae0c20","sha":"0d304ea4dd5d44bc7efbb68d71130e9528598145ddbc7798103452a842098ece","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"731dae26-a353-4cde-90b1-3a4dc8d509cc","sha":"462b3bcba8101ef36934658be68f3104882ec711d616347bdb7c05b871e61e36","period":"semester 1","kind":"month","quote":" 2027 Start Year (March intake)","dt":"2027-03-01"},{"ev":"731dae26-a353-4cde-90b1-3a4dc8d509cc","sha":"462b3bcba8101ef36934658be68f3104882ec711d616347bdb7c05b871e61e36","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"749d1f09-8f1a-4cfb-8362-13a635003cfc","sha":"68f20b282c03559b54a0f8e8c3a14fcf63ff149dcf48048ccbf81e5398fa6d3a","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"8f99813f-ec66-4ddb-9f74-20bda72fb2d8","sha":"2775e2d0f314c03b8d63abd2652462232dece600605353e4e906326d4ec65baf","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"9378e5ea-ec7b-40b0-9e50-acaab6699054","sha":"ea334712ee63a0d43254e8c1dd51276762c1e0d1f2e56a52a40a9a639174e10e","period":"semester 1","kind":"month","quote":" 2027 Start Year (March intake)","dt":"2027-03-01"},{"ev":"9378e5ea-ec7b-40b0-9e50-acaab6699054","sha":"ea334712ee63a0d43254e8c1dd51276762c1e0d1f2e56a52a40a9a639174e10e","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"a893e097-39f8-49df-824a-48ce6ab7197d","sha":"2e1a6ba603549eed2e3d5802e2f9d0fe8ea4499eb28e88de5ac36701c148151d","period":"semester 1","kind":"month","quote":" 2027 Start Year (March intake)","dt":"2027-03-01"},{"ev":"a893e097-39f8-49df-824a-48ce6ab7197d","sha":"2e1a6ba603549eed2e3d5802e2f9d0fe8ea4499eb28e88de5ac36701c148151d","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"b25c6377-b1a2-4037-be6d-12e777b46cc1","sha":"9361db86d8d6ccaac8ed3292676340700d417d5ab403def76460f3ec9a589c71","period":"semester 1","kind":"month","quote":" 2027 Start Year (March intake)","dt":"2027-03-01"},{"ev":"b25c6377-b1a2-4037-be6d-12e777b46cc1","sha":"9361db86d8d6ccaac8ed3292676340700d417d5ab403def76460f3ec9a589c71","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"bc147149-3936-44eb-8aaa-b23654e14d06","sha":"7635bdf4e3b2afc1190bc8753e5df9d11a669bf806734570eac83028d3916240","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"bdaa8a9b-4dc2-4c03-9aa2-5b53394df9b8","sha":"0449032cabd3fd3a66a692680d287afdcd3742a1f8eda6f4ac3f7c0b2d13ef27","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"c0163d27-6a45-4e78-bc68-79f51292f9fc","sha":"46d760ab9ca7e2eca2c49ebae7f3dfb8e7795274a3c5b71e61c94571834060f7","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"cdef5af9-20a0-473a-9d7f-9ddfc46faa15","sha":"194c75cd413f112e0035dbe1083e5eac1158ee06ee61a3be69fab908c3357f75","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"d3952007-9bf0-4249-885a-2fa2065f8d31","sha":"dab0fbc8797283e71829fcf3db5dcf0b3dec63460c4df93af6a28cc630f83bb3","period":"semester 1","kind":"month","quote":" 2027 Start Year (March intake)","dt":"2027-03-01"},{"ev":"d3952007-9bf0-4249-885a-2fa2065f8d31","sha":"dab0fbc8797283e71829fcf3db5dcf0b3dec63460c4df93af6a28cc630f83bb3","period":"semester 2","kind":"month","quote":" 2027 Mid Year (July intake)","dt":"2027-07-26"},{"ev":"f1996277-230e-4dde-bb85-a57f102590a7","sha":"f7fa2ef02b73e9b5563fdf88dfedb327a6acc24b769674d6b7d30c5223a00cb2","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"},{"ev":"f689e77d-d36e-4307-bb38-f863dbdd5b5d","sha":"a4c9e868318daaa20175b7bfb0cdb6898825a1fc77baee459cfe9be5b2303f5b","period":"semester 2","kind":"month","quote":" Mid-Year 2027 (July intake)","dt":"2027-07-26"}]$candidate$::jsonb) as t(ev uuid,sha text,period text,kind text,quote text,dt date)
), pages as materialized (
 select * from security.d74_course_pages_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2','0cb3fd80-fe73-43aa-ac73-64ddc157c75b')
), cfg as (
 select security.reader_rule_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2', 'intakes','date_formats',null) formats,
 security.reader_rule_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2', 'intakes','on_filled',null)#>>'{}' mode
)
select l.ev,l.dt,l.kind,p.course_id,p.bound,p.output->>'international_view' as intl,
 p.storage_path is not null and l.sha=p.content_hash and l.sha=p.evidence_sha256 as retained,
 security.d74_domestic_course_url_v2('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2',p.source_url) as domestic,
 security.gdam_printed_v1(p.printed,l.quote) as printed,
 case when l.kind='month' then security.d74_rule_b_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2',2027,l.kind,l.period,l.quote,l.dt)->>'reason'
 else case when not exists(select 1 from jsonb_array_elements_text(cfg.formats) fmt where security.gdam_printed_v1(l.quote,to_char(l.dt,fmt))) then 'DATE_NOT_IN_QUOTE' end end as date_issue,
 security.d74_intake_on_filled_v1(cfg.mode,p.course_id,2027,l.period,null,l.dt,l.kind='dated') as filled,
 security.field_closure_held_v1(p.course_id,'intakes') as held,
 exists(select 1 from pipeline.manual_locks z where z.entity='course' and z.entity_id=p.course_id and z.field in ('intakes','all')) as locked,
 exists(select 1 from catalogue.courses c where c.id=p.course_id and c.provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2' and c.lifecycle_status='active' and c.open_to_international) as eligible,
 exists(select 1 from catalogue.course_intakes ci where ci.course_id=p.course_id and ci.status='active' and ci.intake_year=2027 and ci.start_date is not null) as already_dated,
 exists(select 1 from pipeline.gap_controller_state g where g.course_id=p.course_id and g.attribute='intakes' and g.reporting_year=2027 and g.action='closed' and g.reason like 'Not in the university%') as in_false_closure
from leads l cross join cfg left join pages p on p.evidence_id=l.ev order by l.ev,l.dt;

-- 7. Container intake rows for the baseline job.
select field, count(*) n,count(distinct evidence_id) docs, count(*) filter(where portable) portable from pipeline.d74_proved_rows where stored_by_job='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' group by 1;

-- 8. Database checkpoint coverage for the same job.
select field,kind,count(*) checkpoints,count(distinct evidence_id) docs, sum(jsonb_array_length(proof_rows)) rows, min(proved_at) first from pipeline.d74_proof_checkpoints where job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' group by 1,2 order by 1;

-- 9. Overlap by evidence, SHA and date. Also check period and quote.
with c as materialized (select evidence_id,evidence_sha256 as h, value->>'date' as dt,lower(btrim(value->>'period')) period,btrim(value->>'quote') as qt
 from pipeline.d74_proved_rows where stored_by_job='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' and field='intakes' and reporting_year=2027),
 d as materialized (select k.evidence_id,k.evidence_sha256 as h,t->>'start_date' dt,lower(btrim(t->>'intake_label')) period,btrim(t->>'quote') qt,t->>'reason' reason
 from pipeline.d74_proof_checkpoints k cross join lateral jsonb_array_elements(k.proof_rows) t where k.job_id='0cb3fd80-fe73-43aa-ac73-64ddc157c75b' and k.kind='intakes' and k.reporting_year=2027)
select d.reason,count(*) n, count(c.evidence_id) as from_container,count(d.evidence_id) as from_db,
 count(*) filter(where c.qt=d.qt) same_trimmed_quote,count(*) filter(where c.period=d.period) same_period
 from c full join d using(evidence_id,h,dt) group by 1;

-- 10. Current gate only. This cannot determine a prior fallback cause.
select security.d74_proof_source_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2','0cb3fd80-fe73-43aa-ac73-64ddc157c75b','intakes',2027) as current_gate, cardinality(security.d74_container_pages_v1('de6d32b0-f91b-4dd0-a3da-a542f1aba5f2','0cb3fd80-fe73-43aa-ac73-64ddc157c75b','intakes',2027)) as current_accepted_pages;

-- Run this one-off diagnostic separately. Do not schedule this aggregate on the live database.
-- 11. AU course gaps with stored evidence. One row per provider plus a total.
-- These are leads only. Prior reader status does not establish applicability or proof.
-- Count each course once, even when several bindings exist. Both requires one matching artefact.
with params as (select 2027::int as yr),
p as materialized (
  select p.id,coalesce(nullif(btrim(p.display_name),''),p.canonical_name) as name
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  join ref.provider_types pt on pt.id=p.provider_type_id
  where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active'
), c as materialized (
  select c.id,c.provider_id from catalogue.courses c join p on p.id=c.provider_id
  where c.lifecycle_status='active' and c.open_to_international
), fees as (
  select distinct f.course_id from catalogue.course_fees f join c on c.id=f.course_id cross join params
  where f.status='active' and f.fee_type='provider_current_tuition' and f.fee_year=yr and f.audience='international' and f.amount>0
), dates as (
  select distinct i.course_id from catalogue.course_intakes i join c on c.id=i.course_id cross join params
  where coalesce(i.status,'active')='active' and i.intake_year=yr and i.start_date>=make_date(yr,1,1) and i.start_date<make_date(yr+1,1,1)
), english as (
  select distinct e.course_id from catalogue.course_english_requirements e join c on c.id=e.course_id where e.status='active'
), gaps as materialized (
  select c.id,c.provider_id,f.course_id is null as fee,d.course_id is null as intake,e.course_id is null as english
  from c left join fees f on f.course_id=c.id left join dates d on d.course_id=c.id left join english e on e.course_id=c.id
), docs as materialized (
  select distinct g.id,a.id as eid,a.content_hash as sha
  from gaps g join pipeline.coverage_course_pages b on b.course_id=g.id and b.provider_id=g.provider_id and b.status='bound'
  join pipeline.evidence_artifacts a on a.id=b.evidence_id and a.storage_path is not null and nullif(a.content_hash,'') is not null
  where g.fee or g.intake or g.english
), reuse as materialized (
  select d.id, exists(select from pipeline.reader_job_results r where r.evidence_id=d.eid and r.route='page_text_v1'
    and r.evidence_sha256=d.sha and r.status='ok' and r.output->>'text_truncated'='false'
    and nullif(btrim(r.output->>'text'),'') is not null) as full_text,
    exists(select from pipeline.reader_job_results r where r.evidence_id=d.eid and r.route='fields_v1'
    and r.evidence_sha256=d.sha and r.status='ok') as field_result
  from docs d
), per_course as (
  select id,bool_or(full_text) as full_text,bool_or(field_result) as field_result,
    bool_or(full_text and field_result) as both from reuse group by id
)
select now() at time zone 'Australia/Melbourne' stamp,p.name,count(*) courses,
 count(*) filter(where g.fee or g.intake or g.english) any_gap,count(r.id) stored_courses,
 count(*) filter(where r.full_text) full_text_courses,count(*) filter(where r.field_result) prior_fields,
 count(*) filter(where r.both) both,
 count(*) filter(where g.fee) fee_gap,count(*) filter(where g.intake) intake_gap,count(*) filter(where g.english) english_gap,
 count(*) filter(where g.fee and r.full_text) fee_text,count(*) filter(where g.intake and r.full_text) intake_text,
 count(*) filter(where g.english and r.full_text) english_text
from gaps g join p on g.provider_id=p.id left join per_course r on r.id=g.id
group by grouping sets ((p.id,p.name),()) order by grouping(p.id) desc,"both" desc,p.name;

-- 12. AU field values and matching quotes. Independent diagnostic, 12 Dec 2026.
-- Use read-only access. For a small drill-down add a provider ID filter to p.
-- Check security.gdam_printed_v1(text,text) is immutable and uses the reviewed
-- case / whitespace / comma comparison. Do not schedule this cohort-wide query.
-- Same page and hash throughout. Select the latest bound artefact and latest full
-- text. Check all successful field versions for leads, including superseded ones.
-- f, i, e are fee, intake and IELTS. g = gap, t = full text, y = 2027 token,
-- l = latest value with quote, a = any version, q = literal quote match.
-- nf/ni/ne = normalised quote matches. Separate historical proof flag screens
-- do not require prepared text. They may differ from any current proof outcome.
-- norm_any / norm_all count unique courses. Never use these flags for admission.
-- To inspect a single provider, keep the CTEs and replace the last SELECT with
-- select course_code, eid, fee, intake, english, nf, ni, ne, feescreen, directdate,
--   engscreen from checks where nf or ni or ne order by course_code;
with params as (select 2027::int as yr),
p as materialized (
  select p.id,coalesce(nullif(btrim(p.display_name),''),p.canonical_name) as name
  from catalogue.providers p join ref.countries n on n.id=p.country_id
  join ref.provider_types pt on pt.id=p.provider_type_id
  where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active'
), c as materialized (
  select c.id,c.provider_id,c.course_code from catalogue.courses c join p on p.id=c.provider_id
  where c.lifecycle_status='active' and c.open_to_international
), fees as (
  select distinct f.course_id from catalogue.course_fees f join c on c.id=f.course_id cross join params
  where f.status='active' and f.fee_type='provider_current_tuition' and f.fee_year=yr and f.audience='international' and f.amount>0
), dates as (
  select distinct i.course_id from catalogue.course_intakes i join c on c.id=i.course_id cross join params
  where coalesce(i.status,'active')='active' and i.intake_year=yr and i.start_date>=make_date(yr,1,1) and i.start_date<make_date(yr+1,1,1)
), english as (
  select distinct e.course_id from catalogue.course_english_requirements e join c on c.id=e.course_id where e.status='active'
), gaps as materialized (
  select c.id,c.provider_id,c.course_code,f.course_id is null as fee,d.course_id is null as intake,e.course_id is null as english
  from c left join fees f on f.course_id=c.id left join dates d on d.course_id=c.id left join english e on e.course_id=c.id
),
checks as materialized (
 select g.*,k.eid, h.*,t.body is not null fulltext, strpos(t.body,'2027')>0 y,
   strpos(lower(t.body),'ielts')>0 mentions_ielts, (lower(k.source_url) like '%/2026/%') url26
 from gaps g
 left join lateral (
   select a.id eid,a.content_hash sha,a.source_url
   from pipeline.coverage_course_pages b join pipeline.evidence_artifacts a on a.id=b.evidence_id
   where b.course_id=g.id and b.provider_id=g.provider_id and b.status='bound'
     and a.storage_path is not null and nullif(a.content_hash,'') is not null
   order by b.bound_at desc nulls last,a.id limit 1
 ) k on true
 left join lateral (
  select r.output->>'text' as body from pipeline.reader_job_results r
  where r.evidence_id=k.eid and r.evidence_sha256=k.sha and r.route='page_text_v1' and r.status='ok'
    and r.output->>'text_truncated'='false' and nullif(btrim(r.output->>'text'),'') is not null
  order by recorded_at desc, reader_version desc limit 1
 ) t on true
 left join lateral (
  with reads as materialized (
    select r.output o,row_number() over(order by r.recorded_at desc,r.reader_version desc) rn
    from pipeline.reader_job_results r where r.evidence_id=k.eid and r.evidence_sha256=k.sha
    and r.route='fields_v1' and r.status='ok'
  ),
  facts as materialized (
   select rn,case when o#>>'{fee,year}'='2027' and o#>>'{fee,amount}' ~ '^[1-9][0-9]*([.][0-9]+)?$'
      then nullif(btrim(o#>>'{fee,quote}'),'') end fq,
 case when o#>>'{ielts,overall}' ~ '^[1-9]([.][0-9]+)?$'
      then nullif(btrim(o#>>'{ielts,quote}'),'') end eq,
 array(select nullif(btrim(j->>'quote'),'') from jsonb_array_elements(case when jsonb_typeof(o->'intakes')='array' then o->'intakes' end) j
       where j->>'date' ~ '^2027-[0-9]{2}-[0-9]{2}$' and nullif(btrim(j->>'quote'),'') is not null) iq
  ,o#>'{d74_proof,rows}' proofs, o#>>'{d74_proof,year}' proofyear, o#>>'{fee,amount}' amount, o#>>'{ielts,overall}' overall
 from reads
)
  select count(f.rn) versions,
  bool_or(f.fq is not null) f, bool_or(cardinality(f.iq)>0) i, bool_or(f.eq is not null) e,
  bool_or(f.rn=1 and f.fq is not null) lf, bool_or(f.rn=1 and cardinality(f.iq)>0) li, bool_or(f.rn=1 and f.eq is not null) le,
  bool_or(strpos(t.body,f.fq)>0) qf,
  bool_or(exists(select from unnest(f.iq) q where strpos(t.body,q)>0)) qi,
  bool_or(strpos(t.body,f.eq)>0) qe,
  bool_or(case when g.fee and f.fq is not null and t.body is not null then
     strpos(t.body,f.fq)>0 or security.gdam_printed_v1(t.body,f.fq) else false end) nf,
  bool_or(case when g.intake and cardinality(f.iq)>0 and t.body is not null then
     exists(select from unnest(f.iq) q where strpos(t.body,q)>0 or security.gdam_printed_v1(t.body,q)) else false end) ni,
  bool_or(case when g.english and f.eq is not null and t.body is not null then
     strpos(t.body,f.eq)>0 or security.gdam_printed_v1(t.body,f.eq) else false end) ne,
  bool_or(case when g.fee and f.fq is not null and f.proofyear='2027' then exists(select from jsonb_array_elements(f.proofs) b
    where b->>'field'='fees' and b->>'amount'=f.amount
      and b->'checks' @> '{"aud_value":true,"target_year":true,"international_view":true,"domestic_view":false,"basis_proved":true,"quote_on_page":true,"period_allowed":true,"year_disclaimer":false}'::jsonb) else false end) feescreen,
  bool_or(case when g.intake and cardinality(f.iq)>0 and f.proofyear='2027' then exists(select from jsonb_array_elements(f.proofs) b
    cross join lateral jsonb_array_elements(b->'rows') j
    where b->>'field'='intakes' and j#>>'{fact,date}' like '2027-%' and btrim(j#>>'{fact,quote}')=any(f.iq)
      and j->'checks' @> '{"read_date":true,"target_year":true,"date_in_quote":true,"quote_on_page":true}'::jsonb) else false end) directdate,
  bool_or(case when g.english and f.eq is not null then exists(select from jsonb_array_elements(f.proofs) b
    where b->>'field'='english' and b->>'overall'=f.overall and b->'checks' @> '{"overall_proved":true,"quote_on_page":true,"block_incomplete":false,"excluded":false,"international_view":true,"domestic_view":false}'::jsonb) else false end) engscreen
 from facts f
 ) h on true
 where g.fee or g.intake or g.english
)
select now() at time zone 'Australia/Melbourne' stamp,p.name,count(*) ngap,
 count(*)filter(where nf) nf,count(*)filter(where ni) ni,count(*)filter(where ne) ne,
 count(*)filter(where nf or ni or ne) norm_any,
 count(*)filter(where (not fee or nf) and (not intake or ni) and (not english or ne)) norm_all,
 count(*)filter(where feescreen) feescreen,count(*)filter(where directdate) directdate,count(*)filter(where engscreen) engscreen,count(*)filter(where fee and fulltext and url26) u26,count(r.eid) bound,count(*)filter(where fulltext) fulltext,
 count(*)filter(where versions>0 and fulltext) pool,
 count(*)filter(where fee) fg,count(*)filter(where fee and fulltext) ft,count(*)filter(where fee and fulltext and y) fy,
 count(*)filter(where fee and lf) fl,count(*)filter(where fee and f) fa,count(*)filter(where fee and qf) fq,
 count(*)filter(where intake) ig,count(*)filter(where intake and fulltext) it,count(*)filter(where intake and fulltext and y) iy,
 count(*)filter(where intake and li) il,count(*)filter(where intake and i) ia,count(*)filter(where intake and qi) iq,
 count(*)filter(where english) eg,count(*)filter(where english and fulltext) et,count(*)filter(where english and fulltext and mentions_ielts) em,
 count(*)filter(where english and le) el,count(*)filter(where english and e) ea,count(*)filter(where english and qe) eq,
 count(*)filter(where (not fee or lf) and (not intake or li) and (not english or le)) latest_all,
 count(*)filter(where (not fee or f) and (not intake or i) and (not english or e)) anyver_all,
 count(*)filter(where (not fee or qf) and (not intake or qi) and (not english or qe)) matched_all,
 count(*)filter(where (fee and qf) or (intake and qi) or (english and qe)) matched_any,
 count(*)filter(where (fee and f) or (intake and i) or (english and e)) anyver_some,
 count(*)filter(where (fee and lf) or (intake and li) or (english and le)) latest_some,
 count(*)filter(where fulltext and versions>0 and ((fee and f) or (intake and i) or (english and e))) pool_some,
 count(*)filter(where fulltext and versions>0 and (not fee or f) and (not intake or i) and (not english or e)) pool_all
from checks r join p on p.id=r.provider_id
group by grouping sets ((p.id,p.name),()) order by grouping(p.id) desc,matched_any desc,p.name;

-- 13. Frozen UNSW 7 Dec schedule, 2027 section only. A dollar token is not
-- a mapped tuition fee. Check the section boundaries and programme identity.
with doc as materialized (select output->>'text' t from pipeline.reader_job_results r join pipeline.evidence_artifacts a on r.evidence_id=a.id and r.evidence_sha256=a.content_hash where a.id='df13414d-e2da-4c8f-95ad-fa29464af9de' and r.route='page_text_v1' and r.status='ok' and r.output->>'text_truncated'='false' order by recorded_at desc limit 1), section as (select split_part(split_part(t,'2027 International Tuition Fees',2),'Looking for 2026 fees?',1) b from doc),
codes as (select c.course_code from catalogue.courses c where c.provider_id='22657140-1cb0-4fa7-91df-90518ea8b35b' and c.lifecycle_status='active' and c.open_to_international)
select length(b) as len, (select count(*) from regexp_matches(b,'\$[0-9,]+','g')) as dollars,
 (select count(*) from codes where nullif(btrim(course_code),'') is not null and strpos(b,course_code)>0) as codes_found,
 (select count(*) from codes) as ncodes, strpos(b,'per unit of credit')>0 uoc, strpos(b,'48 UOC')>0 standard_load, strpos(b,'000964C')>0 test_code from section
