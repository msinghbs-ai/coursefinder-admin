-- S2-Scholarship read request for Build-Validate: is a stored mark for winning the award or for keeping it? NOT RUN by S2-Scholarship. Reads only.
-- Published awards of the six universities behind the eight SCH-D rows (Build-UI claim), active academic minimums with their stored sentence.
select p.canonical_name as university, s.id as scholarship_id, s.name, cr.value_text as measure, cr.value_number, cr.value_json->>'scale' as scale, left(cr.human_text, 300) as stored_quote, cr.evidence_id
  from scholarship.criteria cr join scholarship.scholarships s on s.id = cr.scholarship_id join catalogue.providers p on p.id = s.provider_id
 where cr.status = 'active' and cr.criterion_type = 'academic_minimum' and s.lifecycle_status = 'active' and s.publication_status = 'published'
   and p.lifecycle_status = 'active' and p.canonical_name ~* '^(the )?(adelaide university|victoria university|la trobe university|university of tasmania|charles darwin university|university of notre dame)'
 order by 1, 3, 4 limit 200;
