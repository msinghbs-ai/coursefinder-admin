-- Reference for Engine-TypedCandidateAdmission (S2-Build-Reader, 16 Dec 2026). A DRAFT for S1-Build, not a migration. S1-Build owns the names, the text and the place.
-- Part 1. The four lists the typed reader needs are not reader rule keys yet, so security.reader_rule_set_v1 refuses them ("unknown reader rule"). These rows add them. They hold no value.
insert into pipeline.reader_rule_keys (field, rule_key, label, help, value_kind, allowed, min_items, unit, used_by, shown, sort, change_ref) values
  ('all', 'audience_patterns', 'Who a value is for', 'Entries "international=words" or "domestic=words" (PostgreSQL regular expressions, case ignored, \y for a word edge). Only a value proved international may be offered. Write the whole label, for example "international students".', 'regex_list', null, 1, 'patterns', 'typed-candidates.ts', true, 101, 'DRAFT'),
  ('fees', 'fee_role_patterns', 'What an amount is for', 'Entries "name=words". Only the name tuition may be a course fee; any other name (a deposit, a domestic price) is a hold that says which. "neutral" names column headings that say nothing.', 'regex_list', null, 1, 'patterns', 'typed-candidates.ts', true, 102, 'DRAFT'),
  ('intakes', 'date_role_patterns', 'What a date is for', 'Entries "name=words". Only the name commencement may date an intake; any other name (applications, orientation, an event) is a hold that says which. "neutral" names column headings that say nothing.', 'regex_list', null, 1, 'patterns', 'typed-candidates.ts', true, 103, 'DRAFT'),
  ('fees', 'currency_patterns', 'Which currency an amount is in', 'Entries "CODE=words", the code in capitals, for example the dollar sign the university prints. No entry found, or two codes, is a hold.', 'regex_list', null, 1, 'patterns', 'typed-candidates.ts', true, 104, 'DRAFT')
on conflict (field, rule_key) do nothing;

-- Part 2. The typed settings of one university for one job: settings.typed[provider] = typed_settings_v1(...)->'settings', only when 'ready' is true. p_mapping is the mapping the job
-- p_switched_on: true only when the platform's own list of qualified provider and field pairs names this one. Rule lists never switch a university on: security.reader_rule_v1 falls
-- back to the active mapping and then to the global rows, so four global lists alone would otherwise make every university ready (S3-Release-QA, Admin #3036). 'sources' says where each
-- list came from; at least the audience list and one meaning list must be the university's own (its row or its mapping).
-- sends for this university (the same jsonb as settings.mappings[provider]); it must be exactly the stored version named, so the record's digest can be checked again later.
create or replace function typed_settings_v1(p_provider uuid, p_mapping_id text, p_version int, p_stored jsonb, p_mapping jsonb, p_evidence_role text, p_switched_on boolean)
returns jsonb language sql stable set search_path = '' as $fn$
  with need(list, field, must) as (values ('audience_patterns', 'all', 'international'), ('fee_role_patterns', 'fees', 'tuition'), ('date_role_patterns', 'intakes', 'commencement'), ('currency_patterns', 'fees', null)),
  got as (select n.*, security.reader_rule_v1(p_provider, n.field, n.list, null) v,
            case when exists (select 1 from pipeline.reader_rules r where r.scope = 'provider' and r.provider_id = p_provider and r.field = n.field and r.rule_key = n.list and r.state = 'active') then 'provider'
                 when security.reader_rule_v1(p_provider, n.field, n.list, null) is distinct from security.reader_rule_v1(null, n.field, n.list, null) then 'mapping' else 'shared' end src from need n),
  entry as (select g.list, g.must, e.x, lower(btrim(split_part(e.x, '=', 1))) role, btrim(substr(e.x, strpos(e.x, '=') + 1)) pat
              from got g cross join lateral jsonb_array_elements_text(case when jsonb_typeof(g.v) = 'array' then g.v else '[]'::jsonb end) e(x)),
  stop(why) as (
    select 'this university and field are not switched on' where p_switched_on is distinct from true
    union all select g.list || ' is a shared list, not the university''s own' from got g where g.list = 'audience_patterns' and g.src = 'shared' and g.v is not null
    union all select 'no meaning list is the university''s own' where not exists (select 1 from got g where g.list in ('fee_role_patterns', 'date_role_patterns') and g.src <> 'shared') and exists (select 1 from got g where g.list in ('fee_role_patterns', 'date_role_patterns') and g.v is not null)
    union all select g.list || ' has no entry' from got g where not exists (select 1 from entry e where e.list = g.list)
    union all select e.list || ' entry is not name=words: ' || e.x from entry e where strpos(e.x, '=') < 2 or e.role !~ '^[a-z][a-z_]*$' or e.pat = ''
    union all select g.list || ' does not name ' || g.must from got g where g.must is not null and exists (select 1 from entry e where e.list = g.list) and not exists (select 1 from entry e where e.list = g.list and e.role = g.must)
    union all select e.list || ' uses \b, which is not a word edge here (use \y): ' || e.x from entry e where replace(e.pat, '\\', '') ~ '\\b'
    union all select 'the mapping sent is not the stored version' where p_mapping is null or p_stored is null or p_mapping is distinct from p_stored
    union all select 'the mapping or the page''s role is not named' where p_mapping_id is null or p_version is null or coalesce(btrim(p_evidence_role), '') = ''
  )
  select jsonb_build_object('ready', not exists (select 1 from stop), 'reasons', coalesce((select jsonb_agg(s.why order by s.why) from stop s), '[]'::jsonb),
    'sources', (select jsonb_object_agg(g.list, g.src) from got g),
    'settings', case when not exists (select 1 from stop) then jsonb_build_object('rules', (select jsonb_object_agg(g.list, g.v) from got g) || jsonb_build_object('period_patterns',  -- the two fee basis rules the D74 fee proof already uses: no new key
        (select coalesce(jsonb_agg('annual=' || b.x), '[]'::jsonb) from jsonb_array_elements_text(coalesce(security.reader_rule_v1(p_provider, 'fees', 'basis_patterns', null), '[]'::jsonb)) b(x)) || coalesce(security.reader_rule_v1(p_provider, 'fees', 'period_patterns', null), '[]'::jsonb)),
      'context', jsonb_build_object('mapping_id', p_mapping_id, 'mapping_version', p_version, 'mapping_digest', encode(sha256(convert_to(p_stored::text, 'UTF8')), 'hex'), 'evidence_role', p_evidence_role)) end)
$fn$;
