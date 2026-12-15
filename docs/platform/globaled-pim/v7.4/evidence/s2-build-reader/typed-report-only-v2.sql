-- CF-247 s1966, report only, v2 (S2-Build-Reader, 16 Dec 2026; replaces typed-report-only.sql after S3-Build-DataOps #3106). READ ONLY: it writes nothing and needs no new object.
-- Run after a job that carried typed settings. Put the job ids in "job". Part 1 counts from what was ASKED FOR (reader_job_manifests.requested_fields), so a page that never came back is counted.
-- Parts 2 to 7 say what the READER proved. They are not admissions: security.typed_job_outcomes_v1 with the live values decides those.
-- It returns counts and single words only, never a page's sentences; a word is shown only when it stands on two pages or more.
with job(id) as (values ('00000000-0000-0000-0000-000000000000'::uuid)),
want as (
  select distinct m.job_id, i.x->>'evidence_id' e, i.x->>'course_id' c, i.x->>'target_year' y, f.f from job j join pipeline.reader_job_manifests m on m.job_id = j.id
    cross join lateral jsonb_array_elements(case when jsonb_typeof(m.requested_fields) = 'array' then m.requested_fields else '[]'::jsonb end) i(x)
    cross join lateral jsonb_array_elements_text(case when jsonb_typeof(i.x->'fields') = 'array' then i.x->'fields' else '[]'::jsonb end) f(f)
), res as (
  select r.job_id, r.evidence_id::text e, count(*) n, (array_agg(r.status))[1] st, (array_agg(r.output))[1] o from job j join pipeline.reader_job_item_results r on r.job_id = j.id and r.route = 'fields_v1' group by 1, 2
), state as (
  select w.*, r.o, case when r.n is null then 'no callback' when r.n > 1 then 'several results' when r.st is distinct from 'ok' then 'failed callback' when r.o->'ok' is distinct from 'true'::jsonb then 'failed reading'
                        when jsonb_typeof(r.o->'typed_candidates') is distinct from 'array' then 'no typed list' else 'read' end s from want w left join res r on r.job_id = w.job_id and r.e = w.e
), page as (select distinct job_id, e, o from state where s = 'read'), asked as (select distinct job_id, e, f from want),
rec as (
  select p.e, c.x->>'field' field, c.x->>'disposition' d, c.x->'proof' p, c.x->'holds' h, array(select distinct lower(w) from jsonb_array_elements_text(case when jsonb_typeof(c.x#>'{proof,words}') = 'array' then c.x#>'{proof,words}' else '[]'::jsonb end) w order by 1) words
    from page p cross join lateral jsonb_array_elements(p.o->'typed_candidates') c(x) join asked a on a.job_id = p.job_id and a.e = p.e and a.f = c.x->>'field' where jsonb_typeof(c.x) = 'object'
), near as (  -- a value held back by what is left over alone: its audience and meaning are already named in the right place
  select * from rec where d = 'candidate' and p->'direct' = 'false'::jsonb and cardinality(words) > 0 and p->>'audience' in ('own', 'heading', 'view') and p->>'role' in ('line', 'column', 'official_calendar')
)
select '1 asked for: ' || f part, s item, count(*) count, count(distinct e) pages from state group by 1, 2
union all select '2 read, reader status: ' || f, coalesce(case f when 'fees' then o->>'fee_status' when 'intakes' then o->>'intake_status' end, 'no status'), count(*), count(distinct e) from state where s = 'read' group by 1, 2
union all select '3 values, reader proof: ' || field, case when p->'direct' = 'true'::jsonb then 'direct proof' when d = 'candidate' then 'report only' else 'held' end, count(*), count(distinct e) from rec group by 1, 2
union all select '4 held, why: ' || field, w, count(*), count(distinct e) from rec cross join lateral jsonb_array_elements_text(case when jsonb_typeof(h) = 'array' then h else '[]'::jsonb end) w where d = 'hold' group by 1, 2
union all select '5 report only, proof: ' || field, coalesce(p->>'audience', '-') || ' / ' || coalesce(p->>'role', '-'), count(*), count(distinct e) from rec where d = 'candidate' and p->'direct' = 'false'::jsonb group by 1, 2
-- (basis), (year), (hidden), (control), (layout) are missing proof, not words: no list entry mends them
union all select '6 proof missing: ' || field, w, count(*), count(distinct e) from near cross join lateral unnest(words) w where w like '(%' group by 1, 2
-- the words to look at first. A word is added to a list only after its owner has seen that it cannot change who or what the value is for
union all select '7 word: ' || field, w, count(*), count(distinct e) from near cross join lateral unnest(words) w where w not like '(%' group by 1, 2 having count(distinct e) >= 2
order by 1, 3 desc, 2;
