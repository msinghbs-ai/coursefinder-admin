-- CF-247 s1963: Engine-V74-WriterSupersession (PC-V74-FEEDBACK-SPRINT-01, admin #2737; Build-Write). Review-only until the Platform Admin releases it.
-- Why (reproduced on a disposable copy, admin evidence v7.4/evidence/build-write): the D74 fee and intake writers decide a replacement on the value
--   alone. They do not look at why an earlier row is not live, which page is newer, or what else the page prints.
--   W1 a start date that changes back finds its own retired row under the same key and rolls back for good (SUPERSEDE_ROLLED_BACK).
--   W2 a second date in one month retires a live date that the same page still prints.
--   W3 one course leased by another worker aborts the whole intake batch (the fee writer already fails that row alone).
--   W4 a withdrawn fee is written again when another fee is live. W5 an older stored page replaces the value of a newer one.
--   W6 the intake writer keeps no reason for a refusal. W7 a proof with no readable date is written as an undated intake.
--   W8 the two writers lock shared page rows in a different order and deadlock; the victim was held for good.
-- What: one check, security.d74_supersede_check_v1, read by both writers before a replacement:
--   provider_paused   nothing is replaced for a paused provider (pipeline.engine_provider_controls);
--   withdrawn_value   a value withdrawn for this course and year is not written again;
--   newer_page_kept   the live D74 value comes from a page captured later: it is kept, the row counts as already filled;
--   a retired date may be written again, under its own key plus the page, only when a page at least as new as the one that retired it prints it.
--   The intake writer also keeps a live date the same page still prints, fails a refused row alone, offers a leased course or a transient failure
--   again through the existing bounded retry (s1957), and records the reason. A failed replacement still keeps the live value (s1805).
-- No table, column, setting, job, catalogue value or consumer object changes. No row is changed and no key is requeued. The D74 build key stays.
-- Replaces: security.d74_intake_batch_v1 and security.d74_fee_batch_v1 (in place, guarded: only the s1959 bodies, whose module gate is kept)
-- Retires: nothing
set local lock_timeout = '5s';  -- fixed: lock wait for the function replace

do $guard$
declare v text;
begin
  select md5(regexp_replace(prosrc, '^--[^\n]*(\n|$)', '', 'gn')) into v from pg_proc where oid = 'security.d74_intake_batch_v1(uuid,uuid,integer,integer)'::regprocedure;
  if v is null or v <> 'b87860b62ee9ef6a427b6e5d9f74e90c' then raise exception 's1963: security.d74_intake_batch_v1 is not the reviewed s1959 body (%)', v; end if;
  select md5(regexp_replace(prosrc, '^--[^\n]*(\n|$)', '', 'gn')) into v from pg_proc where oid = 'security.d74_fee_batch_v1(uuid,uuid,integer,integer)'::regprocedure;
  if v is null or v <> '980cf9b7b702165af32e457f5ea5b027' then raise exception 's1963: security.d74_fee_batch_v1 is not the reviewed s1959 body (%)', v; end if;
  perform set_config('s1963.build_key', security.d74_build_key_v1(), true);
end $guard$;

create or replace function security.d74_supersede_check_v1(p_provider uuid, p_field text, p_course uuid, p_year integer, p_source uuid, p_evidence uuid,
                                                            p_retire uuid[], p_amount numeric, p_start date, p_campus uuid)
 returns jsonb language sql stable security definer set search_path = '' as $fn$
  -- hold: why the replacement must not be written (null: it may). key_suffix: added to the row key when the same date was retired by an earlier
  -- replacement, so the retired row and its receipt stay as they are.
  with page as (select e.captured_at from pipeline.evidence_artifacts e where e.id = p_evidence),
  retired as (
    select bool_and(a.captured_at <= page.captured_at) newer
      from catalogue.course_intakes i
      join pipeline.field_supersessions s on s.field = 'intakes' and s.course_id = i.course_id and i.id = any (s.superseded_row_ids)
      join pipeline.evidence_artifacts a on a.id = s.after_evidence_id cross join page
     where p_field = 'intakes' and i.course_id = p_course and i.source_id = p_source and i.status = 'inactive'
       and i.source_intake_key = 'd74:' || p_start || ':' || coalesce(p_campus::text, 'all'))
  select jsonb_build_object(
    'hold', case
      when not security.engine_pick_ok_v1(p_provider) then 'provider_paused'
      when p_field = 'fees' and exists (select from catalogue.course_fees f where f.course_id = p_course and f.fee_year = p_year and f.audience = 'international'
             and f.status = 'inactive' and f.amount = p_amount) then 'withdrawn_value'  -- course_fees has no withdrawn status: a withdrawal sets inactive
      when p_field = 'intakes' and exists (select from catalogue.course_intakes i where i.course_id = p_course and i.intake_year = p_year
             and i.status = 'withdrawn' and i.start_date = p_start and i.campus_id is not distinct from p_campus) then 'withdrawn_value'
      when exists (select from (select f.evidence_id from catalogue.course_fees f where p_field = 'fees' and f.id = any (p_retire) and f.source_id = p_source
                                union all
                                select i.evidence_id from catalogue.course_intakes i where p_field = 'intakes' and i.id = any (p_retire) and i.source_id = p_source) l
                     join pipeline.evidence_artifacts e on e.id = l.evidence_id cross join page
                    where e.captured_at > page.captured_at) then 'newer_page_kept' end,
    'key_suffix', case when (select newer from retired) then ':' || left(p_evidence::text, 8) else '' end)
$fn$;
comment on function security.d74_supersede_check_v1(uuid, text, uuid, integer, uuid, uuid, uuid[], numeric, date, uuid) is
  'CF-247 s1963: read by security.d74_fee_batch_v1 and security.d74_intake_batch_v1 before a live value is replaced: paused provider, withdrawn value, newer page kept, and the key of a date that returns after an earlier replacement.';
revoke all on function security.d74_supersede_check_v1(uuid, text, uuid, integer, uuid, uuid, uuid[], numeric, date, uuid) from public, anon, authenticated, service_role;

create or replace function pg_temp.s1963_edit(p_fn regprocedure, p_pairs text[])
returns void language plpgsql as $fn$
declare d text := pg_get_functiondef(p_fn); i integer;
begin
  for i in 1 .. array_length(p_pairs, 1) / 2 loop
    if (length(d) - length(replace(d, p_pairs[2*i-1], ''))) / length(p_pairs[2*i-1]) <> 1 then
      raise exception 's1963: anchor % of % not found exactly once', i, p_fn;
    end if;
    d := replace(d, p_pairs[2*i-1], p_pairs[2*i]);
  end loop;
  execute d;
end $fn$;

-- 1. the intake writer
select pg_temp.s1963_edit('security.d74_intake_batch_v1(uuid,uuid,integer,integer)'::regprocedure, array[
  $a$  sup_before jsonb; sup_ids uuid[]; sup_n integer;  -- s1805$a$,
  $b$  sup_before jsonb; sup_ids uuid[]; sup_n integer;  -- s1805
  printed jsonb; chk jsonb; row_key text; why text;  -- s1963$b$,

  -- a transient failure is picked again after its back-off (as the fee writer, s1957)
  $a$ or security.d74_row_retry_due_v1(p_provider,p_job,'intakes',p_year,v.evidence_id,v.row_number,v.course_id,v.quote) or$a$,
  $b$ or security.d74_row_retry_due_v1(p_provider,p_job,'intakes',p_year,v.evidence_id,v.row_number,v.course_id,v.quote) or security.admit_row_rewrite_due_v1(p_provider,'intakes',p_year,v.evidence_id,v.row_number,v.course_id) or$b$,

  -- every proven date of the pages that propose a replacement, whether or not its row is in this batch
  $a$    source:=security.coverage_sweep_source(p_provider);
  end if;$a$,
  $b$    source:=security.coverage_sweep_source(p_provider);
  end if;
  if exists(select from jsonb_array_elements(proof) x where x->>'reason'='ROW_SUPERSEDES') then  -- s1963
    select jsonb_agg(jsonb_build_object('e',v.evidence_id,'c',v.course_id,'k',v.campus_id,'d',v.start_date)) into printed
      from security.d74_intake_proofs_pick_v1(p_provider,p_job,p_year) v
     where v.start_date is not null and v.reason in ('ROW_VERIFIED','ROW_SUPERSEDES','FIELD_ALREADY_FILLED')
       and v.evidence_id in (select (x->>'evidence_id')::uuid from jsonb_array_elements(proof) x where x->>'reason'='ROW_SUPERSEDES');
  end if;$b$,

  $a$    disposition:=item.reason;
    event_id:=null;$a$,
  $b$    disposition:=item.reason;
    event_id:=null; why:=null;
    row_key:='d74:'||item.start_date||':'||coalesce(item.campus_id::text,'all');  -- s1963$b$,

  $a$      if disposition in ('ROW_VERIFIED','ROW_SUPERSEDES') and source is null then disposition:='NATIVE_SOURCE_MISSING'; end if;
    end if;$a$,
  $b$      if disposition in ('ROW_VERIFIED','ROW_SUPERSEDES') and source is null then disposition:='NATIVE_SOURCE_MISSING'; end if;
    end if;
    if disposition='ROW_VERIFIED' and item.start_date is null then disposition:='NATIVE_ROW_REFUSED'; why:='start_date_missing'; end if;  -- s1963: never an undated intake
    -- s1963: a course leased by another worker waits for its own retry; its siblings are written
    if disposition in ('ROW_VERIFIED','ROW_SUPERSEDES') and exists(select from jsonb_array_elements(fenced->'held') h where h->>'course_id'=item.course_id::text) then
      disposition:=security.admit_transient_reason_v1(p_provider,p_job,'intakes',p_year,item.evidence_id,item.row_number);
      why:='course_leased';
    end if;
    if disposition='ROW_SUPERSEDES' then
      -- s1963: the live rows to retire, without a date the same page still prints; then the shared check
      select coalesce(jsonb_agg(to_jsonb(i) order by i.id),'[]'::jsonb),array_agg(i.id order by i.id) into sup_before,sup_ids
        from catalogue.course_intakes i where i.course_id=item.course_id and i.status='active' and i.intake_year=p_year
          and i.campus_id is not distinct from item.campus_id and i.start_date is not null and i.start_date<>item.start_date
          and (lower(btrim(i.intake_label))=lower(btrim(item.intake_label)) or date_trunc('month',i.start_date)=date_trunc('month',item.start_date))
          and not exists(select from jsonb_to_recordset(printed) p(e uuid,c uuid,k uuid,d date)
            where p.e=item.evidence_id and p.c=item.course_id and p.k is not distinct from item.campus_id and p.d=i.start_date);
      chk:=security.d74_supersede_check_v1(p_provider,'intakes',item.course_id,p_year,source,item.evidence_id,sup_ids,null,item.start_date,item.campus_id);
      why:=chk->>'hold';
      row_key:=row_key||(chk->>'key_suffix');
      disposition:=case why when 'newer_page_kept' then 'FIELD_ALREADY_FILLED' when 'withdrawn_value' then 'NATIVE_FENCE_OR_DUPLICATE'
        when 'provider_paused' then 'SUPERSEDE_ROLLED_BACK'
        else case when sup_ids is null then 'ROW_VERIFIED' else disposition end end;  -- nothing to retire: an additional date of the same page
    end if;$b$,

  $a$        row_id:=null;
        select coalesce(jsonb_agg(to_jsonb(i) order by i.id),'[]'::jsonb),array_agg(i.id order by i.id) into sup_before,sup_ids
          from catalogue.course_intakes i where i.course_id=item.course_id and i.status='active' and i.intake_year=p_year
            and i.campus_id is not distinct from item.campus_id and i.start_date is not null and i.start_date<>item.start_date
            and (lower(btrim(i.intake_label))=lower(btrim(item.intake_label)) or date_trunc('month',i.start_date)=date_trunc('month',item.start_date));
        insert into catalogue.course_intakes(course_id,intake_year,intake_label,start_date,campus_id,status,
          source_id,evidence_id,confidence,source_intake_key)
        values(item.course_id,p_year,item.intake_label,item.start_date,item.campus_id,'active',source,item.evidence_id,
          security.pipeline_num_v1('structured_intake.confidence_verified',0.9),
          'd74:'||item.start_date||':'||coalesce(item.campus_id::text,'all'))$a$,
  $b$        row_id:=null;
        insert into catalogue.course_intakes(course_id,intake_year,intake_label,start_date,campus_id,status,
          source_id,evidence_id,confidence,source_intake_key)
        values(item.course_id,p_year,item.intake_label,item.start_date,item.campus_id,'active',source,item.evidence_id,
          security.pipeline_num_v1('structured_intake.confidence_verified',0.9),row_key)$b$,

  $a$        event_id:=null; row_id:=null;
        disposition:='SUPERSEDE_ROLLED_BACK';$a$,
  $b$        event_id:=null; row_id:=null; why:=sqlerrm;
        disposition:=case when security.admit_write_transient_v1(sqlstate)  -- s1963
          then security.admit_transient_reason_v1(p_provider,p_job,'intakes',p_year,item.evidence_id,item.row_number) else 'SUPERSEDE_ROLLED_BACK' end;$b$,

  $a$    if disposition='ROW_VERIFIED' then
      begin
        insert into catalogue.course_intakes(course_id,intake_year,intake_label,start_date,campus_id,status,
          source_id,evidence_id,confidence,source_intake_key)
        values(item.course_id,p_year,item.intake_label,item.start_date,item.campus_id,'active',source,item.evidence_id,
          security.pipeline_num_v1('structured_intake.confidence_verified',0.9),
          'd74:'||item.start_date||':'||coalesce(item.campus_id::text,'all'))$a$,
  $b$    if disposition='ROW_VERIFIED' then
      begin
        insert into catalogue.course_intakes(course_id,intake_year,intake_label,start_date,campus_id,status,
          source_id,evidence_id,confidence,source_intake_key)
        values(item.course_id,p_year,item.intake_label,item.start_date,item.campus_id,'active',source,item.evidence_id,
          security.pipeline_num_v1('structured_intake.confidence_verified',0.9),row_key)$b$,

  $a$      exception when integrity_constraint_violation or no_data_found then
        event_id:=null;
        disposition:='NATIVE_ROW_REFUSED';$a$,
  $b$      exception when others then  -- s1963: any refusal fails this row alone (a cancelled statement still ends the batch)
        event_id:=null; why:=sqlerrm;
        disposition:=case when security.admit_write_transient_v1(sqlstate)
          then security.admit_transient_reason_v1(p_provider,p_job,'intakes',p_year,item.evidence_id,item.row_number) else 'NATIVE_ROW_REFUSED' end;$b$,

  $a$quote,sha256,reason,receipt_id,proof_ok,proposed_value)$a$,
  $b$quote,sha256,reason,receipt_id,proof_ok,proposed_value,writer_reason)$b$,
  $a$security.d74_year_source_evidence_v1(p_provider,'intakes',p_year,item.evidence_id,item.quote)));  -- s1801 (R5)$a$,
  $b$security.d74_year_source_evidence_v1(p_provider,'intakes',p_year,item.evidence_id,item.quote)),left(why,500));  -- s1801 (R5); s1963; fixed: the stored reason's length$b$]);

-- 2. the fee writer
select pg_temp.s1963_edit('security.d74_fee_batch_v1(uuid,uuid,integer,integer)'::regprocedure, array[
  -- the same row order as the intake writer, so the two never wait for each other's page rows
  $a$      where p.reason='ROW_SUPERSEDES' and source is not null and c.course_code is not null
    loop$a$,
  $b$      where p.reason='ROW_SUPERSEDES' and source is not null and c.course_code is not null
      order by p.evidence_id  -- s1963
    loop$b$,
  $a$          where f.course_id=sup.course_id and f.status='active' and f.audience='international' and f.fee_year=p_year and f.fee_type='provider_current_tuition';
        sup_one:=security.native_fee_admit_v1($a$,
  $b$          where f.course_id=sup.course_id and f.status='active' and f.audience='international' and f.fee_year=p_year and f.fee_type='provider_current_tuition';
        sup_one:=security.d74_supersede_check_v1(p_provider,'fees',sup.course_id,p_year,source,sup.evidence_id,  -- s1963
          array(select (x->>'id')::uuid from jsonb_array_elements(sup_before) x),sup.amount,null,null);
        if sup_one->>'hold' is not null then
          sup_result:=sup_result||jsonb_build_object(sup.course_id::text,jsonb_build_object('outcome',
            case sup_one->>'hold' when 'newer_page_kept' then 'unchanged' else 'held' end,'reason',sup_one->>'hold'));
          continue;
        end if;
        sup_one:=security.native_fee_admit_v1($b$,
  $a$jsonb_build_object('outcome','held','reason','supersede_rolled_back','detail',left(sqlerrm,200)));$a$,
  $b$jsonb_build_object('outcome','held','reason','supersede_rolled_back','detail',left(sqlerrm,200),'sqlstate',sqlstate));  -- s1963$b$,
  $a$        when sup_one->>'outcome'='unchanged' then 'FIELD_ALREADY_FILLED'
        when sup_one->>'reason'='supersede_rolled_back' then 'SUPERSEDE_ROLLED_BACK'$a$,
  $b$        when sup_one->>'outcome'='unchanged' then 'FIELD_ALREADY_FILLED'
        when security.admit_write_transient_v1(sup_one->>'sqlstate')
          then security.admit_transient_reason_v1(p_provider,p_job,'fees',p_year,item.evidence_id,item.row_number)  -- s1963
        when sup_one->>'reason'='withdrawn_value' then 'NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING'  -- s1963: as a withdrawn fee with nothing live
        when sup_one->>'reason' in ('supersede_rolled_back','provider_paused') then 'SUPERSEDE_ROLLED_BACK'$b$,
  $a$nullif(concat_ws(':',sup_one->>'outcome',sup_one->>'reason'),'')$a$,
  $b$nullif(concat_ws(':',sup_one->>'outcome',sup_one->>'reason',sup_one->>'detail'),'')  -- s1963: why it was rolled back
       $b$]);

insert into pipeline.component_register (kind, name, layer, area, purpose, status, replaces, replaced_by, introduced_in, retire_after, usage, note, registered_at, updated_at)
values ('function', 'security.d74_supersede_check_v1', 'Platform', 'D74 checks', 'Whether a live fee or intake may be replaced: paused provider, withdrawn value, newer page kept, key of a returning date', 'active', '{}', null, 's1963', null, '{}'::jsonb,
        'CF-247 s1963 Engine-V74-WriterSupersession', now(), now())
on conflict (kind, name) do update set purpose = excluded.purpose, note = excluded.note, updated_at = now();

-- the three bodies of this release are declared; the build key and every other entry stay (s1957)
update pipeline.d74_build_identity d
   set manifest = d.manifest || (select jsonb_object_agg(k, v) from jsonb_each(security.d74_build_manifest_v1()) m(k, v)
                                  where k like 'd74\_intake\_batch\_v1(%' or k like 'd74\_fee\_batch\_v1(%' or k like 'd74\_supersede\_check\_v1(%')
 where d.active;

do $end$
begin
  if security.d74_build_key_v1() is distinct from current_setting('s1963.build_key') then raise exception 's1963: the D74 build key moved'; end if;
  if exists (select from security.d74_build_drift_v1() x where x.fn like 'd74\_intake\_batch\_v1(%' or x.fn like 'd74\_fee\_batch\_v1(%' or x.fn like 'd74\_supersede\_check\_v1(%') then
    raise exception 's1963: this release left its own bodies undeclared';
  end if;
end $end$;
