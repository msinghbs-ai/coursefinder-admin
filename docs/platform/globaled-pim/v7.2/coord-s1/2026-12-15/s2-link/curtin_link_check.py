"""S2-Link Curtin evidence check (Programme Control #3038 item 2), records only, from files on main. No fetch, capture or SQL.
Usage (repo root): python3 -I curtin_link_check.py <out.csv>
Rows:
  PERTH5  041070B (Psychology, first in COORD #3043 order), 102741C, 103850A, 107667A, 110823A: title, stored evidence ID and URL from the P0 manifest, and what that URL itself shows
          (own host, course slug, declared region). Identity by CRICOS, 2027 offer and audience stay UNRESOLVED until a stored-copy fact
          (does the copy print exactly this CRICOS; any 2027 international offering) is exported. No intake on a page does not prove
          domestic-only.
  CURTIN71  the 71 Curtin courses with no link in the 13 Dec 18:00 cohort (not retired): course UUID, CRICOS, and any title or
          curtin.edu.au URL already on main. No candidate is invented: a course with none on main is NEEDS_EXPORT."""
import csv, glob, re, sys, collections
from urllib.parse import urlsplit, parse_qs
csv.field_size_limit(10**9)
G = 'docs/platform/globaled-pim/'
CURTIN = '982fb12f-41ed-4358-9d1b-d7422b3089dd'
NOTCOURSE = re.compile(r'//search\.|/results|//publications\.|/page/\d+', re.I)
PERTH4 = ['041070B', '102741C', '103850A', '107667A', '110823A']
# Programme Control #3042 (07:34-07:36, public rendered pages; NOT the stored capture): CRICOS printed on the live page, intake section
PC3042 = {'041070B': 'live page prints 041070B; semesters 1 and 2 without year; audience switch returns a domestic segment',
          '102741C': 'live page prints 102741C; no intake shown', '103850A': 'live page prints 103850A; no intake shown',
          '107667A': 'live page prints 107667A; no intake shown', '110823A': 'live page prints 110823A; no intake shown'}
MAN = G + 'v7.3/evidence/s1build/p0-curtin/curtin-p0-recovery-manifest.csv'
COH = G + 'v7.2/coord-s1/2026-12-13/S1-BUILD-COHORT-1800.csv'
RET = set()
for f in ('v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv', 'v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv'):
    RET |= {r['course_uuid'] for r in csv.DictReader(open(G + f, encoding='utf-8-sig'))}

def url_facts(u):
    p = urlsplit(u); q = parse_qs(p.query)
    slug = [s for s in p.path.split('/') if s][-1] if p.path.strip('/') else ''
    return p.netloc.lower().removeprefix('www.'), slug, ','.join(q.get('region', []))

def main(out):
    man = collections.defaultdict(list)
    for r in csv.DictReader(open(MAN, encoding='utf-8-sig')): man[r['cricos']].append(r)
    coh = [r for r in csv.DictReader(open(COH)) if r['provider_id'] == CURTIN]
    rows = []
    for c in PERTH4:
        ms = man.get(c, [])
        evs = sorted({(m['evidence_id'], m['evidence_url']) for m in ms if m['evidence_id']})
        cu = next((r['course_id'] for r in coh if r['course_code'] == c), '')
        for ev, u in evs or [('', '')]:
            host, slug, region = url_facts(u) if u else ('', '', '')
            rows.append(dict(set='PERTH5', cricos=c, course_uuid=cu, title=ms[0]['course_name'] if ms else '',
                             evidence_id=ev, url=u, url_host=host, url_slug=slug, url_region=region,
                             open_to_international_flag=ms[0]['open_to_international'] if ms else '',
                             live_render_pc3042=PC3042.get(c, ''),
                             identity_state='UNRESOLVED: title matches the URL slug; live page prints the code (PC #3042) but the STORED copy is not shown to print it',
                             offer_2027_state='UNRESOLVED: no intake on the page does not prove domestic-only or no offer',
                             audience_state=('UNRESOLVED: URL asks region=int; query or switch text is never proof (PC #3042), served heading and segment needed' if region == 'int' else 'UNRESOLVED'),
                             owner='S1-Build (stored-copy facts for this evidence ID), then S2-Link; S2-Calendar for the offering',
                             result='HOLD'))
    # titles and Curtin URLs already on main for the 71
    codes = {r['course_code']: r for r in coh if r['has_link'] == '0' and r['course_id'] not in RET}
    titles = collections.defaultdict(set); urls = collections.defaultdict(set)
    for f in sorted(glob.glob('docs/**/*.csv', recursive=True)):
        if f.endswith('S2-LINK-CURTIN-CHECK.csv'): continue
        try:
            for r in csv.DictReader(open(f, encoding='utf-8-sig', errors='replace')):
                hit = next((v for v in r.values() if isinstance(v, str) and v in codes), None)
                if not hit: continue
                for k, x in r.items():
                    if not (isinstance(k, str) and isinstance(x, str) and x): continue
                    kl = k.lower()
                    if ('title' in kl or kl in ('course_name', 'name')) and not re.match(r'^[0-9a-f-]{36}$', x): titles[hit].add(x.strip())
                    if 'curtin.edu.au' in x and x.strip().startswith('http'): urls[hit].add(x.strip())
        except Exception:
            continue
    for c, r in sorted(codes.items()):
        t = ' | '.join(sorted(titles[c])); us = ' '.join(sorted(urls[c]))
        rows.append(dict(set='CURTIN71', cricos=c, course_uuid=r['course_id'], title=t, evidence_id='', url=us, url_host='', url_slug='',
                         url_region='', open_to_international_flag='', live_render_pc3042='',
                         identity_state=('REJECTED_NOT_COURSE_PAGE (search results or a publication page; title only)' if us and all(NOTCOURSE.search(x) for x in us.split())
                                         else 'CANDIDATE_ON_MAIN_UNPROVEN' if us else ('TITLE_ON_MAIN_NEEDS_EXPORT' if t else 'NEEDS_EXPORT')),
                         offer_2027_state='UNRESOLVED', audience_state='UNRESOLVED',
                         owner='S1-Build (current title, register status, stored Curtin own-host copies printing the code), then S2-Link',
                         result='HOLD'))
    w = csv.DictWriter(open(out, 'w', newline=''), fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
    print(collections.Counter((r['set'], r['identity_state'][:30]) for r in rows).most_common(), sum(1 for r in rows if r['set'] == 'CURTIN71' and r['title']))
    return rows

if __name__ == '__main__':
    main(sys.argv[1])
