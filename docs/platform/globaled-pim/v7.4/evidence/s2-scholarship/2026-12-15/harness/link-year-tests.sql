-- S2-Scholarship: link, course-scope and year tests on the Pilot's own function text. Synthetic rows only. Run after run-db.sh.
-- T = this Melbourne year; N = T + 1 (the reporting year). Years are relative, so the suite does not age.
set client_min_messages = warning;
create table h_r(id text primary key, kind text, area text, requirement text, what text, expected text, actual text);
create or replace function h_id(t text) returns uuid language sql immutable as $$ select md5(t)::uuid $$;
insert into ref.study_levels(id, code, name) select h_id('sl:'||c), c, c from unnest(array['bachelor','bachelor_honours','associate_degree','masters_coursework','masters_extended','masters','graduate_certificate','graduate_diploma','masters_research','doctorate','diploma','non_aqf_award']) c;
insert into ref.fields_of_study(id, code, name) values (h_id('f:06'),'asced-0601','Health'),(h_id('f:08'),'asced-0801','Business');
insert into ref.countries(id, iso_alpha2, iso_alpha3, name) values (h_id('AU'),'AU','AUS','Australia');
-- one synthetic university; courses: code, level, field, years of its dated intakes
create or replace function h_course(p text, lvl text, fld text, yrs int[]) returns void language plpgsql as $$
begin
  insert into catalogue.courses(id, stable_key, provider_id, canonical_title, study_level_id, primary_field_id) values (h_id('c:'||p), p, h_id('P'), p, h_id('sl:'||lvl), h_id('f:'||fld));
  insert into catalogue.course_intakes(course_id, intake_year, intake_label, start_date, status) select h_id('c:'||p), y, 'February '||y, make_date(y,2,20), 'active' from unnest(yrs) y;
end $$;
insert into catalogue.providers(id, stable_key, canonical_name, country_id) values (h_id('P'),'P','Example University', h_id('AU'));
do $$ declare t int := extract(year from now() at time zone 'Australia/Melbourne'); begin
  perform h_course('Bachelor of Business','bachelor','08',array[t+1]);
  perform h_course('Bachelor of Nursing (Honours)','bachelor_honours','06',array[t+1]);
  perform h_course('Master of Nursing','masters_coursework','06',array[t+1]);
  perform h_course('Master of Business','masters_coursework','08',array[t, t+1]);
  perform h_course('Doctor of Philosophy (Health)','doctorate','06',array[t+1]);
  perform h_course('Master of Later Intake','masters_coursework','08',array[t+2]);
  perform h_course('Master of No Dates','masters_coursework','08','{}');
end $$;
create or replace function h_award(n text, f jsonb, yr int default null, lbl text default null, sdate date default null) returns uuid language plpgsql as $$
declare i uuid := h_id('s:'||n||coalesce(yr::text,'')||coalesce(lbl,''));
begin
  insert into scholarship.scholarships(id, stable_key, provider_id, name, audience, source_url, publication_status, academic_year, study_start_label, study_start_date, award_value_type, award_percentage)
  values (i, 'k'||i, h_id('P'), n, 'international', 'https://www.example.edu.au/scholarships/x', 'published', yr, lbl, sdate, 'percentage', 25);
  if f is not null then insert into pipeline.scholarship_pages(scholarship_id, url, read_status, facts) values (i, 'https://www.example.edu.au/scholarships/x', 'read', f); end if;
  return i;
end $$;
create or replace function h_links(i uuid) returns text language sql as $$ select coalesce(string_agg(c.canonical_title, '; ' order by c.canonical_title), '(none)') from scholarship.course_mappings m join catalogue.courses c on c.id = m.course_id where m.scholarship_id = i and m.mapping_state = 'mapped' $$;
-- the course list the Portal shows for one award and one course: listed / listed, earlier year / hidden
create or replace function h_shown(i uuid, course text) returns text language sql as $$
  select coalesce((select case when (x->>'earlier_year')::boolean then 'listed, marked '||(x->>'year') else 'listed' end from jsonb_array_elements(public.portal_course_scholarships_v1(h_id('c:'||course))->'items') x where (x->>'id')::uuid = i), 'hidden') $$;
create or replace function h_map(i uuid, course text) returns void language sql as $$ insert into scholarship.course_mappings(scholarship_id, course_id, mapping_state, mapping_basis) values (i, h_id('c:'||course), 'mapped', 'page_named_course') on conflict do nothing $$;
create or replace function h_facts(levels jsonb, fields jsonb default '[]', ltext text default null, extra jsonb default '{}') returns jsonb language sql as $$ select jsonb_build_object('levels', levels, 'fields', fields, 'levels_text', ltext) || extra $$;

do $t$
declare i uuid; i2 uuid; t int := extract(year from now() at time zone 'Australia/Melbourne'); n int := t + 1; r jsonb; s0 text;
  he constant text := 'Bachelor of Business; Bachelor of Nursing (Honours); Doctor of Philosophy (Health); Master of Business; Master of Later Intake; Master of No Dates; Master of Nursing';
  pgc constant text := 'Master of Business; Master of Later Intake; Master of No Dates; Master of Nursing';
begin
  ---------------- A. links from the page's own words (security.scholarship_sweep_apply_v1 after s1817)
  i := h_award('Merit Award UG', h_facts('["undergraduate"]')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L01','positive','links','control','A stated level links its courses','Bachelor of Business; Bachelor of Nursing (Honours)',h_links(i));
  i := h_award('Research Award', h_facts('["postgraduate_research"]')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L02','negative','links','control','A research award with its level stated stays off coursework masters','Doctor of Philosophy (Health)',h_links(i));
  i := h_award('Named plus level', h_facts('["undergraduate"]','[]','undergraduate','{"named_courses":{"codes":[],"titles":[{"title":"Master of Nursing","text":"named"}],"excluded":[]}}')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L03','positive','links','control','A named course adds to the stated level (s1817)','Bachelor of Business; Bachelor of Nursing (Honours); Master of Nursing',h_links(i));
  i := h_award('International Scholarship', h_facts('[]','[]',null, jsonb_build_object('ai', jsonb_build_object('answer', jsonb_build_object('detail', jsonb_build_object('course_scope','provider_wide','course_scope_quote','available for all undergraduate and postgraduate degrees')),'checks', jsonb_build_object('detail', jsonb_build_object('course_scope', true))))));
  perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L04','positive','links','REQ-1','Main award, scope proved provider-wide by the version 3 reading, no level list',he,h_links(i));
  i := h_award('General Bursary', h_facts('[]','[]',null, '{"ai":{"answer":{"detail":{"course_scope":"not_stated","course_scope_quote":""}},"checks":{"detail":{"course_scope":false}}}}')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L05','negative','links','REQ-1','Scope not stated: linked to nothing (ownership alone proves no scope)','(none)',h_links(i));
  i := h_award('Example PhD Scholarship in Medicine', h_facts('[]','["asced-06"]')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L06','negative','links','REQ-2','PhD award, level list empty, field only: no coursework or bachelor course','Doctor of Philosophy (Health)',h_links(i));
  i := h_award('Business Excellence Scholarship', h_facts('[]','["asced-08"]')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L07','positive','links','REQ-2','Field award that is not a research award keeps its field-wide links','Bachelor of Business; Master of Business; Master of Later Intake; Master of No Dates',h_links(i));
  i := h_award('Honours Scholarship', h_facts('["undergraduate","postgraduate_coursework"]','[]','for students entering the Bachelor Honours year')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('L08','negative','links','REQ-3','A level its own sentence does not state is not linked','Bachelor of Business; Bachelor of Nursing (Honours)',h_links(i));
  -- the answer to facts step: levels whose quote is not on the page
  r := security.scholarship_ai_facts_v1('{"is_scholarship":true,"single_scholarship":true,"name":"Award X","audience":"international","audience_quote":"international students","levels":["postgraduate_coursework"],"levels_quote":"not on the page"}','{"name":true,"audience":true,"levels":false}','{}','test');
  insert into h_r values ('L09','negative','links','REQ-3','Levels marked unproved by the reader''s own check are dropped before linking','[]',(r->'levels')::text);
  r := security.scholarship_ai_facts_v1('{"is_scholarship":true,"single_scholarship":true,"name":"Award X","audience":"international","audience_quote":"international students","levels":["undergraduate"],"levels_quote":"undergraduate students"}','{"name":true,"audience":true,"levels":true}','{}','test');
  insert into h_r values ('L10','positive','links','REQ-3','Proved levels are kept','["undergraduate"]',(r->'levels')::text);

  ---------------- B. the existing course-scope setting and decisions
  insert into pipeline.platform_toolset_settings(toolset_key,key,label,kind,value) values
   ('pipeline','scholarship.scope_all_patterns','a','list','["General Scholarships","Vice-Chancellor","International Merit","Academic Excellence","all programmes","all programs","any programme","any program","all degrees","any degree","open to all students","Global Merit","High Achiever","Flagship"]'),
   ('pipeline','scholarship.scope_none_patterns','n','list','["Transfer Student","Notification of Award","Eligibility & Claiming","Renewing Award","Accommodation","after you graduate","Huayu","study abroad","exchange programme","exchange program"]');
  i := h_award('International Merit Award', h_facts('[]'));
  insert into h_r values ('S01','observed','scope','REQ-1','A newly admitted award with no proposed links never reaches the scope rule','waiting = 1','waiting = '||(select count(*) from security.scholarship_links_waiting_v1() w where w.scholarship_id = i));
  insert into scholarship.course_mapping_candidates(scholarship_id, course_id, candidate_reason) select i, c.id, 'provider_owned_but_no_explicit_course_or_provider_scope' from catalogue.courses c;
  perform security.scholarship_scope_auto_decide_v1(i, true);
  insert into h_r values ('S02','positive','scope','control','University-wide wording in the name, proposed links present: all courses',he,h_links(i));
  i := h_award('Example International Scholarship', h_facts('[]'));
  insert into scholarship.course_mapping_candidates(scholarship_id, course_id, candidate_reason) select i, c.id, 'provider_owned_but_no_explicit_course_or_provider_scope' from catalogue.courses c;
  r := security.scholarship_scope_auto_decide_v1(i, true);
  insert into h_r values ('S03','observed','scope','REQ-4','Name matches no pattern: the rule records "none"','none',r->>'decision');
  update pipeline.scholarship_pages set facts = h_facts('["undergraduate"]','[]','all undergraduate students') where scholarship_id = i; perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('S04','positive','scope','REQ-4','A later page reading that states the level links it, although the rule once recorded "none" for lack of evidence','Bachelor of Business; Bachelor of Nursing (Honours)',h_links(i));
  i := h_award('Person Says None', h_facts('["undergraduate"]'));
  insert into pipeline.scholarship_scope_decisions(scholarship_id, decision, reason, decided_by) values (i, 'none', 'person', h_id('person')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('S05','negative','scope','REQ-4','A person''s "none" is never overridden','(none)',h_links(i));
  -- configuration example CFG-1: exchange and mobility wording added to the existing "No courses" list (a setting; matched in the award's name)
  i := h_award('Outbound Exchange Scholarship', null); update scholarship.scholarships set description = 'For undergraduate students going overseas for one semester.' where id = i;
  insert into scholarship.course_mapping_candidates(scholarship_id, course_id, candidate_reason) select i, c.id, 'x' from catalogue.courses c;
  perform security.scholarship_scope_auto_decide_v1(i, true); s0 := h_links(i);
  insert into h_r values ('C01','observed','config','CFG-1','Before CFG-1: an outbound exchange award is linked to bachelor courses by its description','(none)',s0);
  update pipeline.platform_toolset_settings set value = value || '["Exchange Scholarship","Exchange Grant","Global Mobility","Mobility Grant"]' where key = 'scholarship.scope_none_patterns';
  perform security.scholarship_scope_auto_decide_v1(i, true);
  insert into h_r values ('C02','positive','config','CFG-1','After CFG-1 and one re-decision: the same award is linked to no course','(none)',h_links(i));
  i := h_award('Stock Exchange Finance Award', null); update scholarship.scholarships set description = 'For undergraduate business students.' where id = i;
  insert into scholarship.course_mapping_candidates(scholarship_id, course_id, candidate_reason) select i, c.id, 'x' from catalogue.courses c;
  perform security.scholarship_scope_auto_decide_v1(i, true);
  insert into h_r values ('C03','negative','config','CFG-1','CFG-1 leaves a course award alone although its name holds "Exchange"','Bachelor of Business; Bachelor of Nursing (Honours)',h_links(i));

  -- configuration example CFG-2: one person decision (levels filter) on a research award that was linked by field alone
  i := h_award('Example PhD Scholarship in Health', h_facts('[]','["asced-06"]')); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('C04','observed','config','CFG-2','Before CFG-2: PhD award linked by field alone','Doctor of Philosophy (Health)',h_links(i));
  insert into scholarship.course_mapping_candidates(scholarship_id, course_id, candidate_reason) select i, c.id, 'x' from catalogue.courses c;
  insert into pipeline.scholarship_scope_decisions(scholarship_id, decision, filter, reason, decided_by) values (i, 'filter', jsonb_build_object('levels', jsonb_build_array(h_id('sl:doctorate'), h_id('sl:masters_research'))), 'research degrees only', h_id('person'));
  perform security.scholarship_scope_apply_v1(i, h_id('person'));
  insert into h_r values ('C05','positive','config','CFG-2','After CFG-2: research courses only','Doctor of Philosophy (Health)',h_links(i));
  perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('C06','negative','config','CFG-2','The next page reading does not put the coursework links back','Doctor of Philosophy (Health)',h_links(i));

  ---------------- C. the year rule of Course details (public.portal_course_scholarships_v1 after PR-D D2)
  i := h_award('Y next', null, null, 'Semester 1, '||n); perform h_map(i,'Master of Nursing');
  insert into h_r values ('Y01','positive','year','control','Award for N, course starts in N','listed',h_shown(i,'Master of Nursing'));
  i := h_award('Y pair', null, null, n||' or '||(n+1)); perform h_map(i,'Master of Later Intake'); perform h_map(i,'Master of Nursing');
  insert into h_r values ('Y02','positive','year','REQ-5','Award for N or N+1, course starts in N+1 only','listed',h_shown(i,'Master of Later Intake'));
  insert into h_r values ('Y03','positive','year','control','Same award, course starts in N','listed',h_shown(i,'Master of Nursing'));
  i := h_award('Y range', null, null, 'Trimester 3, '||(t-1)||' to '||n); perform h_map(i,'Master of Nursing'); perform h_map(i,'Master of Later Intake');
  insert into h_r values ('Y04','positive','year','REQ-5','Award for a range ending in N (label form stored by s1333), course starts in N','listed',h_shown(i,'Master of Nursing'));
  insert into h_r values ('Y05','negative','year','REQ-5','Same award, course starts after the range','hidden',h_shown(i,'Master of Later Intake'));
  i := h_award('Example International Scholarship Flagship', null, t); perform h_map(i,'Master of Nursing'); perform h_map(i,'Master of Business'); perform h_map(i,'Master of No Dates');
  insert into h_r values ('Y06','positive','year','REQ-6','Award labelled T, no edition for N, course starts in N only (Platform Admin decision 9 Dec)','listed, marked '||t,h_shown(i,'Master of Nursing'));
  insert into h_r values ('Y07','positive','year','control','Same award, course that still has a T intake','listed, marked '||t,h_shown(i,'Master of Business'));
  insert into h_r values ('Y08','positive','year','control','Same award, course with no dated intake','listed, marked '||t,h_shown(i,'Master of No Dates'));
  i := h_award('Two Editions Award', null, t); i2 := h_award('Two Editions Award', null, n); perform h_map(i,'Master of Nursing'); perform h_map(i2,'Master of Nursing');
  insert into h_r values ('Y09','negative','year','REQ-6','An edition for N is published: the T edition stays hidden','hidden',h_shown(i,'Master of Nursing'));
  insert into h_r values ('Y10','positive','year','REQ-6','... and the N edition is listed','listed',h_shown(i2,'Master of Nursing'));
  i := h_award('Old Award', null, t-2); perform h_map(i,'Master of Nursing');
  insert into h_r values ('Y11','negative','year','REQ-6','Award more than one year old stays hidden','hidden',h_shown(i,'Master of Nursing'));
  i := h_award('No Year Award', null); perform h_map(i,'Master of Nursing');
  insert into h_r values ('Y12','positive','year','control','Award that states no year','listed',h_shown(i,'Master of Nursing'));
  -- a fresh reading for N replaces an old label
  i := h_award('Refreshed Award', h_facts('["postgraduate_coursework"]','[]','postgraduate', jsonb_build_object('dates','{}'::jsonb,'study_start',jsonb_build_object('label','Semester 1, '||n))), t, 'Semester 1, '||t); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('Y13','positive','year','control','A re-read page that states N moves the award to N','listed',h_shown(i,'Master of Nursing'));
  i := h_award('Evergreen Award', h_facts('["postgraduate_coursework"]','[]','postgraduate', '{"dates":{}}'), t); perform security.scholarship_sweep_apply_v1(i);
  insert into h_r values ('Y14','observed','year','REQ-7','A re-read page that states no year leaves the imported academic_year (no page reader writes or clears it)',t::text,(select academic_year::text from scholarship.scholarships where id=i));

  -- the same function with only its clock set to 1 January of N
  execute replace(replace(pg_get_functiondef('public.portal_course_scholarships_v1(uuid)'::regprocedure), 'portal_course_scholarships_v1', 'h_at_new_year'), 'now()', quote_literal(n||'-01-01 09:00+11')||'::timestamptz');
  i := h_id('s:Example International Scholarship Flagship'||t);
  insert into h_r values ('Y15','observed','year','REQ-6','On 1 January of N: the award labelled T, course with no dated intake (listed today, Y08)','listed, marked '||t,
    (select coalesce((select 'listed, marked '||(x->>'year') from jsonb_array_elements(public.h_at_new_year(h_id('c:Master of No Dates'))->'items') x where (x->>'id')::uuid = i), 'hidden')));
  i := h_id('s:Y nextSemester 1, '||n);
  insert into h_r values ('Y16','observed','year','REQ-9','On 1 January of N: the current award for N is marked as an earlier edition (reporting year becomes N + 1)','earlier_year = false',
    (select 'earlier_year = '||(x->>'earlier_year') from jsonb_array_elements(public.h_at_new_year(h_id('c:Master of Nursing'))->'items') x where (x->>'id')::uuid = i));

  ---------------- E. what the course list sends for one award
  i := h_award('Example Access Award', null); perform h_map(i,'Master of Nursing'); update scholarship.scholarships set nationalities = '{VN}', award_duration_basis = 'first_year' where id = i;
  insert into h_r select 'E01','negative','payload','REQ-10','An award limited to one nationality says so in the course list','nationalities sent', case when x ? 'nationalities' then 'nationalities sent' else 'nationalities not sent' end from jsonb_array_elements(public.portal_course_scholarships_v1(h_id('c:Master of Nursing'))->'items') x where (x->>'id')::uuid = i;
  insert into h_r select 'E02','positive','payload','REQ-10','How long the award is paid is sent','award_duration_basis sent', case when x ? 'award_duration_basis' then 'award_duration_basis sent' else 'award_duration_basis not sent' end from jsonb_array_elements(public.portal_course_scholarships_v1(h_id('c:Master of Nursing'))->'items') x where (x->>'id')::uuid = i;
  i := h_award('Example Round Award', null); perform h_map(i,'Master of Nursing'); update scholarship.scholarships set application_close_date = make_date(t,1,4), application_open_date = make_date(n,12,1) where id = i;
  insert into h_r select 'E03','negative','dates','REQ-11','Closing date has passed and the stored opening date is later than it: not shown as "Opens later" beside the old closing date','not opens_later', case when x->>'status' = 'opens_later' then 'opens_later' else 'not opens_later' end from jsonb_array_elements(public.portal_course_scholarships_v1(h_id('c:Master of Nursing'))->'items') x where (x->>'id')::uuid = i;
  i := h_award('Example Open Award', null); perform h_map(i,'Master of Nursing'); update scholarship.scholarships set application_close_date = make_date(n,12,1), application_open_date = make_date(t,1,4) where id = i;
  insert into h_r select 'E04','positive','dates','control','Open round','open_now', x->>'status' from jsonb_array_elements(public.portal_course_scholarships_v1(h_id('c:Master of Nursing'))->'items') x where (x->>'id')::uuid = i;

  ---------------- D. page-kind rule used at publication
  insert into h_r values ('P01','negative','page','REQ-8','A blog article is not a scholarship page','refused',case when security.scholarship_page_kind_v1('https://www.example.edu.au/study/blog/how-an-international-scholarship-changed-my-life') is null then 'accepted' else 'refused' end);
  insert into h_r values ('P02','negative','page','REQ-8','A story article is not a scholarship page','refused',case when security.scholarship_page_kind_v1('https://www.example.edu.au/stories/scholarship-recipient-maria') is null then 'accepted' else 'refused' end);
  insert into h_r values ('P03','negative','page','control','A news item is refused','refused',case when security.scholarship_page_kind_v1('https://www.example.edu.au/news/2026/international-scholarship') is null then 'accepted' else 'refused' end);
  insert into h_r values ('P04','positive','page','control','A scholarship page is accepted','accepted',case when security.scholarship_page_kind_v1('https://www.example.edu.au/scholarships/international-merit') is null then 'accepted' else 'refused' end);
  -- the candidate skip rule (pipeline.scholarship_skip_rules): a rule added on the screen takes the column's default "unless" wording
  insert into h_r values ('P05','observed','page','REQ-8','CFG: an article address rule added through the existing screen route','skipped',
    case when 'https://www.example.edu.au/study/blog/how-an-international-scholarship-changed-my-life' ~* '/(blog|stories|articles)/' and 'https://www.example.edu.au/study/blog/how-an-international-scholarship-changed-my-life' !~* '(scholarship|bursar|stipend|grant)' then 'skipped' else 'not skipped' end);
end $t$;
\pset format csv
select id, kind, area, requirement, what, expected, actual, case when kind = 'observed' then 'OBSERVED' when expected = actual then 'PASS' else 'FAIL' end as result from h_r order by area, id;
