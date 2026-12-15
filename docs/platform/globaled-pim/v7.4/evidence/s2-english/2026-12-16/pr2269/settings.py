"""Collects the settings and cases. The every-band values (B) come only from S2-Reader's staged file, never from this folder."""
import hashlib, json, re, sys
if sys.argv[1] == '--sql':
    s = json.load(open(sys.argv[2])); d = dict(s['today']); m = sys.argv[3]
    if m != 'today': d.update(s['A'])
    if m == 'AB': d.update(s['B'])
    print('truncate pipeline.rr;')
    for k, v in d.items(): print("insert into pipeline.rr values ('%s', $j$%s$j$);" % (k, json.dumps(v)))
    sys.exit()
pilot, rd, h, out, outc = sys.argv[1:]
raw = open(f'{rd}/every-band-patterns-staged.json', 'rb').read(); md5 = hashlib.md5(raw).hexdigest(); B = json.loads(raw)['english.every_band_patterns']; K = 'english.every_band_patterns'
today = {k: json.loads(v) for k, v in re.findall(r"\('(english\.[a-z_]+)', '(\[.*\])'\)", open(f'{h}/rules.sql').read())}
json.dump({'today': today, 'A': json.load(open(f'{h}/config-values.json'))['A_settings_only'], 'B': {K: B}}, open(out, 'w'), indent=1)
print('B set md5', md5)
p = json.load(open(f'{pilot}/tests/fixtures/s1964/config-values.json'))
for k, v in p.items():
    if K in v: print(f"pull request fixture {k}: {'same patterns as the B set' if v[K] == B else 'different patterns'}")
print('pull request fixture A:', 'same as settings A' if p['A_settings_only'] == json.load(open(f'{h}/config-values.json'))['A_settings_only'] else 'DIFFERENT')
C = [dict(id=c['id'], test=c['test'], text=c['text'], accept=[c['want']], why=c['why'], group=g) for g, f in (('S2-English 37', f'{h}/band-cases.json'), ('S2-Reader 4', f'{rd}/band-cases-s2reader-additions.json')) for c in json.load(open(f))]
C += [dict(c, group='next line') for c in json.load(open('next-line-cases.json'))]
json.dump(C, open(outc, 'w'), indent=1, ensure_ascii=False); print('cases', len(C))
