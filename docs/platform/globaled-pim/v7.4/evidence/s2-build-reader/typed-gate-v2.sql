-- Reference for Engine-TypedCandidateAdmission (S2-Build-Reader, 16 Dec 2026). A DRAFT for S1-Build, not a migration: S1-Build owns the function, its name and where it is called.
-- One decision for each value of one reader result. It reads only its two arguments, so the same call at proof, at admission and at replay gives the same answer, and a live
-- value that has changed since the read turns the answer into a hold. It never says yes without one exact typed record marked as direct proof.
-- p_live: what the database itself holds now for this key: provider_id, evidence_id, sha256, url (the address the course is bound to), mapping_id, mapping_version, mapping_digest,
-- reader_build, target_year, and (added after S3-Release-QA, Admin #3036) course_id (the course to be written), bound_course_id (the course the database itself binds this evidence to),
-- evidence_role, audience (what the target offer is for), currency and fee_basis (what the target row holds), variant (the page state the evidence was captured in; null when the address
-- alone names the page), campuses (the course's active campus names), unstated_campus ('allow' when a start with no campus may be written for the course), stops (a list: paused, inactive, withdrawn, locked, or any other reason the platform has not to write).
create or replace function typed_gate_v1(p_output jsonb, p_live jsonb)
returns table(field text, ordinal int, value text, ok boolean, reasons text[], write_only jsonb) language sql immutable set search_path = '' as $fn$
  with vals as (  -- w: what this one record allows a writer to write; a writer takes nothing from anywhere else
    select 'fees'::text f, 1 n, p_output->'fee'->>'amount' v, p_output->'fee' i where jsonb_typeof(p_output->'fee') = 'object'
    union all
    select 'intakes', i.ord::int, i.x->>'date', i.x from jsonb_array_elements(case when jsonb_typeof(p_output->'intakes') = 'array' then p_output->'intakes' else '[]'::jsonb end) with ordinality i(x, ord)
  ), recs as (
    select r.x from jsonb_array_elements(case when jsonb_typeof(p_output->'typed_candidates') = 'array' then p_output->'typed_candidates' else '[]'::jsonb end) r(x) where jsonb_typeof(r.x) = 'object'
  ), one as (
    select v.f, v.n, v.v, v.i, count(r.x) c, (array_agg(r.x))[1] x from vals v left join recs r on r.x->>'field' = v.f and r.x->>'ordinal' = v.n::text group by 1, 2, 3, 4
  ), pins(name, path, live) as (values
    ('provider', '{identity,provider_id}'::text[], 'provider_id'), ('evidence', '{evidence,evidence_id}', 'evidence_id'), ('source_hash', '{evidence,source_sha256}', 'sha256'), ('address', '{evidence,url}', 'url'),
    ('mapping', '{mapping,id}', 'mapping_id'), ('mapping_version', '{mapping,version}', 'mapping_version'), ('mapping_digest', '{mapping,digest}', 'mapping_digest'), ('reader_build', '{reader,build}', 'reader_build'),
    ('evidence_role', '{evidence,role}', 'evidence_role'), ('audience', '{audience}', 'audience'), ('target_year', '{target_year}', 'target_year'), ('observed_year', '{observed_year,value}', 'target_year')
  ), query as (  -- an address that gives one key two different values does not say which page it is
    select exists (select 1 from regexp_split_to_table(split_part(substring(coalesce(p_live->>'url', '') from '[?](.*)$'), '#', 1), '&') q(pair) where q.pair <> ''
                   group by lower(split_part(q.pair, '=', 1)) having count(distinct q.pair) > 1) twice
  ), why as (
    select o.*, array_remove(array[
        case when jsonb_typeof(p_output->'typed_candidates') is distinct from 'array' then 'typed_result_absent' when o.c = 0 then 'record_absent' when o.c > 1 then 'record_repeated' end,
        case when o.c = 1 and o.x->>'v' is distinct from 'typed-candidate-v1' then 'record_version' end,
        case when o.c = 1 and o.x->'proof'->'direct' is distinct from 'true'::jsonb then 'not_direct_proof' end,
        case when o.c = 1 and (o.x->'holds' is distinct from '[]'::jsonb or o.x->'missing' is distinct from '[]'::jsonb or o.x->>'disposition' is distinct from 'candidate') then 'record_held' end,
        case when o.c = 1 and (o.v is null or o.x->'value'->>(case o.f when 'fees' then 'amount' else 'date' end) is distinct from o.v) then 'value_differs' end,
        -- the envelope: a failed read, or a field the reader itself did not call read, gives no yes, whatever values it carries
        case when p_output->'ok' is distinct from 'true'::jsonb then 'result_not_ok' end,
        case when (case o.f when 'fees' then p_output->>'fee_status' else p_output->>'intake_status' end) is distinct from 'read' then 'field_not_read' end,
        case when (select q.twice from query q) then 'address_contradicts_itself' end,
        case when o.c = 1 and o.x->>'audience' is distinct from 'international' then 'audience_not_international' end,
        case when o.c = 1 and coalesce(o.x#>>'{proof,audience}', '') not in ('own', 'heading', 'view') then 'audience_proof_not_direct' end,
        case when o.c = 1 and coalesce(o.x#>>'{proof,role}', '') not in ('line', 'column', 'official_calendar') then 'role_proof_not_direct' end,
        case when o.c = 1 and o.x#>'{proof,words}' is distinct from '[]'::jsonb then 'words_left_over' end,
        -- the course: the record need not name it, but the database must bind this evidence to exactly the course that is to be written
        case when nullif(p_live->>'course_id', '') is null or p_live->>'bound_course_id' is distinct from p_live->>'course_id' then 'course_not_bound' end,
        case when o.c = 1 and o.x#>>'{identity,course_id}' is not null and o.x#>>'{identity,course_id}' is distinct from p_live->>'course_id' then 'course_differs' end,
        -- the record cannot say which state of a page (a tab, a switch, a country choice) it was read in, so a captured variant is never proved by it
        case when not (p_live ? 'variant') or p_live->>'variant' is not null then 'variant_not_proved' end,
        case when o.c = 1 and o.f = 'fees' and o.x#>>'{value,fee_role}' is distinct from 'tuition' then 'fee_role_not_tuition' end,
        case when o.c = 1 and o.f = 'fees' and (nullif(p_live->>'currency', '') is null or o.x#>>'{value,currency}' is distinct from p_live->>'currency') then 'currency_differs' end,
        case when o.c = 1 and o.f = 'fees' and (nullif(p_live->>'fee_basis', '') is null or o.x#>>'{value,basis}' is distinct from p_live->>'fee_basis' or coalesce(p_output#>>'{fee,period}', p_output->>'fee_period') is distinct from p_live->>'fee_basis') then 'basis_differs' end,
        case when o.c = 1 and o.f = 'intakes' and o.x#>>'{value,date_role}' is distinct from 'commencement' then 'date_role_not_commencement' end,
        case when o.c = 1 and o.f = 'intakes' and (o.x#>>'{value,kind}' is distinct from o.i->>'kind' or o.x#>>'{value,period}' is distinct from o.i->>'period') then 'period_differs' end,
        case when o.c = 1 and o.f = 'intakes' and case o.x#>>'{value,campus_scope}'
            when 'unstated' then p_live->>'unstated_campus' is distinct from 'allow' or nullif(btrim(o.i->>'campus'), '') is not null
            when 'in_scope' then not coalesce(o.x#>'{value,campuses}' <@ (p_live->'campuses') and jsonb_array_length(o.x#>'{value,campuses}') > 0, false)
            when 'printed' then not coalesce(o.x#>'{value,campuses}' <@ (p_live->'campuses') and jsonb_array_length(o.x#>'{value,campuses}') > 0, false)
            else true end then 'campus_not_proved' end
      ], null)
      || coalesce((select array_agg('pin_' || p.name order by p.name) from pins p where o.c = 1 and (nullif(p_live->>p.live, '') is null or (o.x #>> p.path) is distinct from (p_live->>p.live))), '{}')
      || coalesce((select array_agg('live_' || s order by s) from jsonb_array_elements_text(case when jsonb_typeof(p_live->'stops') = 'array' then p_live->'stops' else '["stops_unknown"]'::jsonb end) s), '{}') w
    from one o
  )
  select f, n, v, cardinality(w) = 0, w, case when cardinality(w) = 0 then case f when 'fees' then jsonb_build_object('course_id', p_live->>'course_id', 'amount', x#>'{value,amount}', 'currency', x#>'{value,currency}', 'basis', x#>'{value,basis}', 'year', x->'target_year', 'audience', x->'audience', 'evidence_id', x#>'{evidence,evidence_id}')
    else jsonb_build_object('course_id', p_live->>'course_id', 'date', x#>'{value,date}', 'period', x#>'{value,period}', 'campuses', x#>'{value,campuses}', 'year', x->'target_year', 'audience', x->'audience', 'evidence_id', x#>'{evidence,evidence_id}') end end
  from why order by 1, 2
$fn$;
