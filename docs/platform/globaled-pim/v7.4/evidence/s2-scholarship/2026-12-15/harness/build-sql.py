#!/usr/bin/env python3
"""S2-Scholarship offline harness: builds a throw-away schema holding the Pilot's own function text.

Usage: python3 -I build-sql.py <pilot-checkout> > setup.sql
Reads only files of the checkout. Nothing here connects to a shared system. Tables are the baseline's own CREATE TABLE statements
(no foreign keys). Functions are the repository's text: baseline schema.sql, then s1801 (reader_rule_v1), s1800 (intake_next_key_v1),
s1817 (applied through its own md5-guarded edit block), s1845 and PR-D D2 (portal_course_scholarships_v1).
Stubs (named below) replace only helpers that do not decide a link or a year.
"""
import re, sys, hashlib
root = sys.argv[1].rstrip('/')
B = open(root + '/supabase/live-capture/baseline/schema.sql').read()
mig = lambda f: open(root + '/supabase/migrations/' + f).read()
S1800 = mig('20261213240000_cf247_s1800_portal_next_intake_provider_words_min_fee.sql')
S1801 = mig('20261213241000_cf247_s1801_reader_rules.sql')
S1817 = mig('20261213248200_cf247_s1817_scholarship_named_plus_levels_vet.sql')
S1845 = mig('20261213292000_cf247_s1845_portal_course_scholarships_career_label.sql')
D2 = mig('20261214040000_cf247_prd_d2_scholarship_year.sql')
out = []
def table(s, n):
    m = re.search(r'CREATE TABLE IF NOT EXISTS "%s"\."%s" \(.*?\n\);' % (s, n), B, re.S)
    out.append(re.sub(r'"extensions"\."gen_random_uuid"', '"gen_random_uuid"', m.group(0)))
def func(s, n):
    i = B.index('CREATE OR REPLACE FUNCTION "%s"."%s"(' % (s, n))
    tag = re.search(r'AS (\$\w*\$)', B[i:]).group(1)
    a = B.index('AS ' + tag, i) + 3 + len(tag)
    out.append(B[i:B.index(tag, a) + len(tag)] + ';')
out.append("set client_min_messages = warning;")
out.append("do $$ begin create role authenticated; create role service_role; create role anon; exception when duplicate_object then null; end $$;")
for s in 'scholarship catalogue pipeline security search ref portal public'.split(): out.append('create schema if not exists %s;' % s)
for s, n in [('scholarship','scholarships'),('scholarship','course_mappings'),('scholarship','course_mapping_candidates'),('scholarship','scopes'),('scholarship','identifiers'),
             ('catalogue','courses'),('catalogue','providers'),('catalogue','course_intakes'),('catalogue','course_regulatory_observations'),
             ('ref','study_levels'),('ref','fields_of_study'),('ref','countries'),('pipeline','scholarship_pages'),('pipeline','manual_locks'),
             ('pipeline','scholarship_sweep_changes'),('pipeline','scholarship_scope_decisions'),('pipeline','component_register'),('pipeline','scholarship_scope_suggestions'),('pipeline','layer4_mass_operations'),('pipeline','admin_control_events'),('pipeline','platform_toolset_settings'),('pipeline','sources')]:
    table(s, n)
# keys the functions' ON CONFLICT clauses need
out.append('alter table scholarship.course_mappings add unique (scholarship_id, course_id); alter table scholarship.course_mapping_candidates add unique (scholarship_id, course_id);')
out.append('alter table pipeline.platform_toolset_settings add unique (toolset_key, key); alter table pipeline.scholarship_scope_decisions add unique (scholarship_id); alter table pipeline.scholarship_scope_suggestions add unique (scholarship_id);')
out.append("create sequence if not exists pipeline.h_seq; do $$ declare r record; begin for r in select table_schema s, table_name t, column_name c from information_schema.columns where table_schema='pipeline' and column_name='id' and data_type='bigint' and column_default is null and is_identity='NO' loop execute format('alter table %I.%I alter column id set default nextval(''pipeline.h_seq'')', r.s, r.t); end loop; end $$;")
# stubs: no effect on links or years
out.append("""
create table pipeline.reader_job_item_results(evidence_id uuid, route text, status text, output jsonb, recorded_at timestamptz);
create view security.layer4_search_blocked_scholarships as select null::uuid scholarship_id where false;
create function security.coverage_sweep_source(uuid) returns uuid language sql as 'select null::uuid';
create function security.scholarship_criteria_apply_v1(uuid) returns text[] language sql as 'select array[]::text[]';
create function search.refresh_course_enrichment_scoped_v1(uuid[], boolean) returns void language sql as 'select';
create function search.course_refresh_request_v1(uuid[], text) returns void language sql as 'select';
create function security.portal_rank_v1(int) returns int language sql as 'select 1';
create function security.system_actor_id() returns uuid language sql as $f$ select '00000000-0000-0000-0000-0000000000aa'::uuid $f$;
create function portal.course_in_scope_v1(uuid) returns boolean language sql as 'select true';
create function security.d74_active_mapping_v1(uuid, text) returns jsonb language sql as 'select null::jsonb';
create function security.pipeline_num_v1(text, numeric default null) returns numeric language sql as 'select $2';
create function security.portal_setting_v1(p_key text) returns integer language sql stable as $f$ select (s.value #>> '{}')::integer from pipeline.platform_toolset_settings s where s.toolset_key = 'portal' and s.key = p_key $f$;
""")
for s, n in [('scholarship','provider_currency'),('security','scholarship_level_codes'),('security','scholarship_course_title_match_v1'),('security','broad_field_id'),
             ('security','scholarship_scope_match'),('security','scholarship_mapping_decision_guard'),('security','scholarship_sweep_apply_v1'),('security','scholarship_page_kind_v1'),('security','toolset_setting'),('security','scholarship_links_waiting_v1'),('security','scholarship_scope_suggest_v1'),('security','scholarship_scope_apply_v1'),('security','scholarship_scope_auto_decide_v1'),('security','scholarship_ai_facts_v1'),('security','scholarship_series_key_v1')]:
    try: func(s, n)
    except ValueError: print('-- missing in baseline: %s.%s' % (s, n)); raise
out.append('create trigger scholarship_decision_guard before insert or update on scholarship.course_mappings for each row execute function security.scholarship_mapping_decision_guard();')
for t in ('reader_rule_keys', 'reader_rules'):
    out.append(re.search(r'create table if not exists pipeline\.%s \(.*?\n\);' % t, S1801, re.S).group(0))
out.append(re.search(r'create or replace function security\.reader_rule_v1\(.*?\$function\$.*?\$function\$;', S1801, re.S).group(0))
out.append(re.search(r'create or replace function portal\.intake_next_key_v1\(.*?\$f\$.*?\$f\$;', S1800, re.S).group(0))
# s1817 as shipped, up to (not including) its one-off re-run for three universities; its md5 guard proves the body it edits
out.append('begin;\n' + S1817[:S1817.index('-- run the sweep again for VU')] + '\ncommit;')
s = S1845[S1845.index("insert into pipeline.platform_toolset_settings"):S1845.index('do $do$')]
out.append(s)
g = lambda tag, name: re.search(r'%s constant text := \$%s\$(.*?)\$%s\$;' % (name, tag, tag), D2, re.S).group(1)
out.append("do $x$ declare d text := pg_get_functiondef('public.portal_course_scholarships_v1(uuid)'::regprocedure); o constant text := $o$%s$o$; begin if (select md5(prosrc) from pg_proc where oid='public.portal_course_scholarships_v1(uuid)'::regprocedure) <> '20b9daf4e49c4b4c71599f7b940229c7' then raise exception 's1845 body is not the one D2 edits'; end if; if (length(d)-length(replace(d,o,'')))/length(o) <> 1 then raise exception 'D2 edit point'; end if; execute replace(d, o, $n$%s$n$); end $x$;" % (g('o','v_old3'), g('n','v_rep3')))
out.append("select p.oid::regprocedure::text as function, md5(p.prosrc) as body_md5 from pg_proc p where p.proname in ('scholarship_sweep_apply_v1','portal_course_scholarships_v1','scholarship_mapping_decision_guard','intake_next_key_v1','scholarship_level_codes_v2') order by 1;")
print('\n'.join(out))
