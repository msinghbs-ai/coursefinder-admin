select c.id,c.course_code,c.canonical_title,l.schedule_key, r.provider_cricos,l.evidence_id,l.content_hash,
 ((select array_agg(s) from regexp_split_to_table(l.txt,E'\n') s where s ilike '%2027%'))[:4] as header,
 exists(select from catalogue.course_fees f where f.course_id=c.id and f.fee_year>=2027 and f.status='active' and f.audience='international' and f.fee_type='provider_current_tuition') newer,
 security.field_closure_held_v1(c.id,'fees') held,exists(select from pipeline.layer4_review_items ri where ri.entity_id=c.id and ri.status='pending' and ri.field_code~*'fee|tuition') pending,
 security.d74_write_stop_v1(c.provider_id,'fees',2027) stopper,security.engine_pick_ok_v1(c.provider_id) allowed,
 (select q.validator_md5 from pipeline.pilot_write_validator_qualifications q where q.verdict='pass' order by q.id desc limit 1)=security.pilot_write_validator_md5_v1() validator,
 (select array_agg(s.url) from catalogue.course_links s where s.course_id=c.id and s.link_type='official_course' and s.status='active') links
 from catalogue.courses c cross join lateral security.field_closure_year_lists_v1(c.provider_id,2027) l join pipeline.fee_schedule_registrations r on r.schedule_key=l.schedule_key where c.course_code in ('117609F','084896D') and c.lifecycle_status='active' and c.open_to_international;
