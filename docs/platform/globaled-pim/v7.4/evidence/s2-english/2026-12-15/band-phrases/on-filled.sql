-- english.on_filled against a live row that has an overall score and no bands (the two proof functions as merged, unchanged)
truncate ref.english_tests, catalogue.course_english_requirements;
insert into ref.english_tests values (1,'IELTS'),(2,'PTE');
insert into catalogue.course_english_requirements(course_id, english_test_id, overall_score, component_scores) values
 ('00000000-0000-0000-0000-000000000001',1,6.5,null),('00000000-0000-0000-0000-000000000002',1,6.5,'{"listening":6,"reading":6,"writing":6,"speaking":6}'),('00000000-0000-0000-0000-000000000003',2,58,null);
with p as (select '{"listening":6,"reading":6,"writing":6,"speaking":6}'::jsonb b)
select 'row without bands, hold: '||security.d74_english_on_filled_v2('hold','00000000-0000-0000-0000-000000000001',6.5,b) from p union all
select 'row without bands, supersede_if_differs: '||security.d74_english_on_filled_v2('supersede_if_differs','00000000-0000-0000-0000-000000000001',6.5,b) from p union all
select 'row with the same bands, supersede_if_differs: '||security.d74_english_on_filled_v2('supersede_if_differs','00000000-0000-0000-0000-000000000002',6.5,b) from p union all
select 'only PTE live, IELTS proved, hold: '||security.d74_english_on_filled_v2('hold','00000000-0000-0000-0000-000000000003',6.5,b) from p union all
select 'only PTE live, IELTS proved, supersede_if_differs: '||security.d74_english_on_filled_v2('supersede_if_differs','00000000-0000-0000-0000-000000000003',6.5,b) from p union all
select 'PTE without bands, supersede_if_differs: '||security.d74_english_on_filled_test_v1('supersede_if_differs','00000000-0000-0000-0000-000000000003','PTE',58,b) from p;
