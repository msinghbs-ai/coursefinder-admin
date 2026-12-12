-- SELECT only. Confirm the current course code against the frozen 19 and the stored text.
-- A missing binding, different target, new evidence or failed binding test is still a hold.
with frozen (course_id,evidence_id,expected) as (values
 ('ce2bbfb9-dcc4-42fe-b890-bbe0f9871ff0'::uuid,'0e7c2fac-ac7f-4aaa-a958-873465af7ffe'::uuid,'085948M'),
 ('f74e647d-2dc9-41af-b18f-558ec024179d'::uuid,'15b0a8d7-e60c-4d11-884b-bf6db91da53e'::uuid,'085097E'),
 ('9349dcb2-f343-4725-b8ce-9e26044bb937'::uuid,'24a098cb-57ff-4ae3-afc1-c1fe97c0c757'::uuid,'094596M'),
 ('9a7a4b60-b618-4fbb-a90f-11e35ea7bc76'::uuid,'2e4c4968-3c17-42f0-91ba-17bd6faa572a'::uuid,'085102B'),
 ('e16f3dd4-7914-4eda-ad28-0e5dde4c5e16'::uuid,'30b01f96-8800-4264-b070-ddcdbf3e28fd'::uuid,'055856G'),
 ('38631953-4095-41bc-9b45-79cc4c739766'::uuid,'70127712-6718-48de-8541-f93d50ae0c20'::uuid,'049598E'),
 ('67d51b29-b42e-4b27-8e20-306f0524bcb5'::uuid,'731dae26-a353-4cde-90b1-3a4dc8d509cc'::uuid,'023188D'),
 ('f08dfd0f-8ebd-4ee3-8321-b4ec4cbea8c2'::uuid,'749d1f09-8f1a-4cfb-8362-13a635003cfc'::uuid,'096334F'),
 ('f90b5eb0-d473-419c-a5ff-b4a333335e55'::uuid,'8f99813f-ec66-4ddb-9f74-20bda72fb2d8'::uuid,'031145D'),
 ('658e7802-3c48-4824-b776-9a4ffa680f12'::uuid,'9378e5ea-ec7b-40b0-9e50-acaab6699054'::uuid,'061121G'),
 ('b61a1b38-09f8-4e3f-8b0b-52ee2dbf8d7b'::uuid,'a893e097-39f8-49df-824a-48ce6ab7197d'::uuid,'121749D'),
 ('e504cb99-8047-46da-9a0c-51aabcd99b17'::uuid,'b25c6377-b1a2-4037-be6d-12e777b46cc1'::uuid,'072809G'),
 ('24b2908d-99c9-4f06-bb18-0d703b6f53d5'::uuid,'bc147149-3936-44eb-8aaa-b23654e14d06'::uuid,'068099M'),
 ('bb50384a-ac37-42b2-97d8-7175ad431f1b'::uuid,'bdaa8a9b-4dc2-4c03-9aa2-5b53394df9b8'::uuid,'104600M'),
 ('57f2d5aa-ea67-4c79-9358-22b84bd02dd8'::uuid,'c0163d27-6a45-4e78-bc68-79f51292f9fc'::uuid,'023190K'),
 ('49dade51-0013-4347-8bc4-33838408423c'::uuid,'cdef5af9-20a0-473a-9d7f-9ddfc46faa15'::uuid,'061634E'),
 ('8277e76d-8adc-4f95-abeb-90a5b4a013c8'::uuid,'d3952007-9bf0-4249-885a-2fa2065f8d31'::uuid,'040953G'),
 ('4fc8fc78-620b-4e82-8325-08aef65f7054'::uuid,'f1996277-230e-4dde-bb85-a57f102590a7'::uuid,'085951E'),
 ('d351b33d-f7ef-4187-8b01-9a7b2d4244b2'::uuid,'f689e77d-d36e-4307-bb38-f863dbdd5b5d'::uuid,'073305A')
), compared as (
select f.*,c.course_code,c.canonical_title, (regexp_match(t.txt,'CRICOS code:[[:space:]]*([0-9]{6}[A-Z]|[0-9]{7})\M','i'))[1] printed
from frozen f left join catalogue.courses c on c.id=f.course_id and c.provider_id='de6d32b0-f91b-4dd0-a3da-a542f1aba5f2'
left join pipeline.evidence_artifacts e on e.id=f.evidence_id
left join lateral (select j.output->>'text' txt from pipeline.reader_job_results j where j.evidence_id=e.id and j.evidence_sha256=e.content_hash and j.route='page_text_v1' and j.status='ok' order by j.recorded_at desc limit 1) t on true
) select *,coalesce(course_code=printed and expected=printed,false) matched from compared order by course_id;

-- Recheck the two Sydney samples independent of the currently selected course-page binding.
with frozen (course_id,evidence_id) as (values
 ('1cffbfd1-1b33-452c-8cf8-13456cc3664f'::uuid,'319e662b-1585-4553-b9d4-3462c5291df5'::uuid),
 ('f3d9ada3-05c1-413a-9c0b-449d23b537f2'::uuid,'0f84dfc0-ce28-4350-93bb-31018c79fe3a'::uuid)
), compared as (
 select c.canonical_title,f.*,c.course_code,cp.evidence_id as current_binding,e.content_hash,
   (regexp_match(t.txt,'CRICOS:[[:space:]]*([0-9]{6}[A-Z]|[0-9]{7})\M','i'))[1] printed
 from frozen f left join catalogue.courses c on c.id=f.course_id and c.provider_id='68022bdf-43e8-44b3-ac14-e9eed9f71e83'
 left join pipeline.coverage_course_pages cp on cp.course_id=f.course_id
 left join pipeline.evidence_artifacts e on e.id=f.evidence_id
 left join lateral (select j.output->>'text' txt from pipeline.reader_job_results j where j.evidence_id=e.id and j.evidence_sha256=e.content_hash and j.route='page_text_v1' and j.status='ok' order by j.recorded_at desc limit 1) t on true
) select *,coalesce(printed=course_code and current_binding=evidence_id,false) as identity_and_binding_match from compared order by course_id;
