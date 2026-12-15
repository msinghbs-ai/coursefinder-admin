select fx.provider('SUP','hold') \g /dev/null
select fx.job('SUP','x1'), fx.course('SUP','X1') \g /dev/null
select fx.intake('SUP','x1','X1','x1',1,'2027-03-01','March') \g /dev/null
create function fx.boom() returns trigger language plpgsql as $$ begin raise exception 'fixture: lock wait' using errcode='55P03'; end $$; create trigger zz before insert on catalogue.course_intakes for each row execute function fx.boom();
delete from pipeline.admit_ready_items; select fx.item('SUP','x1','intakes',id) from pipeline.d74_proved_rows \g /dev/null
\echo == X. a lock wait that never clears
do $$ begin for i in 1..10 loop perform security.admit_ready_tick_v1(); update pipeline.admit_ready_items set next_at=next_at-interval '61 s'; update pipeline.d74_row_judgements set judged_at=judged_at-interval '61 s'; end loop; end $$;
select state,reason,offers,(select count(*) from pipeline.d74_row_dispositions)||' tries' from pipeline.admit_ready_items;
