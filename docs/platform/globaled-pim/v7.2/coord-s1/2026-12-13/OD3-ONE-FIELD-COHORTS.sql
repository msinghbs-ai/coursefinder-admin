-- COORD-S1 · OD3 one-field cohorts with readiness buckets (read-only). 53 providers (university + university_college), AU.
-- Buckets (Platform Admin ranking, 13 Dec 12:21):
--  1 stored evidence ready: latest fields_v1 reading of the course's stored cycle page has the 2027 value, AND that page prints exactly
--    one CRICOS code equal to the course's own (pipeline.page_cricos_index.single_code), AND no ledger outcome yet. (Corrected 13 Dec 16:40,
--    PC-OD3-20261213-02: an overlap with a sibling's or another course's page is not evidence for this course.)
--  7 binding: the value was read from a page not proven to be this course's own (sibling-shared, other course, or not indexed). Not ready.
--    Goes to course binding (the course's own page), never to admission.
--  2 extracted, needs verification: ledger 'held' for a value check (year unproved or in conflict, level band, validator differs, AUD not in quote, range, international view unproved)
--  3 official fee schedule (fees) / approved 2027 calendar (intakes) available, or ledger RULE_B_APPROVED_CALENDAR_REQUIRED
--  6 evidenced absence: ledger outcome absent_on_page or no_page (and no schedule or calendar)
--  4 configuration: reader found nothing (no match, no pattern, not international view, no page year), no buildable view, view fails on host, or stored page read with nothing recorded
--  5 acquisition: no stored page, or the capture failed its vet (international marker missing, variant mismatch)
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
  from c),
one as materialized (
  select f.*, case when not has_fee then 'fees' when not has_intake then 'intakes' else 'link' end missing
  from f where open_to_international is true
    and (has_link::int + has_fee::int + has_intake::int) = 2),
ev as materialized (
  select o.id course_id, s.evidence_id,
         (select r.output from pipeline.reader_job_results r where r.evidence_id = s.evidence_id and r.route = 'fields_v1'
           order by r.recorded_at desc limit 1) out,
         exists (select 1 from pipeline.page_cricos_index pi where pi.evidence_id = s.evidence_id
                   and pi.single_code is not null and upper(pi.single_code) = o.own_code) own_page
  from one o left join pipeline.course_page_cycle_state s on s.course_id = o.id),
led as materialized (
  select l.course_id, l.field, l.outcome,
    case when l.outcome <> 'held' then null
         when split_part(coalesce(l.held_reasons[1], ''), ':', 1) in ('TARGET_YEAR_UNPROVED', 'READER_YEAR_CONFLICT', 'NATIVE_FEE_ROW_CONFLICT_OR_KEY_MISSING',
              'FEE_OUTSIDE_LEVEL_BAND', 'FEE_LEVEL_BAND_MISSING', 'VALIDATOR_VALUE_DIFFERS', 'AUD_VALUE_NOT_IN_QUOTE', 'READER_FEE_RANGE',
              'INTERNATIONAL_VIEW_UNPROVED') then 'verify'
         when split_part(coalesce(l.held_reasons[1], ''), ':', 1) = 'RULE_B_APPROVED_CALENDAR_REQUIRED' then 'calendar'
         when split_part(coalesce(l.held_reasons[1], ''), ':', 1) in ('CAPTURE_INTL_MARKER_MISSING', 'CAPTURE_VARIANT_MISMATCH') then 'capture'
         else 'config' end rc
  from pipeline.field_check_ledger l join one o on o.id = l.course_id and l.field = o.missing
  where l.reporting_year = 2027),
fsr as (select distinct upper(provider_cricos) cricos from pipeline.fee_schedule_registrations
        where state = 'active' and not capture_only and fee_year = 2027),
cal as (select distinct provider_id from pipeline.calendar_qualify_decisions
        where verdict = 'approved' and withdrawn_at is null and edition_year = 2027),
b as (
  select o.id, o.provider_id, prov.display_name, prov.ptype, o.missing,
    case
      when led.outcome is null and ev.own_page and (
             (o.missing = 'fees' and (ev.out -> 'fee' ->> 'year') = '2027' and (ev.out -> 'fee' ->> 'amount') is not null)
          or (o.missing = 'intakes' and exists (select 1 from jsonb_array_elements(case when jsonb_typeof(ev.out -> 'intakes') = 'array' then ev.out -> 'intakes' else '[]'::jsonb end) i
                                              where i ->> 'year' = '2027' and i ->> 'date' is not null))) then 1
      when led.rc = 'verify' then 2
      when o.missing = 'fees' and fsr.cricos is not null then 3
      when o.missing = 'intakes' and (cal.provider_id is not null or led.rc = 'calendar') then 3
      when led.outcome in ('absent_on_page', 'no_page') then 6
      when not coalesce(ev.own_page, false) and (
             (o.missing = 'fees' and (ev.out -> 'fee' ->> 'year') = '2027' and (ev.out -> 'fee' ->> 'amount') is not null)
          or (o.missing = 'intakes' and exists (select 1 from jsonb_array_elements(case when jsonb_typeof(ev.out -> 'intakes') = 'array' then ev.out -> 'intakes' else '[]'::jsonb end) i
                                              where i ->> 'year' = '2027' and i ->> 'date' is not null))) then 7
      when led.rc = 'capture' then 5
      when led.rc = 'config' then 4
      when o.missing in ('fees', 'intakes') and ev.evidence_id is not null then 4
      when o.missing in ('fees', 'intakes') then 5
      else 4 end bucket
  from one o join prov on prov.id = o.provider_id
  left join ev on ev.course_id = o.id
  left join led on led.course_id = o.id and led.field = o.missing
  left join fsr on fsr.cricos = prov.cricos
  left join cal on cal.provider_id = o.provider_id)
select display_name, ptype, missing, count(*) n,
       count(*) filter (where bucket = 1) b1_ready, count(*) filter (where bucket = 2) b2_verify,
       count(*) filter (where bucket = 3) b3_schedule_or_calendar, count(*) filter (where bucket = 4) b4_config,
       count(*) filter (where bucket = 5) b5_acquire, count(*) filter (where bucket = 6) b6_absent,
       count(*) filter (where bucket = 7) b7_binding
from b group by grouping sets ((display_name, ptype, missing), (missing), ())
order by (display_name is null) desc, missing, count(*) filter (where bucket in (1, 2, 3)) desc, n desc
