do $do$
declare
  res jsonb:='{}'::jsonb; src uuid; rid uuid; ins int:=0; held jsonb:='[]'; r record;
  targets jsonb:='[{"code":"015787C","job":"856bf31d-ce81-4d4d-9fc1-398f716e7d46"},{"code":"008727G","job":"b7dff5dc-da1c-41e1-83b5-2db7dd15939f"}]';
  cid015 uuid:='b682d7de-0f4a-4ccf-b41b-1555b3c3559c'; cid008 uuid:='6c3167f1-879a-499b-85b0-b1c3dbce5e6f';
begin
  execute $q1$
create function pg_temp.on_filled_add(p_mode text, p_course uuid, p_year integer, p_label text, p_campus uuid, p_start date, p_page_dated boolean)
returns text language sql stable set search_path to '' as $f$
  -- REHEARSAL ONLY (pg_temp, rolled back). Proposed narrow change: an evidenced term is added to a part-filled year;
  -- nothing live is replaced or retired; a clash holds the row.
  select case
    when not exists (select from catalogue.course_intakes i where i.course_id=p_course and i.status='active' and i.intake_year=p_year and i.start_date is not null) then null
    when p_start is null then 'FIELD_ALREADY_FILLED'
    when exists (select from catalogue.course_intakes i where i.course_id=p_course and i.status='active' and i.intake_year=p_year and i.start_date=p_start) then 'FIELD_ALREADY_FILLED'
    when exists (select from catalogue.course_intakes i where i.course_id=p_course and i.status<>'active' and i.start_date=p_start) then 'PRIOR_DATE_WITHDRAWN'
    when exists (select from catalogue.course_intakes i where i.course_id=p_course and i.status='active' and i.intake_year=p_year and i.start_date is not null
                   and i.campus_id is not distinct from p_campus
                   and (lower(btrim(i.intake_label))=lower(btrim(coalesce(p_label,''))) or date_trunc('month',i.start_date)=date_trunc('month',p_start))) then 'TERM_CONFLICT'
    else null
  end
$f$;$q1$;
  execute $q2$create function pg_temp.proofs_add(p_provider uuid, p_job uuid, p_year integer)
 returns table(evidence_id uuid, row_number bigint, course_id uuid, campus_id uuid, start_date date, intake_label text, quote text, sha256 text, reason text)
 language sql stable set search_path to '' as $p$
  -- s1801 (Platform Admin 8 Dec 2026 06:36): every vocabulary is a reader rule (R5 year sources, R6 domestic addresses, R7 date formats, R8 campus
  -- aliases, R10 on_filled); the proof checks themselves stay fixed
  with cfg as materialized (
    select security.reader_rule_v1(p_provider, 'intakes', 'date_formats', null) date_formats,
      security.reader_rule_v1(p_provider, 'intakes', 'year_sources', null) year_sources,
      coalesce(security.reader_rule_v1(p_provider, 'intakes', 'campus_aliases', null), '{}'::jsonb) campus_aliases,
      security.reader_rule_v1(p_provider, 'intakes', 'on_filled', null) #>> '{}' on_filled
  ), pages as (select * from security.d74_course_pages_v1(p_provider,p_job)), reads as (
    select p.*,r.fact,r.ordinal,
      case when pg_input_is_valid(r.fact->>'date','date') then (r.fact->>'date')::date end read_date
    from pages p cross join lateral jsonb_array_elements(  -- s1767 (D80): calendar-default rows when the page prints none
      security.d74_calendar_intakes_v1(security.d74_active_mapping_v1(p_provider,'intakes'),p_year,p.output)) with ordinality r(fact,ordinal)
  ), scoped as (
    select r.*,location.id campus_id
    from reads r cross join cfg left join lateral (
      select (array_agg(c.id))[1] id from catalogue.campuses c
      where c.provider_id=p_provider and c.status='active' and nullif(btrim(r.fact->>'campus'),'') is not null
        and (lower(btrim(c.name))=lower(btrim(r.fact->>'campus')) or
          c.id::text = cfg.campus_aliases->>lower(btrim(r.fact->>'campus')) or  -- s1801 (R8): the provider's printed campus names
          regexp_replace(c.name,'^[^-]+ - ','') is distinct from c.name and  -- fixed: a register name "University - Campus" keeps the campus words
          array(select t from regexp_split_to_table(lower(regexp_replace(c.name,'^[^-]+ - ','')),'[^[:alnum:]]+') t
            where t<>'' order by t)=array(select t from regexp_split_to_table(lower(r.fact->>'campus'),'[^[:alnum:]]+') t
            where t<>'' order by t))
      having count(*)=1
    ) location on true
  )
  select r.evidence_id,r.ordinal,r.course_id,r.campus_id,r.read_date,
    coalesce(nullif(btrim(r.fact->>'period'),''),to_char(r.read_date,'FMMonth')),r.fact->>'quote',r.content_hash,
    case
      when r.storage_path is null or r.content_hash is null or r.evidence_sha256 is distinct from r.content_hash
        then 'RETAINED_HASH_MISMATCH'
      when security.d74_domestic_course_url_v2(p_provider,r.source_url) then 'DOMESTIC_VIEW_SELECTED'
      when r.bound is distinct from true then 'OFFICIAL_COURSE_BINDING_MISSING'
      when r.output->'international_view' is distinct from 'true'::jsonb then 'INTERNATIONAL_VIEW_UNPROVED'
      when r.read_date is null or extract(year from r.read_date)<>p_year or r.fact->>'year' is distinct from p_year::text
        then 'TARGET_YEAR_UNPROVED'
      when r.fact->>'kind' = 'calendar_default' then coalesce(  -- s1767 (D80): proven on the stored calendar evidence
        security.d74_calendar_default_v1(p_provider,p_year,r.fact)->>'reason',
        coalesce(pg_temp.on_filled_add(cfg.on_filled,r.course_id,p_year,coalesce(nullif(btrim(r.fact->>'period'),''),to_char(r.read_date,'FMMonth')),
          r.campus_id,r.read_date,false),'ROW_VERIFIED'))  -- s1805: a calendar row never supersedes
      when r.printed is null or not coalesce(security.gdam_printed_v1(r.printed,r.fact->>'quote'),false) then 'QUOTE_NOT_ON_PAGE'
      when nullif(btrim(r.fact->>'campus'),'') is not null and r.campus_id is null then 'CAMPUS_UNPROVED'
      when r.fact->>'kind' is distinct from 'dated' then coalesce(  -- s1760 (Charter 4): the approved calendar proves the named period or month
        security.d74_rule_b_v1(p_provider,p_year,r.fact->>'kind',r.fact->>'period',r.fact->>'quote',r.read_date)->>'reason',
        coalesce(pg_temp.on_filled_add(cfg.on_filled,r.course_id,p_year,coalesce(nullif(btrim(r.fact->>'period'),''),to_char(r.read_date,'FMMonth')),
          r.campus_id,r.read_date,false),'ROW_VERIFIED'))  -- s1805: a calendar row never supersedes
      -- s1801 (R7, R5): the start printed in one of the date formats; a start printed without its year passes only when another listed source proves the year
      when not (exists(select from jsonb_array_elements_text(cfg.date_formats) fmt
                        where coalesce(security.gdam_printed_v1(r.fact->>'quote',to_char(r.read_date,fmt)),false))
             or (security.d74_year_source_v2(p_provider,p_job,p_year,cfg.year_sources-'quote',r.fact->>'quote',r.source_url,r.printed) is not null
                 and exists(select from jsonb_array_elements_text(cfg.date_formats) fmt
                             where coalesce(security.gdam_printed_v1(r.fact->>'quote',
                               to_char(r.read_date,btrim(regexp_replace(fmt,'[[:space:],]*YYYY','','g')))),false))))
        then 'DATE_NOT_IN_QUOTE'
      -- s1805 (COORD-20261208-426 item 6): a start dated on the course page supersedes the same intake with a different date (supersede_if_differs)
      when pg_temp.on_filled_add(cfg.on_filled,r.course_id,p_year,coalesce(nullif(btrim(r.fact->>'period'),''),to_char(r.read_date,'FMMonth')),
        r.campus_id,r.read_date,true) is not null
        then pg_temp.on_filled_add(cfg.on_filled,r.course_id,p_year,coalesce(nullif(btrim(r.fact->>'period'),''),to_char(r.read_date,'FMMonth')),
          r.campus_id,r.read_date,true)
      else 'ROW_VERIFIED'
    end
  from scoped r cross join cfg order by r.evidence_id,r.ordinal
$p$;$q2$;
  src:=security.coverage_sweep_source('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid);
  res:=res||jsonb_build_object('source_present',src is not null);
  res:=res||jsonb_build_object('before',(select jsonb_object_agg(c.course_code,(select jsonb_agg(jsonb_build_object('id',i.id,'d',i.start_date,'lbl',i.intake_label) order by i.start_date) from catalogue.course_intakes i where i.course_id=c.id and i.status='active' and i.intake_year=2027)) from catalogue.courses c where c.id in (cid015,cid008)));
  create temp table rh_pass1 on commit drop as
    select t->>'code' code, p.* from jsonb_array_elements(targets) t
    cross join lateral pg_temp.proofs_add('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,(t->>'job')::uuid,2027) p
    join catalogue.courses c on c.id=p.course_id and c.course_code=t->>'code';
  res:=res||jsonb_build_object('pass1',(select jsonb_agg(jsonb_build_object('code',code,'d',start_date,'lbl',intake_label,'reason',reason,'ev',evidence_id) order by code,start_date) from rh_pass1));
  for r in select * from rh_pass1 where reason='ROW_VERIFIED' loop
    -- post-fence check, same-term not year-wide
    if pg_temp.on_filled_add(null,r.course_id,2027,r.intake_label,r.campus_id,r.start_date,false) is not null then
      held:=held||jsonb_build_object('code',r.code,'d',r.start_date,'fence',pg_temp.on_filled_add(null,r.course_id,2027,r.intake_label,r.campus_id,r.start_date,false));
      continue;
    end if;
    rid:=null;
    insert into catalogue.course_intakes(course_id,intake_year,intake_label,start_date,campus_id,status,source_id,evidence_id,confidence,source_intake_key)
    values(r.course_id,2027,r.intake_label,r.start_date,r.campus_id,'active',src,r.evidence_id,
      security.pipeline_num_v1('structured_intake.confidence_verified',0.9),'d74:'||r.start_date||':'||coalesce(r.campus_id::text,'all'))
    on conflict (course_id,source_id,source_intake_key) where source_id is not null and source_intake_key is not null do nothing
    returning id into rid;
    if rid is not null then ins:=ins+1; end if;
  end loop;
  res:=res||jsonb_build_object('inserted_pass1',ins,'held_at_fence',held);
  res:=res||jsonb_build_object('after',(select jsonb_object_agg(c.course_code,(select jsonb_agg(jsonb_build_object('id',i.id,'d',i.start_date,'lbl',i.intake_label) order by i.start_date) from catalogue.course_intakes i where i.course_id=c.id and i.status='active' and i.intake_year=2027)) from catalogue.courses c where c.id in (cid015,cid008)));
  res:=res||jsonb_build_object('pass2',(select jsonb_agg(jsonb_build_object('code',t->>'code','d',p.start_date,'reason',p.reason) order by t->>'code',p.start_date) from jsonb_array_elements(targets) t
    cross join lateral pg_temp.proofs_add('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,(t->>'job')::uuid,2027) p join catalogue.courses c on c.id=p.course_id and c.course_code=t->>'code'));
  -- negative cases on 015787C
  begin insert into catalogue.course_intakes(course_id,intake_year,intake_label,start_date,status) values(cid015,2027,'rehearsal withdrawn','2027-07-05','inactive');
  exception when others then res:=res||jsonb_build_object('withdrawn_setup_error',sqlerrm); end;
  res:=res||jsonb_build_object('neg',jsonb_build_object(
    'duplicate_feb', pg_temp.on_filled_add(null,cid015,2027,'term 1',null,'2027-02-15',false),
    'term3_other_date', pg_temp.on_filled_add(null,cid015,2027,'term 3',null,'2027-09-14',false),
    'same_month_other_date', pg_temp.on_filled_add(null,cid015,2027,'term x',null,'2027-02-20',false),
    'withdrawn_date', pg_temp.on_filled_add(null,cid015,2027,'term x',null,'2027-07-05',false),
    'rule_b_wrong_date', security.d74_rule_b_v1('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,'session','term 2','Commencing Terms Term 1, 2','2027-06-07')->>'reason',
    'rule_b_unsupported_term', security.d74_rule_b_v1('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,'session','term 4','Commencing Terms Term 1, 2 & 3','2027-11-01')->>'reason',
    'rule_b_wrong_year', security.d74_rule_b_v1('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2028,'session','term 2','Commencing Terms Term 1, 2','2028-05-31')->>'reason',
    'rule_b_good', coalesce(security.d74_rule_b_v1('22657140-1cb0-4fa7-91df-90518ea8b35b'::uuid,2027,'session','term 2','Commencing Terms Term 1, 2','2027-05-31')->>'reason','PASS'),
    'locks', (select count(*) from pipeline.manual_locks k where k.entity_id in (cid015,cid008))));
  raise exception 'REHEARSAL_ROLLED_BACK %', res::text;
end $do$;