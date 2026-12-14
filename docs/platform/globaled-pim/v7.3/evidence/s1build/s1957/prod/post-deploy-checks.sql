-- Post-deploy read-back for msinghbs-ai/Coursefinder-Pilot #2258 (s1956 + s1957). Read-only. Every line must say ok.
with expected(fn, md5) as (values
  ('security.admit_claims_health_v1()', 'a05abb4203283ee84f360afc87824b6a'),
  ('security.admit_course_lacks_v1(uuid,text,integer)', 'a67f2895d1438d9a8871cd4ed161662a'),
  ('security.admit_course_missing_v1(uuid,integer)', 'fc717ebdc1e41a60389df17336fcc573'),
  ('security.admit_cricos_courses_v1(uuid,text)', '9b1c653a8062049c5a682baf0cfc8ddf'),
  ('security.admit_fee_change_review_v1(bigint[])', '5dd63aa6baa1755dbd7214a922bb47f0'),
  ('security.admit_fee_restorable_v1(uuid,integer)', 'a99ee88111cda07c7cc050bb31635cbe'),
  ('security.admit_fees_english_tick_v2()', 'aeaca3554b40834214fa91de10c6f4f6'),
  ('security.admit_field_candidates_v1(integer,integer)', 'b287b535ce29bbcbf500b4ce890c6725'),
  ('security.admit_field_missing_v1(uuid,text,integer)', '7dbb4e3833b7ac9fa72d41fe2e5d6191'),
  ('security.admit_input_mark_v1()', '1dc4e432aaadcb584fd3e0add5ea46b4'),
  ('security.admit_intake_calendar_row_v1(uuid,integer,date,text)', 'a517ac0d18c23ab7c33a6a95f8a9b08a'),
  ('security.admit_intake_candidates_v1(integer,integer)', '72b5d0ddfe17297d45cfa86f446262bb'),
  ('security.admit_intake_held_v1(uuid,integer,uuid,text,date)', 'd8a018abeb457f52652675398b3ce0b1'),
  ('security.admit_intake_rewrite_due_v1(uuid,uuid,integer,uuid,bigint,uuid,uuid,text,date,text)', 'a587a9e1359c33ebccb9210c084137ad'),
  ('security.admit_intake_writer_rows_v1(uuid,uuid,integer)', '6e1f43319c0616aa74992b661a4ddb6b'),
  ('security.admit_intakes_tick_v2()', '846fb12ca4a759f5c9c9853697cb2cfe'),
  ('security.admit_job_courses_v1(uuid,uuid,text)', 'ef90ebbf9b616f1b8ecd080cc81655fb'),
  ('security.admit_job_expected_seconds_v1(uuid,text,integer)', 'cf76e8d09f5194fa7f45b1946d8e8234'),
  ('security.admit_job_fingerprint_v1(uuid,uuid,text,integer,text)', 'bd120cfbcccb5f9e918ca4cb12157fa5'),
  ('security.admit_job_record_v1(uuid,uuid,text,integer,jsonb,integer,text)', '614e8b9fc8ff66adc8a86a92d94dc200'),
  ('security.admit_job_resting_v1(uuid,uuid,text,integer,text)', '2405ae47babc12b0edb2dcdf6bbbe872'),
  ('security.admit_jobs_missing_v1(uuid,uuid[],text,integer,text)', '2d356b2caf2dc8631d0ee7a5f716d99a'),
  ('security.admit_key_missing_v1(uuid,text,integer,text,bigint)', '65f367000f41b0c548ab3c89ac6ab658'),
  ('security.admit_no_decision_settle_v1(bigint,uuid,uuid,text,integer,jsonb,timestamp with time zone)', 'b2b9caafefd108f25e511c2f3c155179'),
  ('security.admit_prior_decision_v1(uuid,uuid,text,integer,uuid,uuid,bigint)', '965af65c2b38668f81a950e2528a2a9c'),
  ('security.admit_ready_backfill_v1(integer)', 'a4f8feb400a1fe4341cc65d615303feb'),
  ('security.admit_ready_capture_candidates_tg_v1()', '5ca5296b7d05ff95650f53356f65a16b'),
  ('security.admit_ready_capture_rows_tg_v1()', '31df99bf59a94c7cc59ab07698f53105'),
  ('security.admit_ready_tick_v1()', '044e70a1295bdc8ecabdfb80b250b350'),
  ('security.admit_row_rewrite_due_v1(uuid,text,integer,uuid,bigint,uuid)', '8ab9b445d0d28f1d6d5cf67130c750ae'),
  ('security.admit_row_take_v1(uuid,uuid,text,integer,uuid,bigint,uuid,text)', '8471bccc92ddbc5439f84c1b684742a7'),
  ('security.admit_stage_trace_v1(bigint,text,uuid,uuid,text,integer,jsonb)', '06c773f5520952e259f6aaa86fe2ff9c'),
  ('security.admit_transient_reason_v1(uuid,uuid,text,integer,uuid,bigint)', 'b2d9ccf56079d7d46edf1296b8a90875'),
  ('security.admit_write_transient_v1(text)', 'f6d7ca45005ed1e808ba0c8acd88c8f8'),
  ('security.d74_build_computed_v1()', '9bc8fd2d0d5a16c7767c65b1a806deb0'),
  ('security.d74_build_declare_v1(text,boolean)', '828384d75d80cd38bcc95079b3a5b5e7'),
  ('security.d74_build_drift_v1()', '634069124a8ce8bbfd34d622f5e4a453'),
  ('security.d74_build_key_v1()', '8c5ed8149d3d51a1d79eb02e91ee7261'),
  ('security.d74_build_manifest_v1()', 'c23e36bbfead95e8e0731731e8075b2d'),
  ('security.d74_fee_batch_v1(uuid,uuid,integer,integer)', '3b1406091b1f70d55f89c531fb4cd6f9'),
  ('security.d74_intake_batch_v1(uuid,uuid,integer,integer)', 'f3f21fa4262f1667d0298e3d55dc63e4'),
  ('security.d74_write_refusal_reasons_v1()', '3a1696c93d769c6b102018f1ad92ab38'),
  ('security.layer4_tuition_apply_impl(uuid,uuid,jsonb,text)', 'c8cd7849b1cf79310a9bfd1f3ebfacbb'),
  ('security.native_fee_admit_v1(jsonb,jsonb,text)', '3ce3b2841dd26c6bd1f9612f28d7301e'))
select 'function', e.fn, case when to_regprocedure(e.fn) is null then 'MISSING'
  when (select md5(regexp_replace(prosrc, '^--[^\n]*(\n|$)', '', 'gn')) from pg_proc where oid = to_regprocedure(e.fn)) = e.md5 then 'ok' else 'DIFFERENT' end
  from expected e
union all select 'migration_head', max(version), case when max(version) = '20261217160000' then 'ok' else 'NOT_APPLIED' end from supabase_migrations.schema_migrations
union all select 'build_key', left(security.d74_build_key_v1(), 8), case when security.d74_build_key_v1() like '719137ef%' then 'ok' else 'MOVED' end
union all select 'build_drift', count(*)::text, case when count(*) = 0 then 'ok' else 'DRIFT' end from security.d74_build_drift_v1()
union all select 'settings', count(*)::text, case when count(*) = 7 then 'ok' else 'MISSING' end from pipeline.platform_toolset_settings
  where toolset_key = 'pipeline' and key in ('admit.fee_change_layer4_on', 'admit.transient_retry_max', 'admit.transient_retry_backoff_seconds', 'admit.restore_max_offers',
                                              'admit.restore_wake_per_run', 'admit.presence_wake_per_run', 'admit.row_recheck_per_run')
union all select 'reasons', count(*)::text, case when count(*) = 6 then 'ok' else 'MISSING' end from pipeline.admission_reason_catalogue
  where reason in ('ADMITTED_VALUE_MISSING', 'FEE_CHANGE_LAYER4_REVIEW', 'WRITE_TRANSIENT_RETRY', 'WRITE_TRANSIENT_AFTER_RETRIES', 'ADMITTED_VALUE_REMOVED', 'RECEIPT_MISSING')
order by 1, 2;
