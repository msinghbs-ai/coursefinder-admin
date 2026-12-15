# S2-Calendar 16 Dec 10:05: recount of S2-Calendar #3089 (Melbourne residency=international, Griffith location=intl) with a STRICT matcher
# per S2-Build-Reader #3122: a declared key that the address gives two different values, or an empty value, proves nothing.
# Lax = the shared fixture's declared() (mirror of security.page_view_declared_v1 today). Reads the au-dispatch worklist CSV only; no production access.
import csv, sys
def pairs(url):
    q = url.split('#')[0].split('?', 1)[1] if '?' in url else ''
    return [p.strip().lower() for p in q.split('&') if p.strip()]
def lax(url, query):
    ps = pairs(url); want = [d.strip() for d in query.lower().split('&') if d.strip()]
    return bool(url) and all(any(p == d or (d.endswith('=') and p.startswith(d)) for p in ps) for d in want)
def strict(url, query):
    if not lax(url, query): return False
    ps = pairs(url)
    for d in query.lower().split('&'):
        k = d.split('=')[0] + '='
        vals = {p.split('=', 1)[1] for p in ps if p.startswith(k)}
        if len(vals) != 1 or '' in vals: return False
    return True
assert strict('https://u/c?residency=international', 'residency=international')
assert not strict('https://u/c?residency=international&residency=domestic', 'residency=international')
assert not strict('https://u/c?residency=domestic&residency=international', 'residency=international')
assert lax('https://u/c?residency=international&residency=domestic', 'residency=international')
for uni, q in [('The University of Melbourne (UniMelb)', 'residency=international'), ('Griffith University', 'location=intl')]:
    rows = [r for r in csv.DictReader(open(sys.argv[1], encoding='utf-8-sig')) if r['University'] == uni]
    urls = [(r['CRICOS course code'], r['Fee source URL'] or r['Intake source URL']) for r in rows if (r['Fee source URL'] or r['Intake source URL'])]
    pos = [(r['CRICOS course code'], r['Link sample']) for r in rows if '?' in (r['Link sample'] or '')]
    L = [c for c, u in urls if lax(u, q)]; S = [c for c, u in urls if strict(u, q)]
    PL = [c for c, u in pos if lax(u, q)]; PS = [c for c, u in pos if strict(u, q)]
    print(f'{uni} | "{q}" | rows {len(rows)} | copies {len(urls)} | declared lax {len(L)} strict {len(S)} | bound-link positives lax {len(PL)}/{len(pos)} strict {len(PS)}/{len(pos)} | changed {sorted(set(L) - set(S)) + sorted(set(PL) - set(PS))}')
