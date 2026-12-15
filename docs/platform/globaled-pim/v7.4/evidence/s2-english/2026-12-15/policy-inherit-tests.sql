-- S2-English PC-V74-FEEDBACK-SPRINT-01. Synthetic provider and courses; no university value except the stored UNSW policy page in section D.
\set ON_ERROR_STOP on
set session_replication_role = replica;
create or replace function pg_temp.ok(c boolean, what text) returns void language plpgsql as $$ begin if c is not true then raise exception 'FAIL %', what; end if; raise notice 'PASS %', what; end $$;
-- gap(): today's behaviour that leaves the feedback open. It must reproduce; when a fix lands this line is the one to flip.
create or replace function pg_temp.gap(c boolean, what text) returns void language plpgsql as $$ begin if c is not true then raise exception 'FAIL gap no longer reproduces: %', what; end if; raise notice 'GAP %', what; end $$;
create or replace function pg_temp.row_(p_course text, p_test text) returns text language sql as $$
  select r.overall_score::float8 || '/' || coalesce(((nullif(r.component_scores, '{}'::jsonb)->>'writing')::float8)::text, 'no bands') || '/' || r.status from catalogue.course_english_requirements r
    join ref.english_tests t on t.id = r.english_test_id and t.code = p_test where r.course_id = ('00000000-0000-0000-0000-0000000e0' || p_course)::uuid $$;
create or replace function pg_temp.bands(n numeric) returns jsonb language sql as $$ select jsonb_build_object('listening', n, 'reading', n, 'writing', n, 'speaking', n) $$;

insert into catalogue.providers(id, stable_key, canonical_name, display_name, provider_type_id, lifecycle_status, publication_status)
 values ('00000000-0000-0000-0000-00000000e001', 's2e', 'Fixture University', 'Fixture University', (select id from ref.provider_types where code = 'university'), 'active', 'published');
insert into pipeline.evidence_artifacts(id, storage_path) values ('00000000-0000-0000-0000-00000000e0e1', 'fixture/policy.md');
insert into pipeline.provider_fact_sources(id, provider_id, kind, url, title, rank, found_via, status, evidence_id, content_hash)
 values ('00000000-0000-0000-0000-00000000e0f1', '00000000-0000-0000-0000-00000000e001', 'english_policy', 'https://example.invalid/english', 't', 5, 'search', 'read', '00000000-0000-0000-0000-00000000e0e1', 'h');
insert into pipeline.provider_policy_proposals(id, provider_id, fact_source_id, kind, parser, content_hash, evidence_id, url, style, status, decided_at, proposal)
 values ('00000000-0000-0000-0000-00000000e0a1', '00000000-0000-0000-0000-00000000e001', '00000000-0000-0000-0000-00000000e0f1', 'english_policy', 'fixture', 'h', '00000000-0000-0000-0000-00000000e0e1', 'https://example.invalid/english', 'level_default', 'approved', now(),
 jsonb_build_object('defaults', jsonb_build_object(
    'undergraduate', jsonb_build_array(
       jsonb_build_object('test_code', 'IELTS', 'overall_score', 6.5, 'component_scores', pg_temp.bands(6)),
       jsonb_build_object('test_code', 'PTE', 'overall_score', 58, 'component_scores', pg_temp.bands(50)),
       jsonb_build_object('test_code', 'TOEFL_IBT', 'overall_score', 79, 'component_scores', '{"listening":12,"reading":13,"writing":21,"speaking":18}'::jsonb),
       jsonb_build_object('test_code', 'CAE', 'overall_score', 176, 'component_scores', '{}'::jsonb)),
    'postgraduate', jsonb_build_array(jsonb_build_object('test_code', 'IELTS', 'overall_score', 6.5, 'component_scores', pg_temp.bands(6)))),
   'exceptions', '[{"name":"Bachelor of Omega","reqs":[{"test_code":"IELTS","overall_score":7.0,"component_scores":{"listening":7,"reading":7,"writing":7,"speaking":7}}]}]'::jsonb));
insert into catalogue.courses(id, stable_key, provider_id, canonical_title, study_level_id, lifecycle_status, open_to_international)
 select ('00000000-0000-0000-0000-0000000e0' || k)::uuid, 's2e-' || k, '00000000-0000-0000-0000-00000000e001', t, (select id from ref.study_levels where code = lv), 'active', true
   from (values ('001', 'Bachelor of Alpha', 'bachelor'), ('002', 'Bachelor of Gamma', 'bachelor'), ('003', 'Bachelor of Kappa', 'bachelor'), ('004', 'Bachelor of Sigma', 'bachelor'),
                ('005', 'Bachelor of Omega', 'bachelor'), ('006', 'Bachelor of Theta', 'bachelor'), ('007', 'Master of Alpha', 'masters_coursework'), ('008', 'Bachelor of Lambda', 'bachelor')) v(k, t, lv);
insert into catalogue.course_english_requirements(course_id, english_test_id, overall_score, component_scores, notes, source_requirement_key, status)
 select ('00000000-0000-0000-0000-0000000e0' || k)::uuid, (select id from ref.english_tests where code = tc), ov, case when bd is null then '{}'::jsonb else pg_temp.bands(bd) end, nt, sk, 'active'
   from (values ('001', 'IELTS', 6.5, 6.0, 'Default for undergraduate courses', 'policy:00000000-0000-0000-0000-00000000e0a1:ielts'),   -- the ordinary feedback case: policy IELTS only
                ('002', 'IELTS', 6.5, 6.0, 'from the course page', 'd74:page'),                                                          -- course page reading, same score
                ('003', 'IELTS', 7.0, 7.0, 'from the course page', 'd74:page'),                                                          -- course page override
                ('004', 'IELTS', 6.5, null, 'Default for undergraduate courses', 'policy:00000000-0000-0000-0000-00000000e0a1:ielts'),    -- policy IELTS, bands never stored
                ('005', 'IELTS', 6.5, 6.0, 'Default for undergraduate courses', 'policy:00000000-0000-0000-0000-00000000e0a1:ielts'),     -- the policy NAMES this course at 7.0; it holds the old default
                ('006', 'IELTS', 6.5, 6.0, 'Default for undergraduate courses', 'policy:00000000-0000-0000-0000-00000000e0a1:ielts'),
                ('006', 'PTE',   65,  65,  'from the course page', 'd74:page'),                                                          -- own PTE already held
                ('007', 'IELTS', 6.5, 6.0, 'Default for postgraduate coursework courses', 'policy:00000000-0000-0000-0000-00000000e0a1:ielts')) v(k, tc, ov, bd, nt, sk);
create temp table pl as select * from security.provider_english_plan_v1('00000000-0000-0000-0000-00000000e0a1');
create temp table ap as select security.provider_english_apply_v1('00000000-0000-0000-0000-00000000e0a1') r;

-- A. missing tests and missing bands
select pg_temp.gap((select plan || '/' || outcome from pl where title = 'Bachelor of Alpha') = 'default/agrees' and pg_temp.row_('001', 'PTE') is null and pg_temp.row_('001', 'TOEFL_IBT') is null,
  'A1 the approved policy holds PTE and TOEFL, the course holds its IELTS: plan says "agrees", apply writes nothing, PTE and TOEFL stay missing');
select pg_temp.gap((select outcome from pl where title = 'Bachelor of Sigma') = 'agrees' and pg_temp.row_('004', 'IELTS') = '6.5/no bands/active',
  'A2 the policy states IELTS bands, the course row has none: "agrees" compares the overall only, so the band minimums stay missing');
select pg_temp.ok((select outcome from pl where title = 'Bachelor of Lambda') = 'write' and pg_temp.row_('008', 'PTE') = '58/50/active' and pg_temp.row_('008', 'TOEFL_IBT') = '79/21/active',
  'A3 control: a course with no English row gets every test of the policy, so the policy content itself is usable');

-- B. course override precedence
do $$ declare r record; begin for r in select title, plan, reason, outcome from pl order by title loop raise notice 'INFO plan % %/% %', r.title, r.plan, r.outcome, coalesce(r.reason,''); end loop; end $$;
select pg_temp.gap((select plan || '/' || outcome from pl where title = 'Bachelor of Omega') = 'named/differs' and pg_temp.row_('005', 'IELTS') = '6.5/6/active',
  'B1 the policy names a course at 7.0 but the course holds the older 6.5 default: "differs" is never written or queued, so the too-low value stays on screen');
select pg_temp.ok(pg_temp.row_('003', 'IELTS') = '7/7/active', 'B2 a course page override (7.0) is not replaced by the policy default (6.5)');

-- C. the existing inheritance function (s1047), run as it stands
create temp table inh as select security.provider_english_inherit_tests_v1('00000000-0000-0000-0000-00000000e0a1') r;
select pg_temp.ok(pg_temp.row_('001', 'PTE') = '58/50/active' and pg_temp.row_('001', 'TOEFL_IBT') = '79/21/active', 'C1 positive: the ordinary case gets PTE 58 (50 each) and TOEFL 79 (12/13/21/18)');
select pg_temp.ok(pg_temp.row_('001', 'CAE') is null, 'C2 negative: a test with no band minimums in the policy is not inherited');
select pg_temp.ok(pg_temp.row_('002', 'PTE') is null and pg_temp.row_('003', 'PTE') is null, 'C3 negative: a course whose IELTS came from its own page gets nothing from the policy');
select pg_temp.ok(pg_temp.row_('006', 'PTE') = '65/65/active' and pg_temp.row_('006', 'TOEFL_IBT') = '79/21/active', 'C4 negative: the course''s own PTE (65) is kept; only the absent TOEFL is added');
select pg_temp.ok(pg_temp.row_('007', 'PTE') is null, 'C5 negative: undergraduate PTE does not reach a postgraduate course');
select pg_temp.gap(pg_temp.row_('005', 'PTE') = '58/50/active', 'C6 UNSAFE: a course the policy names at 7.0, still holding the old 6.5 default, is given the DEFAULT PTE and TOEFL. Correct the IELTS override first');
select pg_temp.gap(pg_temp.row_('004', 'IELTS') = '6.5/no bands/active', 'C7 inheritance does not repair missing IELTS bands');
select pg_temp.ok((security.provider_english_inherit_tests_v1('00000000-0000-0000-0000-00000000e0a1')->>'rows')::int = 0, 'C8 replay: a second run adds nothing');

-- D. the job that adds tests to an approved policy (policy-add-tests): the worker sends add_only = DET, OET, CELPIP
update pipeline.provider_policy_proposals set proposal = jsonb_set(proposal, '{defaults,postgraduate}', jsonb_build_array(jsonb_build_object('test_code', 'IELTS', 'overall_score', 6.5, 'component_scores', pg_temp.bands(6)))) where id = '00000000-0000-0000-0000-00000000e0a1';
create temp table parsed as select jsonb_build_object('defaults', jsonb_build_object('postgraduate', jsonb_build_array(
   jsonb_build_object('test_code', 'IELTS', 'overall_score', 6.5, 'component_scores', pg_temp.bands(6)), jsonb_build_object('test_code', 'PTE', 'overall_score', 58, 'component_scores', pg_temp.bands(50)),
   jsonb_build_object('test_code', 'TOEFL_IBT', 'overall_score', 79, 'component_scores', '{}'::jsonb)))) p;
select public.svc_provider_english_add_tests_v1('00000000-0000-0000-0000-00000000e0a1', 'v', (select p || '{"add_only":["DET","OET","CELPIP"]}' from parsed)) \gset d1_
select pg_temp.gap(pg_temp.row_('007', 'PTE') is null, 'D1 the stored policy page states PTE and TOEFL, but the worker''s list is DET, OET, CELPIP only: an IELTS-only policy never gains PTE or TOEFL');
select public.svc_provider_english_add_tests_v1('00000000-0000-0000-0000-00000000e0a1', 'v2', (select jsonb_set(p, '{defaults,postgraduate,0,overall_score}', '7.0') || '{"add_only":["PTE","TOEFL_IBT"]}' from parsed)) \gset d2_
select pg_temp.ok(pg_temp.row_('007', 'PTE') is null, 'D2 negative: a page reading whose IELTS (7.0) is not the approved IELTS (6.5) adds nothing');
set session_replication_role = origin;
create or replace function security.preadmission_gate_raise_v1(a text, b text, c uuid, d text, e uuid, f jsonb, g text, h text, i text, j jsonb) returns void language sql as $$ select $$;
drop trigger if exists course_english_bands_gate on catalogue.course_english_requirements;
alter table catalogue.course_english_requirements disable trigger all;
create trigger course_english_bands_gate before insert or update on catalogue.course_english_requirements for each row execute function security.gate_english_bands_tg();
select public.svc_provider_english_add_tests_v1('00000000-0000-0000-0000-00000000e0a1', 'v3', (select p || '{"add_only":["PTE","TOEFL_IBT"]}' from parsed)) \gset d3_
set session_replication_role = replica;
select pg_temp.ok(pg_temp.row_('007', 'PTE') = '58/50/active', 'D3 positive: with PTE and TOEFL in the list, the same existing function adds PTE 58 (50 each) to the policy default course');
select pg_temp.ok(pg_temp.row_('007', 'TOEFL_IBT') = '79/no bands/unverified', 'D4 negative: an overall-only TOEFL on an IELTS course is held by the bands gate (unverified), never shown as complete');

-- E. UNSW: the stored policy page (sha256 1896907d...) and the two real feedback titles
\set page `cat "$S2E_PAGE"`
insert into catalogue.providers(id, stable_key, canonical_name, display_name, provider_type_id, lifecycle_status, publication_status)
 values ('00000000-0000-0000-0000-00000000e002', 's2e-unsw', 'UNSW Fixture', 'UNSW Fixture', (select id from ref.provider_types where code = 'university'), 'active', 'published');
insert into pipeline.provider_policy_proposals(id, provider_id, fact_source_id, kind, parser, content_hash, evidence_id, url, style, status, decided_at, proposal)
 values ('00000000-0000-0000-0000-00000000e0a2', '00000000-0000-0000-0000-00000000e002', '00000000-0000-0000-0000-00000000e0f1', 'english_policy', 'stored-page', 'h2', '00000000-0000-0000-0000-00000000e0e1', 'https://example.invalid/unsw', 'course_groups', 'approved', now(),
   :'page'::jsonb || jsonb_build_object('group_bindings', '[{"group_name":"Arts, Design & Architecture","level":"undergraduate","title_regex":"^Bachelor of (Arts|Social|Education|Design)","bound_by":"fixture"}]'::jsonb));
insert into catalogue.courses(id, stable_key, provider_id, canonical_title, study_level_id, lifecycle_status, open_to_international)
 select ('00000000-0000-0000-0000-0000000e1' || k)::uuid, 's2e-u' || k, '00000000-0000-0000-0000-00000000e002', t, (select id from ref.study_levels where code = lv), 'active', true
   from (values ('001', 'Bachelor of Arts/ Bachelor of Education (Secondary)', 'bachelor'), ('002', 'Bachelor of Social Work (Honours)/Bachelor of Social Sciences', 'bachelor_honours'),
                ('003', 'Bachelor of Social Work (Honours)', 'bachelor_honours'), ('004', 'Bachelor of Arts', 'bachelor'), ('005', 'Bachelor of Education (Primary) (Honours)', 'bachelor_honours')) v(k, t, lv);
create temp table up as select * from security.provider_english_plan_v1('00000000-0000-0000-0000-00000000e0a2');
do $$ declare r record; begin for r in select title, plan, reason, outcome, requirements from up order by title loop
  raise notice 'INFO E  % -> %/% % %', r.title, r.plan, r.outcome, coalesce(r.reason, ''), coalesce((select string_agg((q->>'test_code') || ' ' || (q->>'overall_score'), ', ') from jsonb_array_elements(r.requirements) q), ''); end loop; end $$;
select pg_temp.ok((select plan from up where title like 'Bachelor of Arts/ Bach%') = 'held' and (select plan from up where title like '%Social Sciences') = 'held', 'E1 negative: neither feedback double degree takes the faculty score (6.5); both are held for a named decision');
select pg_temp.ok((select plan from up where title = 'Bachelor of Arts') = 'group', 'E2 control: a plain faculty course still takes the faculty score');

select pg_temp.gap((select plan || '|' || reason from up where title = 'Bachelor of Education (Primary) (Honours)') = 'held|the policy gives this course more than one requirement',
  'E3 a course the page names once per test (IELTS, TOEFL, PTE, Cambridge tables) is filed as several requirements and held, so its PTE and TOEFL never arrive');
select pg_temp.gap((select not (q->'component_scores' ? 'speaking') from up, jsonb_array_elements(requirements) q where title = 'Bachelor of Social Work (Honours)' and q->>'test_code' = 'IELTS'),
  'E4 parser: "7.0 in listening, reading, writing, and speaking" loses the speaking minimum (a comma followed by "and" ends the list)');

-- F. the two TOEFL scales under the seeded global ranges (english.toefl_ibt_range [0,120], band range [0,30]) and the proposed total range [7,120]
create temp table tf as select label, b, (b->>'overall')::numeric ov, (select min(value::numeric) from jsonb_each_text(b) where key in ('listening','reading','writing','speaking')) mb from (values
  ('old', security.english_test_named_block_v1('TOEFL iBT 79 overall with no section below 13', 'TOEFL_IBT')), ('new', security.english_test_named_block_v1('TOEFL iBT 4.5 overall with no section below 4', 'TOEFL_IBT')),
  ('low', security.english_test_named_block_v1('TOEFL iBT: overall 35, listening 3, reading 3, speaking 12, writing 9', 'TOEFL_IBT'))) v(label, b);
select pg_temp.gap((select (b->>'complete')::boolean and ov between 0 and 120 and mb between 0 and 30 from tf where label = 'new'), 'F1 UNSAFE: "TOEFL iBT 4.5" (the 1 to 6 scale) is a complete block inside the seeded ranges, so it would be admitted as a 0 to 120 score');
select pg_temp.ok((select not (ov between 7 and 120) from tf where label = 'new'), 'F2 with the total range [7,120] the 1 to 6 scale score is out of range and held, because that scale ends at 6');
select pg_temp.ok((select bool_and((b->>'complete')::boolean and ov between 7 and 120 and mb between 0 and 30) from tf where label in ('old', 'low')), 'F3 control: 0 to 120 scores still pass, including low section minimums of 3; the section range stays [0,30]');
