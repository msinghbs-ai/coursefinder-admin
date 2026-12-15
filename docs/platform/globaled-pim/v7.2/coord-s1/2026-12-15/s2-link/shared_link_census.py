"""S2-Link shared-link census (16 Dec): active official links bound to more than one active, non-retired course in the
five 15 Dec worklists. Evidence for the WriterSupersession design question (S1-Build #2949: 44 of 60 sampled
NO_WRITER_DECISION intake keys sit on pages linked to several courses). Derived values only; no page text.
Per course on a shared URL:
  group_kind  SAME_TITLE_STEM: every course on the URL has the same title once bracketed text is removed
                (e.g. one award registered twice: campus, duration or variant registrations)
              MIXED_TITLES: the courses have different titles (e.g. an Associate Degree on its Bachelor's page)
  slug_owner  yes when the URL's last path segment matches this course's own title (slugified), else no
  reading     SHARED_EXACT_TITLE: a GOLD2 exact-title candidate on a shared page; the writer decision applies
              NON_OWNER_ON_OTHER_PAGE: a different award bound to another course's page; GOLD2 holds only if
                that page prints this course's own CRICOS (S2-Link gate NEG-3, nested award on parent page)
              OWNER: the course the page is named for
              MIXED_NO_SLUG_OWNER: mixed titles and the URL names none of them (e.g. a handbook code); needs the
                stored page's printed codes before any reading
Run from the admin repo root; output path is argv[1]."""
import csv, glob, re, sys, collections
G = 'docs/platform/globaled-pim/'
P = G + 'v7.4/evidence/au-dispatch/2026-12-15/'
RETIRED = set()
for f in ('v7.4/evidence/s2-l1/2026-12-15/DECISION-E-STAGE1-435.csv', 'v7.3/evidence/s1build/export-pack-20261215/R5-OBSERVED-435.csv'):
    RETIRED |= {r['course_uuid'] for r in csv.DictReader(open(G + f, encoding='utf-8-sig'))}
def stem(t): return re.sub(r'\s+', ' ', re.sub(r'\s*\(.*?\)', '', t)).lower().strip()
def slug(t): return re.sub(r'[^a-z0-9]+', '-', stem(t).replace('&', 'and')).strip('-')
seen = {}
for f in sorted(glob.glob(P + 'S2-*.csv')):
    for r in csv.DictReader(open(f, encoding='utf-8-sig')):
        c = r['Course UUID']
        if c in seen or c in RETIRED or not r['Link sample'] or r['Sample link status'] != 'active': continue
        seen[c] = dict(course_uuid=c, cricos=r['CRICOS course code'], title=r['Title'], university=r['University'],
                       url=r['Link sample'].rstrip('/'), worklist=f.split('/')[-1][:-4])
by = collections.defaultdict(list)
for x in seen.values(): by[x['url']].append(x)
out = []
for u, xs in sorted(by.items()):
    if len(xs) < 2: continue
    kind = 'SAME_TITLE_STEM' if len({stem(x['title']) for x in xs}) == 1 else 'MIXED_TITLES'
    last = re.sub(r'\?.*$', '', u).rstrip('/').split('/')[-1].lower()
    def owns(x): return bool(slug(x['title'])) and (slug(x['title']) == last or last.startswith(slug(x['title']) + '-'))
    any_owner = any(owns(x) for x in xs)
    for x in sorted(xs, key=lambda y: y['cricos']):
        own = 'yes' if owns(x) else 'no'
        reading = ('SHARED_EXACT_TITLE' if kind == 'SAME_TITLE_STEM' else 'OWNER' if own == 'yes'
                   else 'NON_OWNER_ON_OTHER_PAGE' if any_owner else 'MIXED_NO_SLUG_OWNER')
        out.append(dict(x, n_courses=len(xs), group_kind=kind, slug_owner=own, reading=reading))
with open(sys.argv[1], 'w', newline='') as f:
    w = csv.DictWriter(f, fieldnames=list(out[0])); w.writeheader(); w.writerows(out)
print('shared urls', len({o['url'] for o in out}), 'courses', len(out))
print(collections.Counter(o['reading'] for o in out).most_common())
print(collections.Counter(o['university'][:24] for o in out if o['reading'] == 'NON_OWNER_ON_OTHER_PAGE').most_common(8))
