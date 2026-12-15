db=$1; list=$2; out=$3; rm -rf $out; mkdir -p $out; : > $out/err.txt
export PGOPTIONS='-c session_replication_role=replica -c client_min_messages=error'
while read f; do b=$(basename $f)
 psql -X -q -1 -v ON_ERROR_ROLLBACK=on -d $db -f $f > $out/o.log 2>&1
 grep 'ERROR:' $out/o.log | sed "s#^.*/supabase/migrations/##; s#^#$b | #" | cut -c1-330 >> $out/err.txt
 psql -X -q -d $db -c "insert into supabase_migrations.schema_migrations(version,name) values('${b%%_*}','$b') on conflict do nothing"
done < $list
