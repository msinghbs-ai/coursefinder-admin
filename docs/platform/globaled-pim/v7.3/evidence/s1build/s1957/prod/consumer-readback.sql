-- Production consumer read-back (read-only). For every written queue key (or the keys listed in :keys), compares the receipt, the stored
-- catalogue row, and the same course as Website v3 and Zoho v3 return it: public.website_v3_course and public.zoho_v3_course, the functions
-- the website-api-v3 and zoho-api-v3 edge functions call after signing in. This is the database half of the read-back; the signed HTTP half
-- needs the approved read-only consumer path (not yet in place).
with w as (
  select i.id key, i.field, i.reporting_year yr, c.course_code, e.id receipt, e.detail r
    from pipeline.admit_ready_items i join catalogue.courses c on c.id = i.course_id
    join pipeline.admin_control_events e on e.id = (i.receipt_ids)[array_length(i.receipt_ids, 1)]
   where i.state = 'written' and (nullif(:'keys', '') is null or i.id = any (string_to_array(:'keys', ',')::bigint[]))
), v as (
  select w.*, public.website_v3_course(w.course_code)::jsonb web, public.zoho_v3_course(w.course_code, null)::jsonb zoho from w
)
select key, field, course_code, receipt,
  coalesce(r->'after'->>'amount', r->'after'->>'start_date') receipt_value,
  case when field = 'fees' then (select f.amount::text from catalogue.course_fees f where f.id = (r->>'row_id')::uuid and f.status = 'active')
       else (select x.start_date::text from catalogue.course_intakes x where x.id = (r->>'row_id')::uuid and x.status = 'active') end stored,
  case when field = 'fees' then (web->'item'->'tuition'->>'amount')::numeric = (r->'after'->>'amount')::numeric
       else web->'item'->'intakes' @> jsonb_build_array(jsonb_build_object('start_date', r->'after'->>'start_date')) end website_v3_equal,
  case when field = 'fees' then (zoho->'item'->'tuition'->>'amount')::numeric = (r->'after'->>'amount')::numeric
       else zoho->'item'->'intakes' @> jsonb_build_array(jsonb_build_object('start_date', r->'after'->>'start_date')) end zoho_v3_equal,
  web->'item'->'tuition'->>'source' website_tuition_source
from v order by key;
