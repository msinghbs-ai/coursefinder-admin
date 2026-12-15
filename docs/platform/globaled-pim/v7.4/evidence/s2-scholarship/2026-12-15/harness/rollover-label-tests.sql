-- Package 1 additions: year rollover and preserved year labels. Run after link-year-tests.sql (uses its helpers and awards).
-- Expectations marked R1 are the proposed rule: compare the award's year with the course's NEXT intake on or after today.
\set QUIET on
\pset format unaligned
set client_min_messages = warning;
create or replace function h_clock(course text, i uuid, f text default 'now') returns text language plpgsql as $$ declare r jsonb; x jsonb; begin
  if f = 'now' then r := public.portal_course_scholarships_v1(h_id('c:'||course)); else r := public.h_at_new_year(h_id('c:'||course)); end if;
  select e into x from jsonb_array_elements(r->'items') e where (e->>'id')::uuid = i;
  return case when x is null then 'hidden' when (x->>'earlier_year')::boolean then 'listed, marked '||(x->>'year') else 'listed, not marked' end; end $$;
create table h_p(id text primary key, kind text, what text, expected text, actual text);
do $t$ declare i uuid; i2 uuid; t int := extract(year from now() at time zone 'Australia/Melbourne'); n int := t+1; begin
  i := h_award('Roll A', null, t); perform h_map(i,'Master of Nursing'); perform h_map(i,'Master of Business');
  insert into h_p values ('P1-01','year rollover','1 January N: award for T, course starts in N, no N edition: still listed and marked T','listed, marked '||t,h_clock('Master of Nursing',i,'ny'));
  insert into h_p values ('P1-02','preserved label','Today: award for T, course with a T intake and an N intake: label kept','listed, marked '||t,h_clock('Master of Business',i));
  i := h_award('Roll B', null, n); perform h_map(i,'Master of Nursing');
  insert into h_p values ('P1-03','preserved label','Today: award for N is not marked','listed, not marked',h_clock('Master of Nursing',i));
  insert into h_p values ('P1-04','year rollover','1 January N: award for N, course starts in N: still not marked','listed, not marked',h_clock('Master of Nursing',i,'ny'));
  i := h_award('Roll C', null, t); i2 := h_award('Roll C', null, n); perform h_map(i,'Master of Nursing'); perform h_map(i2,'Master of Nursing');
  insert into h_p values ('P1-05','year rollover','1 January N: T edition hidden when an N edition is published','hidden',h_clock('Master of Nursing',i,'ny'));
  i := h_award('Roll D', null, t-1); perform h_map(i,'Master of Nursing');
  insert into h_p values ('P1-06','year rollover','1 January N: award two years old stays hidden','hidden',h_clock('Master of Nursing',i,'ny'));
  i := h_award('Roll E', null); perform h_map(i,'Master of Nursing');
  insert into h_p values ('P1-07','preserved label','An award that states no year is never marked, today or on 1 January','listed, not marked / listed, not marked',h_clock('Master of Nursing',i)||' / '||h_clock('Master of Nursing',i,'ny'));
end $t$;
\pset format csv
select *, case when expected = actual then 'PASS' else 'FAIL' end as result from h_p order by id;
