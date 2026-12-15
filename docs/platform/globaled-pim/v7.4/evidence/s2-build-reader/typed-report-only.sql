-- CF-247 s1966, report only (S2-Build-Reader, 16 Dec 2026). READ ONLY: it counts what the typed reader would prove, before anything may be admitted. It writes nothing and needs no new object.
-- Run after a job that carried typed settings. Put the job ids in "job". It returns counts and single words only, never a page's sentences; a word is shown only when it stands on two pages or more.
with job(id) as (values ('00000000-0000-0000-0000-000000000000'::uuid)),
rec as (
  select r.job_id, r.evidence_id, c.x->>'field' field, c.x->>'ordinal' n, c.x->>'disposition' d, c.x->'proof' p, c.x->'holds' h,
         array(select distinct lower(w) from jsonb_array_elements_text(case when jsonb_typeof(c.x#>'{proof,words}') = 'array' then c.x#>'{proof,words}' else '[]'::jsonb end) w order by 1) words
    from job j join pipeline.reader_job_item_results r on r.job_id = j.id and r.route = 'fields_v1' and r.status = 'ok'
    cross join lateral jsonb_array_elements(case when jsonb_typeof(r.output->'typed_candidates') = 'array' then r.output->'typed_candidates' else '[]'::jsonb end) c(x) where jsonb_typeof(c.x) = 'object'
), near as (  -- a value held back by left-over words alone: its audience and meaning are already named in the right place
  select * from rec where d = 'candidate' and p->'direct' = 'false'::jsonb and cardinality(words) > 0 and p->>'audience' in ('own', 'heading', 'view') and p->>'role' in ('line', 'column', 'official_calendar')
), pages as (
  select count(*) n, count(*) filter (where jsonb_typeof(r.output->'typed_candidates') is distinct from 'array') untyped from job j join pipeline.reader_job_item_results r on r.job_id = j.id and r.route = 'fields_v1'
)
select '1 pages' part, 'read' item, n count, null::bigint pages from pages
union all select '1 pages', 'read without a typed list', untyped, null from pages
union all select '2 values: ' || field, case when p->'direct' = 'true'::jsonb then 'direct proof' when d = 'candidate' then 'report only' else 'held' end, count(*), count(distinct evidence_id) from rec group by 1, 2
union all select '3 held, why: ' || field, w, count(*), count(distinct evidence_id) from rec cross join lateral jsonb_array_elements_text(case when jsonb_typeof(h) = 'array' then h else '[]'::jsonb end) w where d = 'hold' group by 1, 2
union all select '4 report only, proof: ' || field, coalesce(p->>'audience', '-') || ' / ' || coalesce(p->>'role', '-'), count(*), count(distinct evidence_id) from rec where d = 'candidate' and p->'direct' = 'false'::jsonb group by 1, 2
union all select '5 words alone in the way: ' || field, cardinality(words)::text || ' word(s)', count(*), count(distinct evidence_id) from near group by 1, 2
-- the words to look at first. A word is added to a list only after its owner has seen that it cannot change who or what the value is for
union all select '6 word: ' || field, w, count(*), count(distinct evidence_id) from near cross join lateral unnest(words) w group by 1, 2 having count(distinct evidence_id) >= 2
order by 1, 3 desc, 2;
