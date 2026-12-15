"""S2-Link scoring of S1-Build's 07:00 export item A1 (20 feedback link keys). Records only, offline.
Usage (repo root): python3 -I score_a1.py <out.csv>
Adapter from the export to score_rebind.py revision 4 (stated, not inferred):
  prints_own_cricos = y   S1-Build selected each copy because its latest fields_v1 reading lists the course's own CRICOS (#3052).
  view                    reader international_view: 'true' -> international; 'false' -> blank (NOT domestic: the reader saw no
                          international view, which leaves the audience unproven). Where the university's declared view is a query
                          string (DECLARED_QUERY_VIEW, view owner S2-Calendar #3089), only a copy whose address carries it is international.
  current link            from the BOUND file: url other than 'none' is the course's current link (status taken as active);
                          locks blank = none.
One row per course: the best copy's result, or NO_STORED_COPY (acquisition), plus the current-link facts."""
import csv, sys, collections
sys.dont_write_bytecode = True
G = 'docs/platform/globaled-pim/'
D = G + 'v7.2/coord-s1/2026-12-15/s2-link/'
E = G + 'v7.3/evidence/s1build/'
ns = {'__name__': 'score_rebind_lib'}
exec(compile(open(D + 'score_rebind.py').read(), 'score_rebind.py', 'exec'), ns)
RANK = {'PASS_PROPOSED': 4, 'LINK_STATE': 3, 'HOLD': 2, 'FAIL': 1}
# Declared international view that is a QUERY STRING (view owner S2-Calendar #3089, from the active mapping's page_view): a copy proves the
# international view only when its own address carries that query; the reader flag alone does not (08:52 correction to #3067).
DECLARED_QUERY_VIEW = {'de6d32b0-f91b-4dd0-a3da-a542f1aba5f2': 'residency=international'}  # The University of Melbourne (00116K)
def query_view_proved(url, declared):
    """S2-Build-Reader #3122 rules: the declared key's values (case-insensitive, query only, not after #) must all equal the
    declared value, at least once; a second, different or empty value for the same key is NOT proof."""
    from urllib.parse import urlsplit, parse_qsl
    k, v = declared.split('=', 1)
    vals = [b.strip().lower() for a, b in parse_qsl(urlsplit(url).query, keep_blank_values=True) if a.strip().lower() == k.lower()]
    return bool(vals) and all(x == v.lower() for x in vals)
def intl(c):
    q = DECLARED_QUERY_VIEW.get(c['provider_id'])
    if q is not None:
        return 'international' if query_view_proved(c['url'], q) else ''
    return 'international' if c['view'].strip().lower() == 'true' else ''

def main(out):
    bound = {r['course_id']: r for r in csv.DictReader(open(E + 'S1BUILD-EXPORT-0700-S2LINK-A1-BOUND.csv'))}
    copies = collections.defaultdict(list)
    for r in csv.DictReader(open(E + 'S1BUILD-EXPORT-0700-S2LINK-A1-COPIES.csv')): copies[r['course_id']].append(r)
    rows = []
    for cid, b in sorted(bound.items(), key=lambda x: x[1]['cricos']):
        cur = '' if b['url'] in ('', 'none') else b['url']
        base = dict(cricos=b['cricos'], course_id=cid, provider_id=b['provider_id'], current_link=cur or 'none',
                    current_link_evidence=b['evidence_id'], current_link_captured=b['captured_at'], locks=b['locks'] or 'none')
        cs = copies.get(cid, [])
        if not cs:
            rows.append(dict(base, n_copies=0, result='NO_STORED_COPY', reasons='no stored copy lists the code (acquisition)',
                             url='', evidence_id='', sha256='', captured_at='', view='', audience_basis='')); continue
        best = None; tally = collections.Counter()
        for c in cs:
            r = dict(c, prints_own_cricos='y', view=intl(c),
                     audience='', current_link_url=cur, current_link_status='active' if cur else '')
            res, why = ns['score'](cid, c['cricos'], c['provider_id'], r, c['active_lock'])
            tally[res] += 1
            cand = (RANK[res], c['captured_at'], res, why, c)
            if best is None or cand[:2] > best[:2]: best = cand
        _, _, res, why, c = best
        rows.append(dict(base, n_copies=len(cs), result=res, reasons=why + ' | copies: ' + ', '.join(f'{k} {v}' for k, v in sorted(tally.items())),
                         url=c['url'], evidence_id=c['evidence_id'], sha256=c['sha256'], captured_at=c['captured_at'], view=c['view'],
                         audience_basis=('declared query view on the address' if c['provider_id'] in DECLARED_QUERY_VIEW else 'reader international_view flag; served heading/segment NOT yet confirmed') if res == 'PASS_PROPOSED' else ''))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
    print(collections.Counter(r['result'] for r in rows))
    for r in rows: print(r['cricos'], r['result'], r['current_link'][:70], '|', r['url'][:70], '|', r['reasons'][:150])
    return rows

if __name__ == '__main__':
    main(sys.argv[1])
