select 'build '||security.d74_build_key_v1();
select 'proofs '||md5(string_agg(k, ',' order by k)) from (select security.d74_proof_key_v1(p.provider_id, f, 2027)::text k from (select distinct provider_id from pipeline.admit_ready_items) p cross join unnest(array['fees','intakes','english']) f) x;
