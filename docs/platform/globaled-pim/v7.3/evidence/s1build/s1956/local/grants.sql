-- platform stand-ins: the schema privileges Supabase gives its roles
do $g$ declare s text; r text; begin
  foreach s in array array['auth','storage','vault','net','cron','extensions','realtime','graphql','graphql_public','pgsodium'] loop
    foreach r in array array['postgres','anon','authenticated','service_role','supabase_admin','authenticator'] loop
      execute format('grant usage on schema %I to %I', s, r);
      execute format('grant all on all tables in schema %I to postgres, service_role', s);
      execute format('grant execute on all functions in schema %I to %I', s, r);
    end loop;
  end loop;
end $g$;
