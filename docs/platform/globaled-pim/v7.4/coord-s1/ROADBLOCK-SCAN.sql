-- Roadblock scan, entry requirements: active Australian higher-education courses on sale for 2027 with no non-domestic entry requirement,
-- counted by the reason the writer's own read-only proof gives. Read only; about 10 seconds. Not in minutes 6 to 9 of each ten. COORD-S1, every hour.
set transaction read only; set local statement_timeout='110s';
with p as (select x.id, x.canonical_name nm from catalogue.providers x where provider_type_id in ('88b2be09-4491-4682-b663-a5961a0205f4','d8a6f343-86cb-4063-b2fa-c3df87ea75f4') and lifecycle_status='active' and country_id=(select id from ref.countries where iso_alpha2='AU')),
g as materialized (select c.id, p.id pid, left(p.nm,28) nm from p join catalogue.courses c on c.provider_id=p.id and c.lifecycle_status='active' and c.open_to_international is not false
 where exists(select 1 from catalogue.course_fees t where t.course_id=c.id and t.status='active' and t.fee_year=2027 and t.audience='international')
 and exists(select 1 from catalogue.course_intakes i where i.course_id=c.id and i.status='active' and i.start_date between '2027-01-01' and '2027-12-31')
 and not exists(select 1 from catalogue.course_entry_requirements e where e.course_id=c.id and e.status='active' and coalesce(e.audience,'')<>'domestic')),
r as materialized (select * from security.admit_now_entry_clause_proofs_v1((select array_agg(id) from g)))
select (select count(*) from g) gap,
 (select jsonb_object_agg(k,n) from (select coalesce(r.reason,'NO_ROW') k, count(*) n from g left join r on r.course_id=g.id group by 1) a) reasons,
 (select string_agg(nm||'|'||k||'|'||n,E'\n' order by nm,n desc) from (select g.nm, coalesce(r.reason,'NO_ROW') k, count(*) n from g left join r on r.course_id=g.id group by 1,2) b) by_university;
