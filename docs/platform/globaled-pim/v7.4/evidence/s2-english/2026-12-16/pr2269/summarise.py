"""ok: an accepted answer; gap: held where a value was wanted; WRONG: a value the text does not say. PTE and TOEFL have a SQL reader only."""
import collections, csv, json, sys
d = sys.argv[1]; L = lambda f: {(x := json.loads(l))['id']: x for l in open(f'{d}/{f}')}
C = json.load(open(f'{d}/cases.json')); M = ['today', 'A', 'AB']; T = {m: L(f'ts-{m}.jsonl') for m in M}; Q = {m: L(f'sql-{m}.jsonl') for m in M}; tot = collections.defaultdict(collections.Counter); diff = []; bad = []; rows = []
for c in C:
    r = [c['group'], c['id'], c['test'], c['text'].replace('\r', '\\r').replace('\n', ' ↵ '), ' or '.join(c['accept']), c['why']]
    for m in M:
        q, t = Q[m][c['id']]['block'], T[m].get(c['id']); v = t['written'] if t else q
        if t and t['block'] != q: diff.append((m, c['id'], t['block'], q))
        if t and t.get('why'): bad.append((m, c['id'], 'reader error', t['why']))
        k = 'ok' if v in c['accept'] else 'gap' if v == 'hold' else 'WRONG'; tot[c['group'], m][k] += 1; r.append(f'{k}: {v}')
        if k != 'ok': bad.append((m, c['id'], k, v))
    rows.append(r)
w = csv.writer(open(f'{d}/results.csv', 'w', newline=''), lineterminator='\n'); w.writerow(['group', 'id', 'test', 'text', 'accepted', 'note', 'settings_today', 'settings_A', 'settings_A_and_B']); w.writerows(rows)
for (g, m), v in tot.items(): print(f"{g:14} {m:6} ok {v['ok']:3} gap {v['gap']:3} WRONG {v['WRONG']:3}")
for m in M: print(f'not ok, {m}:', '; '.join(f'{i} {k} {v}' for x, i, k, v in bad if x == m) or 'none')
print('TypeScript and SQL IELTS readers differ:', diff or 'never')
