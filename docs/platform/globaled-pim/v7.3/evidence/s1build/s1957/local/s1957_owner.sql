-- local only: production applies migrations as postgres, so new or replaced functions are owned by postgres
do $$ declare f record; begin
  for f in select p.oid::regprocedure sig from pg_proc p join pg_namespace n on n.oid=p.pronamespace
   where n.nspname='security' and (p.proname like 'admit\_%' or p.proname like 'd74\_build%' or p.proname in ('d74_fee_batch_v1','d74_intake_batch_v1','native_fee_admit_v1','d74_write_refusal_reasons_v1'))
  loop execute format('alter function %s owner to postgres', f.sig); end loop; end $$;
alter table pipeline.d74_build_identity owner to postgres;
