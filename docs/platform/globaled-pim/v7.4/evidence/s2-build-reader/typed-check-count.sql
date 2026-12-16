-- CF-247 s1966, option A: the typed reader as a check (S2-Build-Reader, 16 Dec 2026). READ ONLY: it writes nothing and needs no new object.
-- Of the values the EXISTING proof accepted, how many would the typed reader hold, and why? Run after jobs that carried typed settings; put their ids in "job".
-- A row is matched to its typed record by job, page, field and row number, and only when both carry the same quote. Counts only; no page text.
with job(id) as (values ('00000000-0000-0000-0000-000000000000'::uuid)),
res as (
  select r.job_id, r.evidence_id, count(*) n, (array_agg(r.output))[1] o from job j join pipeline.reader_job_item_results r on r.job_id = j.id and r.route = 'fields_v1' and r.status = 'ok' group by 1, 2
), rows_ as (  -- the latest decision on each row; "accepted": the existing proof passed, whether the value was new or already held
  select distinct on (b.job_id, d.evidence_id, b.field, d.row_number) b.job_id, b.provider_id, b.field, d.evidence_id, d.course_id, d.row_number, d.quote, d.reason,
         d.proof_ok or d.reason in ('ADMITTED', 'ROW_VERIFIED', 'ROW_SUPERSEDES', 'FIELD_ALREADY_FILLED') accepted
    from job j join pipeline.d74_field_batches b on b.job_id = j.id and b.field in ('fees', 'intakes') join pipeline.d74_row_dispositions d on d.batch_id = b.id
   order by b.job_id, d.evidence_id, b.field, d.row_number, b.created_at desc
), seen as (
  select w.*, t.n tn, t.x, case
      when r.n is null then 'no reading' when r.n > 1 then 'several readings' when jsonb_typeof(r.o->'typed_candidates') is distinct from 'array' then 'no typed list'
      when t.n = 0 then 'no typed record for this row' when t.n > 1 then 'several typed records for this row' when t.x#>>'{evidence,quote}' is distinct from w.quote then 'the typed record has another quote'
      when t.x->>'disposition' = 'hold' then 'HELD' when t.x#>'{proof,direct}' = 'true'::jsonb then 'passes, direct proof' when t.x->>'disposition' = 'candidate' then 'passes, report only' else 'damaged typed record' end says
    from rows_ w left join res r on r.job_id = w.job_id and r.evidence_id = w.evidence_id
    left join lateral (select count(*) n, (array_agg(c.x))[1] x from jsonb_array_elements(case when jsonb_typeof(r.o->'typed_candidates') = 'array' then r.o->'typed_candidates' else '[]'::jsonb end) c(x)
                        where c.x->>'field' = w.field and (w.field = 'fees' or c.x->>'ordinal' = w.row_number::text)) t on true
), why as (select s.*, h.h from seen s cross join lateral jsonb_array_elements_text(case when jsonb_typeof(s.x->'holds') = 'array' then s.x->'holds' else '[]'::jsonb end) h(h) where s.says = 'HELD')
select '1 accepted by the existing proof: ' || field part, says item, count(*) count, count(distinct provider_id) universities, round(100.0 * count(*) / sum(count(*)) over (partition by field), 1) percent from seen where accepted group by field, says
union all select '2 accepted but HELD, why: ' || field, h, count(*), count(distinct provider_id), null from why where accepted group by field, h
union all select '3 refused by the existing proof: ' || field, says, count(*), count(distinct provider_id), round(100.0 * count(*) / sum(count(*)) over (partition by field), 1) from seen where not accepted group by field, says
order by 1, 3 desc, 2;

-- The sample for a person: accepted values the typed reader would hold, spread over reasons and universities. Ids and derived values only. "right_value" and "note" are for the reviewer.
-- The order is fixed by the row itself, so the same jobs always give the same sample. Change only "take".
with job(id) as (values ('00000000-0000-0000-0000-000000000000'::uuid)), take(n) as (values (60)),
held as (
  select distinct on (b.job_id, d.evidence_id, b.field, d.row_number) b.provider_id, b.field, d.course_id, d.evidence_id, d.row_number, d.reason existing_proof, c.x->'holds' holds,
         case b.field when 'fees' then concat_ws(' ', c.x#>>'{value,currency}', c.x#>>'{value,amount}', c.x#>>'{value,basis}') else concat_ws(' ', c.x#>>'{value,date}', c.x#>>'{value,date_role}') end value,
         c.x#>>'{observed_year,value}' as year, md5(d.evidence_id::text || b.field || d.row_number) k
    from job j join pipeline.d74_field_batches b on b.job_id = j.id and b.field in ('fees', 'intakes') join pipeline.d74_row_dispositions d on d.batch_id = b.id
    join pipeline.reader_job_item_results r on r.job_id = b.job_id and r.evidence_id = d.evidence_id and r.route = 'fields_v1' and r.status = 'ok'
    cross join lateral jsonb_array_elements(case when jsonb_typeof(r.output->'typed_candidates') = 'array' then r.output->'typed_candidates' else '[]'::jsonb end) c(x)
   where (d.proof_ok or d.reason in ('ADMITTED', 'ROW_VERIFIED', 'ROW_SUPERSEDES', 'FIELD_ALREADY_FILLED')) and c.x->>'field' = b.field and (b.field = 'fees' or c.x->>'ordinal' = d.row_number::text)
     and c.x->>'disposition' = 'hold' and c.x#>>'{evidence,quote}' is not distinct from d.quote and jsonb_typeof(c.x->'holds') = 'array' and c.x->'holds' <> '[]'::jsonb
   order by b.job_id, d.evidence_id, b.field, d.row_number, b.created_at desc
), turn as (select h.*, h.holds->>0 first_reason, row_number() over (partition by h.field, h.holds->>0 order by u.r, h.k) t from held h join (select k, row_number() over (partition by field, holds->>0, provider_id order by k) r from held) u on u.k = h.k)
select field, provider_id, course_id, evidence_id, row_number, value, year, existing_proof, array_to_string(array(select jsonb_array_elements_text(holds)), ', ') typed_holds, null::boolean right_value, null::text note
  from turn order by t, field, first_reason, k limit (select n from take);
