"""Joins the TypeScript and SQL results of run.sh into band-results.csv and a one-line total per setup. ok: as wanted; gap: held when a value was wanted; WRONG: a value that the sentence does not say."""
import csv, json, sys
d = sys.argv[1]; L = lambda f: {(x := json.loads(l))['id']: x for l in open(f'{d}/{f}')}
S = ['base-today', 'base-config', 'cand-today', 'cand-config', 'cand-all']; C = json.load(open('band-cases.json')); T = {s: L(f'ts-{s}.jsonl') for s in S}; Q = {s: L(f'sql-{s}.jsonl') for s in S}
tot = {s: dict(ok=0, gap=0, WRONG=0) for s in S}; diff = 0; rows = []
for c in C:
    r = [c['id'], c['test'], c['text'], c['want'], c['why']]
    for s in S:
        q, t = Q[s][c['id']]['block'], T[s].get(c['id']); v = t['written'] if t else q
        if t and t['block'] != q: diff += 1
        k = 'ok' if v == c['want'] else 'WRONG' if v != 'hold' else 'gap'; tot[s][k] += 1; r.append(f'{k}: {v}')
    rows.append(r)
w = csv.writer(open(f'{d}/band-results.csv', 'w', newline=''), lineterminator='\n'); w.writerow(['id', 'test', 'sentence', 'wanted_listening/reading/writing/speaking', 'note', 'pr2266_today', 'pr2266_with_settings_A', 'candidate_no_settings', 'candidate_with_A', 'candidate_with_A_and_B']); w.writerows(rows)
for s in S: print(s, tot[s])
print('IELTS: SQL and TypeScript readers differ on', diff, 'results')
