"""Builds the two live English block readers in a scratch PostgreSQL from the Pilot migrations, in order. Reads the checkout only. Usage: build_twin.py PILOT_ROOT > twin.sql"""
import re, sys, pathlib
M = pathlib.Path(sys.argv[1]) / 'supabase/migrations'
rd = lambda p: next(M.glob(p + '*.sql')).read_text()
def fn(txt, name, end='end $function$;'):
    i = txt.index('create or replace function ' + name); return txt[i:txt.index(end, i) + len(end)]
def dos(txt, tag='$do$'):
    return [x.group(0) for x in re.finditer(r'^do ' + re.escape(tag) + r'.*?^' + re.escape(tag) + ';', txt, re.S | re.M)]
out = ["""drop schema if exists security cascade; drop schema if exists pipeline cascade; drop schema if exists catalogue cascade; drop schema if exists ref cascade;
create schema security; create schema pipeline; create schema catalogue; create schema ref;
create table pipeline.rr(k text primary key, v jsonb);
create function security.reader_rule_v1(p_provider uuid, p_field text, p_key text, p_default jsonb default null) returns jsonb language sql stable set search_path to '' as $$ select coalesce((select v from pipeline.rr where k = p_field || '.' || p_key), p_default) $$;
create table ref.english_tests(id int primary key, code text);
create table catalogue.course_english_requirements(course_id uuid, english_test_id int, status text default 'active', overall_score numeric, component_scores jsonb);"""]
out.append(fn(rd('20261213241000'), 'security.reader_rule_regex_v1', '$function$;'))
out[-1] = re.search(r'create or replace function security\.reader_rule_regex_v1.*?^\$function\$;', rd('20261213241000'), re.S | re.M).group(0)
out.append(fn(rd('20261213150600'), 'security.ielts_named_block_v1'))
t44 = rd('20261213292100'); out.append(fn(t44, 'security.english_test_named_block_v1'))
out.append(re.search(r'create or replace function security\.d74_english_on_filled_v2.*?^\$function\$;', rd('20261213291600'), re.S | re.M).group(0))
out.append(re.search(r'create or replace function security\.d74_english_on_filled_test_v1.*?^\$function\$;', t44, re.S | re.M).group(0))
b3 = dos(rd('20261214020200')); out += b3
prl = rd('20261214210000'); i = prl.index('create or replace function security.ielts_block_rules_v1()'); j = prl.index('-- the page set of a job', i)
out.append(prl[i:j])
ww = rd('20261214233000'); i = ww.index('do $pre$'); out.append(ww[i:])
u = dos(rd('20261214235000'))[0]
out.append(u.replace("    if (select md5(prosrc)", "    continue when ed->>'fn' like '%d74_proof_snapshot_v1%';  -- not built in the scratch database\n    if (select md5(prosrc)", 1))
d = rd('20261215010000'); i = d.index('create or replace function pg_temp.d74fix_edit'); out.append(d[i:d.index('end $f$;', i) + 8])
i = d.index("select pg_temp.d74fix_edit('security.ielts_named_block_v2"); out.append(d[i:d.index('-- 3. the English writers', i)])
print('\n\n'.join(out))
