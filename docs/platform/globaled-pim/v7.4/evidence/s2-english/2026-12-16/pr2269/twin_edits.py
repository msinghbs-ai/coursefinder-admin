"""The edits the pull request's s1964 migration makes to the two SQL block readers and their rules, cut from the migration as written. The proof snapshot, the proof query and the build declaration are not rebuilt here."""
import pathlib, re, sys
m = [p for p in pathlib.Path(sys.argv[1], 'supabase/migrations').glob('*.sql') if 'english_band_phrases' in p.name or 's1964' in p.name]
if not m: sys.exit('no s1964 migration')
for p in sorted(m):
    t = p.read_text(); f = re.search(r'^create (?:or replace )?function pg_temp\.edit.*?^end \$f\$;', t, re.S | re.M)
    if not f: sys.exit(f'{p.name}: the edit helper has changed; read it by hand')
    print('-- ' + p.name); print(re.sub(r'^create function', 'create or replace function', f.group(0)))
    for s in re.findall(r"^select pg_temp\.edit\(.*?\$[a-z]\$\);$", t, re.S | re.M):
        if re.match(r"select pg_temp\.edit\('security\.(ielts_block_rules_v1|ielts_named_block_v2|english_test_named_block_v1)\(", s): print(s)
