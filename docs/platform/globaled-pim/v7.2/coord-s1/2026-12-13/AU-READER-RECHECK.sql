-- PC-OD3-20261213-06. Project fxcwkweaxjtknorudmwp only. Read-only, run each SELECT separately.
-- Evidence at the same hash and position is essential. Do not credit another course.
-- Dates use Australia/Sydney or Australia/Melbourne where marked. Both are AEDT on 13 December.

-- 1. Cohort and digest, with active international scope
with prov as (
  select p.id, p.display_name, pt.code ptype, upper(split_part(p.stable_key, ':', 3)) cricos
  from catalogue.providers p join ref.provider_types pt on pt.id = p.provider_type_id
  join ref.countries co on co.id = p.country_id
  where co.iso_alpha2 = 'AU' and pt.code in ('university', 'university_college') and p.lifecycle_status = 'active'),
c as (select c.id, c.provider_id, c.open_to_international, upper(split_part(c.stable_key, ':', 4)) own_code from catalogue.courses c join prov on prov.id = c.provider_id where c.lifecycle_status = 'active'),
f as materialized (
  select c.*,
    exists (select 1 from catalogue.course_links x where x.course_id = c.id and x.link_type = 'official_course' and x.status = 'active'
            and (x.audience = 'international' or x.audience is null) and x.url ~* '^https?://'
            and (x.valid_from is null or x.valid_from <= current_date) and (x.valid_to is null or x.valid_to >= current_date)) has_link,
    exists (select 1 from catalogue.course_fees x where x.course_id = c.id and x.status = 'active' and x.fee_type = 'provider_current_tuition'
            and x.audience = 'international' and x.fee_year = 2027 and x.amount > 0 and x.currency_code = 'AUD'
            and x.basis is not null and x.evidence_id is not null) has_fee,
    exists (select 1 from catalogue.course_intakes x where x.course_id = c.id and x.status = 'active' and x.intake_year = 2027
            and x.start_date >= date '2027-01-01' and x.start_date < date '2028-01-01' and x.evidence_id is not null) has_intake
  from c)
select now() at time zone 'Australia/Melbourne' ts, f.provider_id,p.display_name, count(*) courses,count(*) filter(where has_link) links,count(*)filter(where has_fee) fees,count(*)filter(where has_intake) intakes,count(*)filter(where has_link and has_fee and has_intake) complete, count(*)filter(where has_link::int+has_fee::int+has_intake::int=2) one_short,md5(string_agg(f.id::text||f.has_link::int::text||f.has_fee::int::text||f.has_intake::int::text,',' order by f.id)) signature
from f join prov p on p.id=f.provider_id where open_to_international is true group by 1,2,3;

-- 2. Current academic entry sweep blockers
select c.course_code, g.status, g.evidence_id,security.pipeline_num_v1('aer_section.sweep_on',1) sweep_on,security.maintenance_hold_v1() held, (select count(*) from pipeline.manual_locks l where l.entity='course' and l.entity_id=c.id and l.field in ('entry_requirements','all')) locks,(select count(*) from pipeline.layer4_review_items r where r.entity_type='course' and r.entity_id=c.id and r.field_code='course_entry_first_read' and r.status='pending') pending,(select count(*) from pipeline.aer_section_reads d where d.course_id=g.course_id and d.evidence_id=g.evidence_id) prev_reads,(select max(sent_at) from pipeline.aer_section_sweep_calls) latest_sweep from catalogue.courses c left join pipeline.coverage_course_pages g on g.course_id=c.id where c.course_code in ('085622M','0101340');

-- 3. Effective heading rules
select security.reader_rule_v1('9cc8ef21-52ec-4c18-849a-598ba1072459','aer','heading_sections',null) as fed, security.reader_rule_v1('bac82321-ded7-4e10-a71d-b18f3ae4d1c7','aer','heading_sections',null) as vu;

-- 4. Fixture validation only. The isolated rules must never replace the full provider list
with input(label,provider_id,rule) as (values ('fed','9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid,'["start=Admission criteria","start_prefix=Admission criteria for applicants with","stop=English language requirements","stop=How to apply","kind:work_experience=experience","kind:prior_qualification=bachelor degree","kind:prior_qualification=VET qualification","skip=IELTS","audience=all"]'::jsonb),
('vu','bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid,'["start=Entry requirements","start=Admission criteria","stop=Credit for skills","stop=English language requirements","stop=How to apply","stop=Special entry programs","or=OR","and=PLUS","kind:work_experience=work experience","kind:prior_qualification=bachelor degree","kind:prior_qualification=graduate certificate","skip=does not guarantee","skip=IELTS","skip=TOEFL","skip=PTE:","skip=ISPLR","audience=all"]'::jsonb),
('fed_trial','9cc8ef21-52ec-4c18-849a-598ba1072459'::uuid,'["start=EQ4","stop=Domestic students","stop=How to apply","kind:prior_qualification=International students : A three or four years bachelor","audience=international","max_lines=4"]'::jsonb),
('vu_trial','bac82321-ded7-4e10-a71d-b18f3ae4d1c7'::uuid,'["start=Admission criteria","stop=Applicants with a Bachelor","stop=Additional information","stop=Credit & Entry pathways","kind:prior_qualification=Completion of an Australian Bachelor degree (or equivalent)","audience=international","max_lines=4"]'::jsonb)) select label,md5(rule::text) hash,security.reader_rule_check_v1('aer','heading_sections',rule,provider_id) checked,security.aer_heading_section_mapping_v1(rule) mapping,security.aer_heading_section_problem_v1(security.aer_heading_section_mapping_v1(rule)) problem from input;

-- 5. Guarded calendar patch simulation. Zero rows means the base changed
with src as (select mapping b,jsonb_set(jsonb_set(mapping,'{calendar,sources}','{"Semester 1":"https://www.jcu.edu.au/__data/assets/pdf_file/0003/2344800/Semester-1-2027-Academic-Calendars.pdf","Semester 2":"https://www.jcu.edu.au/__data/assets/pdf_file/0004/2344801/Semester-2-2027-Academic-Calendars.pdf","Trimester 1":"https://www.jcu.edu.au/__data/assets/pdf_file/0006/2344803/Trimesters-2027-Academic-Calendars.pdf","Trimester 2":"https://www.jcu.edu.au/__data/assets/pdf_file/0006/2344803/Trimesters-2027-Academic-Calendars.pdf","Trimester 3":"https://www.jcu.edu.au/__data/assets/pdf_file/0006/2344803/Trimesters-2027-Academic-Calendars.pdf"}'::jsonb),'{calendar,pending}',to_jsonb('HELD. Recheck source scope, full date proof and calendar approval before use. No course dates inferred.'::text)) n from pipeline.uni_adapter_mapping_versions where provider_id='fe6af182-f5ca-4a3c-bfb4-b0773ff1b113' and version=19 and state='active' and md5(mapping::text)='58869a68e3b84215db337755992201ca') select md5(b::text) before,md5(n::text) after,security.uni_adapter_mapping_check_v1(n) checked,(b#-'{calendar,sources}'#-'{calendar,pending}')=(n#-'{calendar,sources}'#-'{calendar,pending}') unrelated_unchanged from src;

-- 6. Independent calendar reference check only. No admission authorised
-- Read-only layout test. Pair each known event with its nearest preceding printed
-- month heading for review. Never join separate lines to invent a source quotation.
-- The final expression tests only the actual event line with the existing validator.
with fixtures(eid,period,dt) as (
  values ('15af8427-91c6-433b-87a2-4330ba08034f'::uuid,'Semester 1',date '2027-02-22'),
         ('0d0cea7f-3255-4c53-9f40-d5c889af7ea5','Semester 2','2027-07-26'),
         ('83fa2990-a058-4b95-96b4-ad7819764537','Trimester 1','2027-02-15'),
         ('83fa2990-a058-4b95-96b4-ad7819764537','Trimester 2','2027-05-31'),
         ('83fa2990-a058-4b95-96b4-ad7819764537','Trimester 3','2027-09-13')
), src as (
  select a.*,r.txt from fixtures a join pipeline.evidence_artifacts e on e.id=a.eid
    join lateral (select x.output->>'text' txt from pipeline.reader_job_item_results x
         where x.evidence_id=e.id and x.evidence_sha256=e.content_hash
           and x.route='page_text_v1' and x.status='ok' order by x.recorded_at desc limit 1) r on true
), lines as (
  select eid,period,dt,n,t from src cross join lateral
    regexp_split_to_table(txt,E'\n') with ordinality l(t,n)
), hits as (
  select l.*, (select max(n) from lines h where h.eid=l.eid and h.period=l.period and h.n<l.n
       and btrim(h.t) ~* '^[a-z]+ 20[0-9]{2}$') heading_n
  from lines l where btrim(l.t) = 'MON '||to_char(l.dt,'DD')||' '||l.period||' begins'
)
select h.period, h.dt as reference_date, h.heading_n, h.n as start_n,
       lower(btrim(m.t))=lower(to_char(h.dt,'FMMonth YYYY')) as month_year_matches,
       security.calendar_gap_periods_v1(s.txt,jsonb_build_array(jsonb_build_object(
         'period',h.period,'date',h.dt,'quote',h.t)),2027)->>'reason' as event_line_only
  from hits h join src s on s.eid=h.eid and s.period=h.period
  left join lines m on m.eid=h.eid and m.period=h.period and m.n=h.heading_n
 order by h.dt;

-- 7. Queue. Counts are attempts and item receipts across the route
-- 25. s1944 fast path, since launch. These are scheduler attempts, not database admissions.
-- Live queue totals include historical backfill. The proof timestamp predates queue entry for backfill.
select now() at time zone 'Australia/Melbourne' measured,
       (select count(*) from pipeline.admit_ready_runs) runs,
       (select sum(jobs) from pipeline.admit_ready_runs) job_attempts,
       (select sum(claimed) from pipeline.admit_ready_runs) item_attempts,
       count(distinct (provider_id, job_id, field)) filter (where attempts > 0) distinct_job_fields,
       count(*) filter (where attempts > 0) distinct_tried,
       sum(greatest(attempts - 1, 0)) repeat_attempts,
       count(*) filter (where attempts > 0 and field <> 'intakes') non_intake_tried,
       count(*) filter (where attempts > 0 and not backfilled) attempted_new,
       count(*) filter (where state = 'ready' and not backfilled) fresh_ready,
       count(receipt_id) item_receipts, count(distinct receipt_id) unique_receipts,
       count(*) filter (where source = 'proved_row' and receipt_id is not null
                        and row_number is distinct from ordinal) wrong_ordinal
  from pipeline.admit_ready_items;

-- 8. Selected timestamps after merge. These are not first-ever selections
select now() at time zone 'Australia/Melbourne' measured,field,count(*) filter (where selected_at>=timestamptz '2026-12-13 20:18:48+11') first_picks,count(distinct receipt_id) receipts,count(*) filter(where receipt_id is not null and field='intakes' and row_number is distinct from ordinal) bad from pipeline.admit_ready_items group by field;

-- 9. Missing row trace. Split different CRICOS, unresolved identity and missing same-job ordinal
with target as materialized (select i.*,pr.value->>'date' as dt,pr.portable, pr.why,pr.evidence_sha256 from pipeline.admit_ready_items i join pipeline.d74_proved_rows pr on i.source='proved_row' and i.source_row_id=pr.id where i.reason='NO_ROW_OFFERED'), dets as (
select t.id,c.course_code c, t.ordinal, t.dt, t.job_id,t.evidence_id,t.course_id, t.evidence_id=cp.evidence_id as bound, cp.status as binding,
count(*) filter(where b.job_id=t.job_id and d.row_number=t.ordinal) as seen_job_pos,
count(*) filter(where b.job_id=t.job_id and d.row_number=t.ordinal and d.course_id is null) as null_job_pos,
count(*) filter(where b.job_id=t.job_id and d.row_number=t.ordinal and t.course_id=d.course_id) as same_job_pos,
string_agg(distinct d.reason,',' order by d.reason) filter(where b.job_id=t.job_id and d.row_number=t.ordinal) as reason,
string_agg(distinct coalesce(c2.course_code,'NULL'),',') filter(where b.job_id=t.job_id and d.row_number=t.ordinal) as prior_courses
from target t join catalogue.courses c on c.id=t.course_id left join pipeline.coverage_course_pages cp on cp.course_id=t.course_id
left join pipeline.d74_row_dispositions d on d.evidence_id=t.evidence_id and d.sha256=t.evidence_sha256
left join pipeline.d74_field_batches b on b.id=d.batch_id and b.field=t.field and b.provider_id=t.provider_id and b.reporting_year=t.reporting_year
left join catalogue.courses c2 on c2.id=d.course_id
group by 1,2,3,4,5,6,7,8,9)
select now() at time zone 'Australia/Melbourne' measured,d.c,d.ordinal,d.dt,d.bound,d.binding,d.seen_job_pos,d.null_job_pos,d.same_job_pos,d.reason,d.prior_courses,r.printed from dets d left join lateral (select string_agg(distinct nullif(i.output->>'cricos',''),',') as printed from pipeline.reader_job_item_results i where i.job_id=d.job_id and i.evidence_id=d.evidence_id and i.route='fields_v1' and i.status='ok') r on true order by d.c,d.ordinal;

-- 10. Examples of a misleading page association
select c.course_code,c.canonical_title,cp.status,cp.basis,cp.read_status,e.source_url, (select string_agg(distinct l.url,';') from catalogue.course_links l where l.course_id=c.id and l.link_type='official_course' and l.status='active') active,(select string_agg(distinct i.start_date::text,',') from catalogue.course_intakes i where i.course_id=c.id and i.intake_year=2027 and i.status='active' and i.evidence_id is not null) dates from catalogue.courses c left join pipeline.coverage_course_pages cp on cp.course_id=c.id left join pipeline.evidence_artifacts e on cp.evidence_id=e.id where c.course_code in ('085653D','108627A','003875B','110731E','084279G');

-- 11. Catalogue source gates on the fixed discrepancy set plus controls
with c as (select id,course_code c,provider_id from catalogue.courses where course_code in ('014002E','018941G','040992A','041034F','041105G','041113G','041144M','041159D','042034J','044779G','044792K','044801C','051237A','054066B','057369G','059714A','061012B','061013A','061591M','061593J','063546M','064013K','064020M','064562C','064831J','067904F','067913E','071442G','074195E','074199A','074452D','075674D','079492M','079498E','080224K','083030G','084080M','084731C','084733A','084734M','084736J','085662C','085665M','086124K','087773B','088189K','088190F','088191E','088712G','088714E','088716C','089201M','089203J','089205G','089210K','089211J','089212G','089215E','089386G','089429B','089438A','089442E','092783B','094541D','095723A','095724M','095774A','095799C','096601C','096602B','097540C','098472B','099346M','099363K','103728C','105744J','105990F','106080C','107229A','109090K','109098B','109243J','110869J','110871D','110873B','110875M','110876K','110879G','111250C','113137K','113851F','114981K','120235E','120236D','121178A','001058G','085793C','084896D','110742B','110743A','0100646','062139A','085212G','085611C','088661B','089465J','115403C','116438F','116471E','119893C','071581G','075219E','077997B','083309C','083312G','084111J','084869G','084878F','084880A','084881M','085260K','088599C','088782D','093862F','095830J','096487M','099055M','102921K','103253M','103254K','117293K','0101014','109133D','117609F')), records as (
 select c.c,'course_intake' as field, i.source_id from c join catalogue.course_intakes i on i.course_id=c.id where i.status='active' and i.intake_year=2027 and i.start_date>=date '2027-01-01' and i.start_date<date '2028-01-01' and i.evidence_id is not null
 union all select c.c,'official_course_url',l.source_id from c join catalogue.course_links l on l.course_id=c.id where l.link_type='official_course' and l.status='active' and (l.audience='international' or l.audience is null) and (l.valid_from is null or l.valid_from<=current_date) and (l.valid_to is null or l.valid_to>=current_date)
 union all select c.c,'provider_current_tuition',x.source_id from c join catalogue.course_fees x on x.course_id=c.id where x.status='active' and x.fee_type='provider_current_tuition' and x.audience='international' and x.fee_year=2027 and x.amount>0 and x.currency_code='AUD' and x.basis is not null and x.evidence_id is not null)
select r.c,field, bool_or(coalesce(g.gate_status='approved',false)) approved, count(distinct r.source_id) src, string_agg(distinct coalesce(g.gate_status,'NO_GATE'),',') statuses from records r left join search.enrichment_source_gates g on g.source_id=r.source_id and g.domain_code=r.field and g.projection_code='courses'
group by 1,2;
