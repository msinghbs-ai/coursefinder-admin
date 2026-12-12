-- Confirm volatility and inspect the current definitions on drift before the second SELECT.
select n.nspname,p.proname,pg_get_function_identity_arguments(p.oid) args,p.provolatile,md5(p.prosrc) md5 from pg_proc p join pg_namespace n on n.oid=p.pronamespace where (n.nspname='public' and p.proname in ('website_v3_scholarship','website_v3_scholarship_item','website_v2_scholarship')) or (n.nspname='api' and p.proname='website_v2_scholarship_item');

-- QA only, named samples. No writes. Keep these checks in the review data, never a production migration.
-- A mismatch requires requalification. Do not map the result to an award automatically.
with expected(id,sha,wanted) as (values
  ('2370fe8d-b91b-54c9-a37e-79dcded0d254'::uuid, '631120d996256bdac9f0df76e273e22c15c5766ed1debe072d7c96f3e88df15d', 'CONFLICTING_LOWER_LIMIT'),
  ('35316335-f15a-54dc-a958-3ff7cfc543d6'::uuid, 'd638f1f2b7f7307af683e18b8ad349d8db9febe67daf24dff4f16f62e5590aa5', 'AUTOMATIC_FIXED_SAMPLE'),
  ('3cc22d39-c499-5dab-a7bc-38beab22ea86'::uuid, 'd43db2cd017e7fbef541734e31596bdc060deee2b4f779aa6bbb2cb005caeaa5', 'RANGE_WITH_CEILING'),
  ('c6b09727-da3a-5f2f-a5c6-cff47f0d82f0'::uuid, '3bba6f45b6391580672d42d47e69b8b65a29a9035d8b2a4819970c5ea29c8e6b', 'PRIMARY_AND_SUPPLEMENTARY'),
  ('f701361e-c87b-5c17-a5d4-907657df8a60'::uuid, 'c8da97912ea34706c8e213ad0c21e65fdef3415241f819db7a3bf8d72c74b0e7', 'DURATION_SPECIFIC_CEILINGS')
), samples as materialized (
select s.id,s.name,s.award_value_type,s.award_amount,s.award_percentage,s.award_value_text,s.application_required,s.application_open_date,s.application_close_date,s.publication_status,s.audience,s.source_url,
 p.evidence_id,e.content_hash,p.final_url,s.evidence_id=p.evidence_id as same_canonical,s.updated_at,s.stable_key,s.provider_id,s.award_value_is_maximum,s.award_currency_code,s.award_duration_basis,p.read_at,rs.state as round_state, r.reader_build,r.output->>'text_truncated' cut,r.output->>'text' txt
from scholarship.scholarships s join pipeline.scholarship_pages p on p.scholarship_id=s.id join pipeline.evidence_artifacts e on e.id=p.evidence_id
left join pipeline.scholarship_round_states rs on rs.scholarship_id=s.id
join lateral (select t.output,t.reader_build from pipeline.reader_job_results t where t.evidence_id=p.evidence_id and t.evidence_sha256=e.content_hash and t.route='page_text_v1' and t.status='ok' order by t.recorded_at desc limit 1) r on true where s.id in ('2370fe8d-b91b-54c9-a37e-79dcded0d254','35316335-f15a-54dc-a958-3ff7cfc543d6','3cc22d39-c499-5dab-a7bc-38beab22ea86','c6b09727-da3a-5f2f-a5c6-cff47f0d82f0','f701361e-c87b-5c17-a5d4-907657df8a60') order by s.id
), facts as materialized (
select e.id,e.wanted,s.name,s.content_hash=e.sha same_hash,s.same_canonical,s.cut, s.round_state, s.read_at, s.evidence_id,
  s.source_url=s.final_url and starts_with(s.txt,s.name) as identity_hint,
  regexp_match(s.txt, E'Benefit amount\\s+[$]([0-9,]+) - [$]([0-9,]+)') as headline,
  regexp_match(s.txt, 'payment of between [$]([0-9,]+) and [$]([0-9,]+)') as body_range,
  regexp_match(s.txt, 'payment of up to [$]([0-9,]+)') as ceiling,
  s.txt ilike '%primary scholarship%RTP rate%' and s.txt ilike '%supplementary scholarship%$10,000 per annum%' as conditional,
  s.txt ilike '%$1,000 to $5,000%up to $100,000%two years%' as bands,
  s.txt ilike '%no application is required%automatically%' and s.txt ilike '%three scholarships valued at $750%' as automatic,
  public.website_v3_scholarship(s.stable_key, '{"courses_page":1,"courses_page_size":1}'::jsonb)->'item' as item
from expected e left join samples s on s.id=e.id
), assessed as (
select *,case
 when (same_hash and identity_hint and cut='false') is not true then 'HOLD_EVIDENCE'
 when body_range is not null and headline[1]<>body_range[1] and headline[2]=body_range[2] then 'CONFLICTING_LOWER_LIMIT'
 when bands then 'DURATION_SPECIFIC_CEILINGS'
 when conditional then 'PRIMARY_AND_SUPPLEMENTARY'
 when ceiling is not null and headline[1]<>headline[2] and replace(headline[2],',','')=replace(ceiling[1],',','') then 'RANGE_WITH_CEILING'
 when automatic then 'AUTOMATIC_FIXED_SAMPLE'
 else 'UNRESOLVED' end as observed
from facts
)
select id,name,evidence_id,same_canonical,round_state,read_at,headline,body_range,ceiling,observed,observed=wanted as fixture_pass,
 item->>'amount_value' as v3_amount,item->>'amount_type' as v3_type,item->>'amount_is_maximum' as v3_max,
 (item->>'description') ~ '2,?200\M' as dixson_description_has_2200, item->'benefits' as v3_benefits,item->'award_tiers' as v3_tiers
from assessed order by id;
