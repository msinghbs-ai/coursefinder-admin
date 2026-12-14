P="psql -h /tmp -p 55432 -U pgf -d postgres -v ON_ERROR_STOP=1 -qAt"
reset() { $P -c "truncate catalogue.provider_entry_matrix, pipeline.admin_control_events;
insert into catalogue.provider_entry_matrix(id, provider_id, country_code, level_label, qualification_name, min_value, status, status_reason) values
 ('00000000-0000-0000-0000-000000000001','00000000-0000-0000-0000-0000000000c1','GB','UG','A levels',120,'active','approved'),   -- Curtin UK shape
 ('00000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-0000000000c2','NP','UG','NEB Grade 12',2.4,'active','approved'), -- CDU Nepal shape
 ('00000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-0000000000c2','SG','UG','A levels',70,'active','approved'),     -- CDU Singapore shape
 ('00000000-0000-0000-0000-000000000004','00000000-0000-0000-0000-0000000000c3','IN','UG','CBSE',60,'active','approved'),         -- Queensland-style deliberate control
 ('00000000-0000-0000-0000-000000000005','00000000-0000-0000-0000-0000000000c4','IN','UG','CBSE',65,'active','approved');         -- Federation-style replaced control
"; }
show() { $P -c "select left(id::text,1)||right(id::text,2), country_code, status, coalesce(provenance->>'kept_last_approved','') from catalogue.provider_entry_matrix order by id"; }
echo "== 1 machine re-read supersedes Curtin UK; its replacement is only proposed"
reset; $P -c "begin; update catalogue.provider_entry_matrix set status='superseded', status_reason='read again' where id='00000000-0000-0000-0000-000000000001'; insert into catalogue.provider_entry_matrix(provider_id,country_code,level_label,qualification_name,min_value,status) values ('00000000-0000-0000-0000-0000000000c1','GB','UG','A levels',112,'proposed'); commit;"; show | head -1; $P -c "select count(*) || ' proposed replacement waiting' from catalogue.provider_entry_matrix where status='proposed'"
echo "== 2 CDU Nepal and Singapore superseded, replacements excluded (all rows superseded)"
reset; $P -c "begin; update catalogue.provider_entry_matrix set status='superseded', status_reason='replacement excluded by rule' where provider_id='00000000-0000-0000-0000-0000000000c2'; commit;"; show | sed -n 2,3p
echo "== 3 Federation control: machine admits the replacement of the same row in the same transaction"
reset; $P -c "begin; update catalogue.provider_entry_matrix set status='superseded' where id='00000000-0000-0000-0000-000000000005'; insert into catalogue.provider_entry_matrix(provider_id,country_code,level_label,qualification_name,min_value,status) values ('00000000-0000-0000-0000-0000000000c4','IN','UG','CBSE',70,'active'); commit;"; $P -c "select country_code, min_value, status from catalogue.provider_entry_matrix where provider_id='00000000-0000-0000-0000-0000000000c4' order by min_value"
echo "== 4 Queensland control: a person withdraws the row (signed in)"
reset; $P -c "begin; set local fx.uid='00000000-0000-0000-0000-0000000000ff'; update catalogue.provider_entry_matrix set status='superseded', status_reason='withdrawn by a person' where id='00000000-0000-0000-0000-000000000004'; commit;"; show | sed -n 4p
echo "== 5 restart: a machine supersede that rolls back changes nothing; a repeat keeps one active row"
reset; $P -c "begin; update catalogue.provider_entry_matrix set status='superseded' where id='00000000-0000-0000-0000-000000000001'; rollback;"; show | head -1
$P -c "update catalogue.provider_entry_matrix set status='superseded' where id='00000000-0000-0000-0000-000000000001'"; $P -c "update catalogue.provider_entry_matrix set status='superseded' where id='00000000-0000-0000-0000-000000000001'"; $P -c "select count(*) || ' active GB rows for the university' from catalogue.provider_entry_matrix where provider_id='00000000-0000-0000-0000-0000000000c1' and status='active'"
echo "== 6 after a keep, a person approves the replacement: the kept row is superseded, exactly one active"
$P -c "begin; set local fx.uid='00000000-0000-0000-0000-0000000000ff'; update catalogue.provider_entry_matrix set status='superseded' where id='00000000-0000-0000-0000-000000000001'; insert into catalogue.provider_entry_matrix(provider_id,country_code,level_label,qualification_name,min_value,status) values ('00000000-0000-0000-0000-0000000000c1','GB','UG','A levels',112,'active'); commit;"; $P -c "select min_value, status from catalogue.provider_entry_matrix where provider_id='00000000-0000-0000-0000-0000000000c1' order by status, min_value"
echo "== events"; $P -c "select action, detail->>'country', detail->>'from_status' from pipeline.admin_control_events order by id"
