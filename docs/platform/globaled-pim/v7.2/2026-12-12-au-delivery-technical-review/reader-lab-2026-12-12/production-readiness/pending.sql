with courses as materialized (select c.id,c.provider_id pid,c.course_code as code,c.canonical_title title,coalesce(nullif(trim(p.display_name),''),p.canonical_name) as name
 from catalogue.courses c join catalogue.providers p on c.provider_id=p.id join ref.countries n on n.id=p.country_id join ref.provider_types pt on pt.id=p.provider_type_id
 where n.iso_alpha2='AU' and pt.code in ('university','university_college') and p.lifecycle_status='active' and c.lifecycle_status='active' and c.open_to_international),
 uni as materialized (select distinct pid,name from courses) , pending as materialized (
select c.name,c.pid,c.id as subject, c.code,i.id as item,i.field_code,security.aer_machine_check_v1(i.id) as verdict
from courses c join pipeline.layer4_review_items i on i.entity_id=c.id where i.entity_type='course' and i.status='pending' and i.field_code='course_entry_first_read'
union all
select u.name,u.pid,u.pid,null,i.id,i.field_code,security.aer_matrix_machine_check_v1(i.id)
from uni u join pipeline.layer4_review_items i on i.entity_id=u.pid where i.entity_type='provider' and i.status='pending' and i.field_code in ('entry_matrix_first_run','entry_matrix_change'))
select name,pid,item,field_code,code,verdict->>'ok' as passed,verdict->>'rule' as rule,left(verdict->>'reason',160) as reason from pending order by 1,4,3;
