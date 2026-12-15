import re,sys,hashlib
root=sys.argv[1]
def rd(p): return open(f'{root}/{p}').read()
def cut(txt,name,quoted=False):
    pat = (r'CREATE OR REPLACE FUNCTION "%s"\."%s"\(.*?\n\$\$;\n' % tuple(name.split('.'))) if quoted else (r'(?i)CREATE OR REPLACE FUNCTION %s\(.*?\n(?:end )?\$function\$\s*;\n?' % re.escape(name))
    m=re.search(pat,txt,re.S)
    if not m:
        m=re.search(r'CREATE OR REPLACE FUNCTION "%s"\."%s"\(.*?\$\$;' % tuple(name.split('.')),txt,re.S)
    assert m,name
    sys.stderr.write(f'{name} {hashlib.md5(m[0].encode()).hexdigest()} {len(m[0])}\n'); return m[0]
s884=rd('supabase/migrations/20261120220000_cf247_s884_elr_central_policy.sql')
print(cut(s884,'security.provider_english_plan_v1')); print(cut(s884,'security.provider_english_apply_v1'))
print(cut(rd('supabase/migrations/20261124234000_cf247_s1047_english_test_inheritance.sql'),'security.provider_english_inherit_tests_v1'))
print(cut(rd('supabase/migrations/20261124080000_cf247_s1020_preadmission_gates.sql'),'security.gate_english_bands_tg'))
base=rd('supabase/live-capture/baseline/schema.sql')
m=re.search(r'CREATE OR REPLACE FUNCTION "public"\."svc_provider_english_add_tests_v1"\(.*?\nend \$\$;\n',base,re.S); assert m and len(m[0])<12000
sys.stderr.write(f'public.svc_provider_english_add_tests_v1 {hashlib.md5(m[0].encode()).hexdigest()} {len(m[0])}\n'); print(m[0])
print(cut(rd('supabase/migrations/20261213292100_cf247_s1844_english_other_tests_per_band.sql'),'security.english_test_named_block_v1'))
