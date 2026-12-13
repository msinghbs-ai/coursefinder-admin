-- F3 fixed-cohort reproduction (local synthetic fixture only; no production data or access).
-- Models the s1947 list read: fast items (updated_at, many shared by one statement) union bulk receipts (received_at),
-- ordered by at desc, limit/offset, with until = now() and from = now() - 7 days recomputed on every page.
drop table if exists fast, bulk;
create table fast (id bigint primary key, at timestamptz not null, field text);
create table bulk (id bigint primary key, at timestamptz not null, field text);
-- cohort: 140 fast items written by three statements (shared timestamps: 60, 50, 30 rows), 20 single fast items, 40 bulk receipts
insert into fast select g, timestamptz '2026-12-14 08:12:00+11', 'intakes' from generate_series(1, 60) g;
insert into fast select g, timestamptz '2026-12-14 08:40:00+11', 'intakes' from generate_series(61, 110) g;
insert into fast select g, timestamptz '2026-12-14 09:05:00+11', 'fees' from generate_series(111, 140) g;
insert into fast select g, timestamptz '2026-12-14 07:00:00+11' + (g - 140) * interval '1 minute', 'english' from generate_series(141, 160) g;
insert into bulk select g, timestamptz '2026-12-13 20:00:00+11' + g * interval '2 minutes', 'fees' from generate_series(1, 40) g;
analyze fast; analyze bulk;

-- the live list query shape, as a function of the page's own clock
create or replace function list_page(p_now timestamptz, p_offset int, p_limit int, p_sort_mode text)
returns table(trace text, at timestamptz, total bigint) language plpgsql as $$
begin
  if p_sort_mode = 'hash' then set local enable_sort = on; perform set_config('work_mem', '64kB', true); end if;
  return query
    with allr as (
      select 'ar:' || f.id as trace, f.at from fast f where f.at between p_now - interval '7 days' and p_now
      union all
      select 'bk:' || b.id, b.at from bulk b where b.at between p_now - interval '7 days' and p_now)
    select r.trace, r.at, (select count(*) from allr) from (select * from allr order by at desc limit p_limit offset p_offset) r;
end $$;
