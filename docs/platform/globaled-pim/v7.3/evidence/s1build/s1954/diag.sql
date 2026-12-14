create or replace function security.admission_item_diagnose_v1(p_item bigint)
returns jsonb language plpgsql stable security definer set search_path = '' as $d$
-- s1954 Engine-AdmissionStageTrace: one queue key measured now against the writer, in the writer's own order. Read only; rank 6.
-- Codes are public course codes; no quote, page text or value is returned.
declare
  i record; v_code text; v_proofs jsonb; v_mine jsonb; v_prior jsonb; v_same jsonb; v_jud jsonb; v_verdict text; v_why text; v_owner text; v_next text;
  v_pages integer; v_cap integer := greatest(1, security.pipeline_num_v1('trace.admission_diagnose_rows', 50)::integer);
begin
  if auth.uid() is null or coalesce(security.current_role_rank(), 0) < 6 then
    raise exception using errcode = '42501', message = 'Access to admission diagnostics is not permitted';
  end if;
  select * into i from pipeline.admit_ready_items where id = p_item;
  if not found then return jsonb_build_object('kind', 'diagnose', 'trace', 'ar:' || p_item, 'found', false); end if;
  v_code := (select c.course_code from catalogue.courses c where c.id = i.course_id);
  -- the writer's pages for this job now, and its rows on this page (intakes: security.d74_intake_proofs_v1, the writer's own input)
  if i.field = 'intakes' then
    select count(*) into v_pages from security.d74_course_pages_v1(i.provider_id, i.job_id) p where p.evidence_id = i.evidence_id;
    select coalesce(jsonb_agg(jsonb_build_object('row', p.row_number, 'course', (select c.course_code from catalogue.courses c where c.id = p.course_id), 'reason', p.reason) order by p.row_number), '[]'::jsonb)
      into v_proofs from (select * from security.d74_intake_proofs_v1(i.provider_id, i.job_id, i.reporting_year) p where p.evidence_id = i.evidence_id order by p.row_number limit v_cap) p;
    v_mine := (select x from jsonb_array_elements(v_proofs) x where (x->>'row')::bigint = i.ordinal limit 1);
  end if;
  -- every earlier writer decision on this page for this university, field and year, newest first, and the row's last judgement (A11)
  select coalesce(jsonb_agg(jsonb_build_object('row', x.row_number, 'course', x.code, 'reason', x.reason, 'receipt', x.receipt_id is not null, 'same_job', x.job_id = i.job_id,
                                               'at', x.created_at) order by x.created_at desc), '[]'::jsonb)
    into v_prior from (select d.row_number, (select c.course_code from catalogue.courses c where c.id = d.course_id) code, d.reason, d.receipt_id, b.job_id, b.created_at
                         from pipeline.d74_row_dispositions d join pipeline.d74_field_batches b on b.id = d.batch_id
                        where d.evidence_id = i.evidence_id and b.provider_id = i.provider_id and b.field = i.field and b.reporting_year = i.reporting_year
                        order by b.created_at desc limit v_cap) x;
  v_same := (select x from jsonb_array_elements(v_prior) x where (i.ordinal is null or (x->>'row')::bigint = i.ordinal) and (x->>'same_job')::boolean limit 1);
  select to_jsonb(j) - 'provider_id' - 'judgement_key' into v_jud from pipeline.d74_row_judgements j
   where (j.provider_id, j.field, j.reporting_year, j.evidence_id) = (i.provider_id, i.field, i.reporting_year, i.evidence_id) and (i.ordinal is null or j.row_number = i.ordinal);
  -- the first failed transition, in the writer's order
  if coalesce(i.offers, 0) = 0 then
    v_verdict := 'writer_never_called'; v_why := 'the key was never offered to the writer'; v_owner := 'S1-Build'; v_next := 'see the cohort read: never-picked conditions';
  elsif i.field <> 'intakes' then
    v_verdict := 'not_measured'; v_why := 'this read measures the intake writer only'; v_owner := 'S1-Build'; v_next := 'extend to this field';
  elsif v_pages = 0 then
    v_verdict := 'page_not_in_writer_scope'; v_why := 'the writer''s pages for this job (security.d74_course_pages_v1) do not include this page now, so it is never written';
    v_owner := 'S1-Build'; v_next := 'compare the writer''s page scope with the queue''s; a configuration gap goes to its UniFinder owner';
  elsif jsonb_array_length(v_proofs) = 0 then
    v_verdict := 'page_has_no_writer_rows'; v_why := 'the page is in scope but the writer reads no intake rows on it for this year';
    v_owner := 'S1-Build'; v_next := 'compare the reader''s proved rows with the writer''s calendar rows for the year';
  elsif v_mine is null then
    v_verdict := 'row_number_not_in_writer_rows'; v_why := 'the writer numbers the rows of this page differently: no writer row has the queued ordinal';
    v_owner := 'S1-Build'; v_next := 'named engine scope: settle intake proofs on the writer''s row identity';
  elsif v_mine->>'course' is distinct from v_code then
    v_verdict := 'writer_row_for_other_course'; v_why := 'the writer resolves this row to ' || coalesce(v_mine->>'course', 'no course');
    v_owner := 'S1-Build'; v_next := 'identity: queue and writer disagree on the course';
  elsif v_same is not null then
    v_verdict := 'row_already_decided_earlier'; v_why := 'the writer skips a row it decided in an earlier batch of this job (' || coalesce(v_same->>'reason', '-') || ' for ' || coalesce(v_same->>'course', 'no course') || ')';
    v_owner := 'S1-Build'; v_next := 'settlement should read that earlier decision; if it is for another course, identity';
  else
    v_verdict := 'row_eligible_not_yet_decided'; v_why := 'the writer would read this row (' || coalesce(v_mine->>'reason', '-') || ') and has not decided it yet';
    v_owner := 'S1-Build'; v_next := 'the next offer decides it; if it keeps failing, the batch stops before the row';
  end if;
  return jsonb_build_object('kind', 'diagnose', 'trace', 'ar:' || i.id, 'found', true, 'as_of', now(),
    'key', jsonb_build_object('field', i.field, 'year', i.reporting_year, 'course', v_code, 'ordinal', i.ordinal, 'state', i.state, 'reason', i.reason,
                              'settled_by', i.settled_by, 'offers', i.offers, 'attempts', i.attempts, 'run', i.run_id, 'source', i.source),
    'writer_pages_with_this_page', v_pages, 'writer_rows_on_page', v_proofs, 'writer_row_for_ordinal', v_mine,
    'earlier_decisions_on_page', v_prior, 'row_judgement', v_jud,
    'first_failed', v_verdict, 'why', v_why, 'owner', v_owner, 'next', v_next);
end $d$;
