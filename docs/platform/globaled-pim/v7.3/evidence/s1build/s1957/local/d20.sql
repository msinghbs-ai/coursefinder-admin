-- D20 unauthorised submission (scenario 26): the public roles cannot start the queue, call a writer, declare a build, or write a value or a queue key.
\set ON_ERROR_STOP 0
create temp table att (who text, what text, ok boolean);
grant all on att to anon, authenticated, service_role;
do $$ declare r text; w text; st text; begin
  foreach r in array array['anon', 'authenticated', 'service_role'] loop
    foreach w in array array[
      'select security.admit_ready_tick_v1()',
      'select security.d74_fee_batch_v1(null::uuid, null::uuid, 2027, 1)',
      'select security.native_fee_admit_v1(''[]''::jsonb, null, ''x'')',
      'select security.d74_build_declare_v1(''unauthorised try'', true)',
      'select security.admit_fee_restorable_v1(null::uuid, 2027)',
      'insert into catalogue.course_fees (course_id, fee_year, audience, fee_type, amount, currency_code, status) select id, 2027, ''international'', ''provider_current_tuition'', 1, ''AUD'', ''active'' from catalogue.courses limit 1',
      'update pipeline.admit_ready_items set state = ''ready'' where id = 6888',
      'insert into pipeline.d74_build_identity (build_key, manifest, reason) values (''x'', ''{}'', ''unauthorised try'')'] loop
      begin
        execute format('set local role %I', r);
        execute w;
        st := 'ALLOWED';
        execute 'reset role';
      exception when others then st := sqlstate || ' ' || left(sqlerrm, 60); execute 'reset role';
      end;
      insert into att values (r, left(w, 60), st not like 'ALLOWED%');
      raise notice '% | % | %', r, left(w, 50), st;
    end loop;
  end loop; end $$;
select 'refused', count(*) filter (where ok), 'allowed', count(*) filter (where not ok) from att;
